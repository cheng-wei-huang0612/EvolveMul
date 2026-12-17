// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: tmp/mul8192-6000/trial-000156/__45.sym.s; SHA-256: 8c6f3f4ab63087a7022b0602ed5d09a0426f85e5e6de57ca7828abf6e3f1580e
// SLOTHY version: 0.1.12; revision unavailable for the runtime snapshot.
// SLOTHY Python source tree SHA-256: a30eb1429baf7b59b69f3ddfb1526c4d5fed01478e121f4a3dc5a7b7f5254b44
// CPU timing model: slothy-related/my_cortex_a76_frontend.py; SHA-256: 95f3a6a0188739bfcad57dd6fd8d82588dbf91962d817b63a8fa84397b39d993
// CPU model revision: repository-local file; version unavailable.
// Architecture model: slothy-related/my_aarch64_neon.py; SHA-256: 6dee692f12965f980b8658fd9f05cc5088e9a389c19dc979ed2c4c448af8f072
// Architecture runtime path: /work/slothy-related/my_aarch64_neon.py; version unavailable.
// CPU timing extension: slothy-related/ntt_compact_a76.py; SHA-256: 5cba75b499ffa48d84c033086a1f1dc985dad08fbf7e0c44efc9943039c2fe22
// CPU timing extension: slothy-related/aarch64_asr.py; SHA-256: 77728e907f6bc8874b80a11a84da5d388d4daa7aabef247f7f21ec025398a325
// CPU timing extension: slothy-related/ntt_scalar_words_a76.py; SHA-256: 8c54b882ec0f9813f0b8183193eff97ddebea8900f6b990833247c70ebbe58ae
// CPU timing extension: slothy-related/smaddl_a76.py; SHA-256: 8616de846c2fcbd482e0f0605f35506d37cd4c1ec07d6a4bf50cc2d73931d1d8
// CPU timing extension: slothy-related/neon_addp_words.py; SHA-256: cc2fdd958a0a9657891e316f6a4621511ab2d3df757405a6f139f10823a46200
// CPU timing extension: slothy-related/neon_addp.py; SHA-256: b99a2828d45b7c314ed2cea853b7261dece2af52f7d70e2814ab30009787b310
// Architecture extension: slothy-related/ntt_compact_a76.py; SHA-256: 5cba75b499ffa48d84c033086a1f1dc985dad08fbf7e0c44efc9943039c2fe22
// Architecture extension: slothy-related/aarch64_asr.py; SHA-256: 77728e907f6bc8874b80a11a84da5d388d4daa7aabef247f7f21ec025398a325
// Architecture extension: slothy-related/mov_xzr_a76.py; SHA-256: 532a3a988937a7f447acca4617b7b7d5cf66730115278daee433935da01652a8
// Architecture extension: slothy-related/ntt_scalar_words_a76.py; SHA-256: 8c54b882ec0f9813f0b8183193eff97ddebea8900f6b990833247c70ebbe58ae
// Architecture extension: slothy-related/smaddl_a76.py; SHA-256: 8616de846c2fcbd482e0f0605f35506d37cd4c1ec07d6a4bf50cc2d73931d1d8
// Architecture extension: slothy-related/neon_addp_words.py; SHA-256: cc2fdd958a0a9657891e316f6a4621511ab2d3df757405a6f139f10823a46200
// Architecture extension: slothy-related/neon_addp.py; SHA-256: b99a2828d45b7c314ed2cea853b7261dece2af52f7d70e2814ab30009787b310
// Architecture extension: slothy-related/neon_ssra.py; SHA-256: d90c619b00749fd20e080b2cb5286035c76f31467bbfff21f753bca5b6e11483
// Solver: OR-Tools 9.14.6206; execution host: hydra4.
// Effective configuration: {"allocation_stage": {"allow_renaming": false, "allow_reordering": false, "allow_spills": false, "kind": "reviewed physical registers"}, "allow_renaming": false, "allow_reordering": true, "allow_spills": false, "allow_useless_instructions": true, "architecture_input_binding": "static", "callee_saved_gpr_pool": [], "fixed_vector_regs": [], "functional_only": false, "hints": {"order_hint_orig_order": true, "rename_hint_orig_rename": true}, "inputs_are_outputs": false, "memory_output_contract": {"kind": "explicit per-word reads/writes annotations", "meaning": "Metadata-only memory state; no allocated CPU registers or spills", "outputs": ["hint_raw0_0", "hint_raw0_1", "hint_raw0_10", "hint_raw0_11", "hint_raw0_12", "hint_raw0_13", "hint_raw0_14", "hint_raw0_15", "hint_raw0_16", "hint_raw0_17", "hint_raw0_18", "hint_raw0_19", "hint_raw0_2", "hint_raw0_20", "hint_raw0_21", "hint_raw0_22", "hint_raw0_23", "hint_raw0_24", "hint_raw0_25", "hint_raw0_26", "hint_raw0_27", "hint_raw0_28", "hint_raw0_29", "hint_raw0_3", "hint_raw0_30", "hint_raw0_31", "hint_raw0_32", "hint_raw0_33", "hint_raw0_34", "hint_raw0_4", "hint_raw0_5", "hint_raw0_6", "hint_raw0_7", "hint_raw0_8", "hint_raw0_9", "hint_raw5_0", "hint_raw5_1", "hint_raw5_10", "hint_raw5_11", "hint_raw5_12", "hint_raw5_13", "hint_raw5_14", "hint_raw5_15", "hint_raw5_16", "hint_raw5_17", "hint_raw5_18", "hint_raw5_19", "hint_raw5_2", "hint_raw5_20", "hint_raw5_21", "hint_raw5_22", "hint_raw5_23", "hint_raw5_24", "hint_raw5_25", "hint_raw5_26", "hint_raw5_27", "hint_raw5_28", "hint_raw5_29", "hint_raw5_3", "hint_raw5_30", "hint_raw5_31", "hint_raw5_32", "hint_raw5_33", "hint_raw5_34", "hint_raw5_4", "hint_raw5_5", "hint_raw5_6", "hint_raw5_7", "hint_raw5_8", "hint_raw5_9"]}, "mode": "window", "outputs": ["hint_raw0_0", "hint_raw0_1", "hint_raw0_10", "hint_raw0_11", "hint_raw0_12", "hint_raw0_13", "hint_raw0_14", "hint_raw0_15", "hint_raw0_16", "hint_raw0_17", "hint_raw0_18", "hint_raw0_19", "hint_raw0_2", "hint_raw0_20", "hint_raw0_21", "hint_raw0_22", "hint_raw0_23", "hint_raw0_24", "hint_raw0_25", "hint_raw0_26", "hint_raw0_27", "hint_raw0_28", "hint_raw0_29", "hint_raw0_3", "hint_raw0_30", "hint_raw0_31", "hint_raw0_32", "hint_raw0_33", "hint_raw0_34", "hint_raw0_4", "hint_raw0_5", "hint_raw0_6", "hint_raw0_7", "hint_raw0_8", "hint_raw0_9", "hint_raw5_0", "hint_raw5_1", "hint_raw5_10", "hint_raw5_11", "hint_raw5_12", "hint_raw5_13", "hint_raw5_14", "hint_raw5_15", "hint_raw5_16", "hint_raw5_17", "hint_raw5_18", "hint_raw5_19", "hint_raw5_2", "hint_raw5_20", "hint_raw5_21", "hint_raw5_22", "hint_raw5_23", "hint_raw5_24", "hint_raw5_25", "hint_raw5_26", "hint_raw5_27", "hint_raw5_28", "hint_raw5_29", "hint_raw5_3", "hint_raw5_30", "hint_raw5_31", "hint_raw5_32", "hint_raw5_33", "hint_raw5_34", "hint_raw5_4", "hint_raw5_5", "hint_raw5_6", "hint_raw5_7", "hint_raw5_8", "hint_raw5_9", "x0", "x1", "x10", "x11", "x12", "x13", "x14", "x17", "x2", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "pass_scopes": {"allocation": {"kind": "regions", "regions": [{"begin": "slothy_zone30_begin", "end": "slothy_zone30_end"}, {"begin": "slothy_zone31_begin", "end": "slothy_zone31_end"}]}, "scheduling": {"kind": "regions", "regions": [{"begin": "slothy_zone30_begin", "end": "slothy_zone30_end"}, {"begin": "slothy_zone31_begin", "end": "slothy_zone31_end"}, {"begin": "slothy_zone40_begin", "end": "slothy_zone40_end"}]}}, "region": ["slothy_zone30_begin", "slothy_zone30_end"], "region_boundary_contract": "Explicit shared register state is reserved and declared live in every region", "region_jobs": 3, "region_live_gprs": ["x10", "x11", "x12", "x13", "x14", "x17", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "region_stages": [{"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone30_begin", "slothy_zone30_end"], "window": {"allow_renaming": true, "estimate_performance": false, "factor": 230.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.516, "target_window_instructions": 3}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone31_begin", "slothy_zone31_end"], "window": {"allow_renaming": true, "estimate_performance": false, "factor": 230.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.516, "target_window_instructions": 3}}, {"allocation": {"allow_renaming": false, "allow_reordering": false, "allow_spills": false, "kind": "reviewed physical registers"}, "region": ["slothy_zone40_begin", "slothy_zone40_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 230.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.516, "target_window_instructions": 3}}], "regions": [["slothy_zone30_begin", "slothy_zone30_end"], ["slothy_zone31_begin", "slothy_zone31_end"], ["slothy_zone40_begin", "slothy_zone40_end"]], "reserved_regs": ["flags", "hint_raw0_0", "hint_raw0_1", "hint_raw0_10", "hint_raw0_11", "hint_raw0_12", "hint_raw0_13", "hint_raw0_14", "hint_raw0_15", "hint_raw0_16", "hint_raw0_17", "hint_raw0_18", "hint_raw0_19", "hint_raw0_2", "hint_raw0_20", "hint_raw0_21", "hint_raw0_22", "hint_raw0_23", "hint_raw0_24", "hint_raw0_25", "hint_raw0_26", "hint_raw0_27", "hint_raw0_28", "hint_raw0_29", "hint_raw0_3", "hint_raw0_30", "hint_raw0_31", "hint_raw0_32", "hint_raw0_33", "hint_raw0_34", "hint_raw0_4", "hint_raw0_5", "hint_raw0_6", "hint_raw0_7", "hint_raw0_8", "hint_raw0_9", "hint_raw5_0", "hint_raw5_1", "hint_raw5_10", "hint_raw5_11", "hint_raw5_12", "hint_raw5_13", "hint_raw5_14", "hint_raw5_15", "hint_raw5_16", "hint_raw5_17", "hint_raw5_18", "hint_raw5_19", "hint_raw5_2", "hint_raw5_20", "hint_raw5_21", "hint_raw5_22", "hint_raw5_23", "hint_raw5_24", "hint_raw5_25", "hint_raw5_26", "hint_raw5_27", "hint_raw5_28", "hint_raw5_29", "hint_raw5_3", "hint_raw5_30", "hint_raw5_31", "hint_raw5_32", "hint_raw5_33", "hint_raw5_34", "hint_raw5_4", "hint_raw5_5", "hint_raw5_6", "hint_raw5_7", "hint_raw5_8", "hint_raw5_9", "sp", "t0", "t00", "t01", "t02", "t03", "t04", "t05", "t06", "t07", "t0_0", "t0_1", "t0_10", "t0_11", "t0_12", "t0_13", "t0_14", "t0_15", "t0_2", "t0_3", "t0_4", "t0_5", "t0_6", "t0_7", "t0_8", "t0_9", "t1", "t10", "t10_0", "t10_1", "t10_10", "t10_11", "t10_12", "t10_13", "t10_14", "t10_15", "t10_2", "t10_3", "t10_4", "t10_5", "t10_6", "t10_7", "t10_8", "t10_9", "t11", "t11_0", "t11_1", "t11_10", "t11_11", "t11_12", "t11_13", "t11_14", "t11_15", "t11_2", "t11_3", "t11_4", "t11_5", "t11_6", "t11_7", "t11_8", "t11_9", "t12", "t12_0", "t12_1", "t12_10", "t12_11", "t12_12", "t12_13", "t12_14", "t12_15", "t12_2", "t12_3", "t12_4", "t12_5", "t12_6", "t12_7", "t12_8", "t12_9", "t13", "t13_0", "t13_1", "t13_10", "t13_11", "t13_12", "t13_13", "t13_14", "t13_15", "t13_2", "t13_3", "t13_4", "t13_5", "t13_6", "t13_7", "t13_8", "t13_9", "t14", "t14_0", "t14_1", "t14_10", "t14_11", "t14_12", "t14_13", "t14_14", "t14_15", "t14_2", "t14_3", "t14_4", "t14_5", "t14_6", "t14_7", "t14_8", "t14_9", "t15", "t15_0", "t15_1", "t15_10", "t15_11", "t15_12", "t15_13", "t15_14", "t15_15", "t15_2", "t15_3", "t15_4", "t15_5", "t15_6", "t15_7", "t15_8", "t15_9", "t16", "t17", "t18", "t19", "t1_0", "t1_1", "t1_10", "t1_11", "t1_12", "t1_13", "t1_14", "t1_15", "t1_2", "t1_3", "t1_4", "t1_5", "t1_6", "t1_7", "t1_8", "t1_9", "t2", "t20", "t21", "t22", "t23", "t24", "t25", "t26", "t27", "t28", "t29", "t2_0", "t2_1", "t2_10", "t2_11", "t2_12", "t2_13", "t2_14", "t2_15", "t2_2", "t2_3", "t2_4", "t2_5", "t2_6", "t2_7", "t2_8", "t2_9", "t3", "t30", "t31", "t32", "t33", "t34", "t35", "t36", "t37", "t38", "t39", "t3_0", "t3_1", "t3_10", "t3_11", "t3_12", "t3_13", "t3_14", "t3_15", "t3_2", "t3_3", "t3_4", "t3_5", "t3_6", "t3_7", "t3_8", "t3_9", "t4", "t40", "t41", "t42", "t43", "t44", "t45", "t46", "t47", "t48", "t49", "t4_0", "t4_1", "t4_10", "t4_11", "t4_12", "t4_13", "t4_14", "t4_15", "t4_2", "t4_3", "t4_4", "t4_5", "t4_6", "t4_7", "t4_8", "t4_9", "t5", "t50", "t51", "t52", "t53", "t54", "t55", "t56", "t57", "t58", "t59", "t5_0", "t5_1", "t5_10", "t5_11", "t5_12", "t5_13", "t5_14", "t5_15", "t5_2", "t5_3", "t5_4", "t5_5", "t5_6", "t5_7", "t5_8", "t5_9", "t6", "t60", "t61", "t62", "t63", "t64", "t65", "t66", "t67", "t68", "t69", "t6_0", "t6_1", "t6_10", "t6_11", "t6_12", "t6_13", "t6_14", "t6_15", "t6_2", "t6_3", "t6_4", "t6_5", "t6_6", "t6_7", "t6_8", "t6_9", "t7", "t70", "t71", "t72", "t73", "t74", "t75", "t76", "t77", "t78", "t79", "t7_0", "t7_1", "t7_10", "t7_11", "t7_12", "t7_13", "t7_14", "t7_15", "t7_2", "t7_3", "t7_4", "t7_5", "t7_6", "t7_7", "t7_8", "t7_9", "t8", "t80", "t81", "t82", "t83", "t84", "t85", "t86", "t87", "t88", "t89", "t8_0", "t8_1", "t8_10", "t8_11", "t8_12", "t8_13", "t8_14", "t8_15", "t8_2", "t8_3", "t8_4", "t8_5", "t8_6", "t8_7", "t8_8", "t8_9", "t9", "t90", "t91", "t92", "t93", "t94", "t95", "t96", "t97", "t98", "t99", "t9_0", "t9_1", "t9_10", "t9_11", "t9_12", "t9_13", "t9_14", "t9_15", "t9_2", "t9_3", "t9_4", "t9_5", "t9_6", "t9_7", "t9_8", "t9_9", "v10", "v11", "v12", "v13", "v14", "v15", "v8", "v9", "x0", "x1", "x10", "x11", "x12", "x13", "x14", "x17", "x18", "x19", "x2", "x20", "x21", "x22", "x23", "x24", "x25", "x26", "x27", "x28", "x29", "x3", "x30", "x4", "x5", "x6", "x7", "x8", "x9"], "seed": 133, "selfcheck": true, "selftest": false, "software_pipelining": false, "source_metadata": {"id": "mull_8192bits__45", "note": "Fold P plus Q shifted by 72 pairs and inject two overlapping blocks into the signed stream.", "parent": "mull_8192bits__43", "tags": "karatsuba, coefficient-domain, short9, grouped-projection, raw-edges, resident-cache, fixed-leaf-schedule, batched-carry, centered-s-projection, short9-three-degree-tiles, child-tail-cursors, public-scratch-saves, cross-mask, six-rows, raw-window, rotate, reuse-high, twice-three, keep-seeds, hankel, skew48, chain, seed, forward-high, ends, paired-io, both, joint, shared, join-inner, edge, third, band-sweep, forward, ahead-carry, acc, mix, bank-light, paired, stack, biased-leaf, guided, parent, segmented, fixed-carry, fold-bank, deposit, bank-pair, flat-heavy, common-diagonal"}, "stalls_first_attempt": 32, "timeout_seconds_per_solver_call": 5.0, "variable_size": true, "window_stage": {"allow_renaming": false, "estimate_performance": false, "factor": 230.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.516, "target_window_instructions": 3}, "workers": 6}
// Selfcheck passed. Callable correctness and speed are recorded in README.md.
// @id: mull_8192bits__45
// @tags: karatsuba, coefficient-domain, short9, grouped-projection, raw-edges, resident-cache, fixed-leaf-schedule, batched-carry, centered-s-projection, short9-three-degree-tiles, child-tail-cursors, public-scratch-saves, cross-mask, six-rows, raw-window, rotate, reuse-high, twice-three, keep-seeds, hankel, skew48, chain, seed, forward-high, ends, paired-io, both, joint, shared, join-inner, edge, third, band-sweep, forward, ahead-carry, acc, mix, bank-light, paired, stack, biased-leaf, guided, parent, segmented, fixed-carry, fold-bank, deposit, bank-pair, flat-heavy, common-diagonal
// @parent: mull_8192bits__43
// @note: Fold P plus Q shifted by 72 pairs and inject two overlapping blocks into the signed stream.
// @wide-recipe: wide-karatsuba short9-three-degree-tiles __43.sym.s 1c75b25a610046085dbd1189165dc53d041edb783aaafb17383b2b5f611d0bfa six-rows biased-leaf common-diagonal 1 2 1 48 -8 4 16 0 4 48 20 18 1 1 3456 3168 joint-issue 1 2 1 36 0 132 -48 -40 0 0 2 2 2 1 12 0 132 -48 -48 0 0 1 1 2 1 0 17 84 0 16 -24 -12 1 pair-delta 1 6 0 2 2 0 8 0 132 -48 -48 0 0 1 pair-deposit 1 24 32 18 0 17 60 -32 16 12 -12 1 project-upper 63 -4 0 -12 12 -16 0 0 24 8 0 132 -48 -48 0 0 1 light-order 0 0 0 32 1 -16 216 80 1 -12
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x17
// Source parent: mull/8192bits/sym/__43.sym.s; SHA-256: 1c75b25a610046085dbd1189165dc53d041edb783aaafb17383b2b5f611d0bfa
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
    sub sp, sp, #3456
    mov x23, sp
    sub x25, x25, #3456
    add x1, x23, #1152
    add x2, x23, #576
    add x3, x23, #1872
    add x4, x20, #513
    add x5, x21, #513
    str xzr, [x23, #3432]
    str xzr, [x23, #4280]
    str xzr, [x23, #5128]
    str xzr, [x23, #5976]
    str xzr, [x23, #6824]
    str xzr, [x23, #7672]
    str xzr, [x23, #8520]
    str xzr, [x23, #9368]
    bl .Lwk_pack_carry
    mov x0, x23
    mov x1, x23
    bl .Lwk_compute_q
    add x2, x25, #3456
    add x2, x2, #1152
    bl .Lwk_local_difference_pack
    mov x0, x23
    mov x1, x23
    bl .Lwk_compute
    bl .Ldifference_stream_carry
    add x3, x19, #1536
    mov x8, #512
    bl .Lwide_fused_tail
    add sp, sp, #3456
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
        ldp x15, x16, [x3, #0]          // *.............................
        adds x15, x15, x7               // *.............................
        adcs x16, x16, xzr              // *.............................
        stp x15, x16, [x3, #0]          // *.............................
        ldp x16, x15, [x3, #16]         // .*............................
        adcs x16, x16, xzr              // .*............................
        adcs x15, x15, xzr              // .*............................
        stp x16, x15, [x3, #16]         // .*............................
        ldp x16, x15, [x3, #32]         // ..*...........................
        adcs x16, x16, xzr              // ..*...........................
        adcs x15, x15, xzr              // ..*...........................
        stp x16, x15, [x3, #32]         // ..*...........................
        ldp x16, x15, [x3, #48]         // ...*..........................
        adcs x16, x16, xzr              // ...*..........................
        adcs x15, x15, xzr              // ...*..........................
        stp x16, x15, [x3, #48]         // ...*..........................
        ldp x16, x15, [x3, #64]         // ....*.........................
        adcs x16, x16, xzr              // ....*.........................
        adcs x15, x15, xzr              // ....*.........................
        stp x16, x15, [x3, #64]         // ....*.........................
        ldp x16, x15, [x3, #80]         // .....*........................
        adcs x16, x16, xzr              // .....*........................
        adcs x15, x15, xzr              // .....*........................
        stp x16, x15, [x3, #80]         // .....*........................
        ldp x16, x15, [x3, #96]         // ......*.......................
        adcs x16, x16, xzr              // ......*.......................
        adcs x15, x15, xzr              // ......*.......................
        stp x16, x15, [x3, #96]         // ......*.......................
        ldp x16, x15, [x3, #112]        // .......*......................
        adcs x16, x16, xzr              // .......*......................
        adcs x15, x15, xzr              // .......*......................
        stp x16, x15, [x3, #112]        // .......*......................
        adc x7, xzr, xzr                // ........*.....................

                                         // ------ cycle (expected) ------>
                                         // 0                        25
                                         // |------------------------|-----
        // ldp x15, x16, [x3, #0]        // *..............................
        // adds x15, x15, x7             // *..............................
        // adcs x16, x16, xzr            // *..............................
        // stp x15, x16, [x3, #0]        // *..............................
        // ldp x16, x15, [x3, #16]       // .*.............................
        // adcs x16, x16, xzr            // .*.............................
        // adcs x15, x15, xzr            // .*.............................
        // stp x16, x15, [x3, #16]       // .*.............................
        // ldp x16, x15, [x3, #32]       // ..*............................
        // adcs x16, x16, xzr            // ..*............................
        // adcs x15, x15, xzr            // ..*............................
        // stp x16, x15, [x3, #32]       // ..*............................
        // ldp x16, x15, [x3, #48]       // ...*...........................
        // adcs x16, x16, xzr            // ...*...........................
        // adcs x15, x15, xzr            // ...*...........................
        // stp x16, x15, [x3, #48]       // ...*...........................
        // ldp x16, x15, [x3, #64]       // ....*..........................
        // adcs x16, x16, xzr            // ....*..........................
        // adcs x15, x15, xzr            // ....*..........................
        // stp x16, x15, [x3, #64]       // ....*..........................
        // ldp x16, x15, [x3, #80]       // .....*.........................
        // adcs x16, x16, xzr            // .....*.........................
        // adcs x15, x15, xzr            // .....*.........................
        // stp x16, x15, [x3, #80]       // .....*.........................
        // ldp x16, x15, [x3, #96]       // ......*........................
        // adcs x16, x16, xzr            // ......*........................
        // adcs x15, x15, xzr            // ......*........................
        // stp x16, x15, [x3, #96]       // ......*........................
        // ldp x16, x15, [x3, #112]      // .......*.......................
        // adcs x16, x16, xzr            // .......*.......................
        // adcs x15, x15, xzr            // .......*.......................
        // stp x16, x15, [x3, #112]      // .......*.......................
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
        ldp x15, x16, [x3, #128]        // *.............................
        adds x15, x15, x7               // *.............................
        adcs x16, x16, xzr              // *.............................
        stp x15, x16, [x3, #128]        // *.............................
        ldp x16, x15, [x3, #144]        // .*............................
        adcs x16, x16, xzr              // .*............................
        adcs x15, x15, xzr              // .*............................
        stp x16, x15, [x3, #144]        // .*............................
        ldp x16, x15, [x3, #160]        // ..*...........................
        adcs x16, x16, xzr              // ..*...........................
        adcs x15, x15, xzr              // ..*...........................
        stp x16, x15, [x3, #160]        // ..*...........................
        ldp x16, x15, [x3, #176]        // ...*..........................
        adcs x16, x16, xzr              // ...*..........................
        adcs x15, x15, xzr              // ...*..........................
        stp x16, x15, [x3, #176]        // ...*..........................
        ldp x16, x15, [x3, #192]        // ....*.........................
        adcs x16, x16, xzr              // ....*.........................
        adcs x15, x15, xzr              // ....*.........................
        stp x16, x15, [x3, #192]        // ....*.........................
        ldp x16, x15, [x3, #208]        // .....*........................
        adcs x16, x16, xzr              // .....*........................
        adcs x15, x15, xzr              // .....*........................
        stp x16, x15, [x3, #208]        // .....*........................
        ldp x16, x15, [x3, #224]        // ......*.......................
        adcs x16, x16, xzr              // ......*.......................
        adcs x15, x15, xzr              // ......*.......................
        stp x16, x15, [x3, #224]        // ......*.......................
        ldp x16, x15, [x3, #240]        // .......*......................
        adcs x16, x16, xzr              // .......*......................
        adcs x15, x15, xzr              // .......*......................
        stp x16, x15, [x3, #240]        // .......*......................
        adc x7, xzr, xzr                // ........*.....................

                                         // ------ cycle (expected) ------>
                                         // 0                        25
                                         // |------------------------|-----
        // ldp x15, x16, [x3, #128]      // *..............................
        // adds x15, x15, x7             // *..............................
        // adcs x16, x16, xzr            // *..............................
        // stp x15, x16, [x3, #128]      // *..............................
        // ldp x16, x15, [x3, #144]      // .*.............................
        // adcs x16, x16, xzr            // .*.............................
        // adcs x15, x15, xzr            // .*.............................
        // stp x16, x15, [x3, #144]      // .*.............................
        // ldp x16, x15, [x3, #160]      // ..*............................
        // adcs x16, x16, xzr            // ..*............................
        // adcs x15, x15, xzr            // ..*............................
        // stp x16, x15, [x3, #160]      // ..*............................
        // ldp x16, x15, [x3, #176]      // ...*...........................
        // adcs x16, x16, xzr            // ...*...........................
        // adcs x15, x15, xzr            // ...*...........................
        // stp x16, x15, [x3, #176]      // ...*...........................
        // ldp x16, x15, [x3, #192]      // ....*..........................
        // adcs x16, x16, xzr            // ....*..........................
        // adcs x15, x15, xzr            // ....*..........................
        // stp x16, x15, [x3, #192]      // ....*..........................
        // ldp x16, x15, [x3, #208]      // .....*.........................
        // adcs x16, x16, xzr            // .....*.........................
        // adcs x15, x15, xzr            // .....*.........................
        // stp x16, x15, [x3, #208]      // .....*.........................
        // ldp x16, x15, [x3, #224]      // ......*........................
        // adcs x16, x16, xzr            // ......*........................
        // adcs x15, x15, xzr            // ......*........................
        // stp x16, x15, [x3, #224]      // ......*........................
        // ldp x16, x15, [x3, #240]      // .......*.......................
        // adcs x16, x16, xzr            // .......*.......................
        // adcs x15, x15, xzr            // .......*.......................
        // stp x16, x15, [x3, #240]      // .......*.......................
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
    add x25, sp, #3, lsl #12
    add x25, x25, #1440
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
    ldur d16, [x1, #0]
    ldur d17, [x1, #7]
    ldur q0, [x1, #127]
    ldur q29, [x1, #128]
    mov x2, x5
    ldur d30, [x2, #0]
    ldur d1, [x2, #7]
    ldur q2, [x2, #127]
    ldur q3, [x2, #128]
    adr x12, .Lwk_round_shifts
    ldr q31, [x12]
    ldp q12, q13, [x12, #16]
    ldp q14, q15, [x12, #48]
    ldp q22, q23, [x12, #80]
    ldp q24, q26, [x12, #112]
    zip1 v16.2d, v16.2d, v30.2d
    shl v4.2d, v16.2d, #3
    ushr v30.2d, v16.2d, #25
    trn1 v16.4s, v4.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    zip1 v17.2d, v17.2d, v1.2d
    shl v5.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #26
    trn1 v17.4s, v5.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v6.2d, v16.2d, v17.2d
    zip2 v4.2d, v16.2d, v17.2d
    add x10, x1, #256
    ldur q16, [x10, #-1]
    ldur q7, [x10, #0]
    ldur q8, [x10, #127]
    ldur q9, [x10, #128]
    add x11, x2, #256
    ldur q17, [x11, #-1]
    ldur q30, [x11, #0]
    ldur q10, [x11, #127]
    ldur q11, [x11, #128]
    addp v18.4s, v6.4s, v4.4s
    ushl v19.2d, v0.2d, v14.2d
    ushl v20.2d, v2.2d, v14.2d
    ushl v29.2d, v29.2d, v15.2d
    ushl v21.2d, v3.2d, v15.2d
    trn1 v1.4s, v19.4s, v29.4s
    trn1 v5.4s, v20.4s, v21.4s
    srshl v1.4s, v1.4s, v31.4s
    srshl v5.4s, v5.4s, v31.4s
    addp v25.4s, v1.4s, v5.4s
    ushl v16.2d, v16.2d, v22.2d
    ushl v17.2d, v17.2d, v22.2d
    str q4, [x8, #0]
    ushl v29.2d, v7.2d, v23.2d
    ushl v30.2d, v30.2d, v23.2d
    str q18, [x25, #0]
    trn1 v2.4s, v16.4s, v29.4s
    trn1 v27.4s, v17.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    srshl v28.4s, v27.4s, v31.4s
    addp v0.4s, v2.4s, v28.4s
    ldur q16, [x1, #13]
    ldur q17, [x2, #13]
    ldur q29, [x1, #14]
    ldur q30, [x2, #14]
    ushl v3.2d, v8.2d, v24.2d
    ushl v19.2d, v10.2d, v24.2d
    str q1, [x0, #144]
    ushl v20.2d, v9.2d, v26.2d
    ushl v21.2d, v11.2d, v26.2d
    str q25, [x25, #144]
    trn1 v3.4s, v3.4s, v20.4s
    trn1 v7.4s, v19.4s, v21.4s
    srshl v3.4s, v3.4s, v31.4s
    srshl v7.4s, v7.4s, v31.4s
    addp v11.4s, v3.4s, v7.4s
    ldur q27, [x1, #141]
    sub v8.4s, v1.4s, v6.4s
    ldur q10, [x2, #141]
    sub v9.4s, v3.4s, v2.4s
    ldur q20, [x1, #142]
    sub v19.4s, v2.4s, v6.4s
    ldur q21, [x2, #142]
    sub v1.4s, v3.4s, v1.4s
    str q28, [x8, #288]
    str q0, [x25, #288]
    str q3, [x0, #432]
    sub v3.4s, v9.4s, v8.4s
    str q11, [x25, #432]
    str q8, [x9, #0]
    sub v8.4s, v5.4s, v4.4s
    sub v4.4s, v28.4s, v4.4s
    sub v28.4s, v7.4s, v28.4s
    str q9, [x9, #144]
    sub v9.4s, v7.4s, v5.4s
    ushl v16.2d, v16.2d, v14.2d
    str q19, [x9, #288]
    sub v19.4s, v28.4s, v8.4s
    ushl v17.2d, v17.2d, v14.2d
    str q1, [x9, #432]
    ldur q1, [x10, #13]
    ushl v29.2d, v29.2d, v15.2d
    str q3, [x9, #576]
    ldur q3, [x11, #13]
    ushl v30.2d, v30.2d, v15.2d
    trn1 v16.4s, v16.4s, v29.4s
    ldur q29, [x10, #14]
    trn1 v17.4s, v17.4s, v30.4s
    ldur q30, [x11, #14]
    srshl v16.4s, v16.4s, v31.4s
    srshl v17.4s, v17.4s, v31.4s
    str q8, [x3, #0]
    sub v8.4s, v25.4s, v18.4s
    sub v18.4s, v0.4s, v18.4s
    sub v0.4s, v11.4s, v0.4s
    sub v11.4s, v11.4s, v25.4s
    ldur q25, [x10, #142]
    str q4, [x3, #288]
    ldur q4, [x11, #142]
    str q19, [x3, #576]
    ldur q19, [x10, #143]
    str q8, [x25, #576]
    ldur q8, [x11, #143]
    str q0, [x25, #720]
    addp v0.4s, v16.4s, v17.4s
    ushl v27.2d, v27.2d, v22.2d
    ushl v10.2d, v10.2d, v22.2d
    str q18, [x25, #864]
    ushl v18.2d, v20.2d, v23.2d
    ushl v20.2d, v21.2d, v23.2d
    str q11, [x25, #1008]
    trn1 v21.4s, v27.4s, v18.4s
    trn1 v11.4s, v10.4s, v20.4s
    srshl v27.4s, v21.4s, v31.4s
    srshl v18.4s, v11.4s, v31.4s
    addp v10.4s, v27.4s, v18.4s
    ushl v20.2d, v1.2d, v24.2d
    ushl v21.2d, v3.2d, v24.2d
    stp q6, q16, [x0, #0]
    ushl v29.2d, v29.2d, v26.2d
    ushl v30.2d, v30.2d, v26.2d
    str q0, [x25, #16]
    trn1 v11.4s, v20.4s, v29.4s
    trn1 v6.4s, v21.4s, v30.4s
    srshl v1.4s, v11.4s, v31.4s
    srshl v6.4s, v6.4s, v31.4s
    addp v3.4s, v1.4s, v6.4s
    ldur q20, [x1, #27]
    ldur q29, [x2, #27]
    ldur q21, [x1, #28]
    ldur q30, [x2, #28]
    ushl v11.2d, v25.2d, v12.2d
    ushl v25.2d, v4.2d, v12.2d
    stp q5, q18, [x8, #144]
    ushl v4.2d, v19.2d, v13.2d
    ushl v5.2d, v8.2d, v13.2d
    str q10, [x25, #160]
    trn1 v19.4s, v11.4s, v4.4s
    trn1 v8.4s, v25.4s, v5.4s
    srshl v11.4s, v19.4s, v31.4s
    srshl v4.4s, v8.4s, v31.4s
    addp v25.4s, v11.4s, v4.4s
    ldur q5, [x1, #155]
    ldur q19, [x2, #155]
    sub v8.4s, v27.4s, v16.4s
    sub v16.4s, v1.4s, v16.4s
    stp q2, q1, [x0, #288]
    ldur q2, [x1, #156]
    sub v1.4s, v11.4s, v1.4s
    str q3, [x25, #304]
    stp q7, q4, [x8, #432]
    ldur q7, [x2, #156]
    str q25, [x25, #448]
    str q8, [x9, #16]
    sub v8.4s, v1.4s, v8.4s
    ushl v20.2d, v20.2d, v22.2d
    str q1, [x9, #160]
    sub v1.4s, v11.4s, v27.4s
    ushl v29.2d, v29.2d, v22.2d
    str q16, [x9, #304]
    sub v16.4s, v18.4s, v17.4s
    sub v18.4s, v4.4s, v18.4s
    sub v4.4s, v4.4s, v6.4s
    ushl v21.2d, v21.2d, v23.2d
    str q1, [x9, #448]
    sub v1.4s, v6.4s, v17.4s
    ushl v30.2d, v30.2d, v23.2d
    str q8, [x9, #592]
    ldur q8, [x10, #28]
    trn1 v20.4s, v20.4s, v21.4s
    sub v21.4s, v4.4s, v16.4s
    trn1 v29.4s, v29.4s, v30.4s
    ldur q30, [x11, #28]
    srshl v20.4s, v20.4s, v31.4s
    srshl v29.4s, v29.4s, v31.4s
    stp q28, q4, [x3, #144]
    ldur q28, [x10, #29]
    ldur q4, [x11, #29]
    stp q9, q18, [x3, #432]
    sub v9.4s, v10.4s, v0.4s
    sub v18.4s, v25.4s, v3.4s
    sub v3.4s, v3.4s, v0.4s
    sub v0.4s, v25.4s, v10.4s
    ldur q25, [x10, #156]
    ldur q10, [x11, #156]
    str q9, [x25, #592]
    ldur q9, [x10, #157]
    str q18, [x25, #736]
    ldur q18, [x11, #157]
    ushl v5.2d, v5.2d, v24.2d
    ushl v19.2d, v19.2d, v24.2d
    str q3, [x25, #880]
    addp v3.4s, v20.4s, v29.4s
    ushl v2.2d, v2.2d, v26.2d
    ushl v7.2d, v7.2d, v26.2d
    str q0, [x25, #1024]
    trn1 v0.4s, v5.4s, v2.4s
    trn1 v5.4s, v19.4s, v7.4s
    srshl v2.4s, v0.4s, v31.4s
    srshl v5.4s, v5.4s, v31.4s
    addp v19.4s, v2.4s, v5.4s
    ushl v7.2d, v8.2d, v12.2d
    ushl v0.2d, v30.2d, v12.2d
    stp q17, q29, [x8, #16]
    ushl v8.2d, v28.2d, v13.2d
    ushl v30.2d, v4.2d, v13.2d
    str q3, [x25, #32]
    trn1 v17.4s, v7.4s, v8.4s
    trn1 v28.4s, v0.4s, v30.4s
    srshl v4.4s, v17.4s, v31.4s
    srshl v7.4s, v28.4s, v31.4s
    addp v8.4s, v4.4s, v7.4s
    ldur q0, [x1, #41]
    ldur q17, [x2, #41]
    ldur q30, [x1, #42]
    ldur q28, [x2, #42]
    ushl v25.2d, v25.2d, v14.2d
    ushl v10.2d, v10.2d, v14.2d
    stp q27, q2, [x0, #160]
    ushl v27.2d, v9.2d, v15.2d
    ushl v9.2d, v18.2d, v15.2d
    str q19, [x25, #176]
    trn1 v18.4s, v25.4s, v27.4s
    trn1 v25.4s, v10.4s, v9.4s
    srshl v27.4s, v18.4s, v31.4s
    srshl v10.4s, v25.4s, v31.4s
    addp v9.4s, v27.4s, v10.4s
    ldur q18, [x1, #170]
    sub v25.4s, v2.4s, v20.4s
    sub v2.4s, v27.4s, v2.4s
    stp q6, q7, [x8, #304]
    ldur q6, [x2, #170]
    str q8, [x25, #320]
    stp q11, q27, [x0, #448]
    sub v11.4s, v27.4s, v4.4s
    ldur q27, [x1, #171]
    str q9, [x25, #464]
    str q25, [x9, #32]
    sub v25.4s, v11.4s, v25.4s
    str q11, [x9, #176]
    sub v11.4s, v4.4s, v20.4s
    ushl v0.2d, v0.2d, v24.2d
    str q11, [x9, #320]
    ldur q11, [x2, #171]
    ushl v17.2d, v17.2d, v24.2d
    str q2, [x9, #464]
    sub v2.4s, v5.4s, v29.4s
    sub v29.4s, v7.4s, v29.4s
    sub v7.4s, v10.4s, v7.4s
    ushl v30.2d, v30.2d, v26.2d
    str q25, [x9, #608]
    sub v25.4s, v10.4s, v5.4s
    ushl v28.2d, v28.2d, v26.2d
    trn1 v0.4s, v0.4s, v30.4s
    sub v30.4s, v7.4s, v2.4s
    trn1 v17.4s, v17.4s, v28.4s
    ldur q28, [x10, #42]
    srshl v0.4s, v0.4s, v31.4s
    srshl v17.4s, v17.4s, v31.4s
    stp q16, q2, [x3, #16]
    ldur q16, [x11, #42]
    ldur q2, [x10, #43]
    stp q1, q29, [x3, #304]
    ldur q1, [x11, #43]
    sub v29.4s, v19.4s, v3.4s
    sub v3.4s, v8.4s, v3.4s
    sub v8.4s, v9.4s, v8.4s
    sub v9.4s, v9.4s, v19.4s
    ldur q19, [x10, #170]
    stp q21, q30, [x3, #592]
    ldur q21, [x11, #170]
    ldur q30, [x10, #171]
    str q29, [x25, #608]
    ldur q29, [x11, #171]
    str q8, [x25, #752]
    addp v8.4s, v0.4s, v17.4s
    ushl v18.2d, v18.2d, v12.2d
    ushl v6.2d, v6.2d, v12.2d
    str q3, [x25, #896]
    ushl v3.2d, v27.2d, v13.2d
    ushl v27.2d, v11.2d, v13.2d
    str q9, [x25, #1040]
    trn1 v11.4s, v18.4s, v3.4s
    trn1 v9.4s, v6.4s, v27.4s
    srshl v18.4s, v11.4s, v31.4s
    srshl v3.4s, v9.4s, v31.4s
    addp v9.4s, v18.4s, v3.4s
    ushl v6.2d, v28.2d, v14.2d
    ushl v27.2d, v16.2d, v14.2d
    stp q20, q0, [x0, #32]
    ushl v11.2d, v2.2d, v15.2d
    ushl v28.2d, v1.2d, v15.2d
    str q8, [x25, #48]
    trn1 v2.4s, v6.4s, v11.4s
    trn1 v6.4s, v27.4s, v28.4s
    srshl v2.4s, v2.4s, v31.4s
    srshl v6.4s, v6.4s, v31.4s
    addp v16.4s, v2.4s, v6.4s
    ldur q20, [x1, #56]
    ldur q1, [x2, #56]
    ldur q11, [x1, #57]
    ldur q27, [x2, #57]
    ushl v28.2d, v19.2d, v22.2d
    ushl v19.2d, v21.2d, v22.2d
    stp q5, q3, [x8, #176]
    ushl v21.2d, v30.2d, v23.2d
    ushl v30.2d, v29.2d, v23.2d
    str q9, [x25, #192]
    trn1 v5.4s, v28.4s, v21.4s
    trn1 v29.4s, v19.4s, v30.4s
    srshl v28.4s, v5.4s, v31.4s
    srshl v21.4s, v29.4s, v31.4s
    addp v19.4s, v28.4s, v21.4s
    ldur q30, [x1, #184]
    ldur q5, [x2, #184]
    sub v29.4s, v18.4s, v0.4s
    sub v0.4s, v2.4s, v0.4s
    stp q4, q2, [x0, #320]
    ldur q4, [x1, #185]
    sub v2.4s, v28.4s, v2.4s
    str q16, [x25, #336]
    stp q10, q21, [x8, #464]
    ldur q10, [x2, #185]
    str q19, [x25, #480]
    str q29, [x9, #48]
    sub v29.4s, v2.4s, v29.4s
    ushl v20.2d, v20.2d, v12.2d
    str q2, [x9, #192]
    sub v2.4s, v28.4s, v18.4s
    ushl v1.2d, v1.2d, v12.2d
    str q0, [x9, #336]
    sub v0.4s, v3.4s, v17.4s
    sub v3.4s, v21.4s, v3.4s
    sub v21.4s, v21.4s, v6.4s
    ushl v11.2d, v11.2d, v13.2d
    str q2, [x9, #480]
    sub v2.4s, v6.4s, v17.4s
    ushl v27.2d, v27.2d, v13.2d
    str q29, [x9, #624]
    ldur q29, [x10, #56]
    trn1 v20.4s, v20.4s, v11.4s
    sub v11.4s, v21.4s, v0.4s
    trn1 v1.4s, v1.4s, v27.4s
    ldur q27, [x11, #56]
    srshl v20.4s, v20.4s, v31.4s
    srshl v1.4s, v1.4s, v31.4s
    stp q7, q21, [x3, #176]
    ldur q7, [x10, #57]
    ldur q21, [x11, #57]
    stp q25, q3, [x3, #464]
    sub v25.4s, v9.4s, v8.4s
    sub v3.4s, v19.4s, v16.4s
    sub v16.4s, v16.4s, v8.4s
    sub v8.4s, v19.4s, v9.4s
    ldur q19, [x10, #184]
    ldur q9, [x11, #184]
    str q25, [x25, #624]
    ldur q25, [x10, #185]
    str q3, [x25, #768]
    ldur q3, [x11, #185]
    ushl v30.2d, v30.2d, v14.2d
    ushl v5.2d, v5.2d, v14.2d
    str q16, [x25, #912]
    addp v16.4s, v20.4s, v1.4s
    ushl v4.2d, v4.2d, v15.2d
    ushl v10.2d, v10.2d, v15.2d
    str q8, [x25, #1056]
    trn1 v8.4s, v30.4s, v4.4s
    trn1 v5.4s, v5.4s, v10.4s
    srshl v30.4s, v8.4s, v31.4s
    srshl v5.4s, v5.4s, v31.4s
    addp v4.4s, v30.4s, v5.4s
    ushl v10.2d, v29.2d, v22.2d
    ushl v8.2d, v27.2d, v22.2d
    stp q17, q1, [x8, #48]
    ushl v29.2d, v7.2d, v23.2d
    ushl v27.2d, v21.2d, v23.2d
    str q16, [x25, #64]
    trn1 v17.4s, v10.4s, v29.4s
    trn1 v7.4s, v8.4s, v27.4s
    srshl v21.4s, v17.4s, v31.4s
    srshl v10.4s, v7.4s, v31.4s
    addp v29.4s, v21.4s, v10.4s
    ldur q8, [x1, #70]
    ldur q17, [x2, #70]
    ldur q27, [x1, #71]
    ldur q7, [x2, #71]
    ushl v19.2d, v19.2d, v24.2d
    ushl v9.2d, v9.2d, v24.2d
    stp q18, q30, [x0, #192]
    ushl v18.2d, v25.2d, v26.2d
    ushl v25.2d, v3.2d, v26.2d
    str q4, [x25, #208]
    trn1 v3.4s, v19.4s, v18.4s
    trn1 v19.4s, v9.4s, v25.4s
    srshl v3.4s, v3.4s, v31.4s
    srshl v18.4s, v19.4s, v31.4s
    addp v9.4s, v3.4s, v18.4s
    ldur q25, [x1, #198]
    sub v19.4s, v30.4s, v20.4s
    sub v30.4s, v3.4s, v30.4s
    stp q6, q10, [x8, #336]
    ldur q6, [x2, #198]
    str q29, [x25, #352]
    stp q28, q3, [x0, #480]
    sub v28.4s, v3.4s, v21.4s
    ldur q3, [x1, #199]
    str q9, [x25, #496]
    str q19, [x9, #64]
    sub v19.4s, v28.4s, v19.4s
    str q28, [x9, #208]
    sub v28.4s, v21.4s, v20.4s
    ushl v8.2d, v8.2d, v14.2d
    str q28, [x9, #352]
    ldur q28, [x2, #199]
    ushl v17.2d, v17.2d, v14.2d
    str q30, [x9, #496]
    sub v30.4s, v5.4s, v1.4s
    sub v1.4s, v10.4s, v1.4s
    sub v10.4s, v18.4s, v10.4s
    ushl v27.2d, v27.2d, v15.2d
    str q19, [x9, #640]
    sub v19.4s, v18.4s, v5.4s
    ushl v7.2d, v7.2d, v15.2d
    trn1 v8.4s, v8.4s, v27.4s
    sub v27.4s, v10.4s, v30.4s
    trn1 v17.4s, v17.4s, v7.4s
    ldur q7, [x10, #70]
    srshl v8.4s, v8.4s, v31.4s
    srshl v17.4s, v17.4s, v31.4s
    stp q0, q30, [x3, #48]
    ldur q0, [x11, #70]
    ldur q30, [x10, #71]
    stp q2, q1, [x3, #336]
    ldur q2, [x11, #71]
    sub v1.4s, v4.4s, v16.4s
    sub v16.4s, v29.4s, v16.4s
    sub v29.4s, v9.4s, v29.4s
    sub v9.4s, v9.4s, v4.4s
    ldur q4, [x10, #199]
    stp q11, q27, [x3, #624]
    ldur q11, [x11, #199]
    ldur q27, [x10, #200]
    str q1, [x25, #640]
    ldur q1, [x11, #200]
    str q29, [x25, #784]
    addp v29.4s, v8.4s, v17.4s
    ushl v25.2d, v25.2d, v22.2d
    ushl v6.2d, v6.2d, v22.2d
    str q16, [x25, #928]
    ushl v16.2d, v3.2d, v23.2d
    ushl v3.2d, v28.2d, v23.2d
    str q9, [x25, #1072]
    trn1 v28.4s, v25.4s, v16.4s
    trn1 v9.4s, v6.4s, v3.4s
    srshl v25.4s, v28.4s, v31.4s
    srshl v16.4s, v9.4s, v31.4s
    addp v9.4s, v25.4s, v16.4s
    ushl v6.2d, v7.2d, v24.2d
    ushl v3.2d, v0.2d, v24.2d
    stp q20, q8, [x0, #64]
    ushl v28.2d, v30.2d, v26.2d
    ushl v30.2d, v2.2d, v26.2d
    str q29, [x25, #80]
    trn1 v2.4s, v6.4s, v28.4s
    trn1 v6.4s, v3.4s, v30.4s
    srshl v2.4s, v2.4s, v31.4s
    srshl v6.4s, v6.4s, v31.4s
    addp v7.4s, v2.4s, v6.4s
    ldur q0, [x1, #84]
    ldur q20, [x2, #84]
    ldur q28, [x1, #85]
    ldur q30, [x2, #85]
    ushl v3.2d, v4.2d, v12.2d
    ushl v4.2d, v11.2d, v12.2d
    stp q5, q16, [x8, #208]
    ushl v11.2d, v27.2d, v13.2d
    ushl v5.2d, v1.2d, v13.2d
    str q9, [x25, #224]
    trn1 v3.4s, v3.4s, v11.4s
    trn1 v27.4s, v4.4s, v5.4s
    srshl v3.4s, v3.4s, v31.4s
    srshl v1.4s, v27.4s, v31.4s
    addp v11.4s, v3.4s, v1.4s
    ldur q4, [x1, #212]
    ldur q5, [x2, #212]
    sub v27.4s, v25.4s, v8.4s
    sub v8.4s, v2.4s, v8.4s
    stp q21, q2, [x0, #352]
    ldur q21, [x1, #213]
    sub v2.4s, v3.4s, v2.4s
    str q7, [x25, #368]
    stp q18, q1, [x8, #496]
    ldur q18, [x2, #213]
    str q11, [x25, #512]
    str q27, [x9, #80]
    sub v27.4s, v2.4s, v27.4s
    ushl v0.2d, v0.2d, v22.2d
    str q2, [x9, #224]
    sub v2.4s, v3.4s, v25.4s
    ushl v20.2d, v20.2d, v22.2d
    str q8, [x9, #368]
    sub v8.4s, v16.4s, v17.4s
    sub v16.4s, v1.4s, v16.4s
    sub v1.4s, v1.4s, v6.4s
    ushl v28.2d, v28.2d, v23.2d
    str q2, [x9, #512]
    sub v2.4s, v6.4s, v17.4s
    ushl v30.2d, v30.2d, v23.2d
    str q27, [x9, #656]
    ldur q27, [x10, #85]
    trn1 v0.4s, v0.4s, v28.4s
    sub v28.4s, v1.4s, v8.4s
    trn1 v20.4s, v20.4s, v30.4s
    ldur q30, [x11, #85]
    srshl v0.4s, v0.4s, v31.4s
    srshl v20.4s, v20.4s, v31.4s
    stp q10, q1, [x3, #208]
    ldur q10, [x10, #86]
    ldur q1, [x11, #86]
    stp q19, q16, [x3, #496]
    sub v19.4s, v9.4s, v29.4s
    sub v16.4s, v11.4s, v7.4s
    sub v7.4s, v7.4s, v29.4s
    sub v29.4s, v11.4s, v9.4s
    ldur q11, [x10, #213]
    ldur q9, [x11, #213]
    str q19, [x25, #656]
    ldur q19, [x10, #214]
    str q16, [x25, #800]
    ldur q16, [x11, #214]
    ushl v4.2d, v4.2d, v24.2d
    ushl v5.2d, v5.2d, v24.2d
    str q7, [x25, #944]
    addp v7.4s, v0.4s, v20.4s
    ushl v21.2d, v21.2d, v26.2d
    ushl v18.2d, v18.2d, v26.2d
    str q29, [x25, #1088]
    trn1 v29.4s, v4.4s, v21.4s
    trn1 v5.4s, v5.4s, v18.4s
    srshl v4.4s, v29.4s, v31.4s
    srshl v5.4s, v5.4s, v31.4s
    addp v21.4s, v4.4s, v5.4s
    ushl v18.2d, v27.2d, v12.2d
    ushl v29.2d, v30.2d, v12.2d
    stp q17, q20, [x8, #80]
    ushl v27.2d, v10.2d, v13.2d
    ushl v30.2d, v1.2d, v13.2d
    str q7, [x25, #96]
    trn1 v17.4s, v18.4s, v27.4s
    trn1 v10.4s, v29.4s, v30.4s
    srshl v1.4s, v17.4s, v31.4s
    srshl v18.4s, v10.4s, v31.4s
    addp v10.4s, v1.4s, v18.4s
    ldur q27, [x1, #98]
    ldur q17, [x2, #98]
    ldur q29, [x1, #99]
    ldur q30, [x2, #99]
    ushl v11.2d, v11.2d, v14.2d
    ushl v9.2d, v9.2d, v14.2d
    stp q25, q4, [x0, #224]
    ushl v25.2d, v19.2d, v15.2d
    ushl v19.2d, v16.2d, v15.2d
    str q21, [x25, #240]
    trn1 v16.4s, v11.4s, v25.4s
    trn1 v11.4s, v9.4s, v19.4s
    srshl v25.4s, v16.4s, v31.4s
    srshl v9.4s, v11.4s, v31.4s
    addp v11.4s, v25.4s, v9.4s
    ldur q16, [x1, #227]
    sub v19.4s, v4.4s, v0.4s
    sub v4.4s, v25.4s, v4.4s
    stp q6, q18, [x8, #368]
    ldur q6, [x2, #227]
    str q10, [x25, #384]
    stp q3, q25, [x0, #512]
    sub v3.4s, v25.4s, v1.4s
    ldur q25, [x1, #228]
    str q11, [x25, #528]
    str q19, [x9, #96]
    sub v19.4s, v3.4s, v19.4s
    str q3, [x9, #240]
    sub v3.4s, v1.4s, v0.4s
    ushl v27.2d, v27.2d, v24.2d
    str q3, [x9, #384]
    ldur q3, [x2, #228]
    ushl v17.2d, v17.2d, v24.2d
    sub v24.4s, v5.4s, v20.4s
    sub v20.4s, v18.4s, v20.4s
    sub v18.4s, v9.4s, v18.4s
    str q4, [x9, #528]
    sub v4.4s, v9.4s, v5.4s
    ushl v29.2d, v29.2d, v26.2d
    str q19, [x9, #672]
    sub v19.4s, v18.4s, v24.4s
    ushl v30.2d, v30.2d, v26.2d
    ldur q26, [x10, #99]
    trn1 v27.4s, v27.4s, v29.4s
    ldur q29, [x11, #99]
    trn1 v17.4s, v17.4s, v30.4s
    ldur q30, [x10, #100]
    srshl v27.4s, v27.4s, v31.4s
    srshl v17.4s, v17.4s, v31.4s
    stp q8, q24, [x3, #80]
    ldur q8, [x11, #100]
    sub v24.4s, v21.4s, v7.4s
    sub v7.4s, v10.4s, v7.4s
    sub v10.4s, v11.4s, v10.4s
    sub v21.4s, v11.4s, v21.4s
    ldur q11, [x10, #227]
    stp q2, q20, [x3, #368]
    ldur q2, [x11, #227]
    ldur q20, [x10, #228]
    stp q28, q19, [x3, #656]
    ldur q28, [x11, #228]
    addp v19.4s, v27.4s, v17.4s
    str q24, [x25, #672]
    str q10, [x25, #816]
    ushl v16.2d, v16.2d, v12.2d
    ushl v24.2d, v6.2d, v12.2d
    str q7, [x25, #960]
    ushl v10.2d, v25.2d, v13.2d
    ushl v6.2d, v3.2d, v13.2d
    str q21, [x25, #1104]
    trn1 v7.4s, v16.4s, v10.4s
    trn1 v25.4s, v24.4s, v6.4s
    srshl v3.4s, v7.4s, v31.4s
    srshl v21.4s, v25.4s, v31.4s
    addp v16.4s, v3.4s, v21.4s
    ushl v10.2d, v26.2d, v14.2d
    ushl v24.2d, v29.2d, v14.2d
    stp q0, q27, [x0, #96]
    ushl v29.2d, v30.2d, v15.2d
    ushl v30.2d, v8.2d, v15.2d
    str q19, [x25, #112]
    trn1 v6.4s, v10.4s, v29.4s
    trn1 v7.4s, v24.4s, v30.4s
    srshl v25.4s, v6.4s, v31.4s
    srshl v6.4s, v7.4s, v31.4s
    addp v10.4s, v25.4s, v6.4s
    ldur q26, [x1, #113]
    ldur q0, [x2, #113]
    ldur q29, [x1, #114]
    ldur q30, [x2, #114]
    ushl v8.2d, v11.2d, v22.2d
    ushl v24.2d, v2.2d, v22.2d
    stp q5, q21, [x8, #240]
    ushl v7.2d, v20.2d, v23.2d
    ushl v11.2d, v28.2d, v23.2d
    str q16, [x25, #256]
    trn1 v2.4s, v8.4s, v7.4s
    trn1 v7.4s, v24.4s, v11.4s
    srshl v5.4s, v2.4s, v31.4s
    srshl v7.4s, v7.4s, v31.4s
    addp v11.4s, v5.4s, v7.4s
    ldur q20, [x1, #241]
    sub v28.4s, v3.4s, v27.4s
    ldur q8, [x2, #241]
    sub v24.4s, v5.4s, v25.4s
    ldur q2, [x1, #242]
    sub v27.4s, v25.4s, v27.4s
    stp q1, q25, [x0, #384]
    ldur q1, [x2, #242]
    sub v25.4s, v5.4s, v3.4s
    str q10, [x25, #400]
    stp q9, q7, [x8, #528]
    sub v9.4s, v24.4s, v28.4s
    str q11, [x25, #544]
    str q28, [x9, #112]
    sub v28.4s, v21.4s, v17.4s
    sub v21.4s, v7.4s, v21.4s
    sub v7.4s, v7.4s, v6.4s
    ushl v26.2d, v26.2d, v12.2d
    str q24, [x9, #256]
    sub v24.4s, v6.4s, v17.4s
    ushl v0.2d, v0.2d, v12.2d
    sub v12.4s, v7.4s, v28.4s
    str q27, [x9, #400]
    ldur q27, [x10, #113]
    ushl v29.2d, v29.2d, v13.2d
    str q25, [x9, #544]
    ldur q25, [x11, #113]
    ushl v30.2d, v30.2d, v13.2d
    sub v13.4s, v16.4s, v19.4s
    sub v19.4s, v10.4s, v19.4s
    sub v10.4s, v11.4s, v10.4s
    sub v11.4s, v11.4s, v16.4s
    ldur q16, [x10, #114]
    str q9, [x9, #688]
    ldur q9, [x11, #114]
    trn1 v26.4s, v26.4s, v29.4s
    ldur d29, [x10, #242]
    trn1 v0.4s, v0.4s, v30.4s
    ldur d30, [x11, #242]
    srshl v26.4s, v26.4s, v31.4s
    srshl v0.4s, v0.4s, v31.4s
    stp q18, q7, [x3, #240]
    ldur d18, [x10, #249]
    addp v7.4s, v26.4s, v0.4s
    stp q4, q21, [x3, #528]
    ldur d4, [x11, #249]
    str q13, [x25, #688]
    str q10, [x25, #832]
    ushl v21.2d, v20.2d, v14.2d
    str q19, [x25, #976]
    ushl v13.2d, v8.2d, v14.2d
    ushl v10.2d, v2.2d, v15.2d
    str q11, [x25, #1120]
    ushl v20.2d, v1.2d, v15.2d
    trn1 v1.4s, v21.4s, v10.4s
    trn1 v19.4s, v13.4s, v20.4s
    srshl v1.4s, v1.4s, v31.4s
    srshl v8.4s, v19.4s, v31.4s
    addp v14.4s, v1.4s, v8.4s
    str q26, [x0, #128]
    ushl v2.2d, v27.2d, v22.2d
    stp q17, q0, [x8, #112]
    ushl v17.2d, v25.2d, v22.2d
    ushl v11.2d, v16.2d, v23.2d
    str q7, [x25, #128]
    ushl v15.2d, v9.2d, v23.2d
    trn1 v2.4s, v2.4s, v11.4s
    trn1 v21.4s, v17.4s, v15.4s
    srshl v2.4s, v2.4s, v31.4s
    srshl v10.4s, v21.4s, v31.4s
    addp v13.4s, v2.4s, v10.4s
    zip1 v16.2d, v29.2d, v30.2d
    ushr v29.2d, v16.2d, #3
    stp q3, q1, [x0, #256]
    ushr v30.2d, v16.2d, #31
    str q8, [x8, #272]
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    str q14, [x25, #272]
    zip1 v17.2d, v18.2d, v4.2d
    ushr v29.2d, v17.2d, #4
    ushr v30.2d, v17.2d, #32
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v3.2d, v16.2d, v17.2d
    zip2 v20.2d, v16.2d, v17.2d
    addp v11.4s, v3.4s, v20.4s
    str q2, [x0, #416]
    sub v16.4s, v1.4s, v26.4s
    stp q6, q10, [x8, #400]
    sub v17.4s, v3.4s, v2.4s
    sub v18.4s, v2.4s, v26.4s
    str q13, [x25, #416]
    sub v19.4s, v3.4s, v1.4s
    sub v27.4s, v17.4s, v16.4s
    sub v25.4s, v8.4s, v0.4s
    sub v22.4s, v20.4s, v10.4s
    sub v9.4s, v10.4s, v0.4s
    sub v23.4s, v20.4s, v8.4s
    sub v15.4s, v22.4s, v25.4s
    stp q5, q3, [x0, #544]
    sub v21.4s, v14.4s, v7.4s
    str q20, [x8, #560]
    sub v4.4s, v11.4s, v13.4s
    str q11, [x25, #560]
    sub v29.4s, v13.4s, v7.4s
    sub v30.4s, v11.4s, v14.4s
    str q16, [x9, #128]
    str q17, [x9, #272]
    str q18, [x9, #416]
    str q19, [x9, #560]
    str q27, [x9, #704]
    stp q28, q25, [x3, #112]
    str q22, [x3, #272]
    stp q24, q9, [x3, #400]
    str q23, [x3, #560]
    stp q12, q15, [x3, #688]
    str q21, [x25, #704]
    str q4, [x25, #848]
    str q29, [x25, #992]
    str q30, [x25, #1136]
    ret
.p2align 5
.Lwk_pack_carry:
    ldur q16, [x4, #-1]
    ldur q17, [x4, #0]
    ldur q0, [x4, #127]
    ldur q29, [x4, #128]
    ldur q30, [x5, #-1]
    ldur q1, [x5, #0]
    ldur q2, [x5, #127]
    ldur q3, [x5, #128]
    add x9, x23, #3456
    mov x10, #0
    mov x11, #0
    mov x12, #0
    add x27, x22, #1280
    sub x25, x25, #3168
    add x24, x9, #2848
    ldp x15, x13, [x24, #-256]
    add x26, x24, #432
    ldp x17, x20, [x26, #-128]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x0, x15, x16
    ldp x15, x11, [x24, #-240]
    add x10, x0, x10, asr #57
    and x21, x10, #0x1ffffffffffffff
    and x28, x10, #0x1ffffffffffffff
    sub x16, x20, x15
    ldp x17, x20, [x26, #-112]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x0, x15, x16
    adr x8, .Lwk_round_shifts
    ldr q31, [x8]
    ldp q12, q13, [x8, #16]
    ldp q14, q15, [x8, #48]
    ldp q22, q23, [x8, #80]
    ldp q24, q26, [x8, #112]
    ldp x15, x13, [x24, #-224]
    add x10, x0, x10, asr #57
    orr x22, x21, x10, lsl #57
    ubfx x21, x10, #7, #50
    and x29, x10, #0x1ffffffffffffff
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    ushl v16.2d, v16.2d, v12.2d
    add x15, x15, x12, asr #28
    ushl v30.2d, v30.2d, v12.2d
    ushl v17.2d, v17.2d, v13.2d
    add x0, x15, x16
    ushl v1.2d, v1.2d, v13.2d
    ldp x15, x11, [x24, #-208]
    trn1 v6.4s, v16.4s, v17.4s
    add x10, x0, x10, asr #57
    trn1 v4.4s, v30.4s, v1.4s
    orr x21, x21, x10, lsl #50
    srshl v6.4s, v6.4s, v31.4s
    add x6, x4, #256
    ldur q16, [x6, #-1]
    ldur q7, [x6, #0]
    ldur q8, [x6, #127]
    ldur q9, [x6, #128]
    sub x16, x20, x15
    srshl v4.4s, v4.4s, v31.4s
    addp v18.4s, v6.4s, v4.4s
    ldp x17, x20, [x26, #-96]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x7, x5, #256
    ldur q17, [x7, #-1]
    ldur q30, [x7, #0]
    ldur q10, [x7, #127]
    ldur q11, [x7, #128]
    add x15, x15, x14, asr #28
    add x0, x15, x16
    ldp x15, x13, [x24, #-192]
    ushl v19.2d, v0.2d, v14.2d
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    ushl v20.2d, v2.2d, v14.2d
    sub x14, x16, x13
    ushl v29.2d, v29.2d, v15.2d
    ubfiz x16, x14, #29, #28
    ushl v21.2d, v3.2d, v15.2d
    add x15, x15, x12, asr #28
    trn1 v1.4s, v19.4s, v29.4s
    stp x28, x29, [x27, #-128]
    and x28, x10, #0x1ffffffffffffff
    trn1 v5.4s, v20.4s, v21.4s
    srshl v1.4s, v1.4s, v31.4s
    srshl v5.4s, v5.4s, v31.4s
    addp v25.4s, v1.4s, v5.4s
    ushl v16.2d, v16.2d, v22.2d
    ushl v17.2d, v17.2d, v22.2d
    ushl v29.2d, v7.2d, v23.2d
    ushl v30.2d, v30.2d, v23.2d
    stp x22, x21, [x19, #0]
    ubfx x21, x10, #14, #43
    add x10, x0, x10, asr #57
    orr x22, x21, x10, lsl #43
    ubfx x21, x10, #21, #36
    and x29, x10, #0x1ffffffffffffff
    add x0, x15, x16
    ldp x15, x11, [x24, #-176]
    add x10, x0, x10, asr #57
    orr x21, x21, x10, lsl #36
    sub x16, x20, x15
    ldp x17, x20, [x26, #-80]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    str q4, [x2, #0]
    trn1 v2.4s, v16.4s, v29.4s
    ldur q16, [x4, #13]
    ldur q29, [x4, #14]
    add x15, x15, x14, asr #28
    trn1 v27.4s, v17.4s, v30.4s
    ldur q17, [x5, #13]
    ldur q30, [x5, #14]
    add x0, x15, x16
    srshl v2.4s, v2.4s, v31.4s
    str q18, [x25, #0]
    ldp x15, x13, [x24, #-160]
    srshl v28.4s, v27.4s, v31.4s
    ldur q27, [x4, #141]
    addp v0.4s, v2.4s, v28.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ushl v3.2d, v8.2d, v24.2d
    sub v8.4s, v1.4s, v6.4s
    ubfiz x16, x14, #29, #28
    ushl v19.2d, v10.2d, v24.2d
    ldur q10, [x5, #141]
    add x15, x15, x12, asr #28
    stp x28, x29, [x27, #-112]
    and x28, x10, #0x1ffffffffffffff
    ushl v20.2d, v9.2d, v26.2d
    ushl v21.2d, v11.2d, v26.2d
    str q1, [x23, #144]
    trn1 v3.4s, v3.4s, v20.4s
    ldur q20, [x4, #142]
    trn1 v7.4s, v19.4s, v21.4s
    ldur q21, [x5, #142]
    sub v19.4s, v2.4s, v6.4s
    srshl v3.4s, v3.4s, v31.4s
    sub v9.4s, v3.4s, v2.4s
    sub v1.4s, v3.4s, v1.4s
    str q25, [x25, #144]
    srshl v7.4s, v7.4s, v31.4s
    addp v11.4s, v3.4s, v7.4s
    stp x22, x21, [x19, #16]
    ubfx x21, x10, #28, #29
    add x10, x0, x10, asr #57
    orr x22, x21, x10, lsl #29
    ubfx x21, x10, #35, #22
    and x29, x10, #0x1ffffffffffffff
    add x0, x15, x16
    ldp x15, x11, [x24, #-144]
    add x10, x0, x10, asr #57
    orr x21, x21, x10, lsl #22
    sub x16, x20, x15
    ldp x17, x20, [x26, #-64]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x0, x15, x16
    ldp x15, x13, [x24, #-128]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    str q28, [x2, #288]
    add x15, x15, x12, asr #28
    str q0, [x25, #288]
    stp x28, x29, [x27, #-96]
    and x28, x10, #0x1ffffffffffffff
    str q3, [x23, #432]
    sub v3.4s, v9.4s, v8.4s
    str q11, [x25, #432]
    str q8, [x1, #0]
    sub v8.4s, v5.4s, v4.4s
    sub v4.4s, v28.4s, v4.4s
    sub v28.4s, v7.4s, v28.4s
    ushl v16.2d, v16.2d, v14.2d
    str q9, [x1, #144]
    sub v9.4s, v7.4s, v5.4s
    ushl v17.2d, v17.2d, v14.2d
    stp x22, x21, [x19, #32]
    ubfx x21, x10, #42, #15
    add x10, x0, x10, asr #57
    orr x22, x21, x10, lsl #15
    ubfx x21, x10, #49, #8
    and x29, x10, #0x1ffffffffffffff
    add x0, x15, x16
    ldp x15, x11, [x24, #-112]
    add x10, x0, x10, asr #57
    orr x21, x21, x10, lsl #8
    sub x16, x20, x15
    ldp x17, x20, [x26, #-48]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    str q19, [x1, #288]
    sub v19.4s, v28.4s, v8.4s
    add x15, x15, x14, asr #28
    ushl v29.2d, v29.2d, v15.2d
    add x0, x15, x16
    ldp x15, x13, [x24, #-96]
    str q1, [x1, #432]
    ldur q1, [x6, #13]
    ushl v30.2d, v30.2d, v15.2d
    trn1 v16.4s, v16.4s, v29.4s
    ldur q29, [x6, #14]
    str q3, [x1, #576]
    ldur q3, [x7, #13]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    trn1 v17.4s, v17.4s, v30.4s
    ldur q30, [x7, #14]
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    srshl v16.4s, v16.4s, v31.4s
    add x15, x15, x12, asr #28
    srshl v17.4s, v17.4s, v31.4s
    stp x28, x29, [x27, #-80]
    and x28, x10, #0x1ffffffffffffff
    str q8, [x3, #0]
    sub v8.4s, v25.4s, v18.4s
    sub v18.4s, v0.4s, v18.4s
    sub v0.4s, v11.4s, v0.4s
    sub v11.4s, v11.4s, v25.4s
    ldur q25, [x6, #142]
    str q4, [x3, #288]
    ldur q4, [x7, #142]
    stp x22, x21, [x19, #48]
    ubfx x21, x10, #56, #1
    add x10, x0, x10, asr #57
    bfi x21, x10, #1, #57
    and x29, x10, #0x1ffffffffffffff
    add x0, x15, x16
    ldp x15, x11, [x24, #-80]
    add x10, x0, x10, asr #57
    orr x22, x21, x10, lsl #58
    ubfx x21, x10, #6, #51
    sub x16, x20, x15
    ldp x17, x20, [x26, #-32]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x0, x15, x16
    ldp x15, x13, [x24, #-64]
    str q19, [x3, #576]
    ldur q19, [x6, #143]
    str q8, [x25, #576]
    ldur q8, [x7, #143]
    ushl v27.2d, v27.2d, v22.2d
    sub x16, x17, x15
    ushl v10.2d, v10.2d, v22.2d
    str q0, [x25, #720]
    addp v0.4s, v16.4s, v17.4s
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    str q18, [x25, #864]
    ushl v18.2d, v20.2d, v23.2d
    ushl v20.2d, v21.2d, v23.2d
    trn1 v21.4s, v27.4s, v18.4s
    add x15, x15, x12, asr #28
    stp x28, x29, [x27, #-64]
    and x28, x10, #0x1ffffffffffffff
    add x10, x0, x10, asr #57
    orr x21, x21, x10, lsl #51
    and x29, x10, #0x1ffffffffffffff
    add x0, x15, x16
    srshl v27.4s, v21.4s, v31.4s
    str q11, [x25, #1008]
    trn1 v11.4s, v10.4s, v20.4s
    ldp x15, x11, [x24, #-48]
    srshl v18.4s, v11.4s, v31.4s
    addp v10.4s, v27.4s, v18.4s
    ushl v20.2d, v1.2d, v24.2d
    ushl v21.2d, v3.2d, v24.2d
    sub x16, x20, x15
    ldp x17, x20, [x26, #-16]
    ushl v29.2d, v29.2d, v26.2d
    add x15, x15, x13, lsl #1
    ushl v30.2d, v30.2d, v26.2d
    sub x12, x16, x11
    stp q6, q16, [x23, #0]
    ubfiz x16, x12, #29, #28
    trn1 v11.4s, v20.4s, v29.4s
    ldur q20, [x4, #27]
    ldur q29, [x5, #27]
    add x15, x15, x14, asr #28
    trn1 v6.4s, v21.4s, v30.4s
    ldur q21, [x4, #28]
    ldur q30, [x5, #28]
    srshl v1.4s, v11.4s, v31.4s
    str q0, [x25, #16]
    srshl v6.4s, v6.4s, v31.4s
    addp v3.4s, v1.4s, v6.4s
    stp x22, x21, [x19, #64]
    ubfx x21, x10, #13, #44
    add x10, x0, x10, asr #57
    orr x22, x21, x10, lsl #44
    ubfx x21, x10, #20, #37
    add x0, x15, x16
    ldp x15, x13, [x24, #-32]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    ushl v11.2d, v25.2d, v12.2d
    sub x14, x16, x13
    ushl v25.2d, v4.2d, v12.2d
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    stp x28, x29, [x27, #-48]
    and x28, x10, #0x1ffffffffffffff
    add x10, x0, x10, asr #57
    orr x21, x21, x10, lsl #37
    and x29, x10, #0x1ffffffffffffff
    ushl v4.2d, v19.2d, v13.2d
    add x0, x15, x16
    ldp x15, x11, [x24, #-16]
    stp q5, q18, [x2, #144]
    ushl v5.2d, v8.2d, v13.2d
    trn1 v19.4s, v11.4s, v4.4s
    trn1 v8.4s, v25.4s, v5.4s
    ldur q5, [x4, #155]
    srshl v11.4s, v19.4s, v31.4s
    ldur q19, [x5, #155]
    str q10, [x25, #160]
    sub x16, x20, x15
    srshl v4.4s, v8.4s, v31.4s
    addp v25.4s, v11.4s, v4.4s
    sub v8.4s, v27.4s, v16.4s
    sub v16.4s, v1.4s, v16.4s
    ldp x17, x20, [x26, #0]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    stp q2, q1, [x23, #288]
    ldur q2, [x4, #156]
    sub v1.4s, v11.4s, v1.4s
    stp x22, x21, [x19, #80]
    ubfx x21, x10, #27, #30
    add x10, x0, x10, asr #57
    orr x22, x21, x10, lsl #30
    ubfx x21, x10, #34, #23
    add x0, x15, x16
    ldp x15, x13, [x24, #0]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    str q3, [x25, #304]
    sub x14, x16, x13
    stp q7, q4, [x2, #432]
    ldur q7, [x5, #156]
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    ushl v20.2d, v20.2d, v22.2d
    str q25, [x25, #448]
    stp x28, x29, [x27, #-32]
    and x28, x10, #0x1ffffffffffffff
    add x10, x0, x10, asr #57
    orr x21, x21, x10, lsl #23
    and x29, x10, #0x1ffffffffffffff
    add x0, x15, x16
    str q8, [x1, #16]
    sub v8.4s, v1.4s, v8.4s
    ldp x15, x11, [x24, #16]
    ushl v29.2d, v29.2d, v22.2d
    str q1, [x1, #160]
    sub v1.4s, v11.4s, v27.4s
    sub x16, x20, x15
    str q16, [x1, #304]
    sub v16.4s, v18.4s, v17.4s
    sub v18.4s, v4.4s, v18.4s
    sub v4.4s, v4.4s, v6.4s
    add x15, x15, x13, lsl #1
    ushl v21.2d, v21.2d, v23.2d
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    ushl v30.2d, v30.2d, v23.2d
    str q1, [x1, #448]
    sub v1.4s, v6.4s, v17.4s
    trn1 v20.4s, v20.4s, v21.4s
    sub v21.4s, v4.4s, v16.4s
    add x24, x9, #2, lsl #12
    add x24, x24, #2576
    str q8, [x1, #592]
    ldur q8, [x6, #28]
    trn1 v29.4s, v29.4s, v30.4s
    ldur q30, [x7, #28]
    add x26, x24, #2032
    srshl v20.4s, v20.4s, v31.4s
    ldp x17, x20, [x26, #-128]
    stp x22, x21, [x19, #96]
    ubfx x21, x10, #41, #16
    add x10, x0, x10, asr #57
    orr x22, x21, x10, lsl #16
    ubfx x21, x10, #48, #9
    add x0, x15, x16
    ldp x15, x13, [x24, #-256]
    srshl v29.4s, v29.4s, v31.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    stp x28, x29, [x27, #-16]
    and x28, x10, #0x1ffffffffffffff
    add x10, x0, x10, asr #57
    orr x21, x21, x10, lsl #9
    and x29, x10, #0x1ffffffffffffff
    sub x14, x16, x13
    stp q28, q4, [x3, #144]
    ldur q28, [x6, #29]
    ldur q4, [x7, #29]
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x0, x15, x16
    stp q9, q18, [x3, #432]
    sub v9.4s, v10.4s, v0.4s
    sub v18.4s, v25.4s, v3.4s
    sub v3.4s, v3.4s, v0.4s
    sub v0.4s, v25.4s, v10.4s
    ldur q25, [x6, #156]
    ldur q10, [x7, #156]
    ldp x15, x11, [x24, #-240]
    sub x16, x20, x15
    ldp x17, x20, [x26, #-112]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    str q9, [x25, #592]
    ldur q9, [x6, #157]
    ubfiz x16, x12, #29, #28
    ushl v5.2d, v5.2d, v24.2d
    add x15, x15, x14, asr #28
    ushl v19.2d, v19.2d, v24.2d
    str q18, [x25, #736]
    ldur q18, [x7, #157]
    ushl v2.2d, v2.2d, v26.2d
    ushl v7.2d, v7.2d, v26.2d
    str q3, [x25, #880]
    addp v3.4s, v20.4s, v29.4s
    stp x22, x21, [x19, #112]
    ubfx x21, x10, #55, #2
    add x10, x0, x10, asr #57
    bfi x21, x10, #2, #57
    add x0, x15, x16
    ldp x15, x13, [x24, #-224]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    str q0, [x25, #1024]
    trn1 v0.4s, v5.4s, v2.4s
    trn1 v5.4s, v19.4s, v7.4s
    srshl v2.4s, v0.4s, v31.4s
    srshl v5.4s, v5.4s, v31.4s
    addp v19.4s, v2.4s, v5.4s
    add x15, x15, x12, asr #28
    stp x28, x29, [x27, #0]
    and x28, x10, #0x1ffffffffffffff
    add x10, x0, x10, asr #57
    orr x22, x21, x10, lsl #59
    ubfx x21, x10, #5, #52
    and x29, x10, #0x1ffffffffffffff
    ushl v7.2d, v8.2d, v12.2d
    add x0, x15, x16
    ldp x15, x11, [x24, #-208]
    ushl v0.2d, v30.2d, v12.2d
    add x10, x0, x10, asr #57
    orr x21, x21, x10, lsl #52
    ushl v8.2d, v28.2d, v13.2d
    ushl v30.2d, v4.2d, v13.2d
    sub x16, x20, x15
    ldp x17, x20, [x26, #-96]
    stp q17, q29, [x2, #16]
    trn1 v17.4s, v7.4s, v8.4s
    add x15, x15, x13, lsl #1
    trn1 v28.4s, v0.4s, v30.4s
    ldur q0, [x4, #41]
    ldur q30, [x4, #42]
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    srshl v4.4s, v17.4s, v31.4s
    ldur q17, [x5, #41]
    str q3, [x25, #32]
    srshl v7.4s, v28.4s, v31.4s
    ldur q28, [x5, #42]
    addp v8.4s, v4.4s, v7.4s
    add x15, x15, x14, asr #28
    add x0, x15, x16
    ldp x15, x13, [x24, #-192]
    ushl v25.2d, v25.2d, v14.2d
    ushl v10.2d, v10.2d, v14.2d
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    stp q27, q2, [x23, #160]
    ushl v27.2d, v9.2d, v15.2d
    ushl v9.2d, v18.2d, v15.2d
    trn1 v18.4s, v25.4s, v27.4s
    stp x28, x29, [x27, #16]
    and x28, x10, #0x1ffffffffffffff
    trn1 v25.4s, v10.4s, v9.4s
    srshl v27.4s, v18.4s, v31.4s
    ldur q18, [x4, #170]
    str q19, [x25, #176]
    srshl v10.4s, v25.4s, v31.4s
    addp v9.4s, v27.4s, v10.4s
    sub v25.4s, v2.4s, v20.4s
    sub v2.4s, v27.4s, v2.4s
    stp x22, x21, [x19, #128]
    ubfx x21, x10, #12, #45
    add x10, x0, x10, asr #57
    orr x22, x21, x10, lsl #45
    ubfx x21, x10, #19, #38
    and x29, x10, #0x1ffffffffffffff
    add x0, x15, x16
    ldp x15, x11, [x24, #-176]
    add x10, x0, x10, asr #57
    orr x21, x21, x10, lsl #38
    sub x16, x20, x15
    ldp x17, x20, [x26, #-80]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    stp q6, q7, [x2, #304]
    ldur q6, [x5, #170]
    add x0, x15, x16
    ldp x15, x13, [x24, #-160]
    str q8, [x25, #320]
    stp q11, q27, [x23, #448]
    sub v11.4s, v27.4s, v4.4s
    ldur q27, [x4, #171]
    sub x16, x17, x15
    str q9, [x25, #464]
    add x15, x15, x11, lsl #1
    str q25, [x1, #32]
    sub v25.4s, v11.4s, v25.4s
    ushl v0.2d, v0.2d, v24.2d
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    str q11, [x1, #176]
    sub v11.4s, v4.4s, v20.4s
    add x15, x15, x12, asr #28
    stp x28, x29, [x27, #32]
    and x28, x10, #0x1ffffffffffffff
    ushl v17.2d, v17.2d, v24.2d
    str q11, [x1, #320]
    ldur q11, [x5, #171]
    str q2, [x1, #464]
    sub v2.4s, v5.4s, v29.4s
    sub v29.4s, v7.4s, v29.4s
    sub v7.4s, v10.4s, v7.4s
    ushl v30.2d, v30.2d, v26.2d
    ushl v28.2d, v28.2d, v26.2d
    trn1 v0.4s, v0.4s, v30.4s
    sub v30.4s, v7.4s, v2.4s
    stp x22, x21, [x19, #144]
    ubfx x21, x10, #26, #31
    add x10, x0, x10, asr #57
    orr x22, x21, x10, lsl #31
    ubfx x21, x10, #33, #24
    and x29, x10, #0x1ffffffffffffff
    add x0, x15, x16
    ldp x15, x11, [x24, #-144]
    add x10, x0, x10, asr #57
    orr x21, x21, x10, lsl #24
    sub x16, x20, x15
    ldp x17, x20, [x26, #-64]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    str q25, [x1, #608]
    sub v25.4s, v10.4s, v5.4s
    trn1 v17.4s, v17.4s, v28.4s
    ldur q28, [x6, #42]
    add x15, x15, x14, asr #28
    add x0, x15, x16
    ldp x15, x13, [x24, #-128]
    srshl v0.4s, v0.4s, v31.4s
    srshl v17.4s, v17.4s, v31.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    stp q16, q2, [x3, #16]
    ldur q16, [x7, #42]
    ldur q2, [x6, #43]
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    stp q1, q29, [x3, #304]
    ldur q1, [x7, #43]
    sub v29.4s, v19.4s, v3.4s
    sub v3.4s, v8.4s, v3.4s
    sub v8.4s, v9.4s, v8.4s
    sub v9.4s, v9.4s, v19.4s
    ldur q19, [x6, #170]
    stp x28, x29, [x27, #48]
    and x28, x10, #0x1ffffffffffffff
    stp q21, q30, [x3, #592]
    ldur q21, [x7, #170]
    ldur q30, [x6, #171]
    stp x22, x21, [x19, #160]
    ubfx x21, x10, #40, #17
    add x10, x0, x10, asr #57
    orr x22, x21, x10, lsl #17
    ubfx x21, x10, #47, #10
    and x29, x10, #0x1ffffffffffffff
    add x0, x15, x16
    ldp x15, x11, [x24, #-112]
    add x10, x0, x10, asr #57
    orr x21, x21, x10, lsl #10
    sub x16, x20, x15
    ldp x17, x20, [x26, #-48]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    str q29, [x25, #608]
    ldur q29, [x7, #171]
    ushl v18.2d, v18.2d, v12.2d
    ushl v6.2d, v6.2d, v12.2d
    add x15, x15, x14, asr #28
    str q8, [x25, #752]
    addp v8.4s, v0.4s, v17.4s
    add x0, x15, x16
    ldp x15, x13, [x24, #-96]
    str q3, [x25, #896]
    ushl v3.2d, v27.2d, v13.2d
    ushl v27.2d, v11.2d, v13.2d
    trn1 v11.4s, v18.4s, v3.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    srshl v18.4s, v11.4s, v31.4s
    sub x14, x16, x13
    str q9, [x25, #1040]
    trn1 v9.4s, v6.4s, v27.4s
    ubfiz x16, x14, #29, #28
    srshl v3.4s, v9.4s, v31.4s
    addp v9.4s, v18.4s, v3.4s
    add x15, x15, x12, asr #28
    ushl v6.2d, v28.2d, v14.2d
    stp x28, x29, [x27, #64]
    and x28, x10, #0x1ffffffffffffff
    ushl v27.2d, v16.2d, v14.2d
    ushl v11.2d, v2.2d, v15.2d
    ushl v28.2d, v1.2d, v15.2d
    ldur q1, [x5, #56]
    stp q20, q0, [x23, #32]
    ldur q20, [x4, #56]
    trn1 v2.4s, v6.4s, v11.4s
    ldur q11, [x4, #57]
    trn1 v6.4s, v27.4s, v28.4s
    ldur q27, [x5, #57]
    srshl v2.4s, v2.4s, v31.4s
    str q8, [x25, #48]
    srshl v6.4s, v6.4s, v31.4s
    addp v16.4s, v2.4s, v6.4s
    stp x22, x21, [x19, #176]
    ubfx x21, x10, #54, #3
    add x10, x0, x10, asr #57
    bfi x21, x10, #3, #57
    and x29, x10, #0x1ffffffffffffff
    add x0, x15, x16
    ldp x15, x11, [x24, #-80]
    add x10, x0, x10, asr #57
    orr x22, x21, x10, lsl #60
    ubfx x21, x10, #4, #53
    sub x16, x20, x15
    ldp x17, x20, [x26, #-32]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x0, x15, x16
    ldp x15, x13, [x24, #-64]
    ushl v28.2d, v19.2d, v22.2d
    sub x16, x17, x15
    ushl v19.2d, v21.2d, v22.2d
    add x15, x15, x11, lsl #1
    ushl v21.2d, v30.2d, v23.2d
    sub x14, x16, x13
    ushl v30.2d, v29.2d, v23.2d
    ubfiz x16, x14, #29, #28
    stp q5, q3, [x2, #176]
    add x15, x15, x12, asr #28
    trn1 v5.4s, v28.4s, v21.4s
    stp x28, x29, [x27, #80]
    and x28, x10, #0x1ffffffffffffff
    add x10, x0, x10, asr #57
    orr x21, x21, x10, lsl #53
    and x29, x10, #0x1ffffffffffffff
    trn1 v29.4s, v19.4s, v30.4s
    ldur q30, [x4, #184]
    add x0, x15, x16
    srshl v28.4s, v5.4s, v31.4s
    ldur q5, [x5, #184]
    ldp x15, x11, [x24, #-48]
    str q9, [x25, #192]
    srshl v21.4s, v29.4s, v31.4s
    addp v19.4s, v28.4s, v21.4s
    sub v29.4s, v18.4s, v0.4s
    sub v0.4s, v2.4s, v0.4s
    sub x16, x20, x15
    ldp x17, x20, [x26, #-16]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    stp q4, q2, [x23, #320]
    ldur q4, [x4, #185]
    sub v2.4s, v28.4s, v2.4s
    str q16, [x25, #336]
    stp q10, q21, [x2, #464]
    ldur q10, [x5, #185]
    stp x22, x21, [x19, #192]
    ubfx x21, x10, #11, #46
    add x10, x0, x10, asr #57
    orr x22, x21, x10, lsl #46
    ubfx x21, x10, #18, #39
    add x0, x15, x16
    ldp x15, x13, [x24, #-32]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    ushl v20.2d, v20.2d, v12.2d
    str q19, [x25, #480]
    str q29, [x1, #48]
    sub v29.4s, v2.4s, v29.4s
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    ushl v1.2d, v1.2d, v12.2d
    add x15, x15, x12, asr #28
    stp x28, x29, [x27, #96]
    and x28, x10, #0x1ffffffffffffff
    add x10, x0, x10, asr #57
    orr x21, x21, x10, lsl #39
    and x29, x10, #0x1ffffffffffffff
    str q2, [x1, #192]
    sub v2.4s, v28.4s, v18.4s
    add x0, x15, x16
    ldp x15, x11, [x24, #-16]
    str q0, [x1, #336]
    sub v0.4s, v3.4s, v17.4s
    sub v3.4s, v21.4s, v3.4s
    sub v21.4s, v21.4s, v6.4s
    ushl v11.2d, v11.2d, v13.2d
    sub x16, x20, x15
    ushl v27.2d, v27.2d, v13.2d
    ldp x17, x20, [x26, #0]
    add x15, x15, x13, lsl #1
    str q2, [x1, #480]
    sub v2.4s, v6.4s, v17.4s
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    trn1 v20.4s, v20.4s, v11.4s
    sub v11.4s, v21.4s, v0.4s
    add x15, x15, x14, asr #28
    str q29, [x1, #624]
    ldur q29, [x6, #56]
    trn1 v1.4s, v1.4s, v27.4s
    ldur q27, [x7, #56]
    srshl v20.4s, v20.4s, v31.4s
    srshl v1.4s, v1.4s, v31.4s
    stp x22, x21, [x19, #208]
    ubfx x21, x10, #25, #32
    add x10, x0, x10, asr #57
    orr x22, x21, x10, lsl #32
    ubfx x21, x10, #32, #25
    add x0, x15, x16
    ldp x15, x13, [x24, #0]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    stp q7, q21, [x3, #176]
    ldur q7, [x6, #57]
    ldur q21, [x7, #57]
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    stp x28, x29, [x27, #112]
    and x28, x10, #0x1ffffffffffffff
    add x10, x0, x10, asr #57
    orr x21, x21, x10, lsl #25
    and x29, x10, #0x1ffffffffffffff
    stp q25, q3, [x3, #464]
    sub v25.4s, v9.4s, v8.4s
    sub v3.4s, v19.4s, v16.4s
    sub v16.4s, v16.4s, v8.4s
    sub v8.4s, v19.4s, v9.4s
    ldur q19, [x6, #184]
    ldur q9, [x7, #184]
    add x0, x15, x16
    ldp x15, x11, [x24, #16]
    sub x16, x20, x15
    ldp x17, x20, [x26, #16]
    str q25, [x25, #624]
    ldur q25, [x6, #185]
    ushl v30.2d, v30.2d, v14.2d
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ushl v5.2d, v5.2d, v14.2d
    str q3, [x25, #768]
    ldur q3, [x7, #185]
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    ushl v4.2d, v4.2d, v15.2d
    ushl v10.2d, v10.2d, v15.2d
    str q16, [x25, #912]
    addp v16.4s, v20.4s, v1.4s
    trn1 v5.4s, v5.4s, v10.4s
    str q8, [x25, #1056]
    trn1 v8.4s, v30.4s, v4.4s
    srshl v30.4s, v8.4s, v31.4s
    stp x22, x21, [x19, #224]
    ubfx x21, x10, #39, #18
    add x10, x0, x10, asr #57
    orr x22, x21, x10, lsl #18
    ubfx x21, x10, #46, #11
    add x0, x15, x16
    ldp x15, x13, [x24, #32]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    srshl v5.4s, v5.4s, v31.4s
    addp v4.4s, v30.4s, v5.4s
    sub x14, x16, x13
    ushl v10.2d, v29.2d, v22.2d
    ubfiz x16, x14, #29, #28
    ushl v8.2d, v27.2d, v22.2d
    add x15, x15, x12, asr #28
    stp x28, x29, [x27, #128]
    and x28, x10, #0x1ffffffffffffff
    add x10, x0, x10, asr #57
    orr x21, x21, x10, lsl #11
    and x29, x10, #0x1ffffffffffffff
    add x0, x15, x16
    ushl v29.2d, v7.2d, v23.2d
    ldp x15, x11, [x24, #48]
    ushl v27.2d, v21.2d, v23.2d
    stp q17, q1, [x2, #48]
    trn1 v17.4s, v10.4s, v29.4s
    trn1 v7.4s, v8.4s, v27.4s
    ldur q8, [x4, #70]
    ldur q27, [x4, #71]
    sub x16, x20, x15
    srshl v21.4s, v17.4s, v31.4s
    ldur q17, [x5, #70]
    ldp x17, x20, [x26, #32]
    str q16, [x25, #64]
    add x15, x15, x13, lsl #1
    srshl v10.4s, v7.4s, v31.4s
    ldur q7, [x5, #71]
    addp v29.4s, v21.4s, v10.4s
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    ushl v19.2d, v19.2d, v24.2d
    ushl v9.2d, v9.2d, v24.2d
    stp x22, x21, [x19, #240]
    ubfx x21, x10, #53, #4
    add x10, x0, x10, asr #57
    bfi x21, x10, #4, #57
    add x0, x15, x16
    ldp x15, x13, [x24, #64]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    stp q18, q30, [x23, #192]
    ushl v18.2d, v25.2d, v26.2d
    ushl v25.2d, v3.2d, v26.2d
    trn1 v3.4s, v19.4s, v18.4s
    add x15, x15, x12, asr #28
    trn1 v19.4s, v9.4s, v25.4s
    ldur q25, [x4, #198]
    srshl v3.4s, v3.4s, v31.4s
    str q4, [x25, #208]
    stp x28, x29, [x27, #144]
    and x28, x10, #0x1ffffffffffffff
    add x10, x0, x10, asr #57
    orr x22, x21, x10, lsl #61
    ubfx x21, x10, #3, #54
    and x29, x10, #0x1ffffffffffffff
    add x0, x15, x16
    ldp x15, x11, [x24, #80]
    srshl v18.4s, v19.4s, v31.4s
    addp v9.4s, v3.4s, v18.4s
    sub v19.4s, v30.4s, v20.4s
    sub v30.4s, v3.4s, v30.4s
    add x10, x0, x10, asr #57
    orr x21, x21, x10, lsl #54
    sub x16, x20, x15
    ldp x17, x20, [x26, #48]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    stp q6, q10, [x2, #336]
    ldur q6, [x5, #198]
    add x15, x15, x14, asr #28
    add x0, x15, x16
    str q29, [x25, #352]
    ldp x15, x13, [x24, #96]
    stp q28, q3, [x23, #480]
    sub v28.4s, v3.4s, v21.4s
    ldur q3, [x4, #199]
    str q9, [x25, #496]
    str q19, [x1, #64]
    sub v19.4s, v28.4s, v19.4s
    sub x16, x17, x15
    ushl v8.2d, v8.2d, v14.2d
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    str q28, [x1, #208]
    sub v28.4s, v21.4s, v20.4s
    ubfiz x16, x14, #29, #28
    ushl v17.2d, v17.2d, v14.2d
    add x15, x15, x12, asr #28
    stp x28, x29, [x27, #160]
    and x28, x10, #0x1ffffffffffffff
    str q28, [x1, #352]
    ldur q28, [x5, #199]
    str q30, [x1, #496]
    sub v30.4s, v5.4s, v1.4s
    sub v1.4s, v10.4s, v1.4s
    sub v10.4s, v18.4s, v10.4s
    ushl v27.2d, v27.2d, v15.2d
    ushl v7.2d, v7.2d, v15.2d
    trn1 v8.4s, v8.4s, v27.4s
    sub v27.4s, v10.4s, v30.4s
    str q19, [x1, #640]
    sub v19.4s, v18.4s, v5.4s
    stp x22, x21, [x19, #256]
    ubfx x21, x10, #10, #47
    add x10, x0, x10, asr #57
    orr x22, x21, x10, lsl #47
    ubfx x21, x10, #17, #40
    and x29, x10, #0x1ffffffffffffff
    add x0, x15, x16
    ldp x15, x11, [x24, #112]
    add x10, x0, x10, asr #57
    orr x21, x21, x10, lsl #40
    sub x16, x20, x15
    ldp x17, x20, [x26, #64]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    trn1 v17.4s, v17.4s, v7.4s
    ldur q7, [x6, #70]
    add x15, x15, x14, asr #28
    srshl v8.4s, v8.4s, v31.4s
    add x0, x15, x16
    srshl v17.4s, v17.4s, v31.4s
    ldp x15, x13, [x24, #128]
    sub x16, x17, x15
    stp q0, q30, [x3, #48]
    ldur q0, [x7, #70]
    ldur q30, [x6, #71]
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    stp q2, q1, [x3, #336]
    ldur q2, [x7, #71]
    sub v1.4s, v4.4s, v16.4s
    sub v16.4s, v29.4s, v16.4s
    sub v29.4s, v9.4s, v29.4s
    sub v9.4s, v9.4s, v4.4s
    ldur q4, [x6, #199]
    add x15, x15, x12, asr #28
    stp x28, x29, [x27, #176]
    and x28, x10, #0x1ffffffffffffff
    stp q11, q27, [x3, #624]
    ldur q11, [x7, #199]
    ldur q27, [x6, #200]
    str q1, [x25, #640]
    ldur q1, [x7, #200]
    ushl v25.2d, v25.2d, v22.2d
    stp x22, x21, [x19, #272]
    ubfx x21, x10, #24, #33
    add x10, x0, x10, asr #57
    orr x22, x21, x10, lsl #33
    ubfx x21, x10, #31, #26
    and x29, x10, #0x1ffffffffffffff
    add x0, x15, x16
    ldp x15, x11, [x24, #144]
    add x10, x0, x10, asr #57
    orr x21, x21, x10, lsl #26
    sub x16, x20, x15
    ldp x17, x20, [x26, #80]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    ushl v6.2d, v6.2d, v22.2d
    str q29, [x25, #784]
    addp v29.4s, v8.4s, v17.4s
    add x15, x15, x14, asr #28
    add x0, x15, x16
    ldp x15, x13, [x24, #160]
    str q16, [x25, #928]
    ushl v16.2d, v3.2d, v23.2d
    ushl v3.2d, v28.2d, v23.2d
    trn1 v28.4s, v25.4s, v16.4s
    srshl v25.4s, v28.4s, v31.4s
    sub x16, x17, x15
    str q9, [x25, #1072]
    trn1 v9.4s, v6.4s, v3.4s
    srshl v16.4s, v9.4s, v31.4s
    addp v9.4s, v25.4s, v16.4s
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    ushl v6.2d, v7.2d, v24.2d
    add x15, x15, x12, asr #28
    ushl v3.2d, v0.2d, v24.2d
    ldur q0, [x4, #84]
    stp x28, x29, [x27, #192]
    and x28, x10, #0x1ffffffffffffff
    ushl v28.2d, v30.2d, v26.2d
    ushl v30.2d, v2.2d, v26.2d
    stp q20, q8, [x23, #64]
    ldur q20, [x5, #84]
    trn1 v2.4s, v6.4s, v28.4s
    ldur q28, [x4, #85]
    trn1 v6.4s, v3.4s, v30.4s
    ldur q30, [x5, #85]
    srshl v2.4s, v2.4s, v31.4s
    str q29, [x25, #80]
    srshl v6.4s, v6.4s, v31.4s
    addp v7.4s, v2.4s, v6.4s
    stp x22, x21, [x19, #288]
    ubfx x21, x10, #38, #19
    add x10, x0, x10, asr #57
    orr x22, x21, x10, lsl #19
    ubfx x21, x10, #45, #12
    and x29, x10, #0x1ffffffffffffff
    add x0, x15, x16
    ldp x15, x11, [x24, #176]
    add x10, x0, x10, asr #57
    orr x21, x21, x10, lsl #12
    sub x16, x20, x15
    ldp x17, x20, [x26, #96]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x0, x15, x16
    ldp x15, x13, [x24, #192]
    ushl v3.2d, v4.2d, v12.2d
    ushl v4.2d, v11.2d, v12.2d
    ushl v11.2d, v27.2d, v13.2d
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    stp q5, q16, [x2, #208]
    ushl v5.2d, v1.2d, v13.2d
    ubfiz x16, x14, #29, #28
    trn1 v3.4s, v3.4s, v11.4s
    add x15, x15, x12, asr #28
    trn1 v27.4s, v4.4s, v5.4s
    ldur q4, [x4, #212]
    ldur q5, [x5, #212]
    srshl v3.4s, v3.4s, v31.4s
    stp x28, x29, [x27, #208]
    and x28, x10, #0x1ffffffffffffff
    str q9, [x25, #224]
    srshl v1.4s, v27.4s, v31.4s
    addp v11.4s, v3.4s, v1.4s
    sub v27.4s, v25.4s, v8.4s
    sub v8.4s, v2.4s, v8.4s
    stp x22, x21, [x19, #304]
    ubfx x21, x10, #52, #5
    add x10, x0, x10, asr #57
    bfi x21, x10, #5, #57
    and x29, x10, #0x1ffffffffffffff
    add x0, x15, x16
    ldp x15, x11, [x24, #208]
    add x10, x0, x10, asr #57
    orr x22, x21, x10, lsl #62
    ubfx x21, x10, #2, #55
    sub x16, x20, x15
    ldp x17, x20, [x26, #112]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    stp q21, q2, [x23, #352]
    ldur q21, [x4, #213]
    sub v2.4s, v3.4s, v2.4s
    add x0, x15, x16
    ldp x15, x13, [x24, #224]
    str q7, [x25, #368]
    stp q18, q1, [x2, #496]
    ldur q18, [x5, #213]
    sub x16, x17, x15
    ushl v0.2d, v0.2d, v22.2d
    add x15, x15, x11, lsl #1
    str q11, [x25, #512]
    str q27, [x1, #80]
    sub v27.4s, v2.4s, v27.4s
    sub x14, x16, x13
    ushl v20.2d, v20.2d, v22.2d
    ubfiz x16, x14, #29, #28
    str q2, [x1, #224]
    sub v2.4s, v3.4s, v25.4s
    add x15, x15, x12, asr #28
    stp x28, x29, [x27, #224]
    and x28, x10, #0x1ffffffffffffff
    add x10, x0, x10, asr #57
    orr x21, x21, x10, lsl #55
    and x29, x10, #0x1ffffffffffffff
    add x0, x15, x16
    ldp x15, x11, [x24, #240]
    str q8, [x1, #368]
    sub v8.4s, v16.4s, v17.4s
    sub v16.4s, v1.4s, v16.4s
    sub v1.4s, v1.4s, v6.4s
    ushl v28.2d, v28.2d, v23.2d
    ushl v30.2d, v30.2d, v23.2d
    sub x16, x20, x15
    ldp x17, x20, [x26, #128]
    str q2, [x1, #512]
    sub v2.4s, v6.4s, v17.4s
    add x15, x15, x13, lsl #1
    trn1 v0.4s, v0.4s, v28.4s
    sub v28.4s, v1.4s, v8.4s
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    str q27, [x1, #656]
    ldur q27, [x6, #85]
    add x15, x15, x14, asr #28
    trn1 v20.4s, v20.4s, v30.4s
    ldur q30, [x7, #85]
    srshl v0.4s, v0.4s, v31.4s
    srshl v20.4s, v20.4s, v31.4s
    stp x22, x21, [x19, #320]
    ubfx x21, x10, #9, #48
    add x10, x0, x10, asr #57
    orr x22, x21, x10, lsl #48
    ubfx x21, x10, #16, #41
    add x0, x15, x16
    ldp x15, x13, [x24, #256]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    stp q10, q1, [x3, #208]
    ldur q10, [x6, #86]
    ldur q1, [x7, #86]
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    stp q19, q16, [x3, #496]
    sub v19.4s, v9.4s, v29.4s
    sub v16.4s, v11.4s, v7.4s
    sub v7.4s, v7.4s, v29.4s
    sub v29.4s, v11.4s, v9.4s
    ldur q11, [x6, #213]
    ldur q9, [x7, #213]
    stp x28, x29, [x27, #240]
    and x28, x10, #0x1ffffffffffffff
    add x10, x0, x10, asr #57
    orr x21, x21, x10, lsl #41
    and x29, x10, #0x1ffffffffffffff
    add x0, x15, x16
    ldp x15, x11, [x24, #272]
    sub x16, x20, x15
    str q19, [x25, #656]
    ldur q19, [x6, #214]
    ushl v4.2d, v4.2d, v24.2d
    ldp x17, x20, [x26, #144]
    ushl v5.2d, v5.2d, v24.2d
    add x15, x15, x13, lsl #1
    str q16, [x25, #800]
    ldur q16, [x7, #214]
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    ushl v21.2d, v21.2d, v26.2d
    ushl v18.2d, v18.2d, v26.2d
    str q7, [x25, #944]
    addp v7.4s, v0.4s, v20.4s
    trn1 v5.4s, v5.4s, v18.4s
    str q29, [x25, #1088]
    trn1 v29.4s, v4.4s, v21.4s
    srshl v4.4s, v29.4s, v31.4s
    srshl v5.4s, v5.4s, v31.4s
    addp v21.4s, v4.4s, v5.4s
    stp x22, x21, [x19, #336]
    ubfx x21, x10, #23, #34
    add x10, x0, x10, asr #57
    orr x22, x21, x10, lsl #34
    ubfx x21, x10, #30, #27
    add x0, x15, x16
    ldp x15, x13, [x24, #288]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    ushl v18.2d, v27.2d, v12.2d
    sub x14, x16, x13
    ushl v29.2d, v30.2d, v12.2d
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    ushl v27.2d, v10.2d, v13.2d
    stp x28, x29, [x27, #256]
    and x28, x10, #0x1ffffffffffffff
    add x10, x0, x10, asr #57
    orr x21, x21, x10, lsl #27
    and x29, x10, #0x1ffffffffffffff
    add x0, x15, x16
    ushl v30.2d, v1.2d, v13.2d
    ldp x15, x11, [x24, #304]
    stp q17, q20, [x2, #80]
    trn1 v17.4s, v18.4s, v27.4s
    ldur q27, [x4, #98]
    trn1 v10.4s, v29.4s, v30.4s
    ldur q29, [x4, #99]
    ldur q30, [x5, #99]
    srshl v1.4s, v17.4s, v31.4s
    ldur q17, [x5, #98]
    str q7, [x25, #96]
    srshl v18.4s, v10.4s, v31.4s
    addp v10.4s, v1.4s, v18.4s
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    ushl v11.2d, v11.2d, v14.2d
    ushl v9.2d, v9.2d, v14.2d
    add x24, x9, #2, lsl #12
    add x24, x24, #3152
    add x26, x24, #1744
    stp q25, q4, [x23, #224]
    ushl v25.2d, v19.2d, v15.2d
    ushl v19.2d, v16.2d, v15.2d
    ldp x17, x20, [x26, #-128]
    stp x22, x21, [x19, #352]
    ubfx x21, x10, #37, #20
    add x10, x0, x10, asr #57
    orr x22, x21, x10, lsl #20
    ubfx x21, x10, #44, #13
    add x0, x15, x16
    ldp x15, x13, [x24, #-256]
    trn1 v16.4s, v11.4s, v25.4s
    trn1 v11.4s, v9.4s, v19.4s
    sub v19.4s, v4.4s, v0.4s
    srshl v25.4s, v16.4s, v31.4s
    ldur q16, [x4, #227]
    sub v4.4s, v25.4s, v4.4s
    sub x16, x17, x15
    str q21, [x25, #240]
    srshl v9.4s, v11.4s, v31.4s
    addp v11.4s, v25.4s, v9.4s
    add x15, x15, x11, lsl #1
    stp x28, x29, [x27, #272]
    and x28, x10, #0x1ffffffffffffff
    add x10, x0, x10, asr #57
    orr x21, x21, x10, lsl #13
    and x29, x10, #0x1ffffffffffffff
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x0, x15, x16
    ldp x15, x11, [x24, #-240]
    stp q6, q18, [x2, #368]
    ldur q6, [x5, #227]
    sub x16, x20, x15
    ldp x17, x20, [x26, #-112]
    str q10, [x25, #384]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    stp q3, q25, [x23, #512]
    sub v3.4s, v25.4s, v1.4s
    ldur q25, [x4, #228]
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    str q11, [x25, #528]
    str q19, [x1, #96]
    sub v19.4s, v3.4s, v19.4s
    ushl v27.2d, v27.2d, v24.2d
    str q3, [x1, #240]
    sub v3.4s, v1.4s, v0.4s
    ushl v17.2d, v17.2d, v24.2d
    sub v24.4s, v5.4s, v20.4s
    sub v20.4s, v18.4s, v20.4s
    sub v18.4s, v9.4s, v18.4s
    stp x22, x21, [x19, #368]
    ubfx x21, x10, #51, #6
    add x10, x0, x10, asr #57
    bfi x21, x10, #6, #57
    add x0, x15, x16
    ldp x15, x13, [x24, #-224]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    str q3, [x1, #384]
    ldur q3, [x5, #228]
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    stp x28, x29, [x27, #288]
    and x28, x10, #0x1ffffffffffffff
    add x10, x0, x10, asr #57
    orr x22, x21, x10, lsl #63
    ubfx x21, x10, #1, #56
    and x29, x10, #0x1ffffffffffffff
    add x0, x15, x16
    ushl v29.2d, v29.2d, v26.2d
    ldp x15, x11, [x24, #-208]
    add x10, x0, x10, asr #57
    str q4, [x1, #528]
    sub v4.4s, v9.4s, v5.4s
    orr x21, x21, x10, lsl #56
    ushl v30.2d, v30.2d, v26.2d
    ldur q26, [x6, #99]
    sub x16, x20, x15
    str q19, [x1, #672]
    sub v19.4s, v18.4s, v24.4s
    ldp x17, x20, [x26, #-96]
    trn1 v27.4s, v27.4s, v29.4s
    ldur q29, [x7, #99]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    trn1 v17.4s, v17.4s, v30.4s
    ldur q30, [x6, #100]
    ubfiz x16, x12, #29, #28
    srshl v27.4s, v27.4s, v31.4s
    srshl v17.4s, v17.4s, v31.4s
    add x15, x15, x14, asr #28
    add x0, x15, x16
    ldp x15, x13, [x24, #-192]
    stp q8, q24, [x3, #80]
    ldur q8, [x7, #100]
    sub v24.4s, v21.4s, v7.4s
    sub v7.4s, v10.4s, v7.4s
    sub v10.4s, v11.4s, v10.4s
    sub v21.4s, v11.4s, v21.4s
    ldur q11, [x6, #227]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    stp x28, x29, [x27, #304]
    and x28, x10, #0x1ffffffffffffff
    stp q2, q20, [x3, #368]
    ldur q2, [x7, #227]
    ldur q20, [x6, #228]
    stp q28, q19, [x3, #656]
    ldur q28, [x7, #228]
    addp v19.4s, v27.4s, v17.4s
    ushl v16.2d, v16.2d, v12.2d
    str q24, [x25, #672]
    ushl v24.2d, v6.2d, v12.2d
    str q10, [x25, #816]
    ushl v10.2d, v25.2d, v13.2d
    ushl v6.2d, v3.2d, v13.2d
    stp x22, x21, [x19, #384]
    ubfx x21, x10, #8, #49
    add x10, x0, x10, asr #57
    orr x22, x21, x10, lsl #49
    ubfx x21, x10, #15, #42
    and x29, x10, #0x1ffffffffffffff
    add x0, x15, x16
    ldp x15, x11, [x24, #-176]
    add x10, x0, x10, asr #57
    orr x21, x21, x10, lsl #42
    sub x16, x20, x15
    ldp x17, x20, [x26, #-80]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    str q7, [x25, #960]
    add x15, x15, x14, asr #28
    trn1 v7.4s, v16.4s, v10.4s
    add x0, x15, x16
    trn1 v25.4s, v24.4s, v6.4s
    ldp x15, x13, [x24, #-160]
    srshl v3.4s, v7.4s, v31.4s
    str q21, [x25, #1104]
    srshl v21.4s, v25.4s, v31.4s
    addp v16.4s, v3.4s, v21.4s
    ushl v10.2d, v26.2d, v14.2d
    ldur q26, [x4, #113]
    sub x16, x17, x15
    ushl v24.2d, v29.2d, v14.2d
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ushl v29.2d, v30.2d, v15.2d
    ubfiz x16, x14, #29, #28
    ushl v30.2d, v8.2d, v15.2d
    add x15, x15, x12, asr #28
    stp x28, x29, [x27, #320]
    and x28, x10, #0x1ffffffffffffff
    stp q0, q27, [x23, #96]
    ldur q0, [x5, #113]
    trn1 v6.4s, v10.4s, v29.4s
    ldur q29, [x4, #114]
    trn1 v7.4s, v24.4s, v30.4s
    ldur q30, [x5, #114]
    srshl v25.4s, v6.4s, v31.4s
    str q19, [x25, #112]
    srshl v6.4s, v7.4s, v31.4s
    addp v10.4s, v25.4s, v6.4s
    stp x22, x21, [x19, #400]
    ubfx x21, x10, #22, #35
    add x10, x0, x10, asr #57
    orr x22, x21, x10, lsl #35
    ubfx x21, x10, #29, #28
    and x29, x10, #0x1ffffffffffffff
    add x0, x15, x16
    ldp x15, x11, [x24, #-144]
    add x10, x0, x10, asr #57
    orr x21, x21, x10, lsl #28
    sub x16, x20, x15
    ldp x17, x20, [x26, #-64]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    ushl v8.2d, v11.2d, v22.2d
    ushl v24.2d, v2.2d, v22.2d
    add x15, x15, x14, asr #28
    add x0, x15, x16
    ushl v7.2d, v20.2d, v23.2d
    ldur q20, [x4, #241]
    ldp x15, x13, [x24, #-128]
    ushl v11.2d, v28.2d, v23.2d
    sub v28.4s, v3.4s, v27.4s
    sub v27.4s, v25.4s, v27.4s
    stp q5, q21, [x2, #240]
    trn1 v2.4s, v8.4s, v7.4s
    ldur q8, [x5, #241]
    trn1 v7.4s, v24.4s, v11.4s
    sub x16, x17, x15
    srshl v5.4s, v2.4s, v31.4s
    ldur q2, [x4, #242]
    sub v24.4s, v5.4s, v25.4s
    add x15, x15, x11, lsl #1
    srshl v7.4s, v7.4s, v31.4s
    addp v11.4s, v5.4s, v7.4s
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    str q16, [x25, #256]
    stp x28, x29, [x27, #336]
    and x28, x10, #0x1ffffffffffffff
    stp x22, x21, [x19, #416]
    ubfx x21, x10, #36, #21
    add x10, x0, x10, asr #57
    orr x22, x21, x10, lsl #21
    ubfx x21, x10, #43, #14
    and x29, x10, #0x1ffffffffffffff
    add x0, x15, x16
    ldp x15, x11, [x24, #-112]
    add x10, x0, x10, asr #57
    orr x21, x21, x10, lsl #14
    sub x16, x20, x15
    ldp x17, x20, [x26, #-48]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    stp q1, q25, [x23, #384]
    ldur q1, [x5, #242]
    sub v25.4s, v5.4s, v3.4s
    str q10, [x25, #400]
    add x15, x15, x14, asr #28
    add x0, x15, x16
    stp q9, q7, [x2, #528]
    sub v9.4s, v24.4s, v28.4s
    ldp x15, x13, [x24, #-96]
    str q28, [x1, #112]
    sub v28.4s, v21.4s, v17.4s
    sub v21.4s, v7.4s, v21.4s
    sub v7.4s, v7.4s, v6.4s
    str q11, [x25, #544]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    ushl v26.2d, v26.2d, v12.2d
    add x15, x15, x12, asr #28
    stp x28, x29, [x27, #352]
    and x28, x10, #0x1ffffffffffffff
    ushl v0.2d, v0.2d, v12.2d
    ushl v29.2d, v29.2d, v13.2d
    sub v12.4s, v7.4s, v28.4s
    ushl v30.2d, v30.2d, v13.2d
    sub v13.4s, v16.4s, v19.4s
    sub v19.4s, v10.4s, v19.4s
    sub v10.4s, v11.4s, v10.4s
    sub v11.4s, v11.4s, v16.4s
    ldur q16, [x6, #114]
    str q24, [x1, #256]
    sub v24.4s, v6.4s, v17.4s
    stp x22, x21, [x19, #432]
    ubfx x21, x10, #50, #7
    add x10, x0, x10, asr #57
    orr x22, x21, x10, lsl #7
    and x29, x10, #0x1ffffffffffffff
    add x0, x15, x16
    ldp x15, x11, [x24, #-80]
    add x10, x0, x10, asr #57
    and x21, x10, #0x1ffffffffffffff
    sub x16, x20, x15
    ldp x17, x20, [x26, #-32]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x0, x15, x16
    ldp x15, x13, [x24, #-64]
    str q25, [x1, #544]
    ldur q25, [x7, #113]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    str q27, [x1, #400]
    ldur q27, [x6, #113]
    trn1 v26.4s, v26.4s, v29.4s
    ldur d29, [x6, #242]
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    str q9, [x1, #688]
    ldur q9, [x7, #114]
    trn1 v0.4s, v0.4s, v30.4s
    ldur d30, [x7, #242]
    stp x28, x29, [x27, #368]
    and x28, x10, #0x1ffffffffffffff
    add x10, x0, x10, asr #57
    orr x21, x21, x10, lsl #57
    and x29, x10, #0x1ffffffffffffff
    add x0, x15, x16
    ldp x15, x11, [x24, #-48]
    srshl v0.4s, v0.4s, v31.4s
    sub x16, x20, x15
    ldp x17, x20, [x26, #-16]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    stp q4, q21, [x3, #528]
    ldur d4, [x7, #247]
    add x15, x15, x14, asr #28
    stp q18, q7, [x3, #240]
    ldur d18, [x6, #247]
    ushl v21.2d, v20.2d, v14.2d
    str q10, [x25, #832]
    ushl v10.2d, v2.2d, v15.2d
    stp x22, x21, [x19, #448]
    ubfx x21, x10, #7, #50
    add x10, x0, x10, asr #57
    orr x22, x21, x10, lsl #50
    ubfx x21, x10, #14, #43
    add x0, x15, x16
    ldp x15, x13, [x24, #-32]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    srshl v26.4s, v26.4s, v31.4s
    addp v7.4s, v26.4s, v0.4s
    ushl v20.2d, v1.2d, v15.2d
    str q11, [x25, #1120]
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    stp x28, x29, [x27, #384]
    and x28, x10, #0x1ffffffffffffff
    add x10, x0, x10, asr #57
    orr x21, x21, x10, lsl #43
    trn1 v1.4s, v21.4s, v10.4s
    add x15, x15, x12, asr #28
    and x29, x10, #0x1ffffffffffffff
    str q13, [x25, #688]
    ushl v13.2d, v8.2d, v14.2d
    add x0, x15, x16
    ldp x15, x11, [x24, #-16]
    str q19, [x25, #976]
    ushl v11.2d, v16.2d, v23.2d
    zip1 v16.2d, v29.2d, v30.2d
    stp q17, q0, [x2, #112]
    ushl v17.2d, v25.2d, v22.2d
    srshl v1.4s, v1.4s, v31.4s
    trn1 v19.4s, v13.4s, v20.4s
    ushl v15.2d, v9.2d, v23.2d
    sub x16, x20, x15
    ushl v2.2d, v27.2d, v22.2d
    srshl v8.4s, v19.4s, v31.4s
    addp v14.4s, v1.4s, v8.4s
    trn1 v21.4s, v17.4s, v15.4s
    zip1 v17.2d, v18.2d, v4.2d
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ldp x17, x20, [x26, #0]
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    ushr v29.2d, v16.2d, #3
    trn1 v2.4s, v2.4s, v11.4s
    ushr v30.2d, v16.2d, #31
    stp x22, x21, [x19, #464]
    ubfx x21, x10, #21, #36
    add x10, x0, x10, asr #57
    orr x22, x21, x10, lsl #36
    ubfx x21, x10, #28, #29
    add x0, x15, x16
    ldp x15, x13, [x24, #0]
    srshl v2.4s, v2.4s, v31.4s
    str q26, [x23, #128]
    trn1 v16.4s, v29.4s, v30.4s
    srshl v10.4s, v21.4s, v31.4s
    addp v13.4s, v2.4s, v10.4s
    str q7, [x25, #128]
    sub x16, x17, x15
    ushr v29.2d, v17.2d, #20
    stp q3, q1, [x23, #256]
    srshl v16.4s, v16.4s, v31.4s
    add x15, x15, x11, lsl #1
    ushr v30.2d, v17.2d, #48
    sub v18.4s, v2.4s, v26.4s
    sub x14, x16, x13
    trn1 v17.4s, v29.4s, v30.4s
    sub v25.4s, v8.4s, v0.4s
    ubfiz x16, x14, #29, #28
    stp x28, x29, [x27, #400]
    and x28, x10, #0x1ffffffffffffff
    add x10, x0, x10, asr #57
    orr x21, x21, x10, lsl #29
    and x29, x10, #0x1ffffffffffffff
    add x15, x15, x12, asr #28
    srshl v17.4s, v17.4s, v31.4s
    zip1 v3.2d, v16.2d, v17.2d
    zip2 v20.2d, v16.2d, v17.2d
    addp v11.4s, v3.4s, v20.4s
    sub v16.4s, v1.4s, v26.4s
    sub v17.4s, v3.4s, v2.4s
    sub v19.4s, v3.4s, v1.4s
    sub v27.4s, v17.4s, v16.4s
    sub v22.4s, v20.4s, v10.4s
    sub v9.4s, v10.4s, v0.4s
    add x0, x15, x16
    sub v23.4s, v20.4s, v8.4s
    sub v15.4s, v22.4s, v25.4s
    str q8, [x2, #272]
    ldp x15, x11, [x24, #16]
    sub v21.4s, v14.4s, v7.4s
    str q14, [x25, #272]
    sub v4.4s, v11.4s, v13.4s
    sub v29.4s, v13.4s, v7.4s
    sub v30.4s, v11.4s, v14.4s
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    str q2, [x23, #416]
    ubfiz x16, x12, #29, #28
    stp q6, q10, [x2, #400]
    add x15, x15, x14, asr #28
    str q13, [x25, #416]
    stp x22, x21, [x19, #480]
    ubfx x21, x10, #35, #22
    add x10, x0, x10, asr #57
    orr x22, x21, x10, lsl #22
    ubfx x21, x10, #42, #15
    add x0, x15, x16
    stp q5, q3, [x23, #544]
    stp x28, x29, [x27, #416]
    and x28, x10, #0x1ffffffffffffff
    add x10, x0, x10, asr #57
    orr x21, x21, x10, lsl #15
    and x29, x10, #0x1ffffffffffffff
    mov x20, x10
    str q20, [x2, #560]
    str q11, [x25, #560]
    str q16, [x1, #128]
    str q17, [x1, #272]
    str q18, [x1, #416]
    str q19, [x1, #560]
    str q27, [x1, #704]
    stp q28, q25, [x3, #112]
    str q22, [x3, #272]
    stp q24, q9, [x3, #400]
    str q23, [x3, #560]
    stp q12, q15, [x3, #688]
    str q21, [x25, #704]
    str q4, [x25, #848]
    str q29, [x25, #992]
    str q30, [x25, #1136]
    stp x22, x21, [x19, #496]
    mov x21, x11
    mov x22, x12
    stp x28, x29, [x27, #432]
    ret
.p2align 5
.Lwk_project_joint:
    sub x3, x1, #864
    ldp q0, q1, [x1, #-864]
    ldp q9, q10, [x1, #-144]
    ldp q2, q3, [x1, #-832]
    ldp q11, q12, [x1, #-112]
    ldp q4, q5, [x1, #-800]
    ldp q13, q14, [x1, #-80]
    ldp q6, q7, [x1, #-768]
    ldp q15, q16, [x1, #-48]
    ldr q8, [x3, #128]
    ldur q17, [x1, #-16]
    addp v18.4s, v0.4s, v9.4s
    addp v19.4s, v1.4s, v10.4s
    stp q18, q19, [x2, #0]
    addp v20.4s, v2.4s, v11.4s
    addp v21.4s, v3.4s, v12.4s
    stp q20, q21, [x2, #32]
    addp v22.4s, v4.4s, v13.4s
    addp v23.4s, v5.4s, v14.4s
    stp q22, q23, [x2, #64]
    addp v24.4s, v6.4s, v15.4s
    addp v25.4s, v7.4s, v16.4s
    stp q24, q25, [x2, #96]
    addp v26.4s, v8.4s, v17.4s
    str q26, [x2, #128]
    sub x3, x0, #1488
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
    ldr q26, [x1, #4240]
    ldr q27, [x1, #4528]
    ldr q30, [x1, #5088]
    ldr q31, [x1, #5376]
    add v19.2d, v19.2d, v20.2d
    sub v20.2d, v19.2d, v23.2d
    ldp w4, w5, [x2, #0]
    sub v23.2d, v19.2d, v24.2d
    ldr q19, [x1, #5936]
    ldr q24, [x1, #6224]
    add v21.2d, v21.2d, v28.2d
    add v28.2d, v20.2d, v18.2d
    ldp w6, w7, [x2, #16]
    add v18.2d, v18.2d, v21.2d
    ldp x26, x27, [x3, #352]
    add v29.2d, v29.2d, v22.2d
    add v22.2d, v25.2d, v21.2d
    sub v21.2d, v29.2d, v26.2d
    ldp w8, w9, [x2, #32]
    ldp x28, x29, [x3, #-352]
    sub v26.2d, v29.2d, v27.2d
    add x26, x26, x28
    str q28, [x0, #288]
    add v29.2d, v26.2d, v25.2d
    ldp w10, w11, [x2, #48]
    add x27, x27, x29
    ldr q25, [x1, #320]
    ldr q27, [x1, #880]
    sub v30.2d, v18.2d, v30.2d
    ldp w23, w24, [x2, #8]
    ldp w12, w13, [x2, #64]
    ldr q28, [x1, #1168]
    add v18.2d, v23.2d, v30.2d
    add v31.2d, v31.2d, v19.2d
    ldr q19, [x1, #1728]
    smsubl x28, w4, w23, x26
    ldp w14, w15, [x2, #80]
    sub v22.2d, v22.2d, v24.2d
    ldr q24, [x1, #2016]
    add v20.2d, v20.2d, v30.2d
    add v30.2d, v21.2d, v22.2d
    str q29, [x0, #1728]
    ldp w16, w17, [x2, #96]
    ldr q29, [x1, #32]
    add v26.2d, v26.2d, v22.2d
    ldr q22, [x1, #2576]
    smsubl x29, w5, w23, x27
    add v20.2d, v20.2d, v21.2d
    ldp w19, w20, [x2, #112]
    ldr q21, [x1, #2864]
    str q18, [x0, #576]
    ldr q18, [x1, #3424]
    add v23.2d, v26.2d, v23.2d
    sub v26.2d, v20.2d, v31.2d
    ldp w21, w22, [x2, #128]
    smsubl x26, w22, w24, x26
    ldr q20, [x1, #3712]
    smsubl x29, w4, w24, x29
    sub v23.2d, v23.2d, v31.2d
    ldp w23, w24, [x2, #24]
    smlal v26.2d, v0.2s, v9.2s
    add v31.2d, v25.2d, v27.2d
    smsubl x26, w21, w23, x26
    ldr q25, [x1, #4272]
    str q30, [x0, #1440]
    ldr q27, [x1, #4560]
    sub v30.2d, v31.2d, v19.2d
    smlal2 v23.2d, v0.4s, v17.4s
    smsubl x27, w22, w23, x27
    sub v19.2d, v31.2d, v24.2d
    smsubl x26, w20, w24, x26
    smlal v23.2d, v1.2s, v17.2s
    add v31.2d, v30.2d, v29.2d
    smlal2 v23.2d, v1.4s, v16.4s
    smsubl x27, w21, w24, x27
    ldr q24, [x1, #5120]
    add v28.2d, v28.2d, v22.2d
    ldp w23, w24, [x2, #40]
    smlal v23.2d, v2.2s, v16.2s
    ldr q22, [x1, #5408]
    add v29.2d, v29.2d, v28.2d
    smlal2 v23.2d, v2.4s, v15.4s
    smsubl x26, w19, w23, x26
    add v21.2d, v21.2d, v18.2d
    ldr q18, [x1, #5968]
    smsubl x27, w20, w23, x27
    smlal v23.2d, v3.2s, v15.2s
    add v28.2d, v20.2d, v28.2d
    smlal2 v23.2d, v3.4s, v14.4s
    str q31, [x0, #320]
    smsubl x26, w17, w24, x26
    ldr q31, [x1, #6256]
    sub v25.2d, v21.2d, v25.2d
    smlal v23.2d, v4.2s, v14.2s
    sub v21.2d, v21.2d, v27.2d
    smsubl x27, w19, w24, x27
    ldp w23, w24, [x2, #56]
    add v27.2d, v21.2d, v20.2d
    smlal2 v23.2d, v4.4s, v13.4s
    smlal v23.2d, v5.2s, v13.2s
    smsubl x26, w16, w23, x26
    sub v20.2d, v29.2d, v24.2d
    smsubl x27, w17, w23, x27
    smlal2 v23.2d, v5.4s, v12.4s
    add v29.2d, v19.2d, v20.2d
    ldr q24, [x1, #560]
    smlal v23.2d, v6.2s, v12.2s
    smsubl x26, w15, w24, x26
    smlal2 v23.2d, v6.4s, v11.4s
    add v22.2d, v22.2d, v18.2d
    ldr q18, [x1, #704]
    smsubl x27, w16, w24, x27
    str q27, [x0, #1760]
    ldr q27, [x1, #1408]
    sub v28.2d, v28.2d, v31.2d
    ldr q31, [x1, #1552]
    smlal v23.2d, v7.2s, v11.2s
    ldp w23, w24, [x2, #72]
    add v30.2d, v30.2d, v20.2d
    add v20.2d, v25.2d, v28.2d
    smlal2 v23.2d, v7.4s, v10.4s
    str q29, [x0, #608]
    ldr q29, [x1, #2256]
    add v21.2d, v21.2d, v28.2d
    ldr q28, [x1, #2400]
    smsubl x26, w14, w23, x26
    add v30.2d, v30.2d, v25.2d
    ldr q25, [x1, #3104]
    smlal v23.2d, v8.2s, v10.2s
    smsubl x27, w15, w23, x27
    add v21.2d, v21.2d, v19.2d
    ldr q19, [x1, #3248]
    smlal2 v23.2d, v8.4s, v9.4s
    sub v30.2d, v30.2d, v22.2d
    smsubl x26, w13, w24, x26
    smsubl x27, w14, w24, x27
    sub v21.2d, v21.2d, v22.2d
    ldr q22, [x1, #3952]
    str q20, [x0, #1472]
    ldr q20, [x1, #4096]
    ldp w23, w24, [x2, #88]
    add v18.2d, v18.2d, v27.2d
    smlal v30.2d, v0.2s, v10.2s
    smsubl x26, w12, w23, x26
    ldr q27, [x1, #4800]
    sub v29.2d, v18.2d, v29.2d
    str q26, [x0, #864]
    ldr q26, [x1, #4944]
    smlal2 v30.2d, v0.4s, v9.4s
    smsubl x27, w13, w23, x27
    sub v18.2d, v18.2d, v28.2d
    smsubl x26, w11, w24, x26
    str q23, [x0, #1152]
    smlal v30.2d, v1.2s, v9.2s
    add v28.2d, v29.2d, v24.2d
    smlal2 v21.2d, v1.4s, v17.4s
    ldr q23, [x1, #5648]
    add v31.2d, v31.2d, v25.2d
    smsubl x27, w12, w24, x27
    ldp w23, w24, [x2, #104]
    smlal v21.2d, v2.2s, v17.2s
    add v25.2d, v24.2d, v31.2d
    ldr q24, [x1, #6640]
    smlal2 v21.2d, v2.4s, v16.4s
    smsubl x26, w10, w23, x26
    add v19.2d, v19.2d, v22.2d
    smsubl x27, w11, w23, x27
    add v22.2d, v20.2d, v31.2d
    smlal v21.2d, v3.2s, v16.2s
    str q28, [x2, #144]
    smlal2 v21.2d, v3.4s, v15.4s
    smsubl x26, w9, w24, x26
    sub v31.2d, v19.2d, v27.2d
    sub v27.2d, v19.2d, v26.2d
    smlal v21.2d, v4.2s, v15.2s
    smsubl x27, w10, w24, x27
    smlal2 v21.2d, v4.4s, v14.4s
    ldp w23, w24, [x2, #120]
    add v28.2d, v27.2d, v20.2d
    smlal v21.2d, v5.2s, v14.2s
    sub v19.2d, v25.2d, v23.2d
    smsubl x26, w8, w23, x26
    add v26.2d, v18.2d, v19.2d
    smlal2 v21.2d, v5.4s, v13.4s
    smsubl x27, w9, w23, x27
    ldr q20, [x1, #1200]
    smlal v21.2d, v6.2s, v13.2s
    sub v25.2d, v22.2d, v24.2d
    smsubl x26, w7, w24, x26
    ldr q23, [x1, #912]
    add v22.2d, v31.2d, v25.2d
    smlal2 v21.2d, v6.4s, v12.4s
    smsubl x27, w8, w24, x27
    str q28, [x2, #864]
    add v24.2d, v29.2d, v19.2d
    smlal v21.2d, v7.2s, v12.2s
    add v28.2d, v27.2d, v25.2d
    add v29.2d, v24.2d, v31.2d
    ldp w23, w24, [x2, #136]
    str q26, [x2, #288]
    add v19.2d, v28.2d, v18.2d
    ldr q27, [x1, #1760]
    smlal2 v21.2d, v7.4s, v11.4s
    ldr q24, [x1, #2048]
    smsubl x26, w6, w23, x26
    smlal v21.2d, v8.2s, v11.2s
    smsubl x27, w7, w23, x27
    smlal2 v21.2d, v8.4s, v10.4s
    smsubl x26, w5, w24, x26
    ldr q25, [x1, #352]
    ldr q31, [x1, #2896]
    ldr q26, [x1, #3456]
    str q22, [x2, #720]
    ldr q28, [x1, #3744]
    smsubl x27, w6, w24, x27
    ldr q18, [x1, #64]
    ldr q22, [x1, #2608]
    str q30, [x0, #896]
    ldr q30, [x1, #4304]
    add v25.2d, v25.2d, v23.2d
    ldr q23, [x1, #4592]
    str q21, [x0, #1184]
    ldr q21, [x1, #5152]
    sub v27.2d, v25.2d, v27.2d
    sub v25.2d, v25.2d, v24.2d
    ldr q24, [x1, #5440]
    add v20.2d, v20.2d, v22.2d
    fmov d22, x28
    mov v22.d[1], x29
    sub v29.2d, v29.2d, v22.2d
    ldr q22, [x1, #6000]
    str q29, [x2, #432]
    ldr q29, [x1, #6288]
    add v31.2d, v31.2d, v26.2d
    add v26.2d, v27.2d, v18.2d
    add v18.2d, v18.2d, v20.2d
    add v20.2d, v28.2d, v20.2d
    sub v30.2d, v31.2d, v30.2d
    ldp x28, x29, [x3, #-336]
    sub v31.2d, v31.2d, v23.2d
    fmov d23, x26
    mov v23.d[1], x27
    sub v19.2d, v19.2d, v23.2d
    str q19, [x2, #576]
    ldp x26, x27, [x3, #368]
    add x26, x26, x28
    str q26, [x0, #352]
    ldr q23, [x1, #384]
    add v19.2d, v31.2d, v28.2d
    add x27, x27, x29
    ldr q26, [x1, #944]
    sub v28.2d, v18.2d, v21.2d
    smsubl x28, w8, w23, x26
    ldr q18, [x1, #1232]
    add v21.2d, v25.2d, v28.2d
    add v24.2d, v24.2d, v22.2d
    ldr q22, [x1, #1792]
    sub v20.2d, v20.2d, v29.2d
    ldr q29, [x1, #2080]
    smsubl x29, w9, w23, x27
    add v27.2d, v27.2d, v28.2d
    add v28.2d, v30.2d, v20.2d
    str q19, [x0, #1792]
    ldr q19, [x1, #96]
    add v31.2d, v31.2d, v20.2d
    ldr q20, [x1, #2640]
    smsubl x28, w7, w24, x28
    add v27.2d, v27.2d, v30.2d
    ldr q30, [x1, #2928]
    str q21, [x0, #640]
    add v21.2d, v31.2d, v25.2d
    ldr q31, [x1, #3488]
    sub v25.2d, v27.2d, v24.2d
    ldr q27, [x1, #3776]
    smsubl x29, w8, w24, x29
    ldp w23, w24, [x2, #120]
    sub v21.2d, v21.2d, v24.2d
    smsubl x28, w10, w23, x28
    smlal v25.2d, v0.2s, v11.2s
    add v24.2d, v23.2d, v26.2d
    ldr q23, [x1, #4336]
    str q28, [x0, #1504]
    smsubl x29, w11, w23, x29
    ldr q26, [x1, #4624]
    sub v28.2d, v24.2d, v22.2d
    sub v22.2d, v24.2d, v29.2d
    smlal2 v25.2d, v0.4s, v10.4s
    smsubl x28, w9, w24, x28
    smsubl x29, w10, w24, x29
    smlal v25.2d, v1.2s, v10.2s
    add v24.2d, v28.2d, v19.2d
    smlal2 v25.2d, v1.4s, v9.4s
    ldr q29, [x1, #5184]
    add v18.2d, v18.2d, v20.2d
    ldp w23, w24, [x2, #104]
    smsubl x28, w12, w23, x28
    smlal v25.2d, v2.2s, v9.2s
    ldr q20, [x1, #5472]
    add v19.2d, v19.2d, v18.2d
    smlal2 v21.2d, v2.4s, v17.4s
    smsubl x29, w13, w23, x29
    add v30.2d, v30.2d, v31.2d
    ldr q31, [x1, #6032]
    smsubl x28, w11, w24, x28
    add v18.2d, v27.2d, v18.2d
    smlal v21.2d, v3.2s, v17.2s
    str q24, [x0, #384]
    smlal2 v21.2d, v3.4s, v16.4s
    smsubl x29, w12, w24, x29
    ldr q24, [x1, #6320]
    sub v23.2d, v30.2d, v23.2d
    smlal v21.2d, v4.2s, v16.2s
    sub v30.2d, v30.2d, v26.2d
    ldp w23, w24, [x2, #88]
    smsubl x28, w14, w23, x28
    add v26.2d, v30.2d, v27.2d
    smlal2 v21.2d, v4.4s, v15.4s
    smlal v21.2d, v5.2s, v15.2s
    smsubl x29, w15, w23, x29
    sub v27.2d, v19.2d, v29.2d
    smlal2 v21.2d, v5.4s, v14.4s
    smsubl x28, w13, w24, x28
    add v19.2d, v22.2d, v27.2d
    smlal v21.2d, v6.2s, v14.2s
    ldr q29, [x1, #576]
    smlal2 v21.2d, v6.4s, v13.4s
    smsubl x29, w14, w24, x29
    add v20.2d, v20.2d, v31.2d
    ldr q31, [x1, #720]
    str q26, [x0, #1824]
    ldr q26, [x1, #1424]
    ldp w23, w24, [x2, #72]
    sub v18.2d, v18.2d, v24.2d
    ldr q24, [x1, #1568]
    smlal v21.2d, v7.2s, v13.2s
    smlal2 v21.2d, v7.4s, v12.4s
    add v28.2d, v28.2d, v27.2d
    add v27.2d, v23.2d, v18.2d
    smsubl x28, w16, w23, x28
    str q19, [x0, #672]
    ldr q19, [x1, #2272]
    add v18.2d, v30.2d, v18.2d
    ldr q30, [x1, #2416]
    add v28.2d, v28.2d, v23.2d
    ldr q23, [x1, #3120]
    smlal v21.2d, v8.2s, v12.2s
    smsubl x29, w17, w23, x29
    add v18.2d, v18.2d, v22.2d
    ldr q22, [x1, #3264]
    smlal2 v21.2d, v8.4s, v11.4s
    smsubl x28, w15, w24, x28
    sub v28.2d, v28.2d, v20.2d
    smsubl x29, w16, w24, x29
    sub v18.2d, v18.2d, v20.2d
    ldr q20, [x1, #3968]
    str q27, [x0, #1536]
    ldr q27, [x1, #4112]
    ldp w23, w24, [x2, #56]
    smsubl x28, w19, w23, x28
    add v31.2d, v31.2d, v26.2d
    smlal v28.2d, v0.2s, v12.2s
    ldr q26, [x1, #4816]
    smsubl x29, w20, w23, x29
    sub v19.2d, v31.2d, v19.2d
    str q25, [x0, #928]
    ldr q25, [x1, #4960]
    sub v31.2d, v31.2d, v30.2d
    smlal2 v28.2d, v0.4s, v11.4s
    smsubl x28, w17, w24, x28
    str q21, [x0, #1216]
    smlal v28.2d, v1.2s, v11.2s
    add v30.2d, v19.2d, v29.2d
    smlal2 v28.2d, v1.4s, v10.4s
    smsubl x29, w19, w24, x29
    ldr q21, [x1, #5664]
    add v24.2d, v24.2d, v23.2d
    ldp w23, w24, [x2, #40]
    smlal v28.2d, v2.2s, v10.2s
    add v23.2d, v29.2d, v24.2d
    smlal2 v28.2d, v2.4s, v9.4s
    smsubl x28, w21, w23, x28
    ldr q29, [x1, #6656]
    add v22.2d, v22.2d, v20.2d
    smsubl x29, w22, w23, x29
    smlal v28.2d, v3.2s, v9.2s
    add v20.2d, v27.2d, v24.2d
    smlal2 v18.2d, v3.4s, v17.4s
    smsubl x28, w20, w24, x28
    str q30, [x2, #160]
    sub v24.2d, v22.2d, v26.2d
    smlal v18.2d, v4.2s, v17.2s
    smsubl x29, w21, w24, x29
    sub v30.2d, v22.2d, v25.2d
    smlal2 v18.2d, v4.4s, v16.4s
    ldp w23, w24, [x2, #24]
    add v26.2d, v30.2d, v27.2d
    smlal v18.2d, v5.2s, v16.2s
    sub v22.2d, v23.2d, v21.2d
    smsubl x26, w4, w23, x26
    add v25.2d, v31.2d, v22.2d
    smlal2 v18.2d, v5.4s, v15.4s
    smsubl x27, w5, w23, x27
    ldr q21, [x1, #1264]
    smlal v18.2d, v6.2s, v15.2s
    sub v27.2d, v20.2d, v29.2d
    smsubl x28, w22, w24, x28
    ldr q20, [x1, #976]
    add v23.2d, v24.2d, v27.2d
    smlal2 v18.2d, v6.4s, v14.4s
    smsubl x27, w4, w24, x27
    str q26, [x2, #880]
    add v29.2d, v19.2d, v22.2d
    smlal v18.2d, v7.2s, v14.2s
    add v26.2d, v30.2d, v27.2d
    ldr q19, [x1, #416]
    add v22.2d, v29.2d, v24.2d
    ldp w23, w24, [x2, #8]
    ldr q29, [x1, #2960]
    str q25, [x2, #304]
    add v30.2d, v26.2d, v31.2d
    smlal2 v18.2d, v7.4s, v13.4s
    smlal v18.2d, v8.2s, v13.2s
    smsubl x26, w6, w23, x26
    ldr q27, [x1, #1824]
    ldr q24, [x1, #2112]
    smlal2 v18.2d, v8.4s, v12.4s
    ldr q25, [x1, #3520]
    smsubl x27, w7, w23, x27
    ldr q26, [x1, #3808]
    smsubl x26, w5, w24, x26
    str q23, [x2, #736]
    ldr q31, [x1, #128]
    ldr q23, [x1, #2672]
    smsubl x27, w6, w24, x27
    add v19.2d, v19.2d, v20.2d
    ldr q20, [x1, #4368]
    str q28, [x0, #960]
    ldr q28, [x1, #4656]
    str q18, [x0, #1248]
    ldr q18, [x1, #5216]
    sub v27.2d, v19.2d, v27.2d
    sub v19.2d, v19.2d, v24.2d
    ldr q24, [x1, #5504]
    add v21.2d, v21.2d, v23.2d
    fmov d23, x28
    mov v23.d[1], x29
    sub v30.2d, v30.2d, v23.2d
    ldr q23, [x1, #6064]
    str q30, [x2, #592]
    ldr q30, [x1, #6352]
    add v29.2d, v29.2d, v25.2d
    add v25.2d, v27.2d, v31.2d
    add v31.2d, v31.2d, v21.2d
    add v21.2d, v26.2d, v21.2d
    sub v20.2d, v29.2d, v20.2d
    ldp x28, x29, [x3, #-320]
    sub v28.2d, v29.2d, v28.2d
    fmov d29, x26
    str q25, [x0, #416]
    ldr q25, [x1, #448]
    add v26.2d, v28.2d, v26.2d
    mov v29.d[1], x27
    sub v22.2d, v22.2d, v29.2d
    str q22, [x2, #448]
    ldp x26, x27, [x3, #384]
    add x26, x26, x28
    add x27, x27, x29
    ldr q29, [x1, #1008]
    sub v22.2d, v31.2d, v18.2d
    smsubl x28, w8, w23, x26
    ldr q31, [x1, #1296]
    add v18.2d, v19.2d, v22.2d
    add v24.2d, v24.2d, v23.2d
    ldr q23, [x1, #1856]
    sub v21.2d, v21.2d, v30.2d
    ldr q30, [x1, #2144]
    smsubl x29, w9, w23, x27
    add v27.2d, v27.2d, v22.2d
    add v22.2d, v20.2d, v21.2d
    str q26, [x0, #1856]
    ldr q26, [x1, #160]
    add v28.2d, v28.2d, v21.2d
    ldr q21, [x1, #2704]
    smsubl x28, w7, w24, x28
    add v27.2d, v27.2d, v20.2d
    ldr q20, [x1, #2992]
    str q18, [x0, #704]
    add v18.2d, v28.2d, v19.2d
    ldr q28, [x1, #3552]
    sub v19.2d, v27.2d, v24.2d
    ldr q27, [x1, #3840]
    smsubl x29, w8, w24, x29
    ldp w23, w24, [x2, #24]
    sub v18.2d, v18.2d, v24.2d
    smsubl x28, w6, w23, x28
    smlal v19.2d, v0.2s, v13.2s
    add v24.2d, v25.2d, v29.2d
    ldr q25, [x1, #4400]
    str q22, [x0, #1568]
    smsubl x29, w7, w23, x29
    ldr q29, [x1, #4688]
    sub v22.2d, v24.2d, v23.2d
    sub v23.2d, v24.2d, v30.2d
    smlal2 v19.2d, v0.4s, v12.4s
    smsubl x28, w5, w24, x28
    smsubl x29, w6, w24, x29
    smlal v19.2d, v1.2s, v12.2s
    add v24.2d, v22.2d, v26.2d
    smlal2 v19.2d, v1.4s, v11.4s
    ldr q30, [x1, #5248]
    add v31.2d, v31.2d, v21.2d
    ldp w23, w24, [x2, #40]
    smsubl x28, w4, w23, x28
    smlal v19.2d, v2.2s, v11.2s
    ldr q21, [x1, #5536]
    add v26.2d, v26.2d, v31.2d
    smlal2 v19.2d, v2.4s, v10.4s
    smsubl x29, w5, w23, x29
    add v20.2d, v20.2d, v28.2d
    ldr q28, [x1, #6096]
    smsubl x26, w22, w24, x26
    add v31.2d, v27.2d, v31.2d
    smlal v19.2d, v3.2s, v10.2s
    str q24, [x0, #448]
    smlal2 v19.2d, v3.4s, v9.4s
    smsubl x29, w4, w24, x29
    ldr q24, [x1, #6384]
    sub v25.2d, v20.2d, v25.2d
    smlal v19.2d, v4.2s, v9.2s
    sub v20.2d, v20.2d, v29.2d
    ldp w23, w24, [x2, #56]
    smsubl x26, w21, w23, x26
    add v29.2d, v20.2d, v27.2d
    smlal2 v18.2d, v4.4s, v17.4s
    smlal v18.2d, v5.2s, v17.2s
    smsubl x27, w22, w23, x27
    sub v27.2d, v26.2d, v30.2d
    smlal2 v18.2d, v5.4s, v16.4s
    smsubl x26, w20, w24, x26
    add v26.2d, v23.2d, v27.2d
    smlal v18.2d, v6.2s, v16.2s
    ldr q30, [x1, #592]
    smlal2 v18.2d, v6.4s, v15.4s
    smsubl x27, w21, w24, x27
    add v21.2d, v21.2d, v28.2d
    ldr q28, [x1, #736]
    str q29, [x0, #1888]
    ldr q29, [x1, #1440]
    ldp w23, w24, [x2, #72]
    sub v31.2d, v31.2d, v24.2d
    ldr q24, [x1, #1584]
    smlal v18.2d, v7.2s, v15.2s
    smlal2 v18.2d, v7.4s, v14.4s
    add v22.2d, v22.2d, v27.2d
    add v27.2d, v25.2d, v31.2d
    smsubl x26, w19, w23, x26
    str q26, [x0, #736]
    ldr q26, [x1, #2288]
    add v20.2d, v20.2d, v31.2d
    ldr q31, [x1, #2432]
    add v22.2d, v22.2d, v25.2d
    ldr q25, [x1, #3136]
    smlal v18.2d, v8.2s, v14.2s
    smsubl x27, w20, w23, x27
    add v20.2d, v20.2d, v23.2d
    ldr q23, [x1, #3280]
    smlal2 v18.2d, v8.4s, v13.4s
    smsubl x26, w17, w24, x26
    sub v22.2d, v22.2d, v21.2d
    smsubl x27, w19, w24, x27
    sub v20.2d, v20.2d, v21.2d
    ldr q21, [x1, #3984]
    str q27, [x0, #1600]
    ldr q27, [x1, #4128]
    ldp w23, w24, [x2, #88]
    smsubl x26, w16, w23, x26
    add v28.2d, v28.2d, v29.2d
    smlal v22.2d, v0.2s, v14.2s
    ldr q29, [x1, #4832]
    smsubl x27, w17, w23, x27
    sub v26.2d, v28.2d, v26.2d
    str q19, [x0, #992]
    ldr q19, [x1, #4976]
    sub v28.2d, v28.2d, v31.2d
    smlal2 v22.2d, v0.4s, v13.4s
    smsubl x26, w15, w24, x26
    str q18, [x0, #1280]
    smlal v22.2d, v1.2s, v13.2s
    add v31.2d, v26.2d, v30.2d
    smlal2 v22.2d, v1.4s, v12.4s
    smsubl x27, w16, w24, x27
    ldr q18, [x1, #5680]
    add v24.2d, v24.2d, v25.2d
    ldp w23, w24, [x2, #104]
    smlal v22.2d, v2.2s, v12.2s
    add v25.2d, v30.2d, v24.2d
    smlal2 v22.2d, v2.4s, v11.4s
    smsubl x26, w14, w23, x26
    ldr q30, [x1, #6672]
    add v23.2d, v23.2d, v21.2d
    smsubl x27, w15, w23, x27
    smlal v22.2d, v3.2s, v11.2s
    add v21.2d, v27.2d, v24.2d
    smlal2 v22.2d, v3.4s, v10.4s
    smsubl x26, w13, w24, x26
    str q31, [x2, #176]
    sub v24.2d, v23.2d, v29.2d
    smlal v22.2d, v4.2s, v10.2s
    smsubl x27, w14, w24, x27
    sub v31.2d, v23.2d, v19.2d
    smlal2 v22.2d, v4.4s, v9.4s
    ldp w23, w24, [x2, #120]
    add v29.2d, v31.2d, v27.2d
    smlal v22.2d, v5.2s, v9.2s
    sub v23.2d, v25.2d, v18.2d
    smsubl x26, w12, w23, x26
    add v19.2d, v28.2d, v23.2d
    smlal2 v20.2d, v5.4s, v17.4s
    smsubl x27, w13, w23, x27
    ldr q27, [x1, #1328]
    smlal v20.2d, v6.2s, v17.2s
    sub v25.2d, v21.2d, v30.2d
    smsubl x26, w11, w24, x26
    ldr q18, [x1, #1040]
    add v21.2d, v24.2d, v25.2d
    smlal2 v20.2d, v6.4s, v16.4s
    smsubl x27, w12, w24, x27
    str q29, [x2, #896]
    add v30.2d, v26.2d, v23.2d
    smlal v20.2d, v7.2s, v16.2s
    add v29.2d, v31.2d, v25.2d
    add v26.2d, v30.2d, v24.2d
    ldp w23, w24, [x2, #136]
    str q19, [x2, #320]
    add v29.2d, v29.2d, v28.2d
    ldr q23, [x1, #1888]
    smlal2 v20.2d, v7.4s, v15.4s
    ldr q24, [x1, #2176]
    smsubl x26, w10, w23, x26
    smlal v20.2d, v8.2s, v15.2s
    smsubl x27, w11, w23, x27
    smlal2 v20.2d, v8.4s, v14.4s
    smsubl x26, w9, w24, x26
    ldr q19, [x1, #480]
    ldr q31, [x1, #3024]
    ldr q25, [x1, #3584]
    str q21, [x2, #752]
    ldr q30, [x1, #3872]
    smsubl x27, w10, w24, x27
    ldr q28, [x1, #192]
    ldr q21, [x1, #2736]
    str q22, [x0, #1024]
    ldr q22, [x1, #4432]
    add v19.2d, v19.2d, v18.2d
    ldr q18, [x1, #4720]
    str q20, [x0, #1312]
    ldr q20, [x1, #5280]
    sub v23.2d, v19.2d, v23.2d
    sub v19.2d, v19.2d, v24.2d
    ldr q24, [x1, #5568]
    add v27.2d, v27.2d, v21.2d
    fmov d21, x28
    mov v21.d[1], x29
    sub v26.2d, v26.2d, v21.2d
    ldr q21, [x1, #6128]
    str q26, [x2, #464]
    ldr q26, [x1, #6416]
    add v31.2d, v31.2d, v25.2d
    add v25.2d, v23.2d, v28.2d
    add v28.2d, v28.2d, v27.2d
    add v27.2d, v30.2d, v27.2d
    sub v22.2d, v31.2d, v22.2d
    ldp x28, x29, [x3, #-304]
    sub v31.2d, v31.2d, v18.2d
    fmov d18, x26
    mov v18.d[1], x27
    sub v29.2d, v29.2d, v18.2d
    str q29, [x2, #608]
    ldp x26, x27, [x3, #400]
    add x26, x26, x28
    str q25, [x0, #480]
    ldr q25, [x1, #512]
    add v18.2d, v31.2d, v30.2d
    add x27, x27, x29
    ldr q30, [x1, #1072]
    sub v29.2d, v28.2d, v20.2d
    smsubl x28, w12, w23, x26
    ldr q28, [x1, #1360]
    add v20.2d, v19.2d, v29.2d
    add v24.2d, v24.2d, v21.2d
    ldr q21, [x1, #1920]
    sub v27.2d, v27.2d, v26.2d
    ldr q26, [x1, #2208]
    smsubl x29, w13, w23, x27
    add v29.2d, v23.2d, v29.2d
    add v23.2d, v22.2d, v27.2d
    str q18, [x0, #1920]
    ldr q18, [x1, #224]
    add v31.2d, v31.2d, v27.2d
    ldr q27, [x1, #2768]
    smsubl x28, w11, w24, x28
    add v29.2d, v29.2d, v22.2d
    ldr q22, [x1, #3056]
    str q20, [x0, #768]
    add v20.2d, v31.2d, v19.2d
    ldr q31, [x1, #3616]
    sub v19.2d, v29.2d, v24.2d
    ldr q29, [x1, #3904]
    smsubl x29, w12, w24, x29
    ldp w23, w24, [x2, #120]
    sub v20.2d, v20.2d, v24.2d
    smsubl x28, w14, w23, x28
    smlal v19.2d, v0.2s, v15.2s
    add v24.2d, v25.2d, v30.2d
    ldr q25, [x1, #4464]
    str q23, [x0, #1632]
    smsubl x29, w15, w23, x29
    ldr q23, [x1, #4752]
    sub v30.2d, v24.2d, v21.2d
    sub v26.2d, v24.2d, v26.2d
    smlal2 v19.2d, v0.4s, v14.4s
    smsubl x28, w13, w24, x28
    smsubl x29, w14, w24, x29
    smlal v19.2d, v1.2s, v14.2s
    add v21.2d, v30.2d, v18.2d
    smlal2 v19.2d, v1.4s, v13.4s
    ldr q24, [x1, #5312]
    add v28.2d, v28.2d, v27.2d
    ldp w23, w24, [x2, #104]
    smsubl x28, w16, w23, x28
    smlal v19.2d, v2.2s, v13.2s
    ldr q27, [x1, #5600]
    add v18.2d, v18.2d, v28.2d
    smlal2 v19.2d, v2.4s, v12.4s
    smsubl x29, w17, w23, x29
    add v22.2d, v22.2d, v31.2d
    ldr q31, [x1, #6160]
    smsubl x28, w15, w24, x28
    add v28.2d, v29.2d, v28.2d
    smlal v19.2d, v3.2s, v12.2s
    str q21, [x0, #512]
    smlal2 v19.2d, v3.4s, v11.4s
    smsubl x29, w16, w24, x29
    ldr q21, [x1, #6448]
    sub v25.2d, v22.2d, v25.2d
    smlal v19.2d, v4.2s, v11.2s
    sub v22.2d, v22.2d, v23.2d
    ldp w23, w24, [x2, #88]
    smsubl x28, w19, w23, x28
    add v29.2d, v22.2d, v29.2d
    smlal2 v19.2d, v4.4s, v10.4s
    smlal v19.2d, v5.2s, v10.2s
    smsubl x29, w20, w23, x29
    sub v23.2d, v18.2d, v24.2d
    smlal2 v19.2d, v5.4s, v9.4s
    smsubl x28, w17, w24, x28
    add v18.2d, v26.2d, v23.2d
    smlal v19.2d, v6.2s, v9.2s
    ldr q24, [x1, #608]
    smlal2 v20.2d, v6.4s, v17.4s
    smsubl x29, w19, w24, x29
    add v27.2d, v27.2d, v31.2d
    ldr q31, [x1, #752]
    str q29, [x0, #1952]
    ldr q29, [x1, #1456]
    ldp w23, w24, [x2, #72]
    sub v28.2d, v28.2d, v21.2d
    ldr q21, [x1, #1600]
    smlal v20.2d, v7.2s, v17.2s
    smlal2 v20.2d, v7.4s, v16.4s
    add v30.2d, v30.2d, v23.2d
    add v23.2d, v25.2d, v28.2d
    smsubl x28, w21, w23, x28
    str q18, [x0, #800]
    ldr q18, [x1, #2304]
    add v22.2d, v22.2d, v28.2d
    ldr q28, [x1, #2448]
    add v30.2d, v30.2d, v25.2d
    ldr q25, [x1, #3152]
    smlal v20.2d, v8.2s, v16.2s
    smsubl x29, w22, w23, x29
    add v22.2d, v22.2d, v26.2d
    ldr q26, [x1, #3296]
    smlal2 v20.2d, v8.4s, v15.4s
    smsubl x28, w20, w24, x28
    sub v30.2d, v30.2d, v27.2d
    smsubl x29, w21, w24, x29
    sub v22.2d, v22.2d, v27.2d
    ldr q27, [x1, #4000]
    str q23, [x0, #1664]
    ldr q23, [x1, #4144]
    ldp w23, w24, [x2, #56]
    smsubl x26, w4, w23, x26
    add v31.2d, v31.2d, v29.2d
    smlal v30.2d, v0.2s, v16.2s
    ldr q29, [x1, #4848]
    smsubl x27, w5, w23, x27
    sub v18.2d, v31.2d, v18.2d
    str q19, [x0, #1056]
    ldr q19, [x1, #4992]
    sub v31.2d, v31.2d, v28.2d
    smlal2 v30.2d, v0.4s, v15.4s
    smsubl x28, w22, w24, x28
    str q20, [x0, #1344]
    smlal v30.2d, v1.2s, v15.2s
    add v28.2d, v18.2d, v24.2d
    smlal2 v30.2d, v1.4s, v14.4s
    smsubl x27, w4, w24, x27
    ldr q20, [x1, #5696]
    add v21.2d, v21.2d, v25.2d
    ldp w23, w24, [x2, #40]
    smlal v30.2d, v2.2s, v14.2s
    add v25.2d, v24.2d, v21.2d
    smlal2 v30.2d, v2.4s, v13.4s
    smsubl x26, w6, w23, x26
    ldr q24, [x1, #6688]
    add v26.2d, v26.2d, v27.2d
    smsubl x27, w7, w23, x27
    smlal v30.2d, v3.2s, v13.2s
    add v27.2d, v23.2d, v21.2d
    smlal2 v30.2d, v3.4s, v12.4s
    smsubl x26, w5, w24, x26
    str q28, [x2, #192]
    sub v21.2d, v26.2d, v29.2d
    smlal v30.2d, v4.2s, v12.2s
    smsubl x27, w6, w24, x27
    sub v28.2d, v26.2d, v19.2d
    smlal2 v30.2d, v4.4s, v11.4s
    ldp w23, w24, [x2, #24]
    add v29.2d, v28.2d, v23.2d
    smlal v30.2d, v5.2s, v11.2s
    sub v26.2d, v25.2d, v20.2d
    smsubl x26, w8, w23, x26
    add v19.2d, v31.2d, v26.2d
    smlal2 v30.2d, v5.4s, v10.4s
    smsubl x27, w9, w23, x27
    ldr q23, [x1, #1392]
    smlal v30.2d, v6.2s, v10.2s
    sub v25.2d, v27.2d, v24.2d
    smsubl x26, w7, w24, x26
    ldr q20, [x1, #1104]
    add v27.2d, v21.2d, v25.2d
    smlal2 v30.2d, v6.4s, v9.4s
    smsubl x27, w8, w24, x27
    str q29, [x2, #912]
    add v24.2d, v18.2d, v26.2d
    smlal v30.2d, v7.2s, v9.2s
    add v29.2d, v28.2d, v25.2d
    ldr q18, [x1, #544]
    add v26.2d, v24.2d, v21.2d
    ldp w23, w24, [x2, #8]
    ldr q28, [x1, #3088]
    str q19, [x2, #336]
    add v29.2d, v29.2d, v31.2d
    smlal2 v22.2d, v7.4s, v17.4s
    smlal v22.2d, v8.2s, v17.2s
    smsubl x26, w10, w23, x26
    ldr q25, [x1, #1952]
    ldr q24, [x1, #2240]
    smlal2 v22.2d, v8.4s, v16.4s
    ldr q19, [x1, #3648]
    smsubl x27, w11, w23, x27
    ldr q21, [x1, #3936]
    smsubl x26, w9, w24, x26
    str q27, [x2, #768]
    ldr q31, [x1, #256]
    ldr q27, [x1, #2800]
    smsubl x27, w10, w24, x27
    add v18.2d, v18.2d, v20.2d
    ldr q20, [x1, #4496]
    str q30, [x0, #1088]
    ldr q30, [x1, #4784]
    str q22, [x0, #1376]
    ldr q22, [x1, #5344]
    sub v25.2d, v18.2d, v25.2d
    sub v18.2d, v18.2d, v24.2d
    ldr q24, [x1, #5632]
    add v23.2d, v23.2d, v27.2d
    fmov d27, x28
    mov v27.d[1], x29
    sub v29.2d, v29.2d, v27.2d
    ldr q27, [x1, #6192]
    str q29, [x2, #624]
    ldr q29, [x1, #6480]
    add v28.2d, v28.2d, v19.2d
    add v19.2d, v25.2d, v31.2d
    add v31.2d, v31.2d, v23.2d
    add v23.2d, v21.2d, v23.2d
    sub v20.2d, v28.2d, v20.2d
    ldp x28, x29, [x3, #-288]
    sub v28.2d, v28.2d, v30.2d
    fmov d30, x26
    str q19, [x0, #544]
    ldr q19, [x1, #304]
    add v21.2d, v28.2d, v21.2d
    mov v30.d[1], x27
    sub v26.2d, v26.2d, v30.2d
    str q26, [x2, #480]
    ldp x26, x27, [x3, #416]
    add x26, x26, x28
    ldr q30, [x1, #864]
    add x27, x27, x29
    sub v26.2d, v31.2d, v22.2d
    ldr q31, [x1, #1152]
    add v22.2d, v18.2d, v26.2d
    smsubl x28, w12, w23, x26
    add v24.2d, v24.2d, v27.2d
    ldr q27, [x1, #1712]
    sub v23.2d, v23.2d, v29.2d
    ldr q29, [x1, #2000]
    add v25.2d, v25.2d, v26.2d
    add v26.2d, v20.2d, v23.2d
    smsubl x29, w13, w23, x27
    str q21, [x0, #1984]
    ldr q21, [x1, #16]
    add v28.2d, v28.2d, v23.2d
    ldr q23, [x1, #2560]
    add v25.2d, v25.2d, v20.2d
    ldr q20, [x1, #2848]
    smsubl x28, w11, w24, x28
    str q22, [x0, #832]
    add v22.2d, v28.2d, v18.2d
    ldr q28, [x1, #3408]
    sub v18.2d, v25.2d, v24.2d
    ldr q25, [x1, #3696]
    smsubl x29, w12, w24, x29
    sub v22.2d, v22.2d, v24.2d
    ldp w23, w24, [x2, #24]
    smsubl x28, w10, w23, x28
    add v24.2d, v19.2d, v30.2d
    smlal v18.2d, v0.2s, v17.2s
    str q26, [x0, #1696]
    smsubl x29, w11, w23, x29
    sub v19.2d, v24.2d, v27.2d
    ldr q30, [x1, #4256]
    sub v26.2d, v24.2d, v29.2d
    smlal2 v18.2d, v0.4s, v16.4s
    ldr q27, [x1, #4544]
    smsubl x28, w9, w24, x28
    smsubl x29, w10, w24, x29
    ext v0.16b, v0.16b, v0.16b, #8
    smlal v18.2d, v1.2s, v16.2s
    add v24.2d, v19.2d, v21.2d
    smlal2 v18.2d, v1.4s, v15.4s
    ldr q29, [x1, #5104]
    ext v1.16b, v1.16b, v1.16b, #8
    ldp w23, w24, [x2, #40]
    add v31.2d, v31.2d, v23.2d
    smsubl x28, w8, w23, x28
    smlal v18.2d, v2.2s, v15.2s
    add v23.2d, v21.2d, v31.2d
    smlal2 v18.2d, v2.4s, v14.4s
    ldr q21, [x1, #5392]
    smsubl x29, w9, w23, x29
    str q24, [x0, #304]
    ext v2.16b, v2.16b, v2.16b, #8
    add v24.2d, v20.2d, v28.2d
    smsubl x28, w7, w24, x28
    ldr q20, [x1, #5952]
    add v28.2d, v25.2d, v31.2d
    smlal v18.2d, v3.2s, v14.2s
    smlal2 v18.2d, v3.4s, v13.4s
    smsubl x29, w8, w24, x29
    ext v3.16b, v3.16b, v3.16b, #8
    ldr q31, [x1, #6240]
    sub v30.2d, v24.2d, v30.2d
    smlal v18.2d, v4.2s, v13.2s
    sub v24.2d, v24.2d, v27.2d
    ldp w23, w24, [x2, #56]
    add v27.2d, v24.2d, v25.2d
    smlal2 v18.2d, v4.4s, v12.4s
    smsubl x28, w6, w23, x28
    smlal v18.2d, v5.2s, v12.2s
    ext v4.16b, v4.16b, v4.16b, #8
    smsubl x29, w7, w23, x29
    sub v25.2d, v23.2d, v29.2d
    smlal2 v18.2d, v5.4s, v11.4s
    smsubl x28, w5, w24, x28
    add v23.2d, v26.2d, v25.2d
    smsubl x29, w6, w24, x29
    smlal v18.2d, v6.2s, v11.2s
    ext v5.16b, v5.16b, v5.16b, #8
    ldr q29, [x1, #624]
    smlal2 v18.2d, v6.4s, v10.4s
    str q27, [x0, #1744]
    add v27.2d, v21.2d, v20.2d
    ldp w23, w24, [x2, #72]
    ldr q20, [x1, #768]
    ldr q21, [x1, #1472]
    ext v6.16b, v6.16b, v6.16b, #8
    smsubl x28, w4, w23, x28
    sub v28.2d, v28.2d, v31.2d
    smlal v18.2d, v7.2s, v10.2s
    ldr q31, [x1, #1616]
    smlal2 v18.2d, v7.4s, v9.4s
    add v19.2d, v19.2d, v25.2d
    add v25.2d, v30.2d, v28.2d
    smsubl x29, w5, w23, x29
    str q23, [x0, #592]
    ldr q23, [x1, #2320]
    ext v7.16b, v7.16b, v7.16b, #8
    add v24.2d, v24.2d, v28.2d
    ldr q28, [x1, #2464]
    smsubl x26, w22, w24, x26
    add v19.2d, v19.2d, v30.2d
    ldr q30, [x1, #3168]
    smlal v18.2d, v8.2s, v9.2s
    add v24.2d, v24.2d, v26.2d
    ldr q26, [x1, #3312]
    smlal2 v22.2d, v8.4s, v17.4s
    smsubl x29, w4, w24, x29
    sub v19.2d, v19.2d, v27.2d
    ldp w23, w24, [x2, #88]
    ext v8.16b, v8.16b, v8.16b, #8
    str q25, [x0, #1456]
    ldr q25, [x1, #4016]
    sub v24.2d, v24.2d, v27.2d
    ldr q27, [x1, #4160]
    smsubl x26, w21, w23, x26
    smsubl x27, w22, w23, x27
    add v20.2d, v20.2d, v21.2d
    smlal2 v19.2d, v0.4s, v9.4s
    ldr q21, [x1, #4864]
    smsubl x26, w20, w24, x26
    sub v23.2d, v20.2d, v23.2d
    str q18, [x0, #1120]
    ldr q18, [x1, #5008]
    sub v20.2d, v20.2d, v28.2d
    smlal v19.2d, v0.2s, v9.2s
    smsubl x27, w21, w24, x27
    str q22, [x0, #1408]
    smlal2 v24.2d, v1.4s, v17.4s
    add v28.2d, v23.2d, v29.2d
    smlal v24.2d, v1.2s, v17.2s
    ldp w23, w24, [x2, #104]
    ldr q22, [x1, #5712]
    add v31.2d, v31.2d, v30.2d
    smsubl x26, w19, w23, x26
    smlal2 v24.2d, v2.4s, v16.4s
    ldr q30, [x1, #6704]
    add v29.2d, v29.2d, v31.2d
    smlal v24.2d, v2.2s, v16.2s
    smsubl x27, w20, w23, x27
    add v26.2d, v26.2d, v25.2d
    smsubl x26, w17, w24, x26
    smlal2 v24.2d, v3.4s, v15.4s
    add v25.2d, v27.2d, v31.2d
    smlal v24.2d, v3.2s, v15.2s
    str q28, [x2, #208]
    smsubl x27, w19, w24, x27
    sub v21.2d, v26.2d, v21.2d
    sub v31.2d, v26.2d, v18.2d
    smlal2 v24.2d, v4.4s, v14.4s
    ldp w23, w24, [x2, #120]
    smlal v24.2d, v4.2s, v14.2s
    smsubl x26, w16, w23, x26
    add v18.2d, v31.2d, v27.2d
    smlal2 v24.2d, v5.4s, v13.4s
    sub v28.2d, v29.2d, v22.2d
    smsubl x27, w17, w23, x27
    add v26.2d, v20.2d, v28.2d
    smlal v24.2d, v5.2s, v13.2s
    smsubl x26, w15, w24, x26
    ldr q27, [x1, #1184]
    smlal2 v24.2d, v6.4s, v12.4s
    ldr q29, [x1, #896]
    sub v22.2d, v25.2d, v30.2d
    smlal v24.2d, v6.2s, v12.2s
    smsubl x27, w16, w24, x27
    add v25.2d, v21.2d, v22.2d
    str q18, [x2, #928]
    add v30.2d, v23.2d, v28.2d
    add v18.2d, v31.2d, v22.2d
    smlal2 v24.2d, v7.4s, v11.4s
    add v23.2d, v30.2d, v21.2d
    ldp w23, w24, [x2, #136]
    add v28.2d, v18.2d, v20.2d
    str q26, [x2, #352]
    ldr q31, [x1, #1744]
    smlal v24.2d, v7.2s, v11.2s
    smsubl x26, w14, w23, x26
    ldr q22, [x1, #336]
    smlal2 v24.2d, v8.4s, v10.4s
    smsubl x27, w15, w23, x27
    ldr q30, [x1, #2880]
    smlal v24.2d, v8.2s, v10.2s
    smsubl x26, w13, w24, x26
    ldr q21, [x1, #2032]
    ldr q18, [x1, #3440]
    smsubl x27, w14, w24, x27
    ldr q20, [x1, #3728]
    str q25, [x2, #784]
    ldr q26, [x1, #48]
    ldr q25, [x1, #2592]
    str q19, [x0, #880]
    ldr q19, [x1, #4288]
    add v22.2d, v22.2d, v29.2d
    ldr q29, [x1, #4576]
    str q24, [x0, #1168]
    ldr q24, [x1, #5136]
    sub v31.2d, v22.2d, v31.2d
    sub v22.2d, v22.2d, v21.2d
    ldr q21, [x1, #5424]
    add v27.2d, v27.2d, v25.2d
    fmov d25, x28
    mov v25.d[1], x29
    sub v23.2d, v23.2d, v25.2d
    ldr q25, [x1, #5984]
    str q23, [x2, #496]
    ldr q23, [x1, #6272]
    add v30.2d, v30.2d, v18.2d
    add v18.2d, v31.2d, v26.2d
    add v26.2d, v26.2d, v27.2d
    add v27.2d, v20.2d, v27.2d
    sub v19.2d, v30.2d, v19.2d
    ldp x28, x29, [x3, #-272]
    sub v30.2d, v30.2d, v29.2d
    fmov d29, x26
    mov v29.d[1], x27
    sub v28.2d, v28.2d, v29.2d
    str q28, [x2, #640]
    ldp x26, x27, [x3, #432]
    add x26, x26, x28
    str q18, [x0, #336]
    ldr q29, [x1, #368]
    add v18.2d, v30.2d, v20.2d
    add x27, x27, x29
    ldr q28, [x1, #928]
    sub v20.2d, v26.2d, v24.2d
    smsubl x28, w16, w23, x26
    ldr q26, [x1, #1216]
    add v24.2d, v22.2d, v20.2d
    add v21.2d, v21.2d, v25.2d
    ldr q25, [x1, #1776]
    sub v27.2d, v27.2d, v23.2d
    ldr q23, [x1, #2064]
    smsubl x29, w17, w23, x27
    add v31.2d, v31.2d, v20.2d
    add v20.2d, v19.2d, v27.2d
    str q18, [x0, #1776]
    ldr q18, [x1, #80]
    add v30.2d, v30.2d, v27.2d
    ldr q27, [x1, #2624]
    smsubl x28, w15, w24, x28
    add v19.2d, v31.2d, v19.2d
    ldr q31, [x1, #2912]
    str q24, [x0, #624]
    add v24.2d, v30.2d, v22.2d
    ldr q30, [x1, #3472]
    sub v22.2d, v19.2d, v21.2d
    ldr q19, [x1, #3760]
    smsubl x29, w16, w24, x29
    ldp w23, w24, [x2, #120]
    sub v24.2d, v24.2d, v21.2d
    smsubl x28, w19, w23, x28
    smlal2 v22.2d, v0.4s, v10.4s
    add v21.2d, v29.2d, v28.2d
    ldr q28, [x1, #4320]
    str q20, [x0, #1488]
    smsubl x29, w20, w23, x29
    ldr q29, [x1, #4608]
    sub v20.2d, v21.2d, v25.2d
    sub v25.2d, v21.2d, v23.2d
    smlal v22.2d, v0.2s, v10.2s
    smsubl x28, w17, w24, x28
    smsubl x29, w19, w24, x29
    smlal2 v22.2d, v1.4s, v9.4s
    add v21.2d, v20.2d, v18.2d
    smlal v22.2d, v1.2s, v9.2s
    ldr q23, [x1, #5168]
    add v26.2d, v26.2d, v27.2d
    ldp w23, w24, [x2, #104]
    smsubl x28, w21, w23, x28
    smlal2 v24.2d, v2.4s, v17.4s
    ldr q27, [x1, #5456]
    add v18.2d, v18.2d, v26.2d
    smlal v24.2d, v2.2s, v17.2s
    smsubl x29, w22, w23, x29
    add v31.2d, v31.2d, v30.2d
    ldr q30, [x1, #6016]
    smsubl x28, w20, w24, x28
    add v26.2d, v19.2d, v26.2d
    smlal2 v24.2d, v3.4s, v16.4s
    str q21, [x0, #368]
    smlal v24.2d, v3.2s, v16.2s
    smsubl x29, w21, w24, x29
    ldr q21, [x1, #6304]
    sub v28.2d, v31.2d, v28.2d
    smlal2 v24.2d, v4.4s, v15.4s
    sub v31.2d, v31.2d, v29.2d
    ldp w23, w24, [x2, #88]
    smsubl x26, w4, w23, x26
    add v29.2d, v31.2d, v19.2d
    smlal v24.2d, v4.2s, v15.2s
    smlal2 v24.2d, v5.4s, v14.4s
    smsubl x27, w5, w23, x27
    sub v19.2d, v18.2d, v23.2d
    smlal v24.2d, v5.2s, v14.2s
    smsubl x28, w22, w24, x28
    add v23.2d, v25.2d, v19.2d
    smlal2 v24.2d, v6.4s, v13.4s
    ldr q18, [x1, #640]
    smlal v24.2d, v6.2s, v13.2s
    smsubl x27, w4, w24, x27
    add v30.2d, v27.2d, v30.2d
    ldr q27, [x1, #784]
    str q29, [x0, #1808]
    ldr q29, [x1, #1488]
    ldp w23, w24, [x2, #72]
    sub v26.2d, v26.2d, v21.2d
    ldr q21, [x1, #1632]
    smlal2 v24.2d, v7.4s, v12.4s
    smlal v24.2d, v7.2s, v12.2s
    add v20.2d, v20.2d, v19.2d
    add v19.2d, v28.2d, v26.2d
    smsubl x26, w6, w23, x26
    str q23, [x0, #656]
    ldr q23, [x1, #2336]
    add v31.2d, v31.2d, v26.2d
    ldr q26, [x1, #2480]
    add v20.2d, v20.2d, v28.2d
    ldr q28, [x1, #3184]
    smlal2 v24.2d, v8.4s, v11.4s
    smsubl x27, w7, w23, x27
    add v31.2d, v31.2d, v25.2d
    ldr q25, [x1, #3328]
    smlal v24.2d, v8.2s, v11.2s
    smsubl x26, w5, w24, x26
    sub v20.2d, v20.2d, v30.2d
    smsubl x27, w6, w24, x27
    sub v31.2d, v31.2d, v30.2d
    ldr q30, [x1, #4032]
    str q19, [x0, #1520]
    ldr q19, [x1, #4176]
    ldp w23, w24, [x2, #56]
    smsubl x26, w8, w23, x26
    add v27.2d, v27.2d, v29.2d
    smlal2 v20.2d, v0.4s, v11.4s
    ldr q29, [x1, #4880]
    smsubl x27, w9, w23, x27
    sub v23.2d, v27.2d, v23.2d
    str q22, [x0, #912]
    ldr q22, [x1, #5024]
    sub v27.2d, v27.2d, v26.2d
    smlal v20.2d, v0.2s, v11.2s
    smsubl x26, w7, w24, x26
    str q24, [x0, #1200]
    smlal2 v20.2d, v1.4s, v10.4s
    add v26.2d, v23.2d, v18.2d
    smlal v20.2d, v1.2s, v10.2s
    smsubl x27, w8, w24, x27
    ldr q24, [x1, #5728]
    add v21.2d, v21.2d, v28.2d
    ldp w23, w24, [x2, #40]
    smlal2 v20.2d, v2.4s, v9.4s
    add v28.2d, v18.2d, v21.2d
    smlal v20.2d, v2.2s, v9.2s
    smsubl x26, w10, w23, x26
    ldr q18, [x1, #6720]
    add v25.2d, v25.2d, v30.2d
    smsubl x27, w11, w23, x27
    smlal2 v31.2d, v3.4s, v17.4s
    add v30.2d, v19.2d, v21.2d
    smlal v31.2d, v3.2s, v17.2s
    smsubl x26, w9, w24, x26
    str q26, [x2, #224]
    sub v21.2d, v25.2d, v29.2d
    smlal2 v31.2d, v4.4s, v16.4s
    smsubl x27, w10, w24, x27
    sub v26.2d, v25.2d, v22.2d
    smlal v31.2d, v4.2s, v16.2s
    ldp w23, w24, [x2, #24]
    add v29.2d, v26.2d, v19.2d
    smlal2 v31.2d, v5.4s, v15.4s
    sub v28.2d, v28.2d, v24.2d
    smsubl x26, w12, w23, x26
    add v25.2d, v27.2d, v28.2d
    smlal v31.2d, v5.2s, v15.2s
    smsubl x27, w13, w23, x27
    ldr q22, [x1, #1248]
    smlal2 v31.2d, v6.4s, v14.4s
    sub v19.2d, v30.2d, v18.2d
    smsubl x26, w11, w24, x26
    ldr q24, [x1, #960]
    add v18.2d, v21.2d, v19.2d
    smlal v31.2d, v6.2s, v14.2s
    smsubl x27, w12, w24, x27
    str q29, [x2, #944]
    add v30.2d, v23.2d, v28.2d
    smlal2 v31.2d, v7.4s, v13.4s
    add v29.2d, v26.2d, v19.2d
    ldr q19, [x1, #400]
    add v26.2d, v30.2d, v21.2d
    ldp w23, w24, [x2, #8]
    ldr q23, [x1, #2944]
    str q25, [x2, #368]
    add v29.2d, v29.2d, v27.2d
    smlal v31.2d, v7.2s, v13.2s
    smlal2 v31.2d, v8.4s, v12.4s
    smsubl x26, w14, w23, x26
    ldr q28, [x1, #1808]
    ldr q30, [x1, #2096]
    smlal v31.2d, v8.2s, v12.2s
    ldr q21, [x1, #3504]
    smsubl x27, w15, w23, x27
    ldr q25, [x1, #3792]
    smsubl x26, w13, w24, x26
    str q18, [x2, #800]
    ldr q18, [x1, #112]
    ldr q27, [x1, #2656]
    smsubl x27, w14, w24, x27
    add v19.2d, v19.2d, v24.2d
    ldr q24, [x1, #4352]
    str q20, [x0, #944]
    ldr q20, [x1, #4640]
    str q31, [x0, #1232]
    ldr q31, [x1, #5200]
    sub v28.2d, v19.2d, v28.2d
    sub v19.2d, v19.2d, v30.2d
    ldr q30, [x1, #5488]
    add v22.2d, v22.2d, v27.2d
    fmov d27, x28
    mov v27.d[1], x29
    sub v29.2d, v29.2d, v27.2d
    ldr q27, [x1, #6048]
    str q29, [x2, #656]
    ldr q29, [x1, #6336]
    add v23.2d, v23.2d, v21.2d
    add v21.2d, v28.2d, v18.2d
    add v18.2d, v18.2d, v22.2d
    add v22.2d, v25.2d, v22.2d
    sub v24.2d, v23.2d, v24.2d
    ldp x28, x29, [x3, #-256]
    sub v23.2d, v23.2d, v20.2d
    fmov d20, x26
    str q21, [x0, #400]
    ldr q21, [x1, #432]
    add v25.2d, v23.2d, v25.2d
    mov v20.d[1], x27
    sub v26.2d, v26.2d, v20.2d
    str q26, [x2, #512]
    ldp x26, x27, [x3, #448]
    add x26, x26, x28
    add x27, x27, x29
    ldr q20, [x1, #992]
    sub v26.2d, v18.2d, v31.2d
    smsubl x28, w16, w23, x26
    ldr q18, [x1, #1280]
    add v31.2d, v19.2d, v26.2d
    add v30.2d, v30.2d, v27.2d
    ldr q27, [x1, #1840]
    sub v22.2d, v22.2d, v29.2d
    ldr q29, [x1, #2128]
    smsubl x29, w17, w23, x27
    add v28.2d, v28.2d, v26.2d
    add v26.2d, v24.2d, v22.2d
    str q25, [x0, #1840]
    ldr q25, [x1, #144]
    add v23.2d, v23.2d, v22.2d
    ldr q22, [x1, #2688]
    smsubl x28, w15, w24, x28
    add v28.2d, v28.2d, v24.2d
    ldr q24, [x1, #2976]
    str q31, [x0, #688]
    add v23.2d, v23.2d, v19.2d
    ldr q31, [x1, #3536]
    sub v19.2d, v28.2d, v30.2d
    ldr q28, [x1, #3824]
    smsubl x29, w16, w24, x29
    ldp w23, w24, [x2, #24]
    sub v23.2d, v23.2d, v30.2d
    smsubl x28, w14, w23, x28
    smlal2 v19.2d, v0.4s, v12.4s
    add v30.2d, v21.2d, v20.2d
    ldr q21, [x1, #4384]
    str q26, [x0, #1552]
    smsubl x29, w15, w23, x29
    ldr q20, [x1, #4672]
    sub v26.2d, v30.2d, v27.2d
    sub v27.2d, v30.2d, v29.2d
    smlal v19.2d, v0.2s, v12.2s
    smsubl x28, w13, w24, x28
    smsubl x29, w14, w24, x29
    smlal2 v19.2d, v1.4s, v11.4s
    add v30.2d, v26.2d, v25.2d
    smlal v19.2d, v1.2s, v11.2s
    ldr q29, [x1, #5232]
    add v18.2d, v18.2d, v22.2d
    ldp w23, w24, [x2, #40]
    smsubl x28, w12, w23, x28
    smlal2 v19.2d, v2.4s, v10.4s
    ldr q22, [x1, #5520]
    add v25.2d, v25.2d, v18.2d
    smlal v19.2d, v2.2s, v10.2s
    smsubl x29, w13, w23, x29
    add v24.2d, v24.2d, v31.2d
    ldr q31, [x1, #6080]
    smsubl x28, w11, w24, x28
    add v18.2d, v28.2d, v18.2d
    smlal2 v19.2d, v3.4s, v9.4s
    str q30, [x0, #432]
    smlal v19.2d, v3.2s, v9.2s
    smsubl x29, w12, w24, x29
    ldr q30, [x1, #6368]
    sub v21.2d, v24.2d, v21.2d
    smlal2 v23.2d, v4.4s, v17.4s
    sub v20.2d, v24.2d, v20.2d
    ldp w23, w24, [x2, #56]
    smsubl x28, w10, w23, x28
    add v24.2d, v20.2d, v28.2d
    smlal v23.2d, v4.2s, v17.2s
    smlal2 v23.2d, v5.4s, v16.4s
    smsubl x29, w11, w23, x29
    sub v28.2d, v25.2d, v29.2d
    smlal v23.2d, v5.2s, v16.2s
    smsubl x28, w9, w24, x28
    add v25.2d, v27.2d, v28.2d
    smlal2 v23.2d, v6.4s, v15.4s
    ldr q29, [x1, #656]
    smlal v23.2d, v6.2s, v15.2s
    smsubl x29, w10, w24, x29
    add v22.2d, v22.2d, v31.2d
    ldr q31, [x1, #800]
    str q24, [x0, #1872]
    ldr q24, [x1, #1504]
    ldp w23, w24, [x2, #72]
    sub v18.2d, v18.2d, v30.2d
    ldr q30, [x1, #1648]
    smlal2 v23.2d, v7.4s, v14.4s
    smlal v23.2d, v7.2s, v14.2s
    add v28.2d, v26.2d, v28.2d
    add v26.2d, v21.2d, v18.2d
    smsubl x28, w8, w23, x28
    str q25, [x0, #720]
    ldr q25, [x1, #2352]
    add v18.2d, v20.2d, v18.2d
    ldr q20, [x1, #2496]
    add v28.2d, v28.2d, v21.2d
    ldr q21, [x1, #3200]
    smlal2 v23.2d, v8.4s, v13.4s
    smsubl x29, w9, w23, x29
    add v18.2d, v18.2d, v27.2d
    ldr q27, [x1, #3344]
    smlal v23.2d, v8.2s, v13.2s
    smsubl x28, w7, w24, x28
    sub v28.2d, v28.2d, v22.2d
    smsubl x29, w8, w24, x29
    sub v18.2d, v18.2d, v22.2d
    ldr q22, [x1, #4048]
    str q26, [x0, #1584]
    ldr q26, [x1, #4192]
    ldp w23, w24, [x2, #88]
    smsubl x28, w6, w23, x28
    add v31.2d, v31.2d, v24.2d
    smlal2 v28.2d, v0.4s, v13.4s
    ldr q24, [x1, #4896]
    smsubl x29, w7, w23, x29
    sub v25.2d, v31.2d, v25.2d
    str q19, [x0, #976]
    ldr q19, [x1, #5040]
    sub v31.2d, v31.2d, v20.2d
    smlal v28.2d, v0.2s, v13.2s
    smsubl x28, w5, w24, x28
    str q23, [x0, #1264]
    smlal2 v28.2d, v1.4s, v12.4s
    add v20.2d, v25.2d, v29.2d
    smlal v28.2d, v1.2s, v12.2s
    smsubl x29, w6, w24, x29
    ldr q23, [x1, #5744]
    add v30.2d, v30.2d, v21.2d
    ldp w23, w24, [x2, #104]
    smlal2 v28.2d, v2.4s, v11.4s
    add v21.2d, v29.2d, v30.2d
    smlal v28.2d, v2.2s, v11.2s
    smsubl x28, w4, w23, x28
    ldr q29, [x1, #6736]
    add v27.2d, v27.2d, v22.2d
    smsubl x29, w5, w23, x29
    smlal2 v28.2d, v3.4s, v10.4s
    add v22.2d, v26.2d, v30.2d
    smlal v28.2d, v3.2s, v10.2s
    smsubl x26, w22, w24, x26
    str q20, [x2, #240]
    sub v30.2d, v27.2d, v24.2d
    smlal2 v28.2d, v4.4s, v9.4s
    smsubl x29, w4, w24, x29
    sub v27.2d, v27.2d, v19.2d
    smlal v28.2d, v4.2s, v9.2s
    ldp w23, w24, [x2, #120]
    add v20.2d, v27.2d, v26.2d
    smlal2 v18.2d, v5.4s, v17.4s
    sub v24.2d, v21.2d, v23.2d
    smsubl x26, w21, w23, x26
    add v26.2d, v31.2d, v24.2d
    smlal v18.2d, v5.2s, v17.2s
    smsubl x27, w22, w23, x27
    ldr q21, [x1, #1312]
    smlal2 v18.2d, v6.4s, v16.4s
    sub v19.2d, v22.2d, v29.2d
    smsubl x26, w20, w24, x26
    ldr q23, [x1, #1024]
    add v22.2d, v30.2d, v19.2d
    smlal v18.2d, v6.2s, v16.2s
    smsubl x27, w21, w24, x27
    str q20, [x2, #960]
    add v25.2d, v25.2d, v24.2d
    smlal2 v18.2d, v7.4s, v15.4s
    add v20.2d, v27.2d, v19.2d
    add v29.2d, v25.2d, v30.2d
    ldp w23, w24, [x2, #136]
    str q26, [x2, #384]
    add v24.2d, v20.2d, v31.2d
    ldr q27, [x1, #1872]
    smlal v18.2d, v7.2s, v15.2s
    ldr q19, [x1, #2160]
    smsubl x26, w19, w23, x26
    smlal2 v18.2d, v8.4s, v14.4s
    smsubl x27, w20, w23, x27
    smlal v18.2d, v8.2s, v14.2s
    smsubl x26, w17, w24, x26
    ldr q25, [x1, #464]
    ldr q30, [x1, #3008]
    ldr q26, [x1, #3568]
    str q22, [x2, #816]
    ldr q20, [x1, #3856]
    smsubl x27, w19, w24, x27
    ldr q31, [x1, #176]
    ldr q22, [x1, #2720]
    str q28, [x0, #1008]
    ldr q28, [x1, #4416]
    add v25.2d, v25.2d, v23.2d
    ldr q23, [x1, #4704]
    str q18, [x0, #1296]
    ldr q18, [x1, #5264]
    sub v27.2d, v25.2d, v27.2d
    sub v25.2d, v25.2d, v19.2d
    ldr q19, [x1, #5552]
    add v21.2d, v21.2d, v22.2d
    fmov d22, x28
    mov v22.d[1], x29
    sub v29.2d, v29.2d, v22.2d
    ldr q22, [x1, #6112]
    str q29, [x2, #528]
    ldr q29, [x1, #6400]
    add v30.2d, v30.2d, v26.2d
    add v26.2d, v27.2d, v31.2d
    add v31.2d, v31.2d, v21.2d
    add v21.2d, v20.2d, v21.2d
    sub v28.2d, v30.2d, v28.2d
    ldp x28, x29, [x3, #-240]
    sub v30.2d, v30.2d, v23.2d
    fmov d23, x26
    mov v23.d[1], x27
    sub v24.2d, v24.2d, v23.2d
    str q24, [x2, #672]
    ldp x26, x27, [x3, #464]
    add x26, x26, x28
    str q26, [x0, #464]
    ldr q23, [x1, #496]
    add v24.2d, v30.2d, v20.2d
    add x27, x27, x29
    ldr q26, [x1, #1056]
    sub v20.2d, v31.2d, v18.2d
    smsubl x28, w21, w23, x26
    ldr q31, [x1, #1344]
    add v18.2d, v25.2d, v20.2d
    add v19.2d, v19.2d, v22.2d
    ldr q22, [x1, #1904]
    sub v21.2d, v21.2d, v29.2d
    ldr q29, [x1, #2192]
    smsubl x29, w22, w23, x27
    add v27.2d, v27.2d, v20.2d
    add v20.2d, v28.2d, v21.2d
    str q24, [x0, #1904]
    ldr q24, [x1, #208]
    add v30.2d, v30.2d, v21.2d
    ldr q21, [x1, #2752]
    smsubl x28, w20, w24, x28
    add v27.2d, v27.2d, v28.2d
    ldr q28, [x1, #3040]
    str q18, [x0, #752]
    add v18.2d, v30.2d, v25.2d
    ldr q30, [x1, #3600]
    sub v25.2d, v27.2d, v19.2d
    ldr q27, [x1, #3888]
    smsubl x29, w21, w24, x29
    ldp w23, w24, [x2, #120]
    sub v18.2d, v18.2d, v19.2d
    smsubl x26, w4, w23, x26
    smlal2 v25.2d, v0.4s, v14.4s
    add v19.2d, v23.2d, v26.2d
    ldr q23, [x1, #4448]
    str q20, [x0, #1616]
    smsubl x27, w5, w23, x27
    ldr q26, [x1, #4736]
    sub v20.2d, v19.2d, v22.2d
    sub v22.2d, v19.2d, v29.2d
    smlal v25.2d, v0.2s, v14.2s
    smsubl x28, w22, w24, x28
    smsubl x27, w4, w24, x27
    smlal2 v25.2d, v1.4s, v13.4s
    add v19.2d, v20.2d, v24.2d
    smlal v25.2d, v1.2s, v13.2s
    ldr q29, [x1, #5296]
    add v31.2d, v31.2d, v21.2d
    ldp w23, w24, [x2, #104]
    smsubl x26, w6, w23, x26
    smlal2 v25.2d, v2.4s, v12.4s
    ldr q21, [x1, #5584]
    add v24.2d, v24.2d, v31.2d
    smlal v25.2d, v2.2s, v12.2s
    smsubl x27, w7, w23, x27
    add v28.2d, v28.2d, v30.2d
    ldr q30, [x1, #6144]
    smsubl x26, w5, w24, x26
    add v31.2d, v27.2d, v31.2d
    smlal2 v25.2d, v3.4s, v11.4s
    str q19, [x0, #496]
    smlal v25.2d, v3.2s, v11.2s
    smsubl x27, w6, w24, x27
    ldr q19, [x1, #6432]
    sub v23.2d, v28.2d, v23.2d
    smlal2 v25.2d, v4.4s, v10.4s
    sub v28.2d, v28.2d, v26.2d
    ldp w23, w24, [x2, #88]
    smsubl x26, w8, w23, x26
    add v26.2d, v28.2d, v27.2d
    smlal v25.2d, v4.2s, v10.2s
    smlal2 v25.2d, v5.4s, v9.4s
    smsubl x27, w9, w23, x27
    sub v27.2d, v24.2d, v29.2d
    smlal v25.2d, v5.2s, v9.2s
    smsubl x26, w7, w24, x26
    add v24.2d, v22.2d, v27.2d
    smlal2 v18.2d, v6.4s, v17.4s
    ldr q29, [x1, #672]
    smlal v18.2d, v6.2s, v17.2s
    smsubl x27, w8, w24, x27
    add v30.2d, v21.2d, v30.2d
    ldr q21, [x1, #816]
    str q26, [x0, #1936]
    ldr q26, [x1, #1520]
    ldp w23, w24, [x2, #72]
    sub v31.2d, v31.2d, v19.2d
    ldr q19, [x1, #1664]
    smlal2 v18.2d, v7.4s, v16.4s
    smlal v18.2d, v7.2s, v16.2s
    add v20.2d, v20.2d, v27.2d
    add v27.2d, v23.2d, v31.2d
    smsubl x26, w10, w23, x26
    str q24, [x0, #784]
    ldr q24, [x1, #2368]
    add v28.2d, v28.2d, v31.2d
    ldr q31, [x1, #2512]
    add v20.2d, v20.2d, v23.2d
    ldr q23, [x1, #3216]
    smlal2 v18.2d, v8.4s, v15.4s
    smsubl x27, w11, w23, x27
    add v28.2d, v28.2d, v22.2d
    ldr q22, [x1, #3360]
    smlal v18.2d, v8.2s, v15.2s
    smsubl x26, w9, w24, x26
    sub v20.2d, v20.2d, v30.2d
    smsubl x27, w10, w24, x27
    sub v28.2d, v28.2d, v30.2d
    ldr q30, [x1, #4064]
    str q27, [x0, #1648]
    ldr q27, [x1, #4208]
    ldp w23, w24, [x2, #56]
    smsubl x26, w12, w23, x26
    add v21.2d, v21.2d, v26.2d
    smlal2 v20.2d, v0.4s, v15.4s
    ldr q26, [x1, #4912]
    smsubl x27, w13, w23, x27
    sub v24.2d, v21.2d, v24.2d
    str q25, [x0, #1040]
    ldr q25, [x1, #5056]
    sub v21.2d, v21.2d, v31.2d
    smlal v20.2d, v0.2s, v15.2s
    smsubl x26, w11, w24, x26
    str q18, [x0, #1328]
    smlal2 v20.2d, v1.4s, v14.4s
    add v31.2d, v24.2d, v29.2d
    smlal v20.2d, v1.2s, v14.2s
    smsubl x27, w12, w24, x27
    ldr q18, [x1, #5760]
    add v19.2d, v19.2d, v23.2d
    ldp w23, w24, [x2, #40]
    smlal2 v20.2d, v2.4s, v13.4s
    add v23.2d, v29.2d, v19.2d
    smlal v20.2d, v2.2s, v13.2s
    smsubl x26, w14, w23, x26
    ldr q29, [x1, #6752]
    add v22.2d, v22.2d, v30.2d
    smsubl x27, w15, w23, x27
    smlal2 v20.2d, v3.4s, v12.4s
    add v30.2d, v27.2d, v19.2d
    smlal v20.2d, v3.2s, v12.2s
    smsubl x26, w13, w24, x26
    str q31, [x2, #256]
    sub v19.2d, v22.2d, v26.2d
    smlal2 v20.2d, v4.4s, v11.4s
    smsubl x27, w14, w24, x27
    sub v31.2d, v22.2d, v25.2d
    smlal v20.2d, v4.2s, v11.2s
    ldp w23, w24, [x2, #24]
    add v26.2d, v31.2d, v27.2d
    smlal2 v20.2d, v5.4s, v10.4s
    sub v22.2d, v23.2d, v18.2d
    smsubl x26, w16, w23, x26
    add v25.2d, v21.2d, v22.2d
    smlal v20.2d, v5.2s, v10.2s
    smsubl x27, w17, w23, x27
    ldr q27, [x1, #1376]
    smlal2 v20.2d, v6.4s, v9.4s
    sub v23.2d, v30.2d, v29.2d
    smsubl x26, w15, w24, x26
    ldr q18, [x1, #1088]
    add v30.2d, v19.2d, v23.2d
    smlal v20.2d, v6.2s, v9.2s
    smsubl x27, w16, w24, x27
    str q26, [x2, #976]
    add v29.2d, v24.2d, v22.2d
    smlal2 v28.2d, v7.4s, v17.4s
    add v26.2d, v31.2d, v23.2d
    ldr q24, [x1, #528]
    add v22.2d, v29.2d, v19.2d
    ldp w23, w24, [x2, #8]
    ldr q29, [x1, #3072]
    str q25, [x2, #400]
    add v31.2d, v26.2d, v21.2d
    smlal v28.2d, v7.2s, v17.2s
    smlal2 v28.2d, v8.4s, v16.4s
    smsubl x26, w19, w23, x26
    ldr q23, [x1, #1936]
    ldr q19, [x1, #2224]
    smlal v28.2d, v8.2s, v16.2s
    ldr q25, [x1, #3632]
    smsubl x27, w20, w23, x27
    ldr q26, [x1, #3920]
    smsubl x26, w17, w24, x26
    str q30, [x2, #832]
    ldr q21, [x1, #240]
    ldr q30, [x1, #2784]
    smsubl x27, w19, w24, x27
    add v24.2d, v24.2d, v18.2d
    ldr q18, [x1, #4480]
    str q20, [x0, #1072]
    ldr q20, [x1, #4768]
    str q28, [x0, #1360]
    ldr q28, [x1, #5328]
    sub v23.2d, v24.2d, v23.2d
    sub v24.2d, v24.2d, v19.2d
    ldr q19, [x1, #5616]
    add v30.2d, v27.2d, v30.2d
    fmov d27, x28
    mov v27.d[1], x29
    sub v31.2d, v31.2d, v27.2d
    ldr q27, [x1, #6176]
    str q31, [x2, #688]
    add v31.2d, v23.2d, v21.2d
    add v21.2d, v21.2d, v30.2d
    add v29.2d, v29.2d, v25.2d
    ldr q25, [x1, #6464]
    ldp x28, x29, [x3, #-224]
    add v30.2d, v26.2d, v30.2d
    sub v18.2d, v29.2d, v18.2d
    str q31, [x0, #528]
    fmov d31, x26
    sub v29.2d, v29.2d, v20.2d
    mov v31.d[1], x27
    sub v20.2d, v22.2d, v31.2d
    str q20, [x2, #544]
    ldp x26, x27, [x3, #480]
    add x26, x26, x28
    add x27, x27, x29
    add v22.2d, v29.2d, v26.2d
    ldr q31, [x1, #1120]
    smsubl x28, w21, w23, x26
    ldr q20, [x1, #1968]
    sub v26.2d, v21.2d, v28.2d
    smsubl x29, w22, w23, x27
    add v21.2d, v24.2d, v26.2d
    ldr q28, [x1, #2816]
    add v19.2d, v19.2d, v27.2d
    smsubl x28, w20, w24, x28
    ldr q27, [x1, #3664]
    sub v30.2d, v30.2d, v25.2d
    ldr q25, [x1, #4512]
    add v23.2d, v23.2d, v26.2d
    add v26.2d, v18.2d, v30.2d
    str q22, [x0, #1968]
    ldr q22, [x1, #272]
    smsubl x29, w21, w24, x29
    add v29.2d, v29.2d, v30.2d
    ldr q30, [x1, #5360]
    add v23.2d, v23.2d, v18.2d
    str q21, [x0, #816]
    add v18.2d, v29.2d, v24.2d
    sub v21.2d, v23.2d, v19.2d
    ldp w23, w24, [x2, #24]
    smsubl x28, w19, w23, x28
    ldr q29, [x1, #6208]
    sub v24.2d, v18.2d, v19.2d
    smsubl x29, w20, w23, x29
    smsubl x28, w17, w24, x28
    sub v23.2d, v31.2d, v20.2d
    add v18.2d, v23.2d, v22.2d
    smlal2 v21.2d, v0.4s, v16.4s
    smsubl x29, w19, w24, x29
    str q26, [x0, #1680]
    add v19.2d, v22.2d, v28.2d
    smlal v21.2d, v0.2s, v16.2s
    ldp w23, w24, [x2, #40]
    smsubl x28, w16, w23, x28
    smlal2 v21.2d, v1.4s, v15.4s
    sub v20.2d, v27.2d, v25.2d
    smlal v21.2d, v1.2s, v15.2s
    smsubl x29, w17, w23, x29
    sub v26.2d, v19.2d, v30.2d
    smsubl x28, w15, w24, x28
    ldr q22, [x1, #688]
    str q18, [x0, #560]
    add v30.2d, v31.2d, v26.2d
    smlal2 v21.2d, v2.4s, v14.4s
    ldr q25, [x1, #832]
    smlal v21.2d, v2.2s, v14.2s
    smsubl x29, w16, w24, x29
    ldr q19, [x1, #1536]
    add v18.2d, v20.2d, v28.2d
    smlal2 v21.2d, v3.4s, v13.4s
    ldp w23, w24, [x2, #56]
    add v26.2d, v23.2d, v26.2d
    ldr q23, [x1, #1680]
    str q27, [x0, #2000]
    add v27.2d, v27.2d, v28.2d
    smlal v21.2d, v3.2s, v13.2s
    ldr q28, [x1, #2384]
    smsubl x28, w14, w23, x28
    add v26.2d, v26.2d, v20.2d
    ldr q20, [x1, #2528]
    str q30, [x0, #848]
    smlal2 v21.2d, v4.4s, v12.4s
    smsubl x29, w15, w23, x29
    add v30.2d, v27.2d, v31.2d
    sub v31.2d, v26.2d, v29.2d
    smsubl x28, w13, w24, x28
    sub v27.2d, v30.2d, v29.2d
    smlal v21.2d, v4.2s, v12.2s
    smlal2 v21.2d, v5.4s, v11.4s
    smsubl x29, w14, w24, x29
    str q18, [x0, #1712]
    smlal v21.2d, v5.2s, v11.2s
    ldr q26, [x1, #3232]
    smlal2 v21.2d, v6.4s, v10.4s
    ldp w23, w24, [x2, #72]
    smlal v21.2d, v6.2s, v10.2s
    ldr q30, [x1, #3376]
    smlal2 v21.2d, v7.4s, v9.4s
    smlal v21.2d, v7.2s, v9.2s
    smsubl x28, w12, w23, x28
    smlal2 v24.2d, v8.4s, v17.4s
    smsubl x29, w13, w23, x29
    smlal v24.2d, v8.2s, v17.2s
    ldr q29, [x1, #4080]
    ldr q18, [x1, #4224]
    smsubl x28, w11, w24, x28
    add v19.2d, v25.2d, v19.2d
    smsubl x29, w12, w24, x29
    smlal2 v31.2d, v0.4s, v17.4s
    ldr q25, [x1, #4928]
    sub v28.2d, v19.2d, v28.2d
    ldp w23, w24, [x2, #88]
    str q21, [x0, #1104]
    ldr q21, [x1, #5072]
    smlal v31.2d, v0.2s, v17.2s
    sub v19.2d, v19.2d, v20.2d
    smsubl x28, w10, w23, x28
    str q24, [x0, #1392]
    smsubl x29, w11, w23, x29
    smlal2 v31.2d, v1.4s, v16.4s
    add v20.2d, v28.2d, v22.2d
    smlal v31.2d, v1.2s, v16.2s
    ldr q24, [x1, #5776]
    add v23.2d, v23.2d, v26.2d
    smsubl x28, w9, w24, x28
    smsubl x29, w10, w24, x29
    smlal2 v31.2d, v2.4s, v15.4s
    add v26.2d, v22.2d, v23.2d
    smlal v31.2d, v2.2s, v15.2s
    ldr q22, [x1, #6768]
    ldp w23, w24, [x2, #104]
    add v30.2d, v30.2d, v29.2d
    smsubl x28, w8, w23, x28
    add v29.2d, v18.2d, v23.2d
    smlal2 v31.2d, v3.4s, v14.4s
    str q20, [x2, #272]
    smlal v31.2d, v3.2s, v14.2s
    smsubl x29, w9, w23, x29
    sub v20.2d, v30.2d, v25.2d
    smlal2 v31.2d, v4.4s, v13.4s
    smsubl x28, w7, w24, x28
    sub v23.2d, v30.2d, v21.2d
    smsubl x29, w8, w24, x29
    smlal v31.2d, v4.2s, v13.2s
    add v21.2d, v23.2d, v18.2d
    smlal2 v31.2d, v5.4s, v12.4s
    ldp w23, w24, [x2, #120]
    sub v26.2d, v26.2d, v24.2d
    smsubl x28, w6, w23, x28
    add v25.2d, v19.2d, v26.2d
    smlal v31.2d, v5.2s, v12.2s
    smlal2 v31.2d, v6.4s, v11.4s
    smsubl x29, w7, w23, x29
    sub v30.2d, v29.2d, v22.2d
    smsubl x28, w5, w24, x28
    add v18.2d, v20.2d, v30.2d
    smlal v31.2d, v6.2s, v11.2s
    str q21, [x2, #992]
    smlal2 v31.2d, v7.4s, v10.4s
    smsubl x29, w6, w24, x29
    add v29.2d, v28.2d, v26.2d
    add v24.2d, v23.2d, v30.2d
    add v22.2d, v29.2d, v20.2d
    ldp w23, w24, [x2, #136]
    smlal v31.2d, v7.2s, v10.2s
    add v21.2d, v24.2d, v19.2d
    smsubl x28, w4, w23, x28
    str q25, [x2, #416]
    smlal2 v31.2d, v8.4s, v9.4s
    smsubl x29, w5, w23, x29
    smlal v31.2d, v8.2s, v9.2s
    smsubl x26, w22, w24, x26
    str q18, [x2, #848]
    smsubl x29, w4, w24, x29
    str q31, [x0, #1136]
    str q27, [x0, #1424]
    fmov d28, x28
    fmov d23, x26
    mov v23.d[1], x27
    sub v26.2d, v21.2d, v23.2d
    str q26, [x2, #704]
    mov v28.d[1], x29
    sub v21.2d, v22.2d, v28.2d
    str q21, [x2, #560]
    ret
.text
.p2align 5
.Ldifference_stream_carry:
    movi v31.2d, #0
    add x8, x25, #3888
    add x1, x8, #1872
    ldp q21, q29, [x1, #0]
    add x2, sp, #3072
    ldp q14, q15, [x2, #-480]
    ldp q16, q24, [x2, #80]
    ldp q22, q23, [x2, #-448]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v0.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x2, #-416]
    ldr x4, [x25, #6328]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    usra v0.2d, v19.2d, #7
    add v7.2d, v18.2d, v18.2d
    ssra v7.2d, v17.2d, #28
    ext v20.16b, v31.16b, v7.16b, #8
    ldp q30, q31, [x8, #-576]
    add x3, sp, #3, lsl #12
    add x7, x2, #3200
    sub x5, x3, #1024
    add x6, x3, #800
    add v0.2d, v0.2d, v20.2d
    add x0, x19, #512
    addp v25.2d, v22.2d, v23.2d
    add x16, x19, #1024
    uzp1 v1.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldp q22, q23, [x2, #-384]
    lsr x4, x4, #49
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x2, #112]
    shl v27.2d, v25.2d, #36
    usra v1.2d, v27.2d, #7
    mov x10, #0
    add v8.2d, v26.2d, v26.2d
    ssra v8.2d, v25.2d, #28
    ext v28.16b, v7.16b, v8.16b, #8
    add v1.2d, v1.2d, v28.2d
    addp v17.2d, v14.2d, v15.2d
    uzp1 v2.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x2, #-352]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    usra v2.2d, v19.2d, #7
    add v9.2d, v18.2d, v18.2d
    ssra v9.2d, v17.2d, #28
    ext v20.16b, v8.16b, v9.16b, #8
    add v2.2d, v2.2d, v20.2d
    addp v25.2d, v22.2d, v23.2d
    uzp1 v3.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldp q22, q23, [x2, #-320]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x2, #144]
    shl v27.2d, v25.2d, #36
    usra v3.2d, v27.2d, #7
    add v21.2d, v21.2d, v30.2d
    add v0.2d, v0.2d, v21.2d
    add v10.2d, v26.2d, v26.2d
    ssra v10.2d, v25.2d, #28
    ext v28.16b, v9.16b, v10.16b, #8
    add v3.2d, v3.2d, v28.2d
    add v29.2d, v29.2d, v31.2d
    ldp q30, q31, [x8, #-544]
    add v1.2d, v1.2d, v29.2d
    ldp q21, q29, [x1, #32]
    fmov x21, d0
    umov x22, v0.d[1]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v4.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x2, #-288]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    usra v4.2d, v19.2d, #7
    add v11.2d, v18.2d, v18.2d
    ssra v11.2d, v17.2d, #28
    ext v20.16b, v10.16b, v11.16b, #8
    add x10, x21, x10, asr #57
    orr x9, x4, x10, lsl #8
    ubfx x4, x10, #56, #1
    fmov x23, d1
    umov x29, v1.d[1]
    add v4.2d, v4.2d, v20.2d
    add x10, x22, x10, asr #57
    bfi x4, x10, #1, #57
    addp v25.2d, v22.2d, v23.2d
    uzp1 v5.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldp q22, q23, [x2, #-256]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x2, #176]
    shl v27.2d, v25.2d, #36
    usra v5.2d, v27.2d, #7
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #58
    add v21.2d, v21.2d, v30.2d
    add v2.2d, v2.2d, v21.2d
    add v12.2d, v26.2d, v26.2d
    ssra v12.2d, v25.2d, #28
    ext v28.16b, v11.16b, v12.16b, #8
    add v5.2d, v5.2d, v28.2d
    fmov x21, d2
    add v29.2d, v29.2d, v31.2d
    ldp q30, q31, [x8, #-512]
    umov x22, v2.d[1]
    add v3.2d, v3.2d, v29.2d
    ldp q21, q29, [x1, #64]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v6.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x2, #-224]
    sub v17.2d, v16.2d, v17.2d
    ldr q16, [sp, #3280]
    shl v19.2d, v17.2d, #36
    usra v6.2d, v19.2d, #7
    add v13.2d, v18.2d, v18.2d
    ssra v13.2d, v17.2d, #28
    ext v20.16b, v12.16b, v13.16b, #8
    fmov x23, d3
    stp x9, x4, [x0, #0]
    ubfx x4, x10, #6, #51
    add x10, x29, x10, asr #57
    orr x9, x4, x10, lsl #51
    ubfx x4, x10, #13, #44
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #44
    umov x29, v3.d[1]
    add v6.2d, v6.2d, v20.2d
    addp v25.2d, v22.2d, v23.2d
    uzp1 v0.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldp q22, q23, [x5, #-752]
    sub v25.2d, v24.2d, v25.2d
    ldr q24, [sp, #12672]
    shl v27.2d, v25.2d, #36
    usra v0.2d, v27.2d, #7
    add v21.2d, v21.2d, v30.2d
    add v4.2d, v4.2d, v21.2d
    add v7.2d, v26.2d, v26.2d
    ssra v7.2d, v25.2d, #28
    ext v28.16b, v13.16b, v7.16b, #8
    add v0.2d, v0.2d, v28.2d
    fmov x21, d4
    add v29.2d, v29.2d, v31.2d
    ldp q30, q31, [x8, #-480]
    stp x9, x4, [x0, #16]
    ubfx x4, x10, #20, #37
    add x10, x22, x10, asr #57
    orr x9, x4, x10, lsl #37
    ubfx x4, x10, #27, #30
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #30
    umov x22, v4.d[1]
    add v5.2d, v5.2d, v29.2d
    ldp q21, q29, [x1, #96]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v1.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x5, #-720]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    usra v1.2d, v19.2d, #7
    add v8.2d, v18.2d, v18.2d
    ssra v8.2d, v17.2d, #28
    ext v20.16b, v7.16b, v8.16b, #8
    fmov x23, d5
    stp x9, x4, [x0, #32]
    ubfx x4, x10, #34, #23
    add x10, x29, x10, asr #57
    orr x9, x4, x10, lsl #23
    ubfx x4, x10, #41, #16
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #16
    umov x29, v5.d[1]
    add v1.2d, v1.2d, v20.2d
    addp v25.2d, v22.2d, v23.2d
    uzp1 v2.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldp q22, q23, [x5, #-688]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #-400]
    shl v27.2d, v25.2d, #36
    usra v2.2d, v27.2d, #7
    add v21.2d, v21.2d, v30.2d
    add v6.2d, v6.2d, v21.2d
    add v9.2d, v26.2d, v26.2d
    ssra v9.2d, v25.2d, #28
    ext v28.16b, v8.16b, v9.16b, #8
    fmov x21, d6
    add v2.2d, v2.2d, v28.2d
    add v29.2d, v29.2d, v31.2d
    ldp q30, q31, [x8, #-448]
    stp x9, x4, [x0, #48]
    ubfx x4, x10, #48, #9
    add x10, x22, x10, asr #57
    orr x9, x4, x10, lsl #9
    ubfx x4, x10, #55, #2
    add x10, x23, x10, asr #57
    bfi x4, x10, #2, #57
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #59
    umov x22, v6.d[1]
    add v0.2d, v0.2d, v29.2d
    ldp q21, q29, [x1, #128]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v3.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x5, #-656]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    usra v3.2d, v19.2d, #7
    add v10.2d, v18.2d, v18.2d
    ssra v10.2d, v17.2d, #28
    ext v20.16b, v9.16b, v10.16b, #8
    fmov x23, d0
    umov x29, v0.d[1]
    add v3.2d, v3.2d, v20.2d
    addp v25.2d, v22.2d, v23.2d
    stp x9, x4, [x0, #64]
    ubfx x4, x10, #5, #52
    add x10, x21, x10, asr #57
    orr x9, x4, x10, lsl #52
    ubfx x4, x10, #12, #45
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #45
    uzp1 v4.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldp q22, q23, [x5, #-624]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #-368]
    shl v27.2d, v25.2d, #36
    usra v4.2d, v27.2d, #7
    add v21.2d, v21.2d, v30.2d
    add v1.2d, v1.2d, v21.2d
    add v11.2d, v26.2d, v26.2d
    ssra v11.2d, v25.2d, #28
    ext v28.16b, v10.16b, v11.16b, #8
    fmov x21, d1
    add v4.2d, v4.2d, v28.2d
    umov x22, v1.d[1]
    add v29.2d, v29.2d, v31.2d
    ldp q30, q31, [x8, #-416]
    add v2.2d, v2.2d, v29.2d
    ldp q21, q29, [x1, #160]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v5.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x5, #-592]
    stp x9, x4, [x0, #80]
    ubfx x4, x10, #19, #38
    add x10, x23, x10, asr #57
    orr x9, x4, x10, lsl #38
    ubfx x4, x10, #26, #31
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #31
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    usra v5.2d, v19.2d, #7
    add v12.2d, v18.2d, v18.2d
    ssra v12.2d, v17.2d, #28
    ext v20.16b, v11.16b, v12.16b, #8
    fmov x23, d2
    umov x29, v2.d[1]
    add v5.2d, v5.2d, v20.2d
    addp v25.2d, v22.2d, v23.2d
    uzp1 v6.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldp q22, q23, [x5, #-560]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #-336]
    shl v27.2d, v25.2d, #36
    usra v6.2d, v27.2d, #7
    stp x9, x4, [x0, #96]
    ubfx x4, x10, #33, #24
    add x10, x21, x10, asr #57
    orr x9, x4, x10, lsl #24
    ubfx x4, x10, #40, #17
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #17
    add v21.2d, v21.2d, v30.2d
    add v3.2d, v3.2d, v21.2d
    add v13.2d, v26.2d, v26.2d
    ssra v13.2d, v25.2d, #28
    ext v28.16b, v12.16b, v13.16b, #8
    fmov x21, d3
    umov x22, v3.d[1]
    add v6.2d, v6.2d, v28.2d
    add v29.2d, v29.2d, v31.2d
    ldp q30, q31, [x8, #-384]
    add v4.2d, v4.2d, v29.2d
    ldp q21, q29, [x1, #192]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v0.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x5, #-528]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    usra v0.2d, v19.2d, #7
    add v7.2d, v18.2d, v18.2d
    ssra v7.2d, v17.2d, #28
    ext v20.16b, v13.16b, v7.16b, #8
    stp x9, x4, [x0, #112]
    ubfx x4, x10, #47, #10
    add x10, x23, x10, asr #57
    orr x9, x4, x10, lsl #10
    ubfx x4, x10, #54, #3
    add x10, x29, x10, asr #57
    bfi x4, x10, #3, #57
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #60
    fmov x23, d4
    umov x29, v4.d[1]
    add v0.2d, v0.2d, v20.2d
    addp v25.2d, v22.2d, v23.2d
    uzp1 v1.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldp q22, q23, [x5, #-496]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #-304]
    shl v27.2d, v25.2d, #36
    usra v1.2d, v27.2d, #7
    add v21.2d, v21.2d, v30.2d
    add v5.2d, v5.2d, v21.2d
    add v8.2d, v26.2d, v26.2d
    ssra v8.2d, v25.2d, #28
    ext v28.16b, v7.16b, v8.16b, #8
    add v1.2d, v1.2d, v28.2d
    fmov x21, d5
    add v29.2d, v29.2d, v31.2d
    ldp q30, q31, [x8, #-352]
    stp x9, x4, [x0, #128]
    ubfx x4, x10, #4, #53
    add x10, x22, x10, asr #57
    orr x9, x4, x10, lsl #53
    ubfx x4, x10, #11, #46
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #46
    umov x22, v5.d[1]
    add v6.2d, v6.2d, v29.2d
    ldp q21, q29, [x1, #224]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v2.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x5, #-464]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    usra v2.2d, v19.2d, #7
    add v9.2d, v18.2d, v18.2d
    ssra v9.2d, v17.2d, #28
    ext v20.16b, v8.16b, v9.16b, #8
    fmov x23, d6
    stp x9, x4, [x0, #144]
    ubfx x4, x10, #18, #39
    add x10, x29, x10, asr #57
    orr x9, x4, x10, lsl #39
    ubfx x4, x10, #25, #32
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #32
    umov x29, v6.d[1]
    add v2.2d, v2.2d, v20.2d
    addp v25.2d, v22.2d, v23.2d
    uzp1 v3.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldp q22, q23, [x5, #-432]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #-272]
    shl v27.2d, v25.2d, #36
    usra v3.2d, v27.2d, #7
    add v21.2d, v21.2d, v30.2d
    add v0.2d, v0.2d, v21.2d
    add v10.2d, v26.2d, v26.2d
    ssra v10.2d, v25.2d, #28
    ext v28.16b, v9.16b, v10.16b, #8
    add v3.2d, v3.2d, v28.2d
    fmov x21, d0
    add v29.2d, v29.2d, v31.2d
    ldp q30, q31, [x8, #-320]
    stp x9, x4, [x0, #160]
    ubfx x4, x10, #32, #25
    add x10, x22, x10, asr #57
    orr x9, x4, x10, lsl #25
    ubfx x4, x10, #39, #18
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #18
    umov x22, v0.d[1]
    add v1.2d, v1.2d, v29.2d
    ldp q21, q29, [x1, #256]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v4.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x5, #-400]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    usra v4.2d, v19.2d, #7
    add v11.2d, v18.2d, v18.2d
    ssra v11.2d, v17.2d, #28
    ext v20.16b, v10.16b, v11.16b, #8
    fmov x23, d1
    add v4.2d, v4.2d, v20.2d
    stp x9, x4, [x0, #176]
    ubfx x4, x10, #46, #11
    add x10, x29, x10, asr #57
    orr x9, x4, x10, lsl #11
    ubfx x4, x10, #53, #4
    add x10, x21, x10, asr #57
    bfi x4, x10, #4, #57
    umov x29, v1.d[1]
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #61
    addp v25.2d, v22.2d, v23.2d
    uzp1 v5.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldp q22, q23, [x5, #-368]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #-240]
    shl v27.2d, v25.2d, #36
    usra v5.2d, v27.2d, #7
    add v21.2d, v21.2d, v30.2d
    add v2.2d, v2.2d, v21.2d
    add v12.2d, v26.2d, v26.2d
    ssra v12.2d, v25.2d, #28
    ext v28.16b, v11.16b, v12.16b, #8
    fmov x21, d2
    add v5.2d, v5.2d, v28.2d
    umov x22, v2.d[1]
    add v29.2d, v29.2d, v31.2d
    ldp q30, q31, [x8, #-288]
    add v3.2d, v3.2d, v29.2d
    ldp q21, q29, [x1, #288]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v6.2d, v14.2d, v15.2d
    stp x9, x4, [x0, #192]
    ubfx x4, x10, #3, #54
    add x10, x23, x10, asr #57
    orr x9, x4, x10, lsl #54
    ubfx x4, x10, #10, #47
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #47
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x5, #-336]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    usra v6.2d, v19.2d, #7
    add v13.2d, v18.2d, v18.2d
    ssra v13.2d, v17.2d, #28
    ext v20.16b, v12.16b, v13.16b, #8
    fmov x23, d3
    umov x29, v3.d[1]
    add v6.2d, v6.2d, v20.2d
    addp v25.2d, v22.2d, v23.2d
    uzp1 v0.2d, v22.2d, v23.2d
    stp x9, x4, [x0, #208]
    ubfx x4, x10, #17, #40
    add x10, x21, x10, asr #57
    orr x9, x4, x10, lsl #40
    ubfx x4, x10, #24, #33
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #33
    uzp2 v26.2d, v22.2d, v23.2d
    ldp q22, q23, [x5, #-304]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #-208]
    shl v27.2d, v25.2d, #36
    usra v0.2d, v27.2d, #7
    add v21.2d, v21.2d, v30.2d
    add v4.2d, v4.2d, v21.2d
    add v7.2d, v26.2d, v26.2d
    ssra v7.2d, v25.2d, #28
    ext v28.16b, v13.16b, v7.16b, #8
    fmov x21, d4
    add v0.2d, v0.2d, v28.2d
    umov x22, v4.d[1]
    add v29.2d, v29.2d, v31.2d
    ldp q30, q31, [x8, #-256]
    add v5.2d, v5.2d, v29.2d
    ldp q21, q29, [x1, #320]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v1.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x5, #-272]
    stp x9, x4, [x0, #224]
    ubfx x4, x10, #31, #26
    add x10, x23, x10, asr #57
    orr x9, x4, x10, lsl #26
    ubfx x4, x10, #38, #19
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #19
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    usra v1.2d, v19.2d, #7
    add v8.2d, v18.2d, v18.2d
    ssra v8.2d, v17.2d, #28
    ext v20.16b, v7.16b, v8.16b, #8
    fmov x23, d5
    umov x29, v5.d[1]
    add v1.2d, v1.2d, v20.2d
    addp v25.2d, v22.2d, v23.2d
    uzp1 v2.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldp q22, q23, [x5, #-240]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #-176]
    shl v27.2d, v25.2d, #36
    usra v2.2d, v27.2d, #7
    stp x9, x4, [x0, #240]
    ubfx x4, x10, #45, #12
    add x10, x21, x10, asr #57
    orr x9, x4, x10, lsl #12
    ubfx x4, x10, #52, #5
    add x10, x22, x10, asr #57
    bfi x4, x10, #5, #57
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #62
    add v21.2d, v21.2d, v30.2d
    add v6.2d, v6.2d, v21.2d
    add v9.2d, v26.2d, v26.2d
    ssra v9.2d, v25.2d, #28
    ext v28.16b, v8.16b, v9.16b, #8
    add v2.2d, v2.2d, v28.2d
    fmov x21, d6
    add v29.2d, v29.2d, v31.2d
    ldp q30, q31, [x8, #-224]
    umov x22, v6.d[1]
    add v0.2d, v0.2d, v29.2d
    ldp q21, q29, [x1, #352]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v3.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x5, #-208]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    usra v3.2d, v19.2d, #7
    add v10.2d, v18.2d, v18.2d
    ssra v10.2d, v17.2d, #28
    ext v20.16b, v9.16b, v10.16b, #8
    fmov x23, d0
    stp x9, x4, [x0, #256]
    ubfx x4, x10, #2, #55
    add x10, x29, x10, asr #57
    orr x9, x4, x10, lsl #55
    ubfx x4, x10, #9, #48
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #48
    umov x29, v0.d[1]
    add v3.2d, v3.2d, v20.2d
    addp v25.2d, v22.2d, v23.2d
    uzp1 v4.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldp q22, q23, [x5, #-176]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #-144]
    shl v27.2d, v25.2d, #36
    usra v4.2d, v27.2d, #7
    add v21.2d, v21.2d, v30.2d
    add v1.2d, v1.2d, v21.2d
    add v11.2d, v26.2d, v26.2d
    ssra v11.2d, v25.2d, #28
    ext v28.16b, v10.16b, v11.16b, #8
    add v4.2d, v4.2d, v28.2d
    fmov x21, d1
    add v29.2d, v29.2d, v31.2d
    ldp q30, q31, [x8, #-192]
    stp x9, x4, [x0, #272]
    ubfx x4, x10, #16, #41
    add x10, x22, x10, asr #57
    orr x9, x4, x10, lsl #41
    ubfx x4, x10, #23, #34
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #34
    umov x22, v1.d[1]
    add v2.2d, v2.2d, v29.2d
    ldp q21, q29, [x1, #384]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v5.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x5, #-144]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    usra v5.2d, v19.2d, #7
    add v12.2d, v18.2d, v18.2d
    ssra v12.2d, v17.2d, #28
    ext v20.16b, v11.16b, v12.16b, #8
    fmov x23, d2
    stp x9, x4, [x0, #288]
    ubfx x4, x10, #30, #27
    add x10, x29, x10, asr #57
    orr x9, x4, x10, lsl #27
    ubfx x4, x10, #37, #20
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #20
    umov x29, v2.d[1]
    add v5.2d, v5.2d, v20.2d
    addp v25.2d, v22.2d, v23.2d
    uzp1 v6.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldp q22, q23, [x5, #-112]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #-112]
    shl v27.2d, v25.2d, #36
    usra v6.2d, v27.2d, #7
    add v21.2d, v21.2d, v30.2d
    add v3.2d, v3.2d, v21.2d
    add v13.2d, v26.2d, v26.2d
    ssra v13.2d, v25.2d, #28
    ext v28.16b, v12.16b, v13.16b, #8
    fmov x21, d3
    add v6.2d, v6.2d, v28.2d
    add v29.2d, v29.2d, v31.2d
    ldp q30, q31, [x8, #-160]
    stp x9, x4, [x0, #304]
    ubfx x4, x10, #44, #13
    add x10, x22, x10, asr #57
    orr x9, x4, x10, lsl #13
    ubfx x4, x10, #51, #6
    add x10, x23, x10, asr #57
    bfi x4, x10, #6, #57
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #63
    umov x22, v3.d[1]
    add v4.2d, v4.2d, v29.2d
    ldp q21, q29, [x1, #416]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v0.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x5, #-80]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    usra v0.2d, v19.2d, #7
    add v7.2d, v18.2d, v18.2d
    ssra v7.2d, v17.2d, #28
    ext v20.16b, v13.16b, v7.16b, #8
    fmov x23, d4
    umov x29, v4.d[1]
    add v0.2d, v0.2d, v20.2d
    addp v25.2d, v22.2d, v23.2d
    uzp1 v1.2d, v22.2d, v23.2d
    stp x9, x4, [x0, #320]
    ubfx x4, x10, #1, #56
    add x10, x21, x10, asr #57
    orr x9, x4, x10, lsl #56
    ubfx x4, x10, #8, #49
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #49
    uzp2 v26.2d, v22.2d, v23.2d
    ldp q22, q23, [x5, #-48]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #-80]
    shl v27.2d, v25.2d, #36
    usra v1.2d, v27.2d, #7
    add v21.2d, v21.2d, v30.2d
    add v5.2d, v5.2d, v21.2d
    add v8.2d, v26.2d, v26.2d
    ssra v8.2d, v25.2d, #28
    ext v28.16b, v7.16b, v8.16b, #8
    fmov x21, d5
    add v1.2d, v1.2d, v28.2d
    umov x22, v5.d[1]
    add v29.2d, v29.2d, v31.2d
    ldp q30, q31, [x8, #-128]
    add v6.2d, v6.2d, v29.2d
    ldp q21, q29, [x1, #448]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v2.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x5, #-16]
    stp x9, x4, [x0, #336]
    ubfx x4, x10, #15, #42
    add x10, x23, x10, asr #57
    orr x9, x4, x10, lsl #42
    ubfx x4, x10, #22, #35
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #35
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    usra v2.2d, v19.2d, #7
    add v9.2d, v18.2d, v18.2d
    ssra v9.2d, v17.2d, #28
    ext v20.16b, v8.16b, v9.16b, #8
    fmov x23, d6
    umov x29, v6.d[1]
    add v2.2d, v2.2d, v20.2d
    addp v25.2d, v22.2d, v23.2d
    uzp1 v3.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldp q22, q23, [x5, #16]
    stp x9, x4, [x0, #352]
    ubfx x4, x10, #29, #28
    add x10, x21, x10, asr #57
    orr x9, x4, x10, lsl #28
    ubfx x4, x10, #36, #21
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #21
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #-48]
    shl v27.2d, v25.2d, #36
    usra v3.2d, v27.2d, #7
    add v21.2d, v21.2d, v30.2d
    add v0.2d, v0.2d, v21.2d
    add v10.2d, v26.2d, v26.2d
    ssra v10.2d, v25.2d, #28
    ext v28.16b, v9.16b, v10.16b, #8
    fmov x21, d0
    umov x22, v0.d[1]
    add v3.2d, v3.2d, v28.2d
    add v29.2d, v29.2d, v31.2d
    ldp q30, q31, [x8, #-96]
    add v1.2d, v1.2d, v29.2d
    ldp q21, q29, [x1, #480]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v4.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x5, #48]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    usra v4.2d, v19.2d, #7
    add v11.2d, v18.2d, v18.2d
    ssra v11.2d, v17.2d, #28
    ext v20.16b, v10.16b, v11.16b, #8
    stp x9, x4, [x0, #368]
    ubfx x4, x10, #43, #14
    add x10, x23, x10, asr #57
    orr x9, x4, x10, lsl #14
    ubfx x4, x10, #50, #7
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #7
    add x10, x21, x10, asr #57
    fmov x23, d1
    umov x29, v1.d[1]
    add v4.2d, v4.2d, v20.2d
    addp v25.2d, v22.2d, v23.2d
    uzp1 v5.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldp q22, q23, [x5, #80]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #-16]
    shl v27.2d, v25.2d, #36
    usra v5.2d, v27.2d, #7
    add v21.2d, v21.2d, v30.2d
    stp x9, x4, [x0, #384]
    and x4, x10, #0x1ffffffffffffff
    add x10, x22, x10, asr #57
    orr x9, x4, x10, lsl #57
    ubfx x4, x10, #7, #50
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #50
    add v2.2d, v2.2d, v21.2d
    add v12.2d, v26.2d, v26.2d
    ssra v12.2d, v25.2d, #28
    ext v28.16b, v11.16b, v12.16b, #8
    add v5.2d, v5.2d, v28.2d
    fmov x21, d2
    umov x22, v2.d[1]
    add v29.2d, v29.2d, v31.2d
    ldp q30, q31, [x8, #-64]
    add v3.2d, v3.2d, v29.2d
    ldp q21, q29, [x1, #512]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v6.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x5, #112]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    usra v6.2d, v19.2d, #7
    add v13.2d, v18.2d, v18.2d
    ssra v13.2d, v17.2d, #28
    ext v20.16b, v12.16b, v13.16b, #8
    fmov x23, d3
    stp x9, x4, [x0, #400]
    ubfx x4, x10, #14, #43
    add x10, x29, x10, asr #57
    orr x9, x4, x10, lsl #43
    ubfx x4, x10, #21, #36
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #36
    umov x29, v3.d[1]
    add v6.2d, v6.2d, v20.2d
    addp v25.2d, v22.2d, v23.2d
    uzp1 v0.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldp q22, q23, [x5, #144]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #16]
    shl v27.2d, v25.2d, #36
    usra v0.2d, v27.2d, #7
    add v7.2d, v26.2d, v26.2d
    ssra v7.2d, v25.2d, #28
    ext v28.16b, v13.16b, v7.16b, #8
    add v21.2d, v21.2d, v30.2d
    add v4.2d, v4.2d, v21.2d
    add v0.2d, v0.2d, v28.2d
    add v29.2d, v29.2d, v31.2d
    ldp q30, q31, [x8, #-32]
    stp x9, x4, [x0, #416]
    ubfx x4, x10, #28, #29
    add x10, x22, x10, asr #57
    orr x9, x4, x10, lsl #29
    ubfx x4, x10, #35, #22
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #22
    add v5.2d, v5.2d, v29.2d
    ldp q21, q29, [x1, #544]
    fmov x21, d4
    umov x22, v4.d[1]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v1.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x5, #176]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    usra v1.2d, v19.2d, #7
    add v8.2d, v18.2d, v18.2d
    ssra v8.2d, v17.2d, #28
    ext v20.16b, v7.16b, v8.16b, #8
    fmov x23, d5
    stp x9, x4, [x0, #432]
    ubfx x4, x10, #42, #15
    add x10, x29, x10, asr #57
    orr x9, x4, x10, lsl #15
    ubfx x4, x10, #49, #8
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #8
    umov x29, v5.d[1]
    add v1.2d, v1.2d, v20.2d
    addp v25.2d, v22.2d, v23.2d
    uzp1 v2.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldp q22, q23, [x5, #208]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #48]
    shl v27.2d, v25.2d, #36
    usra v2.2d, v27.2d, #7
    add v21.2d, v21.2d, v30.2d
    add v6.2d, v6.2d, v21.2d
    add v9.2d, v26.2d, v26.2d
    ssra v9.2d, v25.2d, #28
    ext v28.16b, v8.16b, v9.16b, #8
    fmov x21, d6
    add v2.2d, v2.2d, v28.2d
    add v29.2d, v29.2d, v31.2d
    ldp q30, q31, [x8, #0]
    stp x9, x4, [x0, #448]
    ubfx x4, x10, #56, #1
    add x10, x22, x10, asr #57
    bfi x4, x10, #1, #57
    add x10, x23, x10, asr #57
    orr x9, x4, x10, lsl #58
    ubfx x4, x10, #6, #51
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #51
    umov x22, v6.d[1]
    add v0.2d, v0.2d, v29.2d
    ldp q21, q29, [x8, #-576]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v3.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x5, #240]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    usra v3.2d, v19.2d, #7
    add v10.2d, v18.2d, v18.2d
    ssra v10.2d, v17.2d, #28
    ext v20.16b, v9.16b, v10.16b, #8
    fmov x23, d0
    umov x29, v0.d[1]
    add v3.2d, v3.2d, v20.2d
    addp v25.2d, v22.2d, v23.2d
    uzp1 v4.2d, v22.2d, v23.2d
    stp x9, x4, [x0, #464]
    ubfx x4, x10, #13, #44
    add x10, x21, x10, asr #57
    orr x9, x4, x10, lsl #44
    ubfx x4, x10, #20, #37
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #37
    uzp2 v26.2d, v22.2d, v23.2d
    ldp q22, q23, [x5, #272]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #80]
    shl v27.2d, v25.2d, #36
    usra v4.2d, v27.2d, #7
    add v21.2d, v21.2d, v30.2d
    add v1.2d, v1.2d, v21.2d
    add v11.2d, v26.2d, v26.2d
    ssra v11.2d, v25.2d, #28
    ext v28.16b, v10.16b, v11.16b, #8
    fmov x21, d1
    add v4.2d, v4.2d, v28.2d
    umov x22, v1.d[1]
    add v29.2d, v29.2d, v31.2d
    ldp q30, q31, [x8, #32]
    add v2.2d, v2.2d, v29.2d
    ldp q21, q29, [x8, #-544]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v5.2d, v14.2d, v15.2d
    stp x9, x4, [x0, #480]
    ubfx x4, x10, #27, #30
    add x10, x23, x10, asr #57
    orr x9, x4, x10, lsl #30
    ubfx x4, x10, #34, #23
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #23
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x5, #304]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    usra v5.2d, v19.2d, #7
    add v12.2d, v18.2d, v18.2d
    ssra v12.2d, v17.2d, #28
    ext v20.16b, v11.16b, v12.16b, #8
    fmov x23, d2
    umov x29, v2.d[1]
    add v5.2d, v5.2d, v20.2d
    addp v25.2d, v22.2d, v23.2d
    uzp1 v6.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldp q22, q23, [x5, #336]
    stp x9, x4, [x0, #496]
    ubfx x4, x10, #41, #16
    add x10, x21, x10, asr #57
    orr x9, x4, x10, lsl #16
    ubfx x4, x10, #48, #9
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #9
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #112]
    shl v27.2d, v25.2d, #36
    usra v6.2d, v27.2d, #7
    add v21.2d, v21.2d, v30.2d
    add v3.2d, v3.2d, v21.2d
    add v13.2d, v26.2d, v26.2d
    ssra v13.2d, v25.2d, #28
    ext v28.16b, v12.16b, v13.16b, #8
    add v6.2d, v6.2d, v28.2d
    fmov x21, d3
    add v29.2d, v29.2d, v31.2d
    ldp q30, q31, [x8, #64]
    umov x22, v3.d[1]
    add v4.2d, v4.2d, v29.2d
    ldp q21, q29, [x8, #-512]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v0.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x5, #368]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    usra v0.2d, v19.2d, #7
    add v7.2d, v18.2d, v18.2d
    ssra v7.2d, v17.2d, #28
    ext v20.16b, v13.16b, v7.16b, #8
    stp x9, x4, [x16, #0]
    ubfx x4, x10, #55, #2
    add x10, x23, x10, asr #57
    bfi x4, x10, #2, #57
    add x10, x29, x10, asr #57
    orr x9, x4, x10, lsl #59
    ubfx x4, x10, #5, #52
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #52
    fmov x23, d4
    umov x29, v4.d[1]
    add v0.2d, v0.2d, v20.2d
    addp v25.2d, v22.2d, v23.2d
    uzp1 v1.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldp q22, q23, [x5, #400]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #144]
    shl v27.2d, v25.2d, #36
    usra v1.2d, v27.2d, #7
    add v21.2d, v21.2d, v30.2d
    add v5.2d, v5.2d, v21.2d
    add v8.2d, v26.2d, v26.2d
    ssra v8.2d, v25.2d, #28
    ext v28.16b, v7.16b, v8.16b, #8
    add v1.2d, v1.2d, v28.2d
    fmov x21, d5
    add v29.2d, v29.2d, v31.2d
    ldp q30, q31, [x8, #96]
    stp x9, x4, [x16, #16]
    ubfx x4, x10, #12, #45
    add x10, x22, x10, asr #57
    orr x9, x4, x10, lsl #45
    ubfx x4, x10, #19, #38
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #38
    umov x22, v5.d[1]
    add v6.2d, v6.2d, v29.2d
    ldp q21, q29, [x8, #-480]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v2.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x5, #432]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    usra v2.2d, v19.2d, #7
    add v9.2d, v18.2d, v18.2d
    ssra v9.2d, v17.2d, #28
    ext v20.16b, v8.16b, v9.16b, #8
    fmov x23, d6
    stp x9, x4, [x16, #32]
    ubfx x4, x10, #26, #31
    add x10, x29, x10, asr #57
    orr x9, x4, x10, lsl #31
    ubfx x4, x10, #33, #24
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #24
    umov x29, v6.d[1]
    add v2.2d, v2.2d, v20.2d
    addp v25.2d, v22.2d, v23.2d
    uzp1 v3.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldp q22, q23, [x5, #464]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #176]
    shl v27.2d, v25.2d, #36
    usra v3.2d, v27.2d, #7
    add v21.2d, v21.2d, v30.2d
    add v0.2d, v0.2d, v21.2d
    add v10.2d, v26.2d, v26.2d
    ssra v10.2d, v25.2d, #28
    ext v28.16b, v9.16b, v10.16b, #8
    fmov x21, d0
    add v3.2d, v3.2d, v28.2d
    add v29.2d, v29.2d, v31.2d
    ldp q30, q31, [x8, #128]
    stp x9, x4, [x16, #48]
    ubfx x4, x10, #40, #17
    add x10, x22, x10, asr #57
    orr x9, x4, x10, lsl #17
    ubfx x4, x10, #47, #10
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #10
    umov x22, v0.d[1]
    add v1.2d, v1.2d, v29.2d
    ldp q21, q29, [x8, #-448]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v4.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x5, #496]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    usra v4.2d, v19.2d, #7
    add v11.2d, v18.2d, v18.2d
    ssra v11.2d, v17.2d, #28
    ext v20.16b, v10.16b, v11.16b, #8
    fmov x23, d1
    add v4.2d, v4.2d, v20.2d
    stp x9, x4, [x16, #64]
    ubfx x4, x10, #54, #3
    add x10, x29, x10, asr #57
    bfi x4, x10, #3, #57
    add x10, x21, x10, asr #57
    orr x9, x4, x10, lsl #60
    ubfx x4, x10, #4, #53
    umov x29, v1.d[1]
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #53
    addp v25.2d, v22.2d, v23.2d
    uzp1 v5.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldp q22, q23, [x5, #528]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #208]
    shl v27.2d, v25.2d, #36
    usra v5.2d, v27.2d, #7
    add v21.2d, v21.2d, v30.2d
    add v2.2d, v2.2d, v21.2d
    add v12.2d, v26.2d, v26.2d
    ssra v12.2d, v25.2d, #28
    ext v28.16b, v11.16b, v12.16b, #8
    fmov x21, d2
    add v5.2d, v5.2d, v28.2d
    umov x22, v2.d[1]
    add v29.2d, v29.2d, v31.2d
    ldp q30, q31, [x8, #160]
    add v3.2d, v3.2d, v29.2d
    ldp q21, q29, [x8, #-416]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v6.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x5, #560]
    stp x9, x4, [x16, #80]
    ubfx x4, x10, #11, #46
    add x10, x23, x10, asr #57
    orr x9, x4, x10, lsl #46
    ubfx x4, x10, #18, #39
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #39
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    usra v6.2d, v19.2d, #7
    add v13.2d, v18.2d, v18.2d
    ssra v13.2d, v17.2d, #28
    ext v20.16b, v12.16b, v13.16b, #8
    fmov x23, d3
    umov x29, v3.d[1]
    add v6.2d, v6.2d, v20.2d
    addp v25.2d, v22.2d, v23.2d
    uzp1 v0.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldp q22, q23, [x5, #592]
    stp x9, x4, [x16, #96]
    ubfx x4, x10, #25, #32
    add x10, x21, x10, asr #57
    orr x9, x4, x10, lsl #32
    ubfx x4, x10, #32, #25
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #25
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #240]
    shl v27.2d, v25.2d, #36
    usra v0.2d, v27.2d, #7
    add v21.2d, v21.2d, v30.2d
    add v4.2d, v4.2d, v21.2d
    add v7.2d, v26.2d, v26.2d
    ssra v7.2d, v25.2d, #28
    ext v28.16b, v13.16b, v7.16b, #8
    fmov x21, d4
    add v0.2d, v0.2d, v28.2d
    umov x22, v4.d[1]
    add v29.2d, v29.2d, v31.2d
    ldp q30, q31, [x8, #192]
    add v5.2d, v5.2d, v29.2d
    ldp q21, q29, [x8, #-384]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v1.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x5, #624]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    usra v1.2d, v19.2d, #7
    stp x9, x4, [x16, #112]
    ubfx x4, x10, #39, #18
    add x10, x23, x10, asr #57
    orr x9, x4, x10, lsl #18
    ubfx x4, x10, #46, #11
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #11
    add v8.2d, v18.2d, v18.2d
    ssra v8.2d, v17.2d, #28
    ext v20.16b, v7.16b, v8.16b, #8
    fmov x23, d5
    umov x29, v5.d[1]
    add v1.2d, v1.2d, v20.2d
    addp v25.2d, v22.2d, v23.2d
    uzp1 v2.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldp q22, q23, [x5, #656]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #272]
    shl v27.2d, v25.2d, #36
    usra v2.2d, v27.2d, #7
    add v21.2d, v21.2d, v30.2d
    stp x9, x4, [x16, #128]
    ubfx x4, x10, #53, #4
    add x10, x21, x10, asr #57
    bfi x4, x10, #4, #57
    add x10, x22, x10, asr #57
    orr x9, x4, x10, lsl #61
    ubfx x4, x10, #3, #54
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #54
    add v6.2d, v6.2d, v21.2d
    add v9.2d, v26.2d, v26.2d
    ssra v9.2d, v25.2d, #28
    ext v28.16b, v8.16b, v9.16b, #8
    fmov x21, d6
    add v2.2d, v2.2d, v28.2d
    umov x22, v6.d[1]
    add v29.2d, v29.2d, v31.2d
    ldp q30, q31, [x8, #224]
    add v0.2d, v0.2d, v29.2d
    ldp q21, q29, [x8, #-352]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v3.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x5, #688]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    usra v3.2d, v19.2d, #7
    add v10.2d, v18.2d, v18.2d
    ssra v10.2d, v17.2d, #28
    ext v20.16b, v9.16b, v10.16b, #8
    fmov x23, d0
    stp x9, x4, [x16, #144]
    ubfx x4, x10, #10, #47
    add x10, x29, x10, asr #57
    orr x9, x4, x10, lsl #47
    ubfx x4, x10, #17, #40
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #40
    umov x29, v0.d[1]
    add v3.2d, v3.2d, v20.2d
    addp v25.2d, v22.2d, v23.2d
    uzp1 v4.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldp q22, q23, [x5, #720]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #304]
    shl v27.2d, v25.2d, #36
    usra v4.2d, v27.2d, #7
    add v21.2d, v21.2d, v30.2d
    add v1.2d, v1.2d, v21.2d
    add v11.2d, v26.2d, v26.2d
    ssra v11.2d, v25.2d, #28
    ext v28.16b, v10.16b, v11.16b, #8
    add v4.2d, v4.2d, v28.2d
    fmov x21, d1
    add v29.2d, v29.2d, v31.2d
    ldp q30, q31, [x8, #256]
    stp x9, x4, [x16, #160]
    ubfx x4, x10, #24, #33
    add x10, x22, x10, asr #57
    orr x9, x4, x10, lsl #33
    ubfx x4, x10, #31, #26
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #26
    umov x22, v1.d[1]
    add v2.2d, v2.2d, v29.2d
    ldp q21, q29, [x8, #-320]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v5.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x5, #752]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    usra v5.2d, v19.2d, #7
    add v12.2d, v18.2d, v18.2d
    ssra v12.2d, v17.2d, #28
    ext v20.16b, v11.16b, v12.16b, #8
    fmov x23, d2
    stp x9, x4, [x16, #176]
    ubfx x4, x10, #38, #19
    add x10, x29, x10, asr #57
    orr x9, x4, x10, lsl #19
    ubfx x4, x10, #45, #12
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #12
    umov x29, v2.d[1]
    add v5.2d, v5.2d, v20.2d
    addp v25.2d, v22.2d, v23.2d
    uzp1 v6.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldp q22, q23, [x5, #784]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #336]
    shl v27.2d, v25.2d, #36
    usra v6.2d, v27.2d, #7
    add v21.2d, v21.2d, v30.2d
    add v3.2d, v3.2d, v21.2d
    add v13.2d, v26.2d, v26.2d
    ssra v13.2d, v25.2d, #28
    ext v28.16b, v12.16b, v13.16b, #8
    fmov x21, d3
    add v6.2d, v6.2d, v28.2d
    add v29.2d, v29.2d, v31.2d
    ldp q30, q31, [x8, #288]
    stp x9, x4, [x16, #192]
    ubfx x4, x10, #52, #5
    add x10, x22, x10, asr #57
    bfi x4, x10, #5, #57
    add x10, x23, x10, asr #57
    orr x9, x4, x10, lsl #62
    ubfx x4, x10, #2, #55
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #55
    umov x22, v3.d[1]
    add v4.2d, v4.2d, v29.2d
    ldp q21, q29, [x8, #-288]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v0.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x5, #816]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    usra v0.2d, v19.2d, #7
    add v7.2d, v18.2d, v18.2d
    ssra v7.2d, v17.2d, #28
    ext v20.16b, v13.16b, v7.16b, #8
    fmov x23, d4
    umov x29, v4.d[1]
    add v0.2d, v0.2d, v20.2d
    addp v25.2d, v22.2d, v23.2d
    uzp1 v1.2d, v22.2d, v23.2d
    stp x9, x4, [x16, #208]
    ubfx x4, x10, #9, #48
    add x10, x21, x10, asr #57
    orr x9, x4, x10, lsl #48
    ubfx x4, x10, #16, #41
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #41
    uzp2 v26.2d, v22.2d, v23.2d
    ldp q22, q23, [x5, #848]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #368]
    shl v27.2d, v25.2d, #36
    usra v1.2d, v27.2d, #7
    add v21.2d, v21.2d, v30.2d
    add v5.2d, v5.2d, v21.2d
    add v8.2d, v26.2d, v26.2d
    ssra v8.2d, v25.2d, #28
    ext v28.16b, v7.16b, v8.16b, #8
    fmov x21, d5
    add v1.2d, v1.2d, v28.2d
    umov x22, v5.d[1]
    add v29.2d, v29.2d, v31.2d
    ldp q30, q31, [x8, #320]
    add v6.2d, v6.2d, v29.2d
    ldp q21, q29, [x8, #-256]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v2.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x5, #880]
    stp x9, x4, [x16, #224]
    ubfx x4, x10, #23, #34
    add x10, x23, x10, asr #57
    orr x9, x4, x10, lsl #34
    ubfx x4, x10, #30, #27
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #27
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    usra v2.2d, v19.2d, #7
    add v9.2d, v18.2d, v18.2d
    ssra v9.2d, v17.2d, #28
    ext v20.16b, v8.16b, v9.16b, #8
    fmov x23, d6
    umov x29, v6.d[1]
    add v2.2d, v2.2d, v20.2d
    addp v25.2d, v22.2d, v23.2d
    uzp1 v3.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldp q22, q23, [x5, #912]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x6, #400]
    shl v27.2d, v25.2d, #36
    usra v3.2d, v27.2d, #7
    stp x9, x4, [x16, #240]
    ubfx x4, x10, #37, #20
    add x10, x21, x10, asr #57
    orr x9, x4, x10, lsl #20
    ubfx x4, x10, #44, #13
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #13
    add v21.2d, v21.2d, v30.2d
    add v0.2d, v0.2d, v21.2d
    add v10.2d, v26.2d, v26.2d
    ssra v10.2d, v25.2d, #28
    ext v28.16b, v9.16b, v10.16b, #8
    add v3.2d, v3.2d, v28.2d
    fmov x21, d0
    add v29.2d, v29.2d, v31.2d
    ldp q30, q31, [x8, #352]
    umov x22, v0.d[1]
    add v1.2d, v1.2d, v29.2d
    ldp q21, q29, [x8, #-224]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v4.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x5, #944]
    sub v17.2d, v16.2d, v17.2d
    ldr q16, [sp, #13520]
    shl v19.2d, v17.2d, #36
    usra v4.2d, v19.2d, #7
    add v11.2d, v18.2d, v18.2d
    ssra v11.2d, v17.2d, #28
    ext v20.16b, v10.16b, v11.16b, #8
    stp x9, x4, [x16, #256]
    ubfx x4, x10, #51, #6
    add x10, x23, x10, asr #57
    bfi x4, x10, #6, #57
    add x10, x29, x10, asr #57
    orr x9, x4, x10, lsl #63
    ubfx x4, x10, #1, #56
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #56
    fmov x23, d1
    umov x29, v1.d[1]
    add v4.2d, v4.2d, v20.2d
    addp v25.2d, v22.2d, v23.2d
    uzp1 v5.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldp q22, q23, [x7, #0]
    sub v25.2d, v24.2d, v25.2d
    ldr q24, [sp, #6688]
    shl v27.2d, v25.2d, #36
    usra v5.2d, v27.2d, #7
    add v21.2d, v21.2d, v30.2d
    add v2.2d, v2.2d, v21.2d
    add v12.2d, v26.2d, v26.2d
    ssra v12.2d, v25.2d, #28
    ext v28.16b, v11.16b, v12.16b, #8
    add v5.2d, v5.2d, v28.2d
    fmov x21, d2
    add v29.2d, v29.2d, v31.2d
    ldp q30, q31, [x8, #384]
    stp x9, x4, [x16, #272]
    ubfx x4, x10, #8, #49
    add x10, x22, x10, asr #57
    orr x9, x4, x10, lsl #49
    ubfx x4, x10, #15, #42
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #42
    umov x22, v2.d[1]
    add v3.2d, v3.2d, v29.2d
    ldp q21, q29, [x8, #-192]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v6.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x7, #32]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    usra v6.2d, v19.2d, #7
    add v13.2d, v18.2d, v18.2d
    ssra v13.2d, v17.2d, #28
    ext v20.16b, v12.16b, v13.16b, #8
    fmov x23, d3
    stp x9, x4, [x16, #288]
    ubfx x4, x10, #22, #35
    add x10, x29, x10, asr #57
    orr x9, x4, x10, lsl #35
    ubfx x4, x10, #29, #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #28
    umov x29, v3.d[1]
    add v6.2d, v6.2d, v20.2d
    addp v25.2d, v22.2d, v23.2d
    uzp1 v0.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldp q22, q23, [x7, #64]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x7, #432]
    shl v27.2d, v25.2d, #36
    usra v0.2d, v27.2d, #7
    add v21.2d, v21.2d, v30.2d
    add v4.2d, v4.2d, v21.2d
    add v7.2d, v26.2d, v26.2d
    ssra v7.2d, v25.2d, #28
    ext v28.16b, v13.16b, v7.16b, #8
    fmov x21, d4
    add v0.2d, v0.2d, v28.2d
    add v29.2d, v29.2d, v31.2d
    ldp q30, q31, [x8, #416]
    stp x9, x4, [x16, #304]
    ubfx x4, x10, #36, #21
    add x10, x22, x10, asr #57
    orr x9, x4, x10, lsl #21
    ubfx x4, x10, #43, #14
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #14
    umov x22, v4.d[1]
    add v5.2d, v5.2d, v29.2d
    ldp q21, q29, [x8, #-160]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v1.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x7, #96]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    usra v1.2d, v19.2d, #7
    add v8.2d, v18.2d, v18.2d
    ssra v8.2d, v17.2d, #28
    ext v20.16b, v7.16b, v8.16b, #8
    fmov x23, d5
    add v1.2d, v1.2d, v20.2d
    stp x9, x4, [x16, #320]
    ubfx x4, x10, #50, #7
    add x10, x29, x10, asr #57
    orr x9, x4, x10, lsl #7
    add x10, x21, x10, asr #57
    and x4, x10, #0x1ffffffffffffff
    umov x29, v5.d[1]
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #57
    addp v25.2d, v22.2d, v23.2d
    add v21.2d, v21.2d, v30.2d
    add v6.2d, v6.2d, v21.2d
    uzp1 v2.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldp q22, q23, [x7, #128]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x7, #464]
    shl v27.2d, v25.2d, #36
    usra v2.2d, v27.2d, #7
    add v9.2d, v26.2d, v26.2d
    ssra v9.2d, v25.2d, #28
    ext v28.16b, v8.16b, v9.16b, #8
    fmov x21, d6
    umov x22, v6.d[1]
    add v2.2d, v2.2d, v28.2d
    add v29.2d, v29.2d, v31.2d
    ldp q30, q31, [x8, #448]
    add v0.2d, v0.2d, v29.2d
    ldp q21, q29, [x8, #-128]
    addp v17.2d, v14.2d, v15.2d
    uzp1 v3.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x7, #160]
    stp x9, x4, [x16, #336]
    ubfx x4, x10, #7, #50
    add x10, x23, x10, asr #57
    orr x9, x4, x10, lsl #50
    ubfx x4, x10, #14, #43
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #43
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    usra v3.2d, v19.2d, #7
    add v10.2d, v18.2d, v18.2d
    ssra v10.2d, v17.2d, #28
    ext v20.16b, v9.16b, v10.16b, #8
    fmov x23, d0
    umov x29, v0.d[1]
    add v3.2d, v3.2d, v20.2d
    addp v25.2d, v22.2d, v23.2d
    uzp1 v4.2d, v22.2d, v23.2d
    stp x9, x4, [x16, #352]
    ubfx x4, x10, #21, #36
    add x10, x21, x10, asr #57
    orr x9, x4, x10, lsl #36
    ubfx x4, x10, #28, #29
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #29
    uzp2 v26.2d, v22.2d, v23.2d
    ldp q22, q23, [x7, #192]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x7, #496]
    shl v27.2d, v25.2d, #36
    usra v4.2d, v27.2d, #7
    add v11.2d, v26.2d, v26.2d
    ssra v11.2d, v25.2d, #28
    ext v28.16b, v10.16b, v11.16b, #8
    add v21.2d, v21.2d, v30.2d
    add v1.2d, v1.2d, v21.2d
    add v4.2d, v4.2d, v28.2d
    fmov x21, d1
    add v29.2d, v29.2d, v31.2d
    ldp q30, q31, [x8, #480]
    umov x22, v1.d[1]
    add v2.2d, v2.2d, v29.2d
    ldp q21, q29, [x8, #-96]
    addp v17.2d, v14.2d, v15.2d
    stp x9, x4, [x16, #368]
    ubfx x4, x10, #35, #22
    add x10, x23, x10, asr #57
    orr x9, x4, x10, lsl #22
    ubfx x4, x10, #42, #15
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #15
    uzp1 v5.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    ldp q14, q15, [x7, #224]
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    usra v5.2d, v19.2d, #7
    add v12.2d, v18.2d, v18.2d
    ssra v12.2d, v17.2d, #28
    ext v20.16b, v11.16b, v12.16b, #8
    fmov x23, d2
    umov x29, v2.d[1]
    add v5.2d, v5.2d, v20.2d
    addp v25.2d, v22.2d, v23.2d
    uzp1 v6.2d, v22.2d, v23.2d
    uzp2 v26.2d, v22.2d, v23.2d
    ldr q22, [sp, #6528]
    sub v25.2d, v24.2d, v25.2d
    ldp q16, q24, [x7, #528]
    shl v27.2d, v25.2d, #36
    usra v6.2d, v27.2d, #7
    stp x9, x4, [x16, #384]
    ubfx x4, x10, #49, #8
    add x10, x21, x10, asr #57
    orr x9, x4, x10, lsl #8
    ubfx x4, x10, #56, #1
    add x10, x22, x10, asr #57
    bfi x4, x10, #1, #57
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #58
    add v21.2d, v21.2d, v30.2d
    add v3.2d, v3.2d, v21.2d
    add v13.2d, v26.2d, v26.2d
    ssra v13.2d, v25.2d, #28
    ext v28.16b, v12.16b, v13.16b, #8
    fmov x21, d3
    add v29.2d, v29.2d, v31.2d
    umov x22, v3.d[1]
    add v4.2d, v4.2d, v29.2d
    ldp q21, q29, [x8, #-64]
    add v6.2d, v6.2d, v28.2d
    addp v17.2d, v14.2d, v15.2d
    uzp2 v18.2d, v14.2d, v15.2d
    uzp1 v0.2d, v14.2d, v15.2d
    sub v17.2d, v16.2d, v17.2d
    shl v19.2d, v17.2d, #36
    usra v0.2d, v19.2d, #7
    fmov x23, d4
    add v7.2d, v18.2d, v18.2d
    ssra v7.2d, v17.2d, #28
    ext v20.16b, v13.16b, v7.16b, #8
    stp x9, x4, [x16, #400]
    ubfx x4, x10, #6, #51
    add x10, x29, x10, asr #57
    orr x9, x4, x10, lsl #51
    ubfx x4, x10, #13, #44
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #44
    umov x29, v4.d[1]
    movi v31.2d, #0
    addp v25.2d, v22.2d, v31.2d
    uzp1 v1.2d, v22.2d, v31.2d
    uzp2 v26.2d, v22.2d, v31.2d
    ldp q30, q31, [x8, #512]
    add v0.2d, v0.2d, v20.2d
    add v21.2d, v21.2d, v30.2d
    add v5.2d, v5.2d, v21.2d
    sub v25.2d, v24.2d, v25.2d
    shl v27.2d, v25.2d, #36
    usra v1.2d, v27.2d, #7
    stp x9, x4, [x16, #416]
    ubfx x4, x10, #20, #37
    add x10, x22, x10, asr #57
    orr x9, x4, x10, lsl #37
    ubfx x4, x10, #27, #30
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #30
    add v29.2d, v29.2d, v31.2d
    ldp q30, q31, [x8, #544]
    fmov x21, d5
    add v8.2d, v26.2d, v26.2d
    ssra v8.2d, v25.2d, #28
    ext v28.16b, v7.16b, v8.16b, #8
    add v6.2d, v6.2d, v29.2d
    ldp q21, q29, [x8, #-32]
    umov x22, v5.d[1]
    add v1.2d, v1.2d, v28.2d
    add v21.2d, v21.2d, v30.2d
    stp x9, x4, [x16, #432]
    ubfx x4, x10, #34, #23
    add x10, x29, x10, asr #57
    orr x9, x4, x10, lsl #23
    ubfx x4, x10, #41, #16
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #16
    add v0.2d, v0.2d, v21.2d
    fmov x23, d6
    umov x29, v6.d[1]
    add v29.2d, v29.2d, v31.2d
    add v1.2d, v1.2d, v29.2d
    fmov x21, d0
    stp x9, x4, [x16, #448]
    ubfx x4, x10, #48, #9
    add x10, x22, x10, asr #57
    orr x9, x4, x10, lsl #9
    ubfx x4, x10, #55, #2
    add x10, x23, x10, asr #57
    bfi x4, x10, #2, #57
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #59
    umov x22, v0.d[1]
    fmov x23, d1
    umov x29, v1.d[1]
    mov x11, #16777216
    stp x9, x4, [x16, #464]
    ubfx x4, x10, #5, #52
    add x10, x21, x10, asr #57
    orr x9, x4, x10, lsl #52
    ubfx x4, x10, #12, #45
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #45
    stp x9, x4, [x16, #480]
    ubfx x4, x10, #19, #38
    add x10, x23, x10, asr #57
    orr x9, x4, x10, lsl #38
    ubfx x4, x10, #26, #31
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #31
    asr x7, x10, #33
    add x7, x7, x11
    stp x9, x4, [x16, #496]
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
.word -29, -28, -29, -32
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
        ldr q23, [x1, #128]                      // *...............................................................................................................................................................................
        ldp q22, q21, [x2, #0]                   // *...............................................................................................................................................................................
        ldp w12, w13, [x3, #40]                  // *...............................................................................................................................................................................
        ldp q29, q28, [x1, #32]                  // .*..............................................................................................................................................................................
        ldp w4, w29, [x3, #16]                   // .*..............................................................................................................................................................................
        ldp q20, q19, [x2, #32]                  // .*..............................................................................................................................................................................
        ldp w10, w11, [x3, #24]                  // .*..............................................................................................................................................................................
        ldp q18, q17, [x2, #64]                  // ..*.............................................................................................................................................................................
        ldr q14, [x2, #128]                      // ..*.............................................................................................................................................................................
        ldp q27, q26, [x1, #64]                  // ..*.............................................................................................................................................................................
        ldp w6, w7, [x3, #32]                    // ..*.............................................................................................................................................................................
        ldp q25, q24, [x1, #96]                  // ...*............................................................................................................................................................................
        ldp q16, q15, [x2, #96]                  // ...*............................................................................................................................................................................
        ldp w1, w2, [x3, #0]                     // ...*............................................................................................................................................................................
        ext v13.16B, v31.16B, v31.16B, #8        // ...*............................................................................................................................................................................
        smull2 v9.2D, v13.4S, v22.4S             // ....*...........................................................................................................................................................................
        ldp w8, w9, [x3, #8]                     // ....*...........................................................................................................................................................................
        smull v7.2D, v30.2S, v21.2S              // ....*...........................................................................................................................................................................
        ext v12.16B, v30.16B, v30.16B, #8        // ....*...........................................................................................................................................................................
        smull v10.2D, v31.2S, v22.2S             // .....*..........................................................................................................................................................................
        smull2 v6.2D, v30.4S, v20.4S             // .....*..........................................................................................................................................................................
        smlal v9.2D, v13.2S, v22.2S              // .....*..........................................................................................................................................................................
        smull x24, w4, w10                       // .....*..........................................................................................................................................................................
        ext v11.16B, v29.16B, v29.16B, #8        // ......*.........................................................................................................................................................................
        ext v4.16B, v30.16B, v29.16B, #8         // ......*.........................................................................................................................................................................
        smull v13.2D, v13.2S, v21.2S             // ......*.........................................................................................................................................................................
        smull x26, w29, w13                      // ......*.........................................................................................................................................................................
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
        ldp w14, w12, [x3, #80]                  // ..................................................................*.............................................................................................................
        smull2 v8.2D, v23.4S, v14.4S             // ..................................................................*.............................................................................................................
        sub w9, w9, w19                          // ..................................................................*.............................................................................................................
        sub w4, w20, w5                          // ..................................................................*.............................................................................................................
        smaddl x28, w5, w19, x28                 // ...................................................................*............................................................................................................
        add x21, x21, x27                        // ...................................................................*............................................................................................................
        smaddl x26, w29, w19, x6                 // ...................................................................*............................................................................................................
        add x1, x17, x27                         // ...................................................................*............................................................................................................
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
        sub w4, w9, w4                           // ...................................................................................*............................................................................................
        sub w29, w28, w11                        // ...................................................................................*............................................................................................
        smlsl v27.2D, v25.2S, v15.2S             // ...................................................................................*............................................................................................
        str q8, [x0, #224]                       // ...................................................................................*............................................................................................ // @slothy:writes=["raw0_34"]
        ldp w10, w11, [x3, #120]                 // ....................................................................................*...........................................................................................
        smlsl2 v7.2D, v24.4S, v14.4S             // ....................................................................................*...........................................................................................
        sub v23.4S, v26.4S, v23.4S               // ....................................................................................*...........................................................................................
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
        smlsl2 v2.2D, v31.4S, v20.4S             // ..................................................................................................................................................................*.............
        smsubl x15, w6, w21, x7                  // ...................................................................................................................................................................*............
        smsubl x8, w19, w21, x1                  // ...................................................................................................................................................................*............
        smlsl2 v15.2D, v4.4S, v22.4S             // ...................................................................................................................................................................*............
        smsubl x16, w6, w12, x5                  // ...................................................................................................................................................................*............
        smlsl2 v24.2D, v4.4S, v21.4S             // ....................................................................................................................................................................*...........
        smlsl2 v9.2D, v4.4S, v20.4S              // ....................................................................................................................................................................*...........
        smsubl x13, w6, w22, x23                 // ....................................................................................................................................................................*...........
        smlsl2 v16.2D, v30.4S, v22.4S            // ....................................................................................................................................................................*...........
        smsubl x4, w6, w20, x8                   // .....................................................................................................................................................................*..........
        smlsl v24.2D, v4.2S, v21.2S              // .....................................................................................................................................................................*..........
        smsubl x11, w25, w10, x16                // .....................................................................................................................................................................*..........
        stp x28, x27, [x0, #304]                 // .....................................................................................................................................................................*.......... // @slothy:writes=["raw5_8", "raw5_9"]
        smsubl x9, w25, w22, x4                  // ......................................................................................................................................................................*.........
        smlsl v9.2D, v4.2S, v20.2S               // ......................................................................................................................................................................*.........
        smlsl2 v23.2D, v8.4S, v22.4S             // ......................................................................................................................................................................*.........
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
        // ldr q23, [x1, #128]                    // *................................................................................................................................................................................
        // ldp q22, q21, [x2, #0]                 // *................................................................................................................................................................................
        // ldp w12, w13, [x3, #40]                // *................................................................................................................................................................................
        // ldp q29, q28, [x1, #32]                // .*...............................................................................................................................................................................
        // ldp w4, w29, [x3, #16]                 // .*...............................................................................................................................................................................
        // ldp q20, q19, [x2, #32]                // .*...............................................................................................................................................................................
        // ldp w10, w11, [x3, #24]                // .*...............................................................................................................................................................................
        // ldp q18, q17, [x2, #64]                // ..*..............................................................................................................................................................................
        // ldr q14, [x2, #128]                    // ..*..............................................................................................................................................................................
        // ldp q27, q26, [x1, #64]                // ..*..............................................................................................................................................................................
        // ldp w6, w7, [x3, #32]                  // ..*..............................................................................................................................................................................
        // ldp q25, q24, [x1, #96]                // ...*.............................................................................................................................................................................
        // ldp q16, q15, [x2, #96]                // ...*.............................................................................................................................................................................
        // ldp w1, w2, [x3, #0]                   // ...*.............................................................................................................................................................................
        // ext v13.16b, v31.16b, v31.16b, #8      // ...*.............................................................................................................................................................................
        // smull2 v9.2d, v13.4s, v22.4s           // ....*............................................................................................................................................................................
        // ldp w8, w9, [x3, #8]                   // ....*............................................................................................................................................................................
        // smull v7.2d, v30.2s, v21.2s            // ....*............................................................................................................................................................................
        // ext v12.16b, v30.16b, v30.16b, #8      // ....*............................................................................................................................................................................
        // smull v10.2d, v31.2s, v22.2s           // .....*...........................................................................................................................................................................
        // smull2 v6.2d, v30.4s, v20.4s           // .....*...........................................................................................................................................................................
        // smlal v9.2d, v13.2s, v22.2s            // .....*...........................................................................................................................................................................
        // smull x24, w4, w10                     // .....*...........................................................................................................................................................................
        // ext v11.16b, v29.16b, v29.16b, #8      // ......*..........................................................................................................................................................................
        // ext v4.16b, v30.16b, v29.16b, #8       // ......*..........................................................................................................................................................................
        // smull v13.2d, v13.2s, v21.2s           // ......*..........................................................................................................................................................................
        // smull x26, w29, w13                    // ......*..........................................................................................................................................................................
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
        // ldp w14, w12, [x3, #80]                // ..................................................................*..............................................................................................................
        // smull2 v8.2d, v23.4s, v14.4s           // ..................................................................*..............................................................................................................
        // sub w9, w9, w19                        // ..................................................................*..............................................................................................................
        // sub w4, w20, w5                        // ..................................................................*..............................................................................................................
        // smaddl x28, w5, w19, x28               // ...................................................................*.............................................................................................................
        // add x21, x21, x27                      // ...................................................................*.............................................................................................................
        // smaddl x26, w29, w19, x6               // ...................................................................*.............................................................................................................
        // add x1, x17, x27                       // ...................................................................*.............................................................................................................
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
        // str q8, [x0, #224]                     // ...................................................................................*.............................................................................................
        // ldp w10, w11, [x3, #120]               // ....................................................................................*............................................................................................
        // smlsl2 v7.2d, v24.4s, v14.4s           // ....................................................................................*............................................................................................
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
        // smlsl2 v2.2d, v31.4s, v20.4s           // ..................................................................................................................................................................*..............
        // smsubl x15, w6, w21, x7                // ...................................................................................................................................................................*.............
        // smsubl x8, w19, w21, x1                // ...................................................................................................................................................................*.............
        // smlsl2 v15.2d, v4.4s, v22.4s           // ...................................................................................................................................................................*.............
        // smsubl x16, w6, w12, x5                // ...................................................................................................................................................................*.............
        // smlsl2 v24.2d, v4.4s, v21.4s           // ....................................................................................................................................................................*............
        // smlsl2 v9.2d, v4.4s, v20.4s            // ....................................................................................................................................................................*............
        // smsubl x13, w6, w22, x23               // ....................................................................................................................................................................*............
        // smlsl2 v16.2d, v30.4s, v22.4s          // ....................................................................................................................................................................*............
        // smsubl x4, w6, w20, x8                 // .....................................................................................................................................................................*...........
        // smlsl v24.2d, v4.2s, v21.2s            // .....................................................................................................................................................................*...........
        // smsubl x11, w25, w10, x16              // .....................................................................................................................................................................*...........
        // stp x28, x27, [x0, #304]               // .....................................................................................................................................................................*...........
        // smsubl x9, w25, w22, x4                // ......................................................................................................................................................................*..........
        // smlsl v9.2d, v4.2s, v20.2s             // ......................................................................................................................................................................*..........
        // smlsl2 v23.2d, v8.4s, v22.4s           // ......................................................................................................................................................................*..........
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
    ldr q16, [x23, #128]
    ldr q17, [x2, #128]
    ldp q24, q25, [x23, #576]
    add x9, x23, #3456
    mov x10, x20
    mov x11, x21
    mov x12, x22
    add x27, x25, #3440
    add x24, x23, #2848
    ldp x15, x13, [x24, #-256]
    add x26, x24, #432
    ldp x17, x20, [x26, #-128]
    add x4, x9, #2, lsl #12
    add x4, x4, #3440
    ldp x6, x7, [x4, #-256]
    add x5, x4, #1600
    ldp x8, x22, [x5, #-128]
    add x15, x15, x6
    add x13, x13, x7
    ldp x6, x7, [x4, #-240]
    ldp q18, q19, [x2, #720]
    add x17, x17, x8
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x0, x15, x16
    ldp x15, x11, [x24, #-240]
    add x1, x23, #1584
    add x15, x15, x6
    add x11, x11, x7
    adr x3, .Lwk_difference_radix
    ldp q30, q31, [x3]
    ldr q29, [x3, #32]
    ldp x6, x7, [x4, #-224]
    movi v0.4s, #0
    add x20, x20, x22
    ldp x8, x22, [x5, #-112]
    sub x16, x20, x15
    ldp x17, x20, [x26, #-112]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    sub v16.4s, v16.4s, v17.4s
    ldr q17, [x2, #272]
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x21, x15, x16
    ldp x15, x13, [x24, #-224]
    add x10, x0, x10, asr #57
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    add x15, x15, x6
    add x13, x13, x7
    ldp x6, x7, [x4, #-208]
    add x17, x17, x8
    ldp q20, q21, [x2, #864]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x0, x15, x16
    ldp x15, x11, [x24, #-208]
    movi v4.4s, #0
    add x15, x15, x6
    add x11, x11, x7
    ldp x6, x7, [x4, #-192]
    add x20, x20, x22
    ldp x8, x22, [x5, #-96]
    sub x16, x20, x15
    ldp x17, x20, [x26, #-96]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x21, x15, x16
    ldp x15, x13, [x24, #-192]
    srshl v1.4s, v16.4s, v30.4s
    ldr q16, [x23, #272]
    sub v16.4s, v16.4s, v17.4s
    ldr q17, [x2, #416]
    add x10, x0, x10, asr #57
    add x15, x15, x6
    add x13, x13, x7
    ldp x6, x7, [x4, #-176]
    add x17, x17, x8
    ldp q22, q23, [x2, #1008]
    srshl v2.4s, v16.4s, v30.4s
    ldr q16, [x23, #416]
    sub v16.4s, v16.4s, v17.4s
    ldr q17, [x23, #704]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    stp x28, x29, [x27, #-128]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x0, x15, x16
    ldp x15, x11, [x24, #-176]
    srshl v3.4s, v16.4s, v30.4s
    ldr q16, [x2, #704]
    sub v16.4s, v16.4s, v17.4s
    ldr q17, [x23, #848]
    add x15, x15, x6
    add x11, x11, x7
    ldp x6, x7, [x4, #-160]
    add x20, x20, x22
    ldp x8, x22, [x5, #-80]
    sub x16, x20, x15
    ldp x17, x20, [x26, #-80]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    srshl v5.4s, v16.4s, v30.4s
    ldr q16, [x2, #848]
    sub v16.4s, v16.4s, v17.4s
    ldr q17, [x23, #992]
    add x15, x15, x14, asr #28
    add x21, x15, x16
    ldp x15, x13, [x24, #-160]
    add x10, x0, x10, asr #57
    add x15, x15, x6
    srshl v6.4s, v16.4s, v30.4s
    ldr q16, [x2, #992]
    sub v16.4s, v16.4s, v17.4s
    add x13, x13, x7
    ldp x6, x7, [x4, #-144]
    add x17, x17, x8
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    stp x28, x29, [x27, #-112]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    srshl v7.4s, v16.4s, v30.4s
    ldp q16, q17, [x2, #576]
    sub v16.4s, v16.4s, v24.4s
    sub v17.4s, v17.4s, v25.4s
    ldp q24, q25, [x23, #720]
    add x15, x15, x12, asr #28
    add x0, x15, x16
    sub v18.4s, v18.4s, v24.4s
    ldp x15, x11, [x24, #-144]
    add x15, x15, x6
    sub v19.4s, v19.4s, v25.4s
    ldp q24, q25, [x23, #864]
    add x11, x11, x7
    ldp x6, x7, [x4, #-128]
    add x20, x20, x22
    ldp x8, x22, [x5, #-64]
    sub x16, x20, x15
    srshl v26.4s, v16.4s, v30.4s
    ldp x17, x20, [x26, #-64]
    add x15, x15, x13, lsl #1
    ext v27.16b, v4.16b, v26.16b, #12
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    mls v16.4s, v26.4s, v31.4s
    add v16.4s, v16.4s, v27.4s
    add x15, x15, x14, asr #28
    add x21, x15, x16
    ldp x15, x13, [x24, #-128]
    add x10, x0, x10, asr #57
    srshl v4.4s, v17.4s, v30.4s
    ext v28.16b, v26.16b, v4.16b, #12
    add x15, x15, x6
    mls v17.4s, v4.4s, v31.4s
    add v17.4s, v17.4s, v28.4s
    add x13, x13, x7
    ldp x6, x7, [x4, #-112]
    add x17, x17, x8
    str q16, [x23, #576]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    stp x28, x29, [x27, #-96]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    str q17, [x23, #592]
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    sub v20.4s, v20.4s, v24.4s
    add x0, x15, x16
    ldp x15, x11, [x24, #-112]
    sub v21.4s, v21.4s, v25.4s
    ldp q24, q25, [x23, #1008]
    add x15, x15, x6
    ldp q8, q9, [x23, #0]
    add x11, x11, x7
    ldp x6, x7, [x4, #-96]
    add x20, x20, x22
    ldp x8, x22, [x5, #-48]
    srshl v26.4s, v18.4s, v30.4s
    sub x16, x20, x15
    ldp x17, x20, [x26, #-48]
    ext v27.16b, v5.16b, v26.16b, #12
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    mls v18.4s, v26.4s, v31.4s
    add v18.4s, v18.4s, v27.4s
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x21, x15, x16
    ldp x15, x13, [x24, #-96]
    srshl v5.4s, v19.4s, v30.4s
    add x10, x0, x10, asr #57
    ext v28.16b, v26.16b, v5.16b, #12
    mls v19.4s, v5.4s, v31.4s
    add v19.4s, v19.4s, v28.4s
    add x15, x15, x6
    add x13, x13, x7
    ldp x6, x7, [x4, #-80]
    add x17, x17, x8
    str q18, [x23, #720]
    sub x16, x17, x15
    str q19, [x23, #736]
    add x15, x15, x11, lsl #1
    stp x28, x29, [x27, #-80]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    sub x14, x16, x13
    sub v22.4s, v22.4s, v24.4s
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    sub v23.4s, v23.4s, v25.4s
    add x0, x15, x16
    ldp q10, q11, [x23, #144]
    ldp x15, x11, [x24, #-80]
    add x15, x15, x6
    add x11, x11, x7
    ldp x6, x7, [x4, #-64]
    add x20, x20, x22
    srshl v26.4s, v20.4s, v30.4s
    ldp x8, x22, [x5, #-32]
    sub x16, x20, x15
    ext v27.16b, v6.16b, v26.16b, #12
    ldp x17, x20, [x26, #-32]
    mls v20.4s, v26.4s, v31.4s
    add v20.4s, v20.4s, v27.4s
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    srshl v6.4s, v21.4s, v30.4s
    add x21, x15, x16
    ldp x15, x13, [x24, #-64]
    ext v28.16b, v26.16b, v6.16b, #12
    add x10, x0, x10, asr #57
    mls v21.4s, v6.4s, v31.4s
    add v21.4s, v21.4s, v28.4s
    add x15, x15, x6
    add x13, x13, x7
    str q20, [x23, #864]
    ldp x6, x7, [x4, #-48]
    sub v24.4s, v18.4s, v16.4s
    add x17, x17, x8
    str q21, [x23, #880]
    sub v25.4s, v19.4s, v17.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    stp x28, x29, [x27, #-64]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    ldp q12, q13, [x23, #288]
    add x0, x15, x16
    ldp x15, x11, [x24, #-48]
    add x15, x15, x6
    add x11, x11, x7
    srshl v26.4s, v22.4s, v30.4s
    ldp x6, x7, [x4, #-32]
    add x20, x20, x22
    ext v27.16b, v7.16b, v26.16b, #12
    ldp x8, x22, [x5, #-16]
    sub x16, x20, x15
    mls v22.4s, v26.4s, v31.4s
    add v22.4s, v22.4s, v27.4s
    ldp x17, x20, [x26, #-16]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    srshl v7.4s, v23.4s, v30.4s
    add x15, x15, x14, asr #28
    add x21, x15, x16
    ext v28.16b, v26.16b, v7.16b, #12
    sub v26.4s, v22.4s, v20.4s
    ldp x15, x13, [x24, #-32]
    add x10, x0, x10, asr #57
    mls v23.4s, v7.4s, v31.4s
    add v23.4s, v23.4s, v28.4s
    sub v27.4s, v23.4s, v21.4s
    add x15, x15, x6
    str q22, [x23, #1008]
    add x13, x13, x7
    ldp x6, x7, [x4, #-16]
    str q23, [x23, #1024]
    add x17, x17, x8
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    stp x28, x29, [x27, #-48]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    sub x14, x16, x13
    ldp q14, q15, [x23, #432]
    ubfiz x16, x14, #29, #28
    str q24, [x23, #1872]
    sub v24.4s, v26.4s, v24.4s
    add x15, x15, x12, asr #28
    add x0, x15, x16
    str q25, [x23, #1888]
    sub v25.4s, v27.4s, v25.4s
    ldp x15, x11, [x24, #-16]
    add x15, x15, x6
    add x11, x11, x7
    ldp x6, x7, [x4, #0]
    add x20, x20, x22
    ldp x8, x22, [x5, #0]
    str q26, [x23, #2016]
    sub x16, x20, x15
    ldp x17, x20, [x26, #0]
    str q27, [x23, #2032]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x21, x15, x16
    str q24, [x23, #2448]
    sub v24.4s, v20.4s, v16.4s
    ldp x15, x13, [x24, #0]
    add x10, x0, x10, asr #57
    str q25, [x23, #2464]
    sub v25.4s, v21.4s, v17.4s
    add x15, x15, x6
    add x13, x13, x7
    ldp x6, x7, [x4, #16]
    str q24, [x23, #2160]
    sub v24.4s, v22.4s, v18.4s
    add x17, x17, x8
    str q25, [x23, #2176]
    sub v25.4s, v23.4s, v19.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    stp x28, x29, [x27, #-32]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x0, x15, x16
    str q24, [x23, #2304]
    ldp x15, x11, [x24, #16]
    add x15, x15, x6
    str q25, [x23, #2320]
    ldp q24, q25, [x2, #0]
    sub v8.4s, v8.4s, v24.4s
    sub v9.4s, v9.4s, v25.4s
    ldp q24, q25, [x2, #144]
    add x11, x11, x7
    add x20, x20, x22
    sub x16, x20, x15
    sub v10.4s, v10.4s, v24.4s
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    sub v11.4s, v11.4s, v25.4s
    ldp q24, q25, [x2, #288]
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x21, x15, x16
    add x10, x0, x10, asr #57
    srshl v26.4s, v8.4s, v30.4s
    ext v27.16b, v0.16b, v26.16b, #12
    add x24, x23, #2, lsl #12
    add x24, x24, #2576
    mls v8.4s, v26.4s, v31.4s
    add v8.4s, v8.4s, v27.4s
    ldp x15, x13, [x24, #-256]
    add x26, x24, #2032
    ldp x17, x20, [x26, #-128]
    sub x16, x17, x15
    srshl v0.4s, v9.4s, v30.4s
    add x15, x15, x11, lsl #1
    ext v28.16b, v26.16b, v0.16b, #12
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    mls v9.4s, v0.4s, v31.4s
    add v9.4s, v9.4s, v28.4s
    add x15, x15, x12, asr #28
    stp x28, x29, [x27, #-16]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    add x0, x15, x16
    ldp x15, x11, [x24, #-240]
    sub x16, x20, x15
    str q8, [x23, #0]
    ldp x17, x20, [x26, #-112]
    add x15, x15, x13, lsl #1
    str q9, [x23, #16]
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    sub v12.4s, v12.4s, v24.4s
    add x15, x15, x14, asr #28
    add x21, x15, x16
    sub v13.4s, v13.4s, v25.4s
    ldp q24, q25, [x2, #432]
    ldp x15, x13, [x24, #-224]
    add x10, x0, x10, asr #57
    sub x16, x17, x15
    srshl v26.4s, v10.4s, v30.4s
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ext v27.16b, v1.16b, v26.16b, #12
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    mls v10.4s, v26.4s, v31.4s
    add v10.4s, v10.4s, v27.4s
    add x0, x15, x16
    ldp x15, x11, [x24, #-208]
    srshl v1.4s, v11.4s, v30.4s
    sub x16, x20, x15
    ldp x17, x20, [x26, #-96]
    ext v28.16b, v26.16b, v1.16b, #12
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    mls v11.4s, v1.4s, v31.4s
    add v11.4s, v11.4s, v28.4s
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    stp x28, x29, [x27, #0]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    add x21, x15, x16
    ldp x15, x13, [x24, #-192]
    str q10, [x23, #144]
    add x10, x0, x10, asr #57
    str q11, [x23, #160]
    sub x16, x17, x15
    sub v14.4s, v14.4s, v24.4s
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    sub v15.4s, v15.4s, v25.4s
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x0, x15, x16
    ldp x15, x11, [x24, #-176]
    srshl v26.4s, v12.4s, v30.4s
    sub x16, x20, x15
    ldp x17, x20, [x26, #-80]
    ext v27.16b, v2.16b, v26.16b, #12
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    mls v12.4s, v26.4s, v31.4s
    add v12.4s, v12.4s, v27.4s
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    srshl v2.4s, v13.4s, v30.4s
    stp x28, x29, [x27, #16]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    add x21, x15, x16
    ldp x15, x13, [x24, #-160]
    add x10, x0, x10, asr #57
    ext v28.16b, v26.16b, v2.16b, #12
    mls v13.4s, v2.4s, v31.4s
    add v13.4s, v13.4s, v28.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    sub v24.4s, v10.4s, v8.4s
    str q12, [x23, #288]
    add x15, x15, x12, asr #28
    sub v25.4s, v11.4s, v9.4s
    str q13, [x23, #304]
    add x0, x15, x16
    ldp x15, x11, [x24, #-144]
    sub x16, x20, x15
    ldp x17, x20, [x26, #-64]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    srshl v26.4s, v14.4s, v30.4s
    stp x28, x29, [x27, #32]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    add x21, x15, x16
    ldp x15, x13, [x24, #-128]
    add x10, x0, x10, asr #57
    ext v27.16b, v3.16b, v26.16b, #12
    mls v14.4s, v26.4s, v31.4s
    add v14.4s, v14.4s, v27.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    srshl v3.4s, v15.4s, v30.4s
    add x15, x15, x12, asr #28
    ext v28.16b, v26.16b, v3.16b, #12
    sub v26.4s, v14.4s, v12.4s
    add x0, x15, x16
    ldp x15, x11, [x24, #-112]
    mls v15.4s, v3.4s, v31.4s
    add v15.4s, v15.4s, v28.4s
    sub v27.4s, v15.4s, v13.4s
    sub x16, x20, x15
    ldp x17, x20, [x26, #-48]
    add x15, x15, x13, lsl #1
    str q14, [x23, #432]
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    str q15, [x23, #448]
    add x15, x15, x14, asr #28
    stp x28, x29, [x27, #48]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    add x21, x15, x16
    ldp x15, x13, [x24, #-96]
    add x10, x0, x10, asr #57
    str q24, [x23, #1152]
    sub v24.4s, v26.4s, v24.4s
    sub x16, x17, x15
    str q25, [x23, #1168]
    sub v25.4s, v27.4s, v25.4s
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x0, x15, x16
    str q26, [x23, #1296]
    ldp x15, x11, [x24, #-80]
    sub x16, x20, x15
    str q27, [x23, #1312]
    ldp x17, x20, [x26, #-32]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    str q24, [x23, #1728]
    sub v24.4s, v12.4s, v8.4s
    addp v8.4s, v8.4s, v16.4s
    stp x28, x29, [x27, #64]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    add x21, x15, x16
    ldp x15, x13, [x24, #-64]
    add x10, x0, x10, asr #57
    str q25, [x23, #1744]
    sub v25.4s, v13.4s, v9.4s
    addp v9.4s, v9.4s, v17.4s
    ldp q16, q17, [x2, #608]
    addp v12.4s, v12.4s, v20.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    addp v13.4s, v13.4s, v21.4s
    sub x14, x16, x13
    str q24, [x23, #1440]
    sub v24.4s, v14.4s, v10.4s
    addp v10.4s, v10.4s, v18.4s
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    str q25, [x23, #1456]
    sub v25.4s, v15.4s, v11.4s
    addp v11.4s, v11.4s, v19.4s
    ldp q18, q19, [x2, #752]
    add x0, x15, x16
    addp v14.4s, v14.4s, v22.4s
    ldp x15, x11, [x24, #-48]
    sub x16, x20, x15
    addp v15.4s, v15.4s, v23.4s
    ldp x17, x20, [x26, #-16]
    add x15, x15, x13, lsl #1
    str q24, [x23, #1584]
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    str q25, [x23, #1600]
    add x15, x15, x14, asr #28
    ldp q20, q21, [x2, #896]
    sub v24.4s, v10.4s, v8.4s
    sub v25.4s, v11.4s, v9.4s
    stp x28, x29, [x27, #80]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    add x21, x15, x16
    ldp x15, x13, [x24, #-32]
    add x10, x0, x10, asr #57
    str q8, [x25, #0]
    sub x16, x17, x15
    str q9, [x25, #16]
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    sub v26.4s, v14.4s, v12.4s
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    sub v27.4s, v15.4s, v13.4s
    add x0, x15, x16
    str q10, [x25, #144]
    ldp x15, x11, [x24, #-16]
    sub x16, x20, x15
    str q11, [x25, #160]
    ldp x17, x20, [x26, #0]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    str q12, [x25, #288]
    str q13, [x25, #304]
    stp x28, x29, [x27, #96]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    add x21, x15, x16
    ldp x15, x13, [x24, #0]
    add x10, x0, x10, asr #57
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    ldr q22, [x2, #1040]
    str q14, [x25, #432]
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    ldr q23, [x2, #1056]
    str q15, [x25, #448]
    add x15, x15, x12, asr #28
    add x0, x15, x16
    ldp x15, x11, [x24, #16]
    sub x16, x20, x15
    ldp x17, x20, [x26, #16]
    str q24, [x25, #576]
    sub v24.4s, v12.4s, v8.4s
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    str q25, [x25, #592]
    sub v25.4s, v13.4s, v9.4s
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    stp x28, x29, [x27, #112]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    add x21, x15, x16
    ldp x15, x13, [x24, #32]
    add x10, x0, x10, asr #57
    str q26, [x25, #720]
    str q27, [x25, #736]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    str q24, [x25, #864]
    sub v24.4s, v14.4s, v10.4s
    add x0, x15, x16
    ldp x15, x11, [x24, #48]
    str q25, [x25, #880]
    sub v25.4s, v15.4s, v11.4s
    sub x16, x20, x15
    ldp x17, x20, [x26, #32]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    str q24, [x25, #1008]
    str q25, [x25, #1024]
    ldp q24, q25, [x23, #608]
    sub v16.4s, v16.4s, v24.4s
    sub v17.4s, v17.4s, v25.4s
    ldp q24, q25, [x23, #752]
    stp x28, x29, [x27, #128]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    add x21, x15, x16
    ldp x15, x13, [x24, #64]
    add x10, x0, x10, asr #57
    sub v18.4s, v18.4s, v24.4s
    sub v19.4s, v19.4s, v25.4s
    ldp q24, q25, [x23, #896]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    srshl v26.4s, v16.4s, v30.4s
    add x0, x15, x16
    ldp x15, x11, [x24, #80]
    ext v27.16b, v4.16b, v26.16b, #12
    sub x16, x20, x15
    ldp x17, x20, [x26, #48]
    mls v16.4s, v26.4s, v31.4s
    add v16.4s, v16.4s, v27.4s
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    srshl v4.4s, v17.4s, v30.4s
    ext v28.16b, v26.16b, v4.16b, #12
    stp x28, x29, [x27, #144]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    add x21, x15, x16
    ldp x15, x13, [x24, #96]
    add x10, x0, x10, asr #57
    mls v17.4s, v4.4s, v31.4s
    add v17.4s, v17.4s, v28.4s
    sub x16, x17, x15
    str q16, [x23, #608]
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    str q17, [x23, #624]
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    sub v20.4s, v20.4s, v24.4s
    add x0, x15, x16
    ldp x15, x11, [x24, #112]
    sub v21.4s, v21.4s, v25.4s
    ldp q24, q25, [x1, #-544]
    sub x16, x20, x15
    ldp x17, x20, [x26, #64]
    add x15, x15, x13, lsl #1
    ldp q8, q9, [x23, #32]
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    srshl v26.4s, v18.4s, v30.4s
    add x15, x15, x14, asr #28
    ext v27.16b, v5.16b, v26.16b, #12
    stp x28, x29, [x27, #160]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    add x21, x15, x16
    ldp x15, x13, [x24, #128]
    add x10, x0, x10, asr #57
    mls v18.4s, v26.4s, v31.4s
    add v18.4s, v18.4s, v27.4s
    sub x16, x17, x15
    srshl v5.4s, v19.4s, v30.4s
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ext v28.16b, v26.16b, v5.16b, #12
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    mls v19.4s, v5.4s, v31.4s
    add v19.4s, v19.4s, v28.4s
    add x0, x15, x16
    ldp x15, x11, [x24, #144]
    sub x16, x20, x15
    str q18, [x23, #752]
    ldp x17, x20, [x26, #80]
    add x15, x15, x13, lsl #1
    str q19, [x23, #768]
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    sub v22.4s, v22.4s, v24.4s
    sub v23.4s, v23.4s, v25.4s
    stp x28, x29, [x27, #176]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    add x21, x15, x16
    ldp x15, x13, [x24, #160]
    add x10, x0, x10, asr #57
    ldp q10, q11, [x23, #176]
    sub x16, x17, x15
    srshl v26.4s, v20.4s, v30.4s
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ext v27.16b, v6.16b, v26.16b, #12
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    mls v20.4s, v26.4s, v31.4s
    add v20.4s, v20.4s, v27.4s
    add x0, x15, x16
    ldp x15, x11, [x24, #176]
    sub x16, x20, x15
    srshl v6.4s, v21.4s, v30.4s
    ldp x17, x20, [x26, #96]
    add x15, x15, x13, lsl #1
    ext v28.16b, v26.16b, v6.16b, #12
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    mls v21.4s, v6.4s, v31.4s
    add v21.4s, v21.4s, v28.4s
    add x15, x15, x14, asr #28
    stp x28, x29, [x27, #192]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    add x21, x15, x16
    ldp x15, x13, [x24, #192]
    add x10, x0, x10, asr #57
    str q20, [x23, #896]
    sub v24.4s, v18.4s, v16.4s
    str q21, [x23, #912]
    sub x16, x17, x15
    sub v25.4s, v19.4s, v17.4s
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    ldp q12, q13, [x23, #320]
    add x0, x15, x16
    ldp x15, x11, [x24, #208]
    sub x16, x20, x15
    ldp x17, x20, [x26, #112]
    srshl v26.4s, v22.4s, v30.4s
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ext v27.16b, v7.16b, v26.16b, #12
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    mls v22.4s, v26.4s, v31.4s
    add v22.4s, v22.4s, v27.4s
    stp x28, x29, [x27, #208]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    add x21, x15, x16
    ldp x15, x13, [x24, #224]
    add x10, x0, x10, asr #57
    srshl v7.4s, v23.4s, v30.4s
    ext v28.16b, v26.16b, v7.16b, #12
    sub v26.4s, v22.4s, v20.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    mls v23.4s, v7.4s, v31.4s
    add v23.4s, v23.4s, v28.4s
    sub v27.4s, v23.4s, v21.4s
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    str q22, [x23, #1040]
    add x0, x15, x16
    ldp x15, x11, [x24, #240]
    str q23, [x23, #1056]
    sub x16, x20, x15
    ldp x17, x20, [x26, #128]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    ldp q14, q15, [x23, #464]
    str q24, [x23, #1904]
    sub v24.4s, v26.4s, v24.4s
    str q25, [x23, #1920]
    sub v25.4s, v27.4s, v25.4s
    stp x28, x29, [x27, #224]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    add x21, x15, x16
    ldp x15, x13, [x24, #256]
    add x10, x0, x10, asr #57
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    str q26, [x23, #2048]
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    str q27, [x23, #2064]
    add x15, x15, x12, asr #28
    add x0, x15, x16
    ldp x15, x11, [x24, #272]
    sub x16, x20, x15
    ldp x17, x20, [x26, #144]
    str q24, [x23, #2480]
    sub v24.4s, v20.4s, v16.4s
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    str q25, [x23, #2496]
    sub v25.4s, v21.4s, v17.4s
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    stp x28, x29, [x27, #240]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    add x21, x15, x16
    ldp x15, x13, [x24, #288]
    add x10, x0, x10, asr #57
    str q24, [x23, #2192]
    sub v24.4s, v22.4s, v18.4s
    str q25, [x23, #2208]
    sub v25.4s, v23.4s, v19.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    str q24, [x23, #2336]
    add x0, x15, x16
    str q25, [x23, #2352]
    ldp q24, q25, [x2, #32]
    sub v8.4s, v8.4s, v24.4s
    sub v9.4s, v9.4s, v25.4s
    ldp q24, q25, [x2, #176]
    ldp x15, x11, [x24, #304]
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    sub v10.4s, v10.4s, v24.4s
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    sub v11.4s, v11.4s, v25.4s
    ldp q24, q25, [x2, #320]
    add x15, x15, x14, asr #28
    stp x28, x29, [x27, #256]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    add x21, x15, x16
    add x10, x0, x10, asr #57
    srshl v26.4s, v8.4s, v30.4s
    add x24, x23, #2, lsl #12
    ext v27.16b, v0.16b, v26.16b, #12
    add x24, x24, #3152
    ldp x15, x13, [x24, #-256]
    mls v8.4s, v26.4s, v31.4s
    add v8.4s, v8.4s, v27.4s
    add x26, x24, #1744
    ldp x17, x20, [x26, #-128]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    srshl v0.4s, v9.4s, v30.4s
    sub x14, x16, x13
    ext v28.16b, v26.16b, v0.16b, #12
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    mls v9.4s, v0.4s, v31.4s
    add v9.4s, v9.4s, v28.4s
    add x0, x15, x16
    ldp x15, x11, [x24, #-240]
    sub x16, x20, x15
    ldp x17, x20, [x26, #-112]
    str q8, [x23, #32]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    str q9, [x23, #48]
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    sub v12.4s, v12.4s, v24.4s
    stp x28, x29, [x27, #272]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    add x21, x15, x16
    ldp x15, x13, [x24, #-224]
    sub v13.4s, v13.4s, v25.4s
    ldp q24, q25, [x2, #464]
    add x10, x0, x10, asr #57
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    srshl v26.4s, v10.4s, v30.4s
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    ext v27.16b, v1.16b, v26.16b, #12
    add x15, x15, x12, asr #28
    mls v10.4s, v26.4s, v31.4s
    add v10.4s, v10.4s, v27.4s
    add x0, x15, x16
    ldp x15, x11, [x24, #-208]
    sub x16, x20, x15
    ldp x17, x20, [x26, #-96]
    srshl v1.4s, v11.4s, v30.4s
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ext v28.16b, v26.16b, v1.16b, #12
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    stp x28, x29, [x27, #288]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    mls v11.4s, v1.4s, v31.4s
    add v11.4s, v11.4s, v28.4s
    add x21, x15, x16
    ldp x15, x13, [x24, #-192]
    add x10, x0, x10, asr #57
    str q10, [x23, #176]
    str q11, [x23, #192]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub v14.4s, v14.4s, v24.4s
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    sub v15.4s, v15.4s, v25.4s
    add x15, x15, x12, asr #28
    add x0, x15, x16
    ldp x15, x11, [x24, #-176]
    sub x16, x20, x15
    srshl v26.4s, v12.4s, v30.4s
    ldp x17, x20, [x26, #-80]
    add x15, x15, x13, lsl #1
    ext v27.16b, v2.16b, v26.16b, #12
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    mls v12.4s, v26.4s, v31.4s
    add v12.4s, v12.4s, v27.4s
    add x15, x15, x14, asr #28
    stp x28, x29, [x27, #304]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    add x21, x15, x16
    ldp x15, x13, [x24, #-160]
    add x10, x0, x10, asr #57
    srshl v2.4s, v13.4s, v30.4s
    ext v28.16b, v26.16b, v2.16b, #12
    sub x16, x17, x15
    mls v13.4s, v2.4s, v31.4s
    add v13.4s, v13.4s, v28.4s
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    str q12, [x23, #320]
    sub v24.4s, v10.4s, v8.4s
    add x0, x15, x16
    str q13, [x23, #336]
    ldp x15, x11, [x24, #-144]
    sub v25.4s, v11.4s, v9.4s
    sub x16, x20, x15
    ldp x17, x20, [x26, #-64]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    stp x28, x29, [x27, #320]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    add x21, x15, x16
    ldp x15, x13, [x24, #-128]
    add x10, x0, x10, asr #57
    srshl v26.4s, v14.4s, v30.4s
    ext v27.16b, v3.16b, v26.16b, #12
    sub x16, x17, x15
    mls v14.4s, v26.4s, v31.4s
    add v14.4s, v14.4s, v27.4s
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    srshl v3.4s, v15.4s, v30.4s
    add x0, x15, x16
    ext v28.16b, v26.16b, v3.16b, #12
    sub v26.4s, v14.4s, v12.4s
    ldp x15, x11, [x24, #-112]
    sub x16, x20, x15
    mls v15.4s, v3.4s, v31.4s
    add v15.4s, v15.4s, v28.4s
    sub v27.4s, v15.4s, v13.4s
    ldp x17, x20, [x26, #-48]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    str q14, [x23, #464]
    add x15, x15, x14, asr #28
    str q15, [x23, #480]
    stp x28, x29, [x27, #336]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    add x21, x15, x16
    ldp x15, x13, [x24, #-96]
    add x10, x0, x10, asr #57
    sub x16, x17, x15
    str q24, [x23, #1184]
    sub v24.4s, v26.4s, v24.4s
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    str q25, [x23, #1200]
    sub v25.4s, v27.4s, v25.4s
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x0, x15, x16
    ldp x15, x11, [x24, #-80]
    sub x16, x20, x15
    str q26, [x23, #1328]
    ldp x17, x20, [x26, #-32]
    str q27, [x23, #1344]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    str q24, [x23, #1760]
    sub v24.4s, v12.4s, v8.4s
    addp v8.4s, v8.4s, v16.4s
    stp x28, x29, [x27, #352]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    add x21, x15, x16
    ldp x15, x13, [x24, #-64]
    add x10, x0, x10, asr #57
    str q25, [x23, #1776]
    sub v25.4s, v13.4s, v9.4s
    addp v9.4s, v9.4s, v17.4s
    ldp q16, q17, [x2, #640]
    sub x16, x17, x15
    addp v12.4s, v12.4s, v20.4s
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    addp v13.4s, v13.4s, v21.4s
    ubfiz x16, x14, #29, #28
    str q24, [x23, #1472]
    sub v24.4s, v14.4s, v10.4s
    addp v10.4s, v10.4s, v18.4s
    add x15, x15, x12, asr #28
    str q25, [x23, #1488]
    sub v25.4s, v15.4s, v11.4s
    addp v11.4s, v11.4s, v19.4s
    ldp q18, q19, [x2, #784]
    add x0, x15, x16
    ldp x15, x11, [x24, #-48]
    sub x16, x20, x15
    addp v14.4s, v14.4s, v22.4s
    ldp x17, x20, [x26, #-16]
    add x15, x15, x13, lsl #1
    addp v15.4s, v15.4s, v23.4s
    sub x12, x16, x11
    str q24, [x23, #1616]
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    str q25, [x23, #1632]
    ldp q20, q21, [x2, #928]
    sub v24.4s, v10.4s, v8.4s
    stp x28, x29, [x27, #368]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    add x21, x15, x16
    ldp x15, x13, [x24, #-32]
    add x10, x0, x10, asr #57
    sub v25.4s, v11.4s, v9.4s
    str q8, [x25, #32]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    str q9, [x25, #48]
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    sub v26.4s, v14.4s, v12.4s
    add x15, x15, x12, asr #28
    sub v27.4s, v15.4s, v13.4s
    add x0, x15, x16
    ldp x15, x11, [x24, #-16]
    str q10, [x25, #176]
    sub x16, x20, x15
    ldp x17, x20, [x26, #0]
    str q11, [x25, #192]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    str q12, [x25, #320]
    stp x28, x29, [x27, #384]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    add x21, x15, x16
    ldp x15, x13, [x24, #0]
    add x10, x0, x10, asr #57
    str q13, [x25, #336]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ldr q22, [x2, #1072]
    ubfiz x16, x14, #29, #28
    str q14, [x25, #464]
    add x15, x15, x12, asr #28
    ldr q23, [x2, #1088]
    str q15, [x25, #480]
    add x0, x15, x16
    ldp x15, x11, [x24, #16]
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    str q24, [x25, #608]
    sub v24.4s, v12.4s, v8.4s
    add x15, x15, x14, asr #28
    str q25, [x25, #624]
    sub v25.4s, v13.4s, v9.4s
    stp x28, x29, [x27, #400]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    add x21, x15, x16
    add x10, x0, x10, asr #57
    add x0, x19, #1536
    str q26, [x25, #752]
    add x24, x23, #2, lsl #12
    str q27, [x25, #768]
    add x24, x24, #3440
    ldp x15, x13, [x24, #-256]
    add x26, x24, #1600
    ldp x17, x20, [x26, #-128]
    str q24, [x25, #896]
    sub v24.4s, v14.4s, v10.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    str q25, [x25, #912]
    sub v25.4s, v15.4s, v11.4s
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x4, x15, x16
    ldp x15, x11, [x24, #-240]
    sub x16, x20, x15
    str q24, [x25, #1040]
    ldp x17, x20, [x26, #-112]
    add x15, x15, x13, lsl #1
    stp x28, x29, [x27, #416]
    and x28, x10, #0x1ffffffffffffff
    add x10, x21, x10, asr #57
    and x29, x10, #0x1ffffffffffffff
    mov x21, #0
    str q25, [x25, #1056]
    ldp q24, q25, [x23, #640]
    sub v16.4s, v16.4s, v24.4s
    sub v17.4s, v17.4s, v25.4s
    ldp q24, q25, [x23, #784]
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    sub v18.4s, v18.4s, v24.4s
    add x5, x15, x16
    ldp x15, x13, [x24, #-224]
    sub v19.4s, v19.4s, v25.4s
    ldp q24, q25, [x23, #928]
    add x10, x4, x10, asr #57
    sub x10, x10, #1
    orr x22, x21, x10, lsl #24
    ubfx x21, x10, #40, #17
    srshl v26.4s, v16.4s, v30.4s
    ext v27.16b, v4.16b, v26.16b, #12
    mls v16.4s, v26.4s, v31.4s
    add v16.4s, v16.4s, v27.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    srshl v4.4s, v17.4s, v30.4s
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    stp x28, x29, [x27, #432]
    add x27, x25, #4016
    and x28, x10, #0x1ffffffffffffff
    add x28, x28, #1
    add x10, x5, x10, asr #57
    orr x21, x21, x10, lsl #17
    and x29, x10, #0x1ffffffffffffff
    ext v28.16b, v26.16b, v4.16b, #12
    add x15, x15, x12, asr #28
    mls v17.4s, v4.4s, v31.4s
    add v17.4s, v17.4s, v28.4s
    add x4, x15, x16
    ldp x15, x11, [x24, #-208]
    sub x16, x20, x15
    ldp x17, x20, [x26, #-96]
    str q16, [x23, #640]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    str q17, [x23, #656]
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    sub v20.4s, v20.4s, v24.4s
    add x5, x15, x16
    ldp x15, x13, [x24, #-192]
    sub v21.4s, v21.4s, v25.4s
    ldp q24, q25, [x1, #-512]
    ldp q8, q9, [x23, #64]
    srshl v26.4s, v18.4s, v30.4s
    ext v27.16b, v5.16b, v26.16b, #12
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    mls v18.4s, v26.4s, v31.4s
    add v18.4s, v18.4s, v27.4s
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    srshl v5.4s, v19.4s, v30.4s
    ext v28.16b, v26.16b, v5.16b, #12
    stp x22, x21, [x0, #0]
    ubfx x21, x10, #47, #10
    add x10, x4, x10, asr #57
    orr x22, x21, x10, lsl #10
    ubfx x21, x10, #54, #3
    add x4, x15, x16
    ldp x15, x11, [x24, #-176]
    sub x16, x20, x15
    ldp x17, x20, [x26, #-80]
    mls v19.4s, v5.4s, v31.4s
    add v19.4s, v19.4s, v28.4s
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    stp x28, x29, [x27, #-128]
    and x28, x10, #0x1ffffffffffffff
    add x10, x5, x10, asr #57
    bfi x21, x10, #3, #57
    and x29, x10, #0x1ffffffffffffff
    str q18, [x23, #784]
    add x5, x15, x16
    ldp x15, x13, [x24, #-160]
    str q19, [x23, #800]
    add x10, x4, x10, asr #57
    orr x21, x21, x10, lsl #60
    sub v22.4s, v22.4s, v24.4s
    sub v23.4s, v23.4s, v25.4s
    ldp q10, q11, [x23, #208]
    sub x16, x17, x15
    srshl v26.4s, v20.4s, v30.4s
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ext v27.16b, v6.16b, v26.16b, #12
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    mls v20.4s, v26.4s, v31.4s
    add v20.4s, v20.4s, v27.4s
    add x4, x15, x16
    ldp x15, x11, [x24, #-144]
    sub x16, x20, x15
    srshl v6.4s, v21.4s, v30.4s
    ldp x17, x20, [x26, #-64]
    add x15, x15, x13, lsl #1
    ext v28.16b, v26.16b, v6.16b, #12
    sub x12, x16, x11
    stp x28, x29, [x27, #-112]
    and x28, x10, #0x1ffffffffffffff
    ubfiz x16, x12, #29, #28
    mls v21.4s, v6.4s, v31.4s
    add v21.4s, v21.4s, v28.4s
    add x15, x15, x14, asr #28
    str q20, [x23, #928]
    sub v24.4s, v18.4s, v16.4s
    str q21, [x23, #944]
    sub v25.4s, v19.4s, v17.4s
    stp x22, x21, [x0, #16]
    ubfx x21, x10, #4, #53
    add x10, x5, x10, asr #57
    orr x22, x21, x10, lsl #53
    ubfx x21, x10, #11, #46
    and x29, x10, #0x1ffffffffffffff
    add x5, x15, x16
    ldp x15, x13, [x24, #-128]
    add x10, x4, x10, asr #57
    orr x21, x21, x10, lsl #46
    sub x16, x17, x15
    ldp q12, q13, [x23, #352]
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    srshl v26.4s, v22.4s, v30.4s
    add x4, x15, x16
    ldp x15, x11, [x24, #-112]
    ext v27.16b, v7.16b, v26.16b, #12
    sub x16, x20, x15
    ldp x17, x20, [x26, #-48]
    mls v22.4s, v26.4s, v31.4s
    add v22.4s, v22.4s, v27.4s
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    stp x28, x29, [x27, #-96]
    and x28, x10, #0x1ffffffffffffff
    ubfiz x16, x12, #29, #28
    srshl v7.4s, v23.4s, v30.4s
    add x15, x15, x14, asr #28
    ext v28.16b, v26.16b, v7.16b, #12
    sub v26.4s, v22.4s, v20.4s
    mls v23.4s, v7.4s, v31.4s
    add v23.4s, v23.4s, v28.4s
    sub v27.4s, v23.4s, v21.4s
    str q22, [x23, #1072]
    str q23, [x23, #1088]
    stp x22, x21, [x0, #32]
    ubfx x21, x10, #18, #39
    add x10, x5, x10, asr #57
    orr x22, x21, x10, lsl #39
    ubfx x21, x10, #25, #32
    and x29, x10, #0x1ffffffffffffff
    add x5, x15, x16
    ldp x15, x13, [x24, #-96]
    add x10, x4, x10, asr #57
    orr x21, x21, x10, lsl #32
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    ldp q14, q15, [x23, #496]
    str q24, [x23, #1936]
    sub v24.4s, v26.4s, v24.4s
    add x15, x15, x12, asr #28
    str q25, [x23, #1952]
    sub v25.4s, v27.4s, v25.4s
    add x4, x15, x16
    ldp x15, x11, [x24, #-80]
    sub x16, x20, x15
    ldp x17, x20, [x26, #-32]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    stp x28, x29, [x27, #-80]
    and x28, x10, #0x1ffffffffffffff
    str q26, [x23, #2080]
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    str q27, [x23, #2096]
    str q24, [x23, #2512]
    sub v24.4s, v20.4s, v16.4s
    str q25, [x23, #2528]
    sub v25.4s, v21.4s, v17.4s
    stp x22, x21, [x0, #48]
    ubfx x21, x10, #32, #25
    add x10, x5, x10, asr #57
    orr x22, x21, x10, lsl #25
    ubfx x21, x10, #39, #18
    and x29, x10, #0x1ffffffffffffff
    add x5, x15, x16
    ldp x15, x13, [x24, #-64]
    add x10, x4, x10, asr #57
    orr x21, x21, x10, lsl #18
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    str q24, [x23, #2224]
    sub v24.4s, v22.4s, v18.4s
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    str q25, [x23, #2240]
    sub v25.4s, v23.4s, v19.4s
    add x4, x15, x16
    ldp x15, x11, [x24, #-48]
    sub x16, x20, x15
    ldp x17, x20, [x26, #-16]
    add x15, x15, x13, lsl #1
    str q24, [x23, #2368]
    sub x12, x16, x11
    stp x28, x29, [x27, #-64]
    and x28, x10, #0x1ffffffffffffff
    ubfiz x16, x12, #29, #28
    str q25, [x23, #2384]
    ldp q24, q25, [x2, #64]
    sub v8.4s, v8.4s, v24.4s
    sub v9.4s, v9.4s, v25.4s
    ldp q24, q25, [x2, #208]
    add x15, x15, x14, asr #28
    sub v10.4s, v10.4s, v24.4s
    sub v11.4s, v11.4s, v25.4s
    ldp q24, q25, [x2, #352]
    srshl v26.4s, v8.4s, v30.4s
    ext v27.16b, v0.16b, v26.16b, #12
    stp x22, x21, [x0, #64]
    ubfx x21, x10, #46, #11
    add x10, x5, x10, asr #57
    orr x22, x21, x10, lsl #11
    ubfx x21, x10, #53, #4
    and x29, x10, #0x1ffffffffffffff
    add x5, x15, x16
    ldp x15, x13, [x24, #-32]
    add x10, x4, x10, asr #57
    bfi x21, x10, #4, #57
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    mls v8.4s, v26.4s, v31.4s
    add v8.4s, v8.4s, v27.4s
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    srshl v0.4s, v9.4s, v30.4s
    add x4, x15, x16
    ldp x15, x11, [x24, #-16]
    ext v28.16b, v26.16b, v0.16b, #12
    sub x16, x20, x15
    ldp x17, x20, [x26, #0]
    mls v9.4s, v0.4s, v31.4s
    add v9.4s, v9.4s, v28.4s
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    stp x28, x29, [x27, #-48]
    and x28, x10, #0x1ffffffffffffff
    add x10, x5, x10, asr #57
    orr x21, x21, x10, lsl #61
    and x29, x10, #0x1ffffffffffffff
    add x15, x15, x14, asr #28
    str q8, [x23, #64]
    add x5, x15, x16
    ldp x15, x13, [x24, #0]
    str q9, [x23, #80]
    sub v12.4s, v12.4s, v24.4s
    sub v13.4s, v13.4s, v25.4s
    ldp q24, q25, [x2, #496]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    srshl v26.4s, v10.4s, v30.4s
    sub x14, x16, x13
    ext v27.16b, v1.16b, v26.16b, #12
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    mls v10.4s, v26.4s, v31.4s
    add v10.4s, v10.4s, v27.4s
    stp x22, x21, [x0, #80]
    ubfx x21, x10, #3, #54
    add x10, x4, x10, asr #57
    orr x22, x21, x10, lsl #54
    ubfx x21, x10, #10, #47
    add x4, x15, x16
    ldp x15, x11, [x24, #16]
    sub x16, x20, x15
    srshl v1.4s, v11.4s, v30.4s
    ldp x17, x20, [x26, #16]
    add x15, x15, x13, lsl #1
    ext v28.16b, v26.16b, v1.16b, #12
    sub x12, x16, x11
    stp x28, x29, [x27, #-32]
    and x28, x10, #0x1ffffffffffffff
    add x10, x5, x10, asr #57
    orr x21, x21, x10, lsl #47
    and x29, x10, #0x1ffffffffffffff
    ubfiz x16, x12, #29, #28
    mls v11.4s, v1.4s, v31.4s
    add v11.4s, v11.4s, v28.4s
    add x15, x15, x14, asr #28
    add x5, x15, x16
    ldp x15, x13, [x24, #32]
    str q10, [x23, #208]
    str q11, [x23, #224]
    sub v14.4s, v14.4s, v24.4s
    sub v15.4s, v15.4s, v25.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    srshl v26.4s, v12.4s, v30.4s
    add x15, x15, x12, asr #28
    ext v27.16b, v2.16b, v26.16b, #12
    stp x22, x21, [x0, #96]
    ubfx x21, x10, #17, #40
    add x10, x4, x10, asr #57
    orr x22, x21, x10, lsl #40
    ubfx x21, x10, #24, #33
    add x4, x15, x16
    ldp x15, x11, [x24, #48]
    mls v12.4s, v26.4s, v31.4s
    add v12.4s, v12.4s, v27.4s
    sub x16, x20, x15
    ldp x17, x20, [x26, #32]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    stp x28, x29, [x27, #-16]
    and x28, x10, #0x1ffffffffffffff
    add x10, x5, x10, asr #57
    orr x21, x21, x10, lsl #33
    and x29, x10, #0x1ffffffffffffff
    srshl v2.4s, v13.4s, v30.4s
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    ext v28.16b, v26.16b, v2.16b, #12
    add x5, x15, x16
    mls v13.4s, v2.4s, v31.4s
    add v13.4s, v13.4s, v28.4s
    ldp x15, x13, [x24, #64]
    str q12, [x23, #352]
    sub v24.4s, v10.4s, v8.4s
    str q13, [x23, #368]
    sub v25.4s, v11.4s, v9.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    srshl v26.4s, v14.4s, v30.4s
    stp x22, x21, [x0, #112]
    ubfx x21, x10, #31, #26
    add x10, x4, x10, asr #57
    orr x22, x21, x10, lsl #26
    ubfx x21, x10, #38, #19
    add x4, x15, x16
    ldp x15, x11, [x24, #80]
    ext v27.16b, v3.16b, v26.16b, #12
    sub x16, x20, x15
    ldp x17, x20, [x26, #48]
    mls v14.4s, v26.4s, v31.4s
    add v14.4s, v14.4s, v27.4s
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    stp x28, x29, [x27, #0]
    and x28, x10, #0x1ffffffffffffff
    add x10, x5, x10, asr #57
    orr x21, x21, x10, lsl #19
    and x29, x10, #0x1ffffffffffffff
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    srshl v3.4s, v15.4s, v30.4s
    add x5, x15, x16
    ldp x15, x13, [x24, #96]
    ext v28.16b, v26.16b, v3.16b, #12
    sub v26.4s, v14.4s, v12.4s
    mls v15.4s, v3.4s, v31.4s
    add v15.4s, v15.4s, v28.4s
    sub v27.4s, v15.4s, v13.4s
    str q14, [x23, #496]
    sub x16, x17, x15
    str q15, [x23, #512]
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    str q24, [x23, #1216]
    sub v24.4s, v26.4s, v24.4s
    stp x22, x21, [x0, #128]
    ubfx x21, x10, #45, #12
    add x10, x4, x10, asr #57
    orr x22, x21, x10, lsl #12
    ubfx x21, x10, #52, #5
    add x4, x15, x16
    ldp x15, x11, [x24, #112]
    sub x16, x20, x15
    str q25, [x23, #1232]
    sub v25.4s, v27.4s, v25.4s
    ldp x17, x20, [x26, #64]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    stp x28, x29, [x27, #16]
    and x28, x10, #0x1ffffffffffffff
    add x10, x5, x10, asr #57
    bfi x21, x10, #5, #57
    and x29, x10, #0x1ffffffffffffff
    add x5, x15, x16
    str q26, [x23, #1360]
    ldp x15, x13, [x24, #128]
    add x10, x4, x10, asr #57
    str q27, [x23, #1376]
    orr x21, x21, x10, lsl #62
    str q24, [x23, #1792]
    sub v24.4s, v12.4s, v8.4s
    addp v8.4s, v8.4s, v16.4s
    str q25, [x23, #1808]
    sub v25.4s, v13.4s, v9.4s
    addp v9.4s, v9.4s, v17.4s
    ldp q16, q17, [x2, #672]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    addp v12.4s, v12.4s, v20.4s
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    addp v13.4s, v13.4s, v21.4s
    add x15, x15, x12, asr #28
    str q24, [x23, #1504]
    sub v24.4s, v14.4s, v10.4s
    addp v10.4s, v10.4s, v18.4s
    add x4, x15, x16
    str q25, [x23, #1520]
    sub v25.4s, v15.4s, v11.4s
    addp v11.4s, v11.4s, v19.4s
    ldp q18, q19, [x2, #816]
    ldp x15, x11, [x24, #144]
    sub x16, x20, x15
    ldp x17, x20, [x26, #80]
    addp v14.4s, v14.4s, v22.4s
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    addp v15.4s, v15.4s, v23.4s
    stp x28, x29, [x27, #32]
    and x28, x10, #0x1ffffffffffffff
    ubfiz x16, x12, #29, #28
    str q24, [x23, #1648]
    add x15, x15, x14, asr #28
    str q25, [x23, #1664]
    ldp q20, q21, [x2, #960]
    sub v24.4s, v10.4s, v8.4s
    sub v25.4s, v11.4s, v9.4s
    str q8, [x25, #64]
    str q9, [x25, #80]
    sub v26.4s, v14.4s, v12.4s
    stp x22, x21, [x0, #144]
    ubfx x21, x10, #2, #55
    add x10, x5, x10, asr #57
    orr x22, x21, x10, lsl #55
    ubfx x21, x10, #9, #48
    and x29, x10, #0x1ffffffffffffff
    add x5, x15, x16
    ldp x15, x13, [x24, #160]
    add x10, x4, x10, asr #57
    orr x21, x21, x10, lsl #48
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    sub v27.4s, v15.4s, v13.4s
    ubfiz x16, x14, #29, #28
    str q10, [x25, #208]
    add x15, x15, x12, asr #28
    str q11, [x25, #224]
    add x4, x15, x16
    ldp x15, x11, [x24, #176]
    sub x16, x20, x15
    ldp x17, x20, [x26, #96]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    stp x28, x29, [x27, #48]
    and x28, x10, #0x1ffffffffffffff
    str q12, [x25, #352]
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    str q13, [x25, #368]
    ldr q22, [x2, #1104]
    str q14, [x25, #496]
    ldr q23, [x2, #1120]
    str q15, [x25, #512]
    stp x22, x21, [x0, #160]
    ubfx x21, x10, #16, #41
    add x10, x5, x10, asr #57
    orr x22, x21, x10, lsl #41
    ubfx x21, x10, #23, #34
    and x29, x10, #0x1ffffffffffffff
    add x5, x15, x16
    ldp x15, x13, [x24, #192]
    add x10, x4, x10, asr #57
    orr x21, x21, x10, lsl #34
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    str q24, [x25, #640]
    sub v24.4s, v12.4s, v8.4s
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    str q25, [x25, #656]
    sub v25.4s, v13.4s, v9.4s
    add x4, x15, x16
    ldp x15, x11, [x24, #208]
    sub x16, x20, x15
    ldp x17, x20, [x26, #112]
    add x15, x15, x13, lsl #1
    str q26, [x25, #784]
    sub x12, x16, x11
    stp x28, x29, [x27, #64]
    and x28, x10, #0x1ffffffffffffff
    ubfiz x16, x12, #29, #28
    str q27, [x25, #800]
    add x15, x15, x14, asr #28
    str q24, [x25, #928]
    sub v24.4s, v14.4s, v10.4s
    str q25, [x25, #944]
    sub v25.4s, v15.4s, v11.4s
    stp x22, x21, [x0, #176]
    ubfx x21, x10, #30, #27
    add x10, x5, x10, asr #57
    orr x22, x21, x10, lsl #27
    ubfx x21, x10, #37, #20
    and x29, x10, #0x1ffffffffffffff
    add x5, x15, x16
    ldp x15, x13, [x24, #224]
    add x10, x4, x10, asr #57
    orr x21, x21, x10, lsl #20
    sub x16, x17, x15
    str q24, [x25, #1072]
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    str q25, [x25, #1088]
    ldp q24, q25, [x23, #672]
    sub v16.4s, v16.4s, v24.4s
    sub v17.4s, v17.4s, v25.4s
    ldp q24, q25, [x23, #816]
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    sub v18.4s, v18.4s, v24.4s
    add x4, x15, x16
    ldp x15, x11, [x24, #240]
    sub v19.4s, v19.4s, v25.4s
    ldp q24, q25, [x23, #960]
    sub x16, x20, x15
    ldp x17, x20, [x26, #128]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    stp x28, x29, [x27, #80]
    and x28, x10, #0x1ffffffffffffff
    ubfiz x16, x12, #29, #28
    srshl v26.4s, v16.4s, v30.4s
    add x15, x15, x14, asr #28
    ext v27.16b, v4.16b, v26.16b, #12
    mls v16.4s, v26.4s, v31.4s
    add v16.4s, v16.4s, v27.4s
    srshl v4.4s, v17.4s, v30.4s
    ext v28.16b, v26.16b, v4.16b, #12
    mls v17.4s, v4.4s, v31.4s
    add v17.4s, v17.4s, v28.4s
    stp x22, x21, [x0, #192]
    ubfx x21, x10, #44, #13
    add x10, x5, x10, asr #57
    orr x22, x21, x10, lsl #13
    ubfx x21, x10, #51, #6
    and x29, x10, #0x1ffffffffffffff
    add x5, x15, x16
    ldp x15, x13, [x24, #256]
    add x10, x4, x10, asr #57
    bfi x21, x10, #6, #57
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    str q16, [x23, #672]
    add x4, x15, x16
    str q17, [x23, #688]
    ldp x15, x11, [x24, #272]
    sub x16, x20, x15
    sub v20.4s, v20.4s, v24.4s
    ldp x17, x20, [x26, #144]
    add x15, x15, x13, lsl #1
    sub v21.4s, v21.4s, v25.4s
    ldp q24, q25, [x1, #-480]
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    stp x28, x29, [x27, #96]
    and x28, x10, #0x1ffffffffffffff
    add x10, x5, x10, asr #57
    orr x21, x21, x10, lsl #63
    and x29, x10, #0x1ffffffffffffff
    add x15, x15, x14, asr #28
    ldp q8, q9, [x23, #96]
    add x5, x15, x16
    ldp x15, x13, [x24, #288]
    srshl v26.4s, v18.4s, v30.4s
    ext v27.16b, v5.16b, v26.16b, #12
    mls v18.4s, v26.4s, v31.4s
    add v18.4s, v18.4s, v27.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    srshl v5.4s, v19.4s, v30.4s
    ext v28.16b, v26.16b, v5.16b, #12
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    mls v19.4s, v5.4s, v31.4s
    add v19.4s, v19.4s, v28.4s
    add x15, x15, x12, asr #28
    stp x22, x21, [x0, #208]
    ubfx x21, x10, #1, #56
    add x10, x4, x10, asr #57
    orr x22, x21, x10, lsl #56
    ubfx x21, x10, #8, #49
    add x4, x15, x16
    ldp x15, x11, [x24, #304]
    str q18, [x23, #816]
    sub x16, x20, x15
    str q19, [x23, #832]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    stp x28, x29, [x27, #112]
    and x28, x10, #0x1ffffffffffffff
    add x10, x5, x10, asr #57
    orr x21, x21, x10, lsl #49
    and x29, x10, #0x1ffffffffffffff
    add x15, x15, x14, asr #28
    add x5, x15, x16
    sub v22.4s, v22.4s, v24.4s
    sub v23.4s, v23.4s, v25.4s
    ldp q10, q11, [x23, #240]
    srshl v26.4s, v20.4s, v30.4s
    ext v27.16b, v6.16b, v26.16b, #12
    add x24, x23, #2, lsl #12
    add x24, x24, #4016
    mls v20.4s, v26.4s, v31.4s
    add v20.4s, v20.4s, v27.4s
    ldp x15, x13, [x24, #-256]
    add x26, x24, #1312
    ldp x17, x20, [x26, #-128]
    srshl v6.4s, v21.4s, v30.4s
    sub x16, x17, x15
    ext v28.16b, v26.16b, v6.16b, #12
    add x15, x15, x11, lsl #1
    mls v21.4s, v6.4s, v31.4s
    add v21.4s, v21.4s, v28.4s
    sub x14, x16, x13
    stp x22, x21, [x0, #224]
    ubfx x21, x10, #15, #42
    add x10, x4, x10, asr #57
    orr x22, x21, x10, lsl #42
    ubfx x21, x10, #22, #35
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x4, x15, x16
    ldp x15, x11, [x24, #-240]
    sub x16, x20, x15
    stp x28, x29, [x27, #128]
    and x28, x10, #0x1ffffffffffffff
    add x10, x5, x10, asr #57
    orr x21, x21, x10, lsl #35
    and x29, x10, #0x1ffffffffffffff
    str q21, [x23, #976]
    ldp x17, x20, [x26, #-112]
    sub v24.4s, v18.4s, v16.4s
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    sub v25.4s, v19.4s, v17.4s
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x5, x15, x16
    ldp x15, x13, [x24, #-224]
    ldp q12, q13, [x23, #384]
    srshl v26.4s, v22.4s, v30.4s
    ext v27.16b, v7.16b, v26.16b, #12
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    mls v22.4s, v26.4s, v31.4s
    add v22.4s, v22.4s, v27.4s
    str q20, [x23, #960]
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    srshl v7.4s, v23.4s, v30.4s
    add x15, x15, x12, asr #28
    stp x22, x21, [x0, #240]
    ubfx x21, x10, #29, #28
    add x10, x4, x10, asr #57
    orr x22, x21, x10, lsl #28
    ubfx x21, x10, #36, #21
    ext v28.16b, v26.16b, v7.16b, #12
    sub v26.4s, v22.4s, v20.4s
    add x4, x15, x16
    ldp x15, x11, [x24, #-208]
    mls v23.4s, v7.4s, v31.4s
    add v23.4s, v23.4s, v28.4s
    sub v27.4s, v23.4s, v21.4s
    sub x16, x20, x15
    stp x28, x29, [x27, #144]
    and x28, x10, #0x1ffffffffffffff
    add x10, x5, x10, asr #57
    orr x21, x21, x10, lsl #21
    and x29, x10, #0x1ffffffffffffff
    ldp x17, x20, [x26, #-96]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    str q22, [x23, #1104]
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x5, x15, x16
    ldp x15, x13, [x24, #-192]
    ldp q14, q15, [x23, #528]
    str q24, [x23, #1968]
    sub v24.4s, v26.4s, v24.4s
    str q23, [x23, #1120]
    str q25, [x23, #1984]
    sub v25.4s, v27.4s, v25.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    str q26, [x23, #2112]
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    str q27, [x23, #2128]
    stp x22, x21, [x0, #256]
    ubfx x21, x10, #43, #14
    add x10, x4, x10, asr #57
    orr x22, x21, x10, lsl #14
    ubfx x21, x10, #50, #7
    add x4, x15, x16
    ldp x15, x11, [x24, #-176]
    sub x16, x20, x15
    ldp x17, x20, [x26, #-80]
    add x15, x15, x13, lsl #1
    str q24, [x23, #2544]
    sub v24.4s, v20.4s, v16.4s
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    stp x28, x29, [x27, #160]
    and x28, x10, #0x1ffffffffffffff
    add x10, x5, x10, asr #57
    orr x21, x21, x10, lsl #7
    and x29, x10, #0x1ffffffffffffff
    str q25, [x23, #2560]
    sub v25.4s, v21.4s, v17.4s
    add x15, x15, x14, asr #28
    add x5, x15, x16
    ldp x15, x13, [x24, #-160]
    add x10, x4, x10, asr #57
    str q24, [x23, #2256]
    sub v24.4s, v22.4s, v18.4s
    str q25, [x23, #2272]
    sub v25.4s, v23.4s, v19.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    str q24, [x23, #2400]
    add x15, x15, x12, asr #28
    str q25, [x23, #2416]
    ldp q24, q25, [x2, #96]
    sub v8.4s, v8.4s, v24.4s
    sub v9.4s, v9.4s, v25.4s
    ldp q24, q25, [x2, #240]
    add x4, x15, x16
    ldp x15, x11, [x24, #-144]
    sub v10.4s, v10.4s, v24.4s
    sub x16, x20, x15
    ldp x17, x20, [x26, #-64]
    sub v11.4s, v11.4s, v25.4s
    ldp q24, q25, [x2, #384]
    add x15, x15, x13, lsl #1
    stp x22, x21, [x0, #272]
    and x21, x10, #0x1ffffffffffffff
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    stp x28, x29, [x27, #176]
    and x28, x10, #0x1ffffffffffffff
    add x10, x5, x10, asr #57
    orr x22, x21, x10, lsl #57
    ubfx x21, x10, #7, #50
    and x29, x10, #0x1ffffffffffffff
    add x5, x15, x16
    ldp x15, x13, [x24, #-128]
    srshl v26.4s, v8.4s, v30.4s
    add x10, x4, x10, asr #57
    orr x21, x21, x10, lsl #50
    ext v27.16b, v0.16b, v26.16b, #12
    mls v8.4s, v26.4s, v31.4s
    add v8.4s, v8.4s, v27.4s
    srshl v0.4s, v9.4s, v30.4s
    sub x16, x17, x15
    ext v28.16b, v26.16b, v0.16b, #12
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    mls v9.4s, v0.4s, v31.4s
    add v9.4s, v9.4s, v28.4s
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x4, x15, x16
    str q8, [x23, #96]
    ldp x15, x11, [x24, #-112]
    sub x16, x20, x15
    str q9, [x23, #112]
    ldp x17, x20, [x26, #-48]
    add x15, x15, x13, lsl #1
    sub v12.4s, v12.4s, v24.4s
    sub x12, x16, x11
    stp x28, x29, [x27, #192]
    and x28, x10, #0x1ffffffffffffff
    ubfiz x16, x12, #29, #28
    sub v13.4s, v13.4s, v25.4s
    ldp q24, q25, [x2, #528]
    add x15, x15, x14, asr #28
    srshl v26.4s, v10.4s, v30.4s
    ext v27.16b, v1.16b, v26.16b, #12
    mls v10.4s, v26.4s, v31.4s
    add v10.4s, v10.4s, v27.4s
    stp x22, x21, [x0, #288]
    ubfx x21, x10, #14, #43
    add x10, x5, x10, asr #57
    orr x22, x21, x10, lsl #43
    ubfx x21, x10, #21, #36
    and x29, x10, #0x1ffffffffffffff
    add x5, x15, x16
    ldp x15, x13, [x24, #-96]
    add x10, x4, x10, asr #57
    orr x21, x21, x10, lsl #36
    sub x16, x17, x15
    srshl v1.4s, v11.4s, v30.4s
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ext v28.16b, v26.16b, v1.16b, #12
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    mls v11.4s, v1.4s, v31.4s
    add v11.4s, v11.4s, v28.4s
    add x4, x15, x16
    ldp x15, x11, [x24, #-80]
    sub x16, x20, x15
    str q10, [x23, #240]
    ldp x17, x20, [x26, #-32]
    add x15, x15, x13, lsl #1
    str q11, [x23, #256]
    sub x12, x16, x11
    stp x28, x29, [x27, #208]
    and x28, x10, #0x1ffffffffffffff
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    sub v14.4s, v14.4s, v24.4s
    sub v15.4s, v15.4s, v25.4s
    srshl v26.4s, v12.4s, v30.4s
    ext v27.16b, v2.16b, v26.16b, #12
    mls v12.4s, v26.4s, v31.4s
    add v12.4s, v12.4s, v27.4s
    stp x22, x21, [x0, #304]
    ubfx x21, x10, #28, #29
    add x10, x5, x10, asr #57
    orr x22, x21, x10, lsl #29
    ubfx x21, x10, #35, #22
    and x29, x10, #0x1ffffffffffffff
    add x5, x15, x16
    ldp x15, x13, [x24, #-64]
    add x10, x4, x10, asr #57
    orr x21, x21, x10, lsl #22
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    srshl v2.4s, v13.4s, v30.4s
    add x15, x15, x12, asr #28
    ext v28.16b, v26.16b, v2.16b, #12
    add x4, x15, x16
    ldp x15, x11, [x24, #-48]
    mls v13.4s, v2.4s, v31.4s
    add v13.4s, v13.4s, v28.4s
    sub x16, x20, x15
    ldp x17, x20, [x26, #-16]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    sub v24.4s, v10.4s, v8.4s
    stp x28, x29, [x27, #224]
    and x28, x10, #0x1ffffffffffffff
    str q12, [x23, #384]
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    sub v25.4s, v11.4s, v9.4s
    str q13, [x23, #400]
    srshl v26.4s, v14.4s, v30.4s
    ext v27.16b, v3.16b, v26.16b, #12
    stp x22, x21, [x0, #320]
    ubfx x21, x10, #42, #15
    add x10, x5, x10, asr #57
    orr x22, x21, x10, lsl #15
    ubfx x21, x10, #49, #8
    and x29, x10, #0x1ffffffffffffff
    add x5, x15, x16
    ldp x15, x13, [x24, #-32]
    add x10, x4, x10, asr #57
    orr x21, x21, x10, lsl #8
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    mls v14.4s, v26.4s, v31.4s
    add v14.4s, v14.4s, v27.4s
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x4, x15, x16
    srshl v3.4s, v15.4s, v30.4s
    ldp x15, x11, [x24, #-16]
    sub x16, x20, x15
    ext v28.16b, v26.16b, v3.16b, #12
    sub v26.4s, v14.4s, v12.4s
    ldp x17, x20, [x26, #0]
    add x15, x15, x13, lsl #1
    mls v15.4s, v3.4s, v31.4s
    add v15.4s, v15.4s, v28.4s
    sub v27.4s, v15.4s, v13.4s
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    stp x28, x29, [x27, #240]
    and x28, x10, #0x1ffffffffffffff
    add x15, x15, x14, asr #28
    str q14, [x23, #528]
    str q15, [x23, #544]
    str q24, [x23, #1248]
    sub v24.4s, v26.4s, v24.4s
    str q25, [x23, #1264]
    sub v25.4s, v27.4s, v25.4s
    stp x22, x21, [x0, #336]
    ubfx x21, x10, #56, #1
    add x10, x5, x10, asr #57
    bfi x21, x10, #1, #57
    and x29, x10, #0x1ffffffffffffff
    add x5, x15, x16
    ldp x15, x13, [x24, #0]
    add x10, x4, x10, asr #57
    orr x22, x21, x10, lsl #58
    ubfx x21, x10, #6, #51
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    str q26, [x23, #1392]
    add x4, x15, x16
    ldp x15, x11, [x24, #16]
    str q27, [x23, #1408]
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    stp x28, x29, [x27, #256]
    and x28, x10, #0x1ffffffffffffff
    add x10, x5, x10, asr #57
    orr x21, x21, x10, lsl #51
    and x29, x10, #0x1ffffffffffffff
    add x15, x15, x14, asr #28
    add x5, x15, x16
    str q24, [x23, #1824]
    sub v24.4s, v12.4s, v8.4s
    addp v8.4s, v8.4s, v16.4s
    ldr q16, [x23, #128]
    str q25, [x23, #1840]
    sub v25.4s, v13.4s, v9.4s
    addp v9.4s, v9.4s, v17.4s
    ldr q17, [x23, #272]
    addp v12.4s, v12.4s, v20.4s
    addp v13.4s, v13.4s, v21.4s
    add x24, x23, #1, lsl #12
    str q24, [x23, #1536]
    sub v24.4s, v14.4s, v10.4s
    addp v10.4s, v10.4s, v18.4s
    ldr q18, [x23, #416]
    add x24, x24, #2432
    ldp x15, x13, [x24, #-256]
    str q25, [x23, #1552]
    sub v25.4s, v15.4s, v11.4s
    addp v11.4s, v11.4s, v19.4s
    add x26, x24, #288
    ldr q19, [x23, #560]
    ldp x17, x20, [x26, #-128]
    addp v14.4s, v14.4s, v22.4s
    addp v15.4s, v15.4s, v23.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    str q24, [x23, #1680]
    sub x14, x16, x13
    stp x22, x21, [x0, #352]
    ubfx x21, x10, #13, #44
    add x10, x4, x10, asr #57
    orr x22, x21, x10, lsl #44
    ubfx x21, x10, #20, #37
    str q25, [x23, #1696]
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    sub v24.4s, v10.4s, v8.4s
    add x4, x15, x16
    ldp x15, x11, [x24, #-240]
    sub v25.4s, v11.4s, v9.4s
    sub x16, x20, x15
    stp x28, x29, [x27, #272]
    and x28, x10, #0x1ffffffffffffff
    add x10, x5, x10, asr #57
    orr x21, x21, x10, lsl #37
    and x29, x10, #0x1ffffffffffffff
    ldp x17, x20, [x26, #-112]
    str q8, [x25, #96]
    add x15, x15, x13, lsl #1
    str q9, [x25, #112]
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    sub v26.4s, v14.4s, v12.4s
    add x5, x15, x16
    ldp x15, x13, [x24, #-224]
    sub v27.4s, v15.4s, v13.4s
    str q10, [x25, #240]
    str q11, [x25, #256]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    str q12, [x25, #384]
    str q13, [x25, #400]
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    stp x22, x21, [x0, #368]
    ubfx x21, x10, #27, #30
    add x10, x4, x10, asr #57
    orr x22, x21, x10, lsl #30
    ubfx x21, x10, #34, #23
    add x4, x15, x16
    ldp x15, x11, [x24, #-208]
    str q14, [x25, #528]
    sub x16, x20, x15
    stp x28, x29, [x27, #288]
    and x28, x10, #0x1ffffffffffffff
    add x10, x5, x10, asr #57
    orr x21, x21, x10, lsl #23
    and x29, x10, #0x1ffffffffffffff
    ldp x17, x20, [x26, #-96]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    str q15, [x25, #544]
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x5, x15, x16
    ldp x15, x13, [x24, #-192]
    str q24, [x25, #672]
    sub v24.4s, v12.4s, v8.4s
    str q25, [x25, #688]
    sub v25.4s, v13.4s, v9.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    stp x22, x21, [x0, #384]
    ubfx x21, x10, #41, #16
    add x10, x4, x10, asr #57
    orr x22, x21, x10, lsl #16
    ubfx x21, x10, #48, #9
    add x4, x15, x16
    str q24, [x25, #960]
    sub v24.4s, v14.4s, v10.4s
    ldp x15, x11, [x24, #-176]
    sub x16, x20, x15
    str q25, [x25, #976]
    sub v25.4s, v15.4s, v11.4s
    ldp x17, x20, [x26, #-80]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    stp x28, x29, [x27, #304]
    and x28, x10, #0x1ffffffffffffff
    add x10, x5, x10, asr #57
    orr x21, x21, x10, lsl #9
    and x29, x10, #0x1ffffffffffffff
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x5, x15, x16
    str q24, [x25, #1104]
    ldr q24, [x2, #128]
    sub v16.4s, v16.4s, v24.4s
    ldr q24, [x2, #272]
    sub v17.4s, v17.4s, v24.4s
    ldr q24, [x2, #416]
    ldp x15, x13, [x24, #-160]
    str q25, [x25, #1120]
    str q26, [x25, #816]
    str q27, [x25, #832]
    sub v18.4s, v18.4s, v24.4s
    ldr q24, [x2, #560]
    sub x16, x17, x15
    srshl v8.4s, v16.4s, v30.4s
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ext v25.16b, v0.16b, v8.16b, #12
    add v0.4s, v16.4s, v25.4s
    ldr q16, [x2, #704]
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    mls v0.4s, v8.4s, v31.4s
    stp x22, x21, [x0, #400]
    ubfx x21, x10, #55, #2
    add x10, x4, x10, asr #57
    bfi x21, x10, #2, #57
    add x4, x15, x16
    ldp x15, x11, [x24, #-144]
    sub x16, x20, x15
    ldp x17, x20, [x26, #-64]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    stp x28, x29, [x27, #320]
    and x28, x10, #0x1ffffffffffffff
    add x10, x5, x10, asr #57
    orr x22, x21, x10, lsl #59
    ubfx x21, x10, #5, #52
    and x29, x10, #0x1ffffffffffffff
    add x5, x15, x16
    ldp x15, x13, [x24, #-128]
    sub v19.4s, v19.4s, v24.4s
    add x10, x4, x10, asr #57
    str q0, [x23, #128]
    srshl v9.4s, v17.4s, v30.4s
    orr x21, x21, x10, lsl #52
    ext v25.16b, v1.16b, v9.16b, #12
    add v1.4s, v17.4s, v25.4s
    ldr q17, [x2, #848]
    mls v1.4s, v9.4s, v31.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    sub v21.4s, v1.4s, v0.4s
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x4, x15, x16
    ldp x15, x11, [x24, #-112]
    str q1, [x23, #272]
    srshl v10.4s, v18.4s, v30.4s
    sub x16, x20, x15
    ldp x17, x20, [x26, #-48]
    ext v25.16b, v2.16b, v10.16b, #12
    add v2.4s, v18.4s, v25.4s
    ldr q18, [x2, #992]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    stp x28, x29, [x27, #336]
    and x28, x10, #0x1ffffffffffffff
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    mls v2.4s, v10.4s, v31.4s
    sub v23.4s, v2.4s, v0.4s
    srshl v11.4s, v19.4s, v29.4s
    stp x22, x21, [x0, #416]
    ubfx x21, x10, #12, #45
    add x10, x5, x10, asr #57
    orr x22, x21, x10, lsl #45
    ubfx x21, x10, #19, #38
    and x29, x10, #0x1ffffffffffffff
    add x5, x15, x16
    ldp x15, x13, [x24, #-96]
    add x10, x4, x10, asr #57
    orr x21, x21, x10, lsl #38
    sub x16, x17, x15
    ext v25.16b, v3.16b, v11.16b, #12
    add v3.4s, v19.4s, v25.4s
    ldr q19, [x2, #1136]
    add x15, x15, x11, lsl #1
    str q2, [x23, #416]
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    mls v3.4s, v11.4s, v31.4s
    sub v22.4s, v3.4s, v2.4s
    sub v24.4s, v3.4s, v1.4s
    sub v25.4s, v22.4s, v21.4s
    add x4, x15, x16
    ldp x15, x11, [x24, #-80]
    sub x16, x20, x15
    ldp x17, x20, [x26, #-32]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    stp x28, x29, [x27, #352]
    and x28, x10, #0x1ffffffffffffff
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    str q3, [x23, #560]
    str q24, [x23, #1712]
    ldr q24, [x23, #704]
    sub v16.4s, v16.4s, v24.4s
    ldr q24, [x23, #848]
    sub v17.4s, v17.4s, v24.4s
    ldr q24, [x23, #992]
    str q21, [x23, #1280]
    stp x22, x21, [x0, #432]
    ubfx x21, x10, #26, #31
    add x10, x5, x10, asr #57
    orr x22, x21, x10, lsl #31
    ubfx x21, x10, #33, #24
    and x29, x10, #0x1ffffffffffffff
    add x5, x15, x16
    ldp x15, x13, [x24, #-64]
    add x10, x4, x10, asr #57
    orr x21, x21, x10, lsl #24
    sub x16, x17, x15
    str q25, [x23, #1856]
    add x15, x15, x11, lsl #1
    str q22, [x23, #1424]
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x4, x15, x16
    ldp x15, x11, [x24, #-48]
    sub x16, x20, x15
    srshl v12.4s, v16.4s, v30.4s
    add x15, x15, x13, lsl #1
    ldp x17, x20, [x26, #-16]
    ext v25.16b, v4.16b, v12.16b, #12
    add v16.4s, v16.4s, v25.4s
    sub x12, x16, x11
    stp x28, x29, [x27, #368]
    and x28, x10, #0x1ffffffffffffff
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    str q23, [x23, #1568]
    sub v18.4s, v18.4s, v24.4s
    ldr q24, [x23, #1136]
    mls v16.4s, v12.4s, v31.4s
    addp v0.4s, v0.4s, v16.4s
    stp x22, x21, [x0, #448]
    ubfx x21, x10, #40, #17
    add x10, x5, x10, asr #57
    orr x22, x21, x10, lsl #17
    ubfx x21, x10, #47, #10
    and x29, x10, #0x1ffffffffffffff
    add x5, x15, x16
    ldp x15, x13, [x24, #-32]
    add x10, x4, x10, asr #57
    orr x21, x21, x10, lsl #10
    sub x16, x17, x15
    srshl v13.4s, v17.4s, v30.4s
    add x15, x15, x11, lsl #1
    ext v25.16b, v5.16b, v13.16b, #12
    add v17.4s, v17.4s, v25.4s
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    sub v19.4s, v19.4s, v24.4s
    add x4, x15, x16
    str q16, [x23, #704]
    ldp x15, x11, [x24, #-16]
    str q0, [x25, #128]
    mls v17.4s, v13.4s, v31.4s
    addp v1.4s, v1.4s, v17.4s
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    ldp x17, x20, [x26, #0]
    sub x12, x16, x11
    stp x28, x29, [x27, #384]
    and x28, x10, #0x1ffffffffffffff
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    srshl v14.4s, v18.4s, v30.4s
    ext v25.16b, v6.16b, v14.16b, #12
    add v18.4s, v18.4s, v25.4s
    str q17, [x23, #848]
    sub v21.4s, v17.4s, v16.4s
    stp x22, x21, [x0, #464]
    ubfx x21, x10, #54, #3
    add x10, x5, x10, asr #57
    bfi x21, x10, #3, #57
    and x29, x10, #0x1ffffffffffffff
    add x5, x15, x16
    ldp x15, x13, [x24, #0]
    add x10, x4, x10, asr #57
    orr x22, x21, x10, lsl #60
    ubfx x21, x10, #4, #53
    str q1, [x25, #272]
    mls v18.4s, v14.4s, v31.4s
    addp v2.4s, v2.4s, v18.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    srshl v15.4s, v19.4s, v29.4s
    add x4, x15, x16
    sub v23.4s, v18.4s, v16.4s
    stp x28, x29, [x27, #400]
    and x28, x10, #0x1ffffffffffffff
    add x10, x5, x10, asr #57
    orr x21, x21, x10, lsl #53
    and x29, x10, #0x1ffffffffffffff
    ext v25.16b, v7.16b, v15.16b, #12
    add v19.4s, v19.4s, v25.4s
    lsl x15, x13, #1
    add x15, x15, x14, asr #28
    str q18, [x23, #992]
    str q2, [x25, #416]
    mls v19.4s, v15.4s, v31.4s
    addp v3.4s, v3.4s, v19.4s
    sub v22.4s, v19.4s, v18.4s
    sub v25.4s, v22.4s, v21.4s
    sub v24.4s, v19.4s, v17.4s
    str q19, [x23, #1136]
    stp x22, x21, [x0, #480]
    ubfx x21, x10, #11, #46
    add x10, x4, x10, asr #57
    orr x22, x21, x10, lsl #46
    ubfx x21, x10, #18, #39
    str q3, [x25, #560]
    str q21, [x23, #2000]
    sub v21.4s, v1.4s, v0.4s
    stp x28, x29, [x27, #416]
    and x28, x10, #0x1ffffffffffffff
    add x10, x15, x10, asr #57
    orr x21, x21, x10, lsl #39
    str q21, [x25, #704]
    sub v21.4s, v3.4s, v2.4s
    str q21, [x25, #848]
    sub v21.4s, v2.4s, v0.4s
    str q22, [x23, #2144]
    str q23, [x23, #2288]
    str q24, [x23, #2432]
    str q25, [x23, #2576]
    str q21, [x25, #992]
    sub v21.4s, v3.4s, v1.4s
    stp x22, x21, [x0, #496]
    stp x28, x10, [x27, #432]
    str q21, [x25, #1136]
    ret
.p2align 5
.Lwk_compute_q:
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
    add x25, sp, #3, lsl #12
    add x25, x25, #1440
    add x0, x0, #1376
    add x1, sp, #2640
    sub x2, x25, #1152
    bl .Lwk_project_w
    ldp x23, x30, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #48
    ret
.p2align 5
.Lwk_project_w:
    sub x3, x1, #864
    ldp q0, q1, [x1, #-864]
    ldp q9, q10, [x1, #-144]
    ldp q2, q3, [x1, #-832]
    ldp q11, q12, [x1, #-112]
    ldp q4, q5, [x1, #-800]
    ldp q13, q14, [x1, #-80]
    ldp q6, q7, [x1, #-768]
    ldp q15, q16, [x1, #-48]
    ldr q8, [x3, #128]
    ldur q17, [x1, #-16]
    addp v18.4s, v0.4s, v9.4s
    addp v19.4s, v1.4s, v10.4s
    stp q18, q19, [x2, #0]
    addp v20.4s, v2.4s, v11.4s
    addp v21.4s, v3.4s, v12.4s
    stp q20, q21, [x2, #32]
    addp v22.4s, v4.4s, v13.4s
    addp v23.4s, v5.4s, v14.4s
    stp q22, q23, [x2, #64]
    addp v24.4s, v6.4s, v15.4s
    addp v25.4s, v7.4s, v16.4s
    stp q24, q25, [x2, #96]
    addp v26.4s, v8.4s, v17.4s
    str q26, [x2, #128]
    sub x3, x0, #1488
    ldr q18, [x1, #0]
    ldp w4, w5, [x2, #0]
    ldr q19, [x1, #288]
    ldr q20, [x1, #848]
    ldr q21, [x1, #1136]
    ldr q23, [x1, #1696]
    ldr q24, [x1, #1984]
    ldr q28, [x1, #2544]
    ldp w6, w7, [x2, #16]
    ldr q29, [x1, #2832]
    ldr q22, [x1, #3392]
    ldp x26, x27, [x3, #352]
    ldr q25, [x1, #3680]
    ldr q26, [x1, #4240]
    add v19.2d, v19.2d, v20.2d
    ldr q27, [x1, #4528]
    sub v20.2d, v19.2d, v23.2d
    ldr q30, [x1, #5088]
    ldp w8, w9, [x2, #32]
    ldr q31, [x1, #5376]
    sub v23.2d, v19.2d, v24.2d
    ldp x28, x29, [x3, #-352]
    add x26, x26, x28
    add v21.2d, v21.2d, v28.2d
    add v28.2d, v20.2d, v18.2d
    ldr q19, [x1, #5936]
    ldr q24, [x1, #6224]
    add v18.2d, v18.2d, v21.2d
    ldp w10, w11, [x2, #48]
    add v29.2d, v29.2d, v22.2d
    add x27, x27, x29
    add v22.2d, v25.2d, v21.2d
    sub v21.2d, v29.2d, v26.2d
    ldp w23, w24, [x2, #8]
    sub v26.2d, v29.2d, v27.2d
    ldp w12, w13, [x2, #64]
    add v29.2d, v26.2d, v25.2d
    smsubl x28, w4, w23, x26
    ldr q27, [x0, #4896]
    add v25.2d, v28.2d, v27.2d
    str q25, [x0, #288]
    ldp w14, w15, [x2, #80]
    sub v30.2d, v18.2d, v30.2d
    ldr q25, [x1, #320]
    ldp w16, w17, [x2, #96]
    ldr q27, [x1, #880]
    add v18.2d, v23.2d, v30.2d
    add v31.2d, v31.2d, v19.2d
    smsubl x29, w5, w23, x27
    ldr q28, [x1, #1168]
    ldp w19, w20, [x2, #112]
    sub v22.2d, v22.2d, v24.2d
    ldr q19, [x1, #1728]
    add v20.2d, v20.2d, v30.2d
    add v30.2d, v21.2d, v22.2d
    str q29, [x0, #1728]
    ldr q24, [x1, #2016]
    add v26.2d, v26.2d, v22.2d
    ldp w21, w22, [x2, #128]
    smsubl x26, w22, w24, x26
    ldr q29, [x1, #32]
    add v20.2d, v20.2d, v21.2d
    smsubl x29, w4, w24, x29
    ldr q22, [x1, #2576]
    ldp w23, w24, [x2, #24]
    smsubl x26, w21, w23, x26
    ldr q21, [x1, #2864]
    add v23.2d, v26.2d, v23.2d
    ldr q26, [x0, #5184]
    add v18.2d, v18.2d, v26.2d
    str q18, [x0, #576]
    sub v26.2d, v20.2d, v31.2d
    ldr q18, [x1, #3424]
    smsubl x27, w22, w23, x27
    sub v23.2d, v23.2d, v31.2d
    smsubl x26, w20, w24, x26
    ldr q20, [x1, #3712]
    add v31.2d, v25.2d, v27.2d
    smsubl x27, w21, w24, x27
    str q30, [x0, #1440]
    ldp w23, w24, [x2, #40]
    sub v30.2d, v31.2d, v19.2d
    ldr q25, [x1, #4272]
    ldr q27, [x1, #4560]
    sub v19.2d, v31.2d, v24.2d
    smsubl x26, w19, w23, x26
    smlal v26.2d, v0.2s, v9.2s
    add v31.2d, v30.2d, v29.2d
    smsubl x27, w20, w23, x27
    add v28.2d, v28.2d, v22.2d
    smlal2 v23.2d, v0.4s, v17.4s
    ldr q24, [x1, #5120]
    add v29.2d, v29.2d, v28.2d
    smsubl x26, w17, w24, x26
    smlal v23.2d, v1.2s, v17.2s
    ldr q22, [x1, #5408]
    add v21.2d, v21.2d, v18.2d
    smlal2 v23.2d, v1.4s, v16.4s
    smsubl x27, w19, w24, x27
    ldp w23, w24, [x2, #56]
    add v28.2d, v20.2d, v28.2d
    ldr q18, [x1, #5968]
    smlal v23.2d, v2.2s, v16.2s
    smsubl x26, w16, w23, x26
    smsubl x27, w17, w23, x27
    smlal2 v23.2d, v2.4s, v15.4s
    sub v25.2d, v21.2d, v25.2d
    sub v21.2d, v21.2d, v27.2d
    ldr q27, [x0, #4928]
    add v31.2d, v31.2d, v27.2d
    str q31, [x0, #320]
    ldr q31, [x1, #6256]
    smsubl x26, w15, w24, x26
    smlal v23.2d, v3.2s, v15.2s
    add v27.2d, v21.2d, v20.2d
    smlal2 v23.2d, v3.4s, v14.4s
    smsubl x27, w16, w24, x27
    sub v20.2d, v29.2d, v24.2d
    add v29.2d, v19.2d, v20.2d
    smlal v23.2d, v4.2s, v14.2s
    ldp w23, w24, [x2, #72]
    ldr q24, [x1, #560]
    add v22.2d, v22.2d, v18.2d
    smlal2 v23.2d, v4.4s, v13.4s
    smlal v23.2d, v5.2s, v13.2s
    str q27, [x0, #1760]
    ldr q18, [x1, #704]
    sub v28.2d, v28.2d, v31.2d
    smlal2 v23.2d, v5.4s, v12.4s
    smsubl x26, w14, w23, x26
    ldr q27, [x1, #1408]
    smlal v23.2d, v6.2s, v12.2s
    add v30.2d, v30.2d, v20.2d
    ldr q31, [x1, #1552]
    add v20.2d, v25.2d, v28.2d
    smsubl x27, w15, w23, x27
    smlal2 v23.2d, v6.4s, v11.4s
    smsubl x26, w13, w24, x26
    add v21.2d, v21.2d, v28.2d
    ldr q28, [x0, #5216]
    add v29.2d, v29.2d, v28.2d
    str q29, [x0, #608]
    smsubl x27, w14, w24, x27
    smlal v23.2d, v7.2s, v11.2s
    ldr q29, [x1, #2256]
    add v30.2d, v30.2d, v25.2d
    ldr q28, [x1, #2400]
    ldp w23, w24, [x2, #88]
    smlal2 v23.2d, v7.4s, v10.4s
    add v21.2d, v21.2d, v19.2d
    ldr q25, [x1, #3104]
    smsubl x26, w12, w23, x26
    sub v30.2d, v30.2d, v22.2d
    ldr q19, [x1, #3248]
    sub v21.2d, v21.2d, v22.2d
    str q20, [x0, #1472]
    smsubl x27, w13, w23, x27
    smlal v23.2d, v8.2s, v10.2s
    ldr q22, [x1, #3952]
    add v18.2d, v18.2d, v27.2d
    smsubl x26, w11, w24, x26
    ldr q20, [x1, #4096]
    smlal2 v23.2d, v8.4s, v9.4s
    sub v29.2d, v18.2d, v29.2d
    ldr q27, [x1, #4800]
    smsubl x27, w12, w24, x27
    ldp w23, w24, [x2, #104]
    sub v18.2d, v18.2d, v28.2d
    ldr q28, [x1, #7136]
    add v26.2d, v26.2d, v28.2d
    str q26, [x0, #864]
    ldr q26, [x1, #4944]
    smlal v30.2d, v0.2s, v10.2s
    str q23, [x0, #1152]
    smsubl x26, w10, w23, x26
    add v28.2d, v29.2d, v24.2d
    smsubl x27, w11, w23, x27
    add v31.2d, v31.2d, v25.2d
    smlal2 v30.2d, v0.4s, v9.4s
    ldr q23, [x1, #5648]
    add v25.2d, v24.2d, v31.2d
    smsubl x26, w9, w24, x26
    smlal v30.2d, v1.2s, v9.2s
    add v19.2d, v19.2d, v22.2d
    smsubl x27, w10, w24, x27
    ldr q24, [x1, #6640]
    smlal2 v21.2d, v1.4s, v17.4s
    add v22.2d, v20.2d, v31.2d
    ldp w23, w24, [x2, #120]
    smsubl x26, w8, w23, x26
    smlal v21.2d, v2.2s, v17.2s
    ldr q31, [x2, #4176]
    add v28.2d, v28.2d, v31.2d
    str q28, [x2, #144]
    sub v31.2d, v19.2d, v27.2d
    smsubl x27, w9, w23, x27
    smlal2 v21.2d, v2.4s, v16.4s
    sub v27.2d, v19.2d, v26.2d
    smsubl x26, w7, w24, x26
    smlal v21.2d, v3.2s, v16.2s
    add v28.2d, v27.2d, v20.2d
    sub v19.2d, v25.2d, v23.2d
    smsubl x27, w8, w24, x27
    smlal2 v21.2d, v3.4s, v15.4s
    add v26.2d, v18.2d, v19.2d
    smlal v21.2d, v4.2s, v15.2s
    ldp w23, w24, [x2, #136]
    sub v25.2d, v22.2d, v24.2d
    smlal2 v21.2d, v4.4s, v14.4s
    ldr q20, [x1, #1200]
    add v22.2d, v31.2d, v25.2d
    smlal v21.2d, v5.2s, v14.2s
    ldr q23, [x1, #912]
    str q28, [x2, #864]
    add v24.2d, v29.2d, v19.2d
    smsubl x26, w6, w23, x26
    smlal2 v21.2d, v5.4s, v13.4s
    add v28.2d, v27.2d, v25.2d
    smsubl x27, w7, w23, x27
    add v29.2d, v24.2d, v31.2d
    smlal v21.2d, v6.2s, v13.2s
    smsubl x26, w5, w24, x26
    add v19.2d, v28.2d, v18.2d
    smlal2 v21.2d, v6.4s, v12.4s
    ldr q27, [x2, #4320]
    add v25.2d, v26.2d, v27.2d
    str q25, [x2, #288]
    smsubl x27, w6, w24, x27
    smlal v21.2d, v7.2s, v12.2s
    ldr q27, [x1, #1760]
    ldr q24, [x1, #2048]
    str q22, [x2, #720]
    ldr q25, [x1, #352]
    smlal2 v21.2d, v7.4s, v11.4s
    ldr q31, [x1, #2896]
    ldr q26, [x1, #3456]
    smlal v21.2d, v8.2s, v11.2s
    ldr q28, [x1, #3744]
    smlal2 v21.2d, v8.4s, v10.4s
    ldr q18, [x1, #64]
    ldr q22, [x1, #2608]
    add v25.2d, v25.2d, v23.2d
    ldr q23, [x1, #7168]
    add v30.2d, v30.2d, v23.2d
    str q30, [x0, #896]
    str q21, [x0, #1184]
    ldr q30, [x1, #4304]
    sub v27.2d, v25.2d, v27.2d
    ldr q23, [x1, #4592]
    sub v25.2d, v25.2d, v24.2d
    ldr q21, [x1, #5152]
    add v20.2d, v20.2d, v22.2d
    ldr q24, [x1, #5440]
    ldr q22, [x1, #6000]
    add v31.2d, v31.2d, v26.2d
    ldr q26, [x1, #7552]
    sub v30.2d, v31.2d, v30.2d
    sub v31.2d, v31.2d, v23.2d
    add v23.2d, v27.2d, v18.2d
    add v18.2d, v18.2d, v20.2d
    add v20.2d, v28.2d, v20.2d
    add v28.2d, v31.2d, v28.2d
    sub v18.2d, v18.2d, v21.2d
    ldr q21, [x1, #6288]
    add v24.2d, v24.2d, v22.2d
    fmov d22, x28
    mov v22.d[1], x29
    ldp x28, x29, [x3, #-336]
    sub v29.2d, v29.2d, v22.2d
    add v22.2d, v29.2d, v26.2d
    str q22, [x2, #432]
    ldr q29, [x0, #4960]
    add v26.2d, v23.2d, v29.2d
    str q26, [x0, #352]
    ldr q23, [x1, #384]
    fmov d22, x26
    ldr q26, [x1, #944]
    add v29.2d, v25.2d, v18.2d
    mov v22.d[1], x27
    ldp x26, x27, [x3, #368]
    add x26, x26, x28
    add x27, x27, x29
    sub v19.2d, v19.2d, v22.2d
    smsubl x28, w8, w23, x26
    str q19, [x2, #576]
    smsubl x29, w9, w23, x27
    smsubl x28, w7, w24, x28
    ldr q22, [x1, #1232]
    sub v20.2d, v20.2d, v21.2d
    ldr q19, [x1, #1792]
    add v27.2d, v27.2d, v18.2d
    add v21.2d, v30.2d, v20.2d
    ldr q18, [x1, #2080]
    str q28, [x0, #1792]
    add v31.2d, v31.2d, v20.2d
    smsubl x29, w8, w24, x29
    ldp w23, w24, [x2, #120]
    ldr q28, [x1, #96]
    add v27.2d, v27.2d, v30.2d
    smsubl x28, w10, w23, x28
    ldr q20, [x1, #2640]
    ldr q30, [x1, #2928]
    add v31.2d, v31.2d, v25.2d
    smsubl x29, w11, w23, x29
    ldr q25, [x0, #5248]
    add v29.2d, v29.2d, v25.2d
    str q29, [x0, #640]
    sub v25.2d, v27.2d, v24.2d
    ldr q29, [x1, #3488]
    smsubl x28, w9, w24, x28
    sub v27.2d, v31.2d, v24.2d
    smsubl x29, w10, w24, x29
    ldr q31, [x1, #3776]
    add v24.2d, v23.2d, v26.2d
    str q21, [x0, #1504]
    ldp w23, w24, [x2, #104]
    smsubl x28, w12, w23, x28
    ldr q23, [x1, #4336]
    sub v26.2d, v24.2d, v19.2d
    sub v21.2d, v24.2d, v18.2d
    ldr q19, [x1, #4624]
    smsubl x29, w13, w23, x29
    smlal v25.2d, v0.2s, v11.2s
    add v24.2d, v26.2d, v28.2d
    smsubl x28, w11, w24, x28
    add v18.2d, v22.2d, v20.2d
    ldr q22, [x1, #5184]
    smlal2 v25.2d, v0.4s, v10.4s
    add v20.2d, v28.2d, v18.2d
    smsubl x29, w12, w24, x29
    smlal v25.2d, v1.2s, v10.2s
    ldr q28, [x1, #5472]
    add v30.2d, v30.2d, v29.2d
    smlal2 v25.2d, v1.4s, v9.4s
    ldp w23, w24, [x2, #88]
    add v18.2d, v31.2d, v18.2d
    smsubl x28, w14, w23, x28
    ldr q29, [x1, #6032]
    smlal v25.2d, v2.2s, v9.2s
    smsubl x29, w15, w23, x29
    smlal2 v27.2d, v2.4s, v17.4s
    smsubl x28, w13, w24, x28
    sub v23.2d, v30.2d, v23.2d
    sub v30.2d, v30.2d, v19.2d
    ldr q19, [x0, #4992]
    add v24.2d, v24.2d, v19.2d
    str q24, [x0, #384]
    ldr q24, [x1, #6320]
    smsubl x29, w14, w24, x29
    smlal v27.2d, v3.2s, v17.2s
    add v19.2d, v30.2d, v31.2d
    smlal2 v27.2d, v3.4s, v16.4s
    sub v31.2d, v20.2d, v22.2d
    ldp w23, w24, [x2, #72]
    add v20.2d, v21.2d, v31.2d
    smlal v27.2d, v4.2s, v16.2s
    smsubl x28, w16, w23, x28
    add v22.2d, v28.2d, v29.2d
    smlal2 v27.2d, v4.4s, v15.4s
    ldr q29, [x1, #576]
    smlal v27.2d, v5.2s, v15.2s
    str q19, [x0, #1824]
    smlal2 v27.2d, v5.4s, v14.4s
    ldr q28, [x1, #720]
    sub v18.2d, v18.2d, v24.2d
    ldr q19, [x1, #1424]
    smlal v27.2d, v6.2s, v14.2s
    add v24.2d, v26.2d, v31.2d
    smsubl x29, w17, w23, x29
    smlal2 v27.2d, v6.4s, v13.4s
    ldr q26, [x1, #1568]
    add v31.2d, v23.2d, v18.2d
    smsubl x28, w15, w24, x28
    smsubl x29, w16, w24, x29
    add v18.2d, v30.2d, v18.2d
    ldr q30, [x0, #5280]
    add v20.2d, v20.2d, v30.2d
    str q20, [x0, #672]
    add v30.2d, v24.2d, v23.2d
    smlal v27.2d, v7.2s, v13.2s
    ldr q20, [x1, #2272]
    smlal2 v27.2d, v7.4s, v12.4s
    ldp w23, w24, [x2, #56]
    ldr q24, [x1, #2416]
    smsubl x28, w19, w23, x28
    add v18.2d, v18.2d, v21.2d
    ldr q23, [x1, #3120]
    smsubl x29, w20, w23, x29
    sub v21.2d, v30.2d, v22.2d
    ldr q30, [x1, #3264]
    sub v18.2d, v18.2d, v22.2d
    str q31, [x0, #1536]
    smlal v27.2d, v8.2s, v12.2s
    ldr q22, [x1, #3968]
    smsubl x28, w17, w24, x28
    add v31.2d, v28.2d, v19.2d
    ldr q28, [x1, #4112]
    smlal2 v27.2d, v8.4s, v11.4s
    sub v19.2d, v31.2d, v20.2d
    smsubl x29, w19, w24, x29
    ldr q20, [x1, #4816]
    ldp w23, w24, [x2, #40]
    sub v31.2d, v31.2d, v24.2d
    ldr q24, [x1, #7200]
    add v25.2d, v25.2d, v24.2d
    str q25, [x0, #928]
    smsubl x28, w21, w23, x28
    ldr q25, [x1, #4960]
    str q27, [x0, #1216]
    smlal v21.2d, v0.2s, v12.2s
    add v24.2d, v19.2d, v29.2d
    smsubl x29, w22, w23, x29
    add v27.2d, v26.2d, v23.2d
    smsubl x28, w20, w24, x28
    ldr q26, [x1, #5664]
    add v23.2d, v29.2d, v27.2d
    smlal2 v21.2d, v0.4s, v11.4s
    smsubl x29, w21, w24, x29
    smlal v21.2d, v1.2s, v11.2s
    add v22.2d, v30.2d, v22.2d
    smlal2 v21.2d, v1.4s, v10.4s
    ldp w23, w24, [x2, #24]
    ldr q29, [x1, #6656]
    add v30.2d, v28.2d, v27.2d
    smsubl x26, w4, w23, x26
    smlal v21.2d, v2.2s, v10.2s
    smlal2 v21.2d, v2.4s, v9.4s
    sub v27.2d, v22.2d, v20.2d
    smsubl x27, w5, w23, x27
    ldr q20, [x2, #4192]
    add v24.2d, v24.2d, v20.2d
    str q24, [x2, #160]
    sub v20.2d, v22.2d, v25.2d
    smsubl x28, w22, w24, x28
    smlal v21.2d, v3.2s, v9.2s
    add v24.2d, v20.2d, v28.2d
    smlal2 v18.2d, v3.4s, v17.4s
    sub v22.2d, v23.2d, v26.2d
    smsubl x27, w4, w24, x27
    add v25.2d, v31.2d, v22.2d
    smlal v18.2d, v4.2s, v17.2s
    sub v28.2d, v30.2d, v29.2d
    ldp w23, w24, [x2, #8]
    smlal2 v18.2d, v4.4s, v16.4s
    ldr q23, [x1, #1264]
    add v26.2d, v27.2d, v28.2d
    smlal v18.2d, v5.2s, v16.2s
    ldr q30, [x1, #976]
    str q24, [x2, #880]
    add v29.2d, v19.2d, v22.2d
    smlal2 v18.2d, v5.4s, v15.4s
    smsubl x26, w6, w23, x26
    add v24.2d, v20.2d, v28.2d
    smlal v18.2d, v6.2s, v15.2s
    add v22.2d, v29.2d, v27.2d
    smsubl x27, w7, w23, x27
    ldr q19, [x1, #416]
    smsubl x26, w5, w24, x26
    smlal2 v18.2d, v6.4s, v14.4s
    ldr q29, [x1, #2960]
    add v20.2d, v24.2d, v31.2d
    ldr q28, [x2, #4336]
    add v27.2d, v25.2d, v28.2d
    str q27, [x2, #304]
    smsubl x27, w6, w24, x27
    smlal v18.2d, v7.2s, v14.2s
    ldr q27, [x1, #1824]
    ldr q24, [x1, #2112]
    ldr q25, [x1, #3520]
    str q26, [x2, #736]
    smlal2 v18.2d, v7.4s, v13.4s
    ldr q26, [x1, #3808]
    smlal v18.2d, v8.2s, v13.2s
    add v19.2d, v19.2d, v30.2d
    ldr q31, [x1, #128]
    ldr q28, [x1, #2672]
    smlal2 v18.2d, v8.4s, v12.4s
    ldr q30, [x1, #4368]
    str q18, [x0, #1248]
    ldr q18, [x1, #7232]
    add v21.2d, v21.2d, v18.2d
    str q21, [x0, #960]
    sub v27.2d, v19.2d, v27.2d
    ldr q18, [x1, #4656]
    sub v19.2d, v19.2d, v24.2d
    ldr q21, [x1, #5216]
    add v24.2d, v23.2d, v28.2d
    ldr q23, [x1, #5504]
    add v29.2d, v29.2d, v25.2d
    ldr q28, [x1, #6064]
    add v25.2d, v27.2d, v31.2d
    add v31.2d, v31.2d, v24.2d
    add v24.2d, v26.2d, v24.2d
    sub v30.2d, v29.2d, v30.2d
    sub v29.2d, v29.2d, v18.2d
    ldr q18, [x1, #6352]
    add v26.2d, v29.2d, v26.2d
    sub v31.2d, v31.2d, v21.2d
    fmov d21, x28
    mov v21.d[1], x29
    ldp x28, x29, [x3, #-320]
    sub v20.2d, v20.2d, v21.2d
    str q20, [x2, #592]
    ldr q21, [x0, #5024]
    add v20.2d, v25.2d, v21.2d
    str q20, [x0, #416]
    ldr q25, [x1, #448]
    ldr q21, [x1, #7568]
    fmov d20, x26
    add v23.2d, v23.2d, v28.2d
    ldr q28, [x1, #1008]
    sub v24.2d, v24.2d, v18.2d
    add v18.2d, v19.2d, v31.2d
    mov v20.d[1], x27
    ldp x26, x27, [x3, #384]
    add x26, x26, x28
    add x27, x27, x29
    smsubl x28, w8, w23, x26
    sub v22.2d, v22.2d, v20.2d
    add v20.2d, v22.2d, v21.2d
    str q20, [x2, #448]
    smsubl x29, w9, w23, x27
    smsubl x28, w7, w24, x28
    ldr q22, [x1, #1296]
    ldr q21, [x1, #1856]
    add v27.2d, v27.2d, v31.2d
    add v20.2d, v30.2d, v24.2d
    ldr q31, [x1, #2144]
    str q26, [x0, #1856]
    add v26.2d, v29.2d, v24.2d
    smsubl x29, w8, w24, x29
    ldp w23, w24, [x2, #24]
    ldr q29, [x1, #160]
    add v27.2d, v27.2d, v30.2d
    smsubl x28, w6, w23, x28
    ldr q24, [x1, #2704]
    ldr q30, [x1, #2992]
    add v26.2d, v26.2d, v19.2d
    smsubl x29, w7, w23, x29
    ldr q19, [x0, #5312]
    add v18.2d, v18.2d, v19.2d
    str q18, [x0, #704]
    sub v19.2d, v27.2d, v23.2d
    ldr q18, [x1, #3552]
    smsubl x28, w5, w24, x28
    sub v27.2d, v26.2d, v23.2d
    smsubl x29, w6, w24, x29
    ldr q26, [x1, #3840]
    add v23.2d, v25.2d, v28.2d
    str q20, [x0, #1568]
    ldp w23, w24, [x2, #40]
    smsubl x28, w4, w23, x28
    ldr q25, [x1, #4400]
    sub v28.2d, v23.2d, v21.2d
    sub v23.2d, v23.2d, v31.2d
    ldr q20, [x1, #4688]
    smsubl x29, w5, w23, x29
    smlal v19.2d, v0.2s, v13.2s
    add v21.2d, v28.2d, v29.2d
    smsubl x26, w22, w24, x26
    add v31.2d, v22.2d, v24.2d
    ldr q22, [x1, #5248]
    smlal2 v19.2d, v0.4s, v12.4s
    add v24.2d, v29.2d, v31.2d
    smsubl x29, w4, w24, x29
    smlal v19.2d, v1.2s, v12.2s
    ldr q29, [x1, #5536]
    add v30.2d, v30.2d, v18.2d
    smlal2 v19.2d, v1.4s, v11.4s
    ldp w23, w24, [x2, #56]
    add v31.2d, v26.2d, v31.2d
    smsubl x26, w21, w23, x26
    ldr q18, [x1, #6096]
    smlal v19.2d, v2.2s, v11.2s
    smsubl x27, w22, w23, x27
    smlal2 v19.2d, v2.4s, v10.4s
    smsubl x26, w20, w24, x26
    sub v25.2d, v30.2d, v25.2d
    sub v20.2d, v30.2d, v20.2d
    ldr q30, [x0, #5056]
    add v21.2d, v21.2d, v30.2d
    str q21, [x0, #448]
    ldr q30, [x1, #6384]
    smsubl x27, w21, w24, x27
    smlal v19.2d, v3.2s, v10.2s
    add v21.2d, v20.2d, v26.2d
    smlal2 v19.2d, v3.4s, v9.4s
    sub v26.2d, v24.2d, v22.2d
    ldp w23, w24, [x2, #72]
    add v24.2d, v23.2d, v26.2d
    smlal v19.2d, v4.2s, v9.2s
    smsubl x26, w19, w23, x26
    add v22.2d, v29.2d, v18.2d
    smlal2 v27.2d, v4.4s, v17.4s
    ldr q29, [x1, #592]
    smlal v27.2d, v5.2s, v17.2s
    str q21, [x0, #1888]
    smlal2 v27.2d, v5.4s, v16.4s
    ldr q18, [x1, #736]
    sub v31.2d, v31.2d, v30.2d
    ldr q21, [x1, #1440]
    smlal v27.2d, v6.2s, v16.2s
    add v30.2d, v28.2d, v26.2d
    smsubl x27, w20, w23, x27
    smlal2 v27.2d, v6.4s, v15.4s
    ldr q28, [x1, #1584]
    add v26.2d, v25.2d, v31.2d
    smsubl x26, w17, w24, x26
    smsubl x27, w19, w24, x27
    add v20.2d, v20.2d, v31.2d
    ldr q31, [x0, #5344]
    add v24.2d, v24.2d, v31.2d
    str q24, [x0, #736]
    add v31.2d, v30.2d, v25.2d
    smlal v27.2d, v7.2s, v15.2s
    ldr q24, [x1, #2288]
    smlal2 v27.2d, v7.4s, v14.4s
    ldp w23, w24, [x2, #88]
    ldr q30, [x1, #2432]
    smsubl x26, w16, w23, x26
    add v20.2d, v20.2d, v23.2d
    ldr q25, [x1, #3136]
    smsubl x27, w17, w23, x27
    sub v23.2d, v31.2d, v22.2d
    ldr q31, [x1, #3280]
    sub v20.2d, v20.2d, v22.2d
    str q26, [x0, #1600]
    smlal v27.2d, v8.2s, v14.2s
    ldr q22, [x1, #3984]
    smsubl x26, w15, w24, x26
    add v26.2d, v18.2d, v21.2d
    ldr q18, [x1, #4128]
    smlal2 v27.2d, v8.4s, v13.4s
    sub v21.2d, v26.2d, v24.2d
    smsubl x27, w16, w24, x27
    ldr q24, [x1, #4832]
    ldp w23, w24, [x2, #104]
    sub v26.2d, v26.2d, v30.2d
    ldr q30, [x1, #7264]
    add v19.2d, v19.2d, v30.2d
    str q19, [x0, #992]
    smsubl x26, w14, w23, x26
    ldr q19, [x1, #4976]
    str q27, [x0, #1280]
    smlal v23.2d, v0.2s, v14.2s
    add v30.2d, v21.2d, v29.2d
    smsubl x27, w15, w23, x27
    add v27.2d, v28.2d, v25.2d
    smsubl x26, w13, w24, x26
    ldr q28, [x1, #5680]
    add v25.2d, v29.2d, v27.2d
    smlal2 v23.2d, v0.4s, v13.4s
    smsubl x27, w14, w24, x27
    smlal v23.2d, v1.2s, v13.2s
    add v29.2d, v31.2d, v22.2d
    smlal2 v23.2d, v1.4s, v12.4s
    ldp w23, w24, [x2, #120]
    ldr q31, [x1, #6672]
    add v22.2d, v18.2d, v27.2d
    smsubl x26, w12, w23, x26
    smlal v23.2d, v2.2s, v12.2s
    smlal2 v23.2d, v2.4s, v11.4s
    sub v24.2d, v29.2d, v24.2d
    smsubl x27, w13, w23, x27
    ldr q27, [x2, #4208]
    add v30.2d, v30.2d, v27.2d
    str q30, [x2, #176]
    sub v27.2d, v29.2d, v19.2d
    smsubl x26, w11, w24, x26
    smlal v23.2d, v3.2s, v11.2s
    add v29.2d, v27.2d, v18.2d
    smlal2 v23.2d, v3.4s, v10.4s
    sub v30.2d, v25.2d, v28.2d
    smsubl x27, w12, w24, x27
    add v19.2d, v26.2d, v30.2d
    smlal v23.2d, v4.2s, v10.2s
    ldp w23, w24, [x2, #136]
    sub v25.2d, v22.2d, v31.2d
    smlal2 v23.2d, v4.4s, v9.4s
    ldr q18, [x1, #1328]
    add v28.2d, v24.2d, v25.2d
    smlal v23.2d, v5.2s, v9.2s
    ldr q22, [x1, #1040]
    str q29, [x2, #896]
    add v30.2d, v21.2d, v30.2d
    smsubl x26, w10, w23, x26
    smlal2 v20.2d, v5.4s, v17.4s
    add v29.2d, v27.2d, v25.2d
    smsubl x27, w11, w23, x27
    add v31.2d, v30.2d, v24.2d
    smlal v20.2d, v6.2s, v17.2s
    smsubl x26, w9, w24, x26
    add v29.2d, v29.2d, v26.2d
    smlal2 v20.2d, v6.4s, v16.4s
    ldr q21, [x2, #4352]
    add v27.2d, v19.2d, v21.2d
    str q27, [x2, #320]
    smsubl x27, w10, w24, x27
    smlal v20.2d, v7.2s, v16.2s
    ldr q25, [x1, #1888]
    ldr q24, [x1, #2176]
    str q28, [x2, #752]
    ldr q19, [x1, #480]
    smlal2 v20.2d, v7.4s, v15.4s
    ldr q30, [x1, #3024]
    ldr q26, [x1, #3584]
    smlal v20.2d, v8.2s, v15.2s
    ldr q21, [x1, #3872]
    smlal2 v20.2d, v8.4s, v14.4s
    ldr q28, [x1, #192]
    ldr q27, [x1, #2736]
    add v19.2d, v19.2d, v22.2d
    ldr q22, [x1, #7296]
    add v23.2d, v23.2d, v22.2d
    str q23, [x0, #1024]
    str q20, [x0, #1312]
    ldr q22, [x1, #4432]
    sub v23.2d, v19.2d, v25.2d
    ldr q20, [x1, #4720]
    sub v19.2d, v19.2d, v24.2d
    ldr q25, [x1, #5280]
    add v27.2d, v18.2d, v27.2d
    ldr q24, [x1, #5568]
    ldr q18, [x1, #6128]
    add v30.2d, v30.2d, v26.2d
    ldr q26, [x1, #7584]
    sub v22.2d, v30.2d, v22.2d
    sub v30.2d, v30.2d, v20.2d
    add v20.2d, v23.2d, v28.2d
    add v28.2d, v28.2d, v27.2d
    add v27.2d, v21.2d, v27.2d
    add v21.2d, v30.2d, v21.2d
    sub v28.2d, v28.2d, v25.2d
    ldr q25, [x1, #6416]
    add v24.2d, v24.2d, v18.2d
    fmov d18, x28
    mov v18.d[1], x29
    ldp x28, x29, [x3, #-304]
    sub v31.2d, v31.2d, v18.2d
    add v18.2d, v31.2d, v26.2d
    str q18, [x2, #464]
    ldr q31, [x0, #5088]
    add v26.2d, v20.2d, v31.2d
    str q26, [x0, #480]
    ldr q18, [x1, #512]
    fmov d20, x26
    ldr q31, [x1, #1072]
    add v26.2d, v19.2d, v28.2d
    mov v20.d[1], x27
    ldp x26, x27, [x3, #400]
    add x26, x26, x28
    add x27, x27, x29
    sub v29.2d, v29.2d, v20.2d
    smsubl x28, w12, w23, x26
    str q29, [x2, #608]
    smsubl x29, w13, w23, x27
    smsubl x28, w11, w24, x28
    ldr q20, [x1, #1360]
    sub v27.2d, v27.2d, v25.2d
    ldr q29, [x1, #1920]
    add v25.2d, v23.2d, v28.2d
    add v23.2d, v22.2d, v27.2d
    ldr q28, [x1, #2208]
    str q21, [x0, #1920]
    add v21.2d, v30.2d, v27.2d
    smsubl x29, w12, w24, x29
    ldp w23, w24, [x2, #120]
    ldr q30, [x1, #224]
    add v27.2d, v25.2d, v22.2d
    smsubl x28, w14, w23, x28
    ldr q25, [x1, #2768]
    ldr q22, [x1, #3056]
    add v21.2d, v21.2d, v19.2d
    smsubl x29, w15, w23, x29
    ldr q19, [x0, #5376]
    add v26.2d, v26.2d, v19.2d
    str q26, [x0, #768]
    sub v19.2d, v27.2d, v24.2d
    ldr q26, [x1, #3616]
    smsubl x28, w13, w24, x28
    sub v27.2d, v21.2d, v24.2d
    smsubl x29, w14, w24, x29
    ldr q21, [x1, #3904]
    add v24.2d, v18.2d, v31.2d
    str q23, [x0, #1632]
    ldp w23, w24, [x2, #104]
    smsubl x28, w16, w23, x28
    ldr q18, [x1, #4464]
    sub v31.2d, v24.2d, v29.2d
    sub v23.2d, v24.2d, v28.2d
    ldr q29, [x1, #4752]
    smsubl x29, w17, w23, x29
    smlal v19.2d, v0.2s, v15.2s
    add v24.2d, v31.2d, v30.2d
    smsubl x28, w15, w24, x28
    add v28.2d, v20.2d, v25.2d
    ldr q20, [x1, #5312]
    smlal2 v19.2d, v0.4s, v14.4s
    add v25.2d, v30.2d, v28.2d
    smsubl x29, w16, w24, x29
    smlal v19.2d, v1.2s, v14.2s
    ldr q30, [x1, #5600]
    add v22.2d, v22.2d, v26.2d
    smlal2 v19.2d, v1.4s, v13.4s
    ldp w23, w24, [x2, #88]
    add v28.2d, v21.2d, v28.2d
    smsubl x28, w19, w23, x28
    ldr q26, [x1, #6160]
    smlal v19.2d, v2.2s, v13.2s
    smsubl x29, w20, w23, x29
    smlal2 v19.2d, v2.4s, v12.4s
    smsubl x28, w17, w24, x28
    sub v18.2d, v22.2d, v18.2d
    sub v22.2d, v22.2d, v29.2d
    ldr q29, [x0, #5120]
    add v24.2d, v24.2d, v29.2d
    str q24, [x0, #512]
    ldr q29, [x1, #6448]
    smsubl x29, w19, w24, x29
    smlal v19.2d, v3.2s, v12.2s
    add v24.2d, v22.2d, v21.2d
    smlal2 v19.2d, v3.4s, v11.4s
    sub v21.2d, v25.2d, v20.2d
    ldp w23, w24, [x2, #72]
    add v25.2d, v23.2d, v21.2d
    smlal v19.2d, v4.2s, v11.2s
    smsubl x28, w21, w23, x28
    add v20.2d, v30.2d, v26.2d
    smlal2 v19.2d, v4.4s, v10.4s
    ldr q30, [x1, #608]
    smlal v19.2d, v5.2s, v10.2s
    str q24, [x0, #1952]
    smlal2 v19.2d, v5.4s, v9.4s
    ldr q26, [x1, #752]
    sub v28.2d, v28.2d, v29.2d
    ldr q29, [x1, #1456]
    smlal v19.2d, v6.2s, v9.2s
    add v24.2d, v31.2d, v21.2d
    smsubl x29, w22, w23, x29
    smlal2 v27.2d, v6.4s, v17.4s
    ldr q21, [x1, #1600]
    add v31.2d, v18.2d, v28.2d
    smsubl x28, w20, w24, x28
    smsubl x29, w21, w24, x29
    add v22.2d, v22.2d, v28.2d
    ldr q28, [x0, #5408]
    add v25.2d, v25.2d, v28.2d
    str q25, [x0, #800]
    add v28.2d, v24.2d, v18.2d
    smlal v27.2d, v7.2s, v17.2s
    ldr q18, [x1, #2304]
    smlal2 v27.2d, v7.4s, v16.4s
    ldp w23, w24, [x2, #56]
    ldr q25, [x1, #2448]
    smsubl x26, w4, w23, x26
    add v22.2d, v22.2d, v23.2d
    ldr q24, [x1, #3152]
    smsubl x27, w5, w23, x27
    sub v23.2d, v28.2d, v20.2d
    ldr q28, [x1, #3296]
    sub v22.2d, v22.2d, v20.2d
    str q31, [x0, #1664]
    smlal v27.2d, v8.2s, v16.2s
    ldr q20, [x1, #4000]
    smsubl x28, w22, w24, x28
    add v31.2d, v26.2d, v29.2d
    ldr q26, [x1, #4144]
    smlal2 v27.2d, v8.4s, v15.4s
    sub v18.2d, v31.2d, v18.2d
    smsubl x27, w4, w24, x27
    ldr q29, [x1, #4848]
    ldp w23, w24, [x2, #40]
    sub v31.2d, v31.2d, v25.2d
    ldr q25, [x1, #7328]
    add v19.2d, v19.2d, v25.2d
    str q19, [x0, #1056]
    smsubl x26, w6, w23, x26
    ldr q19, [x1, #4992]
    str q27, [x0, #1344]
    smlal v23.2d, v0.2s, v16.2s
    add v25.2d, v18.2d, v30.2d
    smsubl x27, w7, w23, x27
    add v21.2d, v21.2d, v24.2d
    smsubl x26, w5, w24, x26
    ldr q27, [x1, #5696]
    add v24.2d, v30.2d, v21.2d
    smlal2 v23.2d, v0.4s, v15.4s
    smsubl x27, w6, w24, x27
    smlal v23.2d, v1.2s, v15.2s
    add v30.2d, v28.2d, v20.2d
    smlal2 v23.2d, v1.4s, v14.4s
    ldp w23, w24, [x2, #24]
    ldr q28, [x1, #6688]
    add v20.2d, v26.2d, v21.2d
    smsubl x26, w8, w23, x26
    smlal v23.2d, v2.2s, v14.2s
    smlal2 v23.2d, v2.4s, v13.4s
    sub v21.2d, v30.2d, v29.2d
    smsubl x27, w9, w23, x27
    ldr q29, [x2, #4224]
    add v25.2d, v25.2d, v29.2d
    str q25, [x2, #192]
    sub v29.2d, v30.2d, v19.2d
    smsubl x26, w7, w24, x26
    smlal v23.2d, v3.2s, v13.2s
    add v25.2d, v29.2d, v26.2d
    smlal2 v23.2d, v3.4s, v12.4s
    sub v26.2d, v24.2d, v27.2d
    smsubl x27, w8, w24, x27
    add v19.2d, v31.2d, v26.2d
    smlal v23.2d, v4.2s, v12.2s
    sub v30.2d, v20.2d, v28.2d
    ldp w23, w24, [x2, #8]
    smlal2 v23.2d, v4.4s, v11.4s
    ldr q24, [x1, #1392]
    add v27.2d, v21.2d, v30.2d
    smlal v23.2d, v5.2s, v11.2s
    ldr q20, [x1, #1104]
    str q25, [x2, #912]
    add v28.2d, v18.2d, v26.2d
    smlal2 v23.2d, v5.4s, v10.4s
    smsubl x26, w10, w23, x26
    add v29.2d, v29.2d, v30.2d
    smlal v23.2d, v6.2s, v10.2s
    add v26.2d, v28.2d, v21.2d
    smsubl x27, w11, w23, x27
    ldr q18, [x1, #544]
    smsubl x26, w9, w24, x26
    smlal2 v23.2d, v6.4s, v9.4s
    ldr q28, [x1, #3088]
    add v29.2d, v29.2d, v31.2d
    ldr q25, [x2, #4368]
    add v30.2d, v19.2d, v25.2d
    str q30, [x2, #336]
    smsubl x27, w10, w24, x27
    smlal v23.2d, v7.2s, v9.2s
    ldr q25, [x1, #1952]
    ldr q21, [x1, #2240]
    ldr q19, [x1, #3648]
    str q27, [x2, #768]
    smlal2 v22.2d, v7.4s, v17.4s
    ldr q31, [x1, #3936]
    smlal v22.2d, v8.2s, v17.2s
    add v18.2d, v18.2d, v20.2d
    ldr q30, [x1, #256]
    ldr q27, [x1, #2800]
    smlal2 v22.2d, v8.4s, v16.4s
    ldr q20, [x1, #4496]
    str q22, [x0, #1376]
    ldr q22, [x1, #7360]
    add v23.2d, v23.2d, v22.2d
    str q23, [x0, #1088]
    sub v25.2d, v18.2d, v25.2d
    ldr q22, [x1, #4784]
    sub v18.2d, v18.2d, v21.2d
    ldr q23, [x1, #5344]
    add v21.2d, v24.2d, v27.2d
    ldr q24, [x1, #5632]
    add v28.2d, v28.2d, v19.2d
    ldr q27, [x1, #6192]
    add v19.2d, v25.2d, v30.2d
    add v30.2d, v30.2d, v21.2d
    add v21.2d, v31.2d, v21.2d
    sub v20.2d, v28.2d, v20.2d
    sub v28.2d, v28.2d, v22.2d
    ldr q22, [x1, #6480]
    add v31.2d, v28.2d, v31.2d
    sub v30.2d, v30.2d, v23.2d
    fmov d23, x28
    mov v23.d[1], x29
    ldp x28, x29, [x3, #-288]
    sub v29.2d, v29.2d, v23.2d
    str q29, [x2, #624]
    ldr q23, [x0, #5152]
    add v29.2d, v19.2d, v23.2d
    str q29, [x0, #544]
    ldr q19, [x1, #304]
    ldr q23, [x1, #7600]
    fmov d29, x26
    add v24.2d, v24.2d, v27.2d
    ldr q27, [x1, #864]
    sub v21.2d, v21.2d, v22.2d
    add v22.2d, v18.2d, v30.2d
    mov v29.d[1], x27
    ldp x26, x27, [x3, #416]
    add x26, x26, x28
    add x27, x27, x29
    smsubl x28, w12, w23, x26
    sub v26.2d, v26.2d, v29.2d
    add v29.2d, v26.2d, v23.2d
    str q29, [x2, #480]
    smsubl x29, w13, w23, x27
    ldr q26, [x1, #1152]
    smsubl x28, w11, w24, x28
    add v25.2d, v25.2d, v30.2d
    ldr q23, [x1, #1712]
    add v29.2d, v20.2d, v21.2d
    ldr q30, [x1, #2000]
    str q31, [x0, #1984]
    add v28.2d, v28.2d, v21.2d
    smsubl x29, w12, w24, x29
    add v25.2d, v25.2d, v20.2d
    ldp w23, w24, [x2, #24]
    ldr q21, [x1, #16]
    smsubl x28, w10, w23, x28
    ldr q31, [x1, #2560]
    ldr q20, [x1, #2848]
    smsubl x29, w11, w23, x29
    add v28.2d, v28.2d, v18.2d
    ldr q18, [x0, #5440]
    add v22.2d, v22.2d, v18.2d
    str q22, [x0, #832]
    sub v18.2d, v25.2d, v24.2d
    ldr q22, [x1, #3408]
    sub v25.2d, v28.2d, v24.2d
    smsubl x28, w9, w24, x28
    smsubl x29, w10, w24, x29
    ldr q28, [x1, #3696]
    add v24.2d, v19.2d, v27.2d
    str q29, [x0, #1696]
    sub v19.2d, v24.2d, v23.2d
    ldp w23, w24, [x2, #40]
    sub v27.2d, v24.2d, v30.2d
    smsubl x28, w8, w23, x28
    ldr q30, [x1, #4256]
    ldr q29, [x1, #4544]
    smsubl x29, w9, w23, x29
    smlal v18.2d, v0.2s, v17.2s
    add v24.2d, v19.2d, v21.2d
    add v31.2d, v26.2d, v31.2d
    smsubl x28, w7, w24, x28
    smlal2 v18.2d, v0.4s, v16.4s
    ext v0.16b, v0.16b, v0.16b, #8
    ldr q23, [x1, #5104]
    add v26.2d, v21.2d, v31.2d
    smsubl x29, w8, w24, x29
    smlal v18.2d, v1.2s, v16.2s
    smlal2 v18.2d, v1.4s, v15.4s
    ext v1.16b, v1.16b, v1.16b, #8
    ldr q21, [x1, #5392]
    add v20.2d, v20.2d, v22.2d
    ldr q22, [x0, #4912]
    add v24.2d, v24.2d, v22.2d
    str q24, [x0, #304]
    ldp w23, w24, [x2, #56]
    smlal v18.2d, v2.2s, v15.2s
    add v22.2d, v28.2d, v31.2d
    smsubl x28, w6, w23, x28
    smlal2 v18.2d, v2.4s, v14.4s
    ext v2.16b, v2.16b, v2.16b, #8
    ldr q24, [x1, #5952]
    smsubl x29, w7, w23, x29
    sub v30.2d, v20.2d, v30.2d
    smsubl x28, w5, w24, x28
    sub v31.2d, v20.2d, v29.2d
    smsubl x29, w6, w24, x29
    ldr q20, [x1, #6240]
    add v29.2d, v31.2d, v28.2d
    smlal v18.2d, v3.2s, v14.2s
    smlal2 v18.2d, v3.4s, v13.4s
    ext v3.16b, v3.16b, v3.16b, #8
    ldp w23, w24, [x2, #72]
    sub v28.2d, v26.2d, v23.2d
    smlal v18.2d, v4.2s, v13.2s
    add v23.2d, v27.2d, v28.2d
    smsubl x28, w4, w23, x28
    smlal2 v18.2d, v4.4s, v12.4s
    ext v4.16b, v4.16b, v4.16b, #8
    smlal v18.2d, v5.2s, v12.2s
    str q29, [x0, #1744]
    add v26.2d, v21.2d, v24.2d
    smsubl x29, w5, w23, x29
    ldr q29, [x1, #624]
    smlal2 v18.2d, v5.4s, v11.4s
    ext v5.16b, v5.16b, v5.16b, #8
    ldr q21, [x1, #768]
    sub v24.2d, v22.2d, v20.2d
    smlal v18.2d, v6.2s, v11.2s
    ldr q22, [x1, #1472]
    smsubl x26, w22, w24, x26
    smlal2 v18.2d, v6.4s, v10.4s
    ext v6.16b, v6.16b, v6.16b, #8
    add v19.2d, v19.2d, v28.2d
    add v20.2d, v30.2d, v24.2d
    ldr q28, [x1, #1616]
    smsubl x29, w4, w24, x29
    ldp w23, w24, [x2, #88]
    add v24.2d, v31.2d, v24.2d
    ldr q31, [x0, #5200]
    add v23.2d, v23.2d, v31.2d
    str q23, [x0, #592]
    smlal v18.2d, v7.2s, v10.2s
    ldr q23, [x1, #2320]
    smlal2 v18.2d, v7.4s, v9.4s
    ext v7.16b, v7.16b, v7.16b, #8
    add v19.2d, v19.2d, v30.2d
    ldr q31, [x1, #2464]
    smsubl x26, w21, w23, x26
    add v24.2d, v24.2d, v27.2d
    smsubl x27, w22, w23, x27
    ldr q30, [x1, #3168]
    sub v19.2d, v19.2d, v26.2d
    smsubl x26, w20, w24, x26
    ldr q27, [x1, #3312]
    str q20, [x0, #1456]
    sub v24.2d, v24.2d, v26.2d
    smlal v18.2d, v8.2s, v9.2s
    ldr q20, [x1, #4016]
    smsubl x27, w21, w24, x27
    add v26.2d, v21.2d, v22.2d
    smlal2 v25.2d, v8.4s, v17.4s
    ext v8.16b, v8.16b, v8.16b, #8
    ldr q21, [x1, #4160]
    sub v23.2d, v26.2d, v23.2d
    ldp w23, w24, [x2, #104]
    ldr q22, [x1, #4864]
    smsubl x26, w19, w23, x26
    sub v26.2d, v26.2d, v31.2d
    ldr q31, [x1, #7392]
    add v18.2d, v18.2d, v31.2d
    str q18, [x0, #1120]
    ldr q18, [x1, #5008]
    str q25, [x0, #1408]
    smsubl x27, w20, w23, x27
    smlal2 v19.2d, v0.4s, v9.4s
    add v31.2d, v23.2d, v29.2d
    smsubl x26, w17, w24, x26
    add v25.2d, v28.2d, v30.2d
    ldr q28, [x1, #5712]
    smsubl x27, w19, w24, x27
    smlal v19.2d, v0.2s, v9.2s
    add v29.2d, v29.2d, v25.2d
    smlal2 v24.2d, v1.4s, v17.4s
    ldr q30, [x1, #6704]
    add v27.2d, v27.2d, v20.2d
    ldp w23, w24, [x2, #120]
    smlal v24.2d, v1.2s, v17.2s
    smsubl x26, w16, w23, x26
    add v25.2d, v21.2d, v25.2d
    smsubl x27, w17, w23, x27
    smlal2 v24.2d, v2.4s, v16.4s
    ldr q20, [x2, #4240]
    add v31.2d, v31.2d, v20.2d
    str q31, [x2, #208]
    sub v20.2d, v27.2d, v22.2d
    smsubl x26, w15, w24, x26
    smlal v24.2d, v2.2s, v16.2s
    sub v31.2d, v27.2d, v18.2d
    smlal2 v24.2d, v3.4s, v15.4s
    add v18.2d, v31.2d, v21.2d
    smsubl x27, w16, w24, x27
    smlal v24.2d, v3.2s, v15.2s
    sub v28.2d, v29.2d, v28.2d
    add v22.2d, v26.2d, v28.2d
    ldp w23, w24, [x2, #136]
    smlal2 v24.2d, v4.4s, v14.4s
    smlal v24.2d, v4.2s, v14.2s
    sub v27.2d, v25.2d, v30.2d
    ldr q21, [x1, #1184]
    smlal2 v24.2d, v5.4s, v13.4s
    ldr q29, [x1, #896]
    add v25.2d, v20.2d, v27.2d
    str q18, [x2, #928]
    smsubl x26, w14, w23, x26
    add v30.2d, v23.2d, v28.2d
    add v18.2d, v31.2d, v27.2d
    smlal v24.2d, v5.2s, v13.2s
    smsubl x27, w15, w23, x27
    add v23.2d, v30.2d, v20.2d
    smlal2 v24.2d, v6.4s, v12.4s
    add v28.2d, v18.2d, v26.2d
    smsubl x26, w13, w24, x26
    smlal v24.2d, v6.2s, v12.2s
    smsubl x27, w14, w24, x27
    ldr q31, [x2, #4384]
    add v27.2d, v22.2d, v31.2d
    str q27, [x2, #352]
    ldr q31, [x1, #1744]
    smlal2 v24.2d, v7.4s, v11.4s
    ldr q22, [x1, #336]
    ldr q30, [x1, #2880]
    smlal v24.2d, v7.2s, v11.2s
    ldr q20, [x1, #2032]
    str q25, [x2, #784]
    ldr q18, [x1, #3440]
    smlal2 v24.2d, v8.4s, v10.4s
    ldr q26, [x1, #3728]
    ldr q27, [x1, #48]
    smlal v24.2d, v8.2s, v10.2s
    ldr q25, [x1, #2592]
    add v22.2d, v22.2d, v29.2d
    ldr q29, [x1, #7152]
    add v19.2d, v19.2d, v29.2d
    str q19, [x0, #880]
    str q24, [x0, #1168]
    ldr q19, [x1, #4288]
    sub v31.2d, v22.2d, v31.2d
    ldr q29, [x1, #4576]
    sub v22.2d, v22.2d, v20.2d
    ldr q24, [x1, #5136]
    add v20.2d, v21.2d, v25.2d
    ldr q21, [x1, #5424]
    ldr q25, [x1, #5984]
    add v30.2d, v30.2d, v18.2d
    ldr q18, [x1, #7616]
    sub v19.2d, v30.2d, v19.2d
    sub v30.2d, v30.2d, v29.2d
    add v29.2d, v31.2d, v27.2d
    add v27.2d, v27.2d, v20.2d
    add v20.2d, v26.2d, v20.2d
    add v26.2d, v30.2d, v26.2d
    sub v27.2d, v27.2d, v24.2d
    ldr q24, [x1, #6272]
    add v21.2d, v21.2d, v25.2d
    fmov d25, x28
    mov v25.d[1], x29
    ldp x28, x29, [x3, #-272]
    sub v23.2d, v23.2d, v25.2d
    add v25.2d, v23.2d, v18.2d
    str q25, [x2, #496]
    ldr q23, [x0, #4944]
    add v18.2d, v29.2d, v23.2d
    str q18, [x0, #336]
    ldr q29, [x1, #368]
    fmov d25, x26
    ldr q23, [x1, #928]
    add v18.2d, v22.2d, v27.2d
    mov v25.d[1], x27
    ldp x26, x27, [x3, #432]
    add x26, x26, x28
    add x27, x27, x29
    sub v28.2d, v28.2d, v25.2d
    smsubl x28, w16, w23, x26
    str q28, [x2, #640]
    smsubl x29, w17, w23, x27
    smsubl x28, w15, w24, x28
    ldr q25, [x1, #1216]
    sub v28.2d, v20.2d, v24.2d
    ldr q20, [x1, #1776]
    add v31.2d, v31.2d, v27.2d
    add v24.2d, v19.2d, v28.2d
    ldr q27, [x1, #2064]
    str q26, [x0, #1776]
    add v30.2d, v30.2d, v28.2d
    smsubl x29, w16, w24, x29
    ldp w23, w24, [x2, #120]
    ldr q26, [x1, #80]
    add v19.2d, v31.2d, v19.2d
    smsubl x28, w19, w23, x28
    ldr q28, [x1, #2624]
    ldr q31, [x1, #2912]
    add v30.2d, v30.2d, v22.2d
    smsubl x29, w20, w23, x29
    ldr q22, [x0, #5232]
    add v18.2d, v18.2d, v22.2d
    str q18, [x0, #624]
    sub v22.2d, v19.2d, v21.2d
    ldr q18, [x1, #3472]
    smsubl x28, w17, w24, x28
    sub v19.2d, v30.2d, v21.2d
    smsubl x29, w19, w24, x29
    ldr q30, [x1, #3760]
    add v21.2d, v29.2d, v23.2d
    str q24, [x0, #1488]
    ldp w23, w24, [x2, #104]
    smsubl x28, w21, w23, x28
    ldr q29, [x1, #4320]
    sub v20.2d, v21.2d, v20.2d
    sub v23.2d, v21.2d, v27.2d
    ldr q24, [x1, #4608]
    smsubl x29, w22, w23, x29
    smlal2 v22.2d, v0.4s, v10.4s
    add v21.2d, v20.2d, v26.2d
    smsubl x28, w20, w24, x28
    add v27.2d, v25.2d, v28.2d
    ldr q25, [x1, #5168]
    smlal v22.2d, v0.2s, v10.2s
    add v28.2d, v26.2d, v27.2d
    smsubl x29, w21, w24, x29
    smlal2 v22.2d, v1.4s, v9.4s
    ldr q26, [x1, #5456]
    add v31.2d, v31.2d, v18.2d
    smlal v22.2d, v1.2s, v9.2s
    ldp w23, w24, [x2, #88]
    add v18.2d, v30.2d, v27.2d
    smsubl x26, w4, w23, x26
    ldr q27, [x1, #6016]
    smlal2 v19.2d, v2.4s, v17.4s
    smsubl x27, w5, w23, x27
    smlal v19.2d, v2.2s, v17.2s
    smsubl x28, w22, w24, x28
    sub v29.2d, v31.2d, v29.2d
    sub v31.2d, v31.2d, v24.2d
    ldr q24, [x0, #4976]
    add v21.2d, v21.2d, v24.2d
    str q21, [x0, #368]
    ldr q21, [x1, #6304]
    smsubl x27, w4, w24, x27
    smlal2 v19.2d, v3.4s, v16.4s
    add v24.2d, v31.2d, v30.2d
    smlal v19.2d, v3.2s, v16.2s
    sub v30.2d, v28.2d, v25.2d
    ldp w23, w24, [x2, #72]
    add v28.2d, v23.2d, v30.2d
    smlal2 v19.2d, v4.4s, v15.4s
    smsubl x26, w6, w23, x26
    add v25.2d, v26.2d, v27.2d
    smlal v19.2d, v4.2s, v15.2s
    ldr q26, [x1, #640]
    smlal2 v19.2d, v5.4s, v14.4s
    str q24, [x0, #1808]
    smlal v19.2d, v5.2s, v14.2s
    ldr q27, [x1, #784]
    sub v24.2d, v18.2d, v21.2d
    ldr q18, [x1, #1488]
    smlal2 v19.2d, v6.4s, v13.4s
    add v20.2d, v20.2d, v30.2d
    smsubl x27, w7, w23, x27
    smlal v19.2d, v6.2s, v13.2s
    ldr q21, [x1, #1632]
    add v30.2d, v29.2d, v24.2d
    smsubl x26, w5, w24, x26
    smsubl x27, w6, w24, x27
    add v31.2d, v31.2d, v24.2d
    ldr q24, [x0, #5264]
    add v28.2d, v28.2d, v24.2d
    str q28, [x0, #656]
    add v20.2d, v20.2d, v29.2d
    smlal2 v19.2d, v7.4s, v12.4s
    ldr q24, [x1, #2336]
    smlal v19.2d, v7.2s, v12.2s
    ldp w23, w24, [x2, #56]
    ldr q28, [x1, #2480]
    smsubl x26, w8, w23, x26
    add v31.2d, v31.2d, v23.2d
    ldr q29, [x1, #3184]
    smsubl x27, w9, w23, x27
    sub v20.2d, v20.2d, v25.2d
    ldr q23, [x1, #3328]
    sub v31.2d, v31.2d, v25.2d
    str q30, [x0, #1520]
    smlal2 v19.2d, v8.4s, v11.4s
    ldr q30, [x1, #4032]
    smsubl x26, w7, w24, x26
    add v27.2d, v27.2d, v18.2d
    ldr q25, [x1, #4176]
    smlal v19.2d, v8.2s, v11.2s
    sub v18.2d, v27.2d, v24.2d
    smsubl x27, w8, w24, x27
    ldr q24, [x1, #4880]
    ldp w23, w24, [x2, #40]
    sub v27.2d, v27.2d, v28.2d
    ldr q28, [x1, #7184]
    add v22.2d, v22.2d, v28.2d
    str q22, [x0, #912]
    smsubl x26, w10, w23, x26
    ldr q22, [x1, #5024]
    str q19, [x0, #1200]
    smlal2 v20.2d, v0.4s, v11.4s
    add v28.2d, v18.2d, v26.2d
    smsubl x27, w11, w23, x27
    add v21.2d, v21.2d, v29.2d
    smsubl x26, w9, w24, x26
    ldr q19, [x1, #5728]
    add v29.2d, v26.2d, v21.2d
    smlal v20.2d, v0.2s, v11.2s
    smsubl x27, w10, w24, x27
    smlal2 v20.2d, v1.4s, v10.4s
    add v26.2d, v23.2d, v30.2d
    smlal v20.2d, v1.2s, v10.2s
    ldp w23, w24, [x2, #24]
    ldr q23, [x1, #6720]
    add v30.2d, v25.2d, v21.2d
    smsubl x26, w12, w23, x26
    smlal2 v20.2d, v2.4s, v9.4s
    smlal v20.2d, v2.2s, v9.2s
    sub v21.2d, v26.2d, v24.2d
    smsubl x27, w13, w23, x27
    ldr q24, [x2, #4256]
    add v28.2d, v28.2d, v24.2d
    str q28, [x2, #224]
    sub v26.2d, v26.2d, v22.2d
    smsubl x26, w11, w24, x26
    smlal2 v31.2d, v3.4s, v17.4s
    add v24.2d, v26.2d, v25.2d
    smlal v31.2d, v3.2s, v17.2s
    sub v28.2d, v29.2d, v19.2d
    smsubl x27, w12, w24, x27
    add v25.2d, v27.2d, v28.2d
    smlal2 v31.2d, v4.4s, v16.4s
    sub v19.2d, v30.2d, v23.2d
    ldp w23, w24, [x2, #8]
    smlal v31.2d, v4.2s, v16.2s
    ldr q22, [x1, #1248]
    add v29.2d, v21.2d, v19.2d
    smlal2 v31.2d, v5.4s, v15.4s
    ldr q30, [x1, #960]
    str q24, [x2, #944]
    add v23.2d, v18.2d, v28.2d
    smlal v31.2d, v5.2s, v15.2s
    smsubl x26, w14, w23, x26
    add v24.2d, v26.2d, v19.2d
    smlal2 v31.2d, v6.4s, v14.4s
    add v26.2d, v23.2d, v21.2d
    smsubl x27, w15, w23, x27
    ldr q19, [x1, #400]
    smsubl x26, w13, w24, x26
    smlal v31.2d, v6.2s, v14.2s
    ldr q23, [x1, #2944]
    add v18.2d, v24.2d, v27.2d
    ldr q28, [x2, #4400]
    add v21.2d, v25.2d, v28.2d
    str q21, [x2, #368]
    smsubl x27, w14, w24, x27
    smlal2 v31.2d, v7.4s, v13.4s
    ldr q28, [x1, #1808]
    ldr q24, [x1, #2096]
    ldr q21, [x1, #3504]
    str q29, [x2, #800]
    smlal v31.2d, v7.2s, v13.2s
    ldr q25, [x1, #3792]
    smlal2 v31.2d, v8.4s, v12.4s
    add v19.2d, v19.2d, v30.2d
    ldr q27, [x1, #112]
    ldr q29, [x1, #2656]
    smlal v31.2d, v8.2s, v12.2s
    ldr q30, [x1, #4352]
    str q31, [x0, #1232]
    ldr q31, [x1, #7216]
    add v20.2d, v20.2d, v31.2d
    str q20, [x0, #944]
    sub v28.2d, v19.2d, v28.2d
    ldr q20, [x1, #4640]
    sub v19.2d, v19.2d, v24.2d
    ldr q31, [x1, #5200]
    add v22.2d, v22.2d, v29.2d
    ldr q24, [x1, #5488]
    add v23.2d, v23.2d, v21.2d
    ldr q29, [x1, #6048]
    add v21.2d, v28.2d, v27.2d
    add v27.2d, v27.2d, v22.2d
    add v22.2d, v25.2d, v22.2d
    sub v30.2d, v23.2d, v30.2d
    sub v23.2d, v23.2d, v20.2d
    ldr q20, [x1, #6336]
    add v25.2d, v23.2d, v25.2d
    sub v27.2d, v27.2d, v31.2d
    fmov d31, x28
    mov v31.d[1], x29
    ldp x28, x29, [x3, #-256]
    sub v18.2d, v18.2d, v31.2d
    str q18, [x2, #656]
    ldr q31, [x0, #5008]
    add v18.2d, v21.2d, v31.2d
    str q18, [x0, #400]
    ldr q21, [x1, #432]
    ldr q31, [x1, #7632]
    fmov d18, x26
    add v24.2d, v24.2d, v29.2d
    ldr q29, [x1, #992]
    sub v22.2d, v22.2d, v20.2d
    add v20.2d, v19.2d, v27.2d
    mov v18.d[1], x27
    ldp x26, x27, [x3, #448]
    add x26, x26, x28
    add x27, x27, x29
    smsubl x28, w16, w23, x26
    sub v26.2d, v26.2d, v18.2d
    add v18.2d, v26.2d, v31.2d
    str q18, [x2, #512]
    smsubl x29, w17, w23, x27
    smsubl x28, w15, w24, x28
    ldr q18, [x1, #1280]
    ldr q26, [x1, #1840]
    add v28.2d, v28.2d, v27.2d
    add v31.2d, v30.2d, v22.2d
    ldr q27, [x1, #2128]
    str q25, [x0, #1840]
    add v23.2d, v23.2d, v22.2d
    smsubl x29, w16, w24, x29
    ldp w23, w24, [x2, #24]
    ldr q25, [x1, #144]
    add v28.2d, v28.2d, v30.2d
    smsubl x28, w14, w23, x28
    ldr q22, [x1, #2688]
    ldr q30, [x1, #2976]
    add v23.2d, v23.2d, v19.2d
    smsubl x29, w15, w23, x29
    ldr q19, [x0, #5296]
    add v20.2d, v20.2d, v19.2d
    str q20, [x0, #688]
    sub v19.2d, v28.2d, v24.2d
    ldr q20, [x1, #3536]
    smsubl x28, w13, w24, x28
    sub v23.2d, v23.2d, v24.2d
    smsubl x29, w14, w24, x29
    ldr q28, [x1, #3824]
    add v24.2d, v21.2d, v29.2d
    str q31, [x0, #1552]
    ldp w23, w24, [x2, #40]
    smsubl x28, w12, w23, x28
    ldr q21, [x1, #4384]
    sub v26.2d, v24.2d, v26.2d
    sub v27.2d, v24.2d, v27.2d
    ldr q29, [x1, #4672]
    smsubl x29, w13, w23, x29
    smlal2 v19.2d, v0.4s, v12.4s
    add v31.2d, v26.2d, v25.2d
    smsubl x28, w11, w24, x28
    add v18.2d, v18.2d, v22.2d
    ldr q24, [x1, #5232]
    smlal v19.2d, v0.2s, v12.2s
    add v25.2d, v25.2d, v18.2d
    smsubl x29, w12, w24, x29
    smlal2 v19.2d, v1.4s, v11.4s
    ldr q22, [x1, #5520]
    add v30.2d, v30.2d, v20.2d
    smlal v19.2d, v1.2s, v11.2s
    ldp w23, w24, [x2, #56]
    add v18.2d, v28.2d, v18.2d
    smsubl x28, w10, w23, x28
    ldr q20, [x1, #6080]
    smlal2 v19.2d, v2.4s, v10.4s
    smsubl x29, w11, w23, x29
    smlal v19.2d, v2.2s, v10.2s
    smsubl x28, w9, w24, x28
    sub v21.2d, v30.2d, v21.2d
    sub v30.2d, v30.2d, v29.2d
    ldr q29, [x0, #5040]
    add v31.2d, v31.2d, v29.2d
    str q31, [x0, #432]
    ldr q29, [x1, #6368]
    smsubl x29, w10, w24, x29
    smlal2 v19.2d, v3.4s, v9.4s
    add v31.2d, v30.2d, v28.2d
    smlal v19.2d, v3.2s, v9.2s
    sub v28.2d, v25.2d, v24.2d
    ldp w23, w24, [x2, #72]
    add v25.2d, v27.2d, v28.2d
    smlal2 v23.2d, v4.4s, v17.4s
    smsubl x28, w8, w23, x28
    add v22.2d, v22.2d, v20.2d
    smlal v23.2d, v4.2s, v17.2s
    ldr q24, [x1, #656]
    smlal2 v23.2d, v5.4s, v16.4s
    str q31, [x0, #1872]
    smlal v23.2d, v5.2s, v16.2s
    ldr q31, [x1, #800]
    sub v18.2d, v18.2d, v29.2d
    ldr q20, [x1, #1504]
    smlal2 v23.2d, v6.4s, v15.4s
    add v28.2d, v26.2d, v28.2d
    smsubl x29, w9, w23, x29
    smlal v23.2d, v6.2s, v15.2s
    ldr q29, [x1, #1648]
    add v26.2d, v21.2d, v18.2d
    smsubl x28, w7, w24, x28
    smsubl x29, w8, w24, x29
    add v18.2d, v30.2d, v18.2d
    ldr q30, [x0, #5328]
    add v25.2d, v25.2d, v30.2d
    str q25, [x0, #720]
    add v28.2d, v28.2d, v21.2d
    smlal2 v23.2d, v7.4s, v14.4s
    ldr q25, [x1, #2352]
    smlal v23.2d, v7.2s, v14.2s
    ldp w23, w24, [x2, #88]
    ldr q30, [x1, #2496]
    smsubl x28, w6, w23, x28
    add v18.2d, v18.2d, v27.2d
    ldr q21, [x1, #3200]
    smsubl x29, w7, w23, x29
    sub v28.2d, v28.2d, v22.2d
    ldr q27, [x1, #3344]
    sub v18.2d, v18.2d, v22.2d
    str q26, [x0, #1584]
    smlal2 v23.2d, v8.4s, v13.4s
    ldr q22, [x1, #4048]
    smsubl x28, w5, w24, x28
    add v31.2d, v31.2d, v20.2d
    ldr q26, [x1, #4192]
    smlal v23.2d, v8.2s, v13.2s
    sub v25.2d, v31.2d, v25.2d
    smsubl x29, w6, w24, x29
    ldr q20, [x1, #4896]
    ldp w23, w24, [x2, #104]
    sub v31.2d, v31.2d, v30.2d
    ldr q30, [x1, #7248]
    add v19.2d, v19.2d, v30.2d
    str q19, [x0, #976]
    smsubl x28, w4, w23, x28
    ldr q19, [x1, #5040]
    str q23, [x0, #1264]
    smlal2 v28.2d, v0.4s, v13.4s
    add v30.2d, v25.2d, v24.2d
    smsubl x29, w5, w23, x29
    add v23.2d, v29.2d, v21.2d
    smsubl x26, w22, w24, x26
    ldr q29, [x1, #5744]
    add v21.2d, v24.2d, v23.2d
    smlal v28.2d, v0.2s, v13.2s
    smsubl x29, w4, w24, x29
    smlal2 v28.2d, v1.4s, v12.4s
    add v27.2d, v27.2d, v22.2d
    smlal v28.2d, v1.2s, v12.2s
    ldp w23, w24, [x2, #120]
    ldr q24, [x1, #6736]
    add v22.2d, v26.2d, v23.2d
    smsubl x26, w21, w23, x26
    smlal2 v28.2d, v2.4s, v11.4s
    smlal v28.2d, v2.2s, v11.2s
    sub v23.2d, v27.2d, v20.2d
    smsubl x27, w22, w23, x27
    ldr q20, [x2, #4272]
    add v30.2d, v30.2d, v20.2d
    str q30, [x2, #240]
    sub v27.2d, v27.2d, v19.2d
    smsubl x26, w20, w24, x26
    smlal2 v28.2d, v3.4s, v10.4s
    add v20.2d, v27.2d, v26.2d
    smlal v28.2d, v3.2s, v10.2s
    sub v30.2d, v21.2d, v29.2d
    smsubl x27, w21, w24, x27
    add v26.2d, v31.2d, v30.2d
    smlal2 v28.2d, v4.4s, v9.4s
    ldp w23, w24, [x2, #136]
    sub v19.2d, v22.2d, v24.2d
    smlal v28.2d, v4.2s, v9.2s
    ldr q21, [x1, #1312]
    add v22.2d, v23.2d, v19.2d
    smlal2 v18.2d, v5.4s, v17.4s
    ldr q29, [x1, #1024]
    str q20, [x2, #960]
    add v25.2d, v25.2d, v30.2d
    smsubl x26, w19, w23, x26
    smlal v18.2d, v5.2s, v17.2s
    add v20.2d, v27.2d, v19.2d
    smsubl x27, w20, w23, x27
    add v24.2d, v25.2d, v23.2d
    smlal2 v18.2d, v6.4s, v16.4s
    smsubl x26, w17, w24, x26
    add v30.2d, v20.2d, v31.2d
    smlal v18.2d, v6.2s, v16.2s
    ldr q27, [x2, #4416]
    add v19.2d, v26.2d, v27.2d
    str q19, [x2, #384]
    smsubl x27, w19, w24, x27
    smlal2 v18.2d, v7.4s, v15.4s
    ldr q27, [x1, #1872]
    ldr q19, [x1, #2160]
    str q22, [x2, #816]
    ldr q25, [x1, #464]
    smlal v18.2d, v7.2s, v15.2s
    ldr q23, [x1, #3008]
    ldr q26, [x1, #3568]
    smlal2 v18.2d, v8.4s, v14.4s
    ldr q20, [x1, #3856]
    smlal v18.2d, v8.2s, v14.2s
    ldr q31, [x1, #176]
    ldr q22, [x1, #2720]
    add v25.2d, v25.2d, v29.2d
    ldr q29, [x1, #7280]
    add v28.2d, v28.2d, v29.2d
    str q28, [x0, #1008]
    str q18, [x0, #1296]
    ldr q28, [x1, #4416]
    sub v27.2d, v25.2d, v27.2d
    ldr q29, [x1, #4704]
    sub v25.2d, v25.2d, v19.2d
    ldr q18, [x1, #5264]
    add v21.2d, v21.2d, v22.2d
    ldr q19, [x1, #5552]
    ldr q22, [x1, #6112]
    add v23.2d, v23.2d, v26.2d
    ldr q26, [x1, #7648]
    sub v28.2d, v23.2d, v28.2d
    sub v23.2d, v23.2d, v29.2d
    add v29.2d, v27.2d, v31.2d
    add v31.2d, v31.2d, v21.2d
    add v21.2d, v20.2d, v21.2d
    add v20.2d, v23.2d, v20.2d
    sub v31.2d, v31.2d, v18.2d
    ldr q18, [x1, #6400]
    add v19.2d, v19.2d, v22.2d
    fmov d22, x28
    mov v22.d[1], x29
    ldp x28, x29, [x3, #-240]
    sub v24.2d, v24.2d, v22.2d
    add v22.2d, v24.2d, v26.2d
    str q22, [x2, #528]
    ldr q24, [x0, #5072]
    add v26.2d, v29.2d, v24.2d
    str q26, [x0, #464]
    ldr q22, [x1, #496]
    fmov d29, x26
    ldr q26, [x1, #1056]
    add v24.2d, v25.2d, v31.2d
    mov v29.d[1], x27
    ldp x26, x27, [x3, #464]
    add x26, x26, x28
    add x27, x27, x29
    sub v30.2d, v30.2d, v29.2d
    smsubl x28, w21, w23, x26
    str q30, [x2, #672]
    smsubl x29, w22, w23, x27
    smsubl x28, w20, w24, x28
    ldr q29, [x1, #1344]
    sub v21.2d, v21.2d, v18.2d
    ldr q30, [x1, #1904]
    add v27.2d, v27.2d, v31.2d
    add v18.2d, v28.2d, v21.2d
    ldr q31, [x1, #2192]
    str q20, [x0, #1904]
    add v20.2d, v23.2d, v21.2d
    smsubl x29, w21, w24, x29
    ldp w23, w24, [x2, #120]
    ldr q23, [x1, #208]
    add v27.2d, v27.2d, v28.2d
    smsubl x26, w4, w23, x26
    ldr q21, [x1, #2752]
    ldr q28, [x1, #3040]
    add v20.2d, v20.2d, v25.2d
    smsubl x27, w5, w23, x27
    ldr q25, [x0, #5360]
    add v24.2d, v24.2d, v25.2d
    str q24, [x0, #752]
    sub v25.2d, v27.2d, v19.2d
    ldr q24, [x1, #3600]
    smsubl x28, w22, w24, x28
    sub v27.2d, v20.2d, v19.2d
    smsubl x27, w4, w24, x27
    ldr q20, [x1, #3888]
    add v19.2d, v22.2d, v26.2d
    str q18, [x0, #1616]
    ldp w23, w24, [x2, #104]
    smsubl x26, w6, w23, x26
    ldr q22, [x1, #4448]
    sub v26.2d, v19.2d, v30.2d
    sub v18.2d, v19.2d, v31.2d
    ldr q30, [x1, #4736]
    smsubl x27, w7, w23, x27
    smlal2 v25.2d, v0.4s, v14.4s
    add v19.2d, v26.2d, v23.2d
    smsubl x26, w5, w24, x26
    add v31.2d, v29.2d, v21.2d
    ldr q29, [x1, #5296]
    smlal v25.2d, v0.2s, v14.2s
    add v21.2d, v23.2d, v31.2d
    smsubl x27, w6, w24, x27
    smlal2 v25.2d, v1.4s, v13.4s
    ldr q23, [x1, #5584]
    add v28.2d, v28.2d, v24.2d
    smlal v25.2d, v1.2s, v13.2s
    ldp w23, w24, [x2, #88]
    add v31.2d, v20.2d, v31.2d
    smsubl x26, w8, w23, x26
    ldr q24, [x1, #6144]
    smlal2 v25.2d, v2.4s, v12.4s
    smsubl x27, w9, w23, x27
    smlal v25.2d, v2.2s, v12.2s
    smsubl x26, w7, w24, x26
    sub v22.2d, v28.2d, v22.2d
    sub v28.2d, v28.2d, v30.2d
    ldr q30, [x0, #5104]
    add v19.2d, v19.2d, v30.2d
    str q19, [x0, #496]
    ldr q19, [x1, #6432]
    smsubl x27, w8, w24, x27
    smlal2 v25.2d, v3.4s, v11.4s
    add v30.2d, v28.2d, v20.2d
    smlal v25.2d, v3.2s, v11.2s
    sub v20.2d, v21.2d, v29.2d
    ldp w23, w24, [x2, #72]
    add v21.2d, v18.2d, v20.2d
    smlal2 v25.2d, v4.4s, v10.4s
    smsubl x26, w10, w23, x26
    add v29.2d, v23.2d, v24.2d
    smlal v25.2d, v4.2s, v10.2s
    ldr q23, [x1, #672]
    smlal2 v25.2d, v5.4s, v9.4s
    str q30, [x0, #1936]
    smlal v25.2d, v5.2s, v9.2s
    ldr q24, [x1, #816]
    sub v31.2d, v31.2d, v19.2d
    ldr q30, [x1, #1520]
    smlal2 v27.2d, v6.4s, v17.4s
    add v20.2d, v26.2d, v20.2d
    smsubl x27, w11, w23, x27
    smlal v27.2d, v6.2s, v17.2s
    ldr q19, [x1, #1664]
    add v26.2d, v22.2d, v31.2d
    smsubl x26, w9, w24, x26
    smsubl x27, w10, w24, x27
    add v28.2d, v28.2d, v31.2d
    ldr q31, [x0, #5392]
    add v21.2d, v21.2d, v31.2d
    str q21, [x0, #784]
    add v20.2d, v20.2d, v22.2d
    smlal2 v27.2d, v7.4s, v16.4s
    ldr q31, [x1, #2368]
    smlal v27.2d, v7.2s, v16.2s
    ldp w23, w24, [x2, #56]
    ldr q21, [x1, #2512]
    smsubl x26, w12, w23, x26
    add v28.2d, v28.2d, v18.2d
    ldr q22, [x1, #3216]
    smsubl x27, w13, w23, x27
    sub v20.2d, v20.2d, v29.2d
    ldr q18, [x1, #3360]
    sub v28.2d, v28.2d, v29.2d
    str q26, [x0, #1648]
    smlal2 v27.2d, v8.4s, v15.4s
    ldr q29, [x1, #4064]
    smsubl x26, w11, w24, x26
    add v26.2d, v24.2d, v30.2d
    ldr q24, [x1, #4208]
    smlal v27.2d, v8.2s, v15.2s
    sub v30.2d, v26.2d, v31.2d
    smsubl x27, w12, w24, x27
    ldr q31, [x1, #4912]
    ldp w23, w24, [x2, #40]
    sub v21.2d, v26.2d, v21.2d
    ldr q26, [x1, #7312]
    add v25.2d, v25.2d, v26.2d
    str q25, [x0, #1040]
    smsubl x26, w14, w23, x26
    ldr q25, [x1, #5056]
    str q27, [x0, #1328]
    smlal2 v20.2d, v0.4s, v15.4s
    add v26.2d, v30.2d, v23.2d
    smsubl x27, w15, w23, x27
    add v19.2d, v19.2d, v22.2d
    smsubl x26, w13, w24, x26
    ldr q27, [x1, #5760]
    add v23.2d, v23.2d, v19.2d
    smlal v20.2d, v0.2s, v15.2s
    smsubl x27, w14, w24, x27
    smlal2 v20.2d, v1.4s, v14.4s
    add v22.2d, v18.2d, v29.2d
    smlal v20.2d, v1.2s, v14.2s
    ldp w23, w24, [x2, #24]
    ldr q29, [x1, #6752]
    add v18.2d, v24.2d, v19.2d
    smsubl x26, w16, w23, x26
    smlal2 v20.2d, v2.4s, v13.4s
    smlal v20.2d, v2.2s, v13.2s
    sub v19.2d, v22.2d, v31.2d
    smsubl x27, w17, w23, x27
    ldr q31, [x2, #4288]
    add v26.2d, v26.2d, v31.2d
    str q26, [x2, #256]
    sub v31.2d, v22.2d, v25.2d
    smsubl x26, w15, w24, x26
    smlal2 v20.2d, v3.4s, v12.4s
    add v26.2d, v31.2d, v24.2d
    smlal v20.2d, v3.2s, v12.2s
    sub v22.2d, v23.2d, v27.2d
    smsubl x27, w16, w24, x27
    add v25.2d, v21.2d, v22.2d
    smlal2 v20.2d, v4.4s, v11.4s
    sub v23.2d, v18.2d, v29.2d
    ldp w23, w24, [x2, #8]
    smlal v20.2d, v4.2s, v11.2s
    ldr q27, [x1, #1376]
    add v24.2d, v19.2d, v23.2d
    smlal2 v20.2d, v5.4s, v10.4s
    ldr q18, [x1, #1088]
    str q26, [x2, #976]
    add v29.2d, v30.2d, v22.2d
    smlal v20.2d, v5.2s, v10.2s
    smsubl x26, w19, w23, x26
    add v26.2d, v31.2d, v23.2d
    smlal2 v20.2d, v6.4s, v9.4s
    add v22.2d, v29.2d, v19.2d
    smsubl x27, w20, w23, x27
    ldr q30, [x1, #528]
    smsubl x26, w17, w24, x26
    smlal v20.2d, v6.2s, v9.2s
    ldr q29, [x1, #3072]
    add v31.2d, v26.2d, v21.2d
    ldr q23, [x2, #4432]
    add v19.2d, v25.2d, v23.2d
    str q19, [x2, #400]
    smsubl x27, w19, w24, x27
    smlal2 v28.2d, v7.4s, v17.4s
    ldr q23, [x1, #1936]
    ldr q19, [x1, #2224]
    ldr q25, [x1, #3632]
    str q24, [x2, #832]
    smlal v28.2d, v7.2s, v17.2s
    ldr q26, [x1, #3920]
    smlal2 v28.2d, v8.4s, v16.4s
    add v24.2d, v30.2d, v18.2d
    ldr q21, [x1, #240]
    ldr q30, [x1, #2784]
    smlal v28.2d, v8.2s, v16.2s
    ldr q18, [x1, #4480]
    str q28, [x0, #1360]
    ldr q28, [x1, #7344]
    add v20.2d, v20.2d, v28.2d
    str q20, [x0, #1072]
    sub v23.2d, v24.2d, v23.2d
    ldr q20, [x1, #4768]
    sub v24.2d, v24.2d, v19.2d
    ldr q28, [x1, #5328]
    add v30.2d, v27.2d, v30.2d
    ldr q19, [x1, #5616]
    add v27.2d, v23.2d, v21.2d
    add v21.2d, v21.2d, v30.2d
    add v29.2d, v29.2d, v25.2d
    ldr q25, [x1, #6176]
    add v30.2d, v26.2d, v30.2d
    sub v18.2d, v29.2d, v18.2d
    sub v29.2d, v29.2d, v20.2d
    ldr q20, [x1, #6464]
    add v26.2d, v29.2d, v26.2d
    sub v21.2d, v21.2d, v28.2d
    fmov d28, x28
    mov v28.d[1], x29
    ldp x28, x29, [x3, #-224]
    sub v31.2d, v31.2d, v28.2d
    str q31, [x2, #688]
    ldr q28, [x0, #5136]
    add v31.2d, v27.2d, v28.2d
    str q31, [x0, #528]
    ldr q27, [x1, #7664]
    ldr q31, [x1, #1120]
    fmov d28, x26
    mov v28.d[1], x27
    ldp x26, x27, [x3, #480]
    add x26, x26, x28
    add x27, x27, x29
    smsubl x28, w21, w23, x26
    sub v22.2d, v22.2d, v28.2d
    smsubl x29, w22, w23, x27
    add v28.2d, v22.2d, v27.2d
    str q28, [x2, #544]
    smsubl x28, w20, w24, x28
    smsubl x29, w21, w24, x29
    add v22.2d, v24.2d, v21.2d
    ldr q27, [x1, #1968]
    add v19.2d, v19.2d, v25.2d
    ldr q28, [x1, #2816]
    sub v30.2d, v30.2d, v20.2d
    add v23.2d, v23.2d, v21.2d
    ldr q25, [x1, #3664]
    add v20.2d, v18.2d, v30.2d
    ldp w23, w24, [x2, #24]
    str q26, [x0, #1968]
    smsubl x28, w19, w23, x28
    ldr q21, [x1, #4512]
    add v29.2d, v29.2d, v30.2d
    smsubl x29, w20, w23, x29
    smsubl x28, w17, w24, x28
    ldr q26, [x1, #272]
    add v23.2d, v23.2d, v18.2d
    ldr q30, [x1, #5360]
    smsubl x29, w19, w24, x29
    add v18.2d, v29.2d, v24.2d
    ldr q29, [x0, #5424]
    add v24.2d, v22.2d, v29.2d
    str q24, [x0, #816]
    sub v22.2d, v23.2d, v19.2d
    ldp w23, w24, [x2, #40]
    smsubl x28, w16, w23, x28
    sub v24.2d, v18.2d, v19.2d
    ldr q29, [x1, #6208]
    sub v23.2d, v31.2d, v27.2d
    smsubl x29, w17, w23, x29
    add v18.2d, v23.2d, v26.2d
    smsubl x28, w15, w24, x28
    str q20, [x0, #1680]
    add v19.2d, v26.2d, v28.2d
    sub v20.2d, v25.2d, v21.2d
    smsubl x29, w16, w24, x29
    sub v26.2d, v19.2d, v30.2d
    smlal2 v22.2d, v0.4s, v16.4s
    ldp w23, w24, [x2, #56]
    smlal v22.2d, v0.2s, v16.2s
    ldr q27, [x1, #688]
    add v30.2d, v31.2d, v26.2d
    ldr q21, [x0, #5168]
    add v19.2d, v18.2d, v21.2d
    str q19, [x0, #560]
    smlal2 v22.2d, v1.4s, v15.4s
    smsubl x28, w14, w23, x28
    smlal v22.2d, v1.2s, v15.2s
    ldr q18, [x1, #832]
    add v21.2d, v20.2d, v28.2d
    ldr q19, [x1, #1536]
    add v26.2d, v23.2d, v26.2d
    smsubl x29, w15, w23, x29
    str q25, [x0, #2000]
    add v23.2d, v25.2d, v28.2d
    smlal2 v22.2d, v2.4s, v14.4s
    smsubl x28, w13, w24, x28
    ldr q25, [x1, #1680]
    smlal v22.2d, v2.2s, v14.2s
    add v26.2d, v26.2d, v20.2d
    smsubl x29, w14, w24, x29
    ldr q28, [x1, #2384]
    smlal2 v22.2d, v3.4s, v13.4s
    ldr q20, [x1, #2528]
    ldp w23, w24, [x2, #72]
    add v23.2d, v23.2d, v31.2d
    ldr q31, [x0, #5456]
    add v30.2d, v30.2d, v31.2d
    str q30, [x0, #848]
    sub v31.2d, v26.2d, v29.2d
    smlal v22.2d, v3.2s, v13.2s
    sub v30.2d, v23.2d, v29.2d
    smsubl x28, w12, w23, x28
    smsubl x29, w13, w23, x29
    str q21, [x0, #1712]
    smlal2 v22.2d, v4.4s, v12.4s
    smsubl x28, w11, w24, x28
    smsubl x29, w12, w24, x29
    ldr q26, [x1, #3232]
    smlal v22.2d, v4.2s, v12.2s
    ldp w23, w24, [x2, #88]
    smlal2 v22.2d, v5.4s, v11.4s
    ldr q23, [x1, #3376]
    smlal v22.2d, v5.2s, v11.2s
    smlal2 v22.2d, v6.4s, v10.4s
    add v19.2d, v18.2d, v19.2d
    smsubl x28, w10, w23, x28
    smlal v22.2d, v6.2s, v10.2s
    ldr q29, [x1, #4080]
    ldr q18, [x1, #4224]
    smsubl x29, w11, w23, x29
    smlal2 v22.2d, v7.4s, v9.4s
    smlal v22.2d, v7.2s, v9.2s
    sub v28.2d, v19.2d, v28.2d
    smlal2 v24.2d, v8.4s, v17.4s
    ldr q21, [x1, #4928]
    smlal v24.2d, v8.2s, v17.2s
    smsubl x28, w9, w24, x28
    smsubl x29, w10, w24, x29
    sub v19.2d, v19.2d, v20.2d
    ldr q20, [x1, #7376]
    add v22.2d, v22.2d, v20.2d
    str q22, [x0, #1104]
    ldr q20, [x1, #5072]
    str q24, [x0, #1392]
    smlal2 v31.2d, v0.4s, v17.4s
    ldp w23, w24, [x2, #104]
    add v22.2d, v28.2d, v27.2d
    smsubl x28, w8, w23, x28
    add v24.2d, v25.2d, v26.2d
    smlal v31.2d, v0.2s, v17.2s
    ldr q25, [x1, #5776]
    add v26.2d, v27.2d, v24.2d
    smsubl x29, w9, w23, x29
    smsubl x28, w7, w24, x28
    smlal2 v31.2d, v1.4s, v16.4s
    add v27.2d, v23.2d, v29.2d
    smsubl x29, w8, w24, x29
    smlal v31.2d, v1.2s, v16.2s
    ldr q23, [x1, #6768]
    add v29.2d, v18.2d, v24.2d
    ldp w23, w24, [x2, #120]
    smlal2 v31.2d, v2.4s, v15.4s
    smsubl x28, w6, w23, x28
    ldr q24, [x2, #4304]
    add v22.2d, v22.2d, v24.2d
    str q22, [x2, #272]
    smlal v31.2d, v2.2s, v15.2s
    sub v24.2d, v27.2d, v21.2d
    smsubl x29, w7, w23, x29
    sub v22.2d, v27.2d, v20.2d
    smsubl x28, w5, w24, x28
    smlal2 v31.2d, v3.4s, v14.4s
    add v21.2d, v22.2d, v18.2d
    sub v26.2d, v26.2d, v25.2d
    smsubl x29, w6, w24, x29
    smlal v31.2d, v3.2s, v14.2s
    add v25.2d, v19.2d, v26.2d
    smlal2 v31.2d, v4.4s, v13.4s
    ldp w23, w24, [x2, #136]
    sub v27.2d, v29.2d, v23.2d
    smsubl x28, w4, w23, x28
    smlal v31.2d, v4.2s, v13.2s
    add v18.2d, v24.2d, v27.2d
    smlal2 v31.2d, v5.4s, v12.4s
    str q21, [x2, #992]
    smsubl x29, w5, w23, x29
    add v29.2d, v28.2d, v26.2d
    add v20.2d, v22.2d, v27.2d
    smsubl x26, w22, w24, x26
    smlal v31.2d, v5.2s, v12.2s
    add v22.2d, v29.2d, v24.2d
    smlal2 v31.2d, v6.4s, v11.4s
    smsubl x29, w4, w24, x29
    add v21.2d, v20.2d, v19.2d
    smlal v31.2d, v6.2s, v11.2s
    smlal2 v31.2d, v7.4s, v10.4s
    ldr q23, [x2, #4448]
    add v28.2d, v25.2d, v23.2d
    str q28, [x2, #416]
    str q18, [x2, #848]
    smlal v31.2d, v7.2s, v10.2s
    str q30, [x0, #1424]
    smlal2 v31.2d, v8.4s, v9.4s
    smlal v31.2d, v8.2s, v9.2s
    str q31, [x0, #1136]
    ldr q26, [x1, #7680]
    fmov d28, x28
    fmov d23, x26
    mov v23.d[1], x27
    sub v27.2d, v21.2d, v23.2d
    str q27, [x2, #704]
    mov v28.d[1], x29
    sub v21.2d, v22.2d, v28.2d
    add v29.2d, v21.2d, v26.2d
    str q29, [x2, #560]
    ret
