// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: tmp/mul8192-6000/trial-000219/__48.sym.s; SHA-256: 07a3d60c4b915678dfca26e3ec4f73e3f1a557eee0cdecbe07acf07eb07e3dc8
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
// Solver: OR-Tools 9.14.6206; execution host: colossus0b.
// Effective configuration: {"allocation_stage": {"allow_renaming": false, "allow_reordering": false, "allow_spills": false, "kind": "reviewed physical registers"}, "allow_renaming": false, "allow_reordering": true, "allow_spills": false, "allow_useless_instructions": true, "architecture_input_binding": "static", "callee_saved_gpr_pool": [], "fixed_vector_regs": [], "functional_only": false, "hints": {"order_hint_orig_order": true, "rename_hint_orig_rename": true}, "inputs_are_outputs": false, "memory_output_contract": {"kind": "explicit per-word reads/writes annotations", "meaning": "Metadata-only memory state; no allocated CPU registers or spills", "outputs": ["hint_raw0_0", "hint_raw0_1", "hint_raw0_10", "hint_raw0_11", "hint_raw0_12", "hint_raw0_13", "hint_raw0_14", "hint_raw0_15", "hint_raw0_16", "hint_raw0_17", "hint_raw0_18", "hint_raw0_19", "hint_raw0_2", "hint_raw0_20", "hint_raw0_21", "hint_raw0_22", "hint_raw0_23", "hint_raw0_24", "hint_raw0_25", "hint_raw0_26", "hint_raw0_27", "hint_raw0_28", "hint_raw0_29", "hint_raw0_3", "hint_raw0_30", "hint_raw0_31", "hint_raw0_32", "hint_raw0_33", "hint_raw0_34", "hint_raw0_4", "hint_raw0_5", "hint_raw0_6", "hint_raw0_7", "hint_raw0_8", "hint_raw0_9", "hint_raw5_0", "hint_raw5_1", "hint_raw5_10", "hint_raw5_11", "hint_raw5_12", "hint_raw5_13", "hint_raw5_14", "hint_raw5_15", "hint_raw5_16", "hint_raw5_17", "hint_raw5_18", "hint_raw5_19", "hint_raw5_2", "hint_raw5_20", "hint_raw5_21", "hint_raw5_22", "hint_raw5_23", "hint_raw5_24", "hint_raw5_25", "hint_raw5_26", "hint_raw5_27", "hint_raw5_28", "hint_raw5_29", "hint_raw5_3", "hint_raw5_30", "hint_raw5_31", "hint_raw5_32", "hint_raw5_33", "hint_raw5_34", "hint_raw5_4", "hint_raw5_5", "hint_raw5_6", "hint_raw5_7", "hint_raw5_8", "hint_raw5_9"]}, "mode": "window", "outputs": ["hint_raw0_0", "hint_raw0_1", "hint_raw0_10", "hint_raw0_11", "hint_raw0_12", "hint_raw0_13", "hint_raw0_14", "hint_raw0_15", "hint_raw0_16", "hint_raw0_17", "hint_raw0_18", "hint_raw0_19", "hint_raw0_2", "hint_raw0_20", "hint_raw0_21", "hint_raw0_22", "hint_raw0_23", "hint_raw0_24", "hint_raw0_25", "hint_raw0_26", "hint_raw0_27", "hint_raw0_28", "hint_raw0_29", "hint_raw0_3", "hint_raw0_30", "hint_raw0_31", "hint_raw0_32", "hint_raw0_33", "hint_raw0_34", "hint_raw0_4", "hint_raw0_5", "hint_raw0_6", "hint_raw0_7", "hint_raw0_8", "hint_raw0_9", "hint_raw5_0", "hint_raw5_1", "hint_raw5_10", "hint_raw5_11", "hint_raw5_12", "hint_raw5_13", "hint_raw5_14", "hint_raw5_15", "hint_raw5_16", "hint_raw5_17", "hint_raw5_18", "hint_raw5_19", "hint_raw5_2", "hint_raw5_20", "hint_raw5_21", "hint_raw5_22", "hint_raw5_23", "hint_raw5_24", "hint_raw5_25", "hint_raw5_26", "hint_raw5_27", "hint_raw5_28", "hint_raw5_29", "hint_raw5_3", "hint_raw5_30", "hint_raw5_31", "hint_raw5_32", "hint_raw5_33", "hint_raw5_34", "hint_raw5_4", "hint_raw5_5", "hint_raw5_6", "hint_raw5_7", "hint_raw5_8", "hint_raw5_9", "x0", "x1", "x10", "x11", "x12", "x13", "x14", "x17", "x2", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "pass_scopes": {"allocation": {"kind": "regions", "regions": [{"begin": "slothy_zone30_begin", "end": "slothy_zone30_end"}, {"begin": "slothy_zone31_begin", "end": "slothy_zone31_end"}]}, "scheduling": {"kind": "regions", "regions": [{"begin": "slothy_zone30_begin", "end": "slothy_zone30_end"}, {"begin": "slothy_zone31_begin", "end": "slothy_zone31_end"}, {"begin": "slothy_zone40_begin", "end": "slothy_zone40_end"}]}}, "region": ["slothy_zone30_begin", "slothy_zone30_end"], "region_boundary_contract": "Explicit shared register state is reserved and declared live in every region", "region_jobs": 3, "region_live_gprs": ["x10", "x11", "x12", "x13", "x14", "x17", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "region_stages": [{"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone30_begin", "slothy_zone30_end"], "window": {"allow_renaming": true, "estimate_performance": false, "factor": 230.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.516, "target_window_instructions": 3}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone31_begin", "slothy_zone31_end"], "window": {"allow_renaming": true, "estimate_performance": false, "factor": 230.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.516, "target_window_instructions": 3}}, {"allocation": {"allow_renaming": false, "allow_reordering": false, "allow_spills": false, "kind": "reviewed physical registers"}, "region": ["slothy_zone40_begin", "slothy_zone40_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 230.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.516, "target_window_instructions": 3}}], "regions": [["slothy_zone30_begin", "slothy_zone30_end"], ["slothy_zone31_begin", "slothy_zone31_end"], ["slothy_zone40_begin", "slothy_zone40_end"]], "reserved_regs": ["flags", "hint_raw0_0", "hint_raw0_1", "hint_raw0_10", "hint_raw0_11", "hint_raw0_12", "hint_raw0_13", "hint_raw0_14", "hint_raw0_15", "hint_raw0_16", "hint_raw0_17", "hint_raw0_18", "hint_raw0_19", "hint_raw0_2", "hint_raw0_20", "hint_raw0_21", "hint_raw0_22", "hint_raw0_23", "hint_raw0_24", "hint_raw0_25", "hint_raw0_26", "hint_raw0_27", "hint_raw0_28", "hint_raw0_29", "hint_raw0_3", "hint_raw0_30", "hint_raw0_31", "hint_raw0_32", "hint_raw0_33", "hint_raw0_34", "hint_raw0_4", "hint_raw0_5", "hint_raw0_6", "hint_raw0_7", "hint_raw0_8", "hint_raw0_9", "hint_raw5_0", "hint_raw5_1", "hint_raw5_10", "hint_raw5_11", "hint_raw5_12", "hint_raw5_13", "hint_raw5_14", "hint_raw5_15", "hint_raw5_16", "hint_raw5_17", "hint_raw5_18", "hint_raw5_19", "hint_raw5_2", "hint_raw5_20", "hint_raw5_21", "hint_raw5_22", "hint_raw5_23", "hint_raw5_24", "hint_raw5_25", "hint_raw5_26", "hint_raw5_27", "hint_raw5_28", "hint_raw5_29", "hint_raw5_3", "hint_raw5_30", "hint_raw5_31", "hint_raw5_32", "hint_raw5_33", "hint_raw5_34", "hint_raw5_4", "hint_raw5_5", "hint_raw5_6", "hint_raw5_7", "hint_raw5_8", "hint_raw5_9", "sp", "t0", "t00", "t01", "t02", "t03", "t04", "t05", "t06", "t07", "t0_0", "t0_1", "t0_10", "t0_11", "t0_12", "t0_13", "t0_14", "t0_15", "t0_2", "t0_3", "t0_4", "t0_5", "t0_6", "t0_7", "t0_8", "t0_9", "t1", "t10", "t10_0", "t10_1", "t10_10", "t10_11", "t10_12", "t10_13", "t10_14", "t10_15", "t10_2", "t10_3", "t10_4", "t10_5", "t10_6", "t10_7", "t10_8", "t10_9", "t11", "t11_0", "t11_1", "t11_10", "t11_11", "t11_12", "t11_13", "t11_14", "t11_15", "t11_2", "t11_3", "t11_4", "t11_5", "t11_6", "t11_7", "t11_8", "t11_9", "t12", "t12_0", "t12_1", "t12_10", "t12_11", "t12_12", "t12_13", "t12_14", "t12_15", "t12_2", "t12_3", "t12_4", "t12_5", "t12_6", "t12_7", "t12_8", "t12_9", "t13", "t13_0", "t13_1", "t13_10", "t13_11", "t13_12", "t13_13", "t13_14", "t13_15", "t13_2", "t13_3", "t13_4", "t13_5", "t13_6", "t13_7", "t13_8", "t13_9", "t14", "t14_0", "t14_1", "t14_10", "t14_11", "t14_12", "t14_13", "t14_14", "t14_15", "t14_2", "t14_3", "t14_4", "t14_5", "t14_6", "t14_7", "t14_8", "t14_9", "t15", "t15_0", "t15_1", "t15_10", "t15_11", "t15_12", "t15_13", "t15_14", "t15_15", "t15_2", "t15_3", "t15_4", "t15_5", "t15_6", "t15_7", "t15_8", "t15_9", "t16", "t17", "t18", "t19", "t1_0", "t1_1", "t1_10", "t1_11", "t1_12", "t1_13", "t1_14", "t1_15", "t1_2", "t1_3", "t1_4", "t1_5", "t1_6", "t1_7", "t1_8", "t1_9", "t2", "t20", "t21", "t22", "t23", "t24", "t25", "t26", "t27", "t28", "t29", "t2_0", "t2_1", "t2_10", "t2_11", "t2_12", "t2_13", "t2_14", "t2_15", "t2_2", "t2_3", "t2_4", "t2_5", "t2_6", "t2_7", "t2_8", "t2_9", "t3", "t30", "t31", "t32", "t33", "t34", "t35", "t36", "t37", "t38", "t39", "t3_0", "t3_1", "t3_10", "t3_11", "t3_12", "t3_13", "t3_14", "t3_15", "t3_2", "t3_3", "t3_4", "t3_5", "t3_6", "t3_7", "t3_8", "t3_9", "t4", "t40", "t41", "t42", "t43", "t44", "t45", "t46", "t47", "t48", "t49", "t4_0", "t4_1", "t4_10", "t4_11", "t4_12", "t4_13", "t4_14", "t4_15", "t4_2", "t4_3", "t4_4", "t4_5", "t4_6", "t4_7", "t4_8", "t4_9", "t5", "t50", "t51", "t52", "t53", "t54", "t55", "t56", "t57", "t58", "t59", "t5_0", "t5_1", "t5_10", "t5_11", "t5_12", "t5_13", "t5_14", "t5_15", "t5_2", "t5_3", "t5_4", "t5_5", "t5_6", "t5_7", "t5_8", "t5_9", "t6", "t60", "t61", "t62", "t63", "t64", "t65", "t66", "t67", "t68", "t69", "t6_0", "t6_1", "t6_10", "t6_11", "t6_12", "t6_13", "t6_14", "t6_15", "t6_2", "t6_3", "t6_4", "t6_5", "t6_6", "t6_7", "t6_8", "t6_9", "t7", "t70", "t71", "t72", "t73", "t74", "t75", "t76", "t77", "t78", "t79", "t7_0", "t7_1", "t7_10", "t7_11", "t7_12", "t7_13", "t7_14", "t7_15", "t7_2", "t7_3", "t7_4", "t7_5", "t7_6", "t7_7", "t7_8", "t7_9", "t8", "t80", "t81", "t82", "t83", "t84", "t85", "t86", "t87", "t88", "t89", "t8_0", "t8_1", "t8_10", "t8_11", "t8_12", "t8_13", "t8_14", "t8_15", "t8_2", "t8_3", "t8_4", "t8_5", "t8_6", "t8_7", "t8_8", "t8_9", "t9", "t90", "t91", "t92", "t93", "t94", "t95", "t96", "t97", "t98", "t99", "t9_0", "t9_1", "t9_10", "t9_11", "t9_12", "t9_13", "t9_14", "t9_15", "t9_2", "t9_3", "t9_4", "t9_5", "t9_6", "t9_7", "t9_8", "t9_9", "v10", "v11", "v12", "v13", "v14", "v15", "v8", "v9", "x0", "x1", "x10", "x11", "x12", "x13", "x14", "x17", "x18", "x19", "x2", "x20", "x21", "x22", "x23", "x24", "x25", "x26", "x27", "x28", "x29", "x3", "x30", "x4", "x5", "x6", "x7", "x8", "x9"], "seed": 133, "selfcheck": true, "selftest": false, "software_pipelining": false, "source_metadata": {"id": "mull_8192bits__48", "note": "Use the odd rounding correction on only one input row of the ninth D product.", "parent": "mull_8192bits__43", "tags": "karatsuba, coefficient-domain, short9, grouped-projection, raw-edges, resident-cache, fixed-leaf-schedule, batched-carry, centered-s-projection, short9-three-degree-tiles, child-tail-cursors, public-scratch-saves, cross-mask, six-rows, raw-window, rotate, reuse-high, twice-three, keep-seeds, hankel, skew48, chain, seed, forward-high, ends, paired-io, both, joint, shared, join-inner, edge, third, band-sweep, forward, ahead-carry, acc, mix, bank-light, paired, stack, biased-leaf, guided, parent, segmented, fixed-carry, fold-bank, deposit, bank-pair, flat-heavy, common-diagonal, mixed-workspace, fold-ready, scalar-windows, mixed-fold, lane-six, inner-carry, tail-chain, short-pad, compact-call, slant-d, early-tail, page-order, single-tilt"}, "stalls_first_attempt": 32, "timeout_seconds_per_solver_call": 5.0, "variable_size": true, "window_stage": {"allow_renaming": false, "estimate_performance": false, "factor": 230.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.516, "target_window_instructions": 3}, "workers": 6}
// Selfcheck passed. Callable correctness and speed are recorded in README.md.
// @id: mull_8192bits__48
// @tags: karatsuba, coefficient-domain, short9, grouped-projection, raw-edges, resident-cache, fixed-leaf-schedule, batched-carry, centered-s-projection, short9-three-degree-tiles, child-tail-cursors, public-scratch-saves, cross-mask, six-rows, raw-window, rotate, reuse-high, twice-three, keep-seeds, hankel, skew48, chain, seed, forward-high, ends, paired-io, both, joint, shared, join-inner, edge, third, band-sweep, forward, ahead-carry, acc, mix, bank-light, paired, stack, biased-leaf, guided, parent, segmented, fixed-carry, fold-bank, deposit, bank-pair, flat-heavy, common-diagonal, mixed-workspace, fold-ready, scalar-windows, mixed-fold, lane-six, inner-carry, tail-chain, short-pad, compact-call, slant-d, early-tail, page-order, single-tilt
// @parent: mull_8192bits__43
// @note: Use the odd rounding correction on only one input row of the ninth D product.
// @wide-recipe: wide-karatsuba short9-three-degree-tiles __43.sym.s 1c75b25a610046085dbd1189165dc53d041edb783aaafb17383b2b5f611d0bfa six-rows biased-leaf common-diagonal 1 2 1 48 -8 4 16 0 4 48 20 18 1 1 3456 3168 joint-issue 1 2 1 36 0 132 -48 -40 0 0 2 2 2 1 12 0 132 -48 -48 0 0 1 1 2 1 0 17 84 0 16 -24 -12 1 pair-delta 1 6 0 2 2 0 8 0 132 -48 -48 0 0 1 pair-deposit 1 24 32 18 0 17 60 -32 16 12 -12 1 stripe-s 0 2048 project-issue 2 -13 -12 -8 8 0 0 project-upper 7 -6 0 0 0 -2 0 16 24 8 0 132 -48 -48 0 0 1 light-order 0 0 0 32 1 -16 216 80 1 -12 0 100 7 3 83 50 9 5 250 42 1 -16 179 12 7 6 645 175 4 -3 fold-ready q 0 1691 2 3 3 12 4 -8 0 11 10 4 0 d 32 2667 0 4 1 12 -4 -24 12 10 4 -12 2 scalar-windows grid 27 5 1 1 48 16 12 -8 12 2 0 0 mixed-fold 1 0 3 0 52 60 92 -48 -12 -24 8 2 lane-six 8 4 4 5 14 5 3 3 0 231 24 6 -18 132 80 8 3 174 80 8 7 74 180 7 -7 566 120 6 -7 219 8 6 -3 inner-carry q 32 0 1 1 2 0 1 0 52 0 0 24 36 -4 112 -60 -36 -8 4 2 0 1691 0 1 3 6 4 16 -12 10 10 0 0 d 32 1 1 1 1 1 1 1 48 -8 -20 24 20 0 132 -48 -48 0 0 1 981 1333 0 0 3 1 4 -8 16 10 0 0 0 tail-chain 32 1 short-pad 171 compact-call 1 slant-d 3 2 1 2 -8 12 60 72 -48 -48 0 0 2 981 1333 0 0 5 1 4 -8 16 10 0 0 0 341 1 2 0 0 2 1 0 -12 24 24 -40 0 0 0 1 early-tail 9 9 0 1 2 1 -4 -18 1 9 0 -12 24 24 -40 0 0 0 1 48 60 92 -32 -12 -24 8 2 0 1 1 page-order pqjfdhw single-tilt 7 0 0 48 -8 -20 11 2 1 2 -8 12 60 72 -48 -48 0 0 2 981 1333 0 0 5 1 4 -8 16 10 0 0 0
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
    add x9, x23, #1152
    add x8, x22, #576
    add x3, x23, #1872
    str xzr, [x23, #5128]
    str xzr, [x23, #6824]
    str xzr, [x23, #8520]
    bl .Lwk_pack_pair
    stp x19, x20, [sp, #-32]!
    stp x21, x22, [sp, #16]
    add x0, x23, #2912
    add x2, x22, #576
    mov x1, x22
    mov x3, x25
    bl .Lwk_fused_short9
    add x3, x3, #144
    add x1, x3, #1152
    add x2, x3, #1728
    add x0, x0, #848
    bl .Lwk_fused_short9
    add x3, x3, #432
    add x1, sp, #1184
    add x2, sp, #1904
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
    add x3, x3, #288
    add x1, sp, #1328
    add x2, sp, #2048
    add x0, x0, #848
    bl .Lwk_fused_short9
    add x3, x3, #144
    add x1, sp, #1472
    add x2, sp, #2192
    add x0, x0, #848
    bl .Lwk_fused_short9
    add x3, x3, #144
    add x1, sp, #1616
    add x2, sp, #2336
    add x0, x0, #848
    bl .Lwk_fused_short9
    add x25, sp, #3, lsl #12
    add x25, x25, #1424
    add x0, x0, #1376
    add x1, sp, #2624
    sub x2, x25, #1152
    bl .Lwk_project_joint
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #32
    sub sp, sp, #3456
    mov x23, sp
    sub x25, x25, #3456
    add x1, x23, #1152
    add x2, x23, #576
    add x3, x23, #1872
    add x4, x20, #513
    add x5, x21, #513
    str xzr, [x23, #5128]
    str xzr, [x23, #6824]
    str xzr, [x23, #8520]
    bl .Lwk_pack_carry
    stp x19, x20, [sp, #-32]!
    stp x21, x22, [sp, #16]
    add x0, x23, #2912
    add x2, x23, #576
    mov x1, x23
    mov x3, x25
    bl .Lwk_fused_short9
    add x3, x3, #144
    add x1, sp, #176
    add x2, sp, #752
    add x0, x0, #848
    bl .Lwk_fused_short9
    add x3, x3, #432
    add x1, sp, #1184
    add x2, sp, #1904
    add x0, x0, #848
    bl .Lwk_fused_short9
    sub x3, x3, #288
    add x1, sp, #320
    add x2, sp, #896
    add x0, x0, #848
    bl .Lwk_fused_short9
    add x3, x3, #144
    add x1, sp, #464
    add x2, sp, #1040
    add x0, x0, #848
    bl .Lwk_fused_short9
    add x3, x3, #288
    add x1, sp, #1328
    add x2, sp, #2048
    add x0, x0, #848
    bl .Lwk_fused_short9
    add x3, x3, #144
    add x1, sp, #1472
    add x2, sp, #2192
    add x0, x0, #848
    bl .Lwk_fused_short9
    add x3, x3, #144
    add x1, sp, #1616
    add x2, sp, #2336
    add x0, x0, #848
    bl .Lwk_fused_short9
    add x25, sp, #3, lsl #12
    add x25, x25, #1424
    add x0, x0, #1376
    add x1, sp, #2624
    sub x2, x25, #1152
    bl .Lwk_project_w
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp]
    add x23, sp, #32
    add x2, x25, #3456
    add x2, x2, #1152
    bl .Lwk_local_difference_pack
    add x0, x23, #2912
    add x2, x23, #576
    mov x1, x23
    mov x3, x25
    bl .Lwk_fused_short9
    add x3, x3, #144
    add x1, sp, #176
    add x2, sp, #752
    add x0, x0, #848
    bl .Lwk_fused_short9
    add x3, x3, #432
    add x1, sp, #1184
    add x2, sp, #1904
    add x0, x0, #848
    bl .Lwk_fused_short9
    sub x3, x3, #288
    add x1, sp, #320
    add x2, sp, #896
    add x0, x0, #848
    bl .Lwk_fused_short9
    add x3, x3, #144
    add x1, sp, #464
    add x2, sp, #1040
    add x0, x0, #848
    bl .Lwk_fused_short9
    add x3, x3, #288
    add x1, sp, #1328
    add x2, sp, #2048
    add x0, x0, #848
    bl .Lwk_fused_short9
    add x3, x3, #144
    add x1, sp, #1472
    add x2, sp, #2192
    add x0, x0, #848
    bl .Lwk_fused_short9
    add x3, x3, #144
    add x1, sp, #1616
    add x2, sp, #2336
    add x0, x0, #848
    bl .Lwk_fused_short9
    add x3, x3, #1008
    add x1, sp, #1760
    add x2, sp, #2480
    add x0, x0, #848
    bl .Lwk_fused_short9
    add x10, x0, #1680
    add x11, x0, #2832
    sub x1, x3, #3, lsl #12
    sub x1, x1, #384
    ldp q4, q5, [x1, #-144]
    add x2, x1, #848
    ldp q0, q1, [x2, #-432]
    ldp q2, q3, [x2, #-144]
    add x3, x2, #848
    ldp q6, q7, [x3, #-432]
    ldp q8, q9, [x3, #-144]
    ldp q10, q11, [x1, #-432]
    add x4, x3, #848
    add x5, x4, #848
    add x6, x5, #848
    ldr q20, [x2, #128]
    add x7, x6, #848
    add x8, x7, #848
    ldr q21, [x2, #272]
    add x9, x8, #848
    ldr q22, [x1, #272]
    ldr q23, [x3, #128]
    ldp q18, q19, [x4, #-432]
    ldr q24, [x3, #272]
    ldr q25, [x1, #128]
    add v12.2d, v4.2d, v0.2d
    ldr q29, [x4, #128]
    ldr x19, [sp], #32
    add v13.2d, v5.2d, v1.2d
    ldp q4, q5, [x4, #-144]
    sub v14.2d, v12.2d, v6.2d
    ldr q30, [x4, #272]
    sub v15.2d, v13.2d, v7.2d
    ldp q6, q7, [x5, #-432]
    sub v16.2d, v12.2d, v8.2d
    sub v17.2d, v13.2d, v9.2d
    ldp q12, q13, [x5, #-144]
    add v0.2d, v14.2d, v10.2d
    add v1.2d, v15.2d, v11.2d
    add v26.2d, v22.2d, v20.2d
    ldr q20, [x5, #128]
    sub v27.2d, v26.2d, v23.2d
    ldr q23, [x5, #272]
    add v8.2d, v2.2d, v18.2d
    sub v28.2d, v26.2d, v24.2d
    add v9.2d, v3.2d, v19.2d
    ldp q2, q3, [x6, #-432]
    ldp q18, q19, [x6, #-144]
    add x0, x19, #512
    add v22.2d, v27.2d, v25.2d
    add x25, x10, #2304
    ldr x28, [x25, #6328]
    sub x13, x1, #176
    ldp x21, x20, [x13, #-256]
    ldp x22, x24, [x13, #-240]
    ldp x26, x27, [x13, #304]
    add x17, x25, #3600
    add v26.2d, v21.2d, v29.2d
    ldr q21, [x6, #272]
    add x15, x17, #2448
    add v24.2d, v25.2d, v26.2d
    lsr x28, x28, #49
    ldp x23, x29, [x15, #-288]
    add v29.2d, v30.2d, v20.2d
    stp q0, q1, [x10, #-864]
    add v0.2d, v10.2d, v8.2d
    add v1.2d, v11.2d, v9.2d
    add v10.2d, v4.2d, v6.2d
    add v11.2d, v5.2d, v7.2d
    add v4.2d, v12.2d, v8.2d
    add v5.2d, v13.2d, v9.2d
    sub v6.2d, v10.2d, v2.2d
    sub v7.2d, v11.2d, v3.2d
    ldp q2, q3, [x7, #-432]
    sub v8.2d, v10.2d, v18.2d
    sub v9.2d, v11.2d, v19.2d
    ldp q10, q11, [x7, #-144]
    add v18.2d, v8.2d, v12.2d
    add v19.2d, v9.2d, v13.2d
    add v25.2d, v23.2d, v26.2d
    ldr q26, [x7, #128]
    sub x26, x26, x21
    sub v12.2d, v0.2d, v2.2d
    sub x27, x27, x22
    sub v13.2d, v1.2d, v3.2d
    ldp q0, q1, [x8, #-144]
    sub v20.2d, v29.2d, v21.2d
    sub x26, x26, x20
    sub x27, x27, x24
    add v2.2d, v16.2d, v12.2d
    str q22, [x11, #144]
    ldr q22, [x6, #128]
    sub v30.2d, v29.2d, v22.2d
    ldr q22, [x7, #272]
    add v3.2d, v17.2d, v13.2d
    add x22, x22, x20, lsl #1
    ldp x20, x14, [x17, #-288]
    add v29.2d, v20.2d, v23.2d
    ldr q23, [x8, #128]
    add x23, x23, x20
    sub v21.2d, v24.2d, v26.2d
    add x29, x29, x14
    add x21, x21, x23
    add x22, x22, x29
    add v24.2d, v28.2d, v21.2d
    add x26, x26, x21, asr #29
    stp q18, q19, [x10, #576]
    ldp q18, q19, [x8, #-432]
    ldp x23, x20, [x13, #-224]
    bfi x21, x26, #29, #28
    ldp x29, x14, [x13, #-208]
    add v26.2d, v22.2d, v23.2d
    ldr q22, [x9, #128]
    ldr q23, [x9, #272]
    add x22, x22, x26, asr #28
    add x12, x27, x22, asr #29
    ldp x26, x27, [x13, #320]
    bfi x22, x12, #29, #28
    orr x16, x28, x21, lsl #8
    stp q2, q3, [x10, #-576]
    add v2.2d, v10.2d, v18.2d
    add v3.2d, v11.2d, v19.2d
    ldp q18, q19, [x9, #-432]
    sub v10.2d, v4.2d, v0.2d
    sub v11.2d, v5.2d, v1.2d
    ldp q4, q5, [x9, #-144]
    add v0.2d, v6.2d, v10.2d
    add v1.2d, v7.2d, v11.2d
    ubfx x28, x21, #56, #1
    bfi x28, x22, #1, #57
    str q29, [x11, #864]
    ldr q29, [x8, #272]
    ldp x21, x22, [x15, #-272]
    sub x26, x26, x23
    sub x27, x27, x29
    stp q0, q1, [x10, #288]
    add v0.2d, v14.2d, v12.2d
    add v1.2d, v15.2d, v13.2d
    add v14.2d, v8.2d, v10.2d
    add v15.2d, v9.2d, v11.2d
    add v12.2d, v6.2d, v18.2d
    add v13.2d, v7.2d, v19.2d
    add v8.2d, v16.2d, v4.2d
    add v9.2d, v17.2d, v5.2d
    sub v10.2d, v0.2d, v2.2d
    sub v11.2d, v1.2d, v3.2d
    sub v6.2d, v14.2d, v2.2d
    ldp q0, q1, [x2, #-400]
    sub v7.2d, v15.2d, v3.2d
    ldp q2, q3, [x2, #-112]
    ldp q4, q5, [x1, #-112]
    add v18.2d, v10.2d, v12.2d
    add v19.2d, v11.2d, v13.2d
    ldp q10, q11, [x1, #-400]
    add v16.2d, v6.2d, v8.2d
    add v17.2d, v7.2d, v9.2d
    ldp q6, q7, [x3, #-400]
    ldp q8, q9, [x3, #-112]
    sub x26, x26, x20
    str q24, [x11, #288]
    sub v24.2d, v25.2d, v29.2d
    add v25.2d, v30.2d, v24.2d
    add v29.2d, v27.2d, v21.2d
    add v27.2d, v30.2d, v22.2d
    add v21.2d, v28.2d, v23.2d
    sub x27, x27, x14
    add x23, x23, x24, lsl #1
    ldr q23, [x3, #144]
    add x29, x29, x20, lsl #1
    ldp x20, x24, [x17, #-272]
    add v12.2d, v4.2d, v0.2d
    add x21, x21, x20
    add v13.2d, v5.2d, v1.2d
    ldp q4, q5, [x4, #-112]
    str q25, [x11, #720]
    add v25.2d, v20.2d, v24.2d
    sub v20.2d, v29.2d, v26.2d
    sub v24.2d, v25.2d, v26.2d
    add v30.2d, v20.2d, v27.2d
    ldr q20, [x2, #144]
    add v22.2d, v24.2d, v21.2d
    ldr q21, [x2, #288]
    ldr q24, [x3, #288]
    ldr q25, [x1, #144]
    add x22, x22, x24
    sub v14.2d, v12.2d, v6.2d
    add x23, x23, x21
    sub v15.2d, v13.2d, v7.2d
    ldp q6, q7, [x5, #-400]
    add x29, x29, x22
    ldr q29, [x4, #144]
    add x23, x23, x12, asr #28
    stp q18, q19, [x10, #-288]
    ldp q18, q19, [x4, #-400]
    add x26, x26, x23, asr #29
    add v0.2d, v14.2d, v10.2d
    bfi x23, x26, #29, #28
    add v1.2d, v15.2d, v11.2d
    stp q16, q17, [x10, #0]
    sub v16.2d, v12.2d, v8.2d
    sub v17.2d, v13.2d, v9.2d
    ldp q12, q13, [x5, #-112]
    add x29, x29, x26, asr #28
    ldp x21, x20, [x13, #-192]
    add x12, x27, x29, asr #29
    str q30, [x11, #432]
    ldr q30, [x4, #288]
    ldp x22, x24, [x13, #-176]
    bfi x29, x12, #29, #28
    str q22, [x11, #576]
    ldr q22, [x1, #288]
    add v26.2d, v22.2d, v20.2d
    ldr q20, [x5, #144]
    sub v27.2d, v26.2d, v23.2d
    ldr q23, [x5, #288]
    add v8.2d, v2.2d, v18.2d
    sub v28.2d, v26.2d, v24.2d
    ldp x26, x27, [x13, #336]
    add v9.2d, v3.2d, v19.2d
    ldp q2, q3, [x6, #-400]
    ldp q18, q19, [x6, #-112]
    orr x28, x28, x23, lsl #58
    add v22.2d, v27.2d, v25.2d
    add v26.2d, v21.2d, v29.2d
    ldr q21, [x6, #288]
    sub x26, x26, x21
    add v24.2d, v25.2d, v26.2d
    sub x27, x27, x22
    stp q0, q1, [x10, #-832]
    add v0.2d, v10.2d, v8.2d
    add v1.2d, v11.2d, v9.2d
    add v10.2d, v4.2d, v6.2d
    add v11.2d, v5.2d, v7.2d
    add v4.2d, v12.2d, v8.2d
    add v5.2d, v13.2d, v9.2d
    sub v6.2d, v10.2d, v2.2d
    sub v7.2d, v11.2d, v3.2d
    ldp q2, q3, [x7, #-400]
    sub v8.2d, v10.2d, v18.2d
    sub v9.2d, v11.2d, v19.2d
    ldp q10, q11, [x7, #-112]
    sub x26, x26, x20
    sub x27, x27, x24
    add v18.2d, v8.2d, v12.2d
    add v29.2d, v30.2d, v20.2d
    add v19.2d, v9.2d, v13.2d
    add x21, x21, x14, lsl #1
    add v25.2d, v23.2d, v26.2d
    ldr q26, [x7, #144]
    add x22, x22, x20, lsl #1
    ldp x20, x14, [x17, #-256]
    stp x16, x28, [x0, #0]
    ubfx x28, x23, #6, #51
    orr x16, x28, x29, lsl #51
    ubfx x28, x29, #13, #44
    ldp x23, x29, [x15, #-256]
    sub v12.2d, v0.2d, v2.2d
    sub v13.2d, v1.2d, v3.2d
    ldp q0, q1, [x8, #-112]
    sub v20.2d, v29.2d, v21.2d
    add x23, x23, x20
    str q22, [x11, #160]
    ldr q22, [x6, #144]
    sub v30.2d, v29.2d, v22.2d
    ldr q22, [x7, #288]
    add v2.2d, v16.2d, v12.2d
    add v3.2d, v17.2d, v13.2d
    add x29, x29, x14
    add x21, x21, x23
    add v29.2d, v20.2d, v23.2d
    ldr q23, [x8, #144]
    add x22, x22, x29
    add x21, x21, x12, asr #28
    sub v21.2d, v24.2d, v26.2d
    add x26, x26, x21, asr #29
    bfi x21, x26, #29, #28
    add x22, x22, x26, asr #28
    ldp x23, x20, [x13, #-160]
    add v24.2d, v28.2d, v21.2d
    add x12, x27, x22, asr #29
    stp q18, q19, [x10, #608]
    ldp q18, q19, [x8, #-400]
    ldp x29, x14, [x13, #-144]
    bfi x22, x12, #29, #28
    ldp x26, x27, [x13, #352]
    orr x28, x28, x21, lsl #44
    add v26.2d, v22.2d, v23.2d
    ldr q22, [x9, #144]
    ldr q23, [x9, #288]
    stp q2, q3, [x10, #-544]
    add v2.2d, v10.2d, v18.2d
    add v3.2d, v11.2d, v19.2d
    ldp q18, q19, [x9, #-400]
    sub v10.2d, v4.2d, v0.2d
    sub v11.2d, v5.2d, v1.2d
    ldp q4, q5, [x9, #-112]
    add v0.2d, v6.2d, v10.2d
    add v1.2d, v7.2d, v11.2d
    str q29, [x11, #880]
    ldr q29, [x8, #288]
    sub x26, x26, x23
    sub x27, x27, x29
    sub x26, x26, x20
    stp q0, q1, [x10, #320]
    add v0.2d, v14.2d, v12.2d
    add v1.2d, v15.2d, v13.2d
    add v14.2d, v8.2d, v10.2d
    add v15.2d, v9.2d, v11.2d
    add v12.2d, v6.2d, v18.2d
    add v13.2d, v7.2d, v19.2d
    add v8.2d, v16.2d, v4.2d
    add v9.2d, v17.2d, v5.2d
    sub v10.2d, v0.2d, v2.2d
    sub v11.2d, v1.2d, v3.2d
    sub v6.2d, v14.2d, v2.2d
    ldp q0, q1, [x2, #-368]
    sub v7.2d, v15.2d, v3.2d
    ldp q2, q3, [x2, #-80]
    ldp q4, q5, [x1, #-80]
    add v18.2d, v10.2d, v12.2d
    add v19.2d, v11.2d, v13.2d
    ldp q10, q11, [x1, #-368]
    add v16.2d, v6.2d, v8.2d
    add v17.2d, v7.2d, v9.2d
    ldp q6, q7, [x3, #-368]
    ldp q8, q9, [x3, #-80]
    sub x27, x27, x14
    str q24, [x11, #304]
    sub v24.2d, v25.2d, v29.2d
    add v25.2d, v30.2d, v24.2d
    add v29.2d, v27.2d, v21.2d
    add v27.2d, v30.2d, v22.2d
    add v21.2d, v28.2d, v23.2d
    add x23, x23, x24, lsl #1
    add x29, x29, x20, lsl #1
    ldp x20, x24, [x17, #-240]
    stp x16, x28, [x0, #16]
    ubfx x28, x21, #20, #37
    orr x16, x28, x22, lsl #37
    ubfx x28, x22, #27, #30
    ldp x21, x22, [x15, #-240]
    ldr q23, [x3, #160]
    add x21, x21, x20
    add v12.2d, v4.2d, v0.2d
    add x22, x22, x24
    add v13.2d, v5.2d, v1.2d
    ldp q4, q5, [x4, #-80]
    str q25, [x11, #736]
    add v25.2d, v20.2d, v24.2d
    sub v20.2d, v29.2d, v26.2d
    sub v24.2d, v25.2d, v26.2d
    add v30.2d, v20.2d, v27.2d
    ldr q20, [x2, #160]
    add v22.2d, v24.2d, v21.2d
    ldr q21, [x2, #304]
    ldr q24, [x3, #304]
    ldr q25, [x1, #160]
    add x23, x23, x21
    sub v14.2d, v12.2d, v6.2d
    add x29, x29, x22
    sub v15.2d, v13.2d, v7.2d
    ldp q6, q7, [x5, #-368]
    add x23, x23, x12, asr #28
    ldr q29, [x4, #160]
    add x26, x26, x23, asr #29
    stp q18, q19, [x10, #-256]
    ldp q18, q19, [x4, #-368]
    bfi x23, x26, #29, #28
    add v0.2d, v14.2d, v10.2d
    add x29, x29, x26, asr #28
    ldp x21, x20, [x13, #-128]
    add v1.2d, v15.2d, v11.2d
    add x12, x27, x29, asr #29
    stp q16, q17, [x10, #32]
    sub v16.2d, v12.2d, v8.2d
    sub v17.2d, v13.2d, v9.2d
    ldp q12, q13, [x5, #-80]
    ldp x22, x24, [x13, #-112]
    bfi x29, x12, #29, #28
    str q30, [x11, #448]
    ldr q30, [x4, #304]
    ldp x26, x27, [x13, #368]
    orr x28, x28, x23, lsl #30
    str q22, [x11, #592]
    ldr q22, [x1, #304]
    add v26.2d, v22.2d, v20.2d
    ldr q20, [x5, #160]
    sub v27.2d, v26.2d, v23.2d
    ldr q23, [x5, #304]
    add v8.2d, v2.2d, v18.2d
    sub v28.2d, v26.2d, v24.2d
    add v9.2d, v3.2d, v19.2d
    ldp q2, q3, [x6, #-368]
    ldp q18, q19, [x6, #-80]
    add v22.2d, v27.2d, v25.2d
    sub x26, x26, x21
    add v26.2d, v21.2d, v29.2d
    ldr q21, [x6, #304]
    sub x27, x27, x22
    add v24.2d, v25.2d, v26.2d
    sub x26, x26, x20
    stp q0, q1, [x10, #-800]
    add v0.2d, v10.2d, v8.2d
    add v1.2d, v11.2d, v9.2d
    add v10.2d, v4.2d, v6.2d
    add v11.2d, v5.2d, v7.2d
    add v4.2d, v12.2d, v8.2d
    add v5.2d, v13.2d, v9.2d
    sub v6.2d, v10.2d, v2.2d
    sub v7.2d, v11.2d, v3.2d
    ldp q2, q3, [x7, #-368]
    sub v8.2d, v10.2d, v18.2d
    sub v9.2d, v11.2d, v19.2d
    ldp q10, q11, [x7, #-80]
    sub x27, x27, x24
    add x21, x21, x14, lsl #1
    add v18.2d, v8.2d, v12.2d
    add v29.2d, v30.2d, v20.2d
    add x22, x22, x20, lsl #1
    ldp x20, x14, [x17, #-224]
    stp x16, x28, [x0, #32]
    ubfx x28, x23, #34, #23
    orr x16, x28, x29, lsl #23
    ubfx x28, x29, #41, #16
    ldp x23, x29, [x15, #-224]
    add v19.2d, v9.2d, v13.2d
    add v25.2d, v23.2d, v26.2d
    ldr q26, [x7, #160]
    sub v12.2d, v0.2d, v2.2d
    sub v13.2d, v1.2d, v3.2d
    ldp q0, q1, [x8, #-80]
    add x23, x23, x20
    sub v20.2d, v29.2d, v21.2d
    add x29, x29, x14
    str q22, [x11, #176]
    ldr q22, [x6, #160]
    sub v30.2d, v29.2d, v22.2d
    ldr q22, [x7, #304]
    add v2.2d, v16.2d, v12.2d
    add v3.2d, v17.2d, v13.2d
    add x21, x21, x23
    add x22, x22, x29
    add v29.2d, v20.2d, v23.2d
    ldr q23, [x8, #160]
    add x21, x21, x12, asr #28
    add x26, x26, x21, asr #29
    sub v21.2d, v24.2d, v26.2d
    bfi x21, x26, #29, #28
    add x22, x22, x26, asr #28
    ldp x23, x20, [x13, #-96]
    add x12, x27, x22, asr #29
    ldp x29, x14, [x13, #-80]
    bfi x22, x12, #29, #28
    add v24.2d, v28.2d, v21.2d
    ldp x26, x27, [x13, #384]
    stp q18, q19, [x10, #640]
    ldp q18, q19, [x8, #-368]
    orr x28, x28, x21, lsl #16
    add v26.2d, v22.2d, v23.2d
    ldr q22, [x9, #160]
    ldr q23, [x9, #304]
    stp q2, q3, [x10, #-512]
    add v2.2d, v10.2d, v18.2d
    add v3.2d, v11.2d, v19.2d
    ldp q18, q19, [x9, #-368]
    sub v10.2d, v4.2d, v0.2d
    sub v11.2d, v5.2d, v1.2d
    ldp q4, q5, [x9, #-80]
    add v0.2d, v6.2d, v10.2d
    add v1.2d, v7.2d, v11.2d
    str q29, [x11, #896]
    ldr q29, [x8, #304]
    sub x26, x26, x23
    sub x27, x27, x29
    sub x26, x26, x20
    sub x27, x27, x14
    stp q0, q1, [x10, #352]
    add v0.2d, v14.2d, v12.2d
    add v1.2d, v15.2d, v13.2d
    add v14.2d, v8.2d, v10.2d
    add v15.2d, v9.2d, v11.2d
    add v12.2d, v6.2d, v18.2d
    add v13.2d, v7.2d, v19.2d
    add v8.2d, v16.2d, v4.2d
    add v9.2d, v17.2d, v5.2d
    sub v10.2d, v0.2d, v2.2d
    sub v11.2d, v1.2d, v3.2d
    sub v6.2d, v14.2d, v2.2d
    ldp q0, q1, [x2, #-336]
    sub v7.2d, v15.2d, v3.2d
    ldp q2, q3, [x2, #-48]
    ldp q4, q5, [x1, #-48]
    add v18.2d, v10.2d, v12.2d
    add v19.2d, v11.2d, v13.2d
    ldp q10, q11, [x1, #-336]
    add v16.2d, v6.2d, v8.2d
    add v17.2d, v7.2d, v9.2d
    ldp q6, q7, [x3, #-336]
    ldp q8, q9, [x3, #-48]
    add x23, x23, x24, lsl #1
    str q24, [x11, #320]
    sub v24.2d, v25.2d, v29.2d
    add v25.2d, v30.2d, v24.2d
    add v29.2d, v27.2d, v21.2d
    add v27.2d, v30.2d, v22.2d
    add v21.2d, v28.2d, v23.2d
    add x29, x29, x20, lsl #1
    ldp x20, x24, [x17, #-208]
    stp x16, x28, [x0, #48]
    ubfx x28, x21, #48, #9
    orr x16, x28, x22, lsl #9
    ubfx x28, x22, #55, #2
    ldp x21, x22, [x15, #-208]
    ldr q23, [x3, #176]
    add x21, x21, x20
    add x22, x22, x24
    add x23, x23, x21
    add v12.2d, v4.2d, v0.2d
    add v13.2d, v5.2d, v1.2d
    ldp q4, q5, [x4, #-48]
    str q25, [x11, #752]
    add v25.2d, v20.2d, v24.2d
    sub v20.2d, v29.2d, v26.2d
    sub v24.2d, v25.2d, v26.2d
    add v30.2d, v20.2d, v27.2d
    ldr q20, [x2, #176]
    add v22.2d, v24.2d, v21.2d
    ldr q21, [x2, #320]
    ldr q24, [x3, #320]
    ldr q25, [x1, #176]
    add x29, x29, x22
    sub v14.2d, v12.2d, v6.2d
    add x23, x23, x12, asr #28
    sub v15.2d, v13.2d, v7.2d
    ldp q6, q7, [x5, #-336]
    add x26, x26, x23, asr #29
    ldr q29, [x4, #176]
    bfi x23, x26, #29, #28
    ldp x21, x20, [x13, #-64]
    stp q18, q19, [x10, #-224]
    ldp q18, q19, [x4, #-336]
    add x29, x29, x26, asr #28
    ldp x22, x24, [x13, #-48]
    add v0.2d, v14.2d, v10.2d
    add x12, x27, x29, asr #29
    ldp x26, x27, [x13, #400]
    add v1.2d, v15.2d, v11.2d
    bfi x29, x12, #29, #28
    stp q16, q17, [x10, #64]
    sub v16.2d, v12.2d, v8.2d
    sub v17.2d, v13.2d, v9.2d
    ldp q12, q13, [x5, #-48]
    bfi x28, x23, #2, #57
    str q30, [x11, #464]
    ldr q30, [x4, #320]
    orr x28, x28, x29, lsl #59
    str q22, [x11, #608]
    ldr q22, [x1, #320]
    add v26.2d, v22.2d, v20.2d
    ldr q20, [x5, #176]
    sub v27.2d, v26.2d, v23.2d
    ldr q23, [x5, #320]
    add v8.2d, v2.2d, v18.2d
    sub v28.2d, v26.2d, v24.2d
    add v9.2d, v3.2d, v19.2d
    ldp q2, q3, [x6, #-336]
    ldp q18, q19, [x6, #-48]
    add v22.2d, v27.2d, v25.2d
    sub x26, x26, x21
    sub x27, x27, x22
    sub x26, x26, x20
    add v26.2d, v21.2d, v29.2d
    ldr q21, [x6, #320]
    sub x27, x27, x24
    add v24.2d, v25.2d, v26.2d
    add x21, x21, x14, lsl #1
    stp q0, q1, [x10, #-768]
    add v0.2d, v10.2d, v8.2d
    add v1.2d, v11.2d, v9.2d
    add v10.2d, v4.2d, v6.2d
    add v11.2d, v5.2d, v7.2d
    add v4.2d, v12.2d, v8.2d
    add v5.2d, v13.2d, v9.2d
    sub v6.2d, v10.2d, v2.2d
    sub v7.2d, v11.2d, v3.2d
    ldp q2, q3, [x7, #-336]
    sub v8.2d, v10.2d, v18.2d
    sub v9.2d, v11.2d, v19.2d
    ldp q10, q11, [x7, #-48]
    add x22, x22, x20, lsl #1
    ldp x20, x14, [x17, #-192]
    add v18.2d, v8.2d, v12.2d
    add v29.2d, v30.2d, v20.2d
    stp x16, x28, [x0, #64]
    ubfx x28, x29, #5, #52
    ldp x23, x29, [x15, #-192]
    add v19.2d, v9.2d, v13.2d
    add x23, x23, x20
    add v25.2d, v23.2d, v26.2d
    ldr q26, [x7, #176]
    sub v12.2d, v0.2d, v2.2d
    add x29, x29, x14
    sub v13.2d, v1.2d, v3.2d
    ldp q0, q1, [x8, #-48]
    add x21, x21, x23
    sub v20.2d, v29.2d, v21.2d
    add x22, x22, x29
    str q22, [x11, #192]
    ldr q22, [x6, #176]
    sub v30.2d, v29.2d, v22.2d
    ldr q22, [x7, #320]
    add v2.2d, v16.2d, v12.2d
    add x21, x21, x12, asr #28
    add v3.2d, v17.2d, v13.2d
    add x26, x26, x21, asr #29
    add v29.2d, v20.2d, v23.2d
    ldr q23, [x8, #176]
    bfi x21, x26, #29, #28
    add x22, x22, x26, asr #28
    ldp x23, x20, [x13, #-32]
    sub v21.2d, v24.2d, v26.2d
    add x12, x27, x22, asr #29
    ldp x29, x14, [x13, #-16]
    bfi x22, x12, #29, #28
    ldp x26, x27, [x13, #416]
    orr x16, x28, x21, lsl #52
    ubfx x28, x21, #12, #45
    add v24.2d, v28.2d, v21.2d
    orr x28, x28, x22, lsl #45
    stp q18, q19, [x10, #672]
    ldp q18, q19, [x8, #-336]
    add v26.2d, v22.2d, v23.2d
    ldr q22, [x9, #176]
    ldr q23, [x9, #320]
    stp q2, q3, [x10, #-480]
    add v2.2d, v10.2d, v18.2d
    add v3.2d, v11.2d, v19.2d
    ldp q18, q19, [x9, #-336]
    sub v10.2d, v4.2d, v0.2d
    sub v11.2d, v5.2d, v1.2d
    ldp q4, q5, [x9, #-48]
    add v0.2d, v6.2d, v10.2d
    add v1.2d, v7.2d, v11.2d
    sub x26, x26, x23
    sub x27, x27, x29
    str q29, [x11, #912]
    ldr q29, [x8, #320]
    sub x26, x26, x20
    sub x27, x27, x14
    add x23, x23, x24, lsl #1
    add x29, x29, x20, lsl #1
    ldp x20, x24, [x17, #-176]
    stp q0, q1, [x10, #384]
    add v0.2d, v14.2d, v12.2d
    add v1.2d, v15.2d, v13.2d
    add v14.2d, v8.2d, v10.2d
    add v15.2d, v9.2d, v11.2d
    add v12.2d, v6.2d, v18.2d
    add v13.2d, v7.2d, v19.2d
    add v8.2d, v16.2d, v4.2d
    add v9.2d, v17.2d, v5.2d
    sub v10.2d, v0.2d, v2.2d
    sub v11.2d, v1.2d, v3.2d
    sub v6.2d, v14.2d, v2.2d
    sub v7.2d, v15.2d, v3.2d
    ldp q0, q1, [x2, #-304]
    ldp q2, q3, [x2, #-16]
    ldp q4, q5, [x1, #-16]
    add v18.2d, v10.2d, v12.2d
    add v19.2d, v11.2d, v13.2d
    ldp q10, q11, [x1, #-304]
    add v16.2d, v6.2d, v8.2d
    add v17.2d, v7.2d, v9.2d
    ldp q6, q7, [x3, #-304]
    ldp q8, q9, [x3, #-16]
    str q24, [x11, #336]
    sub v24.2d, v25.2d, v29.2d
    add v25.2d, v30.2d, v24.2d
    add v29.2d, v27.2d, v21.2d
    add v27.2d, v30.2d, v22.2d
    add v21.2d, v28.2d, v23.2d
    stp x16, x28, [x0, #80]
    ubfx x28, x22, #19, #38
    ldp x21, x22, [x15, #-176]
    add x21, x21, x20
    add x22, x22, x24
    ldr q23, [x3, #192]
    add x23, x23, x21
    add x29, x29, x22
    add x23, x23, x12, asr #28
    add v12.2d, v4.2d, v0.2d
    add v13.2d, v5.2d, v1.2d
    ldp q4, q5, [x4, #-16]
    add x26, x26, x23, asr #29
    str q25, [x11, #768]
    add v25.2d, v20.2d, v24.2d
    sub v20.2d, v29.2d, v26.2d
    sub v24.2d, v25.2d, v26.2d
    add v30.2d, v20.2d, v27.2d
    ldr q20, [x2, #192]
    add v22.2d, v24.2d, v21.2d
    ldr q21, [x2, #336]
    ldr q24, [x3, #336]
    ldr q25, [x1, #192]
    sub v14.2d, v12.2d, v6.2d
    bfi x23, x26, #29, #28
    sub v15.2d, v13.2d, v7.2d
    ldp q6, q7, [x5, #-304]
    add x29, x29, x26, asr #28
    ldr q29, [x4, #192]
    ldp x21, x20, [x13, #0]
    add x12, x27, x29, asr #29
    ldp x22, x24, [x13, #16]
    bfi x29, x12, #29, #28
    stp q18, q19, [x10, #-192]
    ldp q18, q19, [x4, #-304]
    ldp x26, x27, [x13, #432]
    add v0.2d, v14.2d, v10.2d
    orr x16, x28, x23, lsl #38
    add v1.2d, v15.2d, v11.2d
    ubfx x28, x23, #26, #31
    stp q16, q17, [x10, #96]
    sub v16.2d, v12.2d, v8.2d
    sub v17.2d, v13.2d, v9.2d
    ldp q12, q13, [x5, #-16]
    orr x28, x28, x29, lsl #31
    str q30, [x11, #480]
    ldr q30, [x4, #336]
    str q22, [x11, #624]
    ldr q22, [x1, #336]
    add v26.2d, v22.2d, v20.2d
    ldr q20, [x5, #192]
    sub v27.2d, v26.2d, v23.2d
    add v8.2d, v2.2d, v18.2d
    ldr q23, [x5, #336]
    sub v28.2d, v26.2d, v24.2d
    add v9.2d, v3.2d, v19.2d
    ldp q2, q3, [x6, #-304]
    ldp q18, q19, [x6, #-16]
    add v22.2d, v27.2d, v25.2d
    sub x26, x26, x21
    sub x27, x27, x22
    sub x26, x26, x20
    sub x27, x27, x24
    add v26.2d, v21.2d, v29.2d
    ldr q21, [x6, #336]
    add x21, x21, x14, lsl #1
    add v24.2d, v25.2d, v26.2d
    add x22, x22, x20, lsl #1
    ldp x20, x14, [x17, #-160]
    stp q0, q1, [x10, #-736]
    add v0.2d, v10.2d, v8.2d
    add v1.2d, v11.2d, v9.2d
    add v10.2d, v4.2d, v6.2d
    add v11.2d, v5.2d, v7.2d
    add v4.2d, v12.2d, v8.2d
    add v5.2d, v13.2d, v9.2d
    sub v6.2d, v10.2d, v2.2d
    sub v7.2d, v11.2d, v3.2d
    ldp q2, q3, [x7, #-304]
    sub v8.2d, v10.2d, v18.2d
    sub v9.2d, v11.2d, v19.2d
    ldp q10, q11, [x7, #-16]
    stp x16, x28, [x0, #96]
    ubfx x28, x29, #33, #24
    ldp x23, x29, [x15, #-160]
    add v18.2d, v8.2d, v12.2d
    add v29.2d, v30.2d, v20.2d
    add x23, x23, x20
    add v19.2d, v9.2d, v13.2d
    add x29, x29, x14
    add v25.2d, v23.2d, v26.2d
    ldr q26, [x7, #192]
    sub v12.2d, v0.2d, v2.2d
    add x21, x21, x23
    sub v13.2d, v1.2d, v3.2d
    ldp q0, q1, [x8, #-16]
    add x22, x22, x29
    sub v20.2d, v29.2d, v21.2d
    add x21, x21, x12, asr #28
    str q22, [x11, #208]
    ldr q22, [x6, #192]
    sub v30.2d, v29.2d, v22.2d
    ldr q22, [x7, #336]
    add v2.2d, v16.2d, v12.2d
    add x26, x26, x21, asr #29
    add v3.2d, v17.2d, v13.2d
    bfi x21, x26, #29, #28
    add v29.2d, v20.2d, v23.2d
    ldr q23, [x8, #192]
    add x22, x22, x26, asr #28
    add x12, x27, x22, asr #29
    sub v21.2d, v24.2d, v26.2d
    bfi x22, x12, #29, #28
    orr x16, x28, x21, lsl #24
    ubfx x28, x21, #40, #17
    orr x28, x28, x22, lsl #17
    add v24.2d, v28.2d, v21.2d
    stp q18, q19, [x10, #704]
    ldp q18, q19, [x8, #-304]
    add v26.2d, v22.2d, v23.2d
    ldr q22, [x9, #192]
    ldr q23, [x9, #336]
    sub x13, x10, #864
    ldp x23, x20, [x13, #0]
    ldp x29, x14, [x13, #16]
    add x25, x10, #1296
    ldp x26, x27, [x25, #0]
    stp q2, q3, [x10, #-448]
    add v2.2d, v10.2d, v18.2d
    add v3.2d, v11.2d, v19.2d
    ldp q18, q19, [x9, #-304]
    sub v10.2d, v4.2d, v0.2d
    sub v11.2d, v5.2d, v1.2d
    ldp q4, q5, [x9, #-16]
    add v0.2d, v6.2d, v10.2d
    add v1.2d, v7.2d, v11.2d
    sub x26, x26, x23
    str q29, [x11, #928]
    ldr q29, [x8, #336]
    sub x27, x27, x29
    sub x26, x26, x20
    sub x27, x27, x14
    add x23, x23, x24, lsl #1
    add x29, x29, x20, lsl #1
    ldp x20, x24, [x17, #-144]
    stp q0, q1, [x10, #416]
    add v0.2d, v14.2d, v12.2d
    add v1.2d, v15.2d, v13.2d
    add v14.2d, v8.2d, v10.2d
    add v15.2d, v9.2d, v11.2d
    add v12.2d, v6.2d, v18.2d
    add v13.2d, v7.2d, v19.2d
    add v8.2d, v16.2d, v4.2d
    add v9.2d, v17.2d, v5.2d
    sub v10.2d, v0.2d, v2.2d
    sub v11.2d, v1.2d, v3.2d
    sub v6.2d, v14.2d, v2.2d
    ldp q0, q1, [x2, #-272]
    sub v7.2d, v15.2d, v3.2d
    ldp q2, q3, [x2, #16]
    add v18.2d, v10.2d, v12.2d
    ldp q4, q5, [x1, #16]
    add v19.2d, v11.2d, v13.2d
    ldp q10, q11, [x1, #-272]
    add v16.2d, v6.2d, v8.2d
    stp x16, x28, [x0, #112]
    ubfx x28, x22, #47, #10
    ldp x21, x22, [x15, #-144]
    add v17.2d, v7.2d, v9.2d
    ldp q6, q7, [x3, #-272]
    ldp q8, q9, [x3, #16]
    str q24, [x11, #352]
    sub v24.2d, v25.2d, v29.2d
    add v25.2d, v30.2d, v24.2d
    add v29.2d, v27.2d, v21.2d
    add v27.2d, v30.2d, v22.2d
    add v21.2d, v28.2d, v23.2d
    add x21, x21, x20
    ldr q23, [x3, #208]
    add x22, x22, x24
    add x23, x23, x21
    add x29, x29, x22
    add v12.2d, v4.2d, v0.2d
    add v13.2d, v5.2d, v1.2d
    ldp q4, q5, [x4, #16]
    add x23, x23, x12, asr #28
    str q25, [x11, #784]
    add v25.2d, v20.2d, v24.2d
    sub v20.2d, v29.2d, v26.2d
    sub v24.2d, v25.2d, v26.2d
    add v30.2d, v20.2d, v27.2d
    ldr q20, [x2, #208]
    add v22.2d, v24.2d, v21.2d
    ldr q21, [x2, #352]
    ldr q24, [x3, #352]
    ldr q25, [x1, #208]
    sub v14.2d, v12.2d, v6.2d
    add x26, x26, x23, asr #29
    ldp x21, x20, [x13, #32]
    sub v15.2d, v13.2d, v7.2d
    ldp q6, q7, [x5, #-272]
    bfi x23, x26, #29, #28
    ldp x22, x24, [x13, #48]
    ldr q29, [x4, #208]
    add x29, x29, x26, asr #28
    add x12, x27, x29, asr #29
    ldp x26, x27, [x25, #16]
    stp q18, q19, [x10, #-160]
    ldp q18, q19, [x4, #-272]
    bfi x29, x12, #29, #28
    add v0.2d, v14.2d, v10.2d
    orr x16, x28, x23, lsl #10
    add v1.2d, v15.2d, v11.2d
    stp q16, q17, [x10, #128]
    sub v16.2d, v12.2d, v8.2d
    sub v17.2d, v13.2d, v9.2d
    ldp q12, q13, [x5, #16]
    ubfx x28, x23, #54, #3
    str q30, [x11, #496]
    ldr q30, [x4, #352]
    bfi x28, x29, #3, #57
    str q22, [x11, #640]
    ldr q22, [x1, #352]
    add v26.2d, v22.2d, v20.2d
    ldr q20, [x5, #208]
    sub v27.2d, v26.2d, v23.2d
    ldr q23, [x5, #352]
    add v8.2d, v2.2d, v18.2d
    sub v28.2d, v26.2d, v24.2d
    add v9.2d, v3.2d, v19.2d
    ldp q2, q3, [x6, #-272]
    ldp q18, q19, [x6, #16]
    ldp x23, x29, [x15, #-128]
    sub x26, x26, x21
    add v22.2d, v27.2d, v25.2d
    sub x27, x27, x22
    sub x26, x26, x20
    sub x27, x27, x24
    add x21, x21, x14, lsl #1
    add v26.2d, v21.2d, v29.2d
    ldr q21, [x6, #352]
    add x22, x22, x20, lsl #1
    ldp x20, x14, [x17, #-128]
    add v24.2d, v25.2d, v26.2d
    stp q0, q1, [x10, #-704]
    add v0.2d, v10.2d, v8.2d
    add v1.2d, v11.2d, v9.2d
    add v10.2d, v4.2d, v6.2d
    add v11.2d, v5.2d, v7.2d
    add v4.2d, v12.2d, v8.2d
    add v5.2d, v13.2d, v9.2d
    sub v6.2d, v10.2d, v2.2d
    sub v7.2d, v11.2d, v3.2d
    ldp q2, q3, [x7, #-272]
    sub v8.2d, v10.2d, v18.2d
    sub v9.2d, v11.2d, v19.2d
    ldp q10, q11, [x7, #16]
    add x23, x23, x20
    add v18.2d, v8.2d, v12.2d
    add x29, x29, x14
    add v29.2d, v30.2d, v20.2d
    add v19.2d, v9.2d, v13.2d
    add x21, x21, x23
    add v25.2d, v23.2d, v26.2d
    ldr q26, [x7, #208]
    sub v12.2d, v0.2d, v2.2d
    add x22, x22, x29
    sub v13.2d, v1.2d, v3.2d
    ldp q0, q1, [x8, #16]
    add x21, x21, x12, asr #28
    sub v20.2d, v29.2d, v21.2d
    add x26, x26, x21, asr #29
    str q22, [x11, #224]
    ldr q22, [x6, #208]
    sub v30.2d, v29.2d, v22.2d
    ldr q22, [x7, #352]
    add v2.2d, v16.2d, v12.2d
    bfi x21, x26, #29, #28
    add v3.2d, v17.2d, v13.2d
    add x22, x22, x26, asr #28
    ldp x23, x20, [x13, #64]
    add v29.2d, v20.2d, v23.2d
    ldr q23, [x8, #208]
    add x12, x27, x22, asr #29
    ldp x29, x14, [x13, #80]
    bfi x22, x12, #29, #28
    ldp x26, x27, [x25, #32]
    sub v21.2d, v24.2d, v26.2d
    orr x28, x28, x21, lsl #60
    add v24.2d, v28.2d, v21.2d
    stp q18, q19, [x10, #736]
    ldp q18, q19, [x8, #-272]
    add v26.2d, v22.2d, v23.2d
    ldr q22, [x9, #208]
    ldr q23, [x9, #352]
    sub x26, x26, x23
    sub x27, x27, x29
    stp q2, q3, [x10, #-416]
    add v2.2d, v10.2d, v18.2d
    add v3.2d, v11.2d, v19.2d
    ldp q18, q19, [x9, #-272]
    sub v10.2d, v4.2d, v0.2d
    sub v11.2d, v5.2d, v1.2d
    ldp q4, q5, [x9, #16]
    add v0.2d, v6.2d, v10.2d
    add v1.2d, v7.2d, v11.2d
    sub x26, x26, x20
    sub x27, x27, x14
    str q29, [x11, #944]
    ldr q29, [x8, #352]
    add x23, x23, x24, lsl #1
    add x29, x29, x20, lsl #1
    ldp x20, x24, [x17, #-112]
    stp x16, x28, [x0, #128]
    ubfx x28, x21, #4, #53
    orr x16, x28, x22, lsl #53
    ubfx x28, x22, #11, #46
    ldp x21, x22, [x15, #-112]
    add x21, x21, x20
    stp q0, q1, [x10, #448]
    add v0.2d, v14.2d, v12.2d
    add v1.2d, v15.2d, v13.2d
    add v14.2d, v8.2d, v10.2d
    add v15.2d, v9.2d, v11.2d
    add v12.2d, v6.2d, v18.2d
    add v13.2d, v7.2d, v19.2d
    add v8.2d, v16.2d, v4.2d
    add v9.2d, v17.2d, v5.2d
    sub v10.2d, v0.2d, v2.2d
    sub v11.2d, v1.2d, v3.2d
    sub v6.2d, v14.2d, v2.2d
    ldp q0, q1, [x2, #-240]
    sub v7.2d, v15.2d, v3.2d
    ldp q2, q3, [x2, #48]
    ldp q4, q5, [x1, #48]
    add v18.2d, v10.2d, v12.2d
    add v19.2d, v11.2d, v13.2d
    ldp q10, q11, [x1, #-240]
    add v16.2d, v6.2d, v8.2d
    add v17.2d, v7.2d, v9.2d
    ldp q6, q7, [x3, #-240]
    ldp q8, q9, [x3, #48]
    str q24, [x11, #368]
    sub v24.2d, v25.2d, v29.2d
    add v25.2d, v30.2d, v24.2d
    add v29.2d, v27.2d, v21.2d
    add v27.2d, v30.2d, v22.2d
    add v21.2d, v28.2d, v23.2d
    add x22, x22, x24
    add x23, x23, x21
    add x29, x29, x22
    ldr q23, [x3, #224]
    add x23, x23, x12, asr #28
    add x26, x26, x23, asr #29
    bfi x23, x26, #29, #28
    add v12.2d, v4.2d, v0.2d
    add v13.2d, v5.2d, v1.2d
    ldp q4, q5, [x4, #48]
    add x29, x29, x26, asr #28
    str q25, [x11, #800]
    add v25.2d, v20.2d, v24.2d
    sub v20.2d, v29.2d, v26.2d
    sub v24.2d, v25.2d, v26.2d
    add v30.2d, v20.2d, v27.2d
    ldr q20, [x2, #224]
    add v22.2d, v24.2d, v21.2d
    ldr q21, [x2, #368]
    ldr q24, [x3, #368]
    ldr q25, [x1, #224]
    ldp x21, x20, [x13, #96]
    sub v14.2d, v12.2d, v6.2d
    add x12, x27, x29, asr #29
    ldp x22, x24, [x13, #112]
    sub v15.2d, v13.2d, v7.2d
    ldp q6, q7, [x5, #-240]
    bfi x29, x12, #29, #28
    ldp x26, x27, [x25, #48]
    orr x28, x28, x23, lsl #46
    ldr q29, [x4, #224]
    stp q18, q19, [x10, #-128]
    ldp q18, q19, [x4, #-240]
    add v0.2d, v14.2d, v10.2d
    add v1.2d, v15.2d, v11.2d
    stp q16, q17, [x10, #160]
    sub v16.2d, v12.2d, v8.2d
    sub v17.2d, v13.2d, v9.2d
    ldp q12, q13, [x5, #48]
    str q30, [x11, #512]
    ldr q30, [x4, #368]
    str q22, [x11, #656]
    ldr q22, [x1, #368]
    add v26.2d, v22.2d, v20.2d
    ldr q20, [x5, #224]
    sub v27.2d, v26.2d, v23.2d
    ldr q23, [x5, #368]
    add v8.2d, v2.2d, v18.2d
    sub v28.2d, v26.2d, v24.2d
    add v9.2d, v3.2d, v19.2d
    ldp q2, q3, [x6, #-240]
    ldp q18, q19, [x6, #48]
    sub x26, x26, x21
    sub x27, x27, x22
    add v22.2d, v27.2d, v25.2d
    sub x26, x26, x20
    sub x27, x27, x24
    add x21, x21, x14, lsl #1
    add x22, x22, x20, lsl #1
    ldp x20, x14, [x17, #-96]
    stp x16, x28, [x0, #144]
    ubfx x28, x23, #18, #39
    orr x16, x28, x29, lsl #39
    ubfx x28, x29, #25, #32
    ldp x23, x29, [x15, #-96]
    add v26.2d, v21.2d, v29.2d
    ldr q21, [x6, #368]
    add v24.2d, v25.2d, v26.2d
    add x23, x23, x20
    stp q0, q1, [x10, #-672]
    add v0.2d, v10.2d, v8.2d
    add v1.2d, v11.2d, v9.2d
    add v10.2d, v4.2d, v6.2d
    add v11.2d, v5.2d, v7.2d
    add v4.2d, v12.2d, v8.2d
    add v5.2d, v13.2d, v9.2d
    sub v6.2d, v10.2d, v2.2d
    sub v7.2d, v11.2d, v3.2d
    ldp q2, q3, [x7, #-240]
    sub v8.2d, v10.2d, v18.2d
    sub v9.2d, v11.2d, v19.2d
    ldp q10, q11, [x7, #48]
    add x29, x29, x14
    add v18.2d, v8.2d, v12.2d
    add x21, x21, x23
    add v29.2d, v30.2d, v20.2d
    add v19.2d, v9.2d, v13.2d
    add x22, x22, x29
    add v25.2d, v23.2d, v26.2d
    ldr q26, [x7, #224]
    sub v12.2d, v0.2d, v2.2d
    add x21, x21, x12, asr #28
    sub v13.2d, v1.2d, v3.2d
    ldp q0, q1, [x8, #48]
    add x26, x26, x21, asr #29
    sub v20.2d, v29.2d, v21.2d
    bfi x21, x26, #29, #28
    add x22, x22, x26, asr #28
    str q22, [x11, #240]
    ldr q22, [x6, #224]
    sub v30.2d, v29.2d, v22.2d
    ldr q22, [x7, #368]
    add v2.2d, v16.2d, v12.2d
    add v3.2d, v17.2d, v13.2d
    ldp x23, x20, [x13, #128]
    add x12, x27, x22, asr #29
    ldp x29, x14, [x13, #144]
    add v29.2d, v20.2d, v23.2d
    ldr q23, [x8, #224]
    bfi x22, x12, #29, #28
    ldp x26, x27, [x25, #64]
    orr x28, x28, x21, lsl #32
    sub v21.2d, v24.2d, v26.2d
    add v24.2d, v28.2d, v21.2d
    stp q18, q19, [x10, #768]
    ldp q18, q19, [x8, #-240]
    add v26.2d, v22.2d, v23.2d
    ldr q22, [x9, #224]
    ldr q23, [x9, #368]
    sub x26, x26, x23
    sub x27, x27, x29
    sub x26, x26, x20
    stp q2, q3, [x10, #-384]
    add v2.2d, v10.2d, v18.2d
    add v3.2d, v11.2d, v19.2d
    ldp q18, q19, [x9, #-240]
    sub v10.2d, v4.2d, v0.2d
    sub v11.2d, v5.2d, v1.2d
    ldp q4, q5, [x9, #48]
    add v0.2d, v6.2d, v10.2d
    add v1.2d, v7.2d, v11.2d
    sub x27, x27, x14
    add x23, x23, x24, lsl #1
    str q29, [x11, #960]
    ldr q29, [x8, #368]
    add x29, x29, x20, lsl #1
    ldp x20, x24, [x17, #-80]
    stp x16, x28, [x0, #160]
    ubfx x28, x21, #32, #25
    orr x16, x28, x22, lsl #25
    ubfx x28, x22, #39, #18
    ldp x21, x22, [x15, #-80]
    add x21, x21, x20
    add x22, x22, x24
    stp q0, q1, [x10, #480]
    add v0.2d, v14.2d, v12.2d
    add v1.2d, v15.2d, v13.2d
    add v14.2d, v8.2d, v10.2d
    add v15.2d, v9.2d, v11.2d
    add v12.2d, v6.2d, v18.2d
    add v13.2d, v7.2d, v19.2d
    add v8.2d, v16.2d, v4.2d
    add v9.2d, v17.2d, v5.2d
    sub v10.2d, v0.2d, v2.2d
    sub v11.2d, v1.2d, v3.2d
    sub v6.2d, v14.2d, v2.2d
    ldp q0, q1, [x2, #-208]
    sub v7.2d, v15.2d, v3.2d
    ldp q2, q3, [x2, #80]
    ldp q4, q5, [x1, #80]
    add v18.2d, v10.2d, v12.2d
    add v19.2d, v11.2d, v13.2d
    ldp q10, q11, [x1, #-208]
    add v16.2d, v6.2d, v8.2d
    add v17.2d, v7.2d, v9.2d
    ldp q6, q7, [x3, #-208]
    ldp q8, q9, [x3, #80]
    str q24, [x11, #384]
    sub v24.2d, v25.2d, v29.2d
    add v25.2d, v30.2d, v24.2d
    add v29.2d, v27.2d, v21.2d
    add v27.2d, v30.2d, v22.2d
    add v21.2d, v28.2d, v23.2d
    add x23, x23, x21
    add x29, x29, x22
    add x23, x23, x12, asr #28
    ldr q23, [x3, #240]
    add x26, x26, x23, asr #29
    bfi x23, x26, #29, #28
    add x29, x29, x26, asr #28
    ldp x21, x20, [x13, #160]
    add v12.2d, v4.2d, v0.2d
    add x12, x27, x29, asr #29
    add v13.2d, v5.2d, v1.2d
    ldp q4, q5, [x4, #80]
    str q25, [x11, #816]
    add v25.2d, v20.2d, v24.2d
    sub v20.2d, v29.2d, v26.2d
    sub v24.2d, v25.2d, v26.2d
    add v30.2d, v20.2d, v27.2d
    ldr q20, [x2, #240]
    add v22.2d, v24.2d, v21.2d
    ldr q21, [x2, #384]
    ldr q24, [x3, #384]
    ldr q25, [x1, #240]
    ldp x22, x24, [x13, #176]
    sub v14.2d, v12.2d, v6.2d
    bfi x29, x12, #29, #28
    ldp x26, x27, [x25, #80]
    sub v15.2d, v13.2d, v7.2d
    ldp q6, q7, [x5, #-208]
    orr x28, x28, x23, lsl #18
    ldr q29, [x4, #240]
    stp q18, q19, [x10, #-96]
    ldp q18, q19, [x4, #-208]
    add v0.2d, v14.2d, v10.2d
    add v1.2d, v15.2d, v11.2d
    stp q16, q17, [x10, #192]
    sub v16.2d, v12.2d, v8.2d
    sub v17.2d, v13.2d, v9.2d
    ldp q12, q13, [x5, #80]
    str q30, [x11, #528]
    ldr q30, [x4, #384]
    str q22, [x11, #672]
    ldr q22, [x1, #384]
    add v26.2d, v22.2d, v20.2d
    ldr q20, [x5, #240]
    sub v27.2d, v26.2d, v23.2d
    ldr q23, [x5, #384]
    add v8.2d, v2.2d, v18.2d
    sub v28.2d, v26.2d, v24.2d
    add v9.2d, v3.2d, v19.2d
    ldp q2, q3, [x6, #-208]
    ldp q18, q19, [x6, #80]
    sub x26, x26, x21
    sub x27, x27, x22
    sub x26, x26, x20
    add v22.2d, v27.2d, v25.2d
    sub x27, x27, x24
    add x21, x21, x14, lsl #1
    add x22, x22, x20, lsl #1
    ldp x20, x14, [x17, #-64]
    stp x16, x28, [x0, #176]
    ubfx x28, x23, #46, #11
    orr x16, x28, x29, lsl #11
    ubfx x28, x29, #53, #4
    ldp x23, x29, [x15, #-64]
    add v26.2d, v21.2d, v29.2d
    ldr q21, [x6, #384]
    add x23, x23, x20
    add v24.2d, v25.2d, v26.2d
    add x29, x29, x14
    stp q0, q1, [x10, #-640]
    add v0.2d, v10.2d, v8.2d
    add v1.2d, v11.2d, v9.2d
    add v10.2d, v4.2d, v6.2d
    add v11.2d, v5.2d, v7.2d
    add v4.2d, v12.2d, v8.2d
    add v5.2d, v13.2d, v9.2d
    sub v6.2d, v10.2d, v2.2d
    sub v7.2d, v11.2d, v3.2d
    ldp q2, q3, [x7, #-208]
    sub v8.2d, v10.2d, v18.2d
    sub v9.2d, v11.2d, v19.2d
    ldp q10, q11, [x7, #80]
    add x21, x21, x23
    add v18.2d, v8.2d, v12.2d
    add x22, x22, x29
    add v29.2d, v30.2d, v20.2d
    add v19.2d, v9.2d, v13.2d
    add x21, x21, x12, asr #28
    add v25.2d, v23.2d, v26.2d
    ldr q26, [x7, #240]
    add x26, x26, x21, asr #29
    sub v12.2d, v0.2d, v2.2d
    bfi x21, x26, #29, #28
    sub v13.2d, v1.2d, v3.2d
    ldp q0, q1, [x8, #80]
    ldp x23, x20, [x13, #192]
    sub v20.2d, v29.2d, v21.2d
    add x22, x22, x26, asr #28
    ldp x29, x14, [x13, #208]
    add x12, x27, x22, asr #29
    str q22, [x11, #256]
    ldr q22, [x6, #240]
    sub v30.2d, v29.2d, v22.2d
    ldr q22, [x7, #384]
    add v2.2d, v16.2d, v12.2d
    ldp x26, x27, [x25, #96]
    add v3.2d, v17.2d, v13.2d
    bfi x22, x12, #29, #28
    bfi x28, x21, #4, #57
    add v29.2d, v20.2d, v23.2d
    ldr q23, [x8, #240]
    orr x28, x28, x22, lsl #61
    sub v21.2d, v24.2d, v26.2d
    add v24.2d, v28.2d, v21.2d
    stp q18, q19, [x10, #800]
    ldp q18, q19, [x8, #-208]
    sub x26, x26, x23
    add v26.2d, v22.2d, v23.2d
    ldr q22, [x9, #240]
    ldr q23, [x9, #384]
    sub x27, x27, x29
    sub x26, x26, x20
    sub x27, x27, x14
    add x23, x23, x24, lsl #1
    stp q2, q3, [x10, #-352]
    add v2.2d, v10.2d, v18.2d
    add v3.2d, v11.2d, v19.2d
    ldp q18, q19, [x9, #-208]
    sub v10.2d, v4.2d, v0.2d
    sub v11.2d, v5.2d, v1.2d
    ldp q4, q5, [x9, #80]
    add v0.2d, v6.2d, v10.2d
    add v1.2d, v7.2d, v11.2d
    add x29, x29, x20, lsl #1
    ldp x20, x24, [x17, #-48]
    str q29, [x11, #976]
    ldr q29, [x8, #384]
    stp x16, x28, [x0, #192]
    ubfx x28, x22, #3, #54
    ldp x21, x22, [x15, #-48]
    add x21, x21, x20
    add x22, x22, x24
    add x23, x23, x21
    add x29, x29, x22
    stp q0, q1, [x10, #512]
    add v0.2d, v14.2d, v12.2d
    add v1.2d, v15.2d, v13.2d
    add v14.2d, v8.2d, v10.2d
    add v15.2d, v9.2d, v11.2d
    add v12.2d, v6.2d, v18.2d
    add v13.2d, v7.2d, v19.2d
    add v8.2d, v16.2d, v4.2d
    add v9.2d, v17.2d, v5.2d
    sub v10.2d, v0.2d, v2.2d
    sub v11.2d, v1.2d, v3.2d
    sub v6.2d, v14.2d, v2.2d
    ldp q0, q1, [x2, #-176]
    sub v7.2d, v15.2d, v3.2d
    ldr q2, [x1, #112]
    add v18.2d, v10.2d, v12.2d
    ldr q3, [x2, #112]
    ldp q4, q5, [x1, #-176]
    add v19.2d, v11.2d, v13.2d
    add v16.2d, v6.2d, v8.2d
    add v17.2d, v7.2d, v9.2d
    ldp q6, q7, [x3, #-176]
    ldr q9, [x3, #112]
    add x23, x23, x12, asr #28
    str q24, [x11, #400]
    sub v24.2d, v25.2d, v29.2d
    add v25.2d, v30.2d, v24.2d
    add v29.2d, v27.2d, v21.2d
    add v27.2d, v30.2d, v22.2d
    add v21.2d, v28.2d, v23.2d
    add x26, x26, x23, asr #29
    ldr q23, [x3, #256]
    bfi x23, x26, #29, #28
    add x29, x29, x26, asr #28
    ldp q14, q15, [x4, #-176]
    ldp x21, x20, [x13, #224]
    add x12, x27, x29, asr #29
    ldp x22, x24, [x13, #240]
    bfi x29, x12, #29, #28
    add v8.2d, v5.2d, v1.2d
    ldp x26, x27, [x25, #112]
    orr x16, x28, x23, lsl #54
    str q25, [x11, #832]
    add v25.2d, v20.2d, v24.2d
    sub v20.2d, v29.2d, v26.2d
    sub v24.2d, v25.2d, v26.2d
    add v30.2d, v20.2d, v27.2d
    ldr q20, [x2, #256]
    add v22.2d, v24.2d, v21.2d
    ldr d21, [x2, #400]
    ldr d24, [x3, #400]
    ldr q25, [x1, #256]
    add v10.2d, v2.2d, v0.2d
    ubfx x28, x23, #10, #47
    sub v11.2d, v8.2d, v7.2d
    orr x28, x28, x29, lsl #47
    ldr q29, [x4, #256]
    sub v12.2d, v10.2d, v6.2d
    ldr q2, [x5, #112]
    sub v13.2d, v10.2d, v9.2d
    stp q18, q19, [x10, #-64]
    ldp q18, q19, [x5, #-176]
    ldp q6, q10, [x6, #-176]
    stp q16, q17, [x10, #224]
    ldr q16, [x4, #112]
    add v17.2d, v12.2d, v4.2d
    sub x26, x26, x21
    str q30, [x11, #544]
    ldr d30, [x4, #400]
    sub x27, x27, x22
    str q22, [x11, #688]
    ldr d22, [x1, #400]
    add v26.2d, v22.2d, v20.2d
    ldr q20, [x5, #256]
    sub v27.2d, v26.2d, v23.2d
    ldr d23, [x5, #400]
    sub v28.2d, v26.2d, v24.2d
    add v5.2d, v3.2d, v14.2d
    sub x26, x26, x20
    add v22.2d, v27.2d, v25.2d
    add v0.2d, v4.2d, v5.2d
    add v7.2d, v19.2d, v15.2d
    add x21, x21, x14, lsl #1
    add x22, x22, x20, lsl #1
    ldp x20, x14, [x17, #-32]
    add v9.2d, v16.2d, v18.2d
    sub x27, x27, x24
    stp x16, x28, [x0, #208]
    ubfx x28, x29, #17, #40
    ldp x23, x29, [x15, #-32]
    add v3.2d, v2.2d, v5.2d
    ldp q18, q5, [x7, #-176]
    add v26.2d, v21.2d, v29.2d
    ldr d21, [x6, #400]
    sub v14.2d, v7.2d, v10.2d
    add v24.2d, v25.2d, v26.2d
    add x23, x23, x20
    sub v4.2d, v9.2d, v6.2d
    ldr q6, [x7, #112]
    stp q17, q11, [x10, #-608]
    ldr q17, [x6, #112]
    sub v16.2d, v9.2d, v17.2d
    add x29, x29, x14
    add x21, x21, x23
    add v10.2d, v16.2d, v2.2d
    add v29.2d, v30.2d, v20.2d
    add x22, x22, x29
    add v25.2d, v23.2d, v26.2d
    ldr q26, [x7, #256]
    add x21, x21, x12, asr #28
    add x26, x26, x21, asr #29
    sub v9.2d, v8.2d, v5.2d
    sub v20.2d, v29.2d, v21.2d
    str q22, [x11, #272]
    ldr q22, [x6, #256]
    sub v30.2d, v29.2d, v22.2d
    ldr d22, [x7, #400]
    bfi x21, x26, #29, #28
    add v17.2d, v9.2d, v15.2d
    sub v2.2d, v0.2d, v18.2d
    ldr q0, [x8, #112]
    add x22, x22, x26, asr #28
    add x12, x27, x22, asr #29
    ldp x23, x20, [x13, #256]
    add v8.2d, v13.2d, v2.2d
    ldp x29, x14, [x13, #272]
    add v29.2d, v20.2d, v23.2d
    ldr q23, [x8, #256]
    bfi x22, x12, #29, #28
    ldp x26, x27, [x25, #128]
    orr x16, x28, x21, lsl #40
    sub v21.2d, v24.2d, v26.2d
    ubfx x28, x21, #24, #33
    orr x28, x28, x22, lsl #33
    add v18.2d, v11.2d, v14.2d
    stp q10, q19, [x10, #832]
    ldp q10, q19, [x8, #-176]
    sub v9.2d, v1.2d, v19.2d
    add v15.2d, v7.2d, v9.2d
    ldp q7, q9, [x9, #-176]
    add v24.2d, v28.2d, v21.2d
    sub v1.2d, v3.2d, v0.2d
    add v11.2d, v4.2d, v1.2d
    add v26.2d, v22.2d, v23.2d
    ldr q22, [x9, #256]
    ldr d23, [x9, #400]
    sub x26, x26, x23
    sub x27, x27, x29
    sub x26, x26, x20
    stp q8, q17, [x10, #-320]
    sub v8.2d, v18.2d, v5.2d
    ldr q18, [x9, #112]
    add v17.2d, v6.2d, v10.2d
    sub v5.2d, v8.2d, v19.2d
    str q29, [x11, #992]
    ldr d29, [x8, #400]
    add v6.2d, v5.2d, v9.2d
    add v10.2d, v12.2d, v2.2d
    add v3.2d, v16.2d, v1.2d
    add x23, x23, x24, lsl #1
    add x29, x29, x20, lsl #1
    ldp x20, x24, [x17, #-16]
    add v0.2d, v4.2d, v7.2d
    sub x27, x27, x14
    stp x16, x28, [x0, #224]
    ubfx x28, x22, #31, #26
    ldp x21, x22, [x15, #-16]
    sub v8.2d, v3.2d, v17.2d
    add x21, x21, x20
    str q24, [x11, #416]
    sub v24.2d, v25.2d, v29.2d
    add v25.2d, v30.2d, v24.2d
    add v29.2d, v27.2d, v21.2d
    add v27.2d, v30.2d, v22.2d
    add x22, x22, x24
    add x23, x23, x21
    add v21.2d, v28.2d, v23.2d
    add x29, x29, x22
    add x23, x23, x12, asr #28
    add x26, x26, x23, asr #29
    bfi x23, x26, #29, #28
    stp q11, q14, [x10, #544]
    add v11.2d, v13.2d, v18.2d
    sub v14.2d, v10.2d, v17.2d
    add v19.2d, v14.2d, v0.2d
    add v5.2d, v8.2d, v11.2d
    add x29, x29, x26, asr #28
    add x12, x27, x29, asr #29
    bfi x29, x12, #29, #28
    orr x16, x28, x23, lsl #26
    ubfx x28, x23, #38, #19
    orr x28, x28, x29, lsl #19
    lsl x14, x14, #1
    add x14, x14, x12, asr #28
    str q25, [x11, #848]
    add v25.2d, v20.2d, v24.2d
    sub v20.2d, v29.2d, v26.2d
    sub v24.2d, v25.2d, v26.2d
    add v30.2d, v20.2d, v27.2d
    add v22.2d, v24.2d, v21.2d
    sub x25, x17, #3600
    stp q19, q6, [x10, #-32]
    stp q5, q15, [x10, #256]
    mov x10, #0
    str q30, [x11, #560]
    str q22, [x11, #704]
    stp x16, x28, [x0, #240]
    ubfx x28, x29, #45, #12
    mov x4, x28
    bl .Ldifference_stream_carry
    add x3, x19, #1536
        slothy_zone30_begin:
                                        // Instructions:    65
                                        // Expected cycles: 16
                                        // Expected IPC:    4.06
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
        ldp x15, x16, [x3, #96]         // ......*.......................
        adcs x15, x15, xzr              // ......*.......................
        adcs x16, x16, xzr              // ......*.......................
        stp x15, x16, [x3, #96]         // ......*.......................
        ldp x15, x16, [x3, #112]        // .......*......................
        adcs x15, x15, xzr              // .......*......................
        adcs x16, x16, xzr              // .......*......................
        stp x15, x16, [x3, #112]        // .......*......................
        ldp x15, x16, [x3, #128]        // ........*.....................
        adcs x15, x15, xzr              // ........*.....................
        adcs x16, x16, xzr              // ........*.....................
        stp x15, x16, [x3, #128]        // ........*.....................
        ldp x15, x16, [x3, #144]        // .........*....................
        adcs x15, x15, xzr              // .........*....................
        adcs x16, x16, xzr              // .........*....................
        stp x15, x16, [x3, #144]        // .........*....................
        ldp x15, x16, [x3, #160]        // ..........*...................
        adcs x15, x15, xzr              // ..........*...................
        adcs x16, x16, xzr              // ..........*...................
        stp x15, x16, [x3, #160]        // ..........*...................
        ldp x16, x15, [x3, #176]        // ...........*..................
        adcs x16, x16, xzr              // ...........*..................
        adcs x15, x15, xzr              // ...........*..................
        stp x16, x15, [x3, #176]        // ...........*..................
        ldp x15, x16, [x3, #192]        // ............*.................
        adcs x15, x15, xzr              // ............*.................
        adcs x16, x16, xzr              // ............*.................
        stp x15, x16, [x3, #192]        // ............*.................
        ldp x16, x15, [x3, #208]        // .............*................
        adcs x16, x16, xzr              // .............*................
        adcs x15, x15, xzr              // .............*................
        stp x16, x15, [x3, #208]        // .............*................
        ldp x16, x15, [x3, #224]        // ..............*...............
        adcs x16, x16, xzr              // ..............*...............
        adcs x15, x15, xzr              // ..............*...............
        stp x16, x15, [x3, #224]        // ..............*...............
        ldp x15, x16, [x3, #240]        // ...............*..............
        adcs x15, x15, xzr              // ...............*..............
        adcs x16, x16, xzr              // ...............*..............
        stp x15, x16, [x3, #240]        // ...............*..............
        adc x7, xzr, xzr                // ................*.............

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
        // ldp x15, x16, [x3, #96]       // ......*........................
        // adcs x15, x15, xzr            // ......*........................
        // adcs x16, x16, xzr            // ......*........................
        // stp x15, x16, [x3, #96]       // ......*........................
        // ldp x15, x16, [x3, #112]      // .......*.......................
        // adcs x15, x15, xzr            // .......*.......................
        // adcs x16, x16, xzr            // .......*.......................
        // stp x15, x16, [x3, #112]      // .......*.......................
        // ldp x15, x16, [x3, #128]      // ........*......................
        // adcs x15, x15, xzr            // ........*......................
        // adcs x16, x16, xzr            // ........*......................
        // stp x15, x16, [x3, #128]      // ........*......................
        // ldp x15, x16, [x3, #144]      // .........*.....................
        // adcs x15, x15, xzr            // .........*.....................
        // adcs x16, x16, xzr            // .........*.....................
        // stp x15, x16, [x3, #144]      // .........*.....................
        // ldp x15, x16, [x3, #160]      // ..........*....................
        // adcs x15, x15, xzr            // ..........*....................
        // adcs x16, x16, xzr            // ..........*....................
        // stp x15, x16, [x3, #160]      // ..........*....................
        // ldp x16, x15, [x3, #176]      // ...........*...................
        // adcs x16, x16, xzr            // ...........*...................
        // adcs x15, x15, xzr            // ...........*...................
        // stp x16, x15, [x3, #176]      // ...........*...................
        // ldp x15, x16, [x3, #192]      // ............*..................
        // adcs x15, x15, xzr            // ............*..................
        // adcs x16, x16, xzr            // ............*..................
        // stp x15, x16, [x3, #192]      // ............*..................
        // ldp x16, x15, [x3, #208]      // .............*.................
        // adcs x16, x16, xzr            // .............*.................
        // adcs x15, x15, xzr            // .............*.................
        // stp x16, x15, [x3, #208]      // .............*.................
        // ldp x16, x15, [x3, #224]      // ..............*................
        // adcs x16, x16, xzr            // ..............*................
        // adcs x15, x15, xzr            // ..............*................
        // stp x16, x15, [x3, #224]      // ..............*................
        // ldp x15, x16, [x3, #240]      // ...............*...............
        // adcs x15, x15, xzr            // ...............*...............
        // adcs x16, x16, xzr            // ...............*...............
        // stp x15, x16, [x3, #240]      // ...............*...............
        // adc x7, xzr, xzr              // ................*..............

        slothy_zone30_end:
        slothy_zone31_begin:
                                        // Instructions:    64
                                        // Expected cycles: 16
                                        // Expected IPC:    4.00
                                        //
                                        // ----- cycle (expected) ------>
                                        // 0                        25
                                        // |------------------------|----
        ldp x16, x15, [x3, #256]        // *.............................
        adds x16, x16, x7               // *.............................
        adcs x15, x15, xzr              // *.............................
        stp x16, x15, [x3, #256]        // *.............................
        ldp x16, x15, [x3, #272]        // .*............................
        adcs x16, x16, xzr              // .*............................
        adcs x15, x15, xzr              // .*............................
        stp x16, x15, [x3, #272]        // .*............................
        ldp x16, x15, [x3, #288]        // ..*...........................
        adcs x16, x16, xzr              // ..*...........................
        adcs x15, x15, xzr              // ..*...........................
        stp x16, x15, [x3, #288]        // ..*...........................
        ldp x16, x15, [x3, #304]        // ...*..........................
        adcs x16, x16, xzr              // ...*..........................
        adcs x15, x15, xzr              // ...*..........................
        stp x16, x15, [x3, #304]        // ...*..........................
        ldp x16, x15, [x3, #320]        // ....*.........................
        adcs x16, x16, xzr              // ....*.........................
        adcs x15, x15, xzr              // ....*.........................
        stp x16, x15, [x3, #320]        // ....*.........................
        ldp x16, x15, [x3, #336]        // .....*........................
        adcs x16, x16, xzr              // .....*........................
        adcs x15, x15, xzr              // .....*........................
        stp x16, x15, [x3, #336]        // .....*........................
        ldp x16, x15, [x3, #352]        // ......*.......................
        adcs x16, x16, xzr              // ......*.......................
        adcs x15, x15, xzr              // ......*.......................
        stp x16, x15, [x3, #352]        // ......*.......................
        ldp x16, x15, [x3, #368]        // .......*......................
        adcs x16, x16, xzr              // .......*......................
        adcs x15, x15, xzr              // .......*......................
        stp x16, x15, [x3, #368]        // .......*......................
        ldp x16, x15, [x3, #384]        // ........*.....................
        adcs x16, x16, xzr              // ........*.....................
        adcs x15, x15, xzr              // ........*.....................
        stp x16, x15, [x3, #384]        // ........*.....................
        ldp x16, x15, [x3, #400]        // .........*....................
        adcs x16, x16, xzr              // .........*....................
        adcs x15, x15, xzr              // .........*....................
        stp x16, x15, [x3, #400]        // .........*....................
        ldp x16, x15, [x3, #416]        // ..........*...................
        adcs x16, x16, xzr              // ..........*...................
        adcs x15, x15, xzr              // ..........*...................
        stp x16, x15, [x3, #416]        // ..........*...................
        ldp x16, x15, [x3, #432]        // ...........*..................
        adcs x16, x16, xzr              // ...........*..................
        adcs x15, x15, xzr              // ...........*..................
        stp x16, x15, [x3, #432]        // ...........*..................
        ldp x16, x15, [x3, #448]        // ............*.................
        adcs x16, x16, xzr              // ............*.................
        adcs x15, x15, xzr              // ............*.................
        stp x16, x15, [x3, #448]        // ............*.................
        ldp x16, x15, [x3, #464]        // .............*................
        adcs x16, x16, xzr              // .............*................
        adcs x15, x15, xzr              // .............*................
        stp x16, x15, [x3, #464]        // .............*................
        ldp x16, x15, [x3, #480]        // ..............*...............
        adcs x16, x16, xzr              // ..............*...............
        adcs x15, x15, xzr              // ..............*...............
        stp x16, x15, [x3, #480]        // ..............*...............
        ldp x16, x15, [x3, #496]        // ...............*..............
        adcs x16, x16, xzr              // ...............*..............
        adc x15, x15, xzr               // ...............*..............
        stp x16, x15, [x3, #496]        // ...............*..............

                                         // ------ cycle (expected) ------>
                                         // 0                        25
                                         // |------------------------|-----
        // ldp x16, x15, [x3, #256]      // *..............................
        // adds x16, x16, x7             // *..............................
        // adcs x15, x15, xzr            // *..............................
        // stp x16, x15, [x3, #256]      // *..............................
        // ldp x16, x15, [x3, #272]      // .*.............................
        // adcs x16, x16, xzr            // .*.............................
        // adcs x15, x15, xzr            // .*.............................
        // stp x16, x15, [x3, #272]      // .*.............................
        // ldp x16, x15, [x3, #288]      // ..*............................
        // adcs x16, x16, xzr            // ..*............................
        // adcs x15, x15, xzr            // ..*............................
        // stp x16, x15, [x3, #288]      // ..*............................
        // ldp x16, x15, [x3, #304]      // ...*...........................
        // adcs x16, x16, xzr            // ...*...........................
        // adcs x15, x15, xzr            // ...*...........................
        // stp x16, x15, [x3, #304]      // ...*...........................
        // ldp x16, x15, [x3, #320]      // ....*..........................
        // adcs x16, x16, xzr            // ....*..........................
        // adcs x15, x15, xzr            // ....*..........................
        // stp x16, x15, [x3, #320]      // ....*..........................
        // ldp x16, x15, [x3, #336]      // .....*.........................
        // adcs x16, x16, xzr            // .....*.........................
        // adcs x15, x15, xzr            // .....*.........................
        // stp x16, x15, [x3, #336]      // .....*.........................
        // ldp x16, x15, [x3, #352]      // ......*........................
        // adcs x16, x16, xzr            // ......*........................
        // adcs x15, x15, xzr            // ......*........................
        // stp x16, x15, [x3, #352]      // ......*........................
        // ldp x16, x15, [x3, #368]      // .......*.......................
        // adcs x16, x16, xzr            // .......*.......................
        // adcs x15, x15, xzr            // .......*.......................
        // stp x16, x15, [x3, #368]      // .......*.......................
        // ldp x16, x15, [x3, #384]      // ........*......................
        // adcs x16, x16, xzr            // ........*......................
        // adcs x15, x15, xzr            // ........*......................
        // stp x16, x15, [x3, #384]      // ........*......................
        // ldp x16, x15, [x3, #400]      // .........*.....................
        // adcs x16, x16, xzr            // .........*.....................
        // adcs x15, x15, xzr            // .........*.....................
        // stp x16, x15, [x3, #400]      // .........*.....................
        // ldp x16, x15, [x3, #416]      // ..........*....................
        // adcs x16, x16, xzr            // ..........*....................
        // adcs x15, x15, xzr            // ..........*....................
        // stp x16, x15, [x3, #416]      // ..........*....................
        // ldp x16, x15, [x3, #432]      // ...........*...................
        // adcs x16, x16, xzr            // ...........*...................
        // adcs x15, x15, xzr            // ...........*...................
        // stp x16, x15, [x3, #432]      // ...........*...................
        // ldp x16, x15, [x3, #448]      // ............*..................
        // adcs x16, x16, xzr            // ............*..................
        // adcs x15, x15, xzr            // ............*..................
        // stp x16, x15, [x3, #448]      // ............*..................
        // ldp x16, x15, [x3, #464]      // .............*.................
        // adcs x16, x16, xzr            // .............*.................
        // adcs x15, x15, xzr            // .............*.................
        // stp x16, x15, [x3, #464]      // .............*.................
        // ldp x16, x15, [x3, #480]      // ..............*................
        // adcs x16, x16, xzr            // ..............*................
        // adcs x15, x15, xzr            // ..............*................
        // stp x16, x15, [x3, #480]      // ..............*................
        // ldp x16, x15, [x3, #496]      // ...............*...............
        // adcs x16, x16, xzr            // ...............*...............
        // adc x15, x15, xzr             // ...............*...............
        // stp x16, x15, [x3, #496]      // ...............*...............

        slothy_zone31_end:
    add sp, sp, #4, lsl #12
    add sp, sp, #3952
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
.p2align 5
.Lwk_pack_pair:
    add x10, x1, #256
    add x11, x2, #256
    adr x12, .Lwk_round_shifts
    ldr q31, [x12]
    ldur x6, [x1, #0]
    ldur x7, [x1, #7]
    ldur x13, [x2, #0]
    ldur x14, [x2, #7]
    ldur x15, [x10, #0]
    ldur x16, [x10, #7]
    ldur x17, [x11, #0]
    ldur x24, [x11, #7]
    lsl x26, x6, #7
    lsl x27, x7, #6
    ldur x28, [x1, #128]
    ldur x29, [x1, #135]
    bfxil x26, x26, #4, #32
    bfxil x27, x27, #4, #32
    lsl x6, x13, #7
    fmov d0, x26
    fmov d1, x27
    ldur x7, [x2, #128]
    bfxil x6, x6, #4, #32
    lsl x13, x14, #6
    zip1 v2.2d, v0.2d, v1.2d
    ldur x26, [x2, #135]
    bfxil x13, x13, #4, #32
    lsl x27, x15, #3
    fmov d3, x6
    lsl x14, x16, #2
    ldur x15, [x10, #128]
    bfxil x27, x27, #4, #32
    bfxil x14, x14, #4, #32
    ldur x6, [x10, #135]
    mov v3.d[1], x13
    lsl x16, x17, #3
    fmov d4, x27
    ldur x13, [x11, #128]
    fmov d5, x14
    bfxil x16, x16, #4, #32
    lsl x17, x24, #2
    zip1 v6.2d, v4.2d, v5.2d
    ldur x27, [x11, #135]
    bfxil x17, x17, #4, #32
    lsl x14, x28, #5
    srshl v7.4s, v2.4s, v31.4s
    str q7, [x0, #0]
    fmov d8, x16
    lsl x24, x29, #4
    bfxil x14, x14, #4, #32
    bfxil x24, x24, #4, #32
    mov v8.d[1], x17
    srshl v9.4s, v3.4s, v31.4s
    addp v10.4s, v7.4s, v9.4s
    str q10, [x25, #0]
    lsl x28, x7, #5
    fmov d11, x14
    fmov d12, x24
    bfxil x28, x28, #4, #32
    lsl x16, x26, #4
    zip1 v13.2d, v11.2d, v12.2d
    bfxil x16, x16, #4, #32
    lsl x29, x15, #1
    srshl v14.4s, v6.4s, v31.4s
    str q14, [x0, #288]
    fmov d15, x28
    ldur x17, [x1, #14]
    ldur x7, [x1, #21]
    bfxil x29, x29, #4, #32
    bfxil x6, x6, #4, #32
    mov v15.d[1], x16
    lsl x14, x13, #1
    srshl v16.4s, v8.4s, v31.4s
    addp v17.4s, v14.4s, v16.4s
    str q17, [x25, #288]
    fmov d18, x29
    ldur x24, [x2, #14]
    fmov d19, x6
    bfxil x14, x14, #4, #32
    ldur x26, [x2, #21]
    zip1 v20.2d, v18.2d, v19.2d
    bfxil x27, x27, #4, #32
    fmov d21, x14
    ldur x15, [x10, #14]
    srshl v22.4s, v13.4s, v31.4s
    str q22, [x0, #144]
    ldur x28, [x10, #21]
    mov v21.d[1], x27
    ldur x16, [x11, #14]
    srshl v23.4s, v15.4s, v31.4s
    addp v24.4s, v22.4s, v23.4s
    str q24, [x25, #144]
    ldur x13, [x11, #21]
    ldur x29, [x1, #142]
    ldur x6, [x1, #149]
    lsl x14, x17, #5
    srshl v25.4s, v20.4s, v31.4s
    str q25, [x0, #432]
    lsl x27, x7, #4
    bfxil x14, x14, #4, #32
    bfxil x27, x27, #4, #32
    ldur x17, [x2, #142]
    srshl v26.4s, v21.4s, v31.4s
    addp v27.4s, v25.4s, v26.4s
    str q27, [x25, #432]
    lsl x7, x24, #5
    sub v28.4s, v22.4s, v7.4s
    sub v29.4s, v25.4s, v14.4s
    str q28, [x9, #0]
    fmov d30, x14
    str q29, [x9, #144]
    fmov d0, x27
    bfxil x7, x7, #4, #32
    ldur x24, [x2, #149]
    sub v1.4s, v14.4s, v7.4s
    str q1, [x9, #288]
    lsl x14, x26, #4
    sub v4.4s, v25.4s, v22.4s
    str q4, [x9, #432]
    sub v5.4s, v29.4s, v28.4s
    str q5, [x9, #576]
    ldur x27, [x10, #142]
    zip1 v2.2d, v30.2d, v0.2d
    ldur x26, [x10, #150]
    sub v3.4s, v23.4s, v9.4s
    bfxil x14, x14, #4, #32
    lsl x15, x15, #1
    sub v11.4s, v26.4s, v16.4s
    fmov d12, x7
    bfxil x15, x15, #4, #32
    bfxil x28, x28, #4, #32
    sub v6.4s, v16.4s, v9.4s
    sub v8.4s, v26.4s, v23.4s
    sub v18.4s, v11.4s, v3.4s
    mov v12.d[1], x14
    ldur x7, [x11, #142]
    sub v19.4s, v24.4s, v10.4s
    str q19, [x25, #576]
    lsl x14, x16, #1
    ldur x16, [x11, #150]
    sub v13.4s, v27.4s, v17.4s
    str q13, [x25, #720]
    sub v15.4s, v17.4s, v10.4s
    str q15, [x25, #864]
    fmov d20, x15
    sub v21.4s, v27.4s, v24.4s
    str q21, [x25, #1008]
    fmov d14, x28
    bfxil x14, x14, #4, #32
    zip1 v7.2d, v20.2d, v14.2d
    bfxil x13, x13, #4, #32
    lsl x15, x29, #3
    fmov d1, x14
    lsl x28, x6, #2
    bfxil x15, x15, #4, #32
    srshl v25.4s, v2.4s, v31.4s
    bfxil x28, x28, #4, #32
    mov v1.d[1], x13
    lsl x29, x17, #3
    fmov d22, x15
    fmov d4, x28
    srshl v29.4s, v12.4s, v31.4s
    stp q9, q29, [x8, #0]
    addp v28.4s, v25.4s, v29.4s
    bfxil x29, x29, #4, #32
    lsl x14, x24, #2
    zip1 v5.2d, v22.2d, v4.2d
    bfxil x14, x14, #4, #32
    extr x6, x26, x27, #1
    fmov d30, x29
    lsl x13, x26, #6
    srshl v0.4s, v7.4s, v31.4s
    bfxil x6, x6, #4, #32
    ldur x17, [x1, #28]
    bfxil x13, x13, #4, #32
    ldur x15, [x1, #35]
    mov v30.d[1], x14
    extr x28, x16, x7, #1
    srshl v19.4s, v1.4s, v31.4s
    stp q16, q19, [x8, #288]
    addp v13.4s, v0.4s, v19.4s
    fmov d17, x6
    fmov d10, x13
    bfxil x28, x28, #4, #32
    ldur x24, [x2, #28]
    lsl x27, x16, #6
    zip1 v15.2d, v17.2d, v10.2d
    bfxil x27, x27, #4, #32
    fmov d27, x28
    ldur x29, [x2, #35]
    srshl v24.4s, v5.4s, v31.4s
    ldur x26, [x10, #28]
    ldur x14, [x10, #36]
    mov v27.d[1], x27
    srshl v21.4s, v30.4s, v31.4s
    stp q23, q21, [x8, #144]
    addp v20.4s, v24.4s, v21.4s
    ldur x7, [x11, #28]
    ldur x6, [x11, #36]
    srshl v14.4s, v15.4s, v31.4s
    lsl x13, x17, #3
    lsl x16, x15, #2
    ldur x28, [x1, #156]
    bfxil x13, x13, #4, #32
    bfxil x16, x16, #4, #32
    ldur x27, [x1, #163]
    srshl v2.4s, v27.4s, v31.4s
    stp q26, q2, [x8, #432]
    addp v12.4s, v14.4s, v2.4s
    sub v9.4s, v24.4s, v25.4s
    sub v22.4s, v14.4s, v0.4s
    str q9, [x9, #16]
    str q22, [x9, #160]
    lsl x17, x24, #3
    fmov d4, x13
    ldur x15, [x2, #156]
    fmov d7, x16
    sub v1.4s, v0.4s, v25.4s
    str q1, [x9, #304]
    bfxil x17, x17, #4, #32
    sub v16.4s, v14.4s, v24.4s
    str q16, [x9, #448]
    sub v17.4s, v22.4s, v9.4s
    str q17, [x9, #592]
    lsl x24, x29, #2
    sub v10.4s, v21.4s, v29.4s
    sub v5.4s, v2.4s, v19.4s
    stp q3, q10, [x3, #0]
    zip1 v30.2d, v4.2d, v7.2d
    stp q11, q5, [x3, #144]
    ldur x13, [x2, #163]
    bfxil x24, x24, #4, #32
    extr x16, x14, x26, #1
    ldur x29, [x10, #157]
    fmov d23, x17
    lsl x26, x14, #6
    ldur x17, [x10, #164]
    sub v15.4s, v19.4s, v29.4s
    stp q6, q15, [x3, #288]
    sub v27.4s, v2.4s, v21.4s
    stp q8, q27, [x3, #432]
    bfxil x16, x16, #4, #32
    sub v26.4s, v5.4s, v10.4s
    stp q18, q26, [x3, #576]
    bfxil x26, x26, #4, #32
    mov v23.d[1], x24
    sub v1.4s, v20.4s, v28.4s
    extr x14, x6, x7, #1
    ldur x24, [x11, #157]
    sub v16.4s, v12.4s, v13.4s
    fmov d22, x16
    sub v9.4s, v13.4s, v28.4s
    fmov d17, x26
    sub v3.4s, v12.4s, v20.4s
    str q3, [x25, #1024]
    bfxil x14, x14, #4, #32
    lsl x7, x6, #6
    ldur x16, [x11, #164]
    zip1 v4.2d, v22.2d, v17.2d
    bfxil x7, x7, #4, #32
    lsl x26, x28, #1
    srshl v7.4s, v30.4s, v31.4s
    stp q25, q7, [x0, #16]
    fmov d11, x14
    bfxil x26, x26, #4, #32
    bfxil x27, x27, #4, #32
    mov v11.d[1], x7
    lsl x6, x15, #1
    srshl v19.4s, v23.4s, v31.4s
    addp v29.4s, v7.4s, v19.4s
    stp q28, q29, [x25, #16]
    fmov d6, x26
    fmov d15, x27
    bfxil x6, x6, #4, #32
    zip1 v2.2d, v6.2d, v15.2d
    bfxil x13, x13, #4, #32
    lsl x28, x29, #5
    fmov d21, x6
    lsl x14, x17, #4
    srshl v8.4s, v4.4s, v31.4s
    stp q0, q8, [x0, #304]
    ldur x7, [x1, #42]
    bfxil x28, x28, #4, #32
    bfxil x14, x14, #4, #32
    ldur x15, [x1, #49]
    mov v21.d[1], x13
    lsl x26, x24, #5
    fmov d27, x28
    ldur x27, [x2, #42]
    srshl v5.4s, v11.4s, v31.4s
    addp v10.4s, v8.4s, v5.4s
    stp q13, q10, [x25, #304]
    fmov d18, x14
    bfxil x26, x26, #4, #32
    lsl x29, x16, #4
    zip1 v26.2d, v27.2d, v18.2d
    ldur x6, [x2, #49]
    bfxil x29, x29, #4, #32
    ldur x17, [x10, #43]
    fmov d3, x26
    ldur x13, [x10, #50]
    srshl v22.4s, v2.4s, v31.4s
    stp q24, q22, [x0, #160]
    mov v3.d[1], x29
    ldur x24, [x11, #43]
    srshl v17.4s, v21.4s, v31.4s
    addp v30.4s, v22.4s, v17.4s
    stp q20, q30, [x25, #160]
    ldur x28, [x11, #50]
    ldur x14, [x1, #170]
    ldur x16, [x1, #178]
    srshl v25.4s, v26.4s, v31.4s
    stp q14, q25, [x0, #448]
    lsl x26, x7, #1
    bfxil x26, x26, #4, #32
    bfxil x15, x15, #4, #32
    ldur x29, [x2, #170]
    lsl x7, x27, #1
    ldur x27, [x2, #178]
    srshl v23.4s, v3.4s, v31.4s
    addp v28.4s, v25.4s, v23.4s
    stp q12, q28, [x25, #448]
    sub v6.4s, v22.4s, v7.4s
    fmov d15, x26
    sub v4.4s, v25.4s, v8.4s
    str q6, [x9, #32]
    fmov d0, x15
    bfxil x7, x7, #4, #32
    str q4, [x9, #176]
    sub v11.4s, v8.4s, v7.4s
    str q11, [x9, #320]
    sub v13.4s, v25.4s, v22.4s
    str q13, [x9, #464]
    sub v27.4s, v4.4s, v6.4s
    str q27, [x9, #608]
    zip1 v18.2d, v15.2d, v0.2d
    bfxil x6, x6, #4, #32
    lsl x26, x17, #5
    ldur x15, [x10, #171]
    fmov d2, x7
    lsl x17, x13, #4
    ldur x7, [x10, #178]
    sub v24.4s, v17.4s, v19.4s
    sub v21.4s, v23.4s, v5.4s
    bfxil x26, x26, #4, #32
    bfxil x17, x17, #4, #32
    sub v20.4s, v5.4s, v19.4s
    mov v2.d[1], x6
    sub v26.4s, v23.4s, v17.4s
    sub v14.4s, v21.4s, v24.4s
    lsl x13, x24, #5
    ldur x6, [x11, #171]
    sub v3.4s, v30.4s, v29.4s
    stp q1, q3, [x25, #592]
    sub v12.4s, v28.4s, v10.4s
    stp q16, q12, [x25, #736]
    fmov d8, x26
    sub v7.4s, v10.4s, v29.4s
    stp q9, q7, [x25, #880]
    fmov d11, x17
    sub v25.4s, v28.4s, v30.4s
    str q25, [x25, #1040]
    bfxil x13, x13, #4, #32
    lsl x24, x28, #4
    ldur x26, [x11, #178]
    zip1 v22.2d, v8.2d, v11.2d
    bfxil x24, x24, #4, #32
    extr x17, x16, x14, #1
    fmov d13, x13
    lsl x28, x16, #6
    srshl v4.4s, v18.4s, v31.4s
    bfxil x17, x17, #4, #32
    bfxil x28, x28, #4, #32
    mov v13.d[1], x24
    extr x14, x27, x29, #1
    srshl v6.4s, v2.4s, v31.4s
    stp q19, q6, [x8, #32]
    addp v27.4s, v4.4s, v6.4s
    fmov d15, x17
    fmov d0, x28
    bfxil x14, x14, #4, #32
    lsl x13, x27, #6
    zip1 v1.2d, v15.2d, v0.2d
    bfxil x13, x13, #4, #32
    lsl x16, x15, #3
    fmov d3, x14
    lsl x24, x7, #2
    srshl v16.4s, v22.4s, v31.4s
    bfxil x16, x16, #4, #32
    ldur x29, [x1, #56]
    bfxil x24, x24, #4, #32
    ldur x17, [x1, #64]
    mov v3.d[1], x13
    lsl x28, x6, #3
    srshl v12.4s, v13.4s, v31.4s
    stp q5, q12, [x8, #320]
    addp v10.4s, v16.4s, v12.4s
    fmov d29, x16
    fmov d9, x24
    bfxil x28, x28, #4, #32
    ldur x27, [x2, #56]
    ldur x15, [x2, #64]
    lsl x14, x26, #2
    zip1 v7.2d, v29.2d, v9.2d
    bfxil x14, x14, #4, #32
    fmov d28, x28
    srshl v30.4s, v1.4s, v31.4s
    ldur x7, [x10, #57]
    ldur x13, [x10, #64]
    mov v28.d[1], x14
    srshl v25.4s, v3.4s, v31.4s
    stp q17, q25, [x8, #176]
    addp v8.4s, v30.4s, v25.4s
    ldur x6, [x11, #57]
    ldur x16, [x11, #64]
    srshl v11.4s, v7.4s, v31.4s
    extr x24, x17, x29, #1
    lsl x26, x17, #6
    ldur x28, [x1, #185]
    ldur x14, [x1, #192]
    bfxil x24, x24, #4, #32
    bfxil x26, x26, #4, #32
    srshl v18.4s, v28.4s, v31.4s
    stp q23, q18, [x8, #464]
    addp v2.4s, v11.4s, v18.4s
    sub v19.4s, v30.4s, v4.4s
    sub v15.4s, v11.4s, v16.4s
    str q19, [x9, #48]
    str q15, [x9, #192]
    extr x29, x15, x27, #1
    fmov d0, x24
    fmov d22, x26
    ldur x17, [x2, #185]
    sub v13.4s, v16.4s, v4.4s
    str q13, [x9, #336]
    bfxil x29, x29, #4, #32
    sub v5.4s, v11.4s, v30.4s
    str q5, [x9, #480]
    sub v29.4s, v15.4s, v19.4s
    str q29, [x9, #624]
    lsl x27, x15, #6
    sub v9.4s, v25.4s, v6.4s
    sub v1.4s, v18.4s, v12.4s
    stp q24, q9, [x3, #32]
    zip1 v3.2d, v0.2d, v22.2d
    ldur x24, [x2, #192]
    stp q21, q1, [x3, #176]
    bfxil x27, x27, #4, #32
    lsl x26, x7, #3
    fmov d17, x29
    lsl x15, x13, #2
    ldur x7, [x10, #185]
    sub v7.4s, v12.4s, v6.4s
    stp q20, q7, [x3, #320]
    sub v28.4s, v18.4s, v25.4s
    stp q26, q28, [x3, #464]
    bfxil x26, x26, #4, #32
    sub v23.4s, v1.4s, v9.4s
    stp q14, q23, [x3, #608]
    bfxil x15, x15, #4, #32
    ldur x29, [x10, #192]
    mov v17.d[1], x27
    sub v13.4s, v8.4s, v27.4s
    lsl x13, x6, #3
    sub v5.4s, v2.4s, v10.4s
    fmov d15, x26
    ldur x27, [x11, #185]
    sub v19.4s, v10.4s, v27.4s
    fmov d29, x15
    sub v24.4s, v2.4s, v8.4s
    str q24, [x25, #1056]
    bfxil x13, x13, #4, #32
    lsl x6, x16, #2
    zip1 v0.2d, v15.2d, v29.2d
    ldur x26, [x11, #192]
    bfxil x6, x6, #4, #32
    lsl x15, x28, #5
    srshl v22.4s, v3.4s, v31.4s
    stp q4, q22, [x0, #48]
    fmov d21, x13
    lsl x16, x14, #4
    bfxil x15, x15, #4, #32
    bfxil x16, x16, #4, #32
    mov v21.d[1], x6
    srshl v12.4s, v17.4s, v31.4s
    addp v6.4s, v22.4s, v12.4s
    stp q27, q6, [x25, #48]
    lsl x28, x17, #5
    fmov d20, x15
    fmov d7, x16
    bfxil x28, x28, #4, #32
    lsl x13, x24, #4
    zip1 v18.2d, v20.2d, v7.2d
    bfxil x13, x13, #4, #32
    lsl x14, x7, #1
    srshl v25.4s, v0.4s, v31.4s
    stp q16, q25, [x0, #336]
    fmov d26, x28
    ldur x6, [x1, #71]
    ldur x17, [x1, #78]
    bfxil x14, x14, #4, #32
    bfxil x29, x29, #4, #32
    mov v26.d[1], x13
    lsl x15, x27, #1
    srshl v28.4s, v21.4s, v31.4s
    addp v1.4s, v25.4s, v28.4s
    stp q10, q1, [x25, #336]
    fmov d9, x14
    ldur x16, [x2, #71]
    fmov d14, x29
    bfxil x15, x15, #4, #32
    ldur x24, [x2, #78]
    zip1 v23.2d, v9.2d, v14.2d
    bfxil x26, x26, #4, #32
    fmov d24, x15
    ldur x7, [x10, #71]
    srshl v15.4s, v18.4s, v31.4s
    stp q30, q15, [x0, #192]
    ldur x28, [x10, #78]
    mov v24.d[1], x26
    ldur x13, [x11, #71]
    srshl v29.4s, v26.4s, v31.4s
    addp v3.4s, v15.4s, v29.4s
    stp q8, q3, [x25, #192]
    ldur x27, [x11, #78]
    ldur x14, [x1, #199]
    ldur x29, [x1, #206]
    lsl x15, x6, #5
    srshl v4.4s, v23.4s, v31.4s
    stp q11, q4, [x0, #480]
    lsl x26, x17, #4
    bfxil x15, x15, #4, #32
    bfxil x26, x26, #4, #32
    ldur x6, [x2, #199]
    srshl v17.4s, v24.4s, v31.4s
    addp v27.4s, v4.4s, v17.4s
    stp q2, q27, [x25, #480]
    lsl x17, x16, #5
    sub v20.4s, v15.4s, v22.4s
    sub v7.4s, v4.4s, v25.4s
    str q20, [x9, #64]
    fmov d0, x15
    str q7, [x9, #208]
    fmov d16, x26
    bfxil x17, x17, #4, #32
    ldur x16, [x2, #206]
    sub v21.4s, v25.4s, v22.4s
    str q21, [x9, #352]
    lsl x15, x24, #4
    sub v10.4s, v4.4s, v15.4s
    str q10, [x9, #496]
    sub v9.4s, v7.4s, v20.4s
    str q9, [x9, #640]
    ldur x26, [x10, #199]
    zip1 v14.2d, v0.2d, v16.2d
    ldur x24, [x10, #207]
    sub v18.4s, v29.4s, v12.4s
    bfxil x15, x15, #4, #32
    lsl x7, x7, #1
    sub v30.4s, v17.4s, v28.4s
    fmov d26, x17
    bfxil x7, x7, #4, #32
    bfxil x28, x28, #4, #32
    sub v8.4s, v28.4s, v12.4s
    sub v23.4s, v17.4s, v29.4s
    sub v11.4s, v30.4s, v18.4s
    mov v26.d[1], x15
    ldur x17, [x11, #199]
    sub v24.4s, v3.4s, v6.4s
    stp q13, q24, [x25, #624]
    lsl x15, x13, #1
    ldur x13, [x11, #207]
    sub v2.4s, v27.4s, v1.4s
    stp q5, q2, [x25, #768]
    sub v25.4s, v1.4s, v6.4s
    stp q19, q25, [x25, #912]
    fmov d22, x7
    sub v21.4s, v27.4s, v3.4s
    str q21, [x25, #1072]
    fmov d4, x28
    bfxil x15, x15, #4, #32
    zip1 v15.2d, v22.2d, v4.2d
    bfxil x27, x27, #4, #32
    lsl x7, x14, #3
    fmov d10, x15
    lsl x28, x29, #2
    bfxil x7, x7, #4, #32
    srshl v7.4s, v14.4s, v31.4s
    bfxil x28, x28, #4, #32
    mov v10.d[1], x27
    lsl x14, x6, #3
    fmov d20, x7
    fmov d9, x28
    srshl v0.4s, v26.4s, v31.4s
    stp q12, q0, [x8, #64]
    addp v16.4s, v7.4s, v0.4s
    bfxil x14, x14, #4, #32
    lsl x15, x16, #2
    zip1 v13.2d, v20.2d, v9.2d
    bfxil x15, x15, #4, #32
    extr x29, x24, x26, #1
    fmov d24, x14
    lsl x27, x24, #6
    srshl v5.4s, v15.4s, v31.4s
    bfxil x29, x29, #4, #32
    ldur x6, [x1, #85]
    bfxil x27, x27, #4, #32
    ldur x7, [x1, #92]
    mov v24.d[1], x15
    extr x28, x13, x17, #1
    srshl v2.4s, v10.4s, v31.4s
    stp q28, q2, [x8, #352]
    addp v1.4s, v5.4s, v2.4s
    fmov d6, x29
    fmov d19, x27
    bfxil x28, x28, #4, #32
    ldur x16, [x2, #85]
    lsl x26, x13, #6
    zip1 v25.2d, v6.2d, v19.2d
    bfxil x26, x26, #4, #32
    fmov d27, x28
    ldur x14, [x2, #92]
    srshl v3.4s, v13.4s, v31.4s
    ldur x24, [x10, #85]
    ldur x15, [x10, #93]
    mov v27.d[1], x26
    srshl v21.4s, v24.4s, v31.4s
    stp q29, q21, [x8, #208]
    addp v22.4s, v3.4s, v21.4s
    ldur x17, [x11, #85]
    ldur x29, [x11, #93]
    srshl v4.4s, v25.4s, v31.4s
    lsl x27, x6, #3
    lsl x13, x7, #2
    ldur x28, [x1, #213]
    bfxil x27, x27, #4, #32
    bfxil x13, x13, #4, #32
    ldur x26, [x1, #220]
    srshl v14.4s, v27.4s, v31.4s
    stp q17, q14, [x8, #496]
    addp v26.4s, v4.4s, v14.4s
    sub v12.4s, v3.4s, v7.4s
    sub v20.4s, v4.4s, v5.4s
    str q12, [x9, #80]
    str q20, [x9, #224]
    lsl x6, x16, #3
    fmov d9, x27
    ldur x7, [x2, #213]
    fmov d15, x13
    sub v10.4s, v5.4s, v7.4s
    str q10, [x9, #368]
    bfxil x6, x6, #4, #32
    sub v28.4s, v4.4s, v3.4s
    str q28, [x9, #512]
    sub v6.4s, v20.4s, v12.4s
    str q6, [x9, #656]
    lsl x16, x14, #2
    sub v19.4s, v21.4s, v0.4s
    sub v13.4s, v14.4s, v2.4s
    stp q18, q19, [x3, #64]
    zip1 v24.2d, v9.2d, v15.2d
    stp q30, q13, [x3, #208]
    ldur x27, [x2, #220]
    bfxil x16, x16, #4, #32
    extr x13, x15, x24, #1
    ldur x14, [x10, #214]
    fmov d29, x6
    lsl x24, x15, #6
    ldur x6, [x10, #221]
    sub v25.4s, v2.4s, v0.4s
    stp q8, q25, [x3, #352]
    sub v27.4s, v14.4s, v21.4s
    stp q23, q27, [x3, #496]
    bfxil x13, x13, #4, #32
    sub v17.4s, v13.4s, v19.4s
    stp q11, q17, [x3, #640]
    bfxil x24, x24, #4, #32
    mov v29.d[1], x16
    sub v10.4s, v22.4s, v16.4s
    extr x15, x29, x17, #1
    ldur x16, [x11, #214]
    sub v28.4s, v26.4s, v1.4s
    fmov d20, x13
    sub v12.4s, v1.4s, v16.4s
    fmov d6, x24
    sub v18.4s, v26.4s, v22.4s
    str q18, [x25, #1088]
    bfxil x15, x15, #4, #32
    lsl x17, x29, #6
    ldur x13, [x11, #221]
    zip1 v9.2d, v20.2d, v6.2d
    bfxil x17, x17, #4, #32
    lsl x24, x28, #1
    srshl v15.4s, v24.4s, v31.4s
    stp q7, q15, [x0, #80]
    fmov d30, x15
    bfxil x24, x24, #4, #32
    bfxil x26, x26, #4, #32
    mov v30.d[1], x17
    lsl x29, x7, #1
    srshl v2.4s, v29.4s, v31.4s
    addp v0.4s, v15.4s, v2.4s
    stp q16, q0, [x25, #80]
    fmov d8, x24
    fmov d25, x26
    bfxil x29, x29, #4, #32
    zip1 v14.2d, v8.2d, v25.2d
    bfxil x27, x27, #4, #32
    lsl x28, x14, #5
    fmov d21, x29
    lsl x15, x6, #4
    srshl v23.4s, v9.4s, v31.4s
    stp q5, q23, [x0, #368]
    ldur x17, [x1, #99]
    bfxil x28, x28, #4, #32
    bfxil x15, x15, #4, #32
    ldur x7, [x1, #106]
    mov v21.d[1], x27
    lsl x24, x16, #5
    fmov d27, x28
    ldur x26, [x2, #99]
    srshl v13.4s, v30.4s, v31.4s
    addp v19.4s, v23.4s, v13.4s
    stp q1, q19, [x25, #368]
    fmov d11, x15
    bfxil x24, x24, #4, #32
    lsl x14, x13, #4
    zip1 v17.2d, v27.2d, v11.2d
    ldur x29, [x2, #106]
    bfxil x14, x14, #4, #32
    ldur x6, [x10, #100]
    fmov d18, x24
    ldur x27, [x10, #107]
    srshl v20.4s, v14.4s, v31.4s
    stp q3, q20, [x0, #224]
    mov v18.d[1], x14
    ldur x16, [x11, #100]
    srshl v6.4s, v21.4s, v31.4s
    addp v24.4s, v20.4s, v6.4s
    stp q22, q24, [x25, #224]
    ldur x28, [x11, #107]
    ldur x15, [x1, #227]
    ldur x13, [x1, #235]
    srshl v7.4s, v17.4s, v31.4s
    stp q4, q7, [x0, #512]
    lsl x24, x17, #1
    bfxil x24, x24, #4, #32
    bfxil x7, x7, #4, #32
    ldur x14, [x2, #227]
    lsl x17, x26, #1
    ldur x26, [x2, #235]
    srshl v29.4s, v18.4s, v31.4s
    addp v16.4s, v7.4s, v29.4s
    stp q26, q16, [x25, #512]
    sub v8.4s, v20.4s, v15.4s
    fmov d25, x24
    sub v9.4s, v7.4s, v23.4s
    str q8, [x9, #96]
    fmov d5, x7
    bfxil x17, x17, #4, #32
    str q9, [x9, #240]
    sub v30.4s, v23.4s, v15.4s
    str q30, [x9, #384]
    sub v1.4s, v7.4s, v20.4s
    str q1, [x9, #528]
    sub v27.4s, v9.4s, v8.4s
    str q27, [x9, #672]
    zip1 v11.2d, v25.2d, v5.2d
    bfxil x29, x29, #4, #32
    lsl x24, x6, #5
    ldur x7, [x10, #228]
    fmov d14, x17
    lsl x6, x27, #4
    ldur x17, [x10, #235]
    sub v3.4s, v6.4s, v2.4s
    sub v21.4s, v29.4s, v13.4s
    bfxil x24, x24, #4, #32
    bfxil x6, x6, #4, #32
    sub v22.4s, v13.4s, v2.4s
    mov v14.d[1], x29
    sub v17.4s, v29.4s, v6.4s
    sub v4.4s, v21.4s, v3.4s
    lsl x27, x16, #5
    ldur x29, [x11, #228]
    sub v18.4s, v24.4s, v0.4s
    stp q10, q18, [x25, #656]
    sub v26.4s, v16.4s, v19.4s
    stp q28, q26, [x25, #800]
    fmov d23, x24
    sub v15.4s, v19.4s, v0.4s
    stp q12, q15, [x25, #944]
    fmov d30, x6
    sub v7.4s, v16.4s, v24.4s
    str q7, [x25, #1104]
    bfxil x27, x27, #4, #32
    lsl x16, x28, #4
    ldur x24, [x11, #235]
    zip1 v20.2d, v23.2d, v30.2d
    bfxil x16, x16, #4, #32
    extr x6, x13, x15, #1
    fmov d1, x27
    lsl x28, x13, #6
    srshl v9.4s, v11.4s, v31.4s
    bfxil x6, x6, #4, #32
    bfxil x28, x28, #4, #32
    mov v1.d[1], x16
    extr x15, x26, x14, #1
    srshl v8.4s, v14.4s, v31.4s
    stp q2, q8, [x8, #96]
    addp v27.4s, v9.4s, v8.4s
    fmov d25, x6
    fmov d5, x28
    bfxil x15, x15, #4, #32
    lsl x27, x26, #6
    zip1 v10.2d, v25.2d, v5.2d
    bfxil x27, x27, #4, #32
    lsl x13, x7, #3
    fmov d18, x15
    lsl x16, x17, #2
    srshl v28.4s, v20.4s, v31.4s
    bfxil x13, x13, #4, #32
    ldur x14, [x1, #113]
    bfxil x16, x16, #4, #32
    ldur x6, [x1, #121]
    mov v18.d[1], x27
    lsl x28, x29, #3
    srshl v26.4s, v1.4s, v31.4s
    stp q13, q26, [x8, #384]
    addp v19.4s, v28.4s, v26.4s
    fmov d0, x13
    fmov d12, x16
    bfxil x28, x28, #4, #32
    ldur x26, [x2, #113]
    ldur x7, [x2, #121]
    lsl x15, x24, #2
    zip1 v15.2d, v0.2d, v12.2d
    bfxil x15, x15, #4, #32
    fmov d16, x28
    srshl v24.4s, v10.4s, v31.4s
    ldur x17, [x10, #114]
    ldur x27, [x10, #121]
    mov v16.d[1], x15
    srshl v7.4s, v18.4s, v31.4s
    stp q6, q7, [x8, #240]
    addp v23.4s, v24.4s, v7.4s
    ldur x29, [x11, #114]
    srshl v30.4s, v15.4s, v31.4s
    ldur x13, [x11, #121]
    extr x16, x6, x14, #1
    lsl x24, x6, #6
    bfxil x16, x16, #4, #32
    ldur x28, [x1, #242]
    bfxil x24, x24, #4, #32
    ldur x15, [x1, #249]
    srshl v11.4s, v16.4s, v31.4s
    stp q29, q11, [x8, #528]
    addp v14.4s, v30.4s, v11.4s
    sub v2.4s, v24.4s, v9.4s
    sub v25.4s, v30.4s, v28.4s
    str q2, [x9, #112]
    str q25, [x9, #256]
    extr x14, x7, x26, #1
    fmov d5, x16
    fmov d20, x24
    sub v1.4s, v28.4s, v9.4s
    str q1, [x9, #400]
    bfxil x14, x14, #4, #32
    ldur x6, [x2, #242]
    sub v13.4s, v30.4s, v24.4s
    str q13, [x9, #544]
    sub v0.4s, v25.4s, v2.4s
    str q0, [x9, #688]
    lsl x26, x7, #6
    sub v12.4s, v7.4s, v8.4s
    sub v10.4s, v11.4s, v26.4s
    stp q3, q12, [x3, #96]
    zip1 v18.2d, v5.2d, v20.2d
    stp q21, q10, [x3, #240]
    bfxil x26, x26, #4, #32
    ldur x16, [x2, #249]
    fmov d6, x14
    lsl x24, x17, #3
    lsl x7, x27, #2
    sub v15.4s, v26.4s, v8.4s
    stp q22, q15, [x3, #384]
    sub v16.4s, v11.4s, v7.4s
    stp q17, q16, [x3, #528]
    sub v29.4s, v10.4s, v12.4s
    stp q4, q29, [x3, #672]
    bfxil x24, x24, #4, #32
    ldur x14, [x10, #242]
    bfxil x7, x7, #4, #32
    mov v6.d[1], x26
    ldur x17, [x10, #249]
    sub v1.4s, v23.4s, v27.4s
    sub v13.4s, v14.4s, v19.4s
    lsl x27, x29, #3
    sub v25.4s, v19.4s, v27.4s
    fmov d2, x24
    sub v0.4s, v14.4s, v23.4s
    str q0, [x25, #1120]
    fmov d3, x7
    ldur x26, [x11, #242]
    bfxil x27, x27, #4, #32
    lsl x29, x13, #2
    zip1 v5.2d, v2.2d, v3.2d
    srshl v20.4s, v18.4s, v31.4s
    stp q9, q20, [x0, #112]
    bfxil x29, x29, #4, #32
    fmov d21, x27
    lsl x24, x28, #5
    ldur x7, [x11, #249]
    lsl x13, x15, #4
    bfxil x24, x24, #4, #32
    bfxil x13, x13, #4, #32
    mov v21.d[1], x29
    srshl v26.4s, v6.4s, v31.4s
    str q26, [x8, #128]
    addp v8.4s, v20.4s, v26.4s
    stp q27, q8, [x25, #112]
    lsl x27, x6, #5
    fmov d22, x24
    fmov d15, x13
    bfxil x27, x27, #4, #32
    lsl x28, x16, #4
    zip1 v11.2d, v22.2d, v15.2d
    srshl v7.4s, v5.4s, v31.4s
    stp q28, q7, [x0, #400]
    bfxil x28, x28, #4, #32
    fmov d17, x27
    lsl x15, x14, #1
    bfxil x15, x15, #4, #32
    bfxil x17, x17, #4, #32
    mov v17.d[1], x28
    srshl v16.4s, v21.4s, v31.4s
    str q16, [x8, #416]
    addp v10.4s, v7.4s, v16.4s
    stp q19, q10, [x25, #400]
    lsl x29, x26, #1
    fmov d12, x15
    fmov d4, x17
    bfxil x29, x29, #4, #32
    zip1 v29.2d, v12.2d, v4.2d
    bfxil x7, x7, #4, #32
    fmov d0, x29
    srshl v2.4s, v11.4s, v31.4s
    stp q24, q2, [x0, #256]
    mov v0.d[1], x7
    srshl v3.4s, v17.4s, v31.4s
    str q3, [x8, #272]
    addp v18.4s, v2.4s, v3.4s
    stp q23, q18, [x25, #256]
    srshl v9.4s, v29.4s, v31.4s
    stp q30, q9, [x0, #544]
    srshl v6.4s, v0.4s, v31.4s
    str q6, [x8, #560]
    addp v27.4s, v9.4s, v6.4s
    stp q14, q27, [x25, #544]
    sub v22.4s, v2.4s, v20.4s
    sub v15.4s, v9.4s, v7.4s
    str q22, [x9, #128]
    str q15, [x9, #272]
    sub v5.4s, v7.4s, v20.4s
    str q5, [x9, #416]
    sub v28.4s, v9.4s, v2.4s
    str q28, [x9, #560]
    sub v21.4s, v15.4s, v22.4s
    str q21, [x9, #704]
    sub v19.4s, v3.4s, v26.4s
    sub v12.4s, v6.4s, v16.4s
    str q19, [x3, #128]
    str q12, [x3, #272]
    sub v4.4s, v16.4s, v26.4s
    str q4, [x3, #416]
    sub v11.4s, v6.4s, v3.4s
    str q11, [x3, #560]
    sub v24.4s, v12.4s, v19.4s
    str q24, [x3, #704]
    sub v17.4s, v18.4s, v8.4s
    stp q1, q17, [x25, #688]
    sub v23.4s, v27.4s, v10.4s
    stp q13, q23, [x25, #832]
    sub v29.4s, v10.4s, v8.4s
    stp q25, q29, [x25, #976]
    sub v30.4s, v27.4s, v18.4s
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
    add x9, x23, #3456
    ldur q3, [x5, #128]
    add x27, x22, #1280
    sub x25, x25, #3168
    add x24, x9, #2848
    ldp x15, x13, [x24, #-256]
    add x26, x24, #432
    ldp x17, x20, [x26, #-128]
    and x28, x15, #0x1fffffff
    sub x16, x17, x15
    sub x14, x16, x13
    add x14, x14, x15, asr #29
    ldp x15, x11, [x24, #-240]
    bfi x28, x14, #29, #28
    mov x21, x28
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    ldp x17, x20, [x26, #-112]
    add x10, x15, x14, asr #28
    sub x12, x16, x11
    ldp x15, x13, [x24, #-224]
    add x12, x12, x10, asr #29
    bfi x10, x12, #29, #28
    and x29, x10, #0x1ffffffffffffff
    orr x22, x21, x29, lsl #57
    ubfx x21, x29, #7, #50
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-208]
    sub x14, x16, x13
    add x14, x14, x0, asr #29
    adr x8, .Lwk_round_shifts
    ldr q31, [x8]
    ldp q12, q13, [x8, #16]
    ldp q14, q15, [x8, #48]
    ldp q22, q23, [x8, #80]
    ldp q24, q26, [x8, #112]
    ushl v16.2d, v16.2d, v12.2d
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    ldp x17, x20, [x26, #-96]
    ushl v30.2d, v30.2d, v12.2d
    add x10, x15, x14, asr #28
    sub x12, x16, x11
    ushl v17.2d, v17.2d, v13.2d
    add x12, x12, x10, asr #29
    ushl v1.2d, v1.2d, v13.2d
    ldp x15, x13, [x24, #-192]
    bfi x10, x12, #29, #28
    trn1 v6.4s, v16.4s, v17.4s
    trn1 v4.4s, v30.4s, v1.4s
    stp x28, x29, [x27, #-128]
    srshl v6.4s, v6.4s, v31.4s
    srshl v4.4s, v4.4s, v31.4s
    add x6, x4, #256
    ldur q16, [x6, #-1]
    addp v18.4s, v6.4s, v4.4s
    and x28, x0, #0x1fffffff
    ldur q7, [x6, #0]
    ldur q8, [x6, #127]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    ldur q9, [x6, #128]
    add x7, x5, #256
    bfi x28, x14, #29, #28
    ldur q17, [x7, #-1]
    ushl v19.2d, v0.2d, v14.2d
    orr x21, x21, x28, lsl #50
    ldur q30, [x7, #0]
    ldur q10, [x7, #127]
    and x29, x10, #0x1ffffffffffffff
    ldur q11, [x7, #128]
    ushl v20.2d, v2.2d, v14.2d
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-176]
    ushl v29.2d, v29.2d, v15.2d
    stp x22, x21, [x19, #0]
    sub x14, x16, x13
    add x14, x14, x0, asr #29
    ushl v21.2d, v3.2d, v15.2d
    trn1 v1.4s, v19.4s, v29.4s
    ubfx x21, x28, #14, #43
    sub x16, x20, x15
    ldp x17, x20, [x26, #-80]
    add x15, x15, x13, lsl #1
    trn1 v5.4s, v20.4s, v21.4s
    add x10, x15, x14, asr #28
    sub x12, x16, x11
    srshl v1.4s, v1.4s, v31.4s
    orr x22, x21, x29, lsl #43
    ubfx x21, x29, #21, #36
    srshl v5.4s, v5.4s, v31.4s
    add x12, x12, x10, asr #29
    ldp x15, x13, [x24, #-160]
    ushl v16.2d, v16.2d, v22.2d
    bfi x10, x12, #29, #28
    ushl v17.2d, v17.2d, v22.2d
    stp x28, x29, [x27, #-112]
    addp v25.4s, v1.4s, v5.4s
    ushl v29.2d, v7.2d, v23.2d
    ushl v30.2d, v30.2d, v23.2d
    and x28, x0, #0x1fffffff
    sub x16, x17, x15
    trn1 v2.4s, v16.4s, v29.4s
    add x15, x15, x11, lsl #1
    ldur q16, [x4, #13]
    trn1 v27.4s, v17.4s, v30.4s
    bfi x28, x14, #29, #28
    ldur q29, [x4, #14]
    srshl v2.4s, v2.4s, v31.4s
    orr x21, x21, x28, lsl #36
    ldur q17, [x5, #13]
    str q4, [x2, #0]
    and x29, x10, #0x1ffffffffffffff
    ldur q30, [x5, #14]
    srshl v28.4s, v27.4s, v31.4s
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-144]
    ushl v3.2d, v8.2d, v24.2d
    sub x14, x16, x13
    add x14, x14, x0, asr #29
    str q18, [x25, #0]
    ldur q27, [x4, #141]
    ushl v19.2d, v10.2d, v24.2d
    stp x22, x21, [x19, #16]
    addp v0.4s, v2.4s, v28.4s
    ushl v20.2d, v9.2d, v26.2d
    ldur q10, [x5, #141]
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    sub v8.4s, v1.4s, v6.4s
    ldp x17, x20, [x26, #-64]
    add x10, x15, x14, asr #28
    ushl v21.2d, v11.2d, v26.2d
    sub x12, x16, x11
    ubfx x21, x28, #28, #29
    trn1 v3.4s, v3.4s, v20.4s
    orr x22, x21, x29, lsl #29
    ubfx x21, x29, #35, #22
    trn1 v7.4s, v19.4s, v21.4s
    add x12, x12, x10, asr #29
    ldp x15, x13, [x24, #-128]
    srshl v3.4s, v3.4s, v31.4s
    str q1, [x23, #144]
    ldur q20, [x4, #142]
    bfi x10, x12, #29, #28
    srshl v7.4s, v7.4s, v31.4s
    stp x28, x29, [x27, #-96]
    ldur q21, [x5, #142]
    sub v19.4s, v2.4s, v6.4s
    and x28, x0, #0x1fffffff
    sub v9.4s, v3.4s, v2.4s
    str q25, [x25, #144]
    bfi x28, x14, #29, #28
    addp v11.4s, v3.4s, v7.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub v1.4s, v3.4s, v1.4s
    orr x21, x21, x28, lsl #22
    and x29, x10, #0x1ffffffffffffff
    stp x22, x21, [x19, #32]
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-112]
    sub x14, x16, x13
    add x14, x14, x0, asr #29
    str q28, [x2, #288]
    ushl v16.2d, v16.2d, v14.2d
    ubfx x21, x28, #42, #15
    str q0, [x25, #288]
    orr x22, x21, x29, lsl #15
    ubfx x21, x29, #49, #8
    str q3, [x23, #432]
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    ldp x17, x20, [x26, #-48]
    add x10, x15, x14, asr #28
    sub x12, x16, x11
    str q11, [x25, #432]
    add x12, x12, x10, asr #29
    ldp x15, x13, [x24, #-96]
    str q8, [x1, #0]
    bfi x10, x12, #29, #28
    ushl v17.2d, v17.2d, v14.2d
    stp x28, x29, [x27, #-80]
    and x28, x0, #0x1fffffff
    ushl v29.2d, v29.2d, v15.2d
    sub v3.4s, v9.4s, v8.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    str q9, [x1, #144]
    sub v8.4s, v5.4s, v4.4s
    bfi x28, x14, #29, #28
    sub v4.4s, v28.4s, v4.4s
    sub v28.4s, v7.4s, v28.4s
    orr x21, x21, x28, lsl #8
    ushl v30.2d, v30.2d, v15.2d
    and x29, x10, #0x1ffffffffffffff
    add x0, x15, x12, asr #28
    trn1 v16.4s, v16.4s, v29.4s
    str q19, [x1, #288]
    ldp x15, x11, [x24, #-80]
    sub x14, x16, x13
    add x14, x14, x0, asr #29
    trn1 v17.4s, v17.4s, v30.4s
    ldur q29, [x6, #14]
    str q1, [x1, #432]
    sub v9.4s, v7.4s, v5.4s
    ldur q30, [x7, #14]
    srshl v16.4s, v16.4s, v31.4s
    stp x22, x21, [x19, #48]
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    srshl v17.4s, v17.4s, v31.4s
    ldp x17, x20, [x26, #-32]
    add x10, x15, x14, asr #28
    str q3, [x1, #576]
    sub v19.4s, v28.4s, v8.4s
    ubfx x21, x28, #56, #1
    sub x12, x16, x11
    str q8, [x3, #0]
    add x12, x12, x10, asr #29
    ldur q1, [x6, #13]
    bfi x21, x29, #1, #57
    stp x28, x29, [x27, #-64]
    ldp x15, x13, [x24, #-64]
    bfi x10, x12, #29, #28
    ldur q3, [x7, #13]
    sub v8.4s, v25.4s, v18.4s
    and x28, x0, #0x1fffffff
    sub v18.4s, v0.4s, v18.4s
    sub v0.4s, v11.4s, v0.4s
    bfi x28, x14, #29, #28
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub v11.4s, v11.4s, v25.4s
    ldur q25, [x6, #142]
    orr x22, x21, x28, lsl #58
    str q4, [x3, #288]
    ubfx x21, x28, #6, #51
    and x29, x10, #0x1ffffffffffffff
    ushl v27.2d, v27.2d, v22.2d
    str q19, [x3, #576]
    orr x21, x21, x29, lsl #51
    ushl v10.2d, v10.2d, v22.2d
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-48]
    str q8, [x25, #576]
    sub x14, x16, x13
    add x14, x14, x0, asr #29
    str q0, [x25, #720]
    ldur q4, [x7, #142]
    str q18, [x25, #864]
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    ldp x17, x20, [x26, #-16]
    add x10, x15, x14, asr #28
    sub x12, x16, x11
    ldur q19, [x6, #143]
    add x12, x12, x10, asr #29
    ushl v18.2d, v20.2d, v23.2d
    ldur q8, [x7, #143]
    bfi x10, x12, #29, #28
    ushl v20.2d, v21.2d, v23.2d
    ldp x15, x13, [x24, #-32]
    str q11, [x25, #1008]
    trn1 v21.4s, v27.4s, v18.4s
    addp v0.4s, v16.4s, v17.4s
    ushl v29.2d, v29.2d, v26.2d
    stp x22, x21, [x19, #64]
    srshl v27.4s, v21.4s, v31.4s
    ushl v21.2d, v3.2d, v24.2d
    ushl v30.2d, v30.2d, v26.2d
    stp x28, x29, [x27, #-48]
    trn1 v11.4s, v10.4s, v20.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    ushl v20.2d, v1.2d, v24.2d
    srshl v18.4s, v11.4s, v31.4s
    ubfx x21, x29, #13, #44
    trn1 v11.4s, v20.4s, v29.4s
    ldur q20, [x4, #27]
    and x28, x0, #0x1fffffff
    srshl v1.4s, v11.4s, v31.4s
    ldur q29, [x5, #27]
    addp v10.4s, v27.4s, v18.4s
    bfi x28, x14, #29, #28
    stp q6, q16, [x23, #0]
    orr x22, x21, x28, lsl #44
    ubfx x21, x28, #20, #37
    and x29, x10, #0x1ffffffffffffff
    trn1 v6.4s, v21.4s, v30.4s
    orr x21, x21, x29, lsl #37
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-16]
    sub x14, x16, x13
    add x14, x14, x0, asr #29
    srshl v6.4s, v6.4s, v31.4s
    str q0, [x25, #16]
    ldur q21, [x4, #28]
    ushl v11.2d, v25.2d, v12.2d
    ushl v25.2d, v4.2d, v12.2d
    ldur q30, [x5, #28]
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    ushl v4.2d, v19.2d, v13.2d
    addp v3.4s, v1.4s, v6.4s
    add x10, x15, x14, asr #28
    ldp x17, x20, [x26, #0]
    stp q5, q18, [x2, #144]
    trn1 v19.4s, v11.4s, v4.4s
    sub x12, x16, x11
    add x12, x12, x10, asr #29
    ldp x15, x13, [x24, #0]
    srshl v11.4s, v19.4s, v31.4s
    bfi x10, x12, #29, #28
    ldur q19, [x5, #155]
    ushl v5.2d, v8.2d, v13.2d
    stp x22, x21, [x19, #80]
    ubfx x21, x29, #27, #30
    trn1 v8.4s, v25.4s, v5.4s
    str q10, [x25, #160]
    ldur q5, [x4, #155]
    srshl v4.4s, v8.4s, v31.4s
    stp x28, x29, [x27, #-32]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub v8.4s, v27.4s, v16.4s
    addp v25.4s, v11.4s, v4.4s
    and x28, x0, #0x1fffffff
    sub v16.4s, v1.4s, v16.4s
    bfi x28, x14, #29, #28
    and x29, x10, #0x1ffffffffffffff
    orr x22, x21, x28, lsl #30
    ubfx x21, x28, #34, #23
    stp q2, q1, [x23, #288]
    orr x21, x21, x29, lsl #23
    add x0, x15, x12, asr #28
    ushl v20.2d, v20.2d, v22.2d
    ldp x15, x11, [x24, #16]
    str q3, [x25, #304]
    sub x14, x16, x13
    add x14, x14, x0, asr #29
    stp q7, q4, [x2, #432]
    ushl v29.2d, v29.2d, v22.2d
    ldur q2, [x4, #156]
    str q25, [x25, #448]
    add x24, x9, #2, lsl #12
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    add x10, x15, x14, asr #28
    str q8, [x1, #16]
    sub x12, x16, x11
    add x12, x12, x10, asr #29
    ushl v21.2d, v21.2d, v23.2d
    sub v1.4s, v11.4s, v1.4s
    bfi x10, x12, #29, #28
    ldur q7, [x5, #156]
    str q1, [x1, #160]
    ushl v30.2d, v30.2d, v23.2d
    add x24, x24, #2576
    stp x22, x21, [x19, #96]
    sub v8.4s, v1.4s, v8.4s
    ldp x15, x13, [x24, #-256]
    stp x28, x29, [x27, #-16]
    ubfx x21, x29, #41, #16
    add x26, x24, #2032
    trn1 v20.4s, v20.4s, v21.4s
    and x28, x0, #0x1fffffff
    ldp x17, x20, [x26, #-128]
    sub v1.4s, v11.4s, v27.4s
    bfi x28, x14, #29, #28
    str q16, [x1, #304]
    orr x22, x21, x28, lsl #16
    ubfx x21, x28, #48, #9
    and x29, x10, #0x1ffffffffffffff
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    orr x21, x21, x29, lsl #9
    trn1 v29.4s, v29.4s, v30.4s
    add x0, x15, x12, asr #28
    str q1, [x1, #448]
    sub x14, x16, x13
    srshl v20.4s, v20.4s, v31.4s
    add x14, x14, x0, asr #29
    sub v16.4s, v18.4s, v17.4s
    srshl v29.4s, v29.4s, v31.4s
    str q8, [x1, #592]
    sub v18.4s, v4.4s, v18.4s
    ldur q30, [x7, #28]
    sub v4.4s, v4.4s, v6.4s
    sub v21.4s, v4.4s, v16.4s
    ldp x15, x11, [x24, #-240]
    stp q28, q4, [x3, #144]
    sub v1.4s, v6.4s, v17.4s
    ldur q8, [x6, #28]
    stp x22, x21, [x19, #112]
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    ldp x17, x20, [x26, #-112]
    stp q9, q18, [x3, #432]
    add x10, x15, x14, asr #28
    ldp x15, x13, [x24, #-224]
    sub x12, x16, x11
    add x12, x12, x10, asr #29
    ldur q28, [x6, #29]
    bfi x10, x12, #29, #28
    ushl v5.2d, v5.2d, v24.2d
    ldur q4, [x7, #29]
    ubfx x21, x29, #55, #2
    stp x28, x29, [x27, #0]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub v9.4s, v10.4s, v0.4s
    sub v18.4s, v25.4s, v3.4s
    and x28, x0, #0x1fffffff
    sub v3.4s, v3.4s, v0.4s
    sub v0.4s, v25.4s, v10.4s
    bfi x28, x14, #29, #28
    ldur q25, [x6, #156]
    str q9, [x25, #592]
    bfi x21, x28, #2, #57
    ldur q10, [x7, #156]
    ushl v19.2d, v19.2d, v24.2d
    and x29, x10, #0x1ffffffffffffff
    str q18, [x25, #736]
    ushl v2.2d, v2.2d, v26.2d
    orr x22, x21, x29, lsl #59
    ubfx x21, x29, #5, #52
    ushl v7.2d, v7.2d, v26.2d
    add x0, x15, x12, asr #28
    sub x14, x16, x13
    ldp x15, x11, [x24, #-208]
    add x14, x14, x0, asr #29
    str q3, [x25, #880]
    ldur q9, [x6, #157]
    str q0, [x25, #1024]
    trn1 v0.4s, v5.4s, v2.4s
    ldur q18, [x7, #157]
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    ldp x17, x20, [x26, #-96]
    trn1 v5.4s, v19.4s, v7.4s
    add x10, x15, x14, asr #28
    sub x12, x16, x11
    srshl v2.4s, v0.4s, v31.4s
    add x12, x12, x10, asr #29
    ldp x15, x13, [x24, #-192]
    srshl v5.4s, v5.4s, v31.4s
    addp v3.4s, v20.4s, v29.4s
    bfi x10, x12, #29, #28
    ushl v7.2d, v8.2d, v12.2d
    stp x28, x29, [x27, #16]
    ushl v0.2d, v30.2d, v12.2d
    ushl v8.2d, v28.2d, v13.2d
    addp v19.4s, v2.4s, v5.4s
    ushl v30.2d, v4.2d, v13.2d
    and x28, x0, #0x1fffffff
    stp q17, q29, [x2, #16]
    trn1 v28.4s, v0.4s, v30.4s
    ldur q0, [x4, #41]
    bfi x28, x14, #29, #28
    sub x16, x17, x15
    ldur q30, [x4, #42]
    add x15, x15, x11, lsl #1
    orr x21, x21, x28, lsl #52
    and x29, x10, #0x1ffffffffffffff
    trn1 v17.4s, v7.4s, v8.4s
    add x0, x15, x12, asr #28
    str q3, [x25, #32]
    srshl v7.4s, v28.4s, v31.4s
    ldp x15, x11, [x24, #-176]
    sub x14, x16, x13
    add x14, x14, x0, asr #29
    srshl v4.4s, v17.4s, v31.4s
    ldur q17, [x5, #41]
    stp x22, x21, [x19, #128]
    ushl v25.2d, v25.2d, v14.2d
    ldur q28, [x5, #42]
    ushl v10.2d, v10.2d, v14.2d
    stp q27, q2, [x23, #160]
    addp v8.4s, v4.4s, v7.4s
    ubfx x21, x28, #12, #45
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    ldp x17, x20, [x26, #-80]
    add x10, x15, x14, asr #28
    sub x12, x16, x11
    ushl v27.2d, v9.2d, v15.2d
    orr x22, x21, x29, lsl #45
    ubfx x21, x29, #19, #38
    ushl v9.2d, v18.2d, v15.2d
    add x12, x12, x10, asr #29
    ldp x15, x13, [x24, #-160]
    trn1 v18.4s, v25.4s, v27.4s
    str q19, [x25, #176]
    bfi x10, x12, #29, #28
    trn1 v25.4s, v10.4s, v9.4s
    stp x28, x29, [x27, #32]
    srshl v27.4s, v18.4s, v31.4s
    ldur q18, [x4, #170]
    srshl v10.4s, v25.4s, v31.4s
    and x28, x0, #0x1fffffff
    sub v25.4s, v2.4s, v20.4s
    stp q6, q7, [x2, #304]
    bfi x28, x14, #29, #28
    addp v9.4s, v27.4s, v10.4s
    sub v2.4s, v27.4s, v2.4s
    orr x21, x21, x28, lsl #38
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    str q8, [x25, #320]
    ushl v0.2d, v0.2d, v24.2d
    and x29, x10, #0x1ffffffffffffff
    add x0, x15, x12, asr #28
    stp q11, q27, [x23, #448]
    ldp x15, x11, [x24, #-144]
    sub x14, x16, x13
    add x14, x14, x0, asr #29
    stp x22, x21, [x19, #144]
    ushl v17.2d, v17.2d, v24.2d
    ldur q6, [x5, #170]
    str q9, [x25, #464]
    ubfx x21, x28, #26, #31
    sub x16, x20, x15
    ldp x17, x20, [x26, #-64]
    add x15, x15, x13, lsl #1
    str q25, [x1, #32]
    sub x12, x16, x11
    add x10, x15, x14, asr #28
    sub v11.4s, v27.4s, v4.4s
    ldur q27, [x4, #171]
    orr x22, x21, x29, lsl #31
    str q11, [x1, #176]
    ubfx x21, x29, #33, #24
    ushl v30.2d, v30.2d, v26.2d
    add x12, x12, x10, asr #29
    ldp x15, x13, [x24, #-128]
    ushl v28.2d, v28.2d, v26.2d
    bfi x10, x12, #29, #28
    str q2, [x1, #464]
    trn1 v0.4s, v0.4s, v30.4s
    sub v25.4s, v11.4s, v25.4s
    sub v11.4s, v4.4s, v20.4s
    str q11, [x1, #320]
    trn1 v17.4s, v17.4s, v28.4s
    ldur q11, [x5, #171]
    stp x28, x29, [x27, #48]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    ldur q28, [x6, #42]
    srshl v0.4s, v0.4s, v31.4s
    and x28, x0, #0x1fffffff
    str q25, [x1, #608]
    srshl v17.4s, v17.4s, v31.4s
    bfi x28, x14, #29, #28
    sub v2.4s, v5.4s, v29.4s
    sub v29.4s, v7.4s, v29.4s
    orr x21, x21, x28, lsl #24
    sub v7.4s, v10.4s, v7.4s
    and x29, x10, #0x1ffffffffffffff
    stp x22, x21, [x19, #160]
    sub v30.4s, v7.4s, v2.4s
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-112]
    sub x14, x16, x13
    add x14, x14, x0, asr #29
    stp q16, q2, [x3, #16]
    sub v25.4s, v10.4s, v5.4s
    ubfx x21, x28, #40, #17
    stp q1, q29, [x3, #304]
    orr x22, x21, x29, lsl #17
    ubfx x21, x29, #47, #10
    sub x16, x20, x15
    ldp x17, x20, [x26, #-48]
    add x15, x15, x13, lsl #1
    add x10, x15, x14, asr #28
    sub x12, x16, x11
    ldp x15, x13, [x24, #-96]
    add x12, x12, x10, asr #29
    stp x28, x29, [x27, #64]
    ldur q16, [x7, #42]
    bfi x10, x12, #29, #28
    ushl v18.2d, v18.2d, v12.2d
    ldur q2, [x6, #43]
    sub v29.4s, v19.4s, v3.4s
    ushl v6.2d, v6.2d, v12.2d
    ldur q1, [x7, #43]
    sub v3.4s, v8.4s, v3.4s
    and x28, x0, #0x1fffffff
    sub v8.4s, v9.4s, v8.4s
    sub v9.4s, v9.4s, v19.4s
    ldur q19, [x6, #170]
    bfi x28, x14, #29, #28
    stp q21, q30, [x3, #592]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    str q29, [x25, #608]
    orr x21, x21, x28, lsl #10
    and x29, x10, #0x1ffffffffffffff
    str q8, [x25, #752]
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-80]
    sub x14, x16, x13
    add x14, x14, x0, asr #29
    ldur q21, [x7, #170]
    str q3, [x25, #896]
    ldur q30, [x6, #171]
    ushl v3.2d, v27.2d, v13.2d
    stp x22, x21, [x19, #176]
    ldur q29, [x7, #171]
    ushl v27.2d, v11.2d, v13.2d
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    ldp x17, x20, [x26, #-32]
    trn1 v11.4s, v18.4s, v3.4s
    add x10, x15, x14, asr #28
    str q9, [x25, #1040]
    addp v8.4s, v0.4s, v17.4s
    sub x12, x16, x11
    add x12, x12, x10, asr #29
    srshl v18.4s, v11.4s, v31.4s
    ldp x15, x13, [x24, #-64]
    ubfx x21, x28, #54, #3
    ushl v11.2d, v2.2d, v15.2d
    bfi x21, x29, #3, #57
    trn1 v9.4s, v6.4s, v27.4s
    ushl v6.2d, v28.2d, v14.2d
    bfi x10, x12, #29, #28
    ushl v27.2d, v16.2d, v14.2d
    srshl v3.4s, v9.4s, v31.4s
    ushl v28.2d, v1.2d, v15.2d
    stp q20, q0, [x23, #32]
    ldur q1, [x5, #56]
    trn1 v2.4s, v6.4s, v11.4s
    stp x28, x29, [x27, #80]
    addp v9.4s, v18.4s, v3.4s
    trn1 v6.4s, v27.4s, v28.4s
    ldur q11, [x4, #57]
    srshl v2.4s, v2.4s, v31.4s
    and x28, x0, #0x1fffffff
    ldur q27, [x5, #57]
    srshl v6.4s, v6.4s, v31.4s
    bfi x28, x14, #29, #28
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    ldur q20, [x4, #56]
    str q8, [x25, #48]
    orr x22, x21, x28, lsl #60
    addp v16.4s, v2.4s, v6.4s
    ubfx x21, x28, #4, #53
    and x29, x10, #0x1ffffffffffffff
    ushl v28.2d, v19.2d, v22.2d
    orr x21, x21, x29, lsl #53
    add x0, x15, x12, asr #28
    ushl v19.2d, v21.2d, v22.2d
    ldp x15, x11, [x24, #-48]
    sub x14, x16, x13
    add x14, x14, x0, asr #29
    ushl v21.2d, v30.2d, v23.2d
    stp q5, q3, [x2, #176]
    ushl v30.2d, v29.2d, v23.2d
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    ldp x17, x20, [x26, #-16]
    trn1 v29.4s, v19.4s, v30.4s
    add x10, x15, x14, asr #28
    ldur q30, [x4, #184]
    trn1 v5.4s, v28.4s, v21.4s
    sub x12, x16, x11
    add x12, x12, x10, asr #29
    ldp x15, x13, [x24, #-32]
    srshl v21.4s, v29.4s, v31.4s
    str q9, [x25, #192]
    bfi x10, x12, #29, #28
    srshl v28.4s, v5.4s, v31.4s
    stp x22, x21, [x19, #192]
    ldur q5, [x5, #184]
    ubfx x21, x29, #11, #46
    stp x28, x29, [x27, #96]
    sub v29.4s, v18.4s, v0.4s
    and x28, x0, #0x1fffffff
    addp v19.4s, v28.4s, v21.4s
    sub v0.4s, v2.4s, v0.4s
    bfi x28, x14, #29, #28
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    stp q4, q2, [x23, #320]
    orr x22, x21, x28, lsl #46
    ubfx x21, x28, #18, #39
    and x29, x10, #0x1ffffffffffffff
    ushl v20.2d, v20.2d, v12.2d
    orr x21, x21, x29, lsl #39
    add x0, x15, x12, asr #28
    str q16, [x25, #336]
    ldp x15, x11, [x24, #-16]
    sub x14, x16, x13
    add x14, x14, x0, asr #29
    stp q10, q21, [x2, #464]
    ushl v1.2d, v1.2d, v12.2d
    ldur q4, [x4, #185]
    str q19, [x25, #480]
    sub v2.4s, v28.4s, v2.4s
    ushl v11.2d, v11.2d, v13.2d
    str q29, [x1, #48]
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    ldp x17, x20, [x26, #0]
    str q2, [x1, #192]
    add x10, x15, x14, asr #28
    sub x12, x16, x11
    ldur q10, [x5, #185]
    add x12, x12, x10, asr #29
    ushl v27.2d, v27.2d, v13.2d
    ldp x15, x13, [x24, #0]
    str q0, [x1, #336]
    bfi x10, x12, #29, #28
    trn1 v20.4s, v20.4s, v11.4s
    stp x22, x21, [x19, #208]
    sub v29.4s, v2.4s, v29.4s
    trn1 v1.4s, v1.4s, v27.4s
    stp x28, x29, [x27, #112]
    sub v2.4s, v28.4s, v18.4s
    ubfx x21, x29, #25, #32
    srshl v20.4s, v20.4s, v31.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    srshl v1.4s, v1.4s, v31.4s
    sub v0.4s, v3.4s, v17.4s
    sub v3.4s, v21.4s, v3.4s
    ldur q27, [x7, #56]
    and x28, x0, #0x1fffffff
    sub v21.4s, v21.4s, v6.4s
    str q2, [x1, #480]
    bfi x28, x14, #29, #28
    sub v11.4s, v21.4s, v0.4s
    str q29, [x1, #624]
    orr x22, x21, x28, lsl #32
    ubfx x21, x28, #32, #25
    and x29, x10, #0x1ffffffffffffff
    add x0, x15, x12, asr #28
    orr x21, x21, x29, lsl #25
    ldp x15, x11, [x24, #16]
    stp q7, q21, [x3, #176]
    sub x14, x16, x13
    add x14, x14, x0, asr #29
    ldur q29, [x6, #56]
    stp q25, q3, [x3, #464]
    sub v2.4s, v6.4s, v17.4s
    ushl v30.2d, v30.2d, v14.2d
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    ldp x17, x20, [x26, #16]
    add x10, x15, x14, asr #28
    sub x12, x16, x11
    ldp x15, x13, [x24, #32]
    add x12, x12, x10, asr #29
    stp x22, x21, [x19, #224]
    ldur q7, [x6, #57]
    bfi x10, x12, #29, #28
    ushl v5.2d, v5.2d, v14.2d
    ldur q21, [x7, #57]
    stp x28, x29, [x27, #128]
    ushl v4.2d, v4.2d, v15.2d
    sub v25.4s, v9.4s, v8.4s
    sub v3.4s, v19.4s, v16.4s
    ushl v10.2d, v10.2d, v15.2d
    sub v16.4s, v16.4s, v8.4s
    ubfx x21, x29, #39, #18
    sub v8.4s, v19.4s, v9.4s
    ldur q19, [x6, #184]
    and x28, x0, #0x1fffffff
    ldur q9, [x7, #184]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    str q25, [x25, #624]
    bfi x28, x14, #29, #28
    and x29, x10, #0x1ffffffffffffff
    str q3, [x25, #768]
    orr x22, x21, x28, lsl #18
    ubfx x21, x28, #46, #11
    trn1 v5.4s, v5.4s, v10.4s
    orr x21, x21, x29, lsl #11
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #48]
    str q16, [x25, #912]
    sub x14, x16, x13
    add x14, x14, x0, asr #29
    srshl v5.4s, v5.4s, v31.4s
    ldur q25, [x6, #185]
    str q8, [x25, #1056]
    ushl v10.2d, v29.2d, v22.2d
    ldur q3, [x7, #185]
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    ushl v29.2d, v7.2d, v23.2d
    ldp x17, x20, [x26, #32]
    add x10, x15, x14, asr #28
    trn1 v8.4s, v30.4s, v4.4s
    sub x12, x16, x11
    add x12, x12, x10, asr #29
    addp v16.4s, v20.4s, v1.4s
    ldp x15, x13, [x24, #64]
    srshl v30.4s, v8.4s, v31.4s
    stp q17, q1, [x2, #48]
    bfi x10, x12, #29, #28
    ushl v8.2d, v27.2d, v22.2d
    ushl v27.2d, v21.2d, v23.2d
    stp x22, x21, [x19, #240]
    addp v4.4s, v30.4s, v5.4s
    trn1 v7.4s, v8.4s, v27.4s
    ldur q8, [x4, #70]
    str q16, [x25, #64]
    trn1 v17.4s, v10.4s, v29.4s
    ldur q27, [x4, #71]
    stp x28, x29, [x27, #144]
    srshl v10.4s, v7.4s, v31.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    srshl v21.4s, v17.4s, v31.4s
    ldur q17, [x5, #70]
    ubfx x21, x29, #53, #4
    ushl v19.2d, v19.2d, v24.2d
    ldur q7, [x5, #71]
    and x28, x0, #0x1fffffff
    ushl v9.2d, v9.2d, v24.2d
    addp v29.4s, v21.4s, v10.4s
    bfi x28, x14, #29, #28
    and x29, x10, #0x1ffffffffffffff
    bfi x21, x28, #4, #57
    stp q18, q30, [x23, #192]
    orr x22, x21, x29, lsl #61
    ubfx x21, x29, #3, #54
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #80]
    sub x14, x16, x13
    add x14, x14, x0, asr #29
    ushl v18.2d, v25.2d, v26.2d
    str q4, [x25, #208]
    ushl v25.2d, v3.2d, v26.2d
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    ldp x17, x20, [x26, #48]
    trn1 v3.4s, v19.4s, v18.4s
    add x10, x15, x14, asr #28
    ldp x15, x13, [x24, #96]
    trn1 v19.4s, v9.4s, v25.4s
    sub x12, x16, x11
    add x12, x12, x10, asr #29
    srshl v3.4s, v3.4s, v31.4s
    stp x28, x29, [x27, #160]
    ldur q25, [x4, #198]
    srshl v18.4s, v19.4s, v31.4s
    bfi x10, x12, #29, #28
    sub v19.4s, v30.4s, v20.4s
    stp q6, q10, [x2, #336]
    and x28, x0, #0x1fffffff
    addp v9.4s, v3.4s, v18.4s
    sub v30.4s, v3.4s, v30.4s
    bfi x28, x14, #29, #28
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    str q29, [x25, #352]
    orr x21, x21, x28, lsl #54
    ushl v8.2d, v8.2d, v14.2d
    stp q28, q3, [x23, #480]
    and x29, x10, #0x1ffffffffffffff
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #112]
    ushl v17.2d, v17.2d, v14.2d
    sub x14, x16, x13
    add x14, x14, x0, asr #29
    str q9, [x25, #496]
    ldur q6, [x5, #198]
    stp x22, x21, [x19, #256]
    ubfx x21, x28, #10, #47
    sub v28.4s, v3.4s, v21.4s
    str q19, [x1, #64]
    ldur q3, [x4, #199]
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    ldp x17, x20, [x26, #64]
    str q28, [x1, #208]
    add x10, x15, x14, asr #28
    sub x12, x16, x11
    ushl v27.2d, v27.2d, v15.2d
    orr x22, x21, x29, lsl #47
    ubfx x21, x29, #17, #40
    ushl v7.2d, v7.2d, v15.2d
    add x12, x12, x10, asr #29
    ldp x15, x13, [x24, #128]
    trn1 v8.4s, v8.4s, v27.4s
    bfi x10, x12, #29, #28
    str q30, [x1, #496]
    sub v19.4s, v28.4s, v19.4s
    trn1 v17.4s, v17.4s, v7.4s
    sub v28.4s, v21.4s, v20.4s
    str q28, [x1, #352]
    ldur q28, [x5, #199]
    srshl v8.4s, v8.4s, v31.4s
    stp x28, x29, [x27, #176]
    ldur q7, [x6, #70]
    srshl v17.4s, v17.4s, v31.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    str q19, [x1, #640]
    sub v30.4s, v5.4s, v1.4s
    and x28, x0, #0x1fffffff
    sub v1.4s, v10.4s, v1.4s
    sub v10.4s, v18.4s, v10.4s
    bfi x28, x14, #29, #28
    and x29, x10, #0x1ffffffffffffff
    sub v27.4s, v10.4s, v30.4s
    orr x21, x21, x28, lsl #40
    add x0, x15, x12, asr #28
    stp x22, x21, [x19, #272]
    ldp x15, x11, [x24, #144]
    sub x14, x16, x13
    add x14, x14, x0, asr #29
    stp q0, q30, [x3, #48]
    sub v19.4s, v18.4s, v5.4s
    ubfx x21, x28, #24, #33
    stp q2, q1, [x3, #336]
    orr x22, x21, x29, lsl #33
    ubfx x21, x29, #31, #26
    sub x16, x20, x15
    ldp x17, x20, [x26, #80]
    add x15, x15, x13, lsl #1
    add x10, x15, x14, asr #28
    sub x12, x16, x11
    ldur q0, [x7, #70]
    add x12, x12, x10, asr #29
    stp q11, q27, [x3, #624]
    ldur q30, [x6, #71]
    bfi x10, x12, #29, #28
    ushl v25.2d, v25.2d, v22.2d
    ldp x15, x13, [x24, #160]
    stp x28, x29, [x27, #192]
    ushl v6.2d, v6.2d, v22.2d
    ldur q2, [x7, #71]
    sub v1.4s, v4.4s, v16.4s
    sub v16.4s, v29.4s, v16.4s
    sub v29.4s, v9.4s, v29.4s
    sub v9.4s, v9.4s, v4.4s
    ldur q4, [x6, #199]
    and x28, x0, #0x1fffffff
    str q1, [x25, #640]
    ldur q11, [x7, #199]
    bfi x28, x14, #29, #28
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    ldur q27, [x6, #200]
    str q29, [x25, #784]
    orr x21, x21, x28, lsl #26
    and x29, x10, #0x1ffffffffffffff
    str q16, [x25, #928]
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #176]
    sub x14, x16, x13
    add x14, x14, x0, asr #29
    ldur q1, [x7, #200]
    ushl v16.2d, v3.2d, v23.2d
    stp x22, x21, [x19, #288]
    addp v29.4s, v8.4s, v17.4s
    ushl v3.2d, v28.2d, v23.2d
    str q9, [x25, #1072]
    trn1 v28.4s, v25.4s, v16.4s
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    srshl v25.4s, v28.4s, v31.4s
    ldp x17, x20, [x26, #96]
    add x10, x15, x14, asr #28
    ushl v28.2d, v30.2d, v26.2d
    ushl v30.2d, v2.2d, v26.2d
    ubfx x21, x28, #38, #19
    sub x12, x16, x11
    trn1 v9.4s, v6.4s, v3.4s
    orr x22, x21, x29, lsl #19
    ubfx x21, x29, #45, #12
    ushl v6.2d, v7.2d, v24.2d
    srshl v16.4s, v9.4s, v31.4s
    add x12, x12, x10, asr #29
    ushl v3.2d, v0.2d, v24.2d
    ldur q0, [x4, #84]
    stp q20, q8, [x23, #64]
    trn1 v2.4s, v6.4s, v28.4s
    addp v9.4s, v25.4s, v16.4s
    ldur q28, [x4, #85]
    trn1 v6.4s, v3.4s, v30.4s
    bfi x10, x12, #29, #28
    ldp x15, x13, [x24, #192]
    srshl v2.4s, v2.4s, v31.4s
    str q29, [x25, #80]
    ldur q30, [x5, #85]
    srshl v6.4s, v6.4s, v31.4s
    stp x28, x29, [x27, #208]
    and x28, x0, #0x1fffffff
    ushl v3.2d, v4.2d, v12.2d
    ldur q20, [x5, #84]
    addp v7.4s, v2.4s, v6.4s
    ushl v4.2d, v11.2d, v12.2d
    bfi x28, x14, #29, #28
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    ushl v11.2d, v27.2d, v13.2d
    orr x21, x21, x28, lsl #12
    and x29, x10, #0x1ffffffffffffff
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #208]
    trn1 v3.4s, v3.4s, v11.4s
    stp x22, x21, [x19, #304]
    sub x14, x16, x13
    add x14, x14, x0, asr #29
    stp q5, q16, [x2, #208]
    srshl v3.4s, v3.4s, v31.4s
    ubfx x21, x28, #52, #5
    sub x16, x20, x15
    ldp x17, x20, [x26, #112]
    add x15, x15, x13, lsl #1
    ushl v5.2d, v1.2d, v13.2d
    add x10, x15, x14, asr #28
    sub x12, x16, x11
    ldp x15, x13, [x24, #224]
    add x12, x12, x10, asr #29
    trn1 v27.4s, v4.4s, v5.4s
    str q9, [x25, #224]
    bfi x21, x29, #5, #57
    ldur q4, [x4, #212]
    stp x28, x29, [x27, #224]
    srshl v1.4s, v27.4s, v31.4s
    bfi x10, x12, #29, #28
    ldur q5, [x5, #212]
    sub v27.4s, v25.4s, v8.4s
    and x28, x0, #0x1fffffff
    addp v11.4s, v3.4s, v1.4s
    sub v8.4s, v2.4s, v8.4s
    bfi x28, x14, #29, #28
    stp q21, q2, [x23, #352]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    orr x22, x21, x28, lsl #62
    ubfx x21, x28, #2, #55
    and x29, x10, #0x1ffffffffffffff
    ushl v0.2d, v0.2d, v22.2d
    str q7, [x25, #368]
    orr x21, x21, x29, lsl #55
    add x0, x15, x12, asr #28
    stp q18, q1, [x2, #496]
    ldp x15, x11, [x24, #240]
    ushl v20.2d, v20.2d, v22.2d
    sub x14, x16, x13
    add x14, x14, x0, asr #29
    ldur q21, [x4, #213]
    str q11, [x25, #512]
    sub v2.4s, v3.4s, v2.4s
    ushl v28.2d, v28.2d, v23.2d
    str q27, [x1, #80]
    ldur q18, [x5, #213]
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    ldp x17, x20, [x26, #128]
    str q2, [x1, #224]
    add x10, x15, x14, asr #28
    sub x12, x16, x11
    ushl v30.2d, v30.2d, v23.2d
    add x12, x12, x10, asr #29
    str q8, [x1, #368]
    trn1 v0.4s, v0.4s, v28.4s
    bfi x10, x12, #29, #28
    ldp x15, x13, [x24, #256]
    sub v27.4s, v2.4s, v27.4s
    stp x22, x21, [x19, #320]
    trn1 v20.4s, v20.4s, v30.4s
    sub v2.4s, v3.4s, v25.4s
    stp x28, x29, [x27, #240]
    srshl v0.4s, v0.4s, v31.4s
    sub v8.4s, v16.4s, v17.4s
    str q2, [x1, #512]
    srshl v20.4s, v20.4s, v31.4s
    ubfx x21, x29, #9, #48
    sub x16, x17, x15
    sub v16.4s, v1.4s, v16.4s
    add x15, x15, x11, lsl #1
    ldur q30, [x7, #85]
    sub v1.4s, v1.4s, v6.4s
    and x28, x0, #0x1fffffff
    sub v28.4s, v1.4s, v8.4s
    str q27, [x1, #656]
    bfi x28, x14, #29, #28
    sub v2.4s, v6.4s, v17.4s
    orr x22, x21, x28, lsl #48
    ubfx x21, x28, #16, #41
    and x29, x10, #0x1ffffffffffffff
    stp q10, q1, [x3, #208]
    orr x21, x21, x29, lsl #41
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #272]
    sub x14, x16, x13
    add x14, x14, x0, asr #29
    ldur q27, [x6, #85]
    stp q19, q16, [x3, #496]
    ushl v4.2d, v4.2d, v24.2d
    ldur q10, [x6, #86]
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    ldp x17, x20, [x26, #144]
    add x10, x15, x14, asr #28
    sub x12, x16, x11
    add x12, x12, x10, asr #29
    ldur q1, [x7, #86]
    ushl v5.2d, v5.2d, v24.2d
    stp x22, x21, [x19, #336]
    ldp x15, x13, [x24, #288]
    bfi x10, x12, #29, #28
    ushl v21.2d, v21.2d, v26.2d
    sub v19.4s, v9.4s, v29.4s
    sub v16.4s, v11.4s, v7.4s
    ushl v18.2d, v18.2d, v26.2d
    stp x28, x29, [x27, #256]
    sub v7.4s, v7.4s, v29.4s
    sub v29.4s, v11.4s, v9.4s
    str q19, [x25, #656]
    ldur q11, [x6, #213]
    ubfx x21, x29, #23, #34
    trn1 v5.4s, v5.4s, v18.4s
    ldur q9, [x7, #213]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    ldur q19, [x6, #214]
    str q16, [x25, #800]
    and x28, x0, #0x1fffffff
    bfi x28, x14, #29, #28
    str q7, [x25, #944]
    orr x22, x21, x28, lsl #34
    ubfx x21, x28, #30, #27
    and x29, x10, #0x1ffffffffffffff
    srshl v5.4s, v5.4s, v31.4s
    orr x21, x21, x29, lsl #27
    add x0, x15, x12, asr #28
    ushl v18.2d, v27.2d, v12.2d
    ldp x15, x11, [x24, #304]
    sub x14, x16, x13
    add x14, x14, x0, asr #29
    str q29, [x25, #1088]
    ldur q16, [x7, #214]
    ushl v27.2d, v10.2d, v13.2d
    addp v7.4s, v0.4s, v20.4s
    stp q17, q20, [x2, #80]
    trn1 v29.4s, v4.4s, v21.4s
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    srshl v4.4s, v29.4s, v31.4s
    add x10, x15, x14, asr #28
    sub x12, x16, x11
    ushl v29.2d, v30.2d, v12.2d
    add x12, x12, x10, asr #29
    ushl v30.2d, v1.2d, v13.2d
    addp v21.4s, v4.4s, v5.4s
    bfi x10, x12, #29, #28
    trn1 v10.4s, v29.4s, v30.4s
    ldur q29, [x4, #99]
    add x24, x9, #2, lsl #12
    trn1 v17.4s, v18.4s, v27.4s
    ldur q30, [x5, #99]
    str q7, [x25, #96]
    srshl v18.4s, v10.4s, v31.4s
    ldur q27, [x4, #98]
    add x24, x24, #3152
    srshl v1.4s, v17.4s, v31.4s
    stp x22, x21, [x19, #352]
    ldur q17, [x5, #98]
    ushl v11.2d, v11.2d, v14.2d
    stp x28, x29, [x27, #272]
    ldp x15, x13, [x24, #-256]
    ushl v9.2d, v9.2d, v14.2d
    addp v10.4s, v1.4s, v18.4s
    ubfx x21, x29, #37, #20
    add x26, x24, #1744
    ldp x17, x20, [x26, #-128]
    and x28, x0, #0x1fffffff
    stp q25, q4, [x23, #224]
    bfi x28, x14, #29, #28
    and x29, x10, #0x1ffffffffffffff
    orr x22, x21, x28, lsl #20
    ubfx x21, x28, #44, #13
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    orr x21, x21, x29, lsl #13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-240]
    ushl v25.2d, v19.2d, v15.2d
    sub x14, x16, x13
    add x14, x14, x0, asr #29
    ushl v19.2d, v16.2d, v15.2d
    str q21, [x25, #240]
    trn1 v16.4s, v11.4s, v25.4s
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    ldp x17, x20, [x26, #-112]
    trn1 v11.4s, v9.4s, v19.4s
    sub x12, x16, x11
    add x10, x15, x14, asr #28
    srshl v25.4s, v16.4s, v31.4s
    stp x22, x21, [x19, #368]
    ldur q16, [x4, #227]
    srshl v9.4s, v11.4s, v31.4s
    add x12, x12, x10, asr #29
    stp x28, x29, [x27, #288]
    sub v19.4s, v4.4s, v0.4s
    bfi x10, x12, #29, #28
    sub v4.4s, v25.4s, v4.4s
    ldp x15, x13, [x24, #-224]
    ubfx x21, x29, #51, #6
    addp v11.4s, v25.4s, v9.4s
    stp q6, q18, [x2, #368]
    and x28, x0, #0x1fffffff
    ushl v27.2d, v27.2d, v24.2d
    str q10, [x25, #384]
    bfi x28, x14, #29, #28
    and x29, x10, #0x1ffffffffffffff
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    bfi x21, x28, #6, #57
    stp q3, q25, [x23, #512]
    orr x22, x21, x29, lsl #63
    ubfx x21, x29, #1, #56
    add x0, x15, x12, asr #28
    ushl v17.2d, v17.2d, v24.2d
    str q11, [x25, #528]
    sub x14, x16, x13
    add x14, x14, x0, asr #29
    ldur q6, [x5, #227]
    str q19, [x1, #96]
    ldp x15, x11, [x24, #-208]
    sub v24.4s, v5.4s, v20.4s
    sub v20.4s, v18.4s, v20.4s
    ushl v29.2d, v29.2d, v26.2d
    sub v18.4s, v9.4s, v18.4s
    sub v3.4s, v25.4s, v1.4s
    ldur q25, [x4, #228]
    str q3, [x1, #240]
    ushl v30.2d, v30.2d, v26.2d
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    sub v19.4s, v3.4s, v19.4s
    ldp x17, x20, [x26, #-96]
    add x10, x15, x14, asr #28
    sub v3.4s, v1.4s, v0.4s
    str q3, [x1, #384]
    trn1 v27.4s, v27.4s, v29.4s
    ldur q26, [x6, #99]
    str q4, [x1, #528]
    sub x12, x16, x11
    add x12, x12, x10, asr #29
    trn1 v17.4s, v17.4s, v30.4s
    ldur q3, [x5, #228]
    bfi x10, x12, #29, #28
    srshl v27.4s, v27.4s, v31.4s
    ldp x15, x13, [x24, #-192]
    str q19, [x1, #672]
    srshl v17.4s, v17.4s, v31.4s
    ldur q29, [x7, #99]
    stp x28, x29, [x27, #304]
    and x28, x0, #0x1fffffff
    ldur q30, [x6, #100]
    sub v4.4s, v9.4s, v5.4s
    bfi x28, x14, #29, #28
    stp q8, q24, [x3, #80]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub v19.4s, v18.4s, v24.4s
    orr x21, x21, x28, lsl #56
    and x29, x10, #0x1ffffffffffffff
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-176]
    sub x14, x16, x13
    add x14, x14, x0, asr #29
    stp x22, x21, [x19, #384]
    ldur q8, [x7, #100]
    ubfx x21, x28, #8, #49
    stp q2, q20, [x3, #368]
    sub v24.4s, v21.4s, v7.4s
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    sub v7.4s, v10.4s, v7.4s
    ldp x17, x20, [x26, #-80]
    add x10, x15, x14, asr #28
    sub v10.4s, v11.4s, v10.4s
    sub v21.4s, v11.4s, v21.4s
    ldur q11, [x6, #227]
    orr x22, x21, x29, lsl #49
    ushl v16.2d, v16.2d, v12.2d
    stp q28, q19, [x3, #656]
    ubfx x21, x29, #15, #42
    sub x12, x16, x11
    str q24, [x25, #672]
    add x12, x12, x10, asr #29
    ldp x15, x13, [x24, #-160]
    str q10, [x25, #816]
    bfi x10, x12, #29, #28
    ldur q2, [x7, #227]
    stp x28, x29, [x27, #320]
    ushl v24.2d, v6.2d, v12.2d
    ldur q20, [x6, #228]
    and x28, x0, #0x1fffffff
    ushl v6.2d, v3.2d, v13.2d
    ldur q28, [x7, #228]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    ushl v10.2d, v25.2d, v13.2d
    addp v19.4s, v27.4s, v17.4s
    bfi x28, x14, #29, #28
    trn1 v25.4s, v24.4s, v6.4s
    str q7, [x25, #960]
    orr x21, x21, x28, lsl #42
    ushl v24.2d, v29.2d, v14.2d
    and x29, x10, #0x1ffffffffffffff
    add x0, x15, x12, asr #28
    trn1 v7.4s, v16.4s, v10.4s
    str q21, [x25, #1104]
    ldp x15, x11, [x24, #-144]
    ushl v10.2d, v26.2d, v14.2d
    sub x14, x16, x13
    add x14, x14, x0, asr #29
    srshl v3.4s, v7.4s, v31.4s
    ldur q26, [x4, #113]
    ushl v29.2d, v30.2d, v15.2d
    ushl v30.2d, v8.2d, v15.2d
    srshl v21.4s, v25.4s, v31.4s
    stp x22, x21, [x19, #400]
    sub x16, x20, x15
    trn1 v6.4s, v10.4s, v29.4s
    add x15, x15, x13, lsl #1
    ldur q29, [x4, #114]
    trn1 v7.4s, v24.4s, v30.4s
    addp v16.4s, v3.4s, v21.4s
    add x10, x15, x14, asr #28
    srshl v25.4s, v6.4s, v31.4s
    ldur q30, [x5, #114]
    stp q0, q27, [x23, #96]
    srshl v6.4s, v7.4s, v31.4s
    ldp x17, x20, [x26, #-64]
    ubfx x21, x28, #22, #35
    sub x12, x16, x11
    str q19, [x25, #112]
    orr x22, x21, x29, lsl #35
    ushl v8.2d, v11.2d, v22.2d
    addp v10.4s, v25.4s, v6.4s
    ubfx x21, x29, #29, #28
    add x12, x12, x10, asr #29
    ushl v24.2d, v2.2d, v22.2d
    ldp x15, x13, [x24, #-128]
    bfi x10, x12, #29, #28
    ushl v7.2d, v20.2d, v23.2d
    ldur q0, [x5, #113]
    stp x28, x29, [x27, #336]
    ushl v11.2d, v28.2d, v23.2d
    ldur q20, [x4, #241]
    and x28, x0, #0x1fffffff
    trn1 v2.4s, v8.4s, v7.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    trn1 v7.4s, v24.4s, v11.4s
    ldur q8, [x5, #241]
    bfi x28, x14, #29, #28
    sub v28.4s, v3.4s, v27.4s
    stp q5, q21, [x2, #240]
    orr x21, x21, x28, lsl #28
    sub v27.4s, v25.4s, v27.4s
    srshl v7.4s, v7.4s, v31.4s
    and x29, x10, #0x1ffffffffffffff
    add x0, x15, x12, asr #28
    srshl v5.4s, v2.4s, v31.4s
    ldp x15, x11, [x24, #-112]
    stp x22, x21, [x19, #416]
    sub x14, x16, x13
    add x14, x14, x0, asr #29
    ldur q2, [x4, #242]
    str q16, [x25, #256]
    ubfx x21, x28, #36, #21
    addp v11.4s, v5.4s, v7.4s
    stp x28, x29, [x27, #352]
    orr x22, x21, x29, lsl #21
    sub x16, x20, x15
    ldp x17, x20, [x26, #-48]
    add x15, x15, x13, lsl #1
    sub v24.4s, v5.4s, v25.4s
    add x10, x15, x14, asr #28
    sub x12, x16, x11
    ubfx x21, x29, #43, #14
    ldp x15, x13, [x24, #-96]
    add x12, x12, x10, asr #29
    stp q1, q25, [x23, #384]
    bfi x10, x12, #29, #28
    and x28, x0, #0x1fffffff
    str q10, [x25, #400]
    bfi x28, x14, #29, #28
    and x29, x10, #0x1ffffffffffffff
    stp q9, q7, [x2, #528]
    orr x21, x21, x28, lsl #14
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    ushl v26.2d, v26.2d, v12.2d
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-80]
    sub x14, x16, x13
    add x14, x14, x0, asr #29
    ldur q1, [x5, #242]
    str q28, [x1, #112]
    sub v25.4s, v5.4s, v3.4s
    ushl v0.2d, v0.2d, v12.2d
    str q11, [x25, #544]
    sub v9.4s, v24.4s, v28.4s
    ushl v29.2d, v29.2d, v13.2d
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    ldp x17, x20, [x26, #-32]
    add x10, x15, x14, asr #28
    sub x12, x16, x11
    ushl v30.2d, v30.2d, v13.2d
    add x12, x12, x10, asr #29
    stp x22, x21, [x19, #432]
    sub v28.4s, v21.4s, v17.4s
    sub v21.4s, v7.4s, v21.4s
    ldp x15, x13, [x24, #-64]
    sub v7.4s, v7.4s, v6.4s
    str q24, [x1, #256]
    ubfx x21, x28, #50, #7
    sub v13.4s, v16.4s, v19.4s
    stp x28, x29, [x27, #368]
    orr x22, x21, x29, lsl #7
    sub v12.4s, v7.4s, v28.4s
    sub v19.4s, v10.4s, v19.4s
    bfi x10, x12, #29, #28
    sub v10.4s, v11.4s, v10.4s
    sub v11.4s, v11.4s, v16.4s
    ldur q16, [x6, #114]
    and x28, x0, #0x1fffffff
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    str q25, [x1, #544]
    bfi x28, x14, #29, #28
    sub v24.4s, v6.4s, v17.4s
    and x29, x10, #0x1ffffffffffffff
    trn1 v26.4s, v26.4s, v29.4s
    add x0, x15, x12, asr #28
    mov x21, x28
    ldp x15, x11, [x24, #-48]
    orr x21, x21, x29, lsl #57
    sub x14, x16, x13
    trn1 v0.4s, v0.4s, v30.4s
    add x14, x14, x0, asr #29
    str q27, [x1, #400]
    ldur d29, [x6, #242]
    str q9, [x1, #688]
    srshl v0.4s, v0.4s, v31.4s
    ldur q25, [x7, #113]
    stp q4, q21, [x3, #528]
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    ldur d30, [x7, #242]
    add x10, x15, x14, asr #28
    stp q18, q7, [x3, #240]
    ldp x17, x20, [x26, #-16]
    sub x12, x16, x11
    add x12, x12, x10, asr #29
    ldur q27, [x6, #113]
    ushl v21.2d, v20.2d, v14.2d
    stp x28, x29, [x27, #384]
    ldp x15, x13, [x24, #-32]
    bfi x10, x12, #29, #28
    srshl v26.4s, v26.4s, v31.4s
    ldur q9, [x7, #114]
    str q10, [x25, #832]
    ushl v20.2d, v1.2d, v15.2d
    ldur d4, [x7, #247]
    and x28, x0, #0x1fffffff
    stp x22, x21, [x19, #448]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    ldur d18, [x6, #247]
    ushl v10.2d, v2.2d, v15.2d
    bfi x28, x14, #29, #28
    addp v7.4s, v26.4s, v0.4s
    add x0, x15, x12, asr #28
    str q11, [x25, #1120]
    trn1 v1.4s, v21.4s, v10.4s
    ubfx x21, x29, #7, #50
    ldp x15, x11, [x24, #-16]
    sub x14, x16, x13
    orr x22, x21, x28, lsl #50
    str q13, [x25, #688]
    ushl v11.2d, v16.2d, v23.2d
    ubfx x21, x28, #14, #43
    and x29, x10, #0x1ffffffffffffff
    add x14, x14, x0, asr #29
    ushl v13.2d, v8.2d, v14.2d
    str q19, [x25, #976]
    orr x21, x21, x29, lsl #43
    srshl v1.4s, v1.4s, v31.4s
    stp q17, q0, [x2, #112]
    zip1 v16.2d, v29.2d, v30.2d
    ushl v15.2d, v9.2d, v23.2d
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    ushl v2.2d, v27.2d, v22.2d
    ldp x17, x20, [x26, #0]
    add x10, x15, x14, asr #28
    trn1 v19.4s, v13.4s, v20.4s
    ushl v17.2d, v25.2d, v22.2d
    srshl v8.4s, v19.4s, v31.4s
    sub x12, x16, x11
    add x12, x12, x10, asr #29
    trn1 v21.4s, v17.4s, v15.4s
    ldp x15, x13, [x24, #0]
    addp v14.4s, v1.4s, v8.4s
    ushr v29.2d, v16.2d, #3
    zip1 v17.2d, v18.2d, v4.2d
    trn1 v2.4s, v2.4s, v11.4s
    stp x28, x29, [x27, #400]
    ushr v30.2d, v16.2d, #31
    bfi x10, x12, #29, #28
    srshl v10.4s, v21.4s, v31.4s
    srshl v2.4s, v2.4s, v31.4s
    stp x22, x21, [x19, #464]
    trn1 v16.4s, v29.4s, v30.4s
    and x28, x0, #0x1fffffff
    ushr v29.2d, v17.2d, #20
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    ushr v30.2d, v17.2d, #48
    addp v13.4s, v2.4s, v10.4s
    bfi x28, x14, #29, #28
    srshl v16.4s, v16.4s, v31.4s
    str q26, [x23, #128]
    add x0, x15, x12, asr #28
    ubfx x21, x29, #21, #36
    str q7, [x25, #128]
    orr x22, x21, x28, lsl #36
    ubfx x21, x28, #28, #29
    and x29, x10, #0x1ffffffffffffff
    trn1 v17.4s, v29.4s, v30.4s
    stp q3, q1, [x23, #256]
    orr x21, x21, x29, lsl #29
    ldp x15, x11, [x24, #16]
    srshl v17.4s, v17.4s, v31.4s
    sub x14, x16, x13
    sub v18.4s, v2.4s, v26.4s
    add x14, x14, x0, asr #29
    sub v25.4s, v8.4s, v0.4s
    zip2 v20.2d, v16.2d, v17.2d
    zip1 v3.2d, v16.2d, v17.2d
    sub v22.4s, v20.4s, v10.4s
    str q8, [x2, #272]
    sub v16.4s, v1.4s, v26.4s
    addp v11.4s, v3.4s, v20.4s
    str q14, [x25, #272]
    sub v17.4s, v3.4s, v2.4s
    sub v19.4s, v3.4s, v1.4s
    sub v9.4s, v10.4s, v0.4s
    stp x22, x21, [x19, #480]
    sub v23.4s, v20.4s, v8.4s
    sub v27.4s, v17.4s, v16.4s
    sub v15.4s, v22.4s, v25.4s
    stp x28, x29, [x27, #416]
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    sub v21.4s, v14.4s, v7.4s
    sub v4.4s, v11.4s, v13.4s
    add x10, x15, x14, asr #28
    sub v29.4s, v13.4s, v7.4s
    sub v30.4s, v11.4s, v14.4s
    ubfx x21, x29, #35, #22
    sub x12, x16, x11
    str q2, [x23, #416]
    ubfiz x16, x12, #29, #28
    and x28, x0, #0x1fffffff
    stp q6, q10, [x2, #400]
    add x10, x10, x16
    bfi x28, x14, #29, #28
    str q13, [x25, #416]
    mov x20, x10
    orr x22, x21, x28, lsl #22
    stp q5, q3, [x23, #544]
    ubfx x21, x28, #42, #15
    and x29, x10, #0x1ffffffffffffff
    str q20, [x2, #560]
    str q11, [x25, #560]
    orr x21, x21, x29, lsl #15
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
    stp x28, x29, [x27, #432]
    mov x21, x11
    mov x22, x12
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
    sub x2, x1, #544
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
    sub x1, x1, #400
    ldr q18, [x1, #400]
    ldr q19, [x1, #688]
    ldr q20, [x1, #1248]
    ldr q21, [x1, #1536]
    ldr q23, [x1, #2096]
    ldr q24, [x1, #2384]
    ldr q28, [x1, #2944]
    ldr q29, [x1, #3232]
    ldr q22, [x1, #3792]
    ldr q25, [x1, #4080]
    ldr q26, [x1, #4640]
    ldr q27, [x1, #4928]
    ldr q30, [x1, #5488]
    ldr q31, [x1, #5776]
    add v19.2d, v19.2d, v20.2d
    sub v20.2d, v19.2d, v23.2d
    ldr q23, [x1, #6336]
    sub v19.2d, v19.2d, v24.2d
    ldr q24, [x1, #6624]
    add v21.2d, v21.2d, v28.2d
    add v28.2d, v20.2d, v18.2d
    add v18.2d, v18.2d, v21.2d
    ldp w4, w5, [x1, #-144]
    add v29.2d, v29.2d, v22.2d
    add v22.2d, v25.2d, v21.2d
    sub v21.2d, v29.2d, v26.2d
    ldp w6, w7, [x1, #-128]
    sub v26.2d, v29.2d, v27.2d
    ldp x26, x27, [x3, #352]
    add v29.2d, v26.2d, v25.2d
    ldr q25, [x1, #720]
    ldr q27, [x1, #1280]
    ldp w8, w9, [x1, #-112]
    ldp x28, x29, [x3, #-352]
    sub v30.2d, v18.2d, v30.2d
    add x26, x26, x28
    ldr q18, [x1, #1568]
    ldp w10, w11, [x1, #-96]
    add x27, x27, x29
    add v31.2d, v31.2d, v23.2d
    add v23.2d, v19.2d, v30.2d
    str q28, [x0, #288]
    ldr q28, [x1, #2128]
    ldp w23, w24, [x1, #-136]
    sub v22.2d, v22.2d, v24.2d
    ldr q24, [x1, #2416]
    ldp w12, w13, [x1, #-80]
    add v20.2d, v20.2d, v30.2d
    add v30.2d, v21.2d, v22.2d
    smsubl x28, w4, w23, x26
    ldp w14, w15, [x1, #-64]
    add v26.2d, v26.2d, v22.2d
    ldr q22, [x1, #432]
    add v20.2d, v20.2d, v21.2d
    ldr q21, [x1, #2976]
    ldp w16, w17, [x1, #-48]
    add v26.2d, v26.2d, v19.2d
    ldr q19, [x1, #3264]
    sub v20.2d, v20.2d, v31.2d
    str q29, [x0, #1728]
    ldr q29, [x1, #3824]
    smsubl x29, w5, w23, x27
    ldp w19, w20, [x1, #-32]
    sub v26.2d, v26.2d, v31.2d
    ldr q31, [x1, #4112]
    add v25.2d, v25.2d, v27.2d
    ldr q27, [x1, #4672]
    ldp w21, w22, [x1, #-16]
    str q23, [x0, #576]
    smsubl x26, w22, w24, x26
    ldr q23, [x1, #4960]
    smsubl x29, w4, w24, x29
    sub v28.2d, v25.2d, v28.2d
    ldp w23, w24, [x1, #-120]
    sub v25.2d, v25.2d, v24.2d
    smsubl x26, w21, w23, x26
    smlal v20.2d, v0.2s, v9.2s
    add v24.2d, v28.2d, v22.2d
    smsubl x27, w22, w23, x27
    add v18.2d, v18.2d, v21.2d
    ldr q21, [x1, #5520]
    str q30, [x0, #1440]
    ldr q30, [x1, #5808]
    smsubl x26, w20, w24, x26
    smlal2 v26.2d, v0.4s, v17.4s
    add v22.2d, v22.2d, v18.2d
    smsubl x27, w21, w24, x27
    smlal v26.2d, v1.2s, v17.2s
    add v19.2d, v19.2d, v29.2d
    ldr q29, [x1, #6368]
    smlal2 v26.2d, v1.4s, v16.4s
    ldp w23, w24, [x1, #-104]
    add v18.2d, v31.2d, v18.2d
    smlal v26.2d, v2.2s, v16.2s
    smsubl x26, w19, w23, x26
    sub v27.2d, v19.2d, v27.2d
    smlal2 v26.2d, v2.4s, v15.4s
    smsubl x27, w20, w23, x27
    sub v19.2d, v19.2d, v23.2d
    ldr q23, [x1, #6656]
    add v31.2d, v19.2d, v31.2d
    smlal v26.2d, v3.2s, v15.2s
    smsubl x26, w17, w24, x26
    smlal2 v26.2d, v3.4s, v14.4s
    sub v22.2d, v22.2d, v21.2d
    str q24, [x0, #320]
    smsubl x27, w19, w24, x27
    ldr q24, [x1, #960]
    ldp w23, w24, [x1, #-88]
    add v21.2d, v25.2d, v22.2d
    smlal v26.2d, v4.2s, v14.2s
    smsubl x26, w16, w23, x26
    add v30.2d, v30.2d, v29.2d
    ldr q29, [x1, #1104]
    smlal2 v26.2d, v4.4s, v13.4s
    smsubl x27, w17, w23, x27
    smlal v26.2d, v5.2s, v13.2s
    sub v18.2d, v18.2d, v23.2d
    ldr q23, [x1, #1808]
    smlal2 v26.2d, v5.4s, v12.4s
    smsubl x26, w15, w24, x26
    smlal v26.2d, v6.2s, v12.2s
    add v28.2d, v28.2d, v22.2d
    ldr q22, [x1, #1952]
    smsubl x27, w16, w24, x27
    smlal2 v26.2d, v6.4s, v11.4s
    add v19.2d, v19.2d, v18.2d
    add v18.2d, v27.2d, v18.2d
    str q31, [x0, #1760]
    ldr q31, [x1, #2656]
    ldp w23, w24, [x1, #-72]
    add v28.2d, v28.2d, v27.2d
    ldr q27, [x1, #2800]
    smlal v26.2d, v7.2s, v11.2s
    add v19.2d, v19.2d, v25.2d
    ldr q25, [x1, #3504]
    smlal2 v26.2d, v7.4s, v10.4s
    smsubl x26, w14, w23, x26
    sub v28.2d, v28.2d, v30.2d
    str q21, [x0, #608]
    ldr q21, [x1, #3648]
    sub v19.2d, v19.2d, v30.2d
    ldr q30, [x1, #4352]
    smsubl x27, w15, w23, x27
    smlal v26.2d, v8.2s, v10.2s
    add v29.2d, v29.2d, v23.2d
    ldr q23, [x1, #4496]
    smsubl x26, w13, w24, x26
    smsubl x27, w14, w24, x27
    smlal2 v26.2d, v8.4s, v9.4s
    sub v31.2d, v29.2d, v31.2d
    ldp w23, w24, [x1, #-56]
    sub v29.2d, v29.2d, v27.2d
    ldr q27, [x1, #5200]
    str q18, [x0, #1472]
    ldr q18, [x1, #5344]
    smsubl x26, w12, w23, x26
    smlal v28.2d, v0.2s, v10.2s
    smsubl x27, w13, w23, x27
    add v22.2d, v22.2d, v25.2d
    add v25.2d, v31.2d, v24.2d
    str q20, [x0, #864]
    ldr q20, [x1, #6048]
    smsubl x26, w11, w24, x26
    smlal2 v28.2d, v0.4s, v9.4s
    add v24.2d, v24.2d, v22.2d
    str q26, [x0, #1152]
    ldr q26, [x1, #7040]
    smlal v28.2d, v1.2s, v9.2s
    add v21.2d, v21.2d, v30.2d
    smsubl x27, w12, w24, x27
    smlal2 v19.2d, v1.4s, v17.4s
    ldp w23, w24, [x1, #-40]
    add v22.2d, v23.2d, v22.2d
    smlal v19.2d, v2.2s, v17.2s
    smsubl x26, w10, w23, x26
    sub v30.2d, v21.2d, v27.2d
    sub v27.2d, v21.2d, v18.2d
    smsubl x27, w11, w23, x27
    smlal2 v19.2d, v2.4s, v16.4s
    add v21.2d, v27.2d, v23.2d
    smsubl x26, w9, w24, x26
    smlal v19.2d, v3.2s, v16.2s
    sub v18.2d, v24.2d, v20.2d
    str q25, [x0, #2448]
    smlal2 v19.2d, v3.4s, v15.4s
    add v23.2d, v29.2d, v18.2d
    smsubl x27, w10, w24, x27
    ldr q20, [x1, #1600]
    ldp w23, w24, [x1, #-24]
    smlal v19.2d, v4.2s, v15.2s
    sub v25.2d, v22.2d, v26.2d
    ldr q24, [x1, #1312]
    smlal2 v19.2d, v4.4s, v14.4s
    smsubl x26, w8, w23, x26
    add v22.2d, v30.2d, v25.2d
    smlal v19.2d, v5.2s, v14.2s
    smsubl x27, w9, w23, x27
    add v26.2d, v31.2d, v18.2d
    smlal2 v19.2d, v5.4s, v13.4s
    smsubl x26, w7, w24, x26
    add v31.2d, v27.2d, v25.2d
    add v18.2d, v26.2d, v30.2d
    smlal v19.2d, v6.2s, v13.2s
    ldr q27, [x1, #2160]
    smsubl x27, w8, w24, x27
    add v25.2d, v31.2d, v29.2d
    ldr q26, [x1, #2448]
    smlal2 v19.2d, v6.4s, v12.4s
    str q21, [x0, #3168]
    ldp w23, w24, [x1, #-8]
    smlal v19.2d, v7.2s, v12.2s
    ldr q30, [x1, #752]
    ldr q31, [x1, #3296]
    ldr q29, [x1, #3856]
    ldr q21, [x1, #4144]
    str q23, [x0, #2592]
    smsubl x26, w6, w23, x26
    ldr q23, [x1, #464]
    smlal2 v19.2d, v7.4s, v11.4s
    smsubl x27, w7, w23, x27
    smsubl x26, w5, w24, x26
    smlal v19.2d, v8.2s, v11.2s
    smlal2 v19.2d, v8.4s, v10.4s
    add v30.2d, v30.2d, v24.2d
    ldr q24, [x1, #3008]
    smsubl x27, w6, w24, x27
    sub v27.2d, v30.2d, v27.2d
    sub v30.2d, v30.2d, v26.2d
    ldr q26, [x1, #4704]
    str q22, [x0, #3024]
    ldr q22, [x1, #4992]
    add v20.2d, v20.2d, v24.2d
    fmov d24, x28
    mov v24.d[1], x29
    sub v18.2d, v18.2d, v24.2d
    ldr q24, [x1, #5552]
    str q28, [x0, #896]
    ldr q28, [x1, #5840]
    add v31.2d, v31.2d, v29.2d
    ldr q29, [x1, #6400]
    str q19, [x0, #1184]
    ldr q19, [x1, #6688]
    sub v26.2d, v31.2d, v26.2d
    sub v31.2d, v31.2d, v22.2d
    fmov d22, x26
    mov v22.d[1], x27
    sub v25.2d, v25.2d, v22.2d
    add v22.2d, v27.2d, v23.2d
    add v23.2d, v23.2d, v20.2d
    add v20.2d, v21.2d, v20.2d
    str q18, [x0, #2736]
    ldr q18, [x1, #784]
    ldp x28, x29, [x3, #-336]
    add v21.2d, v31.2d, v21.2d
    sub v23.2d, v23.2d, v24.2d
    ldr q24, [x1, #1344]
    ldp x26, x27, [x3, #368]
    add x26, x26, x28
    add v28.2d, v28.2d, v29.2d
    ldr q29, [x1, #1632]
    str q25, [x0, #2880]
    add v25.2d, v30.2d, v23.2d
    add x27, x27, x29
    sub v20.2d, v20.2d, v19.2d
    ldr q19, [x1, #2192]
    str q22, [x0, #352]
    ldr q22, [x1, #2480]
    smsubl x28, w8, w23, x26
    add v27.2d, v27.2d, v23.2d
    add v23.2d, v26.2d, v20.2d
    add v31.2d, v31.2d, v20.2d
    ldr q20, [x1, #496]
    smsubl x29, w9, w23, x27
    add v27.2d, v27.2d, v26.2d
    ldr q26, [x1, #3040]
    add v31.2d, v31.2d, v30.2d
    ldr q30, [x1, #3328]
    sub v27.2d, v27.2d, v28.2d
    smsubl x28, w7, w24, x28
    str q21, [x0, #1792]
    ldr q21, [x1, #3888]
    sub v31.2d, v31.2d, v28.2d
    ldr q28, [x1, #4176]
    add v24.2d, v18.2d, v24.2d
    ldr q18, [x1, #4736]
    str q25, [x0, #640]
    ldr q25, [x1, #5024]
    smsubl x29, w8, w24, x29
    ldp w23, w24, [x1, #-24]
    sub v19.2d, v24.2d, v19.2d
    smsubl x28, w10, w23, x28
    sub v22.2d, v24.2d, v22.2d
    smlal v27.2d, v0.2s, v11.2s
    smsubl x29, w11, w23, x29
    add v24.2d, v19.2d, v20.2d
    add v29.2d, v29.2d, v26.2d
    ldr q26, [x1, #5584]
    str q23, [x0, #1504]
    smsubl x28, w9, w24, x28
    ldr q23, [x1, #5872]
    smsubl x29, w10, w24, x29
    smlal2 v27.2d, v0.4s, v10.4s
    add v20.2d, v20.2d, v29.2d
    smlal v27.2d, v1.2s, v10.2s
    add v30.2d, v30.2d, v21.2d
    ldr q21, [x1, #6432]
    ldp w23, w24, [x1, #-40]
    smlal2 v27.2d, v1.4s, v9.4s
    smsubl x28, w12, w23, x28
    add v29.2d, v28.2d, v29.2d
    smlal v27.2d, v2.2s, v9.2s
    smsubl x29, w13, w23, x29
    sub v18.2d, v30.2d, v18.2d
    smlal2 v31.2d, v2.4s, v17.4s
    smsubl x28, w11, w24, x28
    sub v30.2d, v30.2d, v25.2d
    ldr q25, [x1, #6720]
    add v28.2d, v30.2d, v28.2d
    smsubl x29, w12, w24, x29
    smlal v31.2d, v3.2s, v17.2s
    str q24, [x0, #384]
    smlal2 v31.2d, v3.4s, v16.4s
    sub v24.2d, v20.2d, v26.2d
    ldp w23, w24, [x1, #-56]
    smsubl x28, w14, w23, x28
    add v20.2d, v22.2d, v24.2d
    ldr q26, [x1, #976]
    smlal v31.2d, v4.2s, v16.2s
    smsubl x29, w15, w23, x29
    add v23.2d, v23.2d, v21.2d
    ldr q21, [x1, #1120]
    smlal2 v31.2d, v4.4s, v15.4s
    smlal v31.2d, v5.2s, v15.2s
    smsubl x28, w13, w24, x28
    smlal2 v31.2d, v5.4s, v14.4s
    sub v29.2d, v29.2d, v25.2d
    ldr q25, [x1, #1824]
    smsubl x29, w14, w24, x29
    smlal v31.2d, v6.2s, v14.2s
    add v19.2d, v19.2d, v24.2d
    ldr q24, [x1, #1968]
    smlal2 v31.2d, v6.4s, v13.4s
    ldp w23, w24, [x1, #-72]
    add v30.2d, v30.2d, v29.2d
    add v29.2d, v18.2d, v29.2d
    str q28, [x0, #1824]
    ldr q28, [x1, #2672]
    add v19.2d, v19.2d, v18.2d
    ldr q18, [x1, #2816]
    smlal v31.2d, v7.2s, v13.2s
    smsubl x28, w16, w23, x28
    smlal2 v31.2d, v7.4s, v12.4s
    add v30.2d, v30.2d, v22.2d
    ldr q22, [x1, #3520]
    sub v19.2d, v19.2d, v23.2d
    str q20, [x0, #672]
    ldr q20, [x1, #3664]
    sub v30.2d, v30.2d, v23.2d
    ldr q23, [x1, #4368]
    smsubl x29, w17, w23, x29
    smlal v31.2d, v8.2s, v12.2s
    smsubl x28, w15, w24, x28
    add v21.2d, v21.2d, v25.2d
    ldr q25, [x1, #4512]
    smsubl x29, w16, w24, x29
    smlal2 v31.2d, v8.4s, v11.4s
    sub v28.2d, v21.2d, v28.2d
    ldp w23, w24, [x1, #-88]
    smsubl x28, w19, w23, x28
    sub v21.2d, v21.2d, v18.2d
    ldr q18, [x1, #5216]
    str q29, [x0, #1536]
    ldr q29, [x1, #5360]
    smsubl x29, w20, w23, x29
    smlal v19.2d, v0.2s, v12.2s
    add v24.2d, v24.2d, v22.2d
    add v22.2d, v28.2d, v26.2d
    smsubl x28, w17, w24, x28
    str q27, [x0, #928]
    ldr q27, [x1, #6064]
    add v26.2d, v26.2d, v24.2d
    smlal2 v19.2d, v0.4s, v11.4s
    smsubl x29, w19, w24, x29
    str q31, [x0, #1216]
    ldr q31, [x1, #7056]
    smlal v19.2d, v1.2s, v11.2s
    add v20.2d, v20.2d, v23.2d
    smlal2 v19.2d, v1.4s, v10.4s
    ldp w23, w24, [x1, #-104]
    add v23.2d, v25.2d, v24.2d
    smsubl x28, w21, w23, x28
    smlal v19.2d, v2.2s, v10.2s
    sub v24.2d, v20.2d, v18.2d
    smlal2 v19.2d, v2.4s, v9.4s
    smsubl x29, w22, w23, x29
    sub v18.2d, v20.2d, v29.2d
    smsubl x28, w20, w24, x28
    add v20.2d, v18.2d, v25.2d
    smlal v19.2d, v3.2s, v9.2s
    sub v29.2d, v26.2d, v27.2d
    smlal2 v30.2d, v3.4s, v17.4s
    smsubl x29, w21, w24, x29
    add v25.2d, v21.2d, v29.2d
    ldr q26, [x1, #1664]
    str q22, [x0, #2464]
    smlal v30.2d, v4.2s, v17.2s
    ldp w23, w24, [x1, #-120]
    sub v27.2d, v23.2d, v31.2d
    ldr q22, [x1, #1376]
    smlal2 v30.2d, v4.4s, v16.4s
    smsubl x26, w4, w23, x26
    add v23.2d, v24.2d, v27.2d
    smlal v30.2d, v5.2s, v16.2s
    smsubl x27, w5, w23, x27
    add v29.2d, v28.2d, v29.2d
    smlal2 v30.2d, v5.4s, v15.4s
    ldr q31, [x1, #816]
    smsubl x28, w22, w24, x28
    add v28.2d, v18.2d, v27.2d
    smlal v30.2d, v6.2s, v15.2s
    add v18.2d, v29.2d, v24.2d
    ldr q29, [x1, #3360]
    smsubl x27, w4, w24, x27
    add v27.2d, v28.2d, v21.2d
    smlal2 v30.2d, v6.4s, v14.4s
    ldr q24, [x1, #2224]
    ldr q28, [x1, #2512]
    str q20, [x0, #3184]
    smlal v30.2d, v7.2s, v14.2s
    ldp w23, w24, [x1, #-136]
    ldr q21, [x1, #3920]
    ldr q20, [x1, #4208]
    smsubl x26, w6, w23, x26
    str q25, [x0, #2608]
    ldr q25, [x1, #528]
    smlal2 v30.2d, v7.4s, v13.4s
    smlal v30.2d, v8.2s, v13.2s
    add v31.2d, v31.2d, v22.2d
    ldr q22, [x1, #3072]
    smsubl x27, w7, w23, x27
    smlal2 v30.2d, v8.4s, v12.4s
    smsubl x26, w5, w24, x26
    sub v24.2d, v31.2d, v24.2d
    smsubl x27, w6, w24, x27
    sub v31.2d, v31.2d, v28.2d
    ldr q28, [x1, #4768]
    str q23, [x0, #3040]
    ldr q23, [x1, #5056]
    add v26.2d, v26.2d, v22.2d
    fmov d22, x28
    mov v22.d[1], x29
    sub v27.2d, v27.2d, v22.2d
    ldr q22, [x1, #5616]
    str q19, [x0, #960]
    ldr q19, [x1, #5904]
    add v29.2d, v29.2d, v21.2d
    ldr q21, [x1, #6464]
    str q30, [x0, #1248]
    ldr q30, [x1, #6752]
    sub v28.2d, v29.2d, v28.2d
    sub v29.2d, v29.2d, v23.2d
    fmov d23, x26
    mov v23.d[1], x27
    str q27, [x0, #2896]
    add v27.2d, v24.2d, v25.2d
    add v25.2d, v25.2d, v26.2d
    add v26.2d, v20.2d, v26.2d
    add v20.2d, v29.2d, v20.2d
    sub v18.2d, v18.2d, v23.2d
    ldr q23, [x1, #848]
    ldp x28, x29, [x3, #-320]
    sub v22.2d, v25.2d, v22.2d
    ldr q25, [x1, #1408]
    str q27, [x0, #416]
    ldr q27, [x1, #1696]
    ldp x26, x27, [x3, #384]
    add v19.2d, v19.2d, v21.2d
    add v21.2d, v31.2d, v22.2d
    add x26, x26, x28
    add x27, x27, x29
    sub v26.2d, v26.2d, v30.2d
    ldr q30, [x1, #2256]
    str q18, [x0, #2752]
    ldr q18, [x1, #2544]
    smsubl x28, w8, w23, x26
    add v24.2d, v24.2d, v22.2d
    add v22.2d, v28.2d, v26.2d
    add v29.2d, v29.2d, v26.2d
    ldr q26, [x1, #560]
    smsubl x29, w9, w23, x27
    add v24.2d, v24.2d, v28.2d
    ldr q28, [x1, #3104]
    add v29.2d, v29.2d, v31.2d
    ldr q31, [x1, #3392]
    sub v24.2d, v24.2d, v19.2d
    smsubl x28, w7, w24, x28
    str q20, [x0, #1856]
    ldr q20, [x1, #3952]
    sub v29.2d, v29.2d, v19.2d
    ldr q19, [x1, #4240]
    add v23.2d, v23.2d, v25.2d
    ldr q25, [x1, #4800]
    str q21, [x0, #704]
    ldr q21, [x1, #5088]
    smsubl x29, w8, w24, x29
    ldp w23, w24, [x1, #-120]
    sub v30.2d, v23.2d, v30.2d
    smsubl x28, w6, w23, x28
    sub v23.2d, v23.2d, v18.2d
    smlal v24.2d, v0.2s, v13.2s
    smsubl x29, w7, w23, x29
    add v18.2d, v30.2d, v26.2d
    add v27.2d, v27.2d, v28.2d
    ldr q28, [x1, #5648]
    str q22, [x0, #1568]
    smsubl x28, w5, w24, x28
    ldr q22, [x1, #5936]
    smsubl x29, w6, w24, x29
    smlal2 v24.2d, v0.4s, v12.4s
    add v26.2d, v26.2d, v27.2d
    smlal v24.2d, v1.2s, v12.2s
    add v20.2d, v31.2d, v20.2d
    ldr q31, [x1, #6496]
    ldp w23, w24, [x1, #-104]
    smlal2 v24.2d, v1.4s, v11.4s
    smsubl x28, w4, w23, x28
    add v27.2d, v19.2d, v27.2d
    smlal v24.2d, v2.2s, v11.2s
    smsubl x29, w5, w23, x29
    sub v25.2d, v20.2d, v25.2d
    smlal2 v24.2d, v2.4s, v10.4s
    smsubl x26, w22, w24, x26
    sub v20.2d, v20.2d, v21.2d
    ldr q21, [x1, #6784]
    add v19.2d, v20.2d, v19.2d
    smsubl x29, w4, w24, x29
    smlal v24.2d, v3.2s, v10.2s
    str q18, [x0, #448]
    smlal2 v24.2d, v3.4s, v9.4s
    sub v18.2d, v26.2d, v28.2d
    ldp w23, w24, [x1, #-88]
    smsubl x26, w21, w23, x26
    add v26.2d, v23.2d, v18.2d
    ldr q28, [x1, #992]
    smlal v24.2d, v4.2s, v9.2s
    smsubl x27, w22, w23, x27
    add v22.2d, v22.2d, v31.2d
    ldr q31, [x1, #1136]
    smlal2 v29.2d, v4.4s, v17.4s
    smlal v29.2d, v5.2s, v17.2s
    smsubl x26, w20, w24, x26
    smlal2 v29.2d, v5.4s, v16.4s
    sub v27.2d, v27.2d, v21.2d
    ldr q21, [x1, #1840]
    smsubl x27, w21, w24, x27
    smlal v29.2d, v6.2s, v16.2s
    add v30.2d, v30.2d, v18.2d
    ldr q18, [x1, #1984]
    smlal2 v29.2d, v6.4s, v15.4s
    ldp w23, w24, [x1, #-72]
    add v20.2d, v20.2d, v27.2d
    add v27.2d, v25.2d, v27.2d
    str q19, [x0, #1888]
    ldr q19, [x1, #2688]
    add v30.2d, v30.2d, v25.2d
    ldr q25, [x1, #2832]
    smlal v29.2d, v7.2s, v15.2s
    smsubl x26, w19, w23, x26
    smlal2 v29.2d, v7.4s, v14.4s
    add v20.2d, v20.2d, v23.2d
    ldr q23, [x1, #3536]
    sub v30.2d, v30.2d, v22.2d
    str q26, [x0, #736]
    ldr q26, [x1, #3680]
    sub v20.2d, v20.2d, v22.2d
    ldr q22, [x1, #4384]
    smsubl x27, w20, w23, x27
    smlal v29.2d, v8.2s, v14.2s
    smsubl x26, w17, w24, x26
    add v31.2d, v31.2d, v21.2d
    ldr q21, [x1, #4528]
    smsubl x27, w19, w24, x27
    smlal2 v29.2d, v8.4s, v13.4s
    sub v19.2d, v31.2d, v19.2d
    ldp w23, w24, [x1, #-56]
    smsubl x26, w16, w23, x26
    sub v31.2d, v31.2d, v25.2d
    ldr q25, [x1, #5232]
    str q27, [x0, #1600]
    ldr q27, [x1, #5376]
    smsubl x27, w17, w23, x27
    smlal v30.2d, v0.2s, v14.2s
    add v18.2d, v18.2d, v23.2d
    add v23.2d, v19.2d, v28.2d
    smsubl x26, w15, w24, x26
    str q24, [x0, #992]
    ldr q24, [x1, #6080]
    add v28.2d, v28.2d, v18.2d
    smlal2 v30.2d, v0.4s, v13.4s
    smsubl x27, w16, w24, x27
    str q29, [x0, #1280]
    ldr q29, [x1, #7072]
    smlal v30.2d, v1.2s, v13.2s
    add v26.2d, v26.2d, v22.2d
    smlal2 v30.2d, v1.4s, v12.4s
    ldp w23, w24, [x1, #-40]
    add v22.2d, v21.2d, v18.2d
    smsubl x26, w14, w23, x26
    smlal v30.2d, v2.2s, v12.2s
    sub v18.2d, v26.2d, v25.2d
    smlal2 v30.2d, v2.4s, v11.4s
    smsubl x27, w15, w23, x27
    sub v25.2d, v26.2d, v27.2d
    smsubl x26, w13, w24, x26
    add v26.2d, v25.2d, v21.2d
    smlal v30.2d, v3.2s, v11.2s
    sub v27.2d, v28.2d, v24.2d
    smlal2 v30.2d, v3.4s, v10.4s
    smsubl x27, w14, w24, x27
    add v21.2d, v31.2d, v27.2d
    ldr q28, [x1, #1728]
    str q23, [x0, #2480]
    smlal v30.2d, v4.2s, v10.2s
    ldp w23, w24, [x1, #-24]
    sub v24.2d, v22.2d, v29.2d
    ldr q23, [x1, #1440]
    smlal2 v30.2d, v4.4s, v9.4s
    smsubl x26, w12, w23, x26
    add v22.2d, v18.2d, v24.2d
    smlal v30.2d, v5.2s, v9.2s
    smsubl x27, w13, w23, x27
    add v29.2d, v19.2d, v27.2d
    smlal2 v20.2d, v5.4s, v17.4s
    smsubl x26, w11, w24, x26
    add v19.2d, v25.2d, v24.2d
    add v27.2d, v29.2d, v18.2d
    smlal v20.2d, v6.2s, v17.2s
    ldr q25, [x1, #2288]
    smsubl x27, w12, w24, x27
    add v29.2d, v19.2d, v31.2d
    ldr q24, [x1, #2576]
    smlal2 v20.2d, v6.4s, v16.4s
    str q26, [x0, #3200]
    ldp w23, w24, [x1, #-8]
    smlal v20.2d, v7.2s, v16.2s
    ldr q19, [x1, #880]
    ldr q31, [x1, #3424]
    ldr q18, [x1, #3984]
    ldr q26, [x1, #4272]
    str q21, [x0, #2624]
    smsubl x26, w10, w23, x26
    ldr q21, [x1, #592]
    smlal2 v20.2d, v7.4s, v15.4s
    smsubl x27, w11, w23, x27
    smsubl x26, w9, w24, x26
    smlal v20.2d, v8.2s, v15.2s
    smlal2 v20.2d, v8.4s, v14.4s
    add v19.2d, v19.2d, v23.2d
    ldr q23, [x1, #3136]
    smsubl x27, w10, w24, x27
    sub v25.2d, v19.2d, v25.2d
    sub v19.2d, v19.2d, v24.2d
    ldr q24, [x1, #4832]
    str q22, [x0, #3056]
    ldr q22, [x1, #5120]
    add v28.2d, v28.2d, v23.2d
    fmov d23, x28
    mov v23.d[1], x29
    sub v27.2d, v27.2d, v23.2d
    ldr q23, [x1, #5680]
    str q30, [x0, #1024]
    ldr q30, [x1, #5968]
    add v31.2d, v31.2d, v18.2d
    ldr q18, [x1, #6528]
    str q20, [x0, #1312]
    ldr q20, [x1, #6816]
    sub v24.2d, v31.2d, v24.2d
    sub v31.2d, v31.2d, v22.2d
    fmov d22, x26
    mov v22.d[1], x27
    sub v29.2d, v29.2d, v22.2d
    add v22.2d, v25.2d, v21.2d
    add v21.2d, v21.2d, v28.2d
    add v28.2d, v26.2d, v28.2d
    str q27, [x0, #2768]
    ldr q27, [x1, #912]
    ldp x28, x29, [x3, #-304]
    add v26.2d, v31.2d, v26.2d
    sub v21.2d, v21.2d, v23.2d
    ldr q23, [x1, #1472]
    ldp x26, x27, [x3, #400]
    add x26, x26, x28
    add v30.2d, v30.2d, v18.2d
    ldr q18, [x1, #1760]
    str q29, [x0, #2912]
    add v29.2d, v19.2d, v21.2d
    add x27, x27, x29
    sub v28.2d, v28.2d, v20.2d
    ldr q20, [x1, #2320]
    str q22, [x0, #480]
    ldr q22, [x1, #2608]
    smsubl x28, w12, w23, x26
    add v25.2d, v25.2d, v21.2d
    add v21.2d, v24.2d, v28.2d
    add v31.2d, v31.2d, v28.2d
    ldr q28, [x1, #624]
    smsubl x29, w13, w23, x27
    add v25.2d, v25.2d, v24.2d
    ldr q24, [x1, #3168]
    add v31.2d, v31.2d, v19.2d
    ldr q19, [x1, #3456]
    sub v25.2d, v25.2d, v30.2d
    smsubl x28, w11, w24, x28
    str q26, [x0, #1920]
    ldr q26, [x1, #4016]
    sub v31.2d, v31.2d, v30.2d
    ldr q30, [x1, #4304]
    add v27.2d, v27.2d, v23.2d
    ldr q23, [x1, #4864]
    str q29, [x0, #768]
    ldr q29, [x1, #5152]
    smsubl x29, w12, w24, x29
    ldp w23, w24, [x1, #-24]
    sub v20.2d, v27.2d, v20.2d
    smsubl x28, w14, w23, x28
    sub v27.2d, v27.2d, v22.2d
    smlal v25.2d, v0.2s, v15.2s
    smsubl x29, w15, w23, x29
    add v22.2d, v20.2d, v28.2d
    add v18.2d, v18.2d, v24.2d
    ldr q24, [x1, #5712]
    str q21, [x0, #1632]
    smsubl x28, w13, w24, x28
    ldr q21, [x1, #6000]
    smsubl x29, w14, w24, x29
    smlal2 v25.2d, v0.4s, v14.4s
    add v28.2d, v28.2d, v18.2d
    smlal v25.2d, v1.2s, v14.2s
    add v19.2d, v19.2d, v26.2d
    ldr q26, [x1, #6560]
    ldp w23, w24, [x1, #-40]
    smlal2 v25.2d, v1.4s, v13.4s
    smsubl x28, w16, w23, x28
    add v18.2d, v30.2d, v18.2d
    smlal v25.2d, v2.2s, v13.2s
    smsubl x29, w17, w23, x29
    sub v23.2d, v19.2d, v23.2d
    smlal2 v25.2d, v2.4s, v12.4s
    smsubl x28, w15, w24, x28
    sub v19.2d, v19.2d, v29.2d
    ldr q29, [x1, #6848]
    add v30.2d, v19.2d, v30.2d
    smsubl x29, w16, w24, x29
    smlal v25.2d, v3.2s, v12.2s
    str q22, [x0, #512]
    smlal2 v25.2d, v3.4s, v11.4s
    sub v22.2d, v28.2d, v24.2d
    ldp w23, w24, [x1, #-56]
    smsubl x28, w19, w23, x28
    add v28.2d, v27.2d, v22.2d
    ldr q24, [x1, #1008]
    smlal v25.2d, v4.2s, v11.2s
    smsubl x29, w20, w23, x29
    add v21.2d, v21.2d, v26.2d
    ldr q26, [x1, #1152]
    smlal2 v25.2d, v4.4s, v10.4s
    smlal v25.2d, v5.2s, v10.2s
    smsubl x28, w17, w24, x28
    smlal2 v25.2d, v5.4s, v9.4s
    sub v18.2d, v18.2d, v29.2d
    ldr q29, [x1, #1856]
    smsubl x29, w19, w24, x29
    smlal v25.2d, v6.2s, v9.2s
    add v20.2d, v20.2d, v22.2d
    ldr q22, [x1, #2000]
    smlal2 v31.2d, v6.4s, v17.4s
    ldp w23, w24, [x1, #-72]
    add v19.2d, v19.2d, v18.2d
    add v18.2d, v23.2d, v18.2d
    str q30, [x0, #1952]
    ldr q30, [x1, #2704]
    add v20.2d, v20.2d, v23.2d
    ldr q23, [x1, #2848]
    smlal v31.2d, v7.2s, v17.2s
    smsubl x28, w21, w23, x28
    smlal2 v31.2d, v7.4s, v16.4s
    add v19.2d, v19.2d, v27.2d
    ldr q27, [x1, #3552]
    sub v20.2d, v20.2d, v21.2d
    str q28, [x0, #800]
    ldr q28, [x1, #3696]
    sub v19.2d, v19.2d, v21.2d
    ldr q21, [x1, #4400]
    smsubl x29, w22, w23, x29
    smlal v31.2d, v8.2s, v16.2s
    smsubl x28, w20, w24, x28
    add v26.2d, v26.2d, v29.2d
    ldr q29, [x1, #4544]
    smsubl x29, w21, w24, x29
    smlal2 v31.2d, v8.4s, v15.4s
    sub v30.2d, v26.2d, v30.2d
    ldp w23, w24, [x1, #-88]
    smsubl x26, w4, w23, x26
    sub v26.2d, v26.2d, v23.2d
    ldr q23, [x1, #5248]
    str q18, [x0, #1664]
    ldr q18, [x1, #5392]
    smsubl x27, w5, w23, x27
    smlal v20.2d, v0.2s, v16.2s
    add v22.2d, v22.2d, v27.2d
    add v27.2d, v30.2d, v24.2d
    smsubl x28, w22, w24, x28
    str q25, [x0, #1056]
    ldr q25, [x1, #6096]
    add v24.2d, v24.2d, v22.2d
    smlal2 v20.2d, v0.4s, v15.4s
    smsubl x27, w4, w24, x27
    str q31, [x0, #1344]
    ldr q31, [x1, #7088]
    smlal v20.2d, v1.2s, v15.2s
    add v28.2d, v28.2d, v21.2d
    smlal2 v20.2d, v1.4s, v14.4s
    ldp w23, w24, [x1, #-104]
    add v21.2d, v29.2d, v22.2d
    smsubl x26, w6, w23, x26
    smlal v20.2d, v2.2s, v14.2s
    sub v22.2d, v28.2d, v23.2d
    smlal2 v20.2d, v2.4s, v13.4s
    smsubl x27, w7, w23, x27
    sub v28.2d, v28.2d, v18.2d
    smsubl x26, w5, w24, x26
    add v29.2d, v28.2d, v29.2d
    smlal v20.2d, v3.2s, v13.2s
    sub v23.2d, v24.2d, v25.2d
    smlal2 v20.2d, v3.4s, v12.4s
    smsubl x27, w6, w24, x27
    add v18.2d, v26.2d, v23.2d
    ldr q24, [x1, #1792]
    str q27, [x0, #2496]
    smlal v20.2d, v4.2s, v12.2s
    ldp w23, w24, [x1, #-120]
    sub v25.2d, v21.2d, v31.2d
    ldr q27, [x1, #1504]
    smlal2 v20.2d, v4.4s, v11.4s
    smsubl x26, w8, w23, x26
    add v21.2d, v22.2d, v25.2d
    smlal v20.2d, v5.2s, v11.2s
    smsubl x27, w9, w23, x27
    add v31.2d, v30.2d, v23.2d
    smlal2 v20.2d, v5.4s, v10.4s
    ldr q30, [x1, #944]
    smsubl x26, w7, w24, x26
    add v23.2d, v28.2d, v25.2d
    smlal v20.2d, v6.2s, v10.2s
    add v28.2d, v31.2d, v22.2d
    ldr q25, [x1, #3488]
    smsubl x27, w8, w24, x27
    add v31.2d, v23.2d, v26.2d
    smlal2 v20.2d, v6.4s, v9.4s
    ldr q22, [x1, #2352]
    ldr q23, [x1, #2640]
    str q29, [x0, #3216]
    smlal v20.2d, v7.2s, v9.2s
    ldp w23, w24, [x1, #-136]
    ldr q26, [x1, #4048]
    ldr q29, [x1, #4336]
    smsubl x26, w10, w23, x26
    str q18, [x0, #2640]
    ldr q18, [x1, #656]
    smlal2 v19.2d, v7.4s, v17.4s
    smlal v19.2d, v8.2s, v17.2s
    add v30.2d, v30.2d, v27.2d
    ldr q27, [x1, #3200]
    smsubl x27, w11, w23, x27
    smlal2 v19.2d, v8.4s, v16.4s
    smsubl x26, w9, w24, x26
    sub v22.2d, v30.2d, v22.2d
    smsubl x27, w10, w24, x27
    sub v30.2d, v30.2d, v23.2d
    ldr q23, [x1, #4896]
    str q21, [x0, #3072]
    ldr q21, [x1, #5184]
    add v24.2d, v24.2d, v27.2d
    fmov d27, x28
    mov v27.d[1], x29
    sub v31.2d, v31.2d, v27.2d
    ldr q27, [x1, #5744]
    str q20, [x0, #1088]
    ldr q20, [x1, #6032]
    add v25.2d, v25.2d, v26.2d
    ldr q26, [x1, #6592]
    str q19, [x0, #1376]
    ldr q19, [x1, #6880]
    sub v23.2d, v25.2d, v23.2d
    sub v25.2d, v25.2d, v21.2d
    fmov d21, x26
    mov v21.d[1], x27
    str q31, [x0, #2928]
    add v31.2d, v22.2d, v18.2d
    add v18.2d, v18.2d, v24.2d
    add v24.2d, v29.2d, v24.2d
    add v29.2d, v25.2d, v29.2d
    sub v28.2d, v28.2d, v21.2d
    ldr q21, [x1, #704]
    ldp x28, x29, [x3, #-288]
    sub v18.2d, v18.2d, v27.2d
    ldr q27, [x1, #1264]
    str q31, [x0, #544]
    ldr q31, [x1, #1552]
    ldp x26, x27, [x3, #416]
    add v20.2d, v20.2d, v26.2d
    add v26.2d, v30.2d, v18.2d
    add x26, x26, x28
    sub v24.2d, v24.2d, v19.2d
    ldr q19, [x1, #2112]
    add x27, x27, x29
    str q28, [x0, #2784]
    ldr q28, [x1, #2400]
    add v22.2d, v22.2d, v18.2d
    add v18.2d, v23.2d, v24.2d
    smsubl x28, w12, w23, x26
    add v25.2d, v25.2d, v24.2d
    ldr q24, [x1, #416]
    add v22.2d, v22.2d, v23.2d
    ldr q23, [x1, #2960]
    smsubl x29, w13, w23, x27
    add v25.2d, v25.2d, v30.2d
    ldr q30, [x1, #3248]
    sub v22.2d, v22.2d, v20.2d
    str q29, [x0, #1984]
    ldr q29, [x1, #3808]
    sub v25.2d, v25.2d, v20.2d
    ldr q20, [x1, #4096]
    smsubl x28, w11, w24, x28
    add v21.2d, v21.2d, v27.2d
    ldr q27, [x1, #4656]
    str q26, [x0, #832]
    smsubl x29, w12, w24, x29
    sub v19.2d, v21.2d, v19.2d
    ldp w23, w24, [x1, #-120]
    sub v26.2d, v21.2d, v28.2d
    ldr q21, [x1, #4944]
    smsubl x28, w10, w23, x28
    smsubl x29, w11, w23, x29
    smlal v22.2d, v0.2s, v17.2s
    add v28.2d, v19.2d, v24.2d
    str q18, [x0, #1696]
    ldr q18, [x1, #5504]
    smsubl x28, w9, w24, x28
    smsubl x29, w10, w24, x29
    add v31.2d, v31.2d, v23.2d
    smlal2 v22.2d, v0.4s, v16.4s
    ext v0.16b, v0.16b, v0.16b, #8
    add v23.2d, v24.2d, v31.2d
    ldr q24, [x1, #5792]
    smlal v22.2d, v1.2s, v16.2s
    ldp w23, w24, [x1, #-104]
    smlal2 v22.2d, v1.4s, v15.4s
    ext v1.16b, v1.16b, v1.16b, #8
    smsubl x28, w8, w23, x28
    add v30.2d, v30.2d, v29.2d
    ldr q29, [x1, #6352]
    add v31.2d, v20.2d, v31.2d
    smlal v22.2d, v2.2s, v15.2s
    smsubl x29, w9, w23, x29
    smlal2 v22.2d, v2.4s, v14.4s
    ext v2.16b, v2.16b, v2.16b, #8
    smsubl x28, w7, w24, x28
    sub v27.2d, v30.2d, v27.2d
    str q28, [x0, #304]
    ldr q28, [x1, #6640]
    sub v30.2d, v30.2d, v21.2d
    add v21.2d, v30.2d, v20.2d
    smsubl x29, w8, w24, x29
    smlal v22.2d, v3.2s, v14.2s
    smlal2 v22.2d, v3.4s, v13.4s
    ext v3.16b, v3.16b, v3.16b, #8
    sub v20.2d, v23.2d, v18.2d
    ldp w23, w24, [x1, #-88]
    smlal v22.2d, v4.2s, v13.2s
    add v23.2d, v26.2d, v20.2d
    smsubl x28, w6, w23, x28
    ldr q18, [x1, #1024]
    smlal2 v22.2d, v4.4s, v12.4s
    ext v4.16b, v4.16b, v4.16b, #8
    smsubl x29, w7, w23, x29
    smlal v22.2d, v5.2s, v12.2s
    smsubl x28, w5, w24, x28
    add v24.2d, v24.2d, v29.2d
    ldr q29, [x1, #1168]
    smsubl x29, w6, w24, x29
    smlal2 v22.2d, v5.4s, v11.4s
    ext v5.16b, v5.16b, v5.16b, #8
    sub v28.2d, v31.2d, v28.2d
    ldr q31, [x1, #1872]
    smlal v22.2d, v6.2s, v11.2s
    ldp w23, w24, [x1, #-72]
    smlal2 v22.2d, v6.4s, v10.4s
    ext v6.16b, v6.16b, v6.16b, #8
    add v19.2d, v19.2d, v20.2d
    ldr q20, [x1, #2016]
    str q21, [x0, #1744]
    add v21.2d, v27.2d, v28.2d
    smsubl x28, w4, w23, x28
    add v30.2d, v30.2d, v28.2d
    ldr q28, [x1, #2720]
    smlal v22.2d, v7.2s, v10.2s
    add v19.2d, v19.2d, v27.2d
    ldr q27, [x1, #2864]
    smsubl x29, w5, w23, x29
    smlal2 v22.2d, v7.4s, v9.4s
    ext v7.16b, v7.16b, v7.16b, #8
    add v30.2d, v30.2d, v26.2d
    ldr q26, [x1, #3568]
    str q23, [x0, #592]
    ldr q23, [x1, #3712]
    smsubl x26, w22, w24, x26
    sub v19.2d, v19.2d, v24.2d
    sub v24.2d, v30.2d, v24.2d
    ldr q30, [x1, #4416]
    smlal v22.2d, v8.2s, v9.2s
    smsubl x29, w4, w24, x29
    ldp w23, w24, [x1, #-56]
    add v29.2d, v29.2d, v31.2d
    ldr q31, [x1, #4560]
    smlal2 v25.2d, v8.4s, v17.4s
    ext v8.16b, v8.16b, v8.16b, #8
    sub v28.2d, v29.2d, v28.2d
    smsubl x26, w21, w23, x26
    str q21, [x0, #1456]
    ldr q21, [x1, #5264]
    smsubl x27, w22, w23, x27
    sub v29.2d, v29.2d, v27.2d
    ldr q27, [x1, #5408]
    smsubl x26, w20, w24, x26
    smlal2 v19.2d, v0.4s, v9.4s
    add v20.2d, v20.2d, v26.2d
    add v26.2d, v28.2d, v18.2d
    smsubl x27, w21, w24, x27
    str q22, [x0, #1120]
    ldr q22, [x1, #6112]
    smlal v19.2d, v0.2s, v9.2s
    add v18.2d, v18.2d, v20.2d
    ldp w23, w24, [x1, #-40]
    str q25, [x0, #1408]
    ldr q25, [x1, #7104]
    smlal2 v24.2d, v1.4s, v17.4s
    add v23.2d, v23.2d, v30.2d
    smlal v24.2d, v1.2s, v17.2s
    smsubl x26, w19, w23, x26
    add v30.2d, v31.2d, v20.2d
    smlal2 v24.2d, v2.4s, v16.4s
    smsubl x27, w20, w23, x27
    sub v21.2d, v23.2d, v21.2d
    sub v20.2d, v23.2d, v27.2d
    smsubl x26, w17, w24, x26
    smlal v24.2d, v2.2s, v16.2s
    add v23.2d, v20.2d, v31.2d
    smlal2 v24.2d, v3.4s, v15.4s
    smsubl x27, w19, w24, x27
    sub v27.2d, v18.2d, v22.2d
    smlal v24.2d, v3.2s, v15.2s
    add v31.2d, v29.2d, v27.2d
    str q26, [x0, #2512]
    ldp w23, w24, [x1, #-24]
    ldr q18, [x1, #1584]
    smsubl x26, w16, w23, x26
    ldr q22, [x1, #1296]
    smlal2 v24.2d, v4.4s, v14.4s
    smlal v24.2d, v4.2s, v14.2s
    sub v26.2d, v30.2d, v25.2d
    smsubl x27, w17, w23, x27
    smlal2 v24.2d, v5.4s, v13.4s
    add v25.2d, v21.2d, v26.2d
    smsubl x26, w15, w24, x26
    add v30.2d, v28.2d, v27.2d
    add v28.2d, v20.2d, v26.2d
    smlal v24.2d, v5.2s, v13.2s
    add v27.2d, v30.2d, v21.2d
    smlal2 v24.2d, v6.4s, v12.4s
    smsubl x27, w16, w24, x27
    add v28.2d, v28.2d, v29.2d
    ldr q20, [x1, #2144]
    smlal v24.2d, v6.2s, v12.2s
    ldr q26, [x1, #736]
    ldr q30, [x1, #3280]
    str q23, [x0, #3232]
    ldp w23, w24, [x1, #-8]
    smlal2 v24.2d, v7.4s, v11.4s
    ldr q21, [x1, #2432]
    ldr q29, [x1, #3840]
    smsubl x26, w14, w23, x26
    ldr q23, [x1, #4128]
    str q31, [x0, #2656]
    ldr q31, [x1, #448]
    smlal v24.2d, v7.2s, v11.2s
    smsubl x27, w15, w23, x27
    smlal2 v24.2d, v8.4s, v10.4s
    smsubl x26, w13, w24, x26
    add v22.2d, v26.2d, v22.2d
    ldr q26, [x1, #2992]
    smlal v24.2d, v8.2s, v10.2s
    smsubl x27, w14, w24, x27
    sub v20.2d, v22.2d, v20.2d
    sub v22.2d, v22.2d, v21.2d
    ldr q21, [x1, #4688]
    add v18.2d, v18.2d, v26.2d
    ldr q26, [x1, #4976]
    str q25, [x0, #3088]
    fmov d25, x28
    mov v25.d[1], x29
    sub v27.2d, v27.2d, v25.2d
    ldr q25, [x1, #5536]
    str q19, [x0, #880]
    ldr q19, [x1, #5824]
    add v30.2d, v30.2d, v29.2d
    ldr q29, [x1, #6384]
    str q24, [x0, #1168]
    ldr q24, [x1, #6672]
    sub v21.2d, v30.2d, v21.2d
    sub v30.2d, v30.2d, v26.2d
    fmov d26, x26
    mov v26.d[1], x27
    sub v28.2d, v28.2d, v26.2d
    add v26.2d, v20.2d, v31.2d
    add v31.2d, v31.2d, v18.2d
    add v18.2d, v23.2d, v18.2d
    str q27, [x0, #2800]
    ldr q27, [x1, #768]
    ldp x28, x29, [x3, #-272]
    add v23.2d, v30.2d, v23.2d
    sub v31.2d, v31.2d, v25.2d
    ldr q25, [x1, #1328]
    ldp x26, x27, [x3, #432]
    add x26, x26, x28
    add v19.2d, v19.2d, v29.2d
    ldr q29, [x1, #1616]
    str q28, [x0, #2944]
    add v28.2d, v22.2d, v31.2d
    add x27, x27, x29
    sub v18.2d, v18.2d, v24.2d
    ldr q24, [x1, #2176]
    str q26, [x0, #336]
    ldr q26, [x1, #2464]
    smsubl x28, w16, w23, x26
    add v31.2d, v20.2d, v31.2d
    add v20.2d, v21.2d, v18.2d
    add v30.2d, v30.2d, v18.2d
    ldr q18, [x1, #480]
    smsubl x29, w17, w23, x27
    add v31.2d, v31.2d, v21.2d
    ldr q21, [x1, #3024]
    add v30.2d, v30.2d, v22.2d
    ldr q22, [x1, #3312]
    sub v31.2d, v31.2d, v19.2d
    smsubl x28, w15, w24, x28
    str q23, [x0, #1776]
    ldr q23, [x1, #3872]
    sub v30.2d, v30.2d, v19.2d
    ldr q19, [x1, #4160]
    add v27.2d, v27.2d, v25.2d
    ldr q25, [x1, #4720]
    str q28, [x0, #624]
    ldr q28, [x1, #5008]
    smsubl x29, w16, w24, x29
    ldp w23, w24, [x1, #-24]
    sub v24.2d, v27.2d, v24.2d
    smsubl x28, w19, w23, x28
    sub v27.2d, v27.2d, v26.2d
    smlal2 v31.2d, v0.4s, v10.4s
    smsubl x29, w20, w23, x29
    add v26.2d, v24.2d, v18.2d
    add v29.2d, v29.2d, v21.2d
    ldr q21, [x1, #5568]
    str q20, [x0, #1488]
    smsubl x28, w17, w24, x28
    ldr q20, [x1, #5856]
    smsubl x29, w19, w24, x29
    smlal v31.2d, v0.2s, v10.2s
    add v18.2d, v18.2d, v29.2d
    smlal2 v31.2d, v1.4s, v9.4s
    add v22.2d, v22.2d, v23.2d
    ldr q23, [x1, #6416]
    ldp w23, w24, [x1, #-40]
    smlal v31.2d, v1.2s, v9.2s
    smsubl x28, w21, w23, x28
    add v29.2d, v19.2d, v29.2d
    smlal2 v30.2d, v2.4s, v17.4s
    smsubl x29, w22, w23, x29
    sub v25.2d, v22.2d, v25.2d
    smlal v30.2d, v2.2s, v17.2s
    smsubl x28, w20, w24, x28
    sub v22.2d, v22.2d, v28.2d
    ldr q28, [x1, #6704]
    add v19.2d, v22.2d, v19.2d
    smsubl x29, w21, w24, x29
    smlal2 v30.2d, v3.4s, v16.4s
    str q26, [x0, #368]
    smlal v30.2d, v3.2s, v16.2s
    sub v26.2d, v18.2d, v21.2d
    ldp w23, w24, [x1, #-56]
    smsubl x26, w4, w23, x26
    add v18.2d, v27.2d, v26.2d
    ldr q21, [x1, #1040]
    smlal2 v30.2d, v4.4s, v15.4s
    smsubl x27, w5, w23, x27
    add v20.2d, v20.2d, v23.2d
    ldr q23, [x1, #1184]
    smlal v30.2d, v4.2s, v15.2s
    smlal2 v30.2d, v5.4s, v14.4s
    smsubl x28, w22, w24, x28
    smlal v30.2d, v5.2s, v14.2s
    sub v29.2d, v29.2d, v28.2d
    ldr q28, [x1, #1888]
    smsubl x27, w4, w24, x27
    smlal2 v30.2d, v6.4s, v13.4s
    add v24.2d, v24.2d, v26.2d
    ldr q26, [x1, #2032]
    smlal v30.2d, v6.2s, v13.2s
    ldp w23, w24, [x1, #-72]
    add v22.2d, v22.2d, v29.2d
    add v29.2d, v25.2d, v29.2d
    str q19, [x0, #1808]
    ldr q19, [x1, #2736]
    add v24.2d, v24.2d, v25.2d
    ldr q25, [x1, #2880]
    smlal2 v30.2d, v7.4s, v12.4s
    smsubl x26, w6, w23, x26
    smlal v30.2d, v7.2s, v12.2s
    add v22.2d, v22.2d, v27.2d
    ldr q27, [x1, #3584]
    sub v24.2d, v24.2d, v20.2d
    str q18, [x0, #656]
    ldr q18, [x1, #3728]
    sub v22.2d, v22.2d, v20.2d
    ldr q20, [x1, #4432]
    smsubl x27, w7, w23, x27
    smlal2 v30.2d, v8.4s, v11.4s
    smsubl x26, w5, w24, x26
    add v23.2d, v23.2d, v28.2d
    ldr q28, [x1, #4576]
    smsubl x27, w6, w24, x27
    smlal v30.2d, v8.2s, v11.2s
    sub v19.2d, v23.2d, v19.2d
    ldp w23, w24, [x1, #-88]
    smsubl x26, w8, w23, x26
    sub v23.2d, v23.2d, v25.2d
    ldr q25, [x1, #5280]
    str q29, [x0, #1520]
    ldr q29, [x1, #5424]
    smsubl x27, w9, w23, x27
    smlal2 v24.2d, v0.4s, v11.4s
    add v26.2d, v26.2d, v27.2d
    add v27.2d, v19.2d, v21.2d
    smsubl x26, w7, w24, x26
    str q31, [x0, #912]
    ldr q31, [x1, #6128]
    add v21.2d, v21.2d, v26.2d
    smlal v24.2d, v0.2s, v11.2s
    smsubl x27, w8, w24, x27
    str q30, [x0, #1200]
    ldr q30, [x1, #7120]
    smlal2 v24.2d, v1.4s, v10.4s
    add v18.2d, v18.2d, v20.2d
    smlal v24.2d, v1.2s, v10.2s
    ldp w23, w24, [x1, #-104]
    add v20.2d, v28.2d, v26.2d
    smsubl x26, w10, w23, x26
    smlal2 v24.2d, v2.4s, v9.4s
    sub v26.2d, v18.2d, v25.2d
    smlal v24.2d, v2.2s, v9.2s
    smsubl x27, w11, w23, x27
    sub v25.2d, v18.2d, v29.2d
    smsubl x26, w9, w24, x26
    add v29.2d, v25.2d, v28.2d
    smlal2 v22.2d, v3.4s, v17.4s
    sub v28.2d, v21.2d, v31.2d
    smlal v22.2d, v3.2s, v17.2s
    smsubl x27, w10, w24, x27
    add v18.2d, v23.2d, v28.2d
    ldr q21, [x1, #1648]
    str q27, [x0, #2528]
    smlal2 v22.2d, v4.4s, v16.4s
    ldp w23, w24, [x1, #-120]
    sub v31.2d, v20.2d, v30.2d
    ldr q27, [x1, #1360]
    smlal v22.2d, v4.2s, v16.2s
    smsubl x26, w12, w23, x26
    add v20.2d, v26.2d, v31.2d
    smlal2 v22.2d, v5.4s, v15.4s
    smsubl x27, w13, w23, x27
    add v30.2d, v19.2d, v28.2d
    smlal v22.2d, v5.2s, v15.2s
    ldr q19, [x1, #800]
    smsubl x26, w11, w24, x26
    add v28.2d, v25.2d, v31.2d
    smlal2 v22.2d, v6.4s, v14.4s
    add v26.2d, v30.2d, v26.2d
    ldr q25, [x1, #3344]
    smsubl x27, w12, w24, x27
    add v31.2d, v28.2d, v23.2d
    smlal v22.2d, v6.2s, v14.2s
    ldr q28, [x1, #2208]
    ldr q30, [x1, #2496]
    str q29, [x0, #3248]
    smlal2 v22.2d, v7.4s, v13.4s
    ldp w23, w24, [x1, #-136]
    ldr q23, [x1, #3904]
    ldr q29, [x1, #4192]
    smsubl x26, w14, w23, x26
    str q18, [x0, #2672]
    ldr q18, [x1, #512]
    smlal v22.2d, v7.2s, v13.2s
    smlal2 v22.2d, v8.4s, v12.4s
    add v19.2d, v19.2d, v27.2d
    ldr q27, [x1, #3056]
    smsubl x27, w15, w23, x27
    smlal v22.2d, v8.2s, v12.2s
    smsubl x26, w13, w24, x26
    sub v28.2d, v19.2d, v28.2d
    smsubl x27, w14, w24, x27
    sub v19.2d, v19.2d, v30.2d
    ldr q30, [x1, #4752]
    str q20, [x0, #3104]
    ldr q20, [x1, #5040]
    add v21.2d, v21.2d, v27.2d
    fmov d27, x28
    mov v27.d[1], x29
    sub v31.2d, v31.2d, v27.2d
    ldr q27, [x1, #5600]
    str q24, [x0, #944]
    ldr q24, [x1, #5888]
    add v23.2d, v25.2d, v23.2d
    ldr q25, [x1, #6448]
    str q22, [x0, #1232]
    ldr q22, [x1, #6736]
    sub v30.2d, v23.2d, v30.2d
    sub v23.2d, v23.2d, v20.2d
    fmov d20, x26
    mov v20.d[1], x27
    str q31, [x0, #2960]
    add v31.2d, v28.2d, v18.2d
    add v18.2d, v18.2d, v21.2d
    add v21.2d, v29.2d, v21.2d
    add v29.2d, v23.2d, v29.2d
    sub v26.2d, v26.2d, v20.2d
    ldr q20, [x1, #832]
    ldp x28, x29, [x3, #-256]
    sub v18.2d, v18.2d, v27.2d
    ldr q27, [x1, #1392]
    str q31, [x0, #400]
    ldr q31, [x1, #1680]
    ldp x26, x27, [x3, #448]
    add v24.2d, v24.2d, v25.2d
    add v25.2d, v19.2d, v18.2d
    add x26, x26, x28
    add x27, x27, x29
    sub v22.2d, v21.2d, v22.2d
    ldr q21, [x1, #2240]
    str q26, [x0, #2816]
    ldr q26, [x1, #2528]
    smsubl x28, w16, w23, x26
    add v28.2d, v28.2d, v18.2d
    add v18.2d, v30.2d, v22.2d
    add v23.2d, v23.2d, v22.2d
    ldr q22, [x1, #544]
    smsubl x29, w17, w23, x27
    add v28.2d, v28.2d, v30.2d
    ldr q30, [x1, #3088]
    add v23.2d, v23.2d, v19.2d
    ldr q19, [x1, #3376]
    sub v28.2d, v28.2d, v24.2d
    smsubl x28, w15, w24, x28
    str q29, [x0, #1840]
    ldr q29, [x1, #3936]
    sub v23.2d, v23.2d, v24.2d
    ldr q24, [x1, #4224]
    add v20.2d, v20.2d, v27.2d
    ldr q27, [x1, #4784]
    str q25, [x0, #688]
    ldr q25, [x1, #5072]
    smsubl x29, w16, w24, x29
    ldp w23, w24, [x1, #-120]
    sub v21.2d, v20.2d, v21.2d
    smsubl x28, w14, w23, x28
    sub v20.2d, v20.2d, v26.2d
    smlal2 v28.2d, v0.4s, v12.4s
    smsubl x29, w15, w23, x29
    add v26.2d, v21.2d, v22.2d
    add v31.2d, v31.2d, v30.2d
    ldr q30, [x1, #5632]
    str q18, [x0, #1552]
    smsubl x28, w13, w24, x28
    ldr q18, [x1, #5920]
    smsubl x29, w14, w24, x29
    smlal v28.2d, v0.2s, v12.2s
    add v22.2d, v22.2d, v31.2d
    smlal2 v28.2d, v1.4s, v11.4s
    add v19.2d, v19.2d, v29.2d
    ldr q29, [x1, #6480]
    ldp w23, w24, [x1, #-104]
    smlal v28.2d, v1.2s, v11.2s
    smsubl x28, w12, w23, x28
    add v31.2d, v24.2d, v31.2d
    smlal2 v28.2d, v2.4s, v10.4s
    smsubl x29, w13, w23, x29
    sub v27.2d, v19.2d, v27.2d
    smlal v28.2d, v2.2s, v10.2s
    smsubl x28, w11, w24, x28
    sub v19.2d, v19.2d, v25.2d
    ldr q25, [x1, #6768]
    add v24.2d, v19.2d, v24.2d
    smsubl x29, w12, w24, x29
    smlal2 v28.2d, v3.4s, v9.4s
    str q26, [x0, #432]
    smlal v28.2d, v3.2s, v9.2s
    sub v26.2d, v22.2d, v30.2d
    ldp w23, w24, [x1, #-88]
    smsubl x28, w10, w23, x28
    add v22.2d, v20.2d, v26.2d
    ldr q30, [x1, #1056]
    smlal2 v23.2d, v4.4s, v17.4s
    smsubl x29, w11, w23, x29
    add v18.2d, v18.2d, v29.2d
    ldr q29, [x1, #1200]
    smlal v23.2d, v4.2s, v17.2s
    smlal2 v23.2d, v5.4s, v16.4s
    smsubl x28, w9, w24, x28
    smlal v23.2d, v5.2s, v16.2s
    sub v31.2d, v31.2d, v25.2d
    ldr q25, [x1, #1904]
    smsubl x29, w10, w24, x29
    smlal2 v23.2d, v6.4s, v15.4s
    add v21.2d, v21.2d, v26.2d
    ldr q26, [x1, #2048]
    smlal v23.2d, v6.2s, v15.2s
    ldp w23, w24, [x1, #-72]
    add v19.2d, v19.2d, v31.2d
    add v31.2d, v27.2d, v31.2d
    str q24, [x0, #1872]
    ldr q24, [x1, #2752]
    add v21.2d, v21.2d, v27.2d
    ldr q27, [x1, #2896]
    smlal2 v23.2d, v7.4s, v14.4s
    smsubl x28, w8, w23, x28
    smlal v23.2d, v7.2s, v14.2s
    add v19.2d, v19.2d, v20.2d
    ldr q20, [x1, #3600]
    sub v21.2d, v21.2d, v18.2d
    str q22, [x0, #720]
    ldr q22, [x1, #3744]
    sub v18.2d, v19.2d, v18.2d
    ldr q19, [x1, #4448]
    smsubl x29, w9, w23, x29
    smlal2 v23.2d, v8.4s, v13.4s
    smsubl x28, w7, w24, x28
    add v29.2d, v29.2d, v25.2d
    ldr q25, [x1, #4592]
    smsubl x29, w8, w24, x29
    smlal v23.2d, v8.2s, v13.2s
    sub v24.2d, v29.2d, v24.2d
    ldp w23, w24, [x1, #-56]
    smsubl x28, w6, w23, x28
    sub v29.2d, v29.2d, v27.2d
    ldr q27, [x1, #5296]
    str q31, [x0, #1584]
    ldr q31, [x1, #5440]
    smsubl x29, w7, w23, x29
    smlal2 v21.2d, v0.4s, v13.4s
    add v26.2d, v26.2d, v20.2d
    add v20.2d, v24.2d, v30.2d
    smsubl x28, w5, w24, x28
    str q28, [x0, #976]
    ldr q28, [x1, #6144]
    add v30.2d, v30.2d, v26.2d
    smlal v21.2d, v0.2s, v13.2s
    smsubl x29, w6, w24, x29
    str q23, [x0, #1264]
    ldr q23, [x1, #7136]
    smlal2 v21.2d, v1.4s, v12.4s
    add v22.2d, v22.2d, v19.2d
    smlal v21.2d, v1.2s, v12.2s
    ldp w23, w24, [x1, #-40]
    add v19.2d, v25.2d, v26.2d
    smsubl x28, w4, w23, x28
    smlal2 v21.2d, v2.4s, v11.4s
    sub v26.2d, v22.2d, v27.2d
    smlal v21.2d, v2.2s, v11.2s
    smsubl x29, w5, w23, x29
    sub v27.2d, v22.2d, v31.2d
    smsubl x26, w22, w24, x26
    add v22.2d, v27.2d, v25.2d
    smlal2 v21.2d, v3.4s, v10.4s
    sub v31.2d, v30.2d, v28.2d
    smlal v21.2d, v3.2s, v10.2s
    smsubl x29, w4, w24, x29
    add v25.2d, v29.2d, v31.2d
    ldr q30, [x1, #1712]
    str q20, [x0, #2544]
    smlal2 v21.2d, v4.4s, v9.4s
    ldp w23, w24, [x1, #-24]
    sub v19.2d, v19.2d, v23.2d
    ldr q23, [x1, #1424]
    smlal v21.2d, v4.2s, v9.2s
    smsubl x26, w21, w23, x26
    add v28.2d, v26.2d, v19.2d
    smlal2 v18.2d, v5.4s, v17.4s
    smsubl x27, w22, w23, x27
    add v20.2d, v24.2d, v31.2d
    smlal v18.2d, v5.2s, v17.2s
    smsubl x26, w20, w24, x26
    add v24.2d, v27.2d, v19.2d
    add v31.2d, v20.2d, v26.2d
    smlal2 v18.2d, v6.4s, v16.4s
    ldr q27, [x1, #2272]
    smsubl x27, w21, w24, x27
    add v24.2d, v24.2d, v29.2d
    ldr q19, [x1, #2560]
    smlal v18.2d, v6.2s, v16.2s
    str q22, [x0, #3264]
    ldp w23, w24, [x1, #-8]
    smlal2 v18.2d, v7.4s, v15.4s
    ldr q20, [x1, #864]
    ldr q26, [x1, #3408]
    ldr q29, [x1, #3968]
    ldr q22, [x1, #4256]
    str q25, [x0, #2688]
    smsubl x26, w19, w23, x26
    ldr q25, [x1, #576]
    smlal v18.2d, v7.2s, v15.2s
    smsubl x27, w20, w23, x27
    smsubl x26, w17, w24, x26
    smlal2 v18.2d, v8.4s, v14.4s
    smlal v18.2d, v8.2s, v14.2s
    add v20.2d, v20.2d, v23.2d
    ldr q23, [x1, #3120]
    smsubl x27, w19, w24, x27
    sub v27.2d, v20.2d, v27.2d
    sub v20.2d, v20.2d, v19.2d
    ldr q19, [x1, #4816]
    str q28, [x0, #3120]
    ldr q28, [x1, #5104]
    add v30.2d, v30.2d, v23.2d
    fmov d23, x28
    mov v23.d[1], x29
    sub v31.2d, v31.2d, v23.2d
    ldr q23, [x1, #5664]
    str q21, [x0, #1008]
    ldr q21, [x1, #5952]
    add v26.2d, v26.2d, v29.2d
    ldr q29, [x1, #6512]
    str q18, [x0, #1296]
    ldr q18, [x1, #6800]
    sub v19.2d, v26.2d, v19.2d
    sub v26.2d, v26.2d, v28.2d
    fmov d28, x26
    mov v28.d[1], x27
    sub v24.2d, v24.2d, v28.2d
    add v28.2d, v27.2d, v25.2d
    add v25.2d, v25.2d, v30.2d
    add v30.2d, v22.2d, v30.2d
    str q31, [x0, #2832]
    ldr q31, [x1, #896]
    ldp x28, x29, [x3, #-240]
    add v22.2d, v26.2d, v22.2d
    sub v25.2d, v25.2d, v23.2d
    ldr q23, [x1, #1456]
    ldp x26, x27, [x3, #464]
    add x26, x26, x28
    add v21.2d, v21.2d, v29.2d
    ldr q29, [x1, #1744]
    str q24, [x0, #2976]
    add v24.2d, v20.2d, v25.2d
    add x27, x27, x29
    sub v30.2d, v30.2d, v18.2d
    ldr q18, [x1, #2304]
    str q28, [x0, #464]
    ldr q28, [x1, #2592]
    smsubl x28, w21, w23, x26
    add v27.2d, v27.2d, v25.2d
    add v25.2d, v19.2d, v30.2d
    add v30.2d, v26.2d, v30.2d
    ldr q26, [x1, #608]
    smsubl x29, w22, w23, x27
    add v27.2d, v27.2d, v19.2d
    ldr q19, [x1, #3152]
    add v30.2d, v30.2d, v20.2d
    ldr q20, [x1, #3440]
    sub v27.2d, v27.2d, v21.2d
    smsubl x28, w20, w24, x28
    str q22, [x0, #1904]
    ldr q22, [x1, #4000]
    sub v30.2d, v30.2d, v21.2d
    ldr q21, [x1, #4288]
    add v31.2d, v31.2d, v23.2d
    ldr q23, [x1, #4848]
    str q24, [x0, #752]
    ldr q24, [x1, #5136]
    smsubl x29, w21, w24, x29
    ldp w23, w24, [x1, #-24]
    sub v18.2d, v31.2d, v18.2d
    smsubl x26, w4, w23, x26
    sub v31.2d, v31.2d, v28.2d
    smlal2 v27.2d, v0.4s, v14.4s
    smsubl x27, w5, w23, x27
    add v28.2d, v18.2d, v26.2d
    add v29.2d, v29.2d, v19.2d
    ldr q19, [x1, #5696]
    str q25, [x0, #1616]
    smsubl x28, w22, w24, x28
    ldr q25, [x1, #5984]
    smsubl x27, w4, w24, x27
    smlal v27.2d, v0.2s, v14.2s
    add v26.2d, v26.2d, v29.2d
    smlal2 v27.2d, v1.4s, v13.4s
    add v20.2d, v20.2d, v22.2d
    ldr q22, [x1, #6544]
    ldp w23, w24, [x1, #-40]
    smlal v27.2d, v1.2s, v13.2s
    smsubl x26, w6, w23, x26
    add v29.2d, v21.2d, v29.2d
    smlal2 v27.2d, v2.4s, v12.4s
    smsubl x27, w7, w23, x27
    sub v23.2d, v20.2d, v23.2d
    smlal v27.2d, v2.2s, v12.2s
    smsubl x26, w5, w24, x26
    sub v20.2d, v20.2d, v24.2d
    ldr q24, [x1, #6832]
    add v21.2d, v20.2d, v21.2d
    smsubl x27, w6, w24, x27
    smlal2 v27.2d, v3.4s, v11.4s
    str q28, [x0, #496]
    smlal v27.2d, v3.2s, v11.2s
    sub v28.2d, v26.2d, v19.2d
    ldp w23, w24, [x1, #-56]
    smsubl x26, w8, w23, x26
    add v26.2d, v31.2d, v28.2d
    ldr q19, [x1, #1072]
    smlal2 v27.2d, v4.4s, v10.4s
    smsubl x27, w9, w23, x27
    add v25.2d, v25.2d, v22.2d
    ldr q22, [x1, #1216]
    smlal v27.2d, v4.2s, v10.2s
    smlal2 v27.2d, v5.4s, v9.4s
    smsubl x26, w7, w24, x26
    smlal v27.2d, v5.2s, v9.2s
    sub v29.2d, v29.2d, v24.2d
    ldr q24, [x1, #1920]
    smsubl x27, w8, w24, x27
    smlal2 v30.2d, v6.4s, v17.4s
    add v18.2d, v18.2d, v28.2d
    ldr q28, [x1, #2064]
    smlal v30.2d, v6.2s, v17.2s
    ldp w23, w24, [x1, #-72]
    add v20.2d, v20.2d, v29.2d
    add v29.2d, v23.2d, v29.2d
    str q21, [x0, #1936]
    ldr q21, [x1, #2768]
    add v18.2d, v18.2d, v23.2d
    ldr q23, [x1, #2912]
    smlal2 v30.2d, v7.4s, v16.4s
    smsubl x26, w10, w23, x26
    smlal v30.2d, v7.2s, v16.2s
    add v20.2d, v20.2d, v31.2d
    ldr q31, [x1, #3616]
    sub v18.2d, v18.2d, v25.2d
    str q26, [x0, #784]
    ldr q26, [x1, #3760]
    sub v20.2d, v20.2d, v25.2d
    ldr q25, [x1, #4464]
    smsubl x27, w11, w23, x27
    smlal2 v30.2d, v8.4s, v15.4s
    smsubl x26, w9, w24, x26
    add v22.2d, v22.2d, v24.2d
    ldr q24, [x1, #4608]
    smsubl x27, w10, w24, x27
    smlal v30.2d, v8.2s, v15.2s
    sub v21.2d, v22.2d, v21.2d
    ldp w23, w24, [x1, #-88]
    smsubl x26, w12, w23, x26
    sub v22.2d, v22.2d, v23.2d
    ldr q23, [x1, #5312]
    str q29, [x0, #1648]
    ldr q29, [x1, #5456]
    smsubl x27, w13, w23, x27
    smlal2 v18.2d, v0.4s, v15.4s
    add v28.2d, v28.2d, v31.2d
    add v31.2d, v21.2d, v19.2d
    smsubl x26, w11, w24, x26
    str q27, [x0, #1040]
    ldr q27, [x1, #6160]
    add v19.2d, v19.2d, v28.2d
    smlal v18.2d, v0.2s, v15.2s
    smsubl x27, w12, w24, x27
    str q30, [x0, #1328]
    ldr q30, [x1, #7152]
    smlal2 v18.2d, v1.4s, v14.4s
    add v26.2d, v26.2d, v25.2d
    smlal v18.2d, v1.2s, v14.2s
    ldp w23, w24, [x1, #-104]
    add v25.2d, v24.2d, v28.2d
    smsubl x26, w14, w23, x26
    smlal2 v18.2d, v2.4s, v13.4s
    sub v28.2d, v26.2d, v23.2d
    smlal v18.2d, v2.2s, v13.2s
    smsubl x27, w15, w23, x27
    sub v23.2d, v26.2d, v29.2d
    smsubl x26, w13, w24, x26
    add v26.2d, v23.2d, v24.2d
    smlal2 v18.2d, v3.4s, v12.4s
    sub v29.2d, v19.2d, v27.2d
    smlal v18.2d, v3.2s, v12.2s
    smsubl x27, w14, w24, x27
    add v24.2d, v22.2d, v29.2d
    ldr q27, [x1, #1776]
    str q31, [x0, #2560]
    smlal2 v18.2d, v4.4s, v11.4s
    ldp w23, w24, [x1, #-120]
    sub v19.2d, v25.2d, v30.2d
    ldr q31, [x1, #1488]
    smlal v18.2d, v4.2s, v11.2s
    smsubl x26, w16, w23, x26
    add v30.2d, v28.2d, v19.2d
    smlal2 v18.2d, v5.4s, v10.4s
    smsubl x27, w17, w23, x27
    add v29.2d, v21.2d, v29.2d
    smlal v18.2d, v5.2s, v10.2s
    ldr q25, [x1, #928]
    smsubl x26, w15, w24, x26
    add v21.2d, v23.2d, v19.2d
    smlal2 v18.2d, v6.4s, v9.4s
    add v23.2d, v29.2d, v28.2d
    ldr q29, [x1, #3472]
    smsubl x27, w16, w24, x27
    add v19.2d, v21.2d, v22.2d
    smlal v18.2d, v6.2s, v9.2s
    ldr q28, [x1, #2336]
    ldr q21, [x1, #2624]
    str q26, [x0, #3280]
    smlal2 v20.2d, v7.4s, v17.4s
    ldp w23, w24, [x1, #-136]
    ldr q22, [x1, #4032]
    ldr q26, [x1, #4320]
    smsubl x26, w19, w23, x26
    str q24, [x0, #2704]
    ldr q24, [x1, #640]
    smlal v20.2d, v7.2s, v17.2s
    smlal2 v20.2d, v8.4s, v16.4s
    add v25.2d, v25.2d, v31.2d
    ldr q31, [x1, #3184]
    smsubl x27, w20, w23, x27
    smlal v20.2d, v8.2s, v16.2s
    smsubl x26, w17, w24, x26
    sub v28.2d, v25.2d, v28.2d
    smsubl x27, w19, w24, x27
    sub v25.2d, v25.2d, v21.2d
    ldr q21, [x1, #4880]
    str q30, [x0, #3136]
    ldr q30, [x1, #5168]
    add v27.2d, v27.2d, v31.2d
    fmov d31, x28
    mov v31.d[1], x29
    sub v31.2d, v19.2d, v31.2d
    ldr q19, [x1, #5728]
    str q18, [x0, #1072]
    ldr q18, [x1, #6016]
    str q20, [x0, #1360]
    ldr q20, [x1, #6576]
    add v29.2d, v29.2d, v22.2d
    add v22.2d, v28.2d, v24.2d
    add v24.2d, v24.2d, v27.2d
    add v27.2d, v26.2d, v27.2d
    sub v21.2d, v29.2d, v21.2d
    sub v29.2d, v29.2d, v30.2d
    fmov d30, x26
    mov v30.d[1], x27
    sub v23.2d, v23.2d, v30.2d
    ldr q30, [x1, #6864]
    str q31, [x0, #2992]
    ldp x28, x29, [x3, #-224]
    ldr q31, [x1, #1520]
    add v26.2d, v29.2d, v26.2d
    str q22, [x0, #528]
    ldr q22, [x1, #2368]
    sub v24.2d, v24.2d, v19.2d
    ldp x26, x27, [x3, #480]
    ldr q19, [x1, #3216]
    add x26, x26, x28
    add x27, x27, x29
    add v18.2d, v18.2d, v20.2d
    add v20.2d, v25.2d, v24.2d
    str q23, [x0, #2848]
    ldr q23, [x1, #4064]
    smsubl x28, w21, w23, x26
    sub v30.2d, v27.2d, v30.2d
    ldr q27, [x1, #4912]
    smsubl x29, w22, w23, x27
    add v28.2d, v28.2d, v24.2d
    add v24.2d, v21.2d, v30.2d
    smsubl x28, w20, w24, x28
    add v29.2d, v29.2d, v30.2d
    ldr q30, [x1, #672]
    add v28.2d, v28.2d, v21.2d
    ldr q21, [x1, #5760]
    add v29.2d, v29.2d, v25.2d
    sub v25.2d, v28.2d, v18.2d
    ldr q28, [x1, #6608]
    smsubl x29, w21, w24, x29
    sub v29.2d, v29.2d, v18.2d
    str q26, [x0, #1968]
    sub v18.2d, v31.2d, v22.2d
    add v26.2d, v18.2d, v30.2d
    ldp w23, w24, [x1, #-120]
    smsubl x28, w19, w23, x28
    str q20, [x0, #816]
    add v22.2d, v30.2d, v19.2d
    smsubl x29, w20, w23, x29
    smsubl x28, w17, w24, x28
    sub v20.2d, v23.2d, v27.2d
    smsubl x29, w19, w24, x29
    sub v30.2d, v22.2d, v21.2d
    ldr q22, [x1, #1088]
    smlal2 v25.2d, v0.4s, v16.4s
    ldp w23, w24, [x1, #-104]
    smsubl x28, w16, w23, x28
    str q24, [x0, #1680]
    add v27.2d, v31.2d, v30.2d
    ldr d21, [x1, #1232]
    smlal v25.2d, v0.2s, v16.2s
    smsubl x29, w17, w23, x29
    ldr q24, [x1, #1936]
    smlal2 v25.2d, v1.4s, v15.4s
    smsubl x28, w15, w24, x28
    smlal v25.2d, v1.2s, v15.2s
    add v18.2d, v18.2d, v30.2d
    add v30.2d, v20.2d, v19.2d
    str q26, [x0, #560]
    ldr d26, [x1, #2080]
    smsubl x29, w16, w24, x29
    add v19.2d, v23.2d, v19.2d
    smlal2 v25.2d, v2.4s, v14.4s
    smlal v25.2d, v2.2s, v14.2s
    ldp w23, w24, [x1, #-88]
    add v18.2d, v18.2d, v20.2d
    ldr q20, [x1, #2784]
    smlal2 v25.2d, v3.4s, v13.4s
    add v19.2d, v19.2d, v31.2d
    ldr q31, [x1, #2928]
    sub v18.2d, v18.2d, v28.2d
    smsubl x28, w14, w23, x28
    str q23, [x0, #2000]
    sub v23.2d, v19.2d, v28.2d
    smlal v25.2d, v3.2s, v13.2s
    smsubl x29, w15, w23, x29
    ldr q19, [x1, #3632]
    str q27, [x0, #848]
    smlal2 v25.2d, v4.4s, v12.4s
    smsubl x28, w13, w24, x28
    ldr d28, [x1, #3776]
    smsubl x29, w14, w24, x29
    smlal v25.2d, v4.2s, v12.2s
    smlal2 v25.2d, v5.4s, v11.4s
    ldr q27, [x1, #4480]
    ldp w23, w24, [x1, #-72]
    str q30, [x0, #1712]
    ldr q30, [x1, #4624]
    smlal v25.2d, v5.2s, v11.2s
    smlal2 v25.2d, v6.4s, v10.4s
    add v21.2d, v21.2d, v24.2d
    smlal v25.2d, v6.2s, v10.2s
    smsubl x28, w12, w23, x28
    ldr q24, [x1, #5328]
    smlal2 v25.2d, v7.4s, v9.4s
    smsubl x29, w13, w23, x29
    smlal v25.2d, v7.2s, v9.2s
    sub v20.2d, v21.2d, v20.2d
    smlal2 v29.2d, v8.4s, v17.4s
    smsubl x28, w11, w24, x28
    smlal v29.2d, v8.2s, v17.2s
    smsubl x29, w12, w24, x29
    sub v21.2d, v21.2d, v31.2d
    ldr d31, [x1, #5472]
    ldp w23, w24, [x1, #-56]
    smlal2 v18.2d, v0.4s, v17.4s
    add v26.2d, v26.2d, v19.2d
    add v19.2d, v20.2d, v22.2d
    smsubl x28, w10, w23, x28
    str q25, [x0, #1104]
    ldr q25, [x1, #6176]
    smlal v18.2d, v0.2s, v17.2s
    smsubl x29, w11, w23, x29
    add v22.2d, v22.2d, v26.2d
    str q29, [x0, #1392]
    ldr d29, [x1, #7168]
    smlal2 v18.2d, v1.4s, v16.4s
    add v28.2d, v28.2d, v27.2d
    smsubl x28, w9, w24, x28
    smlal v18.2d, v1.2s, v16.2s
    smsubl x29, w10, w24, x29
    add v27.2d, v30.2d, v26.2d
    smlal2 v18.2d, v2.4s, v15.4s
    ldp w23, w24, [x1, #-40]
    sub v26.2d, v28.2d, v24.2d
    smlal v18.2d, v2.2s, v15.2s
    smsubl x28, w8, w23, x28
    sub v24.2d, v28.2d, v31.2d
    add v28.2d, v24.2d, v30.2d
    smsubl x29, w9, w23, x29
    smlal2 v18.2d, v3.4s, v14.4s
    sub v31.2d, v22.2d, v25.2d
    str q19, [x0, #2576]
    smlal v18.2d, v3.2s, v14.2s
    smsubl x28, w7, w24, x28
    add v25.2d, v21.2d, v31.2d
    smsubl x29, w8, w24, x29
    smlal2 v18.2d, v4.4s, v13.4s
    sub v30.2d, v27.2d, v29.2d
    ldp w23, w24, [x1, #-24]
    smlal v18.2d, v4.2s, v13.2s
    add v22.2d, v26.2d, v30.2d
    smsubl x28, w6, w23, x28
    smlal2 v18.2d, v5.4s, v12.4s
    smsubl x29, w7, w23, x29
    add v29.2d, v20.2d, v31.2d
    add v24.2d, v24.2d, v30.2d
    smlal v18.2d, v5.2s, v12.2s
    smsubl x28, w5, w24, x28
    add v19.2d, v29.2d, v26.2d
    smlal2 v18.2d, v6.4s, v11.4s
    add v21.2d, v24.2d, v21.2d
    smsubl x29, w6, w24, x29
    smlal v18.2d, v6.2s, v11.2s
    str q28, [x0, #3296]
    smlal2 v18.2d, v7.4s, v10.4s
    ldp w23, w24, [x1, #-8]
    smsubl x28, w4, w23, x28
    fmov d28, x28
    smlal v18.2d, v7.2s, v10.2s
    smsubl x29, w5, w23, x29
    smsubl x26, w22, w24, x26
    fmov d27, x26
    mov v27.d[1], x27
    sub v26.2d, v21.2d, v27.2d
    str q25, [x0, #2720]
    smlal2 v18.2d, v8.4s, v9.4s
    smsubl x29, w4, w24, x29
    mov v28.d[1], x29
    smlal v18.2d, v8.2s, v9.2s
    sub v21.2d, v19.2d, v28.2d
    str q22, [x0, #3152]
    str q18, [x0, #1136]
    str q23, [x0, #1424]
    str q26, [x0, #3008]
    str q21, [x0, #2864]
    ret
.text
.p2align 5
.Ldifference_stream_carry:
    mov v9.d[1], x14
    movi v31.2d, #0
    add x8, x25, #3888
    ldp q28, q29, [x8, #-288]
    add x1, x8, #1872
    ldp q26, q27, [x1, #288]
    add v26.2d, v26.2d, v28.2d
    add v27.2d, v27.2d, v29.2d
    ldp q28, q29, [x8, #-256]
    add x2, sp, #3072
    add x3, sp, #3, lsl #12
    add x7, x2, #3200
    sub x5, x3, #1024
    ldp q12, q13, [x5, #-464]
    ldp q19, q20, [x5, #-432]
    addp v15.2d, v12.2d, v13.2d
    uzp1 v2.2d, v12.2d, v13.2d
    uzp2 v16.2d, v12.2d, v13.2d
    ldp q12, q13, [x5, #-400]
    add v10.2d, v16.2d, v16.2d
    addp v22.2d, v19.2d, v20.2d
    uzp1 v3.2d, v19.2d, v20.2d
    uzp2 v23.2d, v19.2d, v20.2d
    ldp q19, q20, [x5, #-368]
    add v11.2d, v23.2d, v23.2d
    add x6, x3, #800
    ldp q14, q21, [x6, #-272]
    sub v15.2d, v14.2d, v15.2d
    shl v17.2d, v15.2d, #36
    ssra v10.2d, v15.2d, #28
    usra v2.2d, v17.2d, #7
    ext v18.16b, v9.16b, v10.16b, #8
    add v2.2d, v2.2d, v18.2d
    add v2.2d, v2.2d, v26.2d
    sub v22.2d, v21.2d, v22.2d
    ldp q14, q21, [x6, #-240]
    shl v24.2d, v22.2d, #36
    ssra v11.2d, v22.2d, #28
    usra v3.2d, v24.2d, #7
    ext v25.16b, v10.16b, v11.16b, #8
    add v3.2d, v3.2d, v25.2d
    add v3.2d, v3.2d, v27.2d
    ldp q26, q27, [x1, #320]
    add x16, x19, #1024
    addp v15.2d, v12.2d, v13.2d
    uzp1 v4.2d, v12.2d, v13.2d
    uzp2 v16.2d, v12.2d, v13.2d
    ldp q12, q13, [x5, #-336]
    sub v15.2d, v14.2d, v15.2d
    add v8.2d, v16.2d, v16.2d
    fmov x21, d2
    umov x22, v2.d[1]
    add v26.2d, v26.2d, v28.2d
    shl v17.2d, v15.2d, #36
    addp v22.2d, v19.2d, v20.2d
    ssra v8.2d, v15.2d, #28
    uzp1 v5.2d, v19.2d, v20.2d
    usra v4.2d, v17.2d, #7
    uzp2 v23.2d, v19.2d, v20.2d
    ldp q19, q20, [x5, #-304]
    ext v18.16b, v11.16b, v8.16b, #8
    add v4.2d, v4.2d, v18.2d
    add v4.2d, v4.2d, v26.2d
    sub v22.2d, v21.2d, v22.2d
    ldp q14, q21, [x6, #-208]
    add v9.2d, v23.2d, v23.2d
    fmov x23, d3
    umov x29, v3.d[1]
    add v27.2d, v27.2d, v29.2d
    ldp q28, q29, [x8, #-224]
    shl v24.2d, v22.2d, #36
    add x10, x21, x10, asr #57
    ssra v9.2d, v22.2d, #28
    usra v5.2d, v24.2d, #7
    ext v25.16b, v8.16b, v9.16b, #8
    add v5.2d, v5.2d, v25.2d
    add v5.2d, v5.2d, v27.2d
    ldp q26, q27, [x1, #352]
    addp v15.2d, v12.2d, v13.2d
    uzp1 v6.2d, v12.2d, v13.2d
    uzp2 v16.2d, v12.2d, v13.2d
    sub v15.2d, v14.2d, v15.2d
    add v10.2d, v16.2d, v16.2d
    fmov x21, d4
    add v26.2d, v26.2d, v28.2d
    orr x9, x4, x10, lsl #12
    ubfx x4, x10, #52, #5
    add x10, x22, x10, asr #57
    umov x22, v4.d[1]
    ldp q12, q13, [x5, #-208]
    bfi x4, x10, #5, #57
    add x10, x23, x10, asr #57
    shl v17.2d, v15.2d, #36
    orr x4, x4, x10, lsl #62
    addp v22.2d, v19.2d, v20.2d
    ssra v10.2d, v15.2d, #28
    uzp1 v7.2d, v19.2d, v20.2d
    usra v6.2d, v17.2d, #7
    uzp2 v23.2d, v19.2d, v20.2d
    ext v18.16b, v9.16b, v10.16b, #8
    add v6.2d, v6.2d, v18.2d
    add v6.2d, v6.2d, v26.2d
    sub v22.2d, v21.2d, v22.2d
    ldp q14, q21, [x6, #-144]
    fmov x23, d5
    add v11.2d, v23.2d, v23.2d
    stp x9, x4, [x0, #256]
    ubfx x4, x10, #2, #55
    add x10, x29, x10, asr #57
    orr x9, x4, x10, lsl #55
    ubfx x4, x10, #9, #48
    umov x29, v5.d[1]
    add v27.2d, v27.2d, v29.2d
    ldp q28, q29, [x8, #-160]
    add x10, x21, x10, asr #57
    ldp q19, q20, [x5, #-176]
    shl v24.2d, v22.2d, #36
    ssra v11.2d, v22.2d, #28
    usra v7.2d, v24.2d, #7
    ext v25.16b, v10.16b, v11.16b, #8
    add v7.2d, v7.2d, v25.2d
    add v7.2d, v7.2d, v27.2d
    ldp q26, q27, [x1, #416]
    fmov x21, d6
    orr x4, x4, x10, lsl #48
    stp x9, x4, [x0, #272]
    ubfx x4, x10, #16, #41
    add x10, x22, x10, asr #57
    umov x22, v6.d[1]
    orr x9, x4, x10, lsl #41
    ubfx x4, x10, #23, #34
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #34
    fmov x23, d7
    stp x9, x4, [x0, #288]
    ubfx x4, x10, #30, #27
    add x10, x29, x10, asr #57
    orr x9, x4, x10, lsl #27
    ubfx x4, x10, #37, #20
    umov x29, v7.d[1]
    add x10, x21, x10, asr #57
    umov x11, v11.d[1]
    sub x13, x3, #1488
    ldp x21, x20, [x13, #192]
    add x14, x3, #528
    ldp x26, x27, [x14, #96]
    sub x26, x26, x21
    add x21, x21, x11
    sub x26, x26, x20
    orr x4, x4, x10, lsl #20
    addp v15.2d, v12.2d, v13.2d
    uzp1 v2.2d, v12.2d, v13.2d
    uzp2 v16.2d, v12.2d, v13.2d
    ldp q12, q13, [x5, #-144]
    sub v15.2d, v14.2d, v15.2d
    stp x9, x4, [x0, #304]
    ubfx x4, x10, #44, #13
    add x10, x22, x10, asr #57
    ldp x22, x24, [x13, #208]
    sub x27, x27, x22
    sub x27, x27, x24
    add x22, x22, x20, lsl #1
    lsl x11, x24, #1
    add x22, x22, x26, asr #28
    orr x9, x4, x10, lsl #13
    add x11, x11, x27, asr #28
    ubfx x4, x10, #51, #6
    add x10, x23, x10, asr #57
    bfi x4, x10, #6, #57
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #63
    add v10.2d, v16.2d, v16.2d
    add v26.2d, v26.2d, v28.2d
    stp x9, x4, [x0, #320]
    ubfx x4, x10, #1, #56
    shl v17.2d, v15.2d, #36
    addp v22.2d, v19.2d, v20.2d
    ssra v10.2d, v15.2d, #28
    uzp1 v3.2d, v19.2d, v20.2d
    usra v2.2d, v17.2d, #7
    uzp2 v23.2d, v19.2d, v20.2d
    ldp q19, q20, [x5, #-112]
    ubfiz x20, x26, #29, #28
    add x21, x21, x20
    sub v22.2d, v21.2d, v22.2d
    ldp q14, q21, [x6, #-112]
    add v11.2d, v23.2d, v23.2d
    ubfiz x24, x27, #29, #28
    ldp x26, x27, [x15, #96]
    add x22, x22, x24
    ldp x20, x24, [x17, #96]
    add x26, x26, x20
    ldp x23, x20, [x13, #224]
    add x27, x27, x24
    ldp x29, x24, [x13, #240]
    add x21, x21, x26
    add x22, x22, x27
    ldp x26, x27, [x14, #112]
    sub x26, x26, x23
    sub x27, x27, x29
    add x23, x23, x11
    sub x26, x26, x20
    sub x27, x27, x24
    add x29, x29, x20, lsl #1
    lsl x11, x24, #1
    add x29, x29, x26, asr #28
    add x11, x11, x27, asr #28
    mov v9.d[1], x11
    ext v18.16b, v9.16b, v10.16b, #8
    add v2.2d, v2.2d, v18.2d
    add v2.2d, v2.2d, v26.2d
    add v27.2d, v27.2d, v29.2d
    ldp q28, q29, [x8, #-128]
    add x10, x21, x10, asr #57
    shl v24.2d, v22.2d, #36
    ssra v11.2d, v22.2d, #28
    usra v3.2d, v24.2d, #7
    ext v25.16b, v10.16b, v11.16b, #8
    add v3.2d, v3.2d, v25.2d
    add v3.2d, v3.2d, v27.2d
    ldp q26, q27, [x1, #448]
    ubfiz x20, x26, #29, #28
    add x23, x23, x20
    ubfiz x24, x27, #29, #28
    ldp x26, x27, [x15, #112]
    add x29, x29, x24
    ldp x20, x24, [x17, #112]
    add x26, x26, x20
    add x27, x27, x24
    add x23, x23, x26
    add x29, x29, x27
    addp v15.2d, v12.2d, v13.2d
    uzp1 v4.2d, v12.2d, v13.2d
    uzp2 v16.2d, v12.2d, v13.2d
    ldp q12, q13, [x5, #-80]
    sub v15.2d, v14.2d, v15.2d
    add v8.2d, v16.2d, v16.2d
    fmov x21, d2
    orr x9, x4, x10, lsl #56
    ubfx x4, x10, #8, #49
    add x10, x22, x10, asr #57
    umov x22, v2.d[1]
    add v26.2d, v26.2d, v28.2d
    orr x4, x4, x10, lsl #49
    shl v17.2d, v15.2d, #36
    addp v22.2d, v19.2d, v20.2d
    ssra v8.2d, v15.2d, #28
    uzp1 v5.2d, v19.2d, v20.2d
    usra v4.2d, v17.2d, #7
    uzp2 v23.2d, v19.2d, v20.2d
    ldp q19, q20, [x5, #-48]
    ext v18.16b, v11.16b, v8.16b, #8
    add v4.2d, v4.2d, v18.2d
    add v4.2d, v4.2d, v26.2d
    sub v22.2d, v21.2d, v22.2d
    ldp q14, q21, [x6, #-80]
    stp x9, x4, [x0, #336]
    ubfx x4, x10, #15, #42
    add x10, x23, x10, asr #57
    orr x9, x4, x10, lsl #42
    ubfx x4, x10, #22, #35
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #35
    add v9.2d, v23.2d, v23.2d
    fmov x23, d3
    umov x29, v3.d[1]
    add v27.2d, v27.2d, v29.2d
    ldp q28, q29, [x8, #-96]
    stp x9, x4, [x0, #352]
    ubfx x4, x10, #29, #28
    add x10, x21, x10, asr #57
    shl v24.2d, v22.2d, #36
    ssra v9.2d, v22.2d, #28
    usra v5.2d, v24.2d, #7
    ext v25.16b, v8.16b, v9.16b, #8
    add v5.2d, v5.2d, v25.2d
    add v5.2d, v5.2d, v27.2d
    ldp q26, q27, [x1, #480]
    addp v15.2d, v12.2d, v13.2d
    uzp1 v6.2d, v12.2d, v13.2d
    uzp2 v16.2d, v12.2d, v13.2d
    ldp q12, q13, [x5, #-16]
    sub v15.2d, v14.2d, v15.2d
    add v10.2d, v16.2d, v16.2d
    fmov x21, d4
    add v26.2d, v26.2d, v28.2d
    orr x9, x4, x10, lsl #28
    ubfx x4, x10, #36, #21
    add x10, x22, x10, asr #57
    umov x22, v4.d[1]
    orr x4, x4, x10, lsl #21
    shl v17.2d, v15.2d, #36
    addp v22.2d, v19.2d, v20.2d
    ssra v10.2d, v15.2d, #28
    uzp1 v7.2d, v19.2d, v20.2d
    usra v6.2d, v17.2d, #7
    uzp2 v23.2d, v19.2d, v20.2d
    ldp q19, q20, [x5, #16]
    ext v18.16b, v9.16b, v10.16b, #8
    add v6.2d, v6.2d, v18.2d
    add v6.2d, v6.2d, v26.2d
    sub v22.2d, v21.2d, v22.2d
    ldp q14, q21, [x6, #-48]
    add v11.2d, v23.2d, v23.2d
    stp x9, x4, [x0, #368]
    ubfx x4, x10, #43, #14
    add x10, x23, x10, asr #57
    orr x9, x4, x10, lsl #14
    ubfx x4, x10, #50, #7
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #7
    fmov x23, d5
    umov x29, v5.d[1]
    add v27.2d, v27.2d, v29.2d
    ldp q28, q29, [x8, #-64]
    stp x9, x4, [x0, #384]
    shl v24.2d, v22.2d, #36
    add x10, x21, x10, asr #57
    ssra v11.2d, v22.2d, #28
    usra v7.2d, v24.2d, #7
    ext v25.16b, v10.16b, v11.16b, #8
    add v7.2d, v7.2d, v25.2d
    add v7.2d, v7.2d, v27.2d
    ldp q26, q27, [x1, #512]
    addp v15.2d, v12.2d, v13.2d
    uzp1 v0.2d, v12.2d, v13.2d
    uzp2 v16.2d, v12.2d, v13.2d
    ldp q12, q13, [x5, #48]
    sub v15.2d, v14.2d, v15.2d
    add v8.2d, v16.2d, v16.2d
    fmov x21, d6
    add v26.2d, v26.2d, v28.2d
    and x4, x10, #0x1ffffffffffffff
    add x10, x22, x10, asr #57
    umov x22, v6.d[1]
    orr x9, x4, x10, lsl #57
    ubfx x4, x10, #7, #50
    add x10, x23, x10, asr #57
    shl v17.2d, v15.2d, #36
    orr x4, x4, x10, lsl #50
    addp v22.2d, v19.2d, v20.2d
    ssra v8.2d, v15.2d, #28
    uzp1 v1.2d, v19.2d, v20.2d
    usra v0.2d, v17.2d, #7
    uzp2 v23.2d, v19.2d, v20.2d
    ldp q19, q20, [x5, #80]
    ext v18.16b, v11.16b, v8.16b, #8
    add v0.2d, v0.2d, v18.2d
    add v0.2d, v0.2d, v26.2d
    sub v22.2d, v21.2d, v22.2d
    ldp q14, q21, [x6, #-16]
    fmov x23, d7
    add v9.2d, v23.2d, v23.2d
    stp x9, x4, [x0, #400]
    ubfx x4, x10, #14, #43
    add x10, x29, x10, asr #57
    orr x9, x4, x10, lsl #43
    ubfx x4, x10, #21, #36
    umov x29, v7.d[1]
    add v27.2d, v27.2d, v29.2d
    ldp q28, q29, [x8, #-32]
    add x10, x21, x10, asr #57
    shl v24.2d, v22.2d, #36
    ssra v9.2d, v22.2d, #28
    usra v1.2d, v24.2d, #7
    ext v25.16b, v8.16b, v9.16b, #8
    add v1.2d, v1.2d, v25.2d
    add v1.2d, v1.2d, v27.2d
    ldp q26, q27, [x1, #544]
    addp v15.2d, v12.2d, v13.2d
    uzp1 v2.2d, v12.2d, v13.2d
    uzp2 v16.2d, v12.2d, v13.2d
    sub v15.2d, v14.2d, v15.2d
    add v10.2d, v16.2d, v16.2d
    fmov x21, d0
    orr x4, x4, x10, lsl #36
    add v26.2d, v26.2d, v28.2d
    ldp q12, q13, [x5, #176]
    shl v17.2d, v15.2d, #36
    addp v22.2d, v19.2d, v20.2d
    ssra v10.2d, v15.2d, #28
    uzp1 v3.2d, v19.2d, v20.2d
    usra v2.2d, v17.2d, #7
    uzp2 v23.2d, v19.2d, v20.2d
    stp x9, x4, [x0, #416]
    ubfx x4, x10, #28, #29
    add x10, x22, x10, asr #57
    umov x22, v0.d[1]
    orr x9, x4, x10, lsl #29
    ubfx x4, x10, #35, #22
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #22
    ext v18.16b, v9.16b, v10.16b, #8
    add v2.2d, v2.2d, v18.2d
    add v2.2d, v2.2d, v26.2d
    sub v22.2d, v21.2d, v22.2d
    ldp q14, q21, [x6, #48]
    add v11.2d, v23.2d, v23.2d
    fmov x23, d1
    add v27.2d, v27.2d, v29.2d
    stp x9, x4, [x0, #432]
    ubfx x4, x10, #42, #15
    add x10, x29, x10, asr #57
    orr x9, x4, x10, lsl #15
    ubfx x4, x10, #49, #8
    umov x29, v1.d[1]
    ldp q28, q29, [x8, #32]
    add x10, x21, x10, asr #57
    shl v24.2d, v22.2d, #36
    ldp q19, q20, [x5, #208]
    ssra v11.2d, v22.2d, #28
    usra v3.2d, v24.2d, #7
    ext v25.16b, v10.16b, v11.16b, #8
    add v3.2d, v3.2d, v25.2d
    add v3.2d, v3.2d, v27.2d
    ldp q26, q27, [x8, #-544]
    fmov x21, d2
    orr x4, x4, x10, lsl #8
    stp x9, x4, [x0, #448]
    ubfx x4, x10, #56, #1
    add x10, x22, x10, asr #57
    umov x22, v2.d[1]
    bfi x4, x10, #1, #57
    add x10, x23, x10, asr #57
    orr x9, x4, x10, lsl #58
    ubfx x4, x10, #6, #51
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #51
    fmov x23, d3
    umov x29, v3.d[1]
    stp x9, x4, [x0, #464]
    ubfx x4, x10, #13, #44
    add x10, x21, x10, asr #57
    umov x11, v11.d[1]
    sub x13, x3, #912
    ldp x21, x20, [x13, #0]
    add x14, x3, #816
    ldp x26, x27, [x14, #0]
    sub x15, x8, #288
    add x17, x8, #288
    sub x26, x26, x21
    add x21, x21, x11
    orr x9, x4, x10, lsl #44
    sub x26, x26, x20
    ubfx x4, x10, #20, #37
    add x10, x22, x10, asr #57
    ldp x22, x24, [x13, #16]
    sub x27, x27, x22
    sub x27, x27, x24
    add x22, x22, x20, lsl #1
    orr x4, x4, x10, lsl #37
    lsl x11, x24, #1
    add x22, x22, x26, asr #28
    addp v15.2d, v12.2d, v13.2d
    uzp1 v6.2d, v12.2d, v13.2d
    add x11, x11, x27, asr #28
    uzp2 v16.2d, v12.2d, v13.2d
    ldp q12, q13, [x5, #240]
    sub v15.2d, v14.2d, v15.2d
    add v10.2d, v16.2d, v16.2d
    stp x9, x4, [x0, #480]
    ubfx x4, x10, #27, #30
    add x10, x23, x10, asr #57
    orr x9, x4, x10, lsl #30
    ubfx x4, x10, #34, #23
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #23
    add v26.2d, v26.2d, v28.2d
    stp x9, x4, [x0, #496]
    ubfx x4, x10, #41, #16
    shl v17.2d, v15.2d, #36
    addp v22.2d, v19.2d, v20.2d
    ssra v10.2d, v15.2d, #28
    uzp1 v7.2d, v19.2d, v20.2d
    usra v6.2d, v17.2d, #7
    uzp2 v23.2d, v19.2d, v20.2d
    ldp q19, q20, [x5, #272]
    sub v22.2d, v21.2d, v22.2d
    ldp q14, q21, [x6, #80]
    ubfiz x20, x26, #29, #28
    add x21, x21, x20
    add v11.2d, v23.2d, v23.2d
    ubfiz x24, x27, #29, #28
    ldp x26, x27, [x15, #-288]
    add x22, x22, x24
    ldp x20, x24, [x17, #-288]
    add x26, x26, x20
    ldp x23, x20, [x13, #32]
    add x27, x27, x24
    ldp x29, x24, [x13, #48]
    add x21, x21, x26
    add x22, x22, x27
    ldp x26, x27, [x14, #16]
    sub x26, x26, x23
    sub x27, x27, x29
    add x23, x23, x11
    sub x26, x26, x20
    sub x27, x27, x24
    add x29, x29, x20, lsl #1
    lsl x11, x24, #1
    add x29, x29, x26, asr #28
    add x11, x11, x27, asr #28
    mov v9.d[1], x11
    ext v18.16b, v9.16b, v10.16b, #8
    add v6.2d, v6.2d, v18.2d
    add v6.2d, v6.2d, v26.2d
    add v27.2d, v27.2d, v29.2d
    ldp q28, q29, [x8, #64]
    add x10, x21, x10, asr #57
    shl v24.2d, v22.2d, #36
    ssra v11.2d, v22.2d, #28
    usra v7.2d, v24.2d, #7
    ext v25.16b, v10.16b, v11.16b, #8
    add v7.2d, v7.2d, v25.2d
    add v7.2d, v7.2d, v27.2d
    ldp q26, q27, [x8, #-512]
    ubfiz x20, x26, #29, #28
    add x23, x23, x20
    ubfiz x24, x27, #29, #28
    ldp x26, x27, [x15, #-272]
    add x29, x29, x24
    ldp x20, x24, [x17, #-272]
    add x26, x26, x20
    add x27, x27, x24
    add x23, x23, x26
    add x29, x29, x27
    addp v15.2d, v12.2d, v13.2d
    uzp1 v0.2d, v12.2d, v13.2d
    uzp2 v16.2d, v12.2d, v13.2d
    ldp q12, q13, [x5, #304]
    sub v15.2d, v14.2d, v15.2d
    add v8.2d, v16.2d, v16.2d
    fmov x21, d6
    orr x9, x4, x10, lsl #16
    add v26.2d, v26.2d, v28.2d
    ubfx x4, x10, #48, #9
    add x10, x22, x10, asr #57
    umov x22, v6.d[1]
    orr x4, x4, x10, lsl #9
    shl v17.2d, v15.2d, #36
    addp v22.2d, v19.2d, v20.2d
    ssra v8.2d, v15.2d, #28
    uzp1 v1.2d, v19.2d, v20.2d
    usra v0.2d, v17.2d, #7
    uzp2 v23.2d, v19.2d, v20.2d
    ldp q19, q20, [x5, #336]
    ext v18.16b, v11.16b, v8.16b, #8
    add v0.2d, v0.2d, v18.2d
    add v0.2d, v0.2d, v26.2d
    sub v22.2d, v21.2d, v22.2d
    ldp q14, q21, [x6, #112]
    add v9.2d, v23.2d, v23.2d
    stp x9, x4, [x16, #0]
    ubfx x4, x10, #55, #2
    add x10, x23, x10, asr #57
    bfi x4, x10, #2, #57
    add x10, x29, x10, asr #57
    orr x9, x4, x10, lsl #59
    ubfx x4, x10, #5, #52
    fmov x23, d7
    umov x29, v7.d[1]
    add v27.2d, v27.2d, v29.2d
    ldp q28, q29, [x8, #96]
    add x10, x21, x10, asr #57
    shl v24.2d, v22.2d, #36
    ssra v9.2d, v22.2d, #28
    usra v1.2d, v24.2d, #7
    ext v25.16b, v8.16b, v9.16b, #8
    add v1.2d, v1.2d, v25.2d
    add v1.2d, v1.2d, v27.2d
    ldp q26, q27, [x8, #-480]
    addp v15.2d, v12.2d, v13.2d
    uzp1 v2.2d, v12.2d, v13.2d
    uzp2 v16.2d, v12.2d, v13.2d
    ldp q12, q13, [x5, #368]
    sub v15.2d, v14.2d, v15.2d
    add v10.2d, v16.2d, v16.2d
    fmov x21, d0
    orr x4, x4, x10, lsl #52
    add v26.2d, v26.2d, v28.2d
    shl v17.2d, v15.2d, #36
    addp v22.2d, v19.2d, v20.2d
    ssra v10.2d, v15.2d, #28
    uzp1 v3.2d, v19.2d, v20.2d
    usra v2.2d, v17.2d, #7
    uzp2 v23.2d, v19.2d, v20.2d
    ldp q19, q20, [x5, #400]
    stp x9, x4, [x16, #16]
    ubfx x4, x10, #12, #45
    add x10, x22, x10, asr #57
    umov x22, v0.d[1]
    orr x9, x4, x10, lsl #45
    ubfx x4, x10, #19, #38
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #38
    ext v18.16b, v9.16b, v10.16b, #8
    add v2.2d, v2.2d, v18.2d
    add v2.2d, v2.2d, v26.2d
    sub v22.2d, v21.2d, v22.2d
    ldp q14, q21, [x6, #144]
    add v11.2d, v23.2d, v23.2d
    fmov x23, d1
    add v27.2d, v27.2d, v29.2d
    ldp q28, q29, [x8, #128]
    stp x9, x4, [x16, #32]
    ubfx x4, x10, #26, #31
    add x10, x29, x10, asr #57
    orr x9, x4, x10, lsl #31
    ubfx x4, x10, #33, #24
    umov x29, v1.d[1]
    add x10, x21, x10, asr #57
    shl v24.2d, v22.2d, #36
    ssra v11.2d, v22.2d, #28
    usra v3.2d, v24.2d, #7
    ext v25.16b, v10.16b, v11.16b, #8
    add v3.2d, v3.2d, v25.2d
    add v3.2d, v3.2d, v27.2d
    ldp q26, q27, [x8, #-448]
    addp v15.2d, v12.2d, v13.2d
    uzp1 v4.2d, v12.2d, v13.2d
    uzp2 v16.2d, v12.2d, v13.2d
    ldp q12, q13, [x5, #432]
    sub v15.2d, v14.2d, v15.2d
    add v8.2d, v16.2d, v16.2d
    fmov x21, d2
    orr x4, x4, x10, lsl #24
    add v26.2d, v26.2d, v28.2d
    shl v17.2d, v15.2d, #36
    addp v22.2d, v19.2d, v20.2d
    ssra v8.2d, v15.2d, #28
    uzp1 v5.2d, v19.2d, v20.2d
    usra v4.2d, v17.2d, #7
    uzp2 v23.2d, v19.2d, v20.2d
    ldp q19, q20, [x5, #464]
    stp x9, x4, [x16, #48]
    ubfx x4, x10, #40, #17
    add x10, x22, x10, asr #57
    umov x22, v2.d[1]
    orr x9, x4, x10, lsl #17
    ubfx x4, x10, #47, #10
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #10
    ext v18.16b, v11.16b, v8.16b, #8
    add v4.2d, v4.2d, v18.2d
    add v4.2d, v4.2d, v26.2d
    sub v22.2d, v21.2d, v22.2d
    ldp q14, q21, [x6, #176]
    fmov x23, d3
    add v9.2d, v23.2d, v23.2d
    add v27.2d, v27.2d, v29.2d
    ldp q28, q29, [x8, #160]
    stp x9, x4, [x16, #64]
    ubfx x4, x10, #54, #3
    add x10, x29, x10, asr #57
    bfi x4, x10, #3, #57
    umov x29, v3.d[1]
    add x10, x21, x10, asr #57
    shl v24.2d, v22.2d, #36
    ssra v9.2d, v22.2d, #28
    usra v5.2d, v24.2d, #7
    ext v25.16b, v8.16b, v9.16b, #8
    add v5.2d, v5.2d, v25.2d
    add v5.2d, v5.2d, v27.2d
    ldp q26, q27, [x8, #-416]
    addp v15.2d, v12.2d, v13.2d
    uzp1 v6.2d, v12.2d, v13.2d
    uzp2 v16.2d, v12.2d, v13.2d
    sub v15.2d, v14.2d, v15.2d
    add v10.2d, v16.2d, v16.2d
    fmov x21, d4
    orr x9, x4, x10, lsl #60
    ubfx x4, x10, #4, #53
    add x10, x22, x10, asr #57
    umov x22, v4.d[1]
    add v26.2d, v26.2d, v28.2d
    orr x4, x4, x10, lsl #53
    ldp q12, q13, [x5, #560]
    shl v17.2d, v15.2d, #36
    addp v22.2d, v19.2d, v20.2d
    ssra v10.2d, v15.2d, #28
    uzp1 v7.2d, v19.2d, v20.2d
    usra v6.2d, v17.2d, #7
    uzp2 v23.2d, v19.2d, v20.2d
    ext v18.16b, v9.16b, v10.16b, #8
    add v6.2d, v6.2d, v18.2d
    add v6.2d, v6.2d, v26.2d
    sub v22.2d, v21.2d, v22.2d
    ldp q14, q21, [x6, #240]
    stp x9, x4, [x16, #80]
    ubfx x4, x10, #11, #46
    add x10, x23, x10, asr #57
    orr x9, x4, x10, lsl #46
    ubfx x4, x10, #18, #39
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #39
    fmov x23, d5
    add v11.2d, v23.2d, v23.2d
    umov x29, v5.d[1]
    add v27.2d, v27.2d, v29.2d
    ldp q28, q29, [x8, #224]
    stp x9, x4, [x16, #96]
    ubfx x4, x10, #25, #32
    ldp q19, q20, [x5, #592]
    add x10, x21, x10, asr #57
    shl v24.2d, v22.2d, #36
    ssra v11.2d, v22.2d, #28
    usra v7.2d, v24.2d, #7
    ext v25.16b, v10.16b, v11.16b, #8
    add v7.2d, v7.2d, v25.2d
    add v7.2d, v7.2d, v27.2d
    ldp q26, q27, [x8, #-352]
    fmov x21, d6
    orr x9, x4, x10, lsl #32
    ubfx x4, x10, #32, #25
    add x10, x22, x10, asr #57
    umov x22, v6.d[1]
    orr x4, x4, x10, lsl #25
    stp x9, x4, [x16, #112]
    ubfx x4, x10, #39, #18
    add x10, x23, x10, asr #57
    orr x9, x4, x10, lsl #18
    ubfx x4, x10, #46, #11
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #11
    fmov x23, d7
    umov x29, v7.d[1]
    stp x9, x4, [x16, #128]
    ubfx x4, x10, #53, #4
    add x10, x21, x10, asr #57
    umov x11, v11.d[1]
    sub x13, x3, #624
    ldp x21, x20, [x13, #96]
    add x14, x3, #960
    ldp x26, x27, [x14, #48]
    sub x26, x26, x21
    add x21, x21, x11
    sub x26, x26, x20
    bfi x4, x10, #4, #57
    add x10, x22, x10, asr #57
    ldp x22, x24, [x13, #112]
    sub x27, x27, x22
    sub x27, x27, x24
    add x22, x22, x20, lsl #1
    lsl x11, x24, #1
    add x22, x22, x26, asr #28
    orr x9, x4, x10, lsl #61
    ubfx x4, x10, #3, #54
    add x10, x23, x10, asr #57
    add x11, x11, x27, asr #28
    addp v15.2d, v12.2d, v13.2d
    uzp1 v2.2d, v12.2d, v13.2d
    orr x4, x4, x10, lsl #54
    uzp2 v16.2d, v12.2d, v13.2d
    ldp q12, q13, [x5, #624]
    sub v15.2d, v14.2d, v15.2d
    add v10.2d, v16.2d, v16.2d
    stp x9, x4, [x16, #144]
    ubfx x4, x10, #10, #47
    add x10, x29, x10, asr #57
    orr x9, x4, x10, lsl #47
    ubfx x4, x10, #17, #40
    add v26.2d, v26.2d, v28.2d
    shl v17.2d, v15.2d, #36
    addp v22.2d, v19.2d, v20.2d
    ssra v10.2d, v15.2d, #28
    uzp1 v3.2d, v19.2d, v20.2d
    usra v2.2d, v17.2d, #7
    uzp2 v23.2d, v19.2d, v20.2d
    ldp q19, q20, [x5, #656]
    ubfiz x20, x26, #29, #28
    add x21, x21, x20
    sub v22.2d, v21.2d, v22.2d
    ldp q14, q21, [x6, #272]
    add v11.2d, v23.2d, v23.2d
    ubfiz x24, x27, #29, #28
    ldp x26, x27, [x15, #-96]
    add x22, x22, x24
    ldp x20, x24, [x17, #-96]
    add x26, x26, x20
    ldp x23, x20, [x13, #128]
    add x27, x27, x24
    ldp x29, x24, [x13, #144]
    add x21, x21, x26
    add x22, x22, x27
    ldp x26, x27, [x14, #64]
    sub x26, x26, x23
    sub x27, x27, x29
    add x23, x23, x11
    sub x26, x26, x20
    sub x27, x27, x24
    add x29, x29, x20, lsl #1
    lsl x11, x24, #1
    add x29, x29, x26, asr #28
    add x11, x11, x27, asr #28
    mov v9.d[1], x11
    ext v18.16b, v9.16b, v10.16b, #8
    add v2.2d, v2.2d, v18.2d
    add v2.2d, v2.2d, v26.2d
    add v27.2d, v27.2d, v29.2d
    ldp q28, q29, [x8, #256]
    add x10, x21, x10, asr #57
    shl v24.2d, v22.2d, #36
    ssra v11.2d, v22.2d, #28
    usra v3.2d, v24.2d, #7
    ext v25.16b, v10.16b, v11.16b, #8
    add v3.2d, v3.2d, v25.2d
    add v3.2d, v3.2d, v27.2d
    ldp q26, q27, [x8, #-320]
    ubfiz x20, x26, #29, #28
    add x23, x23, x20
    ubfiz x24, x27, #29, #28
    ldp x26, x27, [x15, #-80]
    add x29, x29, x24
    ldp x20, x24, [x17, #-80]
    add x26, x26, x20
    add x27, x27, x24
    add x23, x23, x26
    add x29, x29, x27
    addp v15.2d, v12.2d, v13.2d
    uzp1 v4.2d, v12.2d, v13.2d
    uzp2 v16.2d, v12.2d, v13.2d
    ldp q12, q13, [x5, #688]
    sub v15.2d, v14.2d, v15.2d
    add v8.2d, v16.2d, v16.2d
    fmov x21, d2
    orr x4, x4, x10, lsl #40
    add v26.2d, v26.2d, v28.2d
    shl v17.2d, v15.2d, #36
    addp v22.2d, v19.2d, v20.2d
    ssra v8.2d, v15.2d, #28
    uzp1 v5.2d, v19.2d, v20.2d
    stp x9, x4, [x16, #160]
    ubfx x4, x10, #24, #33
    add x10, x22, x10, asr #57
    umov x22, v2.d[1]
    orr x9, x4, x10, lsl #33
    ubfx x4, x10, #31, #26
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #26
    usra v4.2d, v17.2d, #7
    uzp2 v23.2d, v19.2d, v20.2d
    ldp q19, q20, [x5, #720]
    ext v18.16b, v11.16b, v8.16b, #8
    add v4.2d, v4.2d, v18.2d
    add v4.2d, v4.2d, v26.2d
    sub v22.2d, v21.2d, v22.2d
    ldp q14, q21, [x6, #304]
    add v9.2d, v23.2d, v23.2d
    fmov x23, d3
    stp x9, x4, [x16, #176]
    ubfx x4, x10, #38, #19
    add x10, x29, x10, asr #57
    orr x9, x4, x10, lsl #19
    ubfx x4, x10, #45, #12
    umov x29, v3.d[1]
    add v27.2d, v27.2d, v29.2d
    ldp q28, q29, [x8, #288]
    add x10, x21, x10, asr #57
    shl v24.2d, v22.2d, #36
    ssra v9.2d, v22.2d, #28
    usra v5.2d, v24.2d, #7
    ext v25.16b, v8.16b, v9.16b, #8
    add v5.2d, v5.2d, v25.2d
    add v5.2d, v5.2d, v27.2d
    ldp q26, q27, [x8, #-288]
    addp v15.2d, v12.2d, v13.2d
    uzp1 v6.2d, v12.2d, v13.2d
    uzp2 v16.2d, v12.2d, v13.2d
    ldp q12, q13, [x5, #752]
    sub v15.2d, v14.2d, v15.2d
    add v10.2d, v16.2d, v16.2d
    fmov x21, d4
    orr x4, x4, x10, lsl #12
    add v26.2d, v26.2d, v28.2d
    shl v17.2d, v15.2d, #36
    addp v22.2d, v19.2d, v20.2d
    ssra v10.2d, v15.2d, #28
    uzp1 v7.2d, v19.2d, v20.2d
    usra v6.2d, v17.2d, #7
    uzp2 v23.2d, v19.2d, v20.2d
    ldp q19, q20, [x5, #784]
    stp x9, x4, [x16, #192]
    ubfx x4, x10, #52, #5
    add x10, x22, x10, asr #57
    umov x22, v4.d[1]
    bfi x4, x10, #5, #57
    add x10, x23, x10, asr #57
    orr x9, x4, x10, lsl #62
    ubfx x4, x10, #2, #55
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #55
    ext v18.16b, v9.16b, v10.16b, #8
    add v6.2d, v6.2d, v18.2d
    add v6.2d, v6.2d, v26.2d
    sub v22.2d, v21.2d, v22.2d
    ldp q14, q21, [x6, #336]
    fmov x23, d5
    add v11.2d, v23.2d, v23.2d
    umov x29, v5.d[1]
    add v27.2d, v27.2d, v29.2d
    ldp q28, q29, [x8, #320]
    stp x9, x4, [x16, #208]
    ubfx x4, x10, #9, #48
    add x10, x21, x10, asr #57
    shl v24.2d, v22.2d, #36
    ssra v11.2d, v22.2d, #28
    usra v7.2d, v24.2d, #7
    ext v25.16b, v10.16b, v11.16b, #8
    add v7.2d, v7.2d, v25.2d
    add v7.2d, v7.2d, v27.2d
    ldp q26, q27, [x8, #-256]
    addp v15.2d, v12.2d, v13.2d
    uzp1 v0.2d, v12.2d, v13.2d
    uzp2 v16.2d, v12.2d, v13.2d
    ldp q12, q13, [x5, #816]
    sub v15.2d, v14.2d, v15.2d
    add v8.2d, v16.2d, v16.2d
    fmov x21, d6
    add v26.2d, v26.2d, v28.2d
    orr x9, x4, x10, lsl #48
    ubfx x4, x10, #16, #41
    add x10, x22, x10, asr #57
    umov x22, v6.d[1]
    orr x4, x4, x10, lsl #41
    shl v17.2d, v15.2d, #36
    addp v22.2d, v19.2d, v20.2d
    ssra v8.2d, v15.2d, #28
    uzp1 v1.2d, v19.2d, v20.2d
    usra v0.2d, v17.2d, #7
    uzp2 v23.2d, v19.2d, v20.2d
    ldp q19, q20, [x5, #848]
    ext v18.16b, v11.16b, v8.16b, #8
    add v0.2d, v0.2d, v18.2d
    add v0.2d, v0.2d, v26.2d
    sub v22.2d, v21.2d, v22.2d
    ldp q14, q21, [x6, #368]
    add v9.2d, v23.2d, v23.2d
    stp x9, x4, [x16, #224]
    ubfx x4, x10, #23, #34
    add x10, x23, x10, asr #57
    orr x9, x4, x10, lsl #34
    ubfx x4, x10, #30, #27
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #27
    fmov x23, d7
    umov x29, v7.d[1]
    add v27.2d, v27.2d, v29.2d
    ldp q28, q29, [x8, #352]
    stp x9, x4, [x16, #240]
    ubfx x4, x10, #37, #20
    shl v24.2d, v22.2d, #36
    add x10, x21, x10, asr #57
    ssra v9.2d, v22.2d, #28
    usra v1.2d, v24.2d, #7
    ext v25.16b, v8.16b, v9.16b, #8
    add v1.2d, v1.2d, v25.2d
    add v1.2d, v1.2d, v27.2d
    ldp q26, q27, [x8, #-224]
    addp v15.2d, v12.2d, v13.2d
    uzp1 v2.2d, v12.2d, v13.2d
    uzp2 v16.2d, v12.2d, v13.2d
    sub v15.2d, v14.2d, v15.2d
    add v10.2d, v16.2d, v16.2d
    fmov x21, d0
    add v26.2d, v26.2d, v28.2d
    orr x9, x4, x10, lsl #20
    ubfx x4, x10, #44, #13
    add x10, x22, x10, asr #57
    umov x22, v0.d[1]
    ldp q12, q13, [x5, #944]
    ldr q14, [sp, #13520]
    orr x4, x4, x10, lsl #13
    shl v17.2d, v15.2d, #36
    addp v22.2d, v19.2d, v20.2d
    ssra v10.2d, v15.2d, #28
    uzp1 v3.2d, v19.2d, v20.2d
    usra v2.2d, v17.2d, #7
    uzp2 v23.2d, v19.2d, v20.2d
    ext v18.16b, v9.16b, v10.16b, #8
    add v2.2d, v2.2d, v18.2d
    add v2.2d, v2.2d, v26.2d
    sub v22.2d, v21.2d, v22.2d
    ldr q21, [sp, #6688]
    add v11.2d, v23.2d, v23.2d
    stp x9, x4, [x16, #256]
    ubfx x4, x10, #51, #6
    add x10, x23, x10, asr #57
    bfi x4, x10, #6, #57
    add x10, x29, x10, asr #57
    orr x9, x4, x10, lsl #63
    ubfx x4, x10, #1, #56
    fmov x23, d1
    umov x29, v1.d[1]
    add v27.2d, v27.2d, v29.2d
    ldp q28, q29, [x8, #416]
    add x10, x21, x10, asr #57
    ldp q19, q20, [x7, #0]
    shl v24.2d, v22.2d, #36
    ssra v11.2d, v22.2d, #28
    usra v3.2d, v24.2d, #7
    ext v25.16b, v10.16b, v11.16b, #8
    add v3.2d, v3.2d, v25.2d
    add v3.2d, v3.2d, v27.2d
    ldp q26, q27, [x8, #-160]
    fmov x21, d2
    orr x4, x4, x10, lsl #56
    stp x9, x4, [x16, #272]
    ubfx x4, x10, #8, #49
    add x10, x22, x10, asr #57
    umov x22, v2.d[1]
    orr x9, x4, x10, lsl #49
    ubfx x4, x10, #15, #42
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #42
    fmov x23, d3
    stp x9, x4, [x16, #288]
    ubfx x4, x10, #22, #35
    add x10, x29, x10, asr #57
    orr x9, x4, x10, lsl #35
    ubfx x4, x10, #29, #28
    umov x29, v3.d[1]
    add x10, x21, x10, asr #57
    umov x11, v11.d[1]
    sub x13, x3, #336
    ldp x21, x20, [x13, #192]
    add x14, x3, #1104
    ldp x26, x27, [x14, #96]
    sub x26, x26, x21
    add x21, x21, x11
    sub x26, x26, x20
    orr x4, x4, x10, lsl #28
    addp v15.2d, v12.2d, v13.2d
    uzp1 v6.2d, v12.2d, v13.2d
    uzp2 v16.2d, v12.2d, v13.2d
    ldp q12, q13, [x7, #32]
    sub v15.2d, v14.2d, v15.2d
    stp x9, x4, [x16, #304]
    ubfx x4, x10, #36, #21
    add x10, x22, x10, asr #57
    ldp x22, x24, [x13, #208]
    sub x27, x27, x22
    sub x27, x27, x24
    add x22, x22, x20, lsl #1
    lsl x11, x24, #1
    add x22, x22, x26, asr #28
    orr x9, x4, x10, lsl #21
    add x11, x11, x27, asr #28
    ubfx x4, x10, #43, #14
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #14
    add v10.2d, v16.2d, v16.2d
    add v26.2d, v26.2d, v28.2d
    stp x9, x4, [x16, #320]
    ubfx x4, x10, #50, #7
    add x10, x29, x10, asr #57
    orr x9, x4, x10, lsl #7
    shl v17.2d, v15.2d, #36
    addp v22.2d, v19.2d, v20.2d
    ssra v10.2d, v15.2d, #28
    uzp1 v7.2d, v19.2d, v20.2d
    usra v6.2d, v17.2d, #7
    uzp2 v23.2d, v19.2d, v20.2d
    ldp q19, q20, [x7, #64]
    ubfiz x20, x26, #29, #28
    add x21, x21, x20
    sub v22.2d, v21.2d, v22.2d
    ldp q14, q21, [x7, #432]
    add v11.2d, v23.2d, v23.2d
    ubfiz x24, x27, #29, #28
    ldp x26, x27, [x15, #96]
    add x22, x22, x24
    ldp x20, x24, [x17, #96]
    add x26, x26, x20
    ldp x23, x20, [x13, #224]
    add x27, x27, x24
    ldp x29, x24, [x13, #240]
    add x21, x21, x26
    add x22, x22, x27
    ldp x26, x27, [x14, #112]
    sub x26, x26, x23
    sub x27, x27, x29
    add x23, x23, x11
    sub x26, x26, x20
    sub x27, x27, x24
    add x29, x29, x20, lsl #1
    lsl x11, x24, #1
    add x29, x29, x26, asr #28
    add x11, x11, x27, asr #28
    mov v9.d[1], x11
    ext v18.16b, v9.16b, v10.16b, #8
    add v6.2d, v6.2d, v18.2d
    add v6.2d, v6.2d, v26.2d
    add v27.2d, v27.2d, v29.2d
    ldp q28, q29, [x8, #448]
    add x10, x21, x10, asr #57
    shl v24.2d, v22.2d, #36
    ssra v11.2d, v22.2d, #28
    usra v7.2d, v24.2d, #7
    ext v25.16b, v10.16b, v11.16b, #8
    add v7.2d, v7.2d, v25.2d
    add v7.2d, v7.2d, v27.2d
    ldp q26, q27, [x8, #-128]
    ubfiz x20, x26, #29, #28
    add x23, x23, x20
    ubfiz x24, x27, #29, #28
    ldp x26, x27, [x15, #112]
    add x29, x29, x24
    ldp x20, x24, [x17, #112]
    add x26, x26, x20
    add x27, x27, x24
    add x23, x23, x26
    add x29, x29, x27
    addp v15.2d, v12.2d, v13.2d
    uzp1 v0.2d, v12.2d, v13.2d
    uzp2 v16.2d, v12.2d, v13.2d
    ldp q12, q13, [x7, #96]
    sub v15.2d, v14.2d, v15.2d
    add v8.2d, v16.2d, v16.2d
    fmov x21, d6
    and x4, x10, #0x1ffffffffffffff
    add x10, x22, x10, asr #57
    umov x22, v6.d[1]
    orr x4, x4, x10, lsl #57
    add v26.2d, v26.2d, v28.2d
    shl v17.2d, v15.2d, #36
    addp v22.2d, v19.2d, v20.2d
    ssra v8.2d, v15.2d, #28
    uzp1 v1.2d, v19.2d, v20.2d
    usra v0.2d, v17.2d, #7
    uzp2 v23.2d, v19.2d, v20.2d
    ldp q19, q20, [x7, #128]
    stp x9, x4, [x16, #336]
    ubfx x4, x10, #7, #50
    add x10, x23, x10, asr #57
    orr x9, x4, x10, lsl #50
    ubfx x4, x10, #14, #43
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #43
    ext v18.16b, v11.16b, v8.16b, #8
    add v0.2d, v0.2d, v18.2d
    add v0.2d, v0.2d, v26.2d
    sub v22.2d, v21.2d, v22.2d
    ldp q14, q21, [x7, #464]
    fmov x23, d7
    add v9.2d, v23.2d, v23.2d
    umov x29, v7.d[1]
    add v27.2d, v27.2d, v29.2d
    ldp q28, q29, [x8, #480]
    stp x9, x4, [x16, #352]
    ubfx x4, x10, #21, #36
    add x10, x21, x10, asr #57
    shl v24.2d, v22.2d, #36
    ssra v9.2d, v22.2d, #28
    usra v1.2d, v24.2d, #7
    ext v25.16b, v8.16b, v9.16b, #8
    add v1.2d, v1.2d, v25.2d
    add v1.2d, v1.2d, v27.2d
    ldp q26, q27, [x8, #-96]
    addp v15.2d, v12.2d, v13.2d
    uzp1 v2.2d, v12.2d, v13.2d
    uzp2 v16.2d, v12.2d, v13.2d
    ldp q12, q13, [x7, #160]
    sub v15.2d, v14.2d, v15.2d
    add v10.2d, v16.2d, v16.2d
    fmov x21, d0
    add v26.2d, v26.2d, v28.2d
    orr x9, x4, x10, lsl #36
    ubfx x4, x10, #28, #29
    add x10, x22, x10, asr #57
    umov x22, v0.d[1]
    orr x4, x4, x10, lsl #29
    shl v17.2d, v15.2d, #36
    addp v22.2d, v19.2d, v20.2d
    ssra v10.2d, v15.2d, #28
    uzp1 v3.2d, v19.2d, v20.2d
    usra v2.2d, v17.2d, #7
    uzp2 v23.2d, v19.2d, v20.2d
    ldp q19, q20, [x7, #192]
    ext v18.16b, v9.16b, v10.16b, #8
    add v2.2d, v2.2d, v18.2d
    add v2.2d, v2.2d, v26.2d
    sub v22.2d, v21.2d, v22.2d
    ldp q14, q21, [x7, #496]
    add v11.2d, v23.2d, v23.2d
    stp x9, x4, [x16, #368]
    ubfx x4, x10, #35, #22
    add x10, x23, x10, asr #57
    orr x9, x4, x10, lsl #22
    ubfx x4, x10, #42, #15
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #15
    fmov x23, d1
    umov x29, v1.d[1]
    add v27.2d, v27.2d, v29.2d
    ldp q28, q29, [x8, #512]
    stp x9, x4, [x16, #384]
    ubfx x4, x10, #49, #8
    shl v24.2d, v22.2d, #36
    add x10, x21, x10, asr #57
    ssra v11.2d, v22.2d, #28
    usra v3.2d, v24.2d, #7
    ext v25.16b, v10.16b, v11.16b, #8
    add v3.2d, v3.2d, v25.2d
    add v3.2d, v3.2d, v27.2d
    ldp q26, q27, [x8, #-64]
    addp v15.2d, v12.2d, v13.2d
    uzp1 v4.2d, v12.2d, v13.2d
    uzp2 v16.2d, v12.2d, v13.2d
    ldp q12, q13, [x7, #224]
    sub v15.2d, v14.2d, v15.2d
    add v8.2d, v16.2d, v16.2d
    fmov x21, d2
    add v26.2d, v26.2d, v28.2d
    orr x9, x4, x10, lsl #8
    ubfx x4, x10, #56, #1
    add x10, x22, x10, asr #57
    umov x22, v2.d[1]
    bfi x4, x10, #1, #57
    add x10, x23, x10, asr #57
    shl v17.2d, v15.2d, #36
    orr x4, x4, x10, lsl #58
    addp v22.2d, v19.2d, v20.2d
    ssra v8.2d, v15.2d, #28
    uzp1 v5.2d, v19.2d, v20.2d
    usra v4.2d, v17.2d, #7
    uzp2 v23.2d, v19.2d, v20.2d
    ldr q19, [sp, #6528]
    ext v18.16b, v11.16b, v8.16b, #8
    add v4.2d, v4.2d, v18.2d
    add v4.2d, v4.2d, v26.2d
    sub v22.2d, v21.2d, v22.2d
    ldp q14, q21, [x7, #528]
    fmov x23, d3
    add v9.2d, v23.2d, v23.2d
    stp x9, x4, [x16, #400]
    ubfx x4, x10, #6, #51
    add x10, x29, x10, asr #57
    orr x9, x4, x10, lsl #51
    ubfx x4, x10, #13, #44
    umov x29, v3.d[1]
    add x10, x21, x10, asr #57
    add v27.2d, v27.2d, v29.2d
    ldp q28, q29, [x8, #544]
    shl v24.2d, v22.2d, #36
    ssra v9.2d, v22.2d, #28
    usra v5.2d, v24.2d, #7
    ext v25.16b, v8.16b, v9.16b, #8
    add v5.2d, v5.2d, v25.2d
    add v5.2d, v5.2d, v27.2d
    ldp q26, q27, [x8, #-32]
    addp v15.2d, v12.2d, v13.2d
    uzp2 v16.2d, v12.2d, v13.2d
    orr x4, x4, x10, lsl #44
    fmov x21, d4
    sub v15.2d, v14.2d, v15.2d
    uzp1 v6.2d, v12.2d, v13.2d
    add v10.2d, v16.2d, v16.2d
    stp x9, x4, [x16, #416]
    ubfx x4, x10, #20, #37
    add x10, x22, x10, asr #57
    orr x9, x4, x10, lsl #37
    ubfx x4, x10, #27, #30
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #30
    umov x22, v4.d[1]
    stp x9, x4, [x16, #432]
    ubfx x4, x10, #34, #23
    add x10, x29, x10, asr #57
    orr x9, x4, x10, lsl #23
    shl v17.2d, v15.2d, #36
    ssra v10.2d, v15.2d, #28
    ubfx x4, x10, #41, #16
    add v26.2d, v26.2d, v28.2d
    usra v6.2d, v17.2d, #7
    addp v22.2d, v19.2d, v31.2d
    ext v18.16b, v9.16b, v10.16b, #8
    add v6.2d, v6.2d, v18.2d
    add v6.2d, v6.2d, v26.2d
    uzp2 v23.2d, v19.2d, v31.2d
    fmov x23, d5
    sub v22.2d, v21.2d, v22.2d
    add x10, x21, x10, asr #57
    umov x29, v5.d[1]
    uzp1 v7.2d, v19.2d, v31.2d
    add v11.2d, v23.2d, v23.2d
    shl v24.2d, v22.2d, #36
    add v27.2d, v27.2d, v29.2d
    ssra v11.2d, v22.2d, #28
    usra v7.2d, v24.2d, #7
    ext v25.16b, v10.16b, v11.16b, #8
    add v7.2d, v7.2d, v25.2d
    add v7.2d, v7.2d, v27.2d
    orr x4, x4, x10, lsl #16
    stp x9, x4, [x16, #448]
    ubfx x4, x10, #48, #9
    add x10, x22, x10, asr #57
    orr x9, x4, x10, lsl #9
    fmov x21, d6
    ubfx x4, x10, #55, #2
    add x10, x23, x10, asr #57
    umov x22, v6.d[1]
    bfi x4, x10, #2, #57
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #59
    stp x9, x4, [x16, #464]
    ubfx x4, x10, #5, #52
    fmov x23, d7
    add x10, x21, x10, asr #57
    umov x29, v7.d[1]
    orr x9, x4, x10, lsl #52
    ubfx x4, x10, #12, #45
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #45
    mov x11, #16777216
    stp x9, x4, [x16, #480]
    ubfx x4, x10, #19, #38
    add x10, x23, x10, asr #57
    orr x9, x4, x10, lsl #38
    ubfx x4, x10, #26, #31
    add x10, x29, x10, asr #57
    asr x7, x10, #33
    add x7, x7, x11
    orr x4, x4, x10, lsl #31
    stp x9, x4, [x16, #496]
    ret
.text
.p2align 5
.Lwk_local_difference_pack:
    ldr q16, [x23, #128]
    ldr q17, [x2, #128]
    ldp q8, q9, [x23, #0]
    movi v0.4s, #0
    ldp q24, q25, [x2, #0]
    add x1, x23, #1584
    sub v16.4s, v16.4s, v17.4s
    ldr q17, [x2, #272]
    adr x3, .Lwk_difference_radix
    ldp q30, q31, [x3]
    ldr q29, [x3, #48]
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
    movi v4.4s, #0
    add x17, x17, x8
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    add x15, x15, x10, asr #57
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-240]
    add x14, x14, x0, asr #29
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    add x15, x15, x6
    add x11, x11, x7
    ldp x6, x7, [x4, #-224]
    srshl v1.4s, v16.4s, v30.4s
    ldr q16, [x23, #272]
    sub v16.4s, v16.4s, v17.4s
    ldr q17, [x2, #416]
    add x20, x20, x22
    ldp x8, x22, [x5, #-112]
    sub x16, x20, x15
    ldp x17, x20, [x26, #-112]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    add x21, x15, x14, asr #28
    ldp x15, x13, [x24, #-224]
    srshl v2.4s, v16.4s, v30.4s
    ldr q16, [x23, #416]
    sub v16.4s, v16.4s, v17.4s
    ldr q17, [x23, #704]
    ldp q10, q11, [x23, #144]
    add x12, x12, x21, asr #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    add x15, x15, x6
    sub v8.4s, v8.4s, v24.4s
    add x13, x13, x7
    ldp x6, x7, [x4, #-208]
    sub v9.4s, v9.4s, v25.4s
    ldp q24, q25, [x23, #576]
    srshl v3.4s, v16.4s, v30.4s
    ldr q16, [x2, #704]
    sub v16.4s, v16.4s, v17.4s
    ldr q17, [x23, #848]
    add x17, x17, x8
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-208]
    add x14, x14, x0, asr #29
    srshl v5.4s, v16.4s, v30.4s
    ldr q16, [x2, #848]
    sub v16.4s, v16.4s, v17.4s
    ldr q17, [x23, #992]
    add x15, x15, x6
    add x11, x11, x7
    ldp x6, x7, [x4, #-192]
    add x20, x20, x22
    ldp x8, x22, [x5, #-96]
    srshl v6.4s, v16.4s, v30.4s
    ldr q16, [x2, #992]
    sub v16.4s, v16.4s, v17.4s
    sub x16, x20, x15
    ldp x17, x20, [x26, #-96]
    ldp q18, q19, [x2, #720]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    add x21, x15, x14, asr #28
    ldp x15, x13, [x24, #-192]
    add x12, x12, x21, asr #29
    srshl v7.4s, v16.4s, v30.4s
    ldp q16, q17, [x2, #576]
    sub v16.4s, v16.4s, v24.4s
    sub v17.4s, v17.4s, v25.4s
    ldp q24, q25, [x2, #144]
    add x15, x15, x6
    add x13, x13, x7
    ldp x6, x7, [x4, #-176]
    add x17, x17, x8
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    srshl v26.4s, v8.4s, v30.4s
    stp x28, x29, [x27, #-128]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    sub x14, x16, x13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-176]
    ext v27.16b, v0.16b, v26.16b, #12
    mls v8.4s, v26.4s, v31.4s
    add v8.4s, v8.4s, v27.4s
    add x14, x14, x0, asr #29
    add x15, x15, x6
    srshl v0.4s, v9.4s, v30.4s
    add x11, x11, x7
    ldp x6, x7, [x4, #-160]
    ldp q12, q13, [x23, #288]
    ext v28.16b, v26.16b, v0.16b, #12
    add x20, x20, x22
    ldp x8, x22, [x5, #-80]
    mls v9.4s, v0.4s, v31.4s
    add v9.4s, v9.4s, v28.4s
    sub x16, x20, x15
    ldp x17, x20, [x26, #-80]
    sub v10.4s, v10.4s, v24.4s
    add x15, x15, x13, lsl #1
    sub v11.4s, v11.4s, v25.4s
    ldp q24, q25, [x23, #720]
    stp q8, q9, [x23, #0]
    sub x12, x16, x11
    add x21, x15, x14, asr #28
    ldp x15, x13, [x24, #-160]
    add x12, x12, x21, asr #29
    add x15, x15, x6
    add x13, x13, x7
    ldp x6, x7, [x4, #-144]
    srshl v26.4s, v16.4s, v30.4s
    add x17, x17, x8
    ext v27.16b, v4.16b, v26.16b, #12
    sub x16, x17, x15
    mls v16.4s, v26.4s, v31.4s
    add v16.4s, v16.4s, v27.4s
    add x15, x15, x11, lsl #1
    stp x28, x29, [x27, #-112]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    sub x14, x16, x13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-144]
    srshl v4.4s, v17.4s, v30.4s
    ldp q20, q21, [x2, #864]
    add x14, x14, x0, asr #29
    ext v28.16b, v26.16b, v4.16b, #12
    mls v17.4s, v4.4s, v31.4s
    add v17.4s, v17.4s, v28.4s
    add x15, x15, x6
    sub v18.4s, v18.4s, v24.4s
    add x11, x11, x7
    ldp x6, x7, [x4, #-128]
    sub v19.4s, v19.4s, v25.4s
    ldp q24, q25, [x2, #288]
    stp q16, q17, [x23, #576]
    add x20, x20, x22
    ldp x8, x22, [x5, #-64]
    sub x16, x20, x15
    ldp x17, x20, [x26, #-64]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    add x21, x15, x14, asr #28
    ldp x15, x13, [x24, #-128]
    add x12, x12, x21, asr #29
    srshl v26.4s, v10.4s, v30.4s
    ext v27.16b, v1.16b, v26.16b, #12
    add x15, x15, x6
    mls v10.4s, v26.4s, v31.4s
    add v10.4s, v10.4s, v27.4s
    add x13, x13, x7
    ldp x6, x7, [x4, #-112]
    add x17, x17, x8
    srshl v1.4s, v11.4s, v30.4s
    sub x16, x17, x15
    ldp q14, q15, [x23, #432]
    add x15, x15, x11, lsl #1
    ext v28.16b, v26.16b, v1.16b, #12
    stp x28, x29, [x27, #-96]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    sub x14, x16, x13
    mls v11.4s, v1.4s, v31.4s
    add v11.4s, v11.4s, v28.4s
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-112]
    sub v12.4s, v12.4s, v24.4s
    add x14, x14, x0, asr #29
    sub v13.4s, v13.4s, v25.4s
    ldp q24, q25, [x23, #864]
    stp q10, q11, [x23, #144]
    add x15, x15, x6
    add x11, x11, x7
    ldp x6, x7, [x4, #-96]
    add x20, x20, x22
    ldp x8, x22, [x5, #-48]
    sub x16, x20, x15
    ldp x17, x20, [x26, #-48]
    srshl v26.4s, v18.4s, v30.4s
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ext v27.16b, v5.16b, v26.16b, #12
    add x21, x15, x14, asr #28
    ldp x15, x13, [x24, #-96]
    mls v18.4s, v26.4s, v31.4s
    add v18.4s, v18.4s, v27.4s
    add x12, x12, x21, asr #29
    srshl v5.4s, v19.4s, v30.4s
    add x15, x15, x6
    ldp q22, q23, [x2, #1008]
    add x13, x13, x7
    ldp x6, x7, [x4, #-80]
    ext v28.16b, v26.16b, v5.16b, #12
    add x17, x17, x8
    mls v19.4s, v5.4s, v31.4s
    add v19.4s, v19.4s, v28.4s
    sub x16, x17, x15
    sub v20.4s, v20.4s, v24.4s
    add x15, x15, x11, lsl #1
    sub v21.4s, v21.4s, v25.4s
    ldp q24, q25, [x2, #432]
    stp x28, x29, [x27, #-80]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    stp q18, q19, [x23, #720]
    sub x14, x16, x13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-80]
    add x14, x14, x0, asr #29
    add x15, x15, x6
    add x11, x11, x7
    ldp x6, x7, [x4, #-64]
    srshl v26.4s, v12.4s, v30.4s
    add x20, x20, x22
    ldp x8, x22, [x5, #-32]
    ext v27.16b, v2.16b, v26.16b, #12
    sub x16, x20, x15
    ldp x17, x20, [x26, #-32]
    mls v12.4s, v26.4s, v31.4s
    add v12.4s, v12.4s, v27.4s
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    add x21, x15, x14, asr #28
    ldp x15, x13, [x24, #-64]
    srshl v2.4s, v13.4s, v30.4s
    add x12, x12, x21, asr #29
    ext v28.16b, v26.16b, v2.16b, #12
    mls v13.4s, v2.4s, v31.4s
    add v13.4s, v13.4s, v28.4s
    add x15, x15, x6
    sub v14.4s, v14.4s, v24.4s
    add x13, x13, x7
    ldp x6, x7, [x4, #-48]
    sub v15.4s, v15.4s, v25.4s
    ldp q24, q25, [x23, #1008]
    stp q12, q13, [x23, #288]
    add x17, x17, x8
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    stp x28, x29, [x27, #-64]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    sub x14, x16, x13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-48]
    add x14, x14, x0, asr #29
    srshl v26.4s, v20.4s, v30.4s
    ext v27.16b, v6.16b, v26.16b, #12
    add x15, x15, x6
    add x11, x11, x7
    ldp x6, x7, [x4, #-32]
    mls v20.4s, v26.4s, v31.4s
    add v20.4s, v20.4s, v27.4s
    add x20, x20, x22
    ldp x8, x22, [x5, #-16]
    sub x16, x20, x15
    ldp x17, x20, [x26, #-16]
    srshl v6.4s, v21.4s, v30.4s
    ext v28.16b, v26.16b, v6.16b, #12
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    mls v21.4s, v6.4s, v31.4s
    add v21.4s, v21.4s, v28.4s
    add x21, x15, x14, asr #28
    ldp x15, x13, [x24, #-32]
    sub v22.4s, v22.4s, v24.4s
    add x12, x12, x21, asr #29
    sub v23.4s, v23.4s, v25.4s
    stp q20, q21, [x23, #864]
    add x15, x15, x6
    add x13, x13, x7
    ldp x6, x7, [x4, #-16]
    add x17, x17, x8
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    stp x28, x29, [x27, #-48]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    srshl v26.4s, v14.4s, v30.4s
    sub x14, x16, x13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-16]
    ext v27.16b, v3.16b, v26.16b, #12
    add x14, x14, x0, asr #29
    mls v14.4s, v26.4s, v31.4s
    add v14.4s, v14.4s, v27.4s
    add x15, x15, x6
    srshl v3.4s, v15.4s, v30.4s
    add x11, x11, x7
    ldp x6, x7, [x4, #0]
    addp v24.4s, v8.4s, v16.4s
    ext v28.16b, v26.16b, v3.16b, #12
    add x20, x20, x22
    ldp x8, x22, [x5, #0]
    addp v25.4s, v9.4s, v17.4s
    mls v15.4s, v3.4s, v31.4s
    add v15.4s, v15.4s, v28.4s
    sub x16, x20, x15
    ldp x17, x20, [x26, #0]
    add x15, x15, x13, lsl #1
    stp q14, q15, [x23, #432]
    sub x12, x16, x11
    add x21, x15, x14, asr #28
    ldp x15, x13, [x24, #0]
    add x12, x12, x21, asr #29
    add x15, x15, x6
    add x13, x13, x7
    ldp x6, x7, [x4, #16]
    srshl v26.4s, v22.4s, v30.4s
    add x17, x17, x8
    ext v27.16b, v7.16b, v26.16b, #12
    sub x16, x17, x15
    mls v22.4s, v26.4s, v31.4s
    add v22.4s, v22.4s, v27.4s
    add x15, x15, x11, lsl #1
    stp x28, x29, [x27, #-32]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    sub x14, x16, x13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #16]
    srshl v7.4s, v23.4s, v30.4s
    add x14, x14, x0, asr #29
    ext v28.16b, v26.16b, v7.16b, #12
    sub v26.4s, v18.4s, v16.4s
    mls v23.4s, v7.4s, v31.4s
    add v23.4s, v23.4s, v28.4s
    add x15, x15, x6
    add x11, x11, x7
    sub v27.4s, v19.4s, v17.4s
    add x20, x20, x22
    ldp x8, x22, [x5, #16]
    stp q22, q23, [x23, #1008]
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    add x21, x15, x14, asr #28
    add x12, x12, x21, asr #29
    stp q24, q25, [x25, #0]
    addp v24.4s, v10.4s, v18.4s
    addp v25.4s, v11.4s, v19.4s
    add x24, x23, #2, lsl #12
    add x24, x24, #2576
    ldp x15, x13, [x24, #-256]
    stp q24, q25, [x25, #144]
    addp v24.4s, v12.4s, v20.4s
    addp v25.4s, v13.4s, v21.4s
    add x26, x24, #2032
    ldp x17, x20, [x26, #-128]
    add x17, x17, x8
    sub x16, x17, x15
    stp q24, q25, [x25, #288]
    addp v24.4s, v14.4s, v22.4s
    addp v25.4s, v15.4s, v23.4s
    add x15, x15, x11, lsl #1
    stp x28, x29, [x27, #-16]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    sub x14, x16, x13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-240]
    add x14, x14, x0, asr #29
    stp q24, q25, [x25, #432]
    sub v24.4s, v10.4s, v8.4s
    sub v25.4s, v11.4s, v9.4s
    add x20, x20, x22
    ldp x8, x22, [x5, #32]
    sub x16, x20, x15
    ldp x17, x20, [x26, #-112]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    add x21, x15, x14, asr #28
    ldp x15, x13, [x24, #-224]
    str q24, [x23, #1152]
    addp v24.4s, v24.4s, v26.4s
    add x12, x12, x21, asr #29
    sub v8.4s, v12.4s, v8.4s
    str q25, [x23, #1168]
    addp v25.4s, v25.4s, v27.4s
    sub v16.4s, v20.4s, v16.4s
    str q26, [x23, #1872]
    sub v26.4s, v22.4s, v20.4s
    add x17, x17, x8
    str q27, [x23, #1888]
    sub v27.4s, v23.4s, v21.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    stp q24, q25, [x25, #576]
    sub v24.4s, v14.4s, v12.4s
    sub v25.4s, v15.4s, v13.4s
    stp x28, x29, [x27, #0]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    sub x14, x16, x13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-208]
    add x14, x14, x0, asr #29
    add x20, x20, x22
    ldp x8, x22, [x5, #48]
    sub x16, x20, x15
    ldp x17, x20, [x26, #-96]
    sub v9.4s, v13.4s, v9.4s
    add x15, x15, x13, lsl #1
    sub v17.4s, v21.4s, v17.4s
    str q24, [x23, #1296]
    addp v24.4s, v24.4s, v26.4s
    sub x12, x16, x11
    add x21, x15, x14, asr #28
    ldp x15, x13, [x24, #-192]
    str q25, [x23, #1312]
    addp v25.4s, v25.4s, v27.4s
    add x12, x12, x21, asr #29
    str q26, [x23, #2016]
    uzp1 v26.4s, v9.4s, v17.4s
    srshr v26.4s, v26.4s, #29
    str q27, [x23, #2032]
    zip1 v27.4s, v26.4s, v26.4s
    add x17, x17, x8
    zip2 v26.4s, v26.4s, v26.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    stp q24, q25, [x25, #720]
    uzp1 v24.4s, v8.4s, v16.4s
    srshr v24.4s, v24.4s, #29
    zip1 v25.4s, v24.4s, v24.4s
    zip2 v24.4s, v24.4s, v24.4s
    add x20, x20, x22
    ldp x8, x22, [x5, #64]
    stp x28, x29, [x27, #16]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    sub x14, x16, x13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-176]
    add x14, x14, x0, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #-80]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    add x21, x15, x14, asr #28
    ldp x15, x13, [x24, #-160]
    sub v10.4s, v14.4s, v10.4s
    mls v8.4s, v25.4s, v29.4s
    sub v18.4s, v22.4s, v18.4s
    add x12, x12, x21, asr #29
    mls v16.4s, v24.4s, v29.4s
    addp v12.4s, v8.4s, v16.4s
    uzp1 v24.4s, v10.4s, v18.4s
    add x17, x17, x8
    uzp2 v25.4s, v10.4s, v18.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    add x20, x20, x22
    ldp x8, x22, [x5, #80]
    mls v9.4s, v27.4s, v29.4s
    stp x28, x29, [x27, #32]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    sub x14, x16, x13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-144]
    add x14, x14, x0, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #-64]
    mls v17.4s, v26.4s, v29.4s
    addp v13.4s, v9.4s, v17.4s
    add x15, x15, x13, lsl #1
    sub v11.4s, v15.4s, v11.4s
    sub x12, x16, x11
    add x21, x15, x14, asr #28
    ldp x15, x13, [x24, #-128]
    sub v19.4s, v23.4s, v19.4s
    str q8, [x23, #1440]
    uzp1 v26.4s, v11.4s, v19.4s
    str q9, [x23, #1456]
    add x12, x12, x21, asr #29
    uzp2 v27.4s, v11.4s, v19.4s
    str q16, [x23, #2160]
    add x17, x17, x8
    str q17, [x23, #2176]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    stp q12, q13, [x25, #864]
    add x20, x20, x22
    ldp x8, x22, [x5, #96]
    ssra v24.4s, v25.4s, #13
    srshr v24.4s, v24.4s, #29
    zip1 v25.4s, v24.4s, v24.4s
    zip2 v24.4s, v24.4s, v24.4s
    stp x28, x29, [x27, #48]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    sub x14, x16, x13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-112]
    add x14, x14, x0, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #-48]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    add x21, x15, x14, asr #28
    ldp x15, x13, [x24, #-96]
    mls v10.4s, v25.4s, v29.4s
    add x12, x12, x21, asr #29
    mls v18.4s, v24.4s, v29.4s
    addp v14.4s, v10.4s, v18.4s
    ldp q24, q25, [x2, #32]
    add x17, x17, x8
    sub v8.4s, v10.4s, v8.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub v16.4s, v18.4s, v16.4s
    ssra v26.4s, v27.4s, #13
    srshr v26.4s, v26.4s, #29
    zip1 v27.4s, v26.4s, v26.4s
    zip2 v26.4s, v26.4s, v26.4s
    add x20, x20, x22
    ldp x8, x22, [x5, #112]
    addp v12.4s, v8.4s, v16.4s
    stp x28, x29, [x27, #64]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    sub x14, x16, x13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-80]
    add x14, x14, x0, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #-32]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    mls v11.4s, v27.4s, v29.4s
    sub v9.4s, v11.4s, v9.4s
    add x21, x15, x14, asr #28
    ldp x15, x13, [x24, #-64]
    mls v19.4s, v26.4s, v29.4s
    addp v15.4s, v11.4s, v19.4s
    sub v17.4s, v19.4s, v17.4s
    addp v13.4s, v9.4s, v17.4s
    add x12, x12, x21, asr #29
    str q10, [x23, #1584]
    add x17, x17, x8
    sub x16, x17, x15
    str q11, [x23, #1600]
    ldp q10, q11, [x23, #176]
    add x15, x15, x11, lsl #1
    str q18, [x23, #2304]
    str q19, [x23, #2320]
    stp q14, q15, [x25, #1008]
    add x20, x20, x22
    ldp x8, x22, [x5, #128]
    str q8, [x23, #1728]
    stp x28, x29, [x27, #80]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    sub x14, x16, x13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-48]
    add x14, x14, x0, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #-16]
    str q9, [x23, #1744]
    ldp q8, q9, [x23, #32]
    sub v8.4s, v8.4s, v24.4s
    sub v9.4s, v9.4s, v25.4s
    ldp q24, q25, [x23, #608]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    add x21, x15, x14, asr #28
    ldp x15, x13, [x24, #-32]
    add x12, x12, x21, asr #29
    str q16, [x23, #2448]
    str q17, [x23, #2464]
    ldp q16, q17, [x2, #608]
    add x17, x17, x8
    ldp q18, q19, [x2, #752]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub v16.4s, v16.4s, v24.4s
    str q12, [x25, #2016]
    sub v17.4s, v17.4s, v25.4s
    ldp q24, q25, [x2, #176]
    str q13, [x25, #2032]
    add x20, x20, x22
    ldp x8, x22, [x5, #144]
    stp x28, x29, [x27, #96]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    sub x14, x16, x13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-16]
    add x14, x14, x0, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #0]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    srshl v26.4s, v8.4s, v30.4s
    add x21, x15, x14, asr #28
    ldp x15, x13, [x24, #0]
    ext v27.16b, v0.16b, v26.16b, #12
    add x12, x12, x21, asr #29
    mls v8.4s, v26.4s, v31.4s
    add v8.4s, v8.4s, v27.4s
    add x17, x17, x8
    sub x16, x17, x15
    srshl v0.4s, v9.4s, v30.4s
    add x15, x15, x11, lsl #1
    ldp q12, q13, [x23, #320]
    ext v28.16b, v26.16b, v0.16b, #12
    mls v9.4s, v0.4s, v31.4s
    add v9.4s, v9.4s, v28.4s
    sub v10.4s, v10.4s, v24.4s
    sub v11.4s, v11.4s, v25.4s
    ldp q24, q25, [x23, #752]
    stp q8, q9, [x23, #32]
    add x20, x20, x22
    stp x28, x29, [x27, #112]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    sub x14, x16, x13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #16]
    add x14, x14, x0, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #16]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    add x21, x15, x14, asr #28
    ldp x15, x13, [x24, #32]
    srshl v26.4s, v16.4s, v30.4s
    add x12, x12, x21, asr #29
    ext v27.16b, v4.16b, v26.16b, #12
    add x4, x9, #2, lsl #12
    mls v16.4s, v26.4s, v31.4s
    add v16.4s, v16.4s, v27.4s
    add x4, x4, #4016
    add x5, x4, #1312
    ldp x8, x22, [x5, #-128]
    srshl v4.4s, v17.4s, v30.4s
    add x17, x17, x8
    ldp q20, q21, [x2, #896]
    ext v28.16b, v26.16b, v4.16b, #12
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    mls v17.4s, v4.4s, v31.4s
    add v17.4s, v17.4s, v28.4s
    sub v18.4s, v18.4s, v24.4s
    sub v19.4s, v19.4s, v25.4s
    ldp q24, q25, [x2, #320]
    stp q16, q17, [x23, #608]
    add x20, x20, x22
    ldp x8, x22, [x5, #-112]
    stp x28, x29, [x27, #128]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    sub x14, x16, x13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #48]
    add x14, x14, x0, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #32]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    srshl v26.4s, v10.4s, v30.4s
    add x21, x15, x14, asr #28
    ldp x15, x13, [x24, #64]
    ext v27.16b, v1.16b, v26.16b, #12
    add x12, x12, x21, asr #29
    mls v10.4s, v26.4s, v31.4s
    add v10.4s, v10.4s, v27.4s
    add x17, x17, x8
    sub x16, x17, x15
    srshl v1.4s, v11.4s, v30.4s
    add x15, x15, x11, lsl #1
    ldp q14, q15, [x23, #464]
    ext v28.16b, v26.16b, v1.16b, #12
    mls v11.4s, v1.4s, v31.4s
    add v11.4s, v11.4s, v28.4s
    sub v12.4s, v12.4s, v24.4s
    sub v13.4s, v13.4s, v25.4s
    ldp q24, q25, [x23, #896]
    stp q10, q11, [x23, #176]
    add x20, x20, x22
    ldp x8, x22, [x5, #-96]
    stp x28, x29, [x27, #144]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    sub x14, x16, x13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #80]
    add x14, x14, x0, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #48]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    add x21, x15, x14, asr #28
    ldp x15, x13, [x24, #96]
    srshl v26.4s, v18.4s, v30.4s
    add x12, x12, x21, asr #29
    ext v27.16b, v5.16b, v26.16b, #12
    mls v18.4s, v26.4s, v31.4s
    add v18.4s, v18.4s, v27.4s
    add x17, x17, x8
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    srshl v5.4s, v19.4s, v30.4s
    ldr q22, [x2, #1040]
    ext v28.16b, v26.16b, v5.16b, #12
    ldr q23, [x2, #1056]
    mls v19.4s, v5.4s, v31.4s
    add v19.4s, v19.4s, v28.4s
    sub v20.4s, v20.4s, v24.4s
    sub v21.4s, v21.4s, v25.4s
    ldp q24, q25, [x2, #464]
    stp q18, q19, [x23, #752]
    add x20, x20, x22
    ldp x8, x22, [x5, #-80]
    stp x28, x29, [x27, #160]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    sub x14, x16, x13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #112]
    add x14, x14, x0, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #64]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    add x21, x15, x14, asr #28
    ldp x15, x13, [x24, #128]
    add x12, x12, x21, asr #29
    srshl v26.4s, v12.4s, v30.4s
    ext v27.16b, v2.16b, v26.16b, #12
    add x17, x17, x8
    sub x16, x17, x15
    mls v12.4s, v26.4s, v31.4s
    add v12.4s, v12.4s, v27.4s
    add x15, x15, x11, lsl #1
    srshl v2.4s, v13.4s, v30.4s
    ext v28.16b, v26.16b, v2.16b, #12
    mls v13.4s, v2.4s, v31.4s
    add v13.4s, v13.4s, v28.4s
    sub v14.4s, v14.4s, v24.4s
    add x20, x20, x22
    ldp x8, x22, [x5, #-64]
    sub v15.4s, v15.4s, v25.4s
    ldp q24, q25, [x1, #-544]
    stp q12, q13, [x23, #320]
    stp x28, x29, [x27, #176]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    sub x14, x16, x13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #144]
    add x14, x14, x0, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #80]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    add x21, x15, x14, asr #28
    ldp x15, x13, [x24, #160]
    add x12, x12, x21, asr #29
    srshl v26.4s, v20.4s, v30.4s
    add x17, x17, x8
    ext v27.16b, v6.16b, v26.16b, #12
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    mls v20.4s, v26.4s, v31.4s
    add v20.4s, v20.4s, v27.4s
    srshl v6.4s, v21.4s, v30.4s
    ext v28.16b, v26.16b, v6.16b, #12
    mls v21.4s, v6.4s, v31.4s
    add v21.4s, v21.4s, v28.4s
    add x20, x20, x22
    ldp x8, x22, [x5, #-48]
    sub v22.4s, v22.4s, v24.4s
    stp x28, x29, [x27, #192]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    sub x14, x16, x13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #176]
    add x14, x14, x0, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #96]
    stp q20, q21, [x23, #896]
    add x15, x15, x13, lsl #1
    sub v23.4s, v23.4s, v25.4s
    sub x12, x16, x11
    add x21, x15, x14, asr #28
    ldp x15, x13, [x24, #192]
    add x12, x12, x21, asr #29
    add x17, x17, x8
    srshl v26.4s, v14.4s, v30.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    ext v27.16b, v3.16b, v26.16b, #12
    mls v14.4s, v26.4s, v31.4s
    add v14.4s, v14.4s, v27.4s
    srshl v3.4s, v15.4s, v30.4s
    ext v28.16b, v26.16b, v3.16b, #12
    add x20, x20, x22
    ldp x8, x22, [x5, #-32]
    addp v24.4s, v8.4s, v16.4s
    mls v15.4s, v3.4s, v31.4s
    add v15.4s, v15.4s, v28.4s
    addp v25.4s, v9.4s, v17.4s
    stp x28, x29, [x27, #208]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    sub x14, x16, x13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #208]
    add x14, x14, x0, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #112]
    add x15, x15, x13, lsl #1
    stp q14, q15, [x23, #464]
    sub x12, x16, x11
    add x21, x15, x14, asr #28
    ldp x15, x13, [x24, #224]
    add x12, x12, x21, asr #29
    add x17, x17, x8
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    srshl v26.4s, v22.4s, v30.4s
    ext v27.16b, v7.16b, v26.16b, #12
    mls v22.4s, v26.4s, v31.4s
    add v22.4s, v22.4s, v27.4s
    add x20, x20, x22
    ldp x8, x22, [x5, #-16]
    srshl v7.4s, v23.4s, v30.4s
    stp x28, x29, [x27, #224]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    sub x14, x16, x13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #240]
    add x14, x14, x0, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #128]
    ext v28.16b, v26.16b, v7.16b, #12
    sub v26.4s, v18.4s, v16.4s
    add x15, x15, x13, lsl #1
    mls v23.4s, v7.4s, v31.4s
    add v23.4s, v23.4s, v28.4s
    sub x12, x16, x11
    add x21, x15, x14, asr #28
    ldp x15, x13, [x24, #256]
    sub v27.4s, v19.4s, v17.4s
    stp q22, q23, [x1, #-544]
    add x12, x12, x21, asr #29
    add x17, x17, x8
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    stp q24, q25, [x25, #32]
    addp v24.4s, v10.4s, v18.4s
    addp v25.4s, v11.4s, v19.4s
    stp q24, q25, [x25, #176]
    addp v24.4s, v12.4s, v20.4s
    addp v25.4s, v13.4s, v21.4s
    add x20, x20, x22
    ldp x8, x22, [x5, #0]
    stp x28, x29, [x27, #240]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    sub x14, x16, x13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #272]
    add x14, x14, x0, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #144]
    stp q24, q25, [x25, #320]
    addp v24.4s, v14.4s, v22.4s
    addp v25.4s, v15.4s, v23.4s
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    add x21, x15, x14, asr #28
    ldp x15, x13, [x24, #288]
    stp q24, q25, [x25, #464]
    sub v24.4s, v10.4s, v8.4s
    sub v25.4s, v11.4s, v9.4s
    add x12, x12, x21, asr #29
    add x17, x17, x8
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    str q24, [x23, #1184]
    addp v24.4s, v24.4s, v26.4s
    sub v8.4s, v12.4s, v8.4s
    str q25, [x23, #1200]
    addp v25.4s, v25.4s, v27.4s
    sub v16.4s, v20.4s, v16.4s
    str q26, [x23, #1904]
    sub v26.4s, v22.4s, v20.4s
    add x20, x20, x22
    str q27, [x23, #1920]
    sub v27.4s, v23.4s, v21.4s
    stp x28, x29, [x27, #256]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    sub x14, x16, x13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #304]
    add x14, x14, x0, asr #29
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    add x21, x15, x14, asr #28
    add x12, x12, x21, asr #29
    add x24, x23, #2, lsl #12
    add x24, x24, #3152
    ldp x15, x13, [x24, #-256]
    add x26, x24, #1744
    ldp x17, x20, [x26, #-128]
    stp q24, q25, [x25, #608]
    sub v24.4s, v14.4s, v12.4s
    sub v25.4s, v15.4s, v13.4s
    sub v9.4s, v13.4s, v9.4s
    add x4, x9, #1, lsl #12
    add x4, x4, #2432
    sub v17.4s, v21.4s, v17.4s
    add x5, x4, #288
    ldp x8, x22, [x5, #-128]
    add x17, x17, x8
    str q24, [x23, #1328]
    addp v24.4s, v24.4s, v26.4s
    sub x16, x17, x15
    str q25, [x23, #1344]
    addp v25.4s, v25.4s, v27.4s
    add x15, x15, x11, lsl #1
    str q26, [x23, #2048]
    uzp1 v26.4s, v9.4s, v17.4s
    srshr v26.4s, v26.4s, #29
    str q27, [x23, #2064]
    zip1 v27.4s, v26.4s, v26.4s
    zip2 v26.4s, v26.4s, v26.4s
    stp x28, x29, [x27, #272]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    sub x14, x16, x13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-240]
    add x14, x14, x0, asr #29
    add x20, x20, x22
    ldp x8, x22, [x5, #-112]
    sub x16, x20, x15
    ldp x17, x20, [x26, #-112]
    stp q24, q25, [x25, #752]
    uzp1 v24.4s, v8.4s, v16.4s
    srshr v24.4s, v24.4s, #29
    zip1 v25.4s, v24.4s, v24.4s
    zip2 v24.4s, v24.4s, v24.4s
    mls v8.4s, v25.4s, v29.4s
    add x15, x15, x13, lsl #1
    mls v16.4s, v24.4s, v29.4s
    sub x12, x16, x11
    add x21, x15, x14, asr #28
    ldp x15, x13, [x24, #-224]
    add x12, x12, x21, asr #29
    sub v10.4s, v14.4s, v10.4s
    add x17, x17, x8
    sub v18.4s, v22.4s, v18.4s
    addp v12.4s, v8.4s, v16.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    uzp1 v24.4s, v10.4s, v18.4s
    uzp2 v25.4s, v10.4s, v18.4s
    mls v9.4s, v27.4s, v29.4s
    stp x28, x29, [x27, #288]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    sub x14, x16, x13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-208]
    mls v17.4s, v26.4s, v29.4s
    add x14, x14, x0, asr #29
    add x20, x20, x22
    ldp x8, x22, [x5, #-96]
    sub x16, x20, x15
    ldp x17, x20, [x26, #-96]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    add x21, x15, x14, asr #28
    ldp x15, x13, [x24, #-192]
    addp v13.4s, v9.4s, v17.4s
    add x12, x12, x21, asr #29
    sub v11.4s, v15.4s, v11.4s
    sub v19.4s, v23.4s, v19.4s
    add x17, x17, x8
    uzp1 v26.4s, v11.4s, v19.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    uzp2 v27.4s, v11.4s, v19.4s
    str q8, [x23, #1472]
    add x20, x20, x22
    ldp x8, x22, [x5, #-80]
    str q9, [x23, #1488]
    ssra v24.4s, v25.4s, #13
    str q16, [x23, #2192]
    str q17, [x23, #2208]
    stp q12, q13, [x25, #896]
    stp x28, x29, [x27, #304]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    sub x14, x16, x13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-176]
    add x14, x14, x0, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #-80]
    add x15, x15, x13, lsl #1
    srshr v24.4s, v24.4s, #29
    zip1 v25.4s, v24.4s, v24.4s
    mls v10.4s, v25.4s, v29.4s
    zip2 v24.4s, v24.4s, v24.4s
    mls v18.4s, v24.4s, v29.4s
    sub x12, x16, x11
    add x21, x15, x14, asr #28
    ldp x15, x13, [x24, #-160]
    add x12, x12, x21, asr #29
    add x17, x17, x8
    sub x16, x17, x15
    ldp q24, q25, [x2, #64]
    add x15, x15, x11, lsl #1
    addp v14.4s, v10.4s, v18.4s
    sub v8.4s, v10.4s, v8.4s
    add x20, x20, x22
    ldp x8, x22, [x5, #-64]
    sub v16.4s, v18.4s, v16.4s
    ssra v26.4s, v27.4s, #13
    stp x28, x29, [x27, #320]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    sub x14, x16, x13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-144]
    add x14, x14, x0, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #-64]
    srshr v26.4s, v26.4s, #29
    zip1 v27.4s, v26.4s, v26.4s
    mls v11.4s, v27.4s, v29.4s
    zip2 v26.4s, v26.4s, v26.4s
    add x15, x15, x13, lsl #1
    mls v19.4s, v26.4s, v29.4s
    sub x12, x16, x11
    add x21, x15, x14, asr #28
    ldp x15, x13, [x24, #-128]
    add x12, x12, x21, asr #29
    addp v12.4s, v8.4s, v16.4s
    sub v9.4s, v11.4s, v9.4s
    add x17, x17, x8
    addp v15.4s, v11.4s, v19.4s
    sub v17.4s, v19.4s, v17.4s
    addp v13.4s, v9.4s, v17.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    add x20, x20, x22
    ldp x8, x22, [x5, #-48]
    str q10, [x23, #1616]
    str q11, [x23, #1632]
    ldp q10, q11, [x23, #208]
    str q18, [x23, #2336]
    str q19, [x23, #2352]
    str q14, [x25, #1040]
    str q15, [x25, #1056]
    stp x28, x29, [x27, #336]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    sub x14, x16, x13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-112]
    add x14, x14, x0, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #-48]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    add x21, x15, x14, asr #28
    ldp x15, x13, [x24, #-96]
    add x12, x12, x21, asr #29
    add x17, x17, x8
    str q8, [x23, #1760]
    sub x16, x17, x15
    ldp q18, q19, [x2, #784]
    add x15, x15, x11, lsl #1
    str q9, [x23, #1776]
    ldp q8, q9, [x23, #64]
    sub v8.4s, v8.4s, v24.4s
    sub v9.4s, v9.4s, v25.4s
    ldp q24, q25, [x23, #640]
    add x20, x20, x22
    ldp x8, x22, [x5, #-32]
    str q16, [x23, #2480]
    str q17, [x23, #2496]
    ldp q16, q17, [x2, #640]
    sub v16.4s, v16.4s, v24.4s
    sub v17.4s, v17.4s, v25.4s
    ldp q24, q25, [x2, #208]
    str q12, [x25, #2048]
    srshl v26.4s, v8.4s, v30.4s
    str q13, [x25, #2064]
    stp x28, x29, [x27, #352]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    sub x14, x16, x13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-80]
    add x14, x14, x0, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #-32]
    ext v27.16b, v0.16b, v26.16b, #12
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    mls v8.4s, v26.4s, v31.4s
    add x21, x15, x14, asr #28
    ldp x15, x13, [x24, #-64]
    srshl v0.4s, v9.4s, v30.4s
    add x12, x12, x21, asr #29
    add x17, x17, x8
    ext v28.16b, v26.16b, v0.16b, #12
    sub x16, x17, x15
    mls v9.4s, v0.4s, v31.4s
    add x15, x15, x11, lsl #1
    ldp q12, q13, [x23, #352]
    add v8.4s, v8.4s, v27.4s
    add x20, x20, x22
    ldp x8, x22, [x5, #-16]
    add v9.4s, v9.4s, v28.4s
    sub v10.4s, v10.4s, v24.4s
    sub v11.4s, v11.4s, v25.4s
    ldp q24, q25, [x23, #784]
    stp x28, x29, [x27, #368]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    sub x14, x16, x13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-48]
    add x14, x14, x0, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #-16]
    srshl v26.4s, v16.4s, v30.4s
    ext v27.16b, v4.16b, v26.16b, #12
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    mls v16.4s, v26.4s, v31.4s
    add x21, x15, x14, asr #28
    ldp x15, x13, [x24, #-32]
    srshl v4.4s, v17.4s, v30.4s
    add x12, x12, x21, asr #29
    add x17, x17, x8
    sub x16, x17, x15
    stp q8, q9, [x23, #64]
    ext v28.16b, v26.16b, v4.16b, #12
    add x15, x15, x11, lsl #1
    mls v17.4s, v4.4s, v31.4s
    ldp q20, q21, [x2, #928]
    add v16.4s, v16.4s, v27.4s
    add x20, x20, x22
    ldp x8, x22, [x5, #0]
    add v17.4s, v17.4s, v28.4s
    sub v18.4s, v18.4s, v24.4s
    stp x28, x29, [x27, #384]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    sub x14, x16, x13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #-16]
    add x14, x14, x0, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #0]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    srshl v26.4s, v10.4s, v30.4s
    sub v19.4s, v19.4s, v25.4s
    ldp q24, q25, [x2, #352]
    ext v27.16b, v1.16b, v26.16b, #12
    mls v10.4s, v26.4s, v31.4s
    add x21, x15, x14, asr #28
    ldp x15, x13, [x24, #0]
    srshl v1.4s, v11.4s, v30.4s
    add x12, x12, x21, asr #29
    add x17, x17, x8
    sub x16, x17, x15
    ext v28.16b, v26.16b, v1.16b, #12
    add x15, x15, x11, lsl #1
    stp q16, q17, [x23, #640]
    ldp q14, q15, [x23, #496]
    add v10.4s, v10.4s, v27.4s
    add x20, x20, x22
    mls v11.4s, v1.4s, v31.4s
    stp x28, x29, [x27, #400]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    sub x14, x16, x13
    add x0, x15, x12, asr #28
    ldp x15, x11, [x24, #16]
    add x14, x14, x0, asr #29
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    add v11.4s, v11.4s, v28.4s
    add x21, x15, x14, asr #28
    srshl v26.4s, v18.4s, v30.4s
    add x12, x12, x21, asr #29
    sub v12.4s, v12.4s, v24.4s
    sub v13.4s, v13.4s, v25.4s
    ldp q24, q25, [x23, #928]
    ext v27.16b, v5.16b, v26.16b, #12
    add x24, x23, #2, lsl #12
    add x24, x24, #3440
    ldp x15, x13, [x24, #-256]
    mls v18.4s, v26.4s, v31.4s
    add x26, x24, #1600
    ldp x17, x20, [x26, #-128]
    srshl v5.4s, v19.4s, v30.4s
    sub x16, x17, x15
    stp q10, q11, [x23, #208]
    add x15, x15, x11, lsl #1
    sub x15, x15, #1
    add v18.4s, v18.4s, v27.4s
    ldr q22, [x2, #1072]
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #-240]
    ext v28.16b, v26.16b, v5.16b, #12
    mls v19.4s, v5.4s, v31.4s
    ldr q23, [x2, #1088]
    stp x28, x29, [x27, #416]
    ubfiz x28, x14, #29, #28
    bfxil x28, x0, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x21, #0, #29
    add x0, x19, #1536
    sub x14, x16, x13
    add x14, x14, x4, asr #29
    add v19.4s, v19.4s, v28.4s
    sub v20.4s, v20.4s, v24.4s
    sub x16, x20, x15
    ldp x17, x20, [x26, #-112]
    sub v21.4s, v21.4s, v25.4s
    ldp q24, q25, [x2, #496]
    srshl v26.4s, v12.4s, v30.4s
    ext v27.16b, v2.16b, v26.16b, #12
    add x15, x15, x13, lsl #1
    mls v12.4s, v26.4s, v31.4s
    sub x12, x16, x11
    add x5, x15, x14, asr #28
    ldp x15, x13, [x24, #-224]
    add x12, x12, x5, asr #29
    sub x16, x17, x15
    stp q18, q19, [x23, #784]
    add x15, x15, x11, lsl #1
    add v12.4s, v12.4s, v27.4s
    srshl v2.4s, v13.4s, v30.4s
    ext v28.16b, v26.16b, v2.16b, #12
    stp x28, x29, [x27, #432]
    add x27, x25, #4016
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    lsl x22, x28, #24
    lsr x21, x28, #40
    add x28, x28, #1
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    mls v13.4s, v2.4s, v31.4s
    sub x14, x16, x13
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #-208]
    add x14, x14, x4, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #-96]
    add x15, x15, x13, lsl #1
    add v13.4s, v13.4s, v28.4s
    sub x12, x16, x11
    srshl v26.4s, v20.4s, v30.4s
    add x5, x15, x14, asr #28
    ldp x15, x13, [x24, #-192]
    sub v14.4s, v14.4s, v24.4s
    ext v27.16b, v6.16b, v26.16b, #12
    mls v20.4s, v26.4s, v31.4s
    orr x21, x21, x29, lsl #17
    sub v15.4s, v15.4s, v25.4s
    ldp q24, q25, [x1, #-512]
    srshl v6.4s, v21.4s, v30.4s
    ext v28.16b, v26.16b, v6.16b, #12
    add x12, x12, x5, asr #29
    mls v21.4s, v6.4s, v31.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    add v20.4s, v20.4s, v27.4s
    stp q12, q13, [x23, #352]
    add v21.4s, v21.4s, v28.4s
    stp x28, x29, [x27, #-128]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    sub x14, x16, x13
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #-176]
    add x14, x14, x4, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #-80]
    add x15, x15, x13, lsl #1
    sub v22.4s, v22.4s, v24.4s
    sub v23.4s, v23.4s, v25.4s
    srshl v26.4s, v14.4s, v30.4s
    ext v27.16b, v3.16b, v26.16b, #12
    stp q20, q21, [x23, #928]
    mls v14.4s, v26.4s, v31.4s
    srshl v3.4s, v15.4s, v30.4s
    stp x22, x21, [x0, #0]
    lsr x21, x29, #47
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    orr x22, x21, x28, lsl #10
    lsr x21, x28, #54
    sub x12, x16, x11
    add x5, x15, x14, asr #28
    ldp x15, x13, [x24, #-160]
    ext v28.16b, v26.16b, v3.16b, #12
    add x12, x12, x5, asr #29
    bfi x21, x29, #3, #57
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    add v14.4s, v14.4s, v27.4s
    addp v24.4s, v8.4s, v16.4s
    mls v15.4s, v3.4s, v31.4s
    stp x28, x29, [x27, #-112]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    sub x14, x16, x13
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #-144]
    orr x21, x21, x28, lsl #60
    add x14, x14, x4, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #-64]
    add x15, x15, x13, lsl #1
    srshl v26.4s, v22.4s, v30.4s
    add v15.4s, v15.4s, v28.4s
    sub x12, x16, x11
    ext v27.16b, v7.16b, v26.16b, #12
    add x5, x15, x14, asr #28
    ldp x15, x13, [x24, #-128]
    mls v22.4s, v26.4s, v31.4s
    addp v25.4s, v9.4s, v17.4s
    add x12, x12, x5, asr #29
    sub x16, x17, x15
    srshl v7.4s, v23.4s, v30.4s
    add x15, x15, x11, lsl #1
    ext v28.16b, v26.16b, v7.16b, #12
    add v22.4s, v22.4s, v27.4s
    stp q14, q15, [x23, #496]
    sub v26.4s, v18.4s, v16.4s
    stp x22, x21, [x0, #16]
    lsr x21, x28, #4
    orr x22, x21, x29, lsl #53
    lsr x21, x29, #11
    mls v23.4s, v7.4s, v31.4s
    stp x28, x29, [x27, #-96]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    sub x14, x16, x13
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #-112]
    orr x21, x21, x28, lsl #46
    add x14, x14, x4, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #-48]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    add x5, x15, x14, asr #28
    ldp x15, x13, [x24, #-96]
    add v23.4s, v23.4s, v28.4s
    sub v27.4s, v19.4s, v17.4s
    add x12, x12, x5, asr #29
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    stp q22, q23, [x1, #-512]
    stp q24, q25, [x25, #64]
    addp v24.4s, v10.4s, v18.4s
    addp v25.4s, v11.4s, v19.4s
    stp q24, q25, [x25, #208]
    addp v24.4s, v12.4s, v20.4s
    addp v25.4s, v13.4s, v21.4s
    stp q24, q25, [x25, #352]
    addp v24.4s, v14.4s, v22.4s
    addp v25.4s, v15.4s, v23.4s
    stp x22, x21, [x0, #32]
    lsr x21, x28, #18
    orr x22, x21, x29, lsl #39
    lsr x21, x29, #25
    stp x28, x29, [x27, #-80]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    sub x14, x16, x13
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #-80]
    orr x21, x21, x28, lsl #32
    add x14, x14, x4, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #-32]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    add x5, x15, x14, asr #28
    ldp x15, x13, [x24, #-64]
    add x12, x12, x5, asr #29
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    stp q24, q25, [x25, #496]
    sub v24.4s, v10.4s, v8.4s
    sub v25.4s, v11.4s, v9.4s
    sub v8.4s, v12.4s, v8.4s
    sub v16.4s, v20.4s, v16.4s
    str q24, [x23, #1216]
    addp v24.4s, v24.4s, v26.4s
    str q25, [x23, #1232]
    addp v25.4s, v25.4s, v27.4s
    str q26, [x23, #1936]
    sub v26.4s, v22.4s, v20.4s
    str q27, [x23, #1952]
    sub v27.4s, v23.4s, v21.4s
    stp x22, x21, [x0, #48]
    lsr x21, x28, #32
    orr x22, x21, x29, lsl #25
    lsr x21, x29, #39
    stp q24, q25, [x25, #640]
    sub v24.4s, v14.4s, v12.4s
    sub v25.4s, v15.4s, v13.4s
    stp x28, x29, [x27, #-64]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    sub x14, x16, x13
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #-48]
    orr x21, x21, x28, lsl #18
    add x14, x14, x4, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #-16]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    add x5, x15, x14, asr #28
    ldp x15, x13, [x24, #-32]
    add x12, x12, x5, asr #29
    sub v9.4s, v13.4s, v9.4s
    sub v17.4s, v21.4s, v17.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    str q24, [x23, #1360]
    addp v24.4s, v24.4s, v26.4s
    str q25, [x23, #1376]
    addp v25.4s, v25.4s, v27.4s
    str q26, [x23, #2080]
    uzp1 v26.4s, v9.4s, v17.4s
    srshr v26.4s, v26.4s, #29
    str q27, [x23, #2096]
    zip1 v27.4s, v26.4s, v26.4s
    zip2 v26.4s, v26.4s, v26.4s
    stp q24, q25, [x25, #784]
    uzp1 v24.4s, v8.4s, v16.4s
    srshr v24.4s, v24.4s, #29
    zip1 v25.4s, v24.4s, v24.4s
    zip2 v24.4s, v24.4s, v24.4s
    stp x22, x21, [x0, #64]
    lsr x21, x28, #46
    orr x22, x21, x29, lsl #11
    lsr x21, x29, #53
    stp x28, x29, [x27, #-48]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    sub x14, x16, x13
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #-16]
    add x14, x14, x4, asr #29
    mls v8.4s, v25.4s, v29.4s
    bfi x21, x28, #4, #57
    sub x16, x20, x15
    ldp x17, x20, [x26, #0]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    mls v16.4s, v24.4s, v29.4s
    add x5, x15, x14, asr #28
    ldp x15, x13, [x24, #0]
    orr x21, x21, x29, lsl #61
    add x12, x12, x5, asr #29
    sub v10.4s, v14.4s, v10.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub v18.4s, v22.4s, v18.4s
    addp v12.4s, v8.4s, v16.4s
    uzp1 v24.4s, v10.4s, v18.4s
    uzp2 v25.4s, v10.4s, v18.4s
    mls v9.4s, v27.4s, v29.4s
    mls v17.4s, v26.4s, v29.4s
    stp x28, x29, [x27, #-32]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    sub x14, x16, x13
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #16]
    add x14, x14, x4, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #16]
    add x15, x15, x13, lsl #1
    addp v13.4s, v9.4s, v17.4s
    sub v11.4s, v15.4s, v11.4s
    sub v19.4s, v23.4s, v19.4s
    uzp1 v26.4s, v11.4s, v19.4s
    uzp2 v27.4s, v11.4s, v19.4s
    str q8, [x23, #1504]
    ssra v24.4s, v25.4s, #13
    str q9, [x23, #1520]
    str q16, [x23, #2224]
    stp x22, x21, [x0, #80]
    lsr x21, x29, #3
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    orr x22, x21, x28, lsl #54
    lsr x21, x28, #10
    sub x12, x16, x11
    add x5, x15, x14, asr #28
    ldp x15, x13, [x24, #32]
    orr x21, x21, x29, lsl #47
    add x12, x12, x5, asr #29
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    srshr v24.4s, v24.4s, #29
    zip1 v25.4s, v24.4s, v24.4s
    zip2 v24.4s, v24.4s, v24.4s
    mls v10.4s, v25.4s, v29.4s
    str q17, [x23, #2240]
    mls v18.4s, v24.4s, v29.4s
    stp q12, q13, [x25, #928]
    stp x28, x29, [x27, #-16]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    sub x14, x16, x13
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #48]
    add x14, x14, x4, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #32]
    add x15, x15, x13, lsl #1
    ldp q24, q25, [x2, #96]
    addp v14.4s, v10.4s, v18.4s
    sub v8.4s, v10.4s, v8.4s
    ssra v26.4s, v27.4s, #13
    stp x22, x21, [x0, #96]
    lsr x21, x29, #17
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    orr x22, x21, x28, lsl #40
    lsr x21, x28, #24
    sub x12, x16, x11
    add x5, x15, x14, asr #28
    ldp x15, x13, [x24, #64]
    orr x21, x21, x29, lsl #33
    add x12, x12, x5, asr #29
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub v16.4s, v18.4s, v16.4s
    srshr v26.4s, v26.4s, #29
    zip1 v27.4s, v26.4s, v26.4s
    zip2 v26.4s, v26.4s, v26.4s
    mls v11.4s, v27.4s, v29.4s
    mls v19.4s, v26.4s, v29.4s
    stp x28, x29, [x27, #0]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    sub x14, x16, x13
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #80]
    add x14, x14, x4, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #48]
    add x15, x15, x13, lsl #1
    addp v12.4s, v8.4s, v16.4s
    sub v9.4s, v11.4s, v9.4s
    addp v15.4s, v11.4s, v19.4s
    sub v17.4s, v19.4s, v17.4s
    addp v13.4s, v9.4s, v17.4s
    str q10, [x23, #1648]
    str q11, [x23, #1664]
    ldp q10, q11, [x23, #240]
    stp x22, x21, [x0, #112]
    lsr x21, x29, #31
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    orr x22, x21, x28, lsl #26
    lsr x21, x28, #38
    sub x12, x16, x11
    add x5, x15, x14, asr #28
    ldp x15, x13, [x24, #96]
    orr x21, x21, x29, lsl #19
    add x12, x12, x5, asr #29
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    str q18, [x23, #2368]
    str q19, [x23, #2384]
    str q14, [x25, #1072]
    str q15, [x25, #1088]
    str q8, [x23, #1792]
    str q9, [x23, #1808]
    ldp q8, q9, [x23, #96]
    sub v8.4s, v8.4s, v24.4s
    sub v9.4s, v9.4s, v25.4s
    ldp q24, q25, [x23, #672]
    stp x28, x29, [x27, #16]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    sub x14, x16, x13
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #112]
    add x14, x14, x4, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #64]
    add x15, x15, x13, lsl #1
    ldp q18, q19, [x2, #816]
    str q16, [x23, #2512]
    str q17, [x23, #2528]
    ldp q16, q17, [x2, #672]
    stp x22, x21, [x0, #128]
    lsr x21, x29, #45
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    orr x22, x21, x28, lsl #12
    lsr x21, x28, #52
    sub x12, x16, x11
    add x5, x15, x14, asr #28
    ldp x15, x13, [x24, #128]
    add x12, x12, x5, asr #29
    bfi x21, x29, #5, #57
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub v16.4s, v16.4s, v24.4s
    sub v17.4s, v17.4s, v25.4s
    ldp q24, q25, [x2, #240]
    str q12, [x25, #2080]
    srshl v26.4s, v8.4s, v30.4s
    str q13, [x25, #2096]
    ext v27.16b, v0.16b, v26.16b, #12
    stp x28, x29, [x27, #32]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    sub x14, x16, x13
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #144]
    mls v8.4s, v26.4s, v31.4s
    orr x21, x21, x28, lsl #62
    add x14, x14, x4, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #80]
    srshl v0.4s, v9.4s, v30.4s
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    add x5, x15, x14, asr #28
    ldp x15, x13, [x24, #160]
    ext v28.16b, v26.16b, v0.16b, #12
    mls v9.4s, v0.4s, v31.4s
    add v8.4s, v8.4s, v27.4s
    add x12, x12, x5, asr #29
    ldp q12, q13, [x23, #384]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    srshl v26.4s, v16.4s, v30.4s
    add v9.4s, v9.4s, v28.4s
    sub v10.4s, v10.4s, v24.4s
    sub v11.4s, v11.4s, v25.4s
    ldp q24, q25, [x23, #816]
    stp q8, q9, [x23, #96]
    stp x22, x21, [x0, #144]
    lsr x21, x28, #2
    orr x22, x21, x29, lsl #55
    lsr x21, x29, #9
    ext v27.16b, v4.16b, v26.16b, #12
    stp x28, x29, [x27, #48]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    sub x14, x16, x13
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #176]
    mls v16.4s, v26.4s, v31.4s
    orr x21, x21, x28, lsl #48
    add x14, x14, x4, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #96]
    srshl v4.4s, v17.4s, v30.4s
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ext v28.16b, v26.16b, v4.16b, #12
    add x5, x15, x14, asr #28
    ldp x15, x13, [x24, #192]
    mls v17.4s, v4.4s, v31.4s
    add v16.4s, v16.4s, v27.4s
    ldp q20, q21, [x2, #960]
    add x12, x12, x5, asr #29
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    srshl v26.4s, v10.4s, v30.4s
    add v17.4s, v17.4s, v28.4s
    sub v18.4s, v18.4s, v24.4s
    sub v19.4s, v19.4s, v25.4s
    ldp q24, q25, [x2, #384]
    stp q16, q17, [x23, #672]
    stp x22, x21, [x0, #160]
    lsr x21, x28, #16
    orr x22, x21, x29, lsl #41
    lsr x21, x29, #23
    ext v27.16b, v1.16b, v26.16b, #12
    stp x28, x29, [x27, #64]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    sub x14, x16, x13
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #208]
    mls v10.4s, v26.4s, v31.4s
    orr x21, x21, x28, lsl #34
    add x14, x14, x4, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #112]
    srshl v1.4s, v11.4s, v30.4s
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ext v28.16b, v26.16b, v1.16b, #12
    add x5, x15, x14, asr #28
    ldp x15, x13, [x24, #224]
    mls v11.4s, v1.4s, v31.4s
    add v10.4s, v10.4s, v27.4s
    ldp q14, q15, [x23, #528]
    add x12, x12, x5, asr #29
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    srshl v26.4s, v18.4s, v30.4s
    add v11.4s, v11.4s, v28.4s
    sub v12.4s, v12.4s, v24.4s
    sub v13.4s, v13.4s, v25.4s
    ldp q24, q25, [x23, #960]
    stp q10, q11, [x23, #240]
    stp x22, x21, [x0, #176]
    lsr x21, x28, #30
    orr x22, x21, x29, lsl #27
    lsr x21, x29, #37
    ext v27.16b, v5.16b, v26.16b, #12
    stp x28, x29, [x27, #80]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    sub x14, x16, x13
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #240]
    mls v18.4s, v26.4s, v31.4s
    orr x21, x21, x28, lsl #20
    add x14, x14, x4, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #128]
    srshl v5.4s, v19.4s, v30.4s
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ext v28.16b, v26.16b, v5.16b, #12
    add x5, x15, x14, asr #28
    ldp x15, x13, [x24, #256]
    mls v19.4s, v5.4s, v31.4s
    add v18.4s, v18.4s, v27.4s
    ldr q22, [x2, #1104]
    add x12, x12, x5, asr #29
    ldr q23, [x2, #1120]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    srshl v26.4s, v12.4s, v30.4s
    add v19.4s, v19.4s, v28.4s
    sub v20.4s, v20.4s, v24.4s
    sub v21.4s, v21.4s, v25.4s
    ldp q24, q25, [x2, #528]
    stp q18, q19, [x23, #816]
    stp x22, x21, [x0, #192]
    lsr x21, x28, #44
    orr x22, x21, x29, lsl #13
    lsr x21, x29, #51
    ext v27.16b, v2.16b, v26.16b, #12
    stp x28, x29, [x27, #96]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    sub x14, x16, x13
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #272]
    mls v12.4s, v26.4s, v31.4s
    add x14, x14, x4, asr #29
    bfi x21, x28, #6, #57
    sub x16, x20, x15
    ldp x17, x20, [x26, #144]
    srshl v2.4s, v13.4s, v30.4s
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ext v28.16b, v26.16b, v2.16b, #12
    add x5, x15, x14, asr #28
    ldp x15, x13, [x24, #288]
    mls v13.4s, v2.4s, v31.4s
    orr x21, x21, x29, lsl #63
    add v12.4s, v12.4s, v27.4s
    add x12, x12, x5, asr #29
    sub x16, x17, x15
    srshl v26.4s, v20.4s, v30.4s
    add x15, x15, x11, lsl #1
    add v13.4s, v13.4s, v28.4s
    sub v14.4s, v14.4s, v24.4s
    sub v15.4s, v15.4s, v25.4s
    ldp q24, q25, [x1, #-480]
    ext v27.16b, v6.16b, v26.16b, #12
    mls v20.4s, v26.4s, v31.4s
    srshl v6.4s, v21.4s, v30.4s
    stp q12, q13, [x23, #384]
    ext v28.16b, v26.16b, v6.16b, #12
    stp x28, x29, [x27, #112]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    sub x14, x16, x13
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #304]
    add x14, x14, x4, asr #29
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    add v20.4s, v20.4s, v27.4s
    add x24, x23, #2, lsl #12
    add x24, x24, #4016
    add x26, x24, #1312
    ldp x17, x20, [x26, #-128]
    mls v21.4s, v6.4s, v31.4s
    stp x22, x21, [x0, #208]
    lsr x21, x29, #1
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    orr x22, x21, x28, lsl #56
    lsr x21, x28, #8
    sub x12, x16, x11
    add x5, x15, x14, asr #28
    ldp x15, x13, [x24, #-256]
    srshl v26.4s, v14.4s, v30.4s
    orr x21, x21, x29, lsl #49
    add x12, x12, x5, asr #29
    add v21.4s, v21.4s, v28.4s
    sub x16, x17, x15
    sub v22.4s, v22.4s, v24.4s
    add x15, x15, x11, lsl #1
    sub v23.4s, v23.4s, v25.4s
    ext v27.16b, v3.16b, v26.16b, #12
    mls v14.4s, v26.4s, v31.4s
    stp q20, q21, [x23, #960]
    srshl v3.4s, v15.4s, v30.4s
    stp x28, x29, [x27, #128]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    sub x14, x16, x13
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #-240]
    add x14, x14, x4, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #-112]
    add v14.4s, v14.4s, v27.4s
    add x15, x15, x13, lsl #1
    ext v28.16b, v26.16b, v3.16b, #12
    mls v15.4s, v3.4s, v31.4s
    stp x22, x21, [x0, #224]
    lsr x21, x29, #15
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    orr x22, x21, x28, lsl #42
    lsr x21, x28, #22
    orr x21, x21, x29, lsl #35
    sub x12, x16, x11
    add x5, x15, x14, asr #28
    ldp x15, x13, [x24, #-224]
    add x12, x12, x5, asr #29
    addp v24.4s, v8.4s, v16.4s
    add v15.4s, v15.4s, v28.4s
    sub x16, x17, x15
    addp v25.4s, v9.4s, v17.4s
    add x15, x15, x11, lsl #1
    srshl v26.4s, v22.4s, v30.4s
    ext v27.16b, v7.16b, v26.16b, #12
    mls v22.4s, v26.4s, v31.4s
    srshl v7.4s, v23.4s, v30.4s
    stp q14, q15, [x23, #528]
    stp x28, x29, [x27, #144]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    sub x14, x16, x13
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #-208]
    add x14, x14, x4, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #-96]
    add x15, x15, x13, lsl #1
    add v22.4s, v22.4s, v27.4s
    ext v28.16b, v26.16b, v7.16b, #12
    mls v23.4s, v7.4s, v31.4s
    stp x22, x21, [x0, #240]
    lsr x21, x29, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    orr x22, x21, x28, lsl #28
    lsr x21, x28, #36
    sub x12, x16, x11
    add x5, x15, x14, asr #28
    ldp x15, x13, [x24, #-192]
    orr x21, x21, x29, lsl #21
    add x12, x12, x5, asr #29
    sub v26.4s, v18.4s, v16.4s
    add v23.4s, v23.4s, v28.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub v27.4s, v19.4s, v17.4s
    stp q22, q23, [x1, #-480]
    stp q24, q25, [x25, #96]
    addp v24.4s, v10.4s, v18.4s
    addp v25.4s, v11.4s, v19.4s
    stp q24, q25, [x25, #240]
    addp v24.4s, v12.4s, v20.4s
    addp v25.4s, v13.4s, v21.4s
    stp x28, x29, [x27, #160]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    sub x14, x16, x13
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #-176]
    add x14, x14, x4, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #-80]
    add x15, x15, x13, lsl #1
    stp q24, q25, [x25, #384]
    addp v24.4s, v14.4s, v22.4s
    addp v25.4s, v15.4s, v23.4s
    stp q24, q25, [x25, #528]
    sub v24.4s, v10.4s, v8.4s
    sub v25.4s, v11.4s, v9.4s
    stp x22, x21, [x0, #256]
    lsr x21, x29, #43
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    orr x22, x21, x28, lsl #14
    lsr x21, x28, #50
    sub x12, x16, x11
    add x5, x15, x14, asr #28
    ldp x15, x13, [x24, #-160]
    add x12, x12, x5, asr #29
    orr x21, x21, x29, lsl #7
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub v8.4s, v12.4s, v8.4s
    sub v16.4s, v20.4s, v16.4s
    str q24, [x23, #1248]
    addp v24.4s, v24.4s, v26.4s
    str q25, [x23, #1264]
    addp v25.4s, v25.4s, v27.4s
    str q26, [x23, #1968]
    sub v26.4s, v22.4s, v20.4s
    stp x28, x29, [x27, #176]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    sub x14, x16, x13
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #-144]
    add x14, x14, x4, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #-64]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    add x5, x15, x14, asr #28
    ldp x15, x13, [x24, #-128]
    add x12, x12, x5, asr #29
    sub x16, x17, x15
    str q27, [x23, #1984]
    sub v27.4s, v23.4s, v21.4s
    add x15, x15, x11, lsl #1
    sub v9.4s, v13.4s, v9.4s
    stp q24, q25, [x25, #672]
    sub v24.4s, v14.4s, v12.4s
    sub v25.4s, v15.4s, v13.4s
    sub v17.4s, v21.4s, v17.4s
    stp x22, x21, [x0, #272]
    mov x21, x28
    orr x22, x21, x29, lsl #57
    lsr x21, x29, #7
    str q24, [x23, #1392]
    addp v24.4s, v24.4s, v26.4s
    str q25, [x23, #1408]
    addp v25.4s, v25.4s, v27.4s
    str q26, [x23, #2112]
    uzp1 v26.4s, v9.4s, v17.4s
    srshr v26.4s, v26.4s, #29
    str q27, [x23, #2128]
    zip1 v27.4s, v26.4s, v26.4s
    zip2 v26.4s, v26.4s, v26.4s
    stp x28, x29, [x27, #192]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    sub x14, x16, x13
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #-112]
    orr x21, x21, x28, lsl #50
    add x14, x14, x4, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #-48]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    add x5, x15, x14, asr #28
    ldp x15, x13, [x24, #-96]
    add x12, x12, x5, asr #29
    sub x16, x17, x15
    stp q24, q25, [x25, #816]
    uzp1 v24.4s, v8.4s, v16.4s
    srshr v24.4s, v24.4s, #29
    zip1 v25.4s, v24.4s, v24.4s
    mls v8.4s, v25.4s, v29.4s
    zip2 v24.4s, v24.4s, v24.4s
    mls v16.4s, v24.4s, v29.4s
    add x15, x15, x11, lsl #1
    sub v10.4s, v14.4s, v10.4s
    sub v18.4s, v22.4s, v18.4s
    addp v12.4s, v8.4s, v16.4s
    uzp1 v24.4s, v10.4s, v18.4s
    uzp2 v25.4s, v10.4s, v18.4s
    stp x22, x21, [x0, #288]
    lsr x21, x28, #14
    orr x22, x21, x29, lsl #43
    lsr x21, x29, #21
    mls v9.4s, v27.4s, v29.4s
    stp x28, x29, [x27, #208]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    sub x14, x16, x13
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #-80]
    orr x21, x21, x28, lsl #36
    add x14, x14, x4, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #-32]
    mls v17.4s, v26.4s, v29.4s
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    add x5, x15, x14, asr #28
    ldp x15, x13, [x24, #-64]
    add x12, x12, x5, asr #29
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    addp v13.4s, v9.4s, v17.4s
    sub v11.4s, v15.4s, v11.4s
    ldr q28, [x3, #32]
    sub v19.4s, v23.4s, v19.4s
    uzp1 v26.4s, v11.4s, v19.4s
    uzp2 v27.4s, v11.4s, v19.4s
    str q8, [x23, #1536]
    str q16, [x23, #2256]
    stp x22, x21, [x0, #304]
    lsr x21, x28, #28
    orr x22, x21, x29, lsl #29
    lsr x21, x29, #35
    ssra v24.4s, v25.4s, #13
    stp q12, q13, [x25, #960]
    stp x28, x29, [x27, #224]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    sub x14, x16, x13
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #-48]
    orr x21, x21, x28, lsl #22
    add x14, x14, x4, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #-16]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    add x5, x15, x14, asr #28
    ldp x15, x13, [x24, #-32]
    add x12, x12, x5, asr #29
    srshr v24.4s, v24.4s, #29
    zip1 v25.4s, v24.4s, v24.4s
    mls v10.4s, v25.4s, v29.4s
    zip2 v24.4s, v24.4s, v24.4s
    mls v18.4s, v24.4s, v29.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    ldr q24, [x2, #128]
    addp v14.4s, v10.4s, v18.4s
    sub v8.4s, v10.4s, v8.4s
    stp x22, x21, [x0, #320]
    lsr x21, x28, #42
    orr x22, x21, x29, lsl #15
    lsr x21, x29, #49
    ssra v26.4s, v27.4s, #13
    str q9, [x23, #1552]
    stp x28, x29, [x27, #240]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    sub x14, x16, x13
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #-16]
    add x14, x14, x4, asr #29
    orr x21, x21, x28, lsl #8
    sub x16, x20, x15
    ldp x17, x20, [x26, #0]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    add x5, x15, x14, asr #28
    ldp x15, x13, [x24, #0]
    sub v16.4s, v18.4s, v16.4s
    srshr v26.4s, v26.4s, #29
    zip1 v27.4s, v26.4s, v26.4s
    mls v11.4s, v27.4s, v29.4s
    zip2 v26.4s, v26.4s, v26.4s
    mls v19.4s, v26.4s, v29.4s
    add x12, x12, x5, asr #29
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    addp v12.4s, v8.4s, v16.4s
    str q17, [x23, #2272]
    addp v15.4s, v11.4s, v19.4s
    str q10, [x23, #1680]
    ldr q10, [x23, #272]
    str q18, [x23, #2400]
    ldr q18, [x2, #848]
    stp x22, x21, [x0, #336]
    lsr x21, x28, #56
    bfi x21, x29, #1, #57
    str q14, [x25, #1104]
    stp x28, x29, [x27, #256]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    sub x14, x16, x13
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #16]
    orr x22, x21, x28, lsl #58
    lsr x21, x28, #6
    add x14, x14, x4, asr #29
    sub x16, x20, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    add x5, x15, x14, asr #28
    orr x21, x21, x29, lsl #51
    add x12, x12, x5, asr #29
    add x24, x23, #1, lsl #12
    add x24, x24, #2432
    ldp x15, x13, [x24, #-256]
    sub v9.4s, v11.4s, v9.4s
    add x26, x24, #288
    ldp x17, x20, [x26, #-128]
    str q8, [x23, #1824]
    ldr q8, [x23, #128]
    sub v8.4s, v8.4s, v24.4s
    ldr q24, [x23, #704]
    sub x16, x17, x15
    ldr q20, [x2, #992]
    add x15, x15, x11, lsl #1
    sub v17.4s, v19.4s, v17.4s
    str q16, [x23, #2544]
    ldr q16, [x2, #704]
    sub v16.4s, v16.4s, v24.4s
    ldr q24, [x2, #272]
    str q12, [x25, #2112]
    ldr q12, [x23, #416]
    stp x28, x29, [x27, #272]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    sub x14, x16, x13
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #-240]
    add x14, x14, x4, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #-112]
    addp v13.4s, v9.4s, v17.4s
    add x15, x15, x13, lsl #1
    sub v10.4s, v10.4s, v24.4s
    ldr q24, [x23, #848]
    srshl v26.4s, v8.4s, v30.4s
    stp x22, x21, [x0, #352]
    lsr x21, x29, #13
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    orr x22, x21, x28, lsl #44
    lsr x21, x28, #20
    orr x21, x21, x29, lsl #37
    sub x12, x16, x11
    add x5, x15, x14, asr #28
    ldp x15, x13, [x24, #-224]
    add x12, x12, x5, asr #29
    str q11, [x23, #1696]
    ext v27.16b, v0.16b, v26.16b, #12
    ldr q14, [x23, #560]
    sub x16, x17, x15
    mls v8.4s, v26.4s, v31.4s
    add v8.4s, v8.4s, v27.4s
    add x15, x15, x11, lsl #1
    str q19, [x23, #2416]
    str q8, [x23, #128]
    str q15, [x25, #1120]
    sub v18.4s, v18.4s, v24.4s
    ldr q24, [x2, #416]
    stp x28, x29, [x27, #288]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    sub x14, x16, x13
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #-208]
    add x14, x14, x4, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #-96]
    srshl v26.4s, v16.4s, v30.4s
    str q9, [x23, #1840]
    ext v27.16b, v4.16b, v26.16b, #12
    add x15, x15, x13, lsl #1
    ldr q22, [x2, #1136]
    mls v16.4s, v26.4s, v31.4s
    add v16.4s, v16.4s, v27.4s
    str q16, [x23, #704]
    str q17, [x23, #2560]
    sub v12.4s, v12.4s, v24.4s
    ldr q24, [x23, #992]
    stp x22, x21, [x0, #368]
    lsr x21, x29, #27
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    orr x22, x21, x28, lsl #30
    lsr x21, x28, #34
    sub x12, x16, x11
    add x5, x15, x14, asr #28
    ldp x15, x13, [x24, #-192]
    orr x21, x21, x29, lsl #23
    add x12, x12, x5, asr #29
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    srshl v26.4s, v10.4s, v30.4s
    str q13, [x25, #2128]
    ext v27.16b, v1.16b, v26.16b, #12
    mls v10.4s, v26.4s, v31.4s
    add v10.4s, v10.4s, v27.4s
    sub v20.4s, v20.4s, v24.4s
    ldr q24, [x2, #560]
    stp x28, x29, [x27, #304]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    sub x14, x16, x13
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #-176]
    add x14, x14, x4, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #-80]
    add x15, x15, x13, lsl #1
    srshl v26.4s, v18.4s, v30.4s
    ext v27.16b, v5.16b, v26.16b, #12
    mls v18.4s, v26.4s, v31.4s
    add v18.4s, v18.4s, v27.4s
    str q10, [x23, #272]
    stp x22, x21, [x0, #384]
    lsr x21, x29, #41
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    orr x22, x21, x28, lsl #16
    lsr x21, x28, #48
    sub x12, x16, x11
    add x5, x15, x14, asr #28
    ldp x15, x13, [x24, #-160]
    add x12, x12, x5, asr #29
    orr x21, x21, x29, lsl #9
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub v14.4s, v14.4s, v24.4s
    ldr q24, [x23, #1136]
    srshl v26.4s, v12.4s, v30.4s
    ext v27.16b, v2.16b, v26.16b, #12
    mls v12.4s, v26.4s, v31.4s
    add v12.4s, v12.4s, v27.4s
    str q18, [x23, #848]
    stp x28, x29, [x27, #320]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    sub x14, x16, x13
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #-144]
    add x14, x14, x4, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #-64]
    add x15, x15, x13, lsl #1
    sub v22.4s, v22.4s, v24.4s
    srshl v26.4s, v20.4s, v30.4s
    ext v27.16b, v6.16b, v26.16b, #12
    mls v20.4s, v26.4s, v31.4s
    add v20.4s, v20.4s, v27.4s
    stp x22, x21, [x0, #400]
    lsr x21, x29, #55
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    bfi x21, x28, #2, #57
    sub x12, x16, x11
    add x5, x15, x14, asr #28
    ldp x15, x13, [x24, #-128]
    orr x22, x21, x29, lsl #59
    lsr x21, x29, #5
    add x12, x12, x5, asr #29
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    addp v24.4s, v8.4s, v16.4s
    srshl v26.4s, v14.4s, v28.4s
    stp x28, x29, [x27, #336]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    sub x14, x16, x13
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #-112]
    orr x21, x21, x28, lsl #52
    add x14, x14, x4, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #-48]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ext v27.16b, v3.16b, v26.16b, #12
    add x5, x15, x14, asr #28
    ldp x15, x13, [x24, #-96]
    mls v14.4s, v26.4s, v31.4s
    add v14.4s, v14.4s, v27.4s
    add x12, x12, x5, asr #29
    str q12, [x23, #416]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    srshl v26.4s, v22.4s, v28.4s
    ext v27.16b, v7.16b, v26.16b, #12
    mls v22.4s, v26.4s, v31.4s
    add v22.4s, v22.4s, v27.4s
    sub v26.4s, v18.4s, v16.4s
    stp x22, x21, [x0, #416]
    lsr x21, x28, #12
    orr x22, x21, x29, lsl #45
    lsr x21, x29, #19
    str q24, [x25, #128]
    addp v24.4s, v10.4s, v18.4s
    stp x28, x29, [x27, #352]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    sub x14, x16, x13
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #-80]
    orr x21, x21, x28, lsl #38
    add x14, x14, x4, asr #29
    sub x16, x20, x15
    ldp x17, x20, [x26, #-32]
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    add x5, x15, x14, asr #28
    ldp x15, x13, [x24, #-64]
    str q24, [x25, #272]
    addp v24.4s, v12.4s, v20.4s
    add x12, x12, x5, asr #29
    str q20, [x23, #992]
    sub v16.4s, v20.4s, v16.4s
    str q24, [x25, #416]
    addp v24.4s, v14.4s, v22.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    str q24, [x25, #560]
    sub v24.4s, v10.4s, v8.4s
    sub v8.4s, v12.4s, v8.4s
    str q14, [x23, #560]
    str q24, [x23, #1280]
    addp v24.4s, v24.4s, v26.4s
    str q26, [x23, #2000]
    sub v26.4s, v22.4s, v20.4s
    stp x22, x21, [x0, #432]
    lsr x21, x28, #26
    orr x22, x21, x29, lsl #31
    lsr x21, x29, #33
    str q24, [x25, #704]
    sub v24.4s, v14.4s, v12.4s
    stp x28, x29, [x27, #368]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    sub x14, x16, x13
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #-48]
    add x14, x14, x4, asr #29
    orr x21, x21, x28, lsl #24
    sub x16, x20, x15
    ldp x17, x20, [x26, #-16]
    add x15, x15, x13, lsl #1
    str q24, [x23, #1424]
    addp v24.4s, v24.4s, v26.4s
    add x5, x15, x14, asr #28
    ldp x15, x13, [x24, #-32]
    sub x12, x16, x11
    str q24, [x25, #848]
    uzp1 v24.4s, v8.4s, v16.4s
    srshr v24.4s, v24.4s, #29
    zip1 v25.4s, v24.4s, v24.4s
    zip2 v24.4s, v24.4s, v24.4s
    str q22, [x23, #1136]
    sub v10.4s, v14.4s, v10.4s
    add x12, x12, x5, asr #29
    sub v18.4s, v22.4s, v18.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    stp x22, x21, [x0, #448]
    lsr x21, x28, #40
    orr x22, x21, x29, lsl #17
    lsr x21, x29, #47
    stp x28, x29, [x27, #384]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    add x4, x15, x12, asr #28
    ldp x15, x11, [x24, #-16]
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    sub x14, x16, x13
    add x14, x14, x4, asr #29
    mls v8.4s, v25.4s, v29.4s
    uzp2 v25.4s, v10.4s, v18.4s
    orr x21, x21, x28, lsl #10
    mls v16.4s, v24.4s, v29.4s
    uzp1 v24.4s, v10.4s, v18.4s
    addp v12.4s, v8.4s, v16.4s
    sub x16, x20, x15
    ldp x17, x20, [x26, #0]
    str q26, [x23, #2144]
    add x15, x15, x13, lsl #1
    add x5, x15, x14, asr #28
    ldp x15, x13, [x24, #0]
    sub x12, x16, x11
    add x12, x12, x5, asr #29
    str q8, [x23, #1568]
    str q16, [x23, #2288]
    ssra v24.4s, v25.4s, #13
    srshr v24.4s, v24.4s, #29
    zip1 v25.4s, v24.4s, v24.4s
    zip2 v24.4s, v24.4s, v24.4s
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    str q12, [x25, #992]
    stp x22, x21, [x0, #464]
    lsr x21, x28, #54
    bfi x21, x29, #3, #57
    stp x28, x29, [x27, #400]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    ubfiz x29, x12, #29, #28
    bfxil x29, x5, #0, #29
    sub x14, x16, x13
    orr x22, x21, x28, lsl #60
    add x4, x15, x12, asr #28
    lsr x21, x28, #4
    add x14, x14, x4, asr #29
    orr x21, x21, x29, lsl #53
    mls v10.4s, v25.4s, v29.4s
    sub v8.4s, v10.4s, v8.4s
    lsl x15, x13, #1
    mls v18.4s, v24.4s, v29.4s
    addp v14.4s, v10.4s, v18.4s
    sub v16.4s, v18.4s, v16.4s
    addp v12.4s, v8.4s, v16.4s
    add x10, x15, x14, asr #28
    str q10, [x23, #1712]
    str q18, [x23, #2432]
    str q14, [x25, #1136]
    str q8, [x23, #1856]
    str q16, [x23, #2576]
    stp x28, x29, [x27, #416]
    ubfiz x28, x14, #29, #28
    bfxil x28, x4, #0, #29
    str q12, [x25, #2144]
    stp x22, x21, [x0, #480]
    lsr x21, x29, #11
    orr x22, x21, x28, lsl #46
    lsr x21, x28, #18
    orr x21, x21, x10, lsl #39
    stp x28, x10, [x27, #432]
    stp x22, x21, [x0, #496]
    ret
.text
.p2align 6
.type .Lwk_fused_short9, %function
.Lwk_fused_short9:
        slothy_zone40_begin:
                                                 // Instructions:    703
                                                 // Expected cycles: 175
                                                 // Expected IPC:    4.02
                                                 //
                                                 // ------------------------------------------------------------------------------ cycle (expected) ------------------------------------------------------------------------------>
                                                 // 0                        25                       50                       75                       100                      125                      150
                                                 // |------------------------|------------------------|------------------------|------------------------|------------------------|------------------------|
        ldp q0, q1, [x1, #0]                     // *..............................................................................................................................................................................
        ldr q2, [x1, #128]                       // *..............................................................................................................................................................................
        ldp q3, q4, [x2, #0]                     // *..............................................................................................................................................................................
        ldp w12, w13, [x3, #40]                  // *..............................................................................................................................................................................
        ldp q5, q6, [x1, #32]                    // .*.............................................................................................................................................................................
        ldp w4, w29, [x3, #16]                   // .*.............................................................................................................................................................................
        ldp q7, q8, [x2, #32]                    // .*.............................................................................................................................................................................
        ldp w10, w11, [x3, #24]                  // .*.............................................................................................................................................................................
        ldp q9, q10, [x2, #64]                   // ..*............................................................................................................................................................................
        ldr q11, [x2, #128]                      // ..*............................................................................................................................................................................
        ldp q12, q13, [x1, #64]                  // ..*............................................................................................................................................................................
        ldp w6, w7, [x3, #32]                    // ..*............................................................................................................................................................................
        ldp q14, q15, [x1, #96]                  // ...*...........................................................................................................................................................................
        ldp q16, q17, [x2, #96]                  // ...*...........................................................................................................................................................................
        ldp w1, w2, [x3, #0]                     // ...*...........................................................................................................................................................................
        ext v18.16B, v0.16B, v0.16B, #8          // ...*...........................................................................................................................................................................
        smull2 v19.2D, v18.4S, v3.4S             // ....*..........................................................................................................................................................................
        ldp w8, w9, [x3, #8]                     // ....*..........................................................................................................................................................................
        smull v20.2D, v1.2S, v4.2S               // ....*..........................................................................................................................................................................
        ext v21.16B, v1.16B, v1.16B, #8          // ....*..........................................................................................................................................................................
        smull v22.2D, v0.2S, v3.2S               // .....*.........................................................................................................................................................................
        smull2 v23.2D, v1.4S, v7.4S              // .....*.........................................................................................................................................................................
        smlal v19.2D, v18.2S, v3.2S              // .....*.........................................................................................................................................................................
        ext v24.16B, v5.16B, v5.16B, #8          // .....*.........................................................................................................................................................................
        ext v25.16B, v1.16B, v5.16B, #8          // ......*........................................................................................................................................................................
        smull x24, w4, w10                       // ......*........................................................................................................................................................................
        smull v18.2D, v18.2S, v4.2S              // ......*........................................................................................................................................................................
        smlal v20.2D, v21.2S, v7.2S              // ......*........................................................................................................................................................................
        smull x26, w29, w13                      // .......*.......................................................................................................................................................................
        smlal2 v20.2D, v24.4S, v4.4S             // .......*.......................................................................................................................................................................
        smaddl x24, w29, w12, x24                // .......*.......................................................................................................................................................................
        smull v26.2D, v0.2S, v4.2S               // .......*.......................................................................................................................................................................
        smull x27, w6, w13                       // ........*......................................................................................................................................................................
        sub v25.4S, v0.4S, v25.4S                // ........*......................................................................................................................................................................
        smlal2 v18.2D, v21.4S, v3.4S             // ........*......................................................................................................................................................................
        smull x28, w7, w13                       // ........*......................................................................................................................................................................
        smlal2 v18.2D, v1.4S, v4.4S              // .........*.....................................................................................................................................................................
        ext v27.16B, v4.16B, v7.16B, #8          // .........*.....................................................................................................................................................................
        smaddl x26, w6, w12, x26                 // .........*.....................................................................................................................................................................
        ext v28.16B, v4.16B, v4.16B, #8          // .........*.....................................................................................................................................................................
        smlal v23.2D, v5.2S, v7.2S               // ..........*....................................................................................................................................................................
        smull x14, w1, w8                        // ..........*....................................................................................................................................................................
        sub v21.4S, v21.4S, v5.4S                // ..........*....................................................................................................................................................................
        sub v28.4S, v28.4S, v7.4S                // ..........*....................................................................................................................................................................
        smull x15, w1, w9                        // ...........*...................................................................................................................................................................
        smlal2 v26.2D, v0.4S, v3.4S              // ...........*...................................................................................................................................................................
        sub v27.4S, v3.4S, v27.4S                // ...........*...................................................................................................................................................................
        smull x16, w1, w10                       // ...........*...................................................................................................................................................................
        add v29.2D, v19.2D, v20.2D               // ............*..................................................................................................................................................................
        smull x21, w2, w10                       // ............*..................................................................................................................................................................
        smaddl x16, w2, w9, x16                  // ............*..................................................................................................................................................................
        sub w1, w1, w29                          // ............*..................................................................................................................................................................
        add v30.2D, v22.2D, v18.2D               // .............*.................................................................................................................................................................
        smaddl x21, w4, w9, x21                  // .............*.................................................................................................................................................................
        smlsl2 v18.2D, v25.4S, v28.4S            // .............*.................................................................................................................................................................
        smlsl2 v18.2D, v21.4S, v27.4S            // .............*.................................................................................................................................................................
        smlsl2 v20.2D, v21.4S, v28.4S            // ..............*................................................................................................................................................................
        smlal2 v23.2D, v5.4S, v4.4S              // ..............*................................................................................................................................................................
        smaddl x26, w7, w11, x26                 // ..............*................................................................................................................................................................
        sub w9, w9, w12                          // ..............*................................................................................................................................................................
        smaddl x15, w2, w8, x15                  // ...............*...............................................................................................................................................................
        ext v21.16B, v21.16B, v25.16B, #8        // ...............*...............................................................................................................................................................
        smull2 v28.2D, v21.4S, v28.4S            // ...............*...............................................................................................................................................................
        smaddl x27, w7, w12, x27                 // ...............*...............................................................................................................................................................
        smlsl v30.2D, v25.2S, v27.2S             // ................*..............................................................................................................................................................
        sub w10, w10, w13                        // ................*..............................................................................................................................................................
        ldp w12, w13, [x3, #88]                  // ................*..............................................................................................................................................................
        smlal v26.2D, v1.2S, v3.2S               // ................*..............................................................................................................................................................
        smaddl x21, w29, w11, x21                // .................*.............................................................................................................................................................
        sub w2, w2, w6                           // .................*.............................................................................................................................................................
        ext v27.16B, v27.16B, v27.16B, #8        // .................*.............................................................................................................................................................
        smaddl x16, w4, w8, x16                  // .................*.............................................................................................................................................................
        smull2 v31.2D, v24.4S, v7.4S             // ..................*............................................................................................................................................................
        stp q22, q19, [x0, #-320]                // ..................*............................................................................................................................................................ // @slothy:writes=["raw0_0", "raw0_1"]
        smaddl x24, w6, w11, x24                 // ..................*............................................................................................................................................................
        ldp w6, w5, [x3, #80]                    // ..................*............................................................................................................................................................
        smlsl v29.2D, v25.2S, v27.2S             // ...................*...........................................................................................................................................................
        sub w8, w8, w11                          // ...................*...........................................................................................................................................................
        sub w4, w4, w7                           // ...................*...........................................................................................................................................................
        smlsl2 v29.2D, v25.4S, v27.4S            // ...................*...........................................................................................................................................................
        add x20, x16, x26                        // ....................*..........................................................................................................................................................
        smsubl x20, w1, w10, x20                 // ....................*..........................................................................................................................................................
        smull2 v19.2D, v12.4S, v10.4S            // ....................*..........................................................................................................................................................
        smsubl x20, w4, w8, x20                  // ....................*..........................................................................................................................................................
        smull v22.2D, v6.2S, v9.2S               // .....................*.........................................................................................................................................................
        ext v27.16B, v27.16B, v27.16B, #8        // .....................*.........................................................................................................................................................
        sub v28.2D, v23.2D, v28.2D               // .....................*.........................................................................................................................................................
        add x17, x14, x21                        // .....................*.........................................................................................................................................................
        smsubl x20, w2, w9, x20                  // ......................*........................................................................................................................................................
        add x19, x15, x24                        // ......................*........................................................................................................................................................
        smsubl x19, w1, w9, x19                  // ......................*........................................................................................................................................................
        stp x14, x15, [x0, #240]                 // ......................*........................................................................................................................................................ // @slothy:writes=["raw5_0", "raw5_1"]
        add v28.2D, v26.2D, v28.2D               // .......................*.......................................................................................................................................................
        smlsl v28.2D, v21.2S, v27.2S             // .......................*.......................................................................................................................................................
        smlsl2 v28.2D, v25.4S, v27.4S            // .......................*.......................................................................................................................................................
        smsubl x19, w2, w8, x19                  // .......................*.......................................................................................................................................................
        ext v27.16B, v13.16B, v13.16B, #8        // ........................*......................................................................................................................................................
        smlal v31.2D, v24.2S, v7.2S              // ........................*......................................................................................................................................................
        ext v24.16B, v9.16B, v10.16B, #8         // ........................*......................................................................................................................................................
        smsubl x21, w2, w10, x21                 // ........................*......................................................................................................................................................
        smsubl x17, w1, w8, x17                  // .........................*.....................................................................................................................................................
        ldp w1, w2, [x3, #48]                    // .........................*.....................................................................................................................................................
        smull2 v25.2D, v5.4S, v7.4S              // .........................*.....................................................................................................................................................
        ext v21.16B, v12.16B, v13.16B, #8        // .........................*.....................................................................................................................................................
        smsubl x24, w4, w10, x24                 // ..........................*....................................................................................................................................................
        ldp w10, w11, [x3, #72]                  // ..........................*....................................................................................................................................................
        stp q26, q30, [x0, #-288]                // ..........................*.................................................................................................................................................... // @slothy:writes=["raw0_2", "raw0_3"]
        smlal v19.2D, v13.2S, v10.2S             // ..........................*....................................................................................................................................................
        smsubl x21, w4, w9, x21                  // ...........................*...................................................................................................................................................
        ldp w4, w29, [x3, #64]                   // ...........................*...................................................................................................................................................
        ldp w8, w9, [x3, #56]                    // ...........................*...................................................................................................................................................
        smlal2 v22.2D, v6.4S, v8.4S              // ...........................*...................................................................................................................................................
        smull x22, w6, w13                       // ............................*..................................................................................................................................................
        smull x23, w5, w13                       // ............................*..................................................................................................................................................
        ext v30.16B, v6.16B, v6.16B, #8          // ............................*..................................................................................................................................................
        sub v24.4S, v8.4S, v24.4S                // ............................*..................................................................................................................................................
        smlal v22.2D, v12.2S, v8.2S              // .............................*.................................................................................................................................................
        smlal2 v25.2D, v30.4S, v8.4S             // .............................*.................................................................................................................................................
        smaddl x25, w5, w12, x22                 // .............................*.................................................................................................................................................
        sub v21.4S, v6.4S, v21.4S                // .............................*.................................................................................................................................................
        ext v26.16B, v12.16B, v12.16B, #8        // ..............................*................................................................................................................................................
        stp x19, x20, [x0, #272]                 // ..............................*................................................................................................................................................ // @slothy:writes=["raw5_4", "raw5_5"]
        smlal v25.2D, v30.2S, v8.2S              // ..............................*................................................................................................................................................
        smull v30.2D, v30.2S, v9.2S              // ..............................*................................................................................................................................................
        smull x15, w2, w10                       // ...............................*...............................................................................................................................................
        smull x7, w29, w13                       // ...............................*...............................................................................................................................................
        stp q29, q28, [x0, #-256]                // ...............................*............................................................................................................................................... // @slothy:writes=["raw0_4", "raw0_5"]
        smlal v31.2D, v6.2S, v8.2S               // ...............................*...............................................................................................................................................
        smull x14, w4, w10                       // ................................*..............................................................................................................................................
        add v23.2D, v23.2D, v22.2D               // ................................*..............................................................................................................................................
        stp x16, x17, [x0, #256]                 // ................................*.............................................................................................................................................. // @slothy:writes=["raw5_2", "raw5_3"]
        smull v28.2D, v12.2S, v9.2S              // ................................*..............................................................................................................................................
        smaddl x28, w1, w9, x28                  // .................................*.............................................................................................................................................
        smlal2 v19.2D, v13.4S, v9.4S             // .................................*.............................................................................................................................................
        smaddl x28, w2, w8, x28                  // .................................*.............................................................................................................................................
        smlal2 v30.2D, v26.4S, v8.4S             // .................................*.............................................................................................................................................
        smull x22, w1, w10                       // ..................................*............................................................................................................................................
        add v20.2D, v20.2D, v25.2D               // ..................................*............................................................................................................................................
        sub w10, w10, w13                        // ..................................*............................................................................................................................................
        smaddl x15, w4, w9, x15                  // ..................................*............................................................................................................................................
        add x24, x24, x28                        // ...................................*...........................................................................................................................................
        add v18.2D, v18.2D, v31.2D               // ...................................*...........................................................................................................................................
        smlal2 v30.2D, v12.4S, v9.4S             // ...................................*...........................................................................................................................................
        smaddl x19, w2, w9, x22                  // ...................................*...........................................................................................................................................
        smlal v28.2D, v26.2S, v10.2S             // ....................................*..........................................................................................................................................
        sub w2, w2, w6                           // ....................................*..........................................................................................................................................
        smaddl x20, w4, w8, x19                  // ....................................*..........................................................................................................................................
        sub w9, w9, w12                          // ....................................*..........................................................................................................................................
        sub v26.4S, v26.4S, v13.4S               // .....................................*.........................................................................................................................................
        smlal2 v28.2D, v27.4S, v9.4S             // .....................................*.........................................................................................................................................
        smaddl x17, w6, w12, x7                  // .....................................*.........................................................................................................................................
        sub w4, w4, w5                           // .....................................*.........................................................................................................................................
        add v22.2D, v22.2D, v19.2D               // ......................................*........................................................................................................................................
        smaddl x17, w5, w11, x17                 // ......................................*........................................................................................................................................
        add v31.2D, v31.2D, v30.2D               // ......................................*........................................................................................................................................
        smlsl2 v30.2D, v26.4S, v24.4S            // ......................................*........................................................................................................................................
        add x26, x26, x20                        // .......................................*.......................................................................................................................................
        smlsl2 v22.2D, v21.4S, v24.4S            // .......................................*.......................................................................................................................................
        ext v26.16B, v26.16B, v21.16B, #8        // .......................................*.......................................................................................................................................
        smlsl v31.2D, v21.2S, v24.2S             // .......................................*.......................................................................................................................................
        smaddl x27, w1, w8, x27                  // ........................................*......................................................................................................................................
        sub w8, w8, w11                          // ........................................*......................................................................................................................................
        add x16, x20, x17                        // ........................................*......................................................................................................................................
        add v25.2D, v25.2D, v28.2D               // ........................................*......................................................................................................................................
        smlsl v22.2D, v26.2S, v24.2S             // .........................................*.....................................................................................................................................
        smaddl x15, w29, w11, x15                // .........................................*.....................................................................................................................................
        smsubl x13, w2, w9, x16                  // .........................................*.....................................................................................................................................
        ext v24.16B, v24.16B, v24.16B, #8        // .........................................*.....................................................................................................................................
        smull2 v29.2D, v27.4S, v10.4S            // ..........................................*....................................................................................................................................
        add x21, x21, x27                        // ..........................................*....................................................................................................................................
        stp x21, x24, [x0, #288]                 // ..........................................*.................................................................................................................................... // @slothy:writes=["raw5_6", "raw5_7"]
        smsubl x22, w4, w8, x13                  // ..........................................*....................................................................................................................................
        smlsl v25.2D, v21.2S, v24.2S             // ...........................................*...................................................................................................................................
        stp q23, q31, [x0, #-192]                // ...........................................*................................................................................................................................... // @slothy:writes=["raw0_8", "raw0_9"]
        ldp w19, w13, [x3, #136]                 // ...........................................*...................................................................................................................................
        sub w1, w1, w29                          // ...........................................*...................................................................................................................................
        add x27, x27, x15                        // ............................................*..................................................................................................................................
        ldp w7, w5, [x3, #128]                   // ............................................*..................................................................................................................................
        smsubl x15, w4, w9, x15                  // ............................................*..................................................................................................................................
        smlsl2 v25.2D, v21.4S, v24.4S            // ............................................*..................................................................................................................................
        stp q18, q20, [x0, #-224]                // .............................................*................................................................................................................................. // @slothy:writes=["raw0_6", "raw0_7"]
        smull v20.2D, v14.2S, v17.2S             // .............................................*.................................................................................................................................
        smlal v29.2D, v27.2S, v10.2S             // .............................................*.................................................................................................................................
        smaddl x16, w29, w12, x14                // .............................................*.................................................................................................................................
        sub v0.4S, v0.4S, v6.4S                  // ..............................................*................................................................................................................................
        smlal v29.2D, v14.2S, v16.2S             // ..............................................*................................................................................................................................
        ldp w20, w29, [x3, #112]                 // ..............................................*................................................................................................................................
        smaddl x16, w6, w11, x16                 // ..............................................*................................................................................................................................
        smull2 v27.2D, v13.4S, v10.4S            // ...............................................*...............................................................................................................................
        ldp w21, w11, [x3, #120]                 // ...............................................*...............................................................................................................................
        ext v24.16B, v9.16B, v9.16B, #8          // ...............................................*...............................................................................................................................
        smsubl x27, w1, w8, x27                  // ...............................................*...............................................................................................................................
        stp x26, x27, [x0, #304]                 // ................................................*.............................................................................................................................. // @slothy:writes=["raw5_8", "raw5_9"]
        smsubl x14, w1, w10, x22                 // ................................................*..............................................................................................................................
        sub v24.4S, v24.4S, v10.4S               // ................................................*..............................................................................................................................
        smlsl2 v22.2D, v26.4S, v24.4S            // ................................................*..............................................................................................................................
        smlsl2 v30.2D, v21.4S, v24.4S            // .................................................*.............................................................................................................................
        ldp w24, w12, [x3, #96]                  // .................................................*.............................................................................................................................
        smsubl x15, w2, w10, x15                 // .................................................*.............................................................................................................................
        sub v1.4S, v1.4S, v12.4S                 // .................................................*.............................................................................................................................
        add x28, x28, x16                        // ..................................................*............................................................................................................................
        smlal2 v20.2D, v14.4S, v16.4S            // ..................................................*............................................................................................................................
        smsubl x28, w1, w9, x28                  // ..................................................*............................................................................................................................
        ldp w26, w9, [x3, #104]                  // ..................................................*............................................................................................................................
        stp q25, q22, [x0, #-160]                // ...................................................*........................................................................................................................... // @slothy:writes=["raw0_10", "raw0_11"]
        smlal v20.2D, v15.2S, v16.2S             // ...................................................*...........................................................................................................................
        smsubl x16, w4, w10, x16                 // ...................................................*...........................................................................................................................
        ext v24.16B, v24.16B, v24.16B, #8        // ...................................................*...........................................................................................................................
        smull2 v21.2D, v15.4S, v11.4S            // ....................................................*..........................................................................................................................
        ext v22.16B, v16.16B, v17.16B, #8        // ....................................................*..........................................................................................................................
        smull x27, w29, w13                      // ....................................................*..........................................................................................................................
        smlsl v28.2D, v26.2S, v24.2S             // ....................................................*..........................................................................................................................
        ext v25.16B, v14.16B, v15.16B, #8        // .....................................................*.........................................................................................................................
        smsubl x28, w2, w8, x28                  // .....................................................*.........................................................................................................................
        stp x28, x14, [x0, #320]                 // .....................................................*......................................................................................................................... // @slothy:writes=["raw5_10", "raw5_11"]
        sub w10, w24, w29                        // .....................................................*.........................................................................................................................
        smlal v27.2D, v14.2S, v22.2S             // ......................................................*........................................................................................................................
        smaddl x27, w7, w19, x27                 // ......................................................*........................................................................................................................
        smlal v27.2D, v25.2S, v16.2S             // ......................................................*........................................................................................................................
        ext v24.16B, v15.16B, v2.16B, #8         // ......................................................*........................................................................................................................
        smull x28, w7, w13                       // .......................................................*.......................................................................................................................
        ext v26.16B, v17.16B, v11.16B, #8        // .......................................................*.......................................................................................................................
        smull2 v18.2D, v14.4S, v22.4S            // .......................................................*.......................................................................................................................
        smull x6, w20, w21                       // .......................................................*.......................................................................................................................
        smull x22, w24, w21                      // ........................................................*......................................................................................................................
        sub w8, w21, w13                         // ........................................................*......................................................................................................................
        smlal2 v21.2D, v24.4S, v26.4S            // ........................................................*......................................................................................................................
        sub v5.4S, v5.4S, v13.4S                 // ........................................................*......................................................................................................................
        smlal2 v21.2D, v2.4S, v17.4S             // .........................................................*.....................................................................................................................
        add v30.2D, v30.2D, v29.2D               // .........................................................*.....................................................................................................................
        smaddl x1, w24, w9, x23                  // .........................................................*.....................................................................................................................
        smlal2 v18.2D, v25.4S, v16.4S            // .........................................................*.....................................................................................................................
        smaddl x4, w24, w26, x25                 // ..........................................................*....................................................................................................................
        smull2 v31.2D, v25.4S, v22.4S            // ..........................................................*....................................................................................................................
        sub v3.4S, v3.4S, v8.4S                  // ..........................................................*....................................................................................................................
        sub v8.4S, v8.4S, v16.4S                 // ..........................................................*....................................................................................................................
        sub w25, w26, w11                        // ...........................................................*...................................................................................................................
        smull x24, w12, w21                      // ...........................................................*...................................................................................................................
        smlal2 v18.2D, v15.4S, v17.4S            // ...........................................................*...................................................................................................................
        sub v7.4S, v7.4S, v10.4S                 // ...........................................................*...................................................................................................................
        add v19.2D, v19.2D, v20.2D               // ............................................................*..................................................................................................................
        smaddl x2, w12, w9, x22                  // ............................................................*..................................................................................................................
        add x15, x15, x4                         // ............................................................*..................................................................................................................
        smull2 v23.2D, v24.4S, v11.4S            // ............................................................*..................................................................................................................
        smaddl x24, w20, w9, x24                 // .............................................................*.................................................................................................................
        smlal2 v31.2D, v15.4S, v26.4S            // .............................................................*.................................................................................................................
        smaddl x24, w29, w11, x24                // .............................................................*.................................................................................................................
        smlal2 v31.2D, v24.4S, v17.4S            // .............................................................*.................................................................................................................
        smaddl x21, w20, w26, x2                 // ..............................................................*................................................................................................................
        add v20.2D, v20.2D, v21.2D               // ..............................................................*................................................................................................................
        add x14, x4, x24                         // ..............................................................*................................................................................................................
        smaddl x23, w12, w26, x1                 // ..............................................................*................................................................................................................
        smlal2 v23.2D, v2.4S, v26.4S             // ...............................................................*...............................................................................................................
        add x17, x17, x21                        // ...............................................................*...............................................................................................................
        add v29.2D, v29.2D, v18.2D               // ...............................................................*...............................................................................................................
        add x16, x16, x23                        // ...............................................................*...............................................................................................................
        smaddl x27, w5, w11, x27                 // ................................................................*..............................................................................................................
        smsubl x22, w10, w25, x14                // ................................................................*..............................................................................................................
        sub v4.4S, v4.4S, v9.4S                  // ................................................................*..............................................................................................................
        sub w2, w12, w7                          // ................................................................*..............................................................................................................
        ldp w14, w12, [x3, #80]                  // .................................................................*.............................................................................................................
        sub v24.4S, v14.4S, v24.4S               // .................................................................*.............................................................................................................
        sub w9, w9, w19                          // .................................................................*.............................................................................................................
        sub w4, w20, w5                          // .................................................................*.............................................................................................................
        smaddl x28, w5, w19, x28                 // ..................................................................*............................................................................................................
        add x21, x21, x27                        // ..................................................................*............................................................................................................
        smaddl x26, w29, w19, x6                 // ..................................................................*............................................................................................................
        add x1, x17, x27                         // ..................................................................*............................................................................................................
        sub v26.4S, v16.4S, v26.4S               // ...................................................................*...........................................................................................................
        smull2 v16.2D, v2.4S, v11.4S             // ...................................................................*...........................................................................................................
        add v18.2D, v18.2D, v23.2D               // ...................................................................*...........................................................................................................
        add x24, x24, x28                        // ...................................................................*...........................................................................................................
        sub v25.4S, v25.4S, v2.4S                // ....................................................................*..........................................................................................................
        add x20, x22, x28                        // ....................................................................*..........................................................................................................
        add v28.2D, v28.2D, v27.2D               // ....................................................................*..........................................................................................................
        stp x27, x28, [x0, #496]                 // ....................................................................*.......................................................................................................... // @slothy:writes=["raw5_32", "raw5_33"]
        smlsl v29.2D, v24.2S, v26.2S             // .....................................................................*.........................................................................................................
        smsubl x21, w2, w9, x21                  // .....................................................................*.........................................................................................................
        sub v22.4S, v22.4S, v11.4S               // .....................................................................*.........................................................................................................
        smlsl2 v18.2D, v25.4S, v26.4S            // .....................................................................*.........................................................................................................
        stp x15, x16, [x0, #336]                 // ......................................................................*........................................................................................................ // @slothy:writes=["raw5_12", "raw5_13"]
        smull x29, w5, w13                       // ......................................................................*........................................................................................................
        add v27.2D, v27.2D, v31.2D               // ......................................................................*........................................................................................................
        smlsl2 v20.2D, v24.4S, v26.4S            // ......................................................................*........................................................................................................
        ext v26.16B, v22.16B, v26.16B, #8        // .......................................................................*.......................................................................................................
        sub w6, w12, w5                          // .......................................................................*.......................................................................................................
        smaddl x26, w7, w11, x26                 // .......................................................................*.......................................................................................................
        smlsl2 v20.2D, v25.4S, v26.4S            // .......................................................................*.......................................................................................................
        sub w27, w14, w7                         // ........................................................................*......................................................................................................
        str x29, [x0, #512]                      // ........................................................................*...................................................................................................... // @slothy:writes=["raw5_34"]
        sub v14.4S, v6.4S, v14.4S                // ........................................................................*......................................................................................................
        smsubl x21, w4, w25, x21                 // ........................................................................*......................................................................................................
        smsubl x24, w4, w9, x24                  // .........................................................................*.....................................................................................................
        sub v15.4S, v12.4S, v15.4S               // .........................................................................*.....................................................................................................
        add x28, x23, x26                        // .........................................................................*.....................................................................................................
        ldp w12, w5, [x3, #88]                   // .........................................................................*.....................................................................................................
        add x26, x26, x29                        // ..........................................................................*....................................................................................................
        smlsl v27.2D, v24.2S, v22.2S             // ..........................................................................*....................................................................................................
        smsubl x26, w4, w8, x26                  // ..........................................................................*....................................................................................................
        ldp w4, w11, [x3, #112]                  // ..........................................................................*....................................................................................................
        smlsl2 v27.2D, v24.4S, v26.4S            // ...........................................................................*...................................................................................................
        smsubl x14, w10, w9, x28                 // ...........................................................................*...................................................................................................
        ldp x7, x23, [x0, #320]                  // ...........................................................................*................................................................................................... // @slothy:reads=["raw5_10", "raw5_11"]
        stp q21, q23, [x0, #192]                 // ...........................................................................*................................................................................................... // @slothy:writes=["raw0_32", "raw0_33"]
        ldp q12, q6, [x0, #-192]                 // ............................................................................*.................................................................................................. // @slothy:reads=["raw0_8", "raw0_9"]
        add v21.2D, v19.2D, v21.2D               // ............................................................................*..................................................................................................
        smsubl x21, w10, w8, x21                 // ............................................................................*..................................................................................................
        add x16, x16, x26                        // ............................................................................*..................................................................................................
        ldp w9, w28, [x3, #64]                   // .............................................................................*.................................................................................................
        smsubl x24, w2, w8, x24                  // .............................................................................*.................................................................................................
        sub w13, w5, w13                         // .............................................................................*.................................................................................................
        smlsl2 v18.2D, v24.4S, v22.4S            // .............................................................................*.................................................................................................
        sub v11.4S, v10.4S, v11.4S               // ..............................................................................*................................................................................................
        sub w12, w12, w19                        // ..............................................................................*................................................................................................
        smsubl x10, w2, w25, x14                 // ..............................................................................*................................................................................................
        sub v17.4S, v9.4S, v17.4S                // ..............................................................................*................................................................................................
        ldp q9, q10, [x0, #-160]                 // ...............................................................................*............................................................................................... // @slothy:reads=["raw0_10", "raw0_11"]
        str x21, [x0, #472]                      // ...............................................................................*............................................................................................... // @slothy:writes=["raw5_29"]
        stp x24, x26, [x0, #480]                 // ...............................................................................*............................................................................................... // @slothy:writes=["raw5_30", "raw5_31"]
        ldp x8, x26, [x0, #288]                  // ...............................................................................*............................................................................................... // @slothy:reads=["raw5_6", "raw5_7"]
        stp x10, x21, [x0, #368]                 // ................................................................................*.............................................................................................. // @slothy:writes=["raw5_16", "raw5_17"]
        add v12.2D, v12.2D, v21.2D               // ................................................................................*..............................................................................................
        smlsl v20.2D, v24.2S, v26.2S             // ................................................................................*..............................................................................................
        add x21, x21, x23                        // ................................................................................*..............................................................................................
        add x15, x15, x24                        // .................................................................................*.............................................................................................
        ldp w5, w2, [x3, #96]                    // .................................................................................*.............................................................................................
        ldp w19, w25, [x3, #48]                  // .................................................................................*.............................................................................................
        add x14, x10, x29                        // .................................................................................*.............................................................................................
        add v31.2D, v31.2D, v16.2D               // ..................................................................................*............................................................................................
        sub w4, w9, w4                           // ..................................................................................*............................................................................................
        sub w29, w28, w11                        // ..................................................................................*............................................................................................
        smlsl v12.2D, v14.2S, v17.2S             // ..................................................................................*............................................................................................
        str q16, [x0, #224]                      // ...................................................................................*........................................................................................... // @slothy:writes=["raw0_34"]
        ldp w10, w11, [x3, #120]                 // ...................................................................................*...........................................................................................
        smlsl2 v21.2D, v15.4S, v11.4S            // ...................................................................................*...........................................................................................
        sub v2.4S, v13.4S, v2.4S                 // ...................................................................................*...........................................................................................
        smlsl2 v12.2D, v14.4S, v8.4S             // ....................................................................................*..........................................................................................
        add v16.2D, v27.2D, v16.2D               // ....................................................................................*..........................................................................................
        add x26, x26, x16                        // ....................................................................................*..........................................................................................
        smsubl x16, w4, w13, x16                 // ....................................................................................*..........................................................................................
        smlsl v12.2D, v15.2S, v8.2S              // .....................................................................................*.........................................................................................
        add x24, x8, x15                         // .....................................................................................*.........................................................................................
        ldp w8, w9, [x3, #104]                   // .....................................................................................*.........................................................................................
        smsubl x16, w29, w12, x16                // .....................................................................................*.........................................................................................
        ldp w23, w28, [x3, #72]                  // ......................................................................................*........................................................................................
        sub w19, w19, w5                         // ......................................................................................*........................................................................................
        smlsl v21.2D, v2.2S, v11.2S              // ......................................................................................*........................................................................................
        add x5, x7, x14                          // ......................................................................................*........................................................................................
        smsubl x7, w6, w13, x14                  // .......................................................................................*.......................................................................................
        smsubl x21, w19, w13, x21                // .......................................................................................*.......................................................................................
        add v10.2D, v20.2D, v10.2D               // .......................................................................................*.......................................................................................
        sub w2, w25, w2                          // .......................................................................................*.......................................................................................
        smlsl2 v31.2D, v25.4S, v22.4S            // ........................................................................................*......................................................................................
        smsubl x15, w2, w13, x15                 // ........................................................................................*......................................................................................
        ldp w14, w25, [x3, #56]                  // ........................................................................................*......................................................................................
        sub w11, w28, w11                        // ........................................................................................*......................................................................................
        ext v22.16B, v14.16B, v14.16B, #8        // .........................................................................................*.....................................................................................
        ldp q25, q13, [x0, #-224]                // .........................................................................................*..................................................................................... // @slothy:reads=["raw0_6", "raw0_7"]
        smsubl x15, w4, w12, x15                 // .........................................................................................*.....................................................................................
        smlsl2 v21.2D, v2.4S, v17.4S             // .........................................................................................*.....................................................................................
        sub w10, w23, w10                        // ..........................................................................................*....................................................................................
        add v9.2D, v9.2D, v16.2D                 // ..........................................................................................*....................................................................................
        smsubl x21, w2, w12, x21                 // ..........................................................................................*....................................................................................
        smlsl2 v16.2D, v2.4S, v11.4S             // ..........................................................................................*....................................................................................
        ext v26.16B, v15.16B, v15.16B, #8        // ...........................................................................................*...................................................................................
        smlsl2 v10.2D, v22.4S, v11.4S            // ...........................................................................................*...................................................................................
        smsubl x21, w4, w11, x21                 // ...........................................................................................*...................................................................................
        stp q18, q31, [x0, #160]                 // ...........................................................................................*................................................................................... // @slothy:writes=["raw0_30", "raw0_31"]
        smsubl x28, w19, w12, x5                 // ............................................................................................*..................................................................................
        smlsl v10.2D, v22.2S, v11.2S             // ............................................................................................*..................................................................................
        add v31.2D, v28.2D, v31.2D               // ............................................................................................*..................................................................................
        str q20, [x0, #144]                      // ............................................................................................*.................................................................................. // @slothy:writes=["raw0_29"]
        smlsl2 v10.2D, v26.4S, v17.4S            // .............................................................................................*.................................................................................
        ext v24.16B, v2.16B, v2.16B, #8          // .............................................................................................*.................................................................................
        smsubl x21, w29, w10, x21                // .............................................................................................*.................................................................................
        smlsl v10.2D, v26.2S, v17.2S             // .............................................................................................*.................................................................................
        add v18.2D, v30.2D, v18.2D               // ..............................................................................................*................................................................................
        ldp x23, x5, [x0, #304]                  // ..............................................................................................*................................................................................ // @slothy:reads=["raw5_8", "raw5_9"]
        smsubl x28, w2, w11, x28                 // ..............................................................................................*................................................................................
        sub w8, w14, w8                          // ..............................................................................................*................................................................................
        smlsl v9.2D, v14.2S, v11.2S              // ...............................................................................................*...............................................................................
        smsubl x16, w27, w11, x16                // ...............................................................................................*...............................................................................
        sub w9, w25, w9                          // ...............................................................................................*...............................................................................
        add v13.2D, v13.2D, v31.2D               // ...............................................................................................*...............................................................................
        smlsl2 v9.2D, v14.4S, v17.4S             // ................................................................................................*..............................................................................
        smsubl x24, w19, w8, x24                 // ................................................................................................*..............................................................................
        add v25.2D, v25.2D, v18.2D               // ................................................................................................*..............................................................................
        smlsl2 v18.2D, v14.4S, v11.4S            // ................................................................................................*..............................................................................
        add v23.2D, v29.2D, v23.2D               // .................................................................................................*.............................................................................
        smsubl x26, w19, w9, x26                 // .................................................................................................*.............................................................................
        smlsl2 v10.2D, v24.4S, v8.4S             // .................................................................................................*.............................................................................
        smlsl2 v13.2D, v22.4S, v8.4S             // .................................................................................................*.............................................................................
        smsubl x16, w6, w10, x16                 // ..................................................................................................*............................................................................
        smsubl x26, w2, w8, x26                  // ..................................................................................................*............................................................................
        add v6.2D, v6.2D, v23.2D                 // ..................................................................................................*............................................................................
        add x14, x5, x20                         // ..................................................................................................*............................................................................
        smlsl v18.2D, v15.2S, v11.2S             // ...................................................................................................*...........................................................................
        smsubl x25, w27, w13, x20                // ...................................................................................................*...........................................................................
        add x20, x23, x1                         // ...................................................................................................*...........................................................................
        smlsl v9.2D, v15.2S, v17.2S              // ...................................................................................................*...........................................................................
        smsubl x25, w6, w12, x25                 // ....................................................................................................*..........................................................................
        smsubl x13, w29, w13, x1                 // ....................................................................................................*..........................................................................
        smlsl2 v23.2D, v24.4S, v11.4S            // ....................................................................................................*..........................................................................
        stp x25, x7, [x0, #456]                  // ....................................................................................................*.......................................................................... // @slothy:writes=["raw5_27", "raw5_28"]
        ldp w1, w25, [x3, #40]                   // .....................................................................................................*.........................................................................
        smsubl x7, w27, w12, x13                 // .....................................................................................................*.........................................................................
        ldp w12, w13, [x3, #136]                 // .....................................................................................................*.........................................................................
        smlsl v23.2D, v24.2S, v11.2S             // .....................................................................................................*.........................................................................
        smsubl x14, w19, w11, x14                // ......................................................................................................*........................................................................
        smlsl2 v9.2D, v15.4S, v8.4S              // ......................................................................................................*........................................................................
        smsubl x14, w2, w10, x14                 // ......................................................................................................*........................................................................
        smlsl2 v31.2D, v26.4S, v11.4S            // ......................................................................................................*........................................................................
        smsubl x19, w19, w10, x20                // .......................................................................................................*.......................................................................
        smlsl v31.2D, v26.2S, v11.2S             // .......................................................................................................*.......................................................................
        smsubl x20, w2, w9, x19                  // .......................................................................................................*.......................................................................
        ldp w2, w19, [x3, #0]                    // .......................................................................................................*.......................................................................
        sub w12, w1, w12                         // ........................................................................................................*......................................................................
        smlsl v13.2D, v22.2S, v8.2S              // ........................................................................................................*......................................................................
        stp q23, q16, [x0, #112]                 // ........................................................................................................*...................................................................... // @slothy:writes=["raw0_27", "raw0_28"]
        sub w13, w25, w13                        // ........................................................................................................*......................................................................
        ldp w1, w25, [x3, #96]                   // .........................................................................................................*.....................................................................
        add v11.4S, v7.4S, v11.4S                // .........................................................................................................*.....................................................................
        smsubl x28, w4, w10, x28                 // .........................................................................................................*.....................................................................
        smlsl2 v18.2D, v15.4S, v17.4S            // .........................................................................................................*.....................................................................
        add v15.4S, v1.4S, v15.4S                // ..........................................................................................................*....................................................................
        smlsl v18.2D, v2.2S, v17.2S              // ..........................................................................................................*....................................................................
        smsubl x7, w6, w11, x7                   // ..........................................................................................................*....................................................................
        smsubl x15, w29, w11, x15                // ..........................................................................................................*....................................................................
        smlsl v25.2D, v14.2S, v8.2S              // ...........................................................................................................*...................................................................
        smsubl x15, w27, w10, x15                // ...........................................................................................................*...................................................................
        ldp w10, w11, [x3, #24]                  // ...........................................................................................................*...................................................................
        stp x16, x7, [x0, #440]                  // ...........................................................................................................*................................................................... // @slothy:writes=["raw5_25", "raw5_26"]
        ldp w16, w7, [x3, #120]                  // ............................................................................................................*..................................................................
        smlsl v10.2D, v24.2S, v8.2S              // ............................................................................................................*..................................................................
        sub w1, w2, w1                           // ............................................................................................................*..................................................................
        smsubl x2, w4, w8, x20                   // ............................................................................................................*..................................................................
        add v14.4S, v0.4S, v14.4S                // .............................................................................................................*.................................................................
        sub w20, w19, w25                        // .............................................................................................................*.................................................................
        smlsl2 v18.2D, v2.4S, v8.4S              // .............................................................................................................*.................................................................
        smsubl x19, w29, w9, x28                 // .............................................................................................................*.................................................................
        ext v16.16B, v15.16B, v15.16B, #8        // ..............................................................................................................*................................................................
        smlsl2 v6.2D, v22.4S, v17.4S             // ..............................................................................................................*................................................................
        ext v23.16B, v14.16B, v14.16B, #8        // ..............................................................................................................*................................................................
        smlsl2 v31.2D, v24.4S, v17.4S            // ..............................................................................................................*................................................................
        ldp w25, w28, [x3, #112]                 // ...............................................................................................................*...............................................................
        smsubl x4, w4, w9, x14                   // ...............................................................................................................*...............................................................
        smlsl v31.2D, v24.2S, v17.2S             // ...............................................................................................................*...............................................................
        smsubl x21, w27, w9, x21                 // ...............................................................................................................*...............................................................
        smlsl v6.2D, v22.2S, v17.2S              // ................................................................................................................*..............................................................
        sub w11, w11, w7                         // ................................................................................................................*..............................................................
        add v17.4S, v4.4S, v17.4S                // ................................................................................................................*..............................................................
        ldp w14, w7, [x3, #104]                  // ................................................................................................................*..............................................................
        sub w10, w10, w16                        // .................................................................................................................*.............................................................
        stp q10, q18, [x0, #48]                  // .................................................................................................................*............................................................. // @slothy:writes=["raw0_23", "raw0_24"]
        smlsl v27.2D, v14.2S, v11.2S             // .................................................................................................................*.............................................................
        smsubl x15, w6, w9, x15                  // .................................................................................................................*.............................................................
        ldp w16, w9, [x3, #16]                   // ..................................................................................................................*............................................................
        smlsl v9.2D, v2.2S, v8.2S                // ..................................................................................................................*............................................................
        smsubl x29, w29, w8, x4                  // ..................................................................................................................*............................................................
        stp q31, q21, [x0, #80]                  // ..................................................................................................................*............................................................ // @slothy:writes=["raw0_25", "raw0_26"]
        smlsl2 v20.2D, v23.4S, v11.4S            // ...................................................................................................................*...........................................................
        smsubl x21, w6, w8, x21                  // ...................................................................................................................*...........................................................
        ldp w6, w4, [x3, #32]                    // ...................................................................................................................*...........................................................
        add v2.4S, v5.4S, v2.4S                  // ...................................................................................................................*...........................................................
        smsubl x22, w1, w11, x22                 // ....................................................................................................................*..........................................................
        smlsl v19.2D, v14.2S, v17.2S             // ....................................................................................................................*..........................................................
        smsubl x27, w27, w8, x19                 // ....................................................................................................................*..........................................................
        ldp x8, x19, [x0, #336]                  // ....................................................................................................................*.......................................................... // @slothy:reads=["raw5_12", "raw5_13"]
        sub w9, w9, w28                          // .....................................................................................................................*.........................................................
        sub w28, w16, w25                        // .....................................................................................................................*.........................................................
        ldp w16, w25, [x3, #8]                   // .....................................................................................................................*.........................................................
        ext v21.16B, v2.16B, v2.16B, #8          // .....................................................................................................................*.........................................................
        stp x21, x15, [x0, #424]                 // ......................................................................................................................*........................................................ // @slothy:writes=["raw5_23", "raw5_24"]
        ldp w21, w15, [x3, #128]                 // ......................................................................................................................*........................................................
        sub w25, w25, w7                         // ......................................................................................................................*........................................................
        sub w7, w16, w14                         // ......................................................................................................................*........................................................
        ldp x16, x14, [x0, #368]                 // .......................................................................................................................*....................................................... // @slothy:reads=["raw5_16", "raw5_17"]
        smlsl2 v29.2D, v23.4S, v17.4S            // .......................................................................................................................*.......................................................
        smlsl v29.2D, v23.2S, v17.2S             // .......................................................................................................................*.......................................................
        smsubl x24, w20, w13, x24                // .......................................................................................................................*.......................................................
        smlsl2 v9.2D, v2.4S, v11.4S              // ........................................................................................................................*......................................................
        str q9, [x0, #32]                        // ........................................................................................................................*...................................................... // @slothy:writes=["raw0_22"]
        sub w4, w4, w15                          // ........................................................................................................................*......................................................
        smlsl v20.2D, v23.2S, v11.2S             // ........................................................................................................................*......................................................
        smsubl x15, w9, w13, x2                  // .........................................................................................................................*.....................................................
        sub w6, w6, w21                          // .........................................................................................................................*.....................................................
        smlsl2 v25.2D, v14.4S, v11.4S            // .........................................................................................................................*.....................................................
        smsubl x24, w28, w12, x24                // .........................................................................................................................*.....................................................
        add v9.4S, v3.4S, v8.4S                  // ..........................................................................................................................*....................................................
        smlsl2 v27.2D, v14.4S, v17.4S            // ..........................................................................................................................*....................................................
        smlsl2 v20.2D, v16.4S, v17.4S            // ..........................................................................................................................*....................................................
        smsubl x26, w28, w13, x26                // ..........................................................................................................................*....................................................
        ldp w2, w21, [x3, #72]                   // ...........................................................................................................................*...................................................
        smlsl2 v6.2D, v26.4S, v8.4S              // ...........................................................................................................................*...................................................
        ldp q31, q18, [x0, #-256]                // ...........................................................................................................................*................................................... // @slothy:reads=["raw0_4", "raw0_5"]
        smsubl x26, w9, w12, x26                 // ...........................................................................................................................*...................................................
        smsubl x17, w1, w10, x17                 // ............................................................................................................................*..................................................
        smlsl v20.2D, v16.2S, v17.2S             // ............................................................................................................................*..................................................
        smlsl v25.2D, v15.2S, v11.2S             // ............................................................................................................................*..................................................
        smsubl x24, w9, w11, x24                 // ............................................................................................................................*..................................................
        smlsl2 v12.2D, v15.4S, v11.4S            // .............................................................................................................................*.................................................
        smsubl x27, w4, w13, x27                 // .............................................................................................................................*.................................................
        str x27, [x0, #416]                      // .............................................................................................................................*................................................. // @slothy:writes=["raw5_22"]
        smlsl v6.2D, v26.2S, v8.2S               // .............................................................................................................................*.................................................
        smsubl x24, w6, w10, x24                 // ..............................................................................................................................*................................................
        smlsl v27.2D, v15.2S, v17.2S             // ..............................................................................................................................*................................................
        smsubl x26, w6, w11, x26                 // ..............................................................................................................................*................................................
        smlsl2 v13.2D, v16.4S, v11.4S            // ..............................................................................................................................*................................................
        smsubl x24, w4, w25, x24                 // ...............................................................................................................................*...............................................
        smlsl v12.2D, v2.2S, v11.2S              // ...............................................................................................................................*...............................................
        smsubl x27, w6, w12, x15                 // ...............................................................................................................................*...............................................
        smlsl2 v12.2D, v2.4S, v17.4S             // ...............................................................................................................................*...............................................
        smlsl2 v25.2D, v15.4S, v17.4S            // ................................................................................................................................*..............................................
        smsubl x27, w4, w11, x27                 // ................................................................................................................................*..............................................
        smlsl2 v28.2D, v23.4S, v9.4S             // ................................................................................................................................*..............................................
        smsubl x15, w1, w12, x16                 // ................................................................................................................................*..............................................
        smsubl x16, w1, w13, x14                 // .................................................................................................................................*.............................................
        smlsl2 v6.2D, v21.4S, v11.4S             // .................................................................................................................................*.............................................
        ldp q8, q26, [x0, #-160]                 // .................................................................................................................................*............................................. // @slothy:reads=["raw0_10", "raw0_11"]
        smsubl x14, w6, w13, x29                 // .................................................................................................................................*.............................................
        ldp x13, x29, [x0, #272]                 // ..................................................................................................................................*............................................ // @slothy:reads=["raw5_4", "raw5_5"]
        smlsl v6.2D, v21.2S, v11.2S              // ..................................................................................................................................*............................................
        stp q12, q6, [x0, #0]                    // ..................................................................................................................................*............................................ // @slothy:writes=["raw0_20", "raw0_21"]
        smsubl x15, w20, w11, x15                // ..................................................................................................................................*............................................
        ldp q6, q12, [x0, #-224]                 // ...................................................................................................................................*........................................... // @slothy:reads=["raw0_6", "raw0_7"]
        smlsl2 v20.2D, v21.4S, v9.4S             // ...................................................................................................................................*...........................................
        smsubl x16, w20, w12, x16                // ...................................................................................................................................*...........................................
        smlsl v20.2D, v21.2S, v9.2S              // ...................................................................................................................................*...........................................
        smsubl x11, w28, w11, x16                // ....................................................................................................................................*..........................................
        smlsl v25.2D, v2.2S, v17.2S              // ....................................................................................................................................*..........................................
        smsubl x16, w4, w12, x14                 // ....................................................................................................................................*..........................................
        ldp w12, w14, [x3, #24]                  // ....................................................................................................................................*..........................................
        stp x27, x16, [x0, #400]                 // .....................................................................................................................................*......................................... // @slothy:writes=["raw5_20", "raw5_21"]
        ldp x27, x16, [x0, #256]                 // .....................................................................................................................................*......................................... // @slothy:reads=["raw5_2", "raw5_3"]
        smsubl x15, w28, w10, x15                // .....................................................................................................................................*.........................................
        smlsl2 v19.2D, v14.4S, v9.4S             // .....................................................................................................................................*.........................................
        smsubl x11, w9, w10, x11                 // ......................................................................................................................................*........................................
        smlsl2 v29.2D, v16.4S, v9.4S             // ......................................................................................................................................*........................................
        sub w12, w12, w2                         // ......................................................................................................................................*........................................
        smsubl x2, w20, w10, x22                 // ......................................................................................................................................*........................................
        smlsl2 v25.2D, v2.4S, v9.4S              // .......................................................................................................................................*.......................................
        sub w22, w14, w21                        // .......................................................................................................................................*.......................................
        ldp x14, x21, [x0, #320]                 // .......................................................................................................................................*....................................... // @slothy:reads=["raw5_10", "raw5_11"]
        smlsl2 v27.2D, v15.4S, v9.4S             // .......................................................................................................................................*.......................................
        smsubl x26, w4, w10, x26                 // ........................................................................................................................................*......................................
        stp x24, x26, [x0, #384]                 // ........................................................................................................................................*...................................... // @slothy:writes=["raw5_18", "raw5_19"]
        ldp w10, w24, [x3, #80]                  // ........................................................................................................................................*......................................
        ldp q10, q22, [x0, #-192]                // ........................................................................................................................................*...................................... // @slothy:reads=["raw0_8", "raw0_9"]
        smsubl x26, w6, w25, x11                 // .........................................................................................................................................*.....................................
        smlsl v27.2D, v2.2S, v9.2S               // .........................................................................................................................................*.....................................
        ldp q2, q24, [x0, #-288]                 // .........................................................................................................................................*..................................... // @slothy:reads=["raw0_2", "raw0_3"]
        smlsl v29.2D, v16.2S, v9.2S              // .........................................................................................................................................*.....................................
        smsubl x11, w4, w7, x26                  // ..........................................................................................................................................*....................................
        ldp w4, w26, [x3, #32]                   // ..........................................................................................................................................*....................................
        add x13, x13, x14                        // ..........................................................................................................................................*....................................
        smlsl v28.2D, v23.2S, v9.2S              // ..........................................................................................................................................*....................................
        smsubl x14, w9, w25, x15                 // ...........................................................................................................................................*...................................
        add x15, x29, x21                        // ...........................................................................................................................................*...................................
        ldp x29, x21, [x0, #288]                 // ...........................................................................................................................................*................................... // @slothy:reads=["raw5_6", "raw5_7"]
        smlsl v30.2D, v14.2S, v9.2S              // ...........................................................................................................................................*...................................
        smsubl x6, w6, w7, x14                   // ............................................................................................................................................*..................................
        add x14, x6, x13                         // ............................................................................................................................................*..................................
        add v8.2D, v31.2D, v8.2D                 // ............................................................................................................................................*..................................
        add x6, x11, x15                         // ............................................................................................................................................*..................................
        smsubl x11, w20, w25, x17                // .............................................................................................................................................*.................................
        smlsl v19.2D, v15.2S, v9.2S              // .............................................................................................................................................*.................................
        smlsl v13.2D, v16.2S, v11.2S             // .............................................................................................................................................*.................................
        add v26.2D, v18.2D, v26.2D               // .............................................................................................................................................*.................................
        smsubl x17, w1, w25, x19                 // ..............................................................................................................................................*................................
        str x6, [x0, #376]                       // ..............................................................................................................................................*................................ // @slothy:writes=["raw5_17"]
        sub w26, w26, w24                        // ..............................................................................................................................................*................................
        ldp x19, x6, [x0, #240]                  // ..............................................................................................................................................*................................ // @slothy:reads=["raw5_0", "raw5_1"]
        smsubl x20, w20, w7, x17                 // ...............................................................................................................................................*...............................
        sub w17, w4, w10                         // ...............................................................................................................................................*...............................
        add v27.2D, v27.2D, v8.2D                // ...............................................................................................................................................*...............................
        ldp w4, w10, [x3, #8]                    // ...............................................................................................................................................*...............................
        smlsl2 v13.2D, v21.4S, v17.4S            // ................................................................................................................................................*..............................
        smsubl x24, w28, w25, x2                 // ................................................................................................................................................*..............................
        ldp w25, w2, [x3, #56]                   // ................................................................................................................................................*..............................
        sub w10, w10, w2                         // ................................................................................................................................................*..............................
        sub w2, w4, w25                          // .................................................................................................................................................*.............................
        smlsl v13.2D, v21.2S, v17.2S             // .................................................................................................................................................*.............................
        stp q25, q13, [x0, #-32]                 // .................................................................................................................................................*............................. // @slothy:writes=["raw0_18", "raw0_19"]
        smsubl x9, w9, w7, x24                   // .................................................................................................................................................*.............................
        add x24, x19, x29                        // ..................................................................................................................................................*............................
        ldp w19, w29, [x3, #48]                  // ..................................................................................................................................................*............................
        ldp w4, w25, [x3, #0]                    // ..................................................................................................................................................*............................
        smsubl x1, w1, w7, x8                    // ..................................................................................................................................................*............................
        add x8, x6, x21                          // ...................................................................................................................................................*...........................
        ldp q13, q25, [x0, #-320]                // ...................................................................................................................................................*........................... // @slothy:reads=["raw0_0", "raw0_1"]
        smsubl x6, w28, w7, x11                  // ...................................................................................................................................................*...........................
        ldp w21, w28, [x3, #16]                  // ...................................................................................................................................................*...........................
        ext v17.16B, v0.16B, v0.16B, #8          // ....................................................................................................................................................*..........................
        add x7, x20, x8                          // ....................................................................................................................................................*..........................
        ldp w11, w20, [x3, #64]                  // ....................................................................................................................................................*..........................
        sub w4, w4, w19                          // ....................................................................................................................................................*..........................
        add x1, x1, x24                          // .....................................................................................................................................................*.........................
        sub w19, w25, w29                        // .....................................................................................................................................................*.........................
        add v20.2D, v20.2D, v26.2D               // .....................................................................................................................................................*.........................
        smlsl v8.2D, v0.2S, v7.2S                // .....................................................................................................................................................*.........................
        smlsl2 v8.2D, v0.4S, v4.4S               // ......................................................................................................................................................*........................
        smlsl2 v27.2D, v5.4S, v7.4S              // ......................................................................................................................................................*........................
        add v22.2D, v24.2D, v22.2D               // ......................................................................................................................................................*........................
        add x25, x27, x23                        // ......................................................................................................................................................*........................
        add x27, x16, x5                         // .......................................................................................................................................................*.......................
        add v10.2D, v2.2D, v10.2D                // .......................................................................................................................................................*.......................
        smsubl x29, w4, w2, x24                  // .......................................................................................................................................................*.......................
        smlsl v8.2D, v1.2S, v4.2S                // .......................................................................................................................................................*.......................
        smsubl x24, w4, w10, x8                  // ........................................................................................................................................................*......................
        ldp w23, w16, [x3, #88]                  // ........................................................................................................................................................*......................
        ldp w5, w8, [x3, #40]                    // ........................................................................................................................................................*......................
        smsubl x24, w19, w2, x24                 // ........................................................................................................................................................*......................
        stp x29, x24, [x0, #288]                 // .........................................................................................................................................................*..................... // @slothy:writes=["raw5_6", "raw5_7"]
        add x29, x6, x25                         // .........................................................................................................................................................*.....................
        add v19.2D, v19.2D, v10.2D               // .........................................................................................................................................................*.....................
        add x24, x9, x27                         // .........................................................................................................................................................*.....................
        smlsl v10.2D, v0.2S, v4.2S               // ..........................................................................................................................................................*....................
        add v29.2D, v29.2D, v22.2D               // ..........................................................................................................................................................*....................
        smsubl x6, w4, w12, x25                  // ..........................................................................................................................................................*....................
        sub w25, w28, w20                        // ..........................................................................................................................................................*....................
        smlsl2 v22.2D, v17.4S, v4.4S             // ...........................................................................................................................................................*...................
        smsubl x9, w19, w10, x6                  // ...........................................................................................................................................................*...................
        sub w6, w21, w11                         // ...........................................................................................................................................................*...................
        add v6.2D, v13.2D, v6.2D                 // ...........................................................................................................................................................*...................
        ext v13.16B, v1.16B, v1.16B, #8          // ............................................................................................................................................................*..................
        smsubl x27, w4, w22, x27                 // ............................................................................................................................................................*..................
        smlsl2 v10.2D, v0.4S, v3.4S              // ............................................................................................................................................................*..................
        sub w20, w5, w23                         // ............................................................................................................................................................*..................
        smlsl2 v19.2D, v1.4S, v7.4S              // .............................................................................................................................................................*.................
        smsubl x27, w19, w12, x27                // .............................................................................................................................................................*.................
        smsubl x28, w6, w2, x9                   // .............................................................................................................................................................*.................
        add v12.2D, v25.2D, v12.2D               // .............................................................................................................................................................*.................
        sub w21, w8, w16                         // ..............................................................................................................................................................*................
        smsubl x27, w6, w10, x27                 // ..............................................................................................................................................................*................
        smlsl v10.2D, v1.2S, v3.2S               // ..............................................................................................................................................................*................
        smlsl2 v26.2D, v17.4S, v7.4S             // ..............................................................................................................................................................*................
        smsubl x27, w25, w2, x27                 // ...............................................................................................................................................................*...............
        smlsl v19.2D, v5.2S, v7.2S               // ...............................................................................................................................................................*...............
        add v28.2D, v28.2D, v12.2D               // ...............................................................................................................................................................*...............
        smsubl x11, w4, w20, x13                 // ...............................................................................................................................................................*...............
        smlsl v22.2D, v17.2S, v4.2S              // ................................................................................................................................................................*..............
        smsubl x9, w4, w21, x15                  // ................................................................................................................................................................*..............
        add v30.2D, v30.2D, v6.2D                // ................................................................................................................................................................*..............
        ext v25.16B, v5.16B, v5.16B, #8          // ................................................................................................................................................................*..............
        smsubl x5, w19, w22, x11                 // .................................................................................................................................................................*.............
        smsubl x23, w19, w20, x9                 // .................................................................................................................................................................*.............
        smlsl v26.2D, v17.2S, v7.2S              // .................................................................................................................................................................*.............
        smlsl2 v30.2D, v0.4S, v7.4S              // .................................................................................................................................................................*.............
        smsubl x15, w6, w21, x7                  // ..................................................................................................................................................................*............
        smsubl x8, w19, w21, x1                  // ..................................................................................................................................................................*............
        smlsl2 v22.2D, v13.4S, v3.4S             // ..................................................................................................................................................................*............
        smsubl x16, w6, w12, x5                  // ..................................................................................................................................................................*............
        smlsl2 v26.2D, v13.4S, v4.4S             // ...................................................................................................................................................................*...........
        smlsl2 v28.2D, v13.4S, v7.4S             // ...................................................................................................................................................................*...........
        smsubl x13, w6, w22, x23                 // ...................................................................................................................................................................*...........
        smlsl2 v8.2D, v1.4S, v3.4S               // ...................................................................................................................................................................*...........
        smsubl x4, w6, w20, x8                   // ....................................................................................................................................................................*..........
        smlsl v26.2D, v13.2S, v4.2S              // ....................................................................................................................................................................*..........
        smsubl x11, w25, w10, x16                // ....................................................................................................................................................................*..........
        stp x28, x27, [x0, #304]                 // ....................................................................................................................................................................*.......... // @slothy:writes=["raw5_8", "raw5_9"]
        smsubl x9, w25, w22, x4                  // .....................................................................................................................................................................*.........
        smlsl v28.2D, v13.2S, v7.2S              // .....................................................................................................................................................................*.........
        smlsl2 v12.2D, v17.4S, v3.4S             // .....................................................................................................................................................................*.........
        smsubl x7, w25, w12, x13                 // .....................................................................................................................................................................*.........
        smlsl v6.2D, v0.2S, v3.2S                // ......................................................................................................................................................................*........
        smsubl x16, w25, w21, x29                // ......................................................................................................................................................................*........
        smlsl2 v28.2D, v25.4S, v4.4S             // ......................................................................................................................................................................*........
        smsubl x28, w17, w2, x11                 // ......................................................................................................................................................................*........
        smlsl v12.2D, v17.2S, v3.2S              // .......................................................................................................................................................................*.......
        stp q6, q12, [x0, #-224]                 // .......................................................................................................................................................................*....... // @slothy:writes=["raw0_6", "raw0_7"]
        smsubl x15, w25, w20, x15                // .......................................................................................................................................................................*.......
        smsubl x19, w17, w10, x7                 // .......................................................................................................................................................................*.......
        smlsl v28.2D, v25.2S, v4.2S              // ........................................................................................................................................................................*......
        smlsl v30.2D, v1.2S, v7.2S               // ........................................................................................................................................................................*......
        smsubl x1, w17, w12, x9                  // ........................................................................................................................................................................*......
        smlsl2 v30.2D, v1.4S, v4.4S              // ........................................................................................................................................................................*......
        smsubl x15, w17, w22, x15                // .........................................................................................................................................................................*.....
        smsubl x5, w17, w21, x24                 // .........................................................................................................................................................................*.....
        smlsl v30.2D, v5.2S, v4.2S               // .........................................................................................................................................................................*.....
        smlsl2 v26.2D, v25.4S, v3.4S             // .........................................................................................................................................................................*.....
        smsubl x23, w26, w2, x19                 // ..........................................................................................................................................................................*....
        stp x28, x23, [x0, #320]                 // ..........................................................................................................................................................................*.... // @slothy:writes=["raw5_10", "raw5_11"]
        smlsl2 v29.2D, v25.4S, v7.4S             // ..........................................................................................................................................................................*....
        stp q27, q20, [x0, #-64]                 // ..........................................................................................................................................................................*.... // @slothy:writes=["raw0_16", "raw0_17"]
        smlsl v26.2D, v25.2S, v3.2S              // ...........................................................................................................................................................................*...
        smsubl x19, w26, w21, x14                // ...........................................................................................................................................................................*...
        str x19, [x0, #368]                      // ...........................................................................................................................................................................*... // @slothy:writes=["raw5_16"]
        smsubl x21, w26, w10, x1                 // ...........................................................................................................................................................................*...
        smlsl2 v30.2D, v5.4S, v3.4S              // ............................................................................................................................................................................*..
        stp q30, q28, [x0, #-128]                // ............................................................................................................................................................................*.. // @slothy:writes=["raw0_12", "raw0_13"]
        smlsl2 v19.2D, v5.4S, v4.4S              // ............................................................................................................................................................................*..
        smsubl x15, w26, w12, x15                // ............................................................................................................................................................................*..
        stp x21, x15, [x0, #336]                 // .............................................................................................................................................................................*. // @slothy:writes=["raw5_12", "raw5_13"]
        smsubl x16, w17, w20, x16                // .............................................................................................................................................................................*.
        smlsl v29.2D, v25.2S, v7.2S              // .............................................................................................................................................................................*.
        stp q19, q29, [x0, #-96]                 // .............................................................................................................................................................................*. // @slothy:writes=["raw0_14", "raw0_15"]
        smsubl x17, w26, w20, x5                 // ..............................................................................................................................................................................*
        smlsl v22.2D, v13.2S, v3.2S              // ..............................................................................................................................................................................*
        stp q10, q22, [x0, #-192]                // ..............................................................................................................................................................................* // @slothy:writes=["raw0_8", "raw0_9"]
        smsubl x16, w26, w22, x16                // ..............................................................................................................................................................................*
        stp x16, x17, [x0, #352]                 // ...............................................................................................................................................................................* // @slothy:writes=["raw5_14", "raw5_15"]
        smlsl v8.2D, v5.2S, v3.2S                // ...............................................................................................................................................................................*
        stp q8, q26, [x0, #-160]                 // ...............................................................................................................................................................................* // @slothy:writes=["raw0_10", "raw0_11"]

                                                  // ------------------------------------------------------------------------------ cycle (expected) ------------------------------------------------------------------------------->
                                                  // 0                        25                       50                       75                       100                      125                      150
                                                  // |------------------------|------------------------|------------------------|------------------------|------------------------|------------------------|-------------------------
        // ldp q0, q1, [x1, #0]                   // *...............................................................................................................................................................................
        // ldr q2, [x1, #128]                     // *...............................................................................................................................................................................
        // ldp q3, q4, [x2, #0]                   // *...............................................................................................................................................................................
        // ldp w12, w13, [x3, #40]                // *...............................................................................................................................................................................
        // ldp q5, q6, [x1, #32]                  // .*..............................................................................................................................................................................
        // ldp w4, w29, [x3, #16]                 // .*..............................................................................................................................................................................
        // ldp q7, q8, [x2, #32]                  // .*..............................................................................................................................................................................
        // ldp w10, w11, [x3, #24]                // .*..............................................................................................................................................................................
        // ldp q9, q10, [x2, #64]                 // ..*.............................................................................................................................................................................
        // ldr q11, [x2, #128]                    // ..*.............................................................................................................................................................................
        // ldp q12, q13, [x1, #64]                // ..*.............................................................................................................................................................................
        // ldp w6, w7, [x3, #32]                  // ..*.............................................................................................................................................................................
        // ldp q14, q15, [x1, #96]                // ...*............................................................................................................................................................................
        // ldp q16, q17, [x2, #96]                // ...*............................................................................................................................................................................
        // ldp w1, w2, [x3, #0]                   // ...*............................................................................................................................................................................
        // ext v18.16b, v0.16b, v0.16b, #8        // ...*............................................................................................................................................................................
        // smull2 v19.2d, v18.4s, v3.4s           // ....*...........................................................................................................................................................................
        // ldp w8, w9, [x3, #8]                   // ....*...........................................................................................................................................................................
        // smull v20.2d, v1.2s, v4.2s             // ....*...........................................................................................................................................................................
        // ext v21.16b, v1.16b, v1.16b, #8        // ....*...........................................................................................................................................................................
        // smull v22.2d, v0.2s, v3.2s             // .....*..........................................................................................................................................................................
        // smull2 v23.2d, v1.4s, v7.4s            // .....*..........................................................................................................................................................................
        // smlal v19.2d, v18.2s, v3.2s            // .....*..........................................................................................................................................................................
        // ext v24.16b, v5.16b, v5.16b, #8        // .....*..........................................................................................................................................................................
        // ext v25.16b, v1.16b, v5.16b, #8        // ......*.........................................................................................................................................................................
        // smull x24, w4, w10                     // ......*.........................................................................................................................................................................
        // smull v18.2d, v18.2s, v4.2s            // ......*.........................................................................................................................................................................
        // smlal v20.2d, v21.2s, v7.2s            // ......*.........................................................................................................................................................................
        // smull x26, w29, w13                    // .......*........................................................................................................................................................................
        // smlal2 v20.2d, v24.4s, v4.4s           // .......*........................................................................................................................................................................
        // smaddl x24, w29, w12, x24              // .......*........................................................................................................................................................................
        // smull v26.2d, v0.2s, v4.2s             // .......*........................................................................................................................................................................
        // smull x27, w6, w13                     // ........*.......................................................................................................................................................................
        // sub v25.4s, v0.4s, v25.4s              // ........*.......................................................................................................................................................................
        // smlal2 v18.2d, v21.4s, v3.4s           // ........*.......................................................................................................................................................................
        // smull x28, w7, w13                     // ........*.......................................................................................................................................................................
        // smlal2 v18.2d, v1.4s, v4.4s            // .........*......................................................................................................................................................................
        // ext v27.16b, v4.16b, v7.16b, #8        // .........*......................................................................................................................................................................
        // smaddl x26, w6, w12, x26               // .........*......................................................................................................................................................................
        // ext v28.16b, v4.16b, v4.16b, #8        // .........*......................................................................................................................................................................
        // smlal v23.2d, v5.2s, v7.2s             // ..........*.....................................................................................................................................................................
        // smull x14, w1, w8                      // ..........*.....................................................................................................................................................................
        // sub v21.4s, v21.4s, v5.4s              // ..........*.....................................................................................................................................................................
        // sub v28.4s, v28.4s, v7.4s              // ..........*.....................................................................................................................................................................
        // smull x15, w1, w9                      // ...........*....................................................................................................................................................................
        // smlal2 v26.2d, v0.4s, v3.4s            // ...........*....................................................................................................................................................................
        // sub v27.4s, v3.4s, v27.4s              // ...........*....................................................................................................................................................................
        // smull x16, w1, w10                     // ...........*....................................................................................................................................................................
        // add v29.2d, v19.2d, v20.2d             // ............*...................................................................................................................................................................
        // smull x21, w2, w10                     // ............*...................................................................................................................................................................
        // smaddl x16, w2, w9, x16                // ............*...................................................................................................................................................................
        // sub w1, w1, w29                        // ............*...................................................................................................................................................................
        // add v30.2d, v22.2d, v18.2d             // .............*..................................................................................................................................................................
        // smaddl x21, w4, w9, x21                // .............*..................................................................................................................................................................
        // smlsl2 v18.2d, v25.4s, v28.4s          // .............*..................................................................................................................................................................
        // smlsl2 v18.2d, v21.4s, v27.4s          // .............*..................................................................................................................................................................
        // smlsl2 v20.2d, v21.4s, v28.4s          // ..............*.................................................................................................................................................................
        // smlal2 v23.2d, v5.4s, v4.4s            // ..............*.................................................................................................................................................................
        // smaddl x26, w7, w11, x26               // ..............*.................................................................................................................................................................
        // sub w9, w9, w12                        // ..............*.................................................................................................................................................................
        // smaddl x15, w2, w8, x15                // ...............*................................................................................................................................................................
        // ext v21.16b, v21.16b, v25.16b, #8      // ...............*................................................................................................................................................................
        // smull2 v28.2d, v21.4s, v28.4s          // ...............*................................................................................................................................................................
        // smaddl x27, w7, w12, x27               // ...............*................................................................................................................................................................
        // smlsl v30.2d, v25.2s, v27.2s           // ................*...............................................................................................................................................................
        // sub w10, w10, w13                      // ................*...............................................................................................................................................................
        // ldp w12, w13, [x3, #88]                // ................*...............................................................................................................................................................
        // smlal v26.2d, v1.2s, v3.2s             // ................*...............................................................................................................................................................
        // smaddl x21, w29, w11, x21              // .................*..............................................................................................................................................................
        // sub w2, w2, w6                         // .................*..............................................................................................................................................................
        // ext v27.16b, v27.16b, v27.16b, #8      // .................*..............................................................................................................................................................
        // smaddl x16, w4, w8, x16                // .................*..............................................................................................................................................................
        // smull2 v31.2d, v24.4s, v7.4s           // ..................*.............................................................................................................................................................
        // stp q22, q19, [x0, #-320]              // ..................*.............................................................................................................................................................
        // smaddl x24, w6, w11, x24               // ..................*.............................................................................................................................................................
        // ldp w6, w5, [x3, #80]                  // ..................*.............................................................................................................................................................
        // smlsl v29.2d, v25.2s, v27.2s           // ...................*............................................................................................................................................................
        // sub w8, w8, w11                        // ...................*............................................................................................................................................................
        // sub w4, w4, w7                         // ...................*............................................................................................................................................................
        // smlsl2 v29.2d, v25.4s, v27.4s          // ...................*............................................................................................................................................................
        // add x20, x16, x26                      // ....................*...........................................................................................................................................................
        // smsubl x20, w1, w10, x20               // ....................*...........................................................................................................................................................
        // smull2 v19.2d, v12.4s, v10.4s          // ....................*...........................................................................................................................................................
        // smsubl x20, w4, w8, x20                // ....................*...........................................................................................................................................................
        // smull v22.2d, v6.2s, v9.2s             // .....................*..........................................................................................................................................................
        // ext v27.16b, v27.16b, v27.16b, #8      // .....................*..........................................................................................................................................................
        // sub v28.2d, v23.2d, v28.2d             // .....................*..........................................................................................................................................................
        // add x17, x14, x21                      // .....................*..........................................................................................................................................................
        // smsubl x20, w2, w9, x20                // ......................*.........................................................................................................................................................
        // add x19, x15, x24                      // ......................*.........................................................................................................................................................
        // smsubl x19, w1, w9, x19                // ......................*.........................................................................................................................................................
        // stp x14, x15, [x0, #240]               // ......................*.........................................................................................................................................................
        // add v28.2d, v26.2d, v28.2d             // .......................*........................................................................................................................................................
        // smlsl v28.2d, v21.2s, v27.2s           // .......................*........................................................................................................................................................
        // smlsl2 v28.2d, v25.4s, v27.4s          // .......................*........................................................................................................................................................
        // smsubl x19, w2, w8, x19                // .......................*........................................................................................................................................................
        // ext v27.16b, v13.16b, v13.16b, #8      // ........................*.......................................................................................................................................................
        // smlal v31.2d, v24.2s, v7.2s            // ........................*.......................................................................................................................................................
        // ext v24.16b, v9.16b, v10.16b, #8       // ........................*.......................................................................................................................................................
        // smsubl x21, w2, w10, x21               // ........................*.......................................................................................................................................................
        // smsubl x17, w1, w8, x17                // .........................*......................................................................................................................................................
        // ldp w1, w2, [x3, #48]                  // .........................*......................................................................................................................................................
        // smull2 v25.2d, v5.4s, v7.4s            // .........................*......................................................................................................................................................
        // ext v21.16b, v12.16b, v13.16b, #8      // .........................*......................................................................................................................................................
        // smsubl x24, w4, w10, x24               // ..........................*.....................................................................................................................................................
        // ldp w10, w11, [x3, #72]                // ..........................*.....................................................................................................................................................
        // stp q26, q30, [x0, #-288]              // ..........................*.....................................................................................................................................................
        // smlal v19.2d, v13.2s, v10.2s           // ..........................*.....................................................................................................................................................
        // smsubl x21, w4, w9, x21                // ...........................*....................................................................................................................................................
        // ldp w4, w29, [x3, #64]                 // ...........................*....................................................................................................................................................
        // ldp w8, w9, [x3, #56]                  // ...........................*....................................................................................................................................................
        // smlal2 v22.2d, v6.4s, v8.4s            // ...........................*....................................................................................................................................................
        // smull x22, w6, w13                     // ............................*...................................................................................................................................................
        // smull x23, w5, w13                     // ............................*...................................................................................................................................................
        // ext v30.16b, v6.16b, v6.16b, #8        // ............................*...................................................................................................................................................
        // sub v24.4s, v8.4s, v24.4s              // ............................*...................................................................................................................................................
        // smlal v22.2d, v12.2s, v8.2s            // .............................*..................................................................................................................................................
        // smlal2 v25.2d, v30.4s, v8.4s           // .............................*..................................................................................................................................................
        // smaddl x25, w5, w12, x22               // .............................*..................................................................................................................................................
        // sub v21.4s, v6.4s, v21.4s              // .............................*..................................................................................................................................................
        // ext v26.16b, v12.16b, v12.16b, #8      // ..............................*.................................................................................................................................................
        // stp x19, x20, [x0, #272]               // ..............................*.................................................................................................................................................
        // smlal v25.2d, v30.2s, v8.2s            // ..............................*.................................................................................................................................................
        // smull v30.2d, v30.2s, v9.2s            // ..............................*.................................................................................................................................................
        // smull x15, w2, w10                     // ...............................*................................................................................................................................................
        // smull x7, w29, w13                     // ...............................*................................................................................................................................................
        // stp q29, q28, [x0, #-256]              // ...............................*................................................................................................................................................
        // smlal v31.2d, v6.2s, v8.2s             // ...............................*................................................................................................................................................
        // smull x14, w4, w10                     // ................................*...............................................................................................................................................
        // add v23.2d, v23.2d, v22.2d             // ................................*...............................................................................................................................................
        // stp x16, x17, [x0, #256]               // ................................*...............................................................................................................................................
        // smull v28.2d, v12.2s, v9.2s            // ................................*...............................................................................................................................................
        // smaddl x28, w1, w9, x28                // .................................*..............................................................................................................................................
        // smlal2 v19.2d, v13.4s, v9.4s           // .................................*..............................................................................................................................................
        // smaddl x28, w2, w8, x28                // .................................*..............................................................................................................................................
        // smlal2 v30.2d, v26.4s, v8.4s           // .................................*..............................................................................................................................................
        // smull x22, w1, w10                     // ..................................*.............................................................................................................................................
        // add v20.2d, v20.2d, v25.2d             // ..................................*.............................................................................................................................................
        // sub w10, w10, w13                      // ..................................*.............................................................................................................................................
        // smaddl x15, w4, w9, x15                // ..................................*.............................................................................................................................................
        // add x24, x24, x28                      // ...................................*............................................................................................................................................
        // add v18.2d, v18.2d, v31.2d             // ...................................*............................................................................................................................................
        // smlal2 v30.2d, v12.4s, v9.4s           // ...................................*............................................................................................................................................
        // smaddl x19, w2, w9, x22                // ...................................*............................................................................................................................................
        // smlal v28.2d, v26.2s, v10.2s           // ....................................*...........................................................................................................................................
        // sub w2, w2, w6                         // ....................................*...........................................................................................................................................
        // smaddl x20, w4, w8, x19                // ....................................*...........................................................................................................................................
        // sub w9, w9, w12                        // ....................................*...........................................................................................................................................
        // sub v26.4s, v26.4s, v13.4s             // .....................................*..........................................................................................................................................
        // smlal2 v28.2d, v27.4s, v9.4s           // .....................................*..........................................................................................................................................
        // smaddl x17, w6, w12, x7                // .....................................*..........................................................................................................................................
        // sub w4, w4, w5                         // .....................................*..........................................................................................................................................
        // add v22.2d, v22.2d, v19.2d             // ......................................*.........................................................................................................................................
        // smaddl x17, w5, w11, x17               // ......................................*.........................................................................................................................................
        // add v31.2d, v31.2d, v30.2d             // ......................................*.........................................................................................................................................
        // smlsl2 v30.2d, v26.4s, v24.4s          // ......................................*.........................................................................................................................................
        // add x26, x26, x20                      // .......................................*........................................................................................................................................
        // smlsl2 v22.2d, v21.4s, v24.4s          // .......................................*........................................................................................................................................
        // ext v26.16b, v26.16b, v21.16b, #8      // .......................................*........................................................................................................................................
        // smlsl v31.2d, v21.2s, v24.2s           // .......................................*........................................................................................................................................
        // smaddl x27, w1, w8, x27                // ........................................*.......................................................................................................................................
        // sub w8, w8, w11                        // ........................................*.......................................................................................................................................
        // add x16, x20, x17                      // ........................................*.......................................................................................................................................
        // add v25.2d, v25.2d, v28.2d             // ........................................*.......................................................................................................................................
        // smlsl v22.2d, v26.2s, v24.2s           // .........................................*......................................................................................................................................
        // smaddl x15, w29, w11, x15              // .........................................*......................................................................................................................................
        // smsubl x13, w2, w9, x16                // .........................................*......................................................................................................................................
        // ext v24.16b, v24.16b, v24.16b, #8      // .........................................*......................................................................................................................................
        // smull2 v29.2d, v27.4s, v10.4s          // ..........................................*.....................................................................................................................................
        // add x21, x21, x27                      // ..........................................*.....................................................................................................................................
        // stp x21, x24, [x0, #288]               // ..........................................*.....................................................................................................................................
        // smsubl x22, w4, w8, x13                // ..........................................*.....................................................................................................................................
        // smlsl v25.2d, v21.2s, v24.2s           // ...........................................*....................................................................................................................................
        // stp q23, q31, [x0, #-192]              // ...........................................*....................................................................................................................................
        // ldp w19, w13, [x3, #136]               // ...........................................*....................................................................................................................................
        // sub w1, w1, w29                        // ...........................................*....................................................................................................................................
        // add x27, x27, x15                      // ............................................*...................................................................................................................................
        // ldp w7, w5, [x3, #128]                 // ............................................*...................................................................................................................................
        // smsubl x15, w4, w9, x15                // ............................................*...................................................................................................................................
        // smlsl2 v25.2d, v21.4s, v24.4s          // ............................................*...................................................................................................................................
        // stp q18, q20, [x0, #-224]              // .............................................*..................................................................................................................................
        // smull v20.2d, v14.2s, v17.2s           // .............................................*..................................................................................................................................
        // smlal v29.2d, v27.2s, v10.2s           // .............................................*..................................................................................................................................
        // smaddl x16, w29, w12, x14              // .............................................*..................................................................................................................................
        // sub v0.4s, v0.4s, v6.4s                // ..............................................*.................................................................................................................................
        // smlal v29.2d, v14.2s, v16.2s           // ..............................................*.................................................................................................................................
        // ldp w20, w29, [x3, #112]               // ..............................................*.................................................................................................................................
        // smaddl x16, w6, w11, x16               // ..............................................*.................................................................................................................................
        // smull2 v27.2d, v13.4s, v10.4s          // ...............................................*................................................................................................................................
        // ldp w21, w11, [x3, #120]               // ...............................................*................................................................................................................................
        // ext v24.16b, v9.16b, v9.16b, #8        // ...............................................*................................................................................................................................
        // smsubl x27, w1, w8, x27                // ...............................................*................................................................................................................................
        // stp x26, x27, [x0, #304]               // ................................................*...............................................................................................................................
        // smsubl x14, w1, w10, x22               // ................................................*...............................................................................................................................
        // sub v24.4s, v24.4s, v10.4s             // ................................................*...............................................................................................................................
        // smlsl2 v22.2d, v26.4s, v24.4s          // ................................................*...............................................................................................................................
        // smlsl2 v30.2d, v21.4s, v24.4s          // .................................................*..............................................................................................................................
        // ldp w24, w12, [x3, #96]                // .................................................*..............................................................................................................................
        // smsubl x15, w2, w10, x15               // .................................................*..............................................................................................................................
        // sub v1.4s, v1.4s, v12.4s               // .................................................*..............................................................................................................................
        // add x28, x28, x16                      // ..................................................*.............................................................................................................................
        // smlal2 v20.2d, v14.4s, v16.4s          // ..................................................*.............................................................................................................................
        // smsubl x28, w1, w9, x28                // ..................................................*.............................................................................................................................
        // ldp w26, w9, [x3, #104]                // ..................................................*.............................................................................................................................
        // stp q25, q22, [x0, #-160]              // ...................................................*............................................................................................................................
        // smlal v20.2d, v15.2s, v16.2s           // ...................................................*............................................................................................................................
        // smsubl x16, w4, w10, x16               // ...................................................*............................................................................................................................
        // ext v24.16b, v24.16b, v24.16b, #8      // ...................................................*............................................................................................................................
        // smull2 v21.2d, v15.4s, v11.4s          // ....................................................*...........................................................................................................................
        // ext v22.16b, v16.16b, v17.16b, #8      // ....................................................*...........................................................................................................................
        // smull x27, w29, w13                    // ....................................................*...........................................................................................................................
        // smlsl v28.2d, v26.2s, v24.2s           // ....................................................*...........................................................................................................................
        // ext v25.16b, v14.16b, v15.16b, #8      // .....................................................*..........................................................................................................................
        // smsubl x28, w2, w8, x28                // .....................................................*..........................................................................................................................
        // stp x28, x14, [x0, #320]               // .....................................................*..........................................................................................................................
        // sub w10, w24, w29                      // .....................................................*..........................................................................................................................
        // smlal v27.2d, v14.2s, v22.2s           // ......................................................*.........................................................................................................................
        // smaddl x27, w7, w19, x27               // ......................................................*.........................................................................................................................
        // smlal v27.2d, v25.2s, v16.2s           // ......................................................*.........................................................................................................................
        // ext v24.16b, v15.16b, v2.16b, #8       // ......................................................*.........................................................................................................................
        // smull x28, w7, w13                     // .......................................................*........................................................................................................................
        // ext v26.16b, v17.16b, v11.16b, #8      // .......................................................*........................................................................................................................
        // smull2 v18.2d, v14.4s, v22.4s          // .......................................................*........................................................................................................................
        // smull x6, w20, w21                     // .......................................................*........................................................................................................................
        // smull x22, w24, w21                    // ........................................................*.......................................................................................................................
        // sub w8, w21, w13                       // ........................................................*.......................................................................................................................
        // smlal2 v21.2d, v24.4s, v26.4s          // ........................................................*.......................................................................................................................
        // sub v5.4s, v5.4s, v13.4s               // ........................................................*.......................................................................................................................
        // smlal2 v21.2d, v2.4s, v17.4s           // .........................................................*......................................................................................................................
        // add v30.2d, v30.2d, v29.2d             // .........................................................*......................................................................................................................
        // smaddl x1, w24, w9, x23                // .........................................................*......................................................................................................................
        // smlal2 v18.2d, v25.4s, v16.4s          // .........................................................*......................................................................................................................
        // smaddl x4, w24, w26, x25               // ..........................................................*.....................................................................................................................
        // smull2 v31.2d, v25.4s, v22.4s          // ..........................................................*.....................................................................................................................
        // sub v3.4s, v3.4s, v8.4s                // ..........................................................*.....................................................................................................................
        // sub v8.4s, v8.4s, v16.4s               // ..........................................................*.....................................................................................................................
        // sub w25, w26, w11                      // ...........................................................*....................................................................................................................
        // smull x24, w12, w21                    // ...........................................................*....................................................................................................................
        // smlal2 v18.2d, v15.4s, v17.4s          // ...........................................................*....................................................................................................................
        // sub v7.4s, v7.4s, v10.4s               // ...........................................................*....................................................................................................................
        // add v19.2d, v19.2d, v20.2d             // ............................................................*...................................................................................................................
        // smaddl x2, w12, w9, x22                // ............................................................*...................................................................................................................
        // add x15, x15, x4                       // ............................................................*...................................................................................................................
        // smull2 v23.2d, v24.4s, v11.4s          // ............................................................*...................................................................................................................
        // smaddl x24, w20, w9, x24               // .............................................................*..................................................................................................................
        // smlal2 v31.2d, v15.4s, v26.4s          // .............................................................*..................................................................................................................
        // smaddl x24, w29, w11, x24              // .............................................................*..................................................................................................................
        // smlal2 v31.2d, v24.4s, v17.4s          // .............................................................*..................................................................................................................
        // smaddl x21, w20, w26, x2               // ..............................................................*.................................................................................................................
        // add v20.2d, v20.2d, v21.2d             // ..............................................................*.................................................................................................................
        // add x14, x4, x24                       // ..............................................................*.................................................................................................................
        // smaddl x23, w12, w26, x1               // ..............................................................*.................................................................................................................
        // smlal2 v23.2d, v2.4s, v26.4s           // ...............................................................*................................................................................................................
        // add x17, x17, x21                      // ...............................................................*................................................................................................................
        // add v29.2d, v29.2d, v18.2d             // ...............................................................*................................................................................................................
        // add x16, x16, x23                      // ...............................................................*................................................................................................................
        // smaddl x27, w5, w11, x27               // ................................................................*...............................................................................................................
        // smsubl x22, w10, w25, x14              // ................................................................*...............................................................................................................
        // sub v4.4s, v4.4s, v9.4s                // ................................................................*...............................................................................................................
        // sub w2, w12, w7                        // ................................................................*...............................................................................................................
        // ldp w14, w12, [x3, #80]                // .................................................................*..............................................................................................................
        // sub v24.4s, v14.4s, v24.4s             // .................................................................*..............................................................................................................
        // sub w9, w9, w19                        // .................................................................*..............................................................................................................
        // sub w4, w20, w5                        // .................................................................*..............................................................................................................
        // smaddl x28, w5, w19, x28               // ..................................................................*.............................................................................................................
        // add x21, x21, x27                      // ..................................................................*.............................................................................................................
        // smaddl x26, w29, w19, x6               // ..................................................................*.............................................................................................................
        // add x1, x17, x27                       // ..................................................................*.............................................................................................................
        // sub v26.4s, v16.4s, v26.4s             // ...................................................................*............................................................................................................
        // smull2 v16.2d, v2.4s, v11.4s           // ...................................................................*............................................................................................................
        // add v18.2d, v18.2d, v23.2d             // ...................................................................*............................................................................................................
        // add x24, x24, x28                      // ...................................................................*............................................................................................................
        // sub v25.4s, v25.4s, v2.4s              // ....................................................................*...........................................................................................................
        // add x20, x22, x28                      // ....................................................................*...........................................................................................................
        // add v28.2d, v28.2d, v27.2d             // ....................................................................*...........................................................................................................
        // stp x27, x28, [x0, #496]               // ....................................................................*...........................................................................................................
        // smlsl v29.2d, v24.2s, v26.2s           // .....................................................................*..........................................................................................................
        // smsubl x21, w2, w9, x21                // .....................................................................*..........................................................................................................
        // sub v22.4s, v22.4s, v11.4s             // .....................................................................*..........................................................................................................
        // smlsl2 v18.2d, v25.4s, v26.4s          // .....................................................................*..........................................................................................................
        // stp x15, x16, [x0, #336]               // ......................................................................*.........................................................................................................
        // smull x29, w5, w13                     // ......................................................................*.........................................................................................................
        // add v27.2d, v27.2d, v31.2d             // ......................................................................*.........................................................................................................
        // smlsl2 v20.2d, v24.4s, v26.4s          // ......................................................................*.........................................................................................................
        // ext v26.16b, v22.16b, v26.16b, #8      // .......................................................................*........................................................................................................
        // sub w6, w12, w5                        // .......................................................................*........................................................................................................
        // smaddl x26, w7, w11, x26               // .......................................................................*........................................................................................................
        // smlsl2 v20.2d, v25.4s, v26.4s          // .......................................................................*........................................................................................................
        // sub w27, w14, w7                       // ........................................................................*.......................................................................................................
        // str x29, [x0, #512]                    // ........................................................................*.......................................................................................................
        // sub v14.4s, v6.4s, v14.4s              // ........................................................................*.......................................................................................................
        // smsubl x21, w4, w25, x21               // ........................................................................*.......................................................................................................
        // smsubl x24, w4, w9, x24                // .........................................................................*......................................................................................................
        // sub v15.4s, v12.4s, v15.4s             // .........................................................................*......................................................................................................
        // add x28, x23, x26                      // .........................................................................*......................................................................................................
        // ldp w12, w5, [x3, #88]                 // .........................................................................*......................................................................................................
        // add x26, x26, x29                      // ..........................................................................*.....................................................................................................
        // smlsl v27.2d, v24.2s, v22.2s           // ..........................................................................*.....................................................................................................
        // smsubl x26, w4, w8, x26                // ..........................................................................*.....................................................................................................
        // ldp w4, w11, [x3, #112]                // ..........................................................................*.....................................................................................................
        // smlsl2 v27.2d, v24.4s, v26.4s          // ...........................................................................*....................................................................................................
        // smsubl x14, w10, w9, x28               // ...........................................................................*....................................................................................................
        // ldp x7, x23, [x0, #320]                // ...........................................................................*....................................................................................................
        // stp q21, q23, [x0, #192]               // ...........................................................................*....................................................................................................
        // ldp q12, q6, [x0, #-192]               // ............................................................................*...................................................................................................
        // add v21.2d, v19.2d, v21.2d             // ............................................................................*...................................................................................................
        // smsubl x21, w10, w8, x21               // ............................................................................*...................................................................................................
        // add x16, x16, x26                      // ............................................................................*...................................................................................................
        // ldp w9, w28, [x3, #64]                 // .............................................................................*..................................................................................................
        // smsubl x24, w2, w8, x24                // .............................................................................*..................................................................................................
        // sub w13, w5, w13                       // .............................................................................*..................................................................................................
        // smlsl2 v18.2d, v24.4s, v22.4s          // .............................................................................*..................................................................................................
        // sub v11.4s, v10.4s, v11.4s             // ..............................................................................*.................................................................................................
        // sub w12, w12, w19                      // ..............................................................................*.................................................................................................
        // smsubl x10, w2, w25, x14               // ..............................................................................*.................................................................................................
        // sub v17.4s, v9.4s, v17.4s              // ..............................................................................*.................................................................................................
        // ldp q9, q10, [x0, #-160]               // ...............................................................................*................................................................................................
        // str x21, [x0, #472]                    // ...............................................................................*................................................................................................
        // stp x24, x26, [x0, #480]               // ...............................................................................*................................................................................................
        // ldp x8, x26, [x0, #288]                // ...............................................................................*................................................................................................
        // stp x10, x21, [x0, #368]               // ................................................................................*...............................................................................................
        // add v12.2d, v12.2d, v21.2d             // ................................................................................*...............................................................................................
        // smlsl v20.2d, v24.2s, v26.2s           // ................................................................................*...............................................................................................
        // add x21, x21, x23                      // ................................................................................*...............................................................................................
        // add x15, x15, x24                      // .................................................................................*..............................................................................................
        // ldp w5, w2, [x3, #96]                  // .................................................................................*..............................................................................................
        // ldp w19, w25, [x3, #48]                // .................................................................................*..............................................................................................
        // add x14, x10, x29                      // .................................................................................*..............................................................................................
        // add v31.2d, v31.2d, v16.2d             // ..................................................................................*.............................................................................................
        // sub w4, w9, w4                         // ..................................................................................*.............................................................................................
        // sub w29, w28, w11                      // ..................................................................................*.............................................................................................
        // smlsl v12.2d, v14.2s, v17.2s           // ..................................................................................*.............................................................................................
        // str q16, [x0, #224]                    // ...................................................................................*............................................................................................
        // ldp w10, w11, [x3, #120]               // ...................................................................................*............................................................................................
        // smlsl2 v21.2d, v15.4s, v11.4s          // ...................................................................................*............................................................................................
        // sub v2.4s, v13.4s, v2.4s               // ...................................................................................*............................................................................................
        // smlsl2 v12.2d, v14.4s, v8.4s           // ....................................................................................*...........................................................................................
        // add v16.2d, v27.2d, v16.2d             // ....................................................................................*...........................................................................................
        // add x26, x26, x16                      // ....................................................................................*...........................................................................................
        // smsubl x16, w4, w13, x16               // ....................................................................................*...........................................................................................
        // smlsl v12.2d, v15.2s, v8.2s            // .....................................................................................*..........................................................................................
        // add x24, x8, x15                       // .....................................................................................*..........................................................................................
        // ldp w8, w9, [x3, #104]                 // .....................................................................................*..........................................................................................
        // smsubl x16, w29, w12, x16              // .....................................................................................*..........................................................................................
        // ldp w23, w28, [x3, #72]                // ......................................................................................*.........................................................................................
        // sub w19, w19, w5                       // ......................................................................................*.........................................................................................
        // smlsl v21.2d, v2.2s, v11.2s            // ......................................................................................*.........................................................................................
        // add x5, x7, x14                        // ......................................................................................*.........................................................................................
        // smsubl x7, w6, w13, x14                // .......................................................................................*........................................................................................
        // smsubl x21, w19, w13, x21              // .......................................................................................*........................................................................................
        // add v10.2d, v20.2d, v10.2d             // .......................................................................................*........................................................................................
        // sub w2, w25, w2                        // .......................................................................................*........................................................................................
        // smlsl2 v31.2d, v25.4s, v22.4s          // ........................................................................................*.......................................................................................
        // smsubl x15, w2, w13, x15               // ........................................................................................*.......................................................................................
        // ldp w14, w25, [x3, #56]                // ........................................................................................*.......................................................................................
        // sub w11, w28, w11                      // ........................................................................................*.......................................................................................
        // ext v22.16b, v14.16b, v14.16b, #8      // .........................................................................................*......................................................................................
        // ldp q25, q13, [x0, #-224]              // .........................................................................................*......................................................................................
        // smsubl x15, w4, w12, x15               // .........................................................................................*......................................................................................
        // smlsl2 v21.2d, v2.4s, v17.4s           // .........................................................................................*......................................................................................
        // sub w10, w23, w10                      // ..........................................................................................*.....................................................................................
        // add v9.2d, v9.2d, v16.2d               // ..........................................................................................*.....................................................................................
        // smsubl x21, w2, w12, x21               // ..........................................................................................*.....................................................................................
        // smlsl2 v16.2d, v2.4s, v11.4s           // ..........................................................................................*.....................................................................................
        // ext v26.16b, v15.16b, v15.16b, #8      // ...........................................................................................*....................................................................................
        // smlsl2 v10.2d, v22.4s, v11.4s          // ...........................................................................................*....................................................................................
        // smsubl x21, w4, w11, x21               // ...........................................................................................*....................................................................................
        // stp q18, q31, [x0, #160]               // ...........................................................................................*....................................................................................
        // smsubl x28, w19, w12, x5               // ............................................................................................*...................................................................................
        // smlsl v10.2d, v22.2s, v11.2s           // ............................................................................................*...................................................................................
        // add v31.2d, v28.2d, v31.2d             // ............................................................................................*...................................................................................
        // str q20, [x0, #144]                    // ............................................................................................*...................................................................................
        // smlsl2 v10.2d, v26.4s, v17.4s          // .............................................................................................*..................................................................................
        // ext v24.16b, v2.16b, v2.16b, #8        // .............................................................................................*..................................................................................
        // smsubl x21, w29, w10, x21              // .............................................................................................*..................................................................................
        // smlsl v10.2d, v26.2s, v17.2s           // .............................................................................................*..................................................................................
        // add v18.2d, v30.2d, v18.2d             // ..............................................................................................*.................................................................................
        // ldp x23, x5, [x0, #304]                // ..............................................................................................*.................................................................................
        // smsubl x28, w2, w11, x28               // ..............................................................................................*.................................................................................
        // sub w8, w14, w8                        // ..............................................................................................*.................................................................................
        // smlsl v9.2d, v14.2s, v11.2s            // ...............................................................................................*................................................................................
        // smsubl x16, w27, w11, x16              // ...............................................................................................*................................................................................
        // sub w9, w25, w9                        // ...............................................................................................*................................................................................
        // add v13.2d, v13.2d, v31.2d             // ...............................................................................................*................................................................................
        // smlsl2 v9.2d, v14.4s, v17.4s           // ................................................................................................*...............................................................................
        // smsubl x24, w19, w8, x24               // ................................................................................................*...............................................................................
        // add v25.2d, v25.2d, v18.2d             // ................................................................................................*...............................................................................
        // smlsl2 v18.2d, v14.4s, v11.4s          // ................................................................................................*...............................................................................
        // add v23.2d, v29.2d, v23.2d             // .................................................................................................*..............................................................................
        // smsubl x26, w19, w9, x26               // .................................................................................................*..............................................................................
        // smlsl2 v10.2d, v24.4s, v8.4s           // .................................................................................................*..............................................................................
        // smlsl2 v13.2d, v22.4s, v8.4s           // .................................................................................................*..............................................................................
        // smsubl x16, w6, w10, x16               // ..................................................................................................*.............................................................................
        // smsubl x26, w2, w8, x26                // ..................................................................................................*.............................................................................
        // add v6.2d, v6.2d, v23.2d               // ..................................................................................................*.............................................................................
        // add x14, x5, x20                       // ..................................................................................................*.............................................................................
        // smlsl v18.2d, v15.2s, v11.2s           // ...................................................................................................*............................................................................
        // smsubl x25, w27, w13, x20              // ...................................................................................................*............................................................................
        // add x20, x23, x1                       // ...................................................................................................*............................................................................
        // smlsl v9.2d, v15.2s, v17.2s            // ...................................................................................................*............................................................................
        // smsubl x25, w6, w12, x25               // ....................................................................................................*...........................................................................
        // smsubl x13, w29, w13, x1               // ....................................................................................................*...........................................................................
        // smlsl2 v23.2d, v24.4s, v11.4s          // ....................................................................................................*...........................................................................
        // stp x25, x7, [x0, #456]                // ....................................................................................................*...........................................................................
        // ldp w1, w25, [x3, #40]                 // .....................................................................................................*..........................................................................
        // smsubl x7, w27, w12, x13               // .....................................................................................................*..........................................................................
        // ldp w12, w13, [x3, #136]               // .....................................................................................................*..........................................................................
        // smlsl v23.2d, v24.2s, v11.2s           // .....................................................................................................*..........................................................................
        // smsubl x14, w19, w11, x14              // ......................................................................................................*.........................................................................
        // smlsl2 v9.2d, v15.4s, v8.4s            // ......................................................................................................*.........................................................................
        // smsubl x14, w2, w10, x14               // ......................................................................................................*.........................................................................
        // smlsl2 v31.2d, v26.4s, v11.4s          // ......................................................................................................*.........................................................................
        // smsubl x19, w19, w10, x20              // .......................................................................................................*........................................................................
        // smlsl v31.2d, v26.2s, v11.2s           // .......................................................................................................*........................................................................
        // smsubl x20, w2, w9, x19                // .......................................................................................................*........................................................................
        // ldp w2, w19, [x3, #0]                  // .......................................................................................................*........................................................................
        // sub w12, w1, w12                       // ........................................................................................................*.......................................................................
        // smlsl v13.2d, v22.2s, v8.2s            // ........................................................................................................*.......................................................................
        // stp q23, q16, [x0, #112]               // ........................................................................................................*.......................................................................
        // sub w13, w25, w13                      // ........................................................................................................*.......................................................................
        // ldp w1, w25, [x3, #96]                 // .........................................................................................................*......................................................................
        // add v11.4s, v7.4s, v11.4s              // .........................................................................................................*......................................................................
        // smsubl x28, w4, w10, x28               // .........................................................................................................*......................................................................
        // smlsl2 v18.2d, v15.4s, v17.4s          // .........................................................................................................*......................................................................
        // add v15.4s, v1.4s, v15.4s              // ..........................................................................................................*.....................................................................
        // smlsl v18.2d, v2.2s, v17.2s            // ..........................................................................................................*.....................................................................
        // smsubl x7, w6, w11, x7                 // ..........................................................................................................*.....................................................................
        // smsubl x15, w29, w11, x15              // ..........................................................................................................*.....................................................................
        // smlsl v25.2d, v14.2s, v8.2s            // ...........................................................................................................*....................................................................
        // smsubl x15, w27, w10, x15              // ...........................................................................................................*....................................................................
        // ldp w10, w11, [x3, #24]                // ...........................................................................................................*....................................................................
        // stp x16, x7, [x0, #440]                // ...........................................................................................................*....................................................................
        // ldp w16, w7, [x3, #120]                // ............................................................................................................*...................................................................
        // smlsl v10.2d, v24.2s, v8.2s            // ............................................................................................................*...................................................................
        // sub w1, w2, w1                         // ............................................................................................................*...................................................................
        // smsubl x2, w4, w8, x20                 // ............................................................................................................*...................................................................
        // add v14.4s, v0.4s, v14.4s              // .............................................................................................................*..................................................................
        // sub w20, w19, w25                      // .............................................................................................................*..................................................................
        // smlsl2 v18.2d, v2.4s, v8.4s            // .............................................................................................................*..................................................................
        // smsubl x19, w29, w9, x28               // .............................................................................................................*..................................................................
        // ext v16.16b, v15.16b, v15.16b, #8      // ..............................................................................................................*.................................................................
        // smlsl2 v6.2d, v22.4s, v17.4s           // ..............................................................................................................*.................................................................
        // ext v23.16b, v14.16b, v14.16b, #8      // ..............................................................................................................*.................................................................
        // smlsl2 v31.2d, v24.4s, v17.4s          // ..............................................................................................................*.................................................................
        // ldp w25, w28, [x3, #112]               // ...............................................................................................................*................................................................
        // smsubl x4, w4, w9, x14                 // ...............................................................................................................*................................................................
        // smlsl v31.2d, v24.2s, v17.2s           // ...............................................................................................................*................................................................
        // smsubl x21, w27, w9, x21               // ...............................................................................................................*................................................................
        // smlsl v6.2d, v22.2s, v17.2s            // ................................................................................................................*...............................................................
        // sub w11, w11, w7                       // ................................................................................................................*...............................................................
        // add v17.4s, v4.4s, v17.4s              // ................................................................................................................*...............................................................
        // ldp w14, w7, [x3, #104]                // ................................................................................................................*...............................................................
        // sub w10, w10, w16                      // .................................................................................................................*..............................................................
        // stp q10, q18, [x0, #48]                // .................................................................................................................*..............................................................
        // smlsl v27.2d, v14.2s, v11.2s           // .................................................................................................................*..............................................................
        // smsubl x15, w6, w9, x15                // .................................................................................................................*..............................................................
        // ldp w16, w9, [x3, #16]                 // ..................................................................................................................*.............................................................
        // smlsl v9.2d, v2.2s, v8.2s              // ..................................................................................................................*.............................................................
        // smsubl x29, w29, w8, x4                // ..................................................................................................................*.............................................................
        // stp q31, q21, [x0, #80]                // ..................................................................................................................*.............................................................
        // smlsl2 v20.2d, v23.4s, v11.4s          // ...................................................................................................................*............................................................
        // smsubl x21, w6, w8, x21                // ...................................................................................................................*............................................................
        // ldp w6, w4, [x3, #32]                  // ...................................................................................................................*............................................................
        // add v2.4s, v5.4s, v2.4s                // ...................................................................................................................*............................................................
        // smsubl x22, w1, w11, x22               // ....................................................................................................................*...........................................................
        // smlsl v19.2d, v14.2s, v17.2s           // ....................................................................................................................*...........................................................
        // smsubl x27, w27, w8, x19               // ....................................................................................................................*...........................................................
        // ldp x8, x19, [x0, #336]                // ....................................................................................................................*...........................................................
        // sub w9, w9, w28                        // .....................................................................................................................*..........................................................
        // sub w28, w16, w25                      // .....................................................................................................................*..........................................................
        // ldp w16, w25, [x3, #8]                 // .....................................................................................................................*..........................................................
        // ext v21.16b, v2.16b, v2.16b, #8        // .....................................................................................................................*..........................................................
        // stp x21, x15, [x0, #424]               // ......................................................................................................................*.........................................................
        // ldp w21, w15, [x3, #128]               // ......................................................................................................................*.........................................................
        // sub w25, w25, w7                       // ......................................................................................................................*.........................................................
        // sub w7, w16, w14                       // ......................................................................................................................*.........................................................
        // ldp x16, x14, [x0, #368]               // .......................................................................................................................*........................................................
        // smlsl2 v29.2d, v23.4s, v17.4s          // .......................................................................................................................*........................................................
        // smlsl v29.2d, v23.2s, v17.2s           // .......................................................................................................................*........................................................
        // smsubl x24, w20, w13, x24              // .......................................................................................................................*........................................................
        // smlsl2 v9.2d, v2.4s, v11.4s            // ........................................................................................................................*.......................................................
        // str q9, [x0, #32]                      // ........................................................................................................................*.......................................................
        // sub w4, w4, w15                        // ........................................................................................................................*.......................................................
        // smlsl v20.2d, v23.2s, v11.2s           // ........................................................................................................................*.......................................................
        // smsubl x15, w9, w13, x2                // .........................................................................................................................*......................................................
        // sub w6, w6, w21                        // .........................................................................................................................*......................................................
        // smlsl2 v25.2d, v14.4s, v11.4s          // .........................................................................................................................*......................................................
        // smsubl x24, w28, w12, x24              // .........................................................................................................................*......................................................
        // add v9.4s, v3.4s, v8.4s                // ..........................................................................................................................*.....................................................
        // smlsl2 v27.2d, v14.4s, v17.4s          // ..........................................................................................................................*.....................................................
        // smlsl2 v20.2d, v16.4s, v17.4s          // ..........................................................................................................................*.....................................................
        // smsubl x26, w28, w13, x26              // ..........................................................................................................................*.....................................................
        // ldp w2, w21, [x3, #72]                 // ...........................................................................................................................*....................................................
        // smlsl2 v6.2d, v26.4s, v8.4s            // ...........................................................................................................................*....................................................
        // ldp q31, q18, [x0, #-256]              // ...........................................................................................................................*....................................................
        // smsubl x26, w9, w12, x26               // ...........................................................................................................................*....................................................
        // smsubl x17, w1, w10, x17               // ............................................................................................................................*...................................................
        // smlsl v20.2d, v16.2s, v17.2s           // ............................................................................................................................*...................................................
        // smlsl v25.2d, v15.2s, v11.2s           // ............................................................................................................................*...................................................
        // smsubl x24, w9, w11, x24               // ............................................................................................................................*...................................................
        // smlsl2 v12.2d, v15.4s, v11.4s          // .............................................................................................................................*..................................................
        // smsubl x27, w4, w13, x27               // .............................................................................................................................*..................................................
        // str x27, [x0, #416]                    // .............................................................................................................................*..................................................
        // smlsl v6.2d, v26.2s, v8.2s             // .............................................................................................................................*..................................................
        // smsubl x24, w6, w10, x24               // ..............................................................................................................................*.................................................
        // smlsl v27.2d, v15.2s, v17.2s           // ..............................................................................................................................*.................................................
        // smsubl x26, w6, w11, x26               // ..............................................................................................................................*.................................................
        // smlsl2 v13.2d, v16.4s, v11.4s          // ..............................................................................................................................*.................................................
        // smsubl x24, w4, w25, x24               // ...............................................................................................................................*................................................
        // smlsl v12.2d, v2.2s, v11.2s            // ...............................................................................................................................*................................................
        // smsubl x27, w6, w12, x15               // ...............................................................................................................................*................................................
        // smlsl2 v12.2d, v2.4s, v17.4s           // ...............................................................................................................................*................................................
        // smlsl2 v25.2d, v15.4s, v17.4s          // ................................................................................................................................*...............................................
        // smsubl x27, w4, w11, x27               // ................................................................................................................................*...............................................
        // smlsl2 v28.2d, v23.4s, v9.4s           // ................................................................................................................................*...............................................
        // smsubl x15, w1, w12, x16               // ................................................................................................................................*...............................................
        // smsubl x16, w1, w13, x14               // .................................................................................................................................*..............................................
        // smlsl2 v6.2d, v21.4s, v11.4s           // .................................................................................................................................*..............................................
        // ldp q8, q26, [x0, #-160]               // .................................................................................................................................*..............................................
        // smsubl x14, w6, w13, x29               // .................................................................................................................................*..............................................
        // ldp x13, x29, [x0, #272]               // ..................................................................................................................................*.............................................
        // smlsl v6.2d, v21.2s, v11.2s            // ..................................................................................................................................*.............................................
        // stp q12, q6, [x0, #0]                  // ..................................................................................................................................*.............................................
        // smsubl x15, w20, w11, x15              // ..................................................................................................................................*.............................................
        // ldp q6, q12, [x0, #-224]               // ...................................................................................................................................*............................................
        // smlsl2 v20.2d, v21.4s, v9.4s           // ...................................................................................................................................*............................................
        // smsubl x16, w20, w12, x16              // ...................................................................................................................................*............................................
        // smlsl v20.2d, v21.2s, v9.2s            // ...................................................................................................................................*............................................
        // smsubl x11, w28, w11, x16              // ....................................................................................................................................*...........................................
        // smlsl v25.2d, v2.2s, v17.2s            // ....................................................................................................................................*...........................................
        // smsubl x16, w4, w12, x14               // ....................................................................................................................................*...........................................
        // ldp w12, w14, [x3, #24]                // ....................................................................................................................................*...........................................
        // stp x27, x16, [x0, #400]               // .....................................................................................................................................*..........................................
        // ldp x27, x16, [x0, #256]               // .....................................................................................................................................*..........................................
        // smsubl x15, w28, w10, x15              // .....................................................................................................................................*..........................................
        // smlsl2 v19.2d, v14.4s, v9.4s           // .....................................................................................................................................*..........................................
        // smsubl x11, w9, w10, x11               // ......................................................................................................................................*.........................................
        // smlsl2 v29.2d, v16.4s, v9.4s           // ......................................................................................................................................*.........................................
        // sub w12, w12, w2                       // ......................................................................................................................................*.........................................
        // smsubl x2, w20, w10, x22               // ......................................................................................................................................*.........................................
        // smlsl2 v25.2d, v2.4s, v9.4s            // .......................................................................................................................................*........................................
        // sub w22, w14, w21                      // .......................................................................................................................................*........................................
        // ldp x14, x21, [x0, #320]               // .......................................................................................................................................*........................................
        // smlsl2 v27.2d, v15.4s, v9.4s           // .......................................................................................................................................*........................................
        // smsubl x26, w4, w10, x26               // ........................................................................................................................................*.......................................
        // stp x24, x26, [x0, #384]               // ........................................................................................................................................*.......................................
        // ldp w10, w24, [x3, #80]                // ........................................................................................................................................*.......................................
        // ldp q10, q22, [x0, #-192]              // ........................................................................................................................................*.......................................
        // smsubl x26, w6, w25, x11               // .........................................................................................................................................*......................................
        // smlsl v27.2d, v2.2s, v9.2s             // .........................................................................................................................................*......................................
        // ldp q2, q24, [x0, #-288]               // .........................................................................................................................................*......................................
        // smlsl v29.2d, v16.2s, v9.2s            // .........................................................................................................................................*......................................
        // smsubl x11, w4, w7, x26                // ..........................................................................................................................................*.....................................
        // ldp w4, w26, [x3, #32]                 // ..........................................................................................................................................*.....................................
        // add x13, x13, x14                      // ..........................................................................................................................................*.....................................
        // smlsl v28.2d, v23.2s, v9.2s            // ..........................................................................................................................................*.....................................
        // smsubl x14, w9, w25, x15               // ...........................................................................................................................................*....................................
        // add x15, x29, x21                      // ...........................................................................................................................................*....................................
        // ldp x29, x21, [x0, #288]               // ...........................................................................................................................................*....................................
        // smlsl v30.2d, v14.2s, v9.2s            // ...........................................................................................................................................*....................................
        // smsubl x6, w6, w7, x14                 // ............................................................................................................................................*...................................
        // add x14, x6, x13                       // ............................................................................................................................................*...................................
        // add v8.2d, v31.2d, v8.2d               // ............................................................................................................................................*...................................
        // add x6, x11, x15                       // ............................................................................................................................................*...................................
        // smsubl x11, w20, w25, x17              // .............................................................................................................................................*..................................
        // smlsl v19.2d, v15.2s, v9.2s            // .............................................................................................................................................*..................................
        // smlsl v13.2d, v16.2s, v11.2s           // .............................................................................................................................................*..................................
        // add v26.2d, v18.2d, v26.2d             // .............................................................................................................................................*..................................
        // smsubl x17, w1, w25, x19               // ..............................................................................................................................................*.................................
        // str x6, [x0, #376]                     // ..............................................................................................................................................*.................................
        // sub w26, w26, w24                      // ..............................................................................................................................................*.................................
        // ldp x19, x6, [x0, #240]                // ..............................................................................................................................................*.................................
        // smsubl x20, w20, w7, x17               // ...............................................................................................................................................*................................
        // sub w17, w4, w10                       // ...............................................................................................................................................*................................
        // add v27.2d, v27.2d, v8.2d              // ...............................................................................................................................................*................................
        // ldp w4, w10, [x3, #8]                  // ...............................................................................................................................................*................................
        // smlsl2 v13.2d, v21.4s, v17.4s          // ................................................................................................................................................*...............................
        // smsubl x24, w28, w25, x2               // ................................................................................................................................................*...............................
        // ldp w25, w2, [x3, #56]                 // ................................................................................................................................................*...............................
        // sub w10, w10, w2                       // ................................................................................................................................................*...............................
        // sub w2, w4, w25                        // .................................................................................................................................................*..............................
        // smlsl v13.2d, v21.2s, v17.2s           // .................................................................................................................................................*..............................
        // stp q25, q13, [x0, #-32]               // .................................................................................................................................................*..............................
        // smsubl x9, w9, w7, x24                 // .................................................................................................................................................*..............................
        // add x24, x19, x29                      // ..................................................................................................................................................*.............................
        // ldp w19, w29, [x3, #48]                // ..................................................................................................................................................*.............................
        // ldp w4, w25, [x3, #0]                  // ..................................................................................................................................................*.............................
        // smsubl x1, w1, w7, x8                  // ..................................................................................................................................................*.............................
        // add x8, x6, x21                        // ...................................................................................................................................................*............................
        // ldp q13, q25, [x0, #-320]              // ...................................................................................................................................................*............................
        // smsubl x6, w28, w7, x11                // ...................................................................................................................................................*............................
        // ldp w21, w28, [x3, #16]                // ...................................................................................................................................................*............................
        // ext v17.16b, v0.16b, v0.16b, #8        // ....................................................................................................................................................*...........................
        // add x7, x20, x8                        // ....................................................................................................................................................*...........................
        // ldp w11, w20, [x3, #64]                // ....................................................................................................................................................*...........................
        // sub w4, w4, w19                        // ....................................................................................................................................................*...........................
        // add x1, x1, x24                        // .....................................................................................................................................................*..........................
        // sub w19, w25, w29                      // .....................................................................................................................................................*..........................
        // add v20.2d, v20.2d, v26.2d             // .....................................................................................................................................................*..........................
        // smlsl v8.2d, v0.2s, v7.2s              // .....................................................................................................................................................*..........................
        // smlsl2 v8.2d, v0.4s, v4.4s             // ......................................................................................................................................................*.........................
        // smlsl2 v27.2d, v5.4s, v7.4s            // ......................................................................................................................................................*.........................
        // add v22.2d, v24.2d, v22.2d             // ......................................................................................................................................................*.........................
        // add x25, x27, x23                      // ......................................................................................................................................................*.........................
        // add x27, x16, x5                       // .......................................................................................................................................................*........................
        // add v10.2d, v2.2d, v10.2d              // .......................................................................................................................................................*........................
        // smsubl x29, w4, w2, x24                // .......................................................................................................................................................*........................
        // smlsl v8.2d, v1.2s, v4.2s              // .......................................................................................................................................................*........................
        // smsubl x24, w4, w10, x8                // ........................................................................................................................................................*.......................
        // ldp w23, w16, [x3, #88]                // ........................................................................................................................................................*.......................
        // ldp w5, w8, [x3, #40]                  // ........................................................................................................................................................*.......................
        // smsubl x24, w19, w2, x24               // ........................................................................................................................................................*.......................
        // stp x29, x24, [x0, #288]               // .........................................................................................................................................................*......................
        // add x29, x6, x25                       // .........................................................................................................................................................*......................
        // add v19.2d, v19.2d, v10.2d             // .........................................................................................................................................................*......................
        // add x24, x9, x27                       // .........................................................................................................................................................*......................
        // smlsl v10.2d, v0.2s, v4.2s             // ..........................................................................................................................................................*.....................
        // add v29.2d, v29.2d, v22.2d             // ..........................................................................................................................................................*.....................
        // smsubl x6, w4, w12, x25                // ..........................................................................................................................................................*.....................
        // sub w25, w28, w20                      // ..........................................................................................................................................................*.....................
        // smlsl2 v22.2d, v17.4s, v4.4s           // ...........................................................................................................................................................*....................
        // smsubl x9, w19, w10, x6                // ...........................................................................................................................................................*....................
        // sub w6, w21, w11                       // ...........................................................................................................................................................*....................
        // add v6.2d, v13.2d, v6.2d               // ...........................................................................................................................................................*....................
        // ext v13.16b, v1.16b, v1.16b, #8        // ............................................................................................................................................................*...................
        // smsubl x27, w4, w22, x27               // ............................................................................................................................................................*...................
        // smlsl2 v10.2d, v0.4s, v3.4s            // ............................................................................................................................................................*...................
        // sub w20, w5, w23                       // ............................................................................................................................................................*...................
        // smlsl2 v19.2d, v1.4s, v7.4s            // .............................................................................................................................................................*..................
        // smsubl x27, w19, w12, x27              // .............................................................................................................................................................*..................
        // smsubl x28, w6, w2, x9                 // .............................................................................................................................................................*..................
        // add v12.2d, v25.2d, v12.2d             // .............................................................................................................................................................*..................
        // sub w21, w8, w16                       // ..............................................................................................................................................................*.................
        // smsubl x27, w6, w10, x27               // ..............................................................................................................................................................*.................
        // smlsl v10.2d, v1.2s, v3.2s             // ..............................................................................................................................................................*.................
        // smlsl2 v26.2d, v17.4s, v7.4s           // ..............................................................................................................................................................*.................
        // smsubl x27, w25, w2, x27               // ...............................................................................................................................................................*................
        // smlsl v19.2d, v5.2s, v7.2s             // ...............................................................................................................................................................*................
        // add v28.2d, v28.2d, v12.2d             // ...............................................................................................................................................................*................
        // smsubl x11, w4, w20, x13               // ...............................................................................................................................................................*................
        // smlsl v22.2d, v17.2s, v4.2s            // ................................................................................................................................................................*...............
        // smsubl x9, w4, w21, x15                // ................................................................................................................................................................*...............
        // add v30.2d, v30.2d, v6.2d              // ................................................................................................................................................................*...............
        // ext v25.16b, v5.16b, v5.16b, #8        // ................................................................................................................................................................*...............
        // smsubl x5, w19, w22, x11               // .................................................................................................................................................................*..............
        // smsubl x23, w19, w20, x9               // .................................................................................................................................................................*..............
        // smlsl v26.2d, v17.2s, v7.2s            // .................................................................................................................................................................*..............
        // smlsl2 v30.2d, v0.4s, v7.4s            // .................................................................................................................................................................*..............
        // smsubl x15, w6, w21, x7                // ..................................................................................................................................................................*.............
        // smsubl x8, w19, w21, x1                // ..................................................................................................................................................................*.............
        // smlsl2 v22.2d, v13.4s, v3.4s           // ..................................................................................................................................................................*.............
        // smsubl x16, w6, w12, x5                // ..................................................................................................................................................................*.............
        // smlsl2 v26.2d, v13.4s, v4.4s           // ...................................................................................................................................................................*............
        // smlsl2 v28.2d, v13.4s, v7.4s           // ...................................................................................................................................................................*............
        // smsubl x13, w6, w22, x23               // ...................................................................................................................................................................*............
        // smlsl2 v8.2d, v1.4s, v3.4s             // ...................................................................................................................................................................*............
        // smsubl x4, w6, w20, x8                 // ....................................................................................................................................................................*...........
        // smlsl v26.2d, v13.2s, v4.2s            // ....................................................................................................................................................................*...........
        // smsubl x11, w25, w10, x16              // ....................................................................................................................................................................*...........
        // stp x28, x27, [x0, #304]               // ....................................................................................................................................................................*...........
        // smsubl x9, w25, w22, x4                // .....................................................................................................................................................................*..........
        // smlsl v28.2d, v13.2s, v7.2s            // .....................................................................................................................................................................*..........
        // smlsl2 v12.2d, v17.4s, v3.4s           // .....................................................................................................................................................................*..........
        // smsubl x7, w25, w12, x13               // .....................................................................................................................................................................*..........
        // smlsl v6.2d, v0.2s, v3.2s              // ......................................................................................................................................................................*.........
        // smsubl x16, w25, w21, x29              // ......................................................................................................................................................................*.........
        // smlsl2 v28.2d, v25.4s, v4.4s           // ......................................................................................................................................................................*.........
        // smsubl x28, w17, w2, x11               // ......................................................................................................................................................................*.........
        // smlsl v12.2d, v17.2s, v3.2s            // .......................................................................................................................................................................*........
        // stp q6, q12, [x0, #-224]               // .......................................................................................................................................................................*........
        // smsubl x15, w25, w20, x15              // .......................................................................................................................................................................*........
        // smsubl x19, w17, w10, x7               // .......................................................................................................................................................................*........
        // smlsl v28.2d, v25.2s, v4.2s            // ........................................................................................................................................................................*.......
        // smlsl v30.2d, v1.2s, v7.2s             // ........................................................................................................................................................................*.......
        // smsubl x1, w17, w12, x9                // ........................................................................................................................................................................*.......
        // smlsl2 v30.2d, v1.4s, v4.4s            // ........................................................................................................................................................................*.......
        // smsubl x15, w17, w22, x15              // .........................................................................................................................................................................*......
        // smsubl x5, w17, w21, x24               // .........................................................................................................................................................................*......
        // smlsl v30.2d, v5.2s, v4.2s             // .........................................................................................................................................................................*......
        // smlsl2 v26.2d, v25.4s, v3.4s           // .........................................................................................................................................................................*......
        // smsubl x23, w26, w2, x19               // ..........................................................................................................................................................................*.....
        // stp x28, x23, [x0, #320]               // ..........................................................................................................................................................................*.....
        // smlsl2 v29.2d, v25.4s, v7.4s           // ..........................................................................................................................................................................*.....
        // stp q27, q20, [x0, #-64]               // ..........................................................................................................................................................................*.....
        // smlsl v26.2d, v25.2s, v3.2s            // ...........................................................................................................................................................................*....
        // smsubl x19, w26, w21, x14              // ...........................................................................................................................................................................*....
        // str x19, [x0, #368]                    // ...........................................................................................................................................................................*....
        // smsubl x21, w26, w10, x1               // ...........................................................................................................................................................................*....
        // smlsl2 v30.2d, v5.4s, v3.4s            // ............................................................................................................................................................................*...
        // stp q30, q28, [x0, #-128]              // ............................................................................................................................................................................*...
        // smlsl2 v19.2d, v5.4s, v4.4s            // ............................................................................................................................................................................*...
        // smsubl x15, w26, w12, x15              // ............................................................................................................................................................................*...
        // stp x21, x15, [x0, #336]               // .............................................................................................................................................................................*..
        // smsubl x16, w17, w20, x16              // .............................................................................................................................................................................*..
        // smlsl v29.2d, v25.2s, v7.2s            // .............................................................................................................................................................................*..
        // stp q19, q29, [x0, #-96]               // .............................................................................................................................................................................*..
        // smsubl x17, w26, w20, x5               // ..............................................................................................................................................................................*.
        // smlsl v22.2d, v13.2s, v3.2s            // ..............................................................................................................................................................................*.
        // stp q10, q22, [x0, #-192]              // ..............................................................................................................................................................................*.
        // smsubl x16, w26, w22, x16              // ..............................................................................................................................................................................*.
        // stp x16, x17, [x0, #352]               // ...............................................................................................................................................................................*
        // smlsl v8.2d, v5.2s, v3.2s              // ...............................................................................................................................................................................*
        // stp q8, q26, [x0, #-160]               // ...............................................................................................................................................................................*

        slothy_zone40_end:
    ret
.size .Lwk_fused_short9, .-.Lwk_fused_short9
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
    ldr q19, [x1, #288]
    ldr q20, [x1, #848]
    ldr q21, [x1, #1136]
    ldr q23, [x1, #1696]
    ldr q24, [x1, #1984]
    ldr q28, [x1, #2544]
    ldr q29, [x1, #2832]
    ldr q22, [x1, #3392]
    add v19.2d, v19.2d, v20.2d
    ldr q25, [x1, #3680]
    sub v20.2d, v19.2d, v23.2d
    ldr q26, [x1, #4240]
    ldp w4, w5, [x2, #0]
    ldr q27, [x1, #4528]
    sub v23.2d, v19.2d, v24.2d
    ldr q30, [x1, #5088]
    ldr q31, [x1, #5376]
    add v21.2d, v21.2d, v28.2d
    add v28.2d, v20.2d, v18.2d
    ldp w6, w7, [x2, #16]
    ldr q19, [x0, #4896]
    add v18.2d, v18.2d, v21.2d
    ldr q24, [x1, #5936]
    ldp x26, x27, [x3, #352]
    add v29.2d, v29.2d, v22.2d
    ldr q22, [x1, #6224]
    add v21.2d, v25.2d, v21.2d
    sub v26.2d, v29.2d, v26.2d
    ldp w8, w9, [x2, #32]
    ldp x28, x29, [x3, #-352]
    sub v29.2d, v29.2d, v27.2d
    add x26, x26, x28
    add v27.2d, v28.2d, v19.2d
    str q27, [x0, #288]
    add v28.2d, v29.2d, v25.2d
    ldp w10, w11, [x2, #48]
    add x27, x27, x29
    sub v30.2d, v18.2d, v30.2d
    ldp w23, w24, [x2, #8]
    ldp w12, w13, [x2, #64]
    ldr q25, [x1, #320]
    add v18.2d, v23.2d, v30.2d
    ldr q27, [x1, #880]
    add v31.2d, v31.2d, v24.2d
    smsubl x28, w4, w23, x26
    ldp w14, w15, [x2, #80]
    ldr q19, [x1, #1168]
    sub v22.2d, v21.2d, v22.2d
    add v20.2d, v20.2d, v30.2d
    ldr q24, [x1, #1728]
    add v30.2d, v26.2d, v22.2d
    ldr q21, [x0, #5184]
    str q28, [x0, #1728]
    ldp w16, w17, [x2, #96]
    ldr q28, [x1, #2016]
    add v29.2d, v29.2d, v22.2d
    smsubl x29, w5, w23, x27
    add v20.2d, v20.2d, v26.2d
    ldp w19, w20, [x2, #112]
    ldr q22, [x1, #32]
    ldr q26, [x1, #2576]
    add v18.2d, v18.2d, v21.2d
    str q18, [x0, #576]
    add v23.2d, v29.2d, v23.2d
    ldr q21, [x1, #2864]
    sub v18.2d, v20.2d, v31.2d
    ldp w21, w22, [x2, #128]
    smsubl x26, w22, w24, x26
    ldr q29, [x1, #3424]
    smsubl x29, w4, w24, x29
    sub v23.2d, v23.2d, v31.2d
    ldp w23, w24, [x2, #24]
    smlal v18.2d, v0.2s, v9.2s
    add v31.2d, v25.2d, v27.2d
    ldr q20, [x1, #3712]
    smsubl x26, w21, w23, x26
    str q30, [x0, #1440]
    sub v30.2d, v31.2d, v24.2d
    smlal2 v23.2d, v0.4s, v17.4s
    smsubl x27, w22, w23, x27
    ldr q25, [x1, #4272]
    sub v27.2d, v31.2d, v28.2d
    smsubl x26, w20, w24, x26
    ldr q24, [x1, #4560]
    smlal v23.2d, v1.2s, v17.2s
    add v31.2d, v30.2d, v22.2d
    smlal2 v23.2d, v1.4s, v16.4s
    smsubl x27, w21, w24, x27
    add v28.2d, v19.2d, v26.2d
    ldp w23, w24, [x2, #40]
    smlal v23.2d, v2.2s, v16.2s
    ldr q19, [x0, #4928]
    add v26.2d, v22.2d, v28.2d
    ldr q22, [x1, #5120]
    smlal2 v23.2d, v2.4s, v15.4s
    smsubl x26, w19, w23, x26
    add v21.2d, v21.2d, v29.2d
    ldr q29, [x1, #5408]
    smsubl x27, w20, w23, x27
    smlal v23.2d, v3.2s, v15.2s
    add v28.2d, v20.2d, v28.2d
    smlal2 v23.2d, v3.4s, v14.4s
    add v31.2d, v31.2d, v19.2d
    ldr q19, [x1, #5968]
    str q31, [x0, #320]
    smsubl x26, w17, w24, x26
    sub v25.2d, v21.2d, v25.2d
    smlal v23.2d, v4.2s, v14.2s
    sub v21.2d, v21.2d, v24.2d
    smsubl x27, w19, w24, x27
    ldp w23, w24, [x2, #56]
    ldr q31, [x1, #6256]
    add v24.2d, v21.2d, v20.2d
    smlal2 v23.2d, v4.4s, v13.4s
    smlal v23.2d, v5.2s, v13.2s
    smsubl x26, w16, w23, x26
    sub v20.2d, v26.2d, v22.2d
    smsubl x27, w17, w23, x27
    smlal2 v23.2d, v5.4s, v12.4s
    add v26.2d, v27.2d, v20.2d
    smlal v23.2d, v6.2s, v12.2s
    smsubl x26, w15, w24, x26
    smlal2 v23.2d, v6.4s, v11.4s
    add v22.2d, v29.2d, v19.2d
    ldr q29, [x1, #560]
    smsubl x27, w16, w24, x27
    ldr q19, [x0, #5216]
    str q24, [x0, #1760]
    sub v28.2d, v28.2d, v31.2d
    ldr q24, [x1, #704]
    smlal v23.2d, v7.2s, v11.2s
    ldp w23, w24, [x2, #72]
    add v30.2d, v30.2d, v20.2d
    ldr q31, [x1, #1408]
    add v20.2d, v25.2d, v28.2d
    smlal2 v23.2d, v7.4s, v10.4s
    add v26.2d, v26.2d, v19.2d
    ldr q19, [x1, #1552]
    str q26, [x0, #608]
    add v21.2d, v21.2d, v28.2d
    smsubl x26, w14, w23, x26
    add v30.2d, v30.2d, v25.2d
    ldr q26, [x1, #2256]
    smlal v23.2d, v8.2s, v10.2s
    smsubl x27, w15, w23, x27
    ldr q28, [x1, #2400]
    add v21.2d, v21.2d, v27.2d
    smlal2 v23.2d, v8.4s, v9.4s
    ldr q25, [x1, #3104]
    sub v30.2d, v30.2d, v22.2d
    smsubl x26, w13, w24, x26
    smsubl x27, w14, w24, x27
    sub v21.2d, v21.2d, v22.2d
    ldr q27, [x1, #7136]
    ldr q22, [x1, #3248]
    str q20, [x0, #1472]
    ldp w23, w24, [x2, #88]
    add v20.2d, v24.2d, v31.2d
    smlal v30.2d, v0.2s, v10.2s
    ldr q24, [x1, #3952]
    smsubl x26, w12, w23, x26
    ldr q31, [x1, #4096]
    sub v26.2d, v20.2d, v26.2d
    add v18.2d, v18.2d, v27.2d
    str q18, [x0, #864]
    ldr q27, [x1, #4800]
    smlal2 v30.2d, v0.4s, v9.4s
    smsubl x27, w13, w23, x27
    sub v18.2d, v20.2d, v28.2d
    smsubl x26, w11, w24, x26
    str q23, [x0, #1152]
    ldr q20, [x1, #4944]
    smlal v30.2d, v1.2s, v9.2s
    add v28.2d, v26.2d, v29.2d
    smlal2 v21.2d, v1.4s, v17.4s
    add v23.2d, v19.2d, v25.2d
    smsubl x27, w12, w24, x27
    ldp w23, w24, [x2, #104]
    smlal v21.2d, v2.2s, v17.2s
    add v25.2d, v29.2d, v23.2d
    ldr q19, [x1, #5648]
    smlal2 v21.2d, v2.4s, v16.4s
    smsubl x26, w10, w23, x26
    add v29.2d, v22.2d, v24.2d
    smsubl x27, w11, w23, x27
    add v22.2d, v31.2d, v23.2d
    ldr q24, [x1, #6640]
    smlal v21.2d, v3.2s, v16.2s
    str q28, [x2, #144]
    smlal2 v21.2d, v3.4s, v15.4s
    smsubl x26, w9, w24, x26
    sub v23.2d, v29.2d, v27.2d
    sub v27.2d, v29.2d, v20.2d
    smlal v21.2d, v4.2s, v15.2s
    smsubl x27, w10, w24, x27
    smlal2 v21.2d, v4.4s, v14.4s
    ldp w23, w24, [x2, #120]
    add v28.2d, v27.2d, v31.2d
    smlal v21.2d, v5.2s, v14.2s
    sub v19.2d, v25.2d, v19.2d
    smsubl x26, w8, w23, x26
    add v29.2d, v18.2d, v19.2d
    smlal2 v21.2d, v5.4s, v13.4s
    smsubl x27, w9, w23, x27
    smlal v21.2d, v6.2s, v13.2s
    sub v25.2d, v22.2d, v24.2d
    smsubl x26, w7, w24, x26
    add v22.2d, v23.2d, v25.2d
    ldr q20, [x1, #1200]
    smlal2 v21.2d, v6.4s, v12.4s
    smsubl x27, w8, w24, x27
    str q28, [x2, #864]
    add v24.2d, v26.2d, v19.2d
    ldr q31, [x1, #912]
    smlal v21.2d, v7.2s, v12.2s
    add v28.2d, v27.2d, v25.2d
    add v26.2d, v24.2d, v23.2d
    ldp w23, w24, [x2, #136]
    str q29, [x2, #288]
    add v19.2d, v28.2d, v18.2d
    smlal2 v21.2d, v7.4s, v11.4s
    smsubl x26, w6, w23, x26
    smlal v21.2d, v8.2s, v11.2s
    smsubl x27, w7, w23, x27
    ldr q27, [x1, #1760]
    smlal2 v21.2d, v8.4s, v10.4s
    ldr q25, [x1, #7168]
    smsubl x26, w5, w24, x26
    ldr q24, [x1, #2048]
    str q22, [x2, #720]
    smsubl x27, w6, w24, x27
    ldr q23, [x1, #352]
    ldr q29, [x1, #2896]
    ldr q28, [x1, #3456]
    add v18.2d, v30.2d, v25.2d
    ldr q22, [x1, #3744]
    str q18, [x0, #896]
    ldr q18, [x1, #64]
    add v25.2d, v23.2d, v31.2d
    ldr q30, [x1, #2608]
    str q21, [x0, #1184]
    sub v27.2d, v25.2d, v27.2d
    ldr q23, [x1, #4304]
    sub v25.2d, v25.2d, v24.2d
    ldr q31, [x1, #4592]
    add v20.2d, v20.2d, v30.2d
    ldr q21, [x1, #5152]
    fmov d24, x28
    mov v24.d[1], x29
    sub v30.2d, v26.2d, v24.2d
    ldr q24, [x1, #5440]
    str q30, [x2, #432]
    add v26.2d, v29.2d, v28.2d
    add v30.2d, v27.2d, v18.2d
    add v18.2d, v18.2d, v20.2d
    ldr q29, [x1, #6000]
    add v20.2d, v22.2d, v20.2d
    ldr q28, [x0, #4960]
    sub v23.2d, v26.2d, v23.2d
    ldp x28, x29, [x3, #-336]
    sub v31.2d, v26.2d, v31.2d
    ldr q26, [x1, #6288]
    add v30.2d, v30.2d, v28.2d
    fmov d28, x26
    mov v28.d[1], x27
    sub v19.2d, v19.2d, v28.2d
    str q19, [x2, #576]
    ldp x26, x27, [x3, #368]
    add x26, x26, x28
    str q30, [x0, #352]
    add v19.2d, v31.2d, v22.2d
    add x27, x27, x29
    sub v28.2d, v18.2d, v21.2d
    smsubl x28, w8, w23, x26
    ldr q30, [x1, #384]
    add v21.2d, v25.2d, v28.2d
    add v24.2d, v24.2d, v29.2d
    ldr q22, [x1, #944]
    sub v20.2d, v20.2d, v26.2d
    ldr q18, [x1, #1232]
    smsubl x29, w9, w23, x27
    ldr q29, [x0, #5248]
    add v27.2d, v27.2d, v28.2d
    add v28.2d, v23.2d, v20.2d
    ldr q26, [x1, #1792]
    str q19, [x0, #1792]
    ldr q19, [x1, #2080]
    add v31.2d, v31.2d, v20.2d
    smsubl x28, w7, w24, x28
    add v27.2d, v27.2d, v23.2d
    ldr q20, [x1, #96]
    add v23.2d, v21.2d, v29.2d
    ldr q21, [x1, #2640]
    str q23, [x0, #640]
    add v29.2d, v31.2d, v25.2d
    ldr q23, [x1, #2928]
    sub v25.2d, v27.2d, v24.2d
    smsubl x29, w8, w24, x29
    ldp w23, w24, [x2, #120]
    sub v31.2d, v29.2d, v24.2d
    ldr q27, [x1, #3488]
    smsubl x28, w10, w23, x28
    smlal v25.2d, v0.2s, v11.2s
    ldr q29, [x1, #3776]
    add v24.2d, v30.2d, v22.2d
    str q28, [x0, #1504]
    smsubl x29, w11, w23, x29
    sub v28.2d, v24.2d, v26.2d
    sub v22.2d, v24.2d, v19.2d
    ldr q30, [x1, #4336]
    smlal2 v25.2d, v0.4s, v10.4s
    smsubl x28, w9, w24, x28
    smsubl x29, w10, w24, x29
    ldr q26, [x1, #4624]
    smlal v25.2d, v1.2s, v10.2s
    add v24.2d, v28.2d, v20.2d
    smlal2 v25.2d, v1.4s, v9.4s
    add v18.2d, v18.2d, v21.2d
    ldp w23, w24, [x2, #104]
    smsubl x28, w12, w23, x28
    smlal v25.2d, v2.2s, v9.2s
    ldr q19, [x0, #4992]
    ldr q21, [x1, #5184]
    add v20.2d, v20.2d, v18.2d
    smlal2 v31.2d, v2.4s, v17.4s
    smsubl x29, w13, w23, x29
    add v23.2d, v23.2d, v27.2d
    ldr q27, [x1, #5472]
    smsubl x28, w11, w24, x28
    add v18.2d, v29.2d, v18.2d
    smlal v31.2d, v3.2s, v17.2s
    add v24.2d, v24.2d, v19.2d
    ldr q19, [x1, #6032]
    str q24, [x0, #384]
    smlal2 v31.2d, v3.4s, v16.4s
    smsubl x29, w12, w24, x29
    sub v24.2d, v23.2d, v30.2d
    smlal v31.2d, v4.2s, v16.2s
    sub v30.2d, v23.2d, v26.2d
    ldp w23, w24, [x2, #88]
    smsubl x28, w14, w23, x28
    ldr q23, [x1, #6320]
    add v26.2d, v30.2d, v29.2d
    smlal2 v31.2d, v4.4s, v15.4s
    smlal v31.2d, v5.2s, v15.2s
    smsubl x29, w15, w23, x29
    sub v29.2d, v20.2d, v21.2d
    smlal2 v31.2d, v5.4s, v14.4s
    smsubl x28, w13, w24, x28
    add v20.2d, v22.2d, v29.2d
    smlal v31.2d, v6.2s, v14.2s
    smlal2 v31.2d, v6.4s, v13.4s
    smsubl x29, w14, w24, x29
    add v21.2d, v27.2d, v19.2d
    str q26, [x0, #1824]
    ldr q27, [x0, #5280]
    ldr q19, [x1, #576]
    ldp w23, w24, [x2, #72]
    sub v18.2d, v18.2d, v23.2d
    ldr q26, [x1, #720]
    smlal v31.2d, v7.2s, v13.2s
    smlal2 v31.2d, v7.4s, v12.4s
    ldr q23, [x1, #1424]
    add v28.2d, v28.2d, v29.2d
    add v29.2d, v24.2d, v18.2d
    smsubl x28, w16, w23, x28
    add v20.2d, v20.2d, v27.2d
    ldr q27, [x1, #1568]
    str q20, [x0, #672]
    add v18.2d, v30.2d, v18.2d
    add v28.2d, v28.2d, v24.2d
    smlal v31.2d, v8.2s, v12.2s
    ldr q20, [x1, #2272]
    smsubl x29, w17, w23, x29
    add v18.2d, v18.2d, v22.2d
    ldr q30, [x1, #2416]
    smlal2 v31.2d, v8.4s, v11.4s
    ldr q24, [x1, #3120]
    smsubl x28, w15, w24, x28
    sub v28.2d, v28.2d, v21.2d
    smsubl x29, w16, w24, x29
    sub v18.2d, v18.2d, v21.2d
    ldr q22, [x1, #3264]
    ldr q21, [x1, #7200]
    str q29, [x0, #1536]
    ldp w23, w24, [x2, #56]
    smsubl x28, w19, w23, x28
    add v29.2d, v26.2d, v23.2d
    ldr q26, [x1, #3968]
    smlal v28.2d, v0.2s, v12.2s
    ldr q23, [x1, #4112]
    smsubl x29, w20, w23, x29
    sub v20.2d, v29.2d, v20.2d
    add v25.2d, v25.2d, v21.2d
    str q25, [x0, #928]
    ldr q21, [x1, #4816]
    sub v25.2d, v29.2d, v30.2d
    smlal2 v28.2d, v0.4s, v11.4s
    smsubl x28, w17, w24, x28
    str q31, [x0, #1216]
    smlal v28.2d, v1.2s, v11.2s
    ldr q29, [x1, #4960]
    add v30.2d, v20.2d, v19.2d
    smlal2 v28.2d, v1.4s, v10.4s
    smsubl x29, w19, w24, x29
    add v24.2d, v27.2d, v24.2d
    ldp w23, w24, [x2, #40]
    smlal v28.2d, v2.2s, v10.2s
    add v31.2d, v19.2d, v24.2d
    smlal2 v28.2d, v2.4s, v9.4s
    ldr q27, [x1, #5664]
    smsubl x28, w21, w23, x28
    add v22.2d, v22.2d, v26.2d
    smsubl x29, w22, w23, x29
    smlal v28.2d, v3.2s, v9.2s
    add v19.2d, v23.2d, v24.2d
    smlal2 v18.2d, v3.4s, v17.4s
    ldr q26, [x1, #6656]
    smsubl x28, w20, w24, x28
    str q30, [x2, #160]
    sub v24.2d, v22.2d, v21.2d
    smlal v18.2d, v4.2s, v17.2s
    smsubl x29, w21, w24, x29
    sub v30.2d, v22.2d, v29.2d
    smlal2 v18.2d, v4.4s, v16.4s
    ldp w23, w24, [x2, #24]
    add v21.2d, v30.2d, v23.2d
    smlal v18.2d, v5.2s, v16.2s
    sub v22.2d, v31.2d, v27.2d
    smsubl x26, w4, w23, x26
    add v29.2d, v25.2d, v22.2d
    smlal2 v18.2d, v5.4s, v15.4s
    smsubl x27, w5, w23, x27
    smlal v18.2d, v6.2s, v15.2s
    sub v27.2d, v19.2d, v26.2d
    smsubl x28, w22, w24, x28
    add v23.2d, v24.2d, v27.2d
    ldr q31, [x1, #1264]
    smlal2 v18.2d, v6.4s, v14.4s
    smsubl x27, w4, w24, x27
    str q21, [x2, #880]
    add v19.2d, v20.2d, v22.2d
    ldr q20, [x1, #976]
    smlal v18.2d, v7.2s, v14.2s
    add v26.2d, v30.2d, v27.2d
    add v22.2d, v19.2d, v24.2d
    ldp w23, w24, [x2, #8]
    str q29, [x2, #304]
    add v30.2d, v26.2d, v25.2d
    ldr q19, [x1, #416]
    smlal2 v18.2d, v7.4s, v13.4s
    smlal v18.2d, v8.2s, v13.2s
    smsubl x26, w6, w23, x26
    ldr q29, [x1, #2960]
    smlal2 v18.2d, v8.4s, v12.4s
    ldr q21, [x1, #7232]
    smsubl x27, w7, w23, x27
    ldr q27, [x1, #1824]
    smsubl x26, w5, w24, x26
    ldr q24, [x1, #2112]
    str q23, [x2, #736]
    ldr q25, [x1, #3520]
    smsubl x27, w6, w24, x27
    ldr q26, [x1, #3808]
    add v19.2d, v19.2d, v20.2d
    ldr q23, [x1, #128]
    add v20.2d, v28.2d, v21.2d
    ldr q28, [x1, #2672]
    str q20, [x0, #960]
    str q18, [x0, #1248]
    ldr q20, [x1, #4368]
    sub v27.2d, v19.2d, v27.2d
    sub v19.2d, v19.2d, v24.2d
    ldr q21, [x1, #4656]
    add v18.2d, v31.2d, v28.2d
    ldr q24, [x1, #5216]
    fmov d31, x28
    mov v31.d[1], x29
    sub v30.2d, v30.2d, v31.2d
    ldr q28, [x1, #5504]
    str q30, [x2, #592]
    ldr q31, [x0, #5024]
    add v29.2d, v29.2d, v25.2d
    add v25.2d, v27.2d, v23.2d
    add v30.2d, v23.2d, v18.2d
    ldr q23, [x1, #6064]
    add v18.2d, v26.2d, v18.2d
    sub v20.2d, v29.2d, v20.2d
    ldp x28, x29, [x3, #-320]
    sub v29.2d, v29.2d, v21.2d
    ldr q21, [x1, #6352]
    add v25.2d, v25.2d, v31.2d
    fmov d31, x26
    str q25, [x0, #416]
    add v26.2d, v29.2d, v26.2d
    mov v31.d[1], x27
    sub v22.2d, v22.2d, v31.2d
    str q22, [x2, #448]
    ldp x26, x27, [x3, #384]
    ldr q25, [x1, #448]
    add x26, x26, x28
    add x27, x27, x29
    sub v22.2d, v30.2d, v24.2d
    smsubl x28, w8, w23, x26
    add v31.2d, v19.2d, v22.2d
    add v24.2d, v28.2d, v23.2d
    ldr q30, [x1, #1008]
    sub v21.2d, v18.2d, v21.2d
    ldr q28, [x1, #1296]
    smsubl x29, w9, w23, x27
    ldr q23, [x0, #5312]
    add v27.2d, v27.2d, v22.2d
    add v22.2d, v20.2d, v21.2d
    ldr q18, [x1, #1856]
    str q26, [x0, #1856]
    ldr q26, [x1, #2144]
    add v29.2d, v29.2d, v21.2d
    smsubl x28, w7, w24, x28
    add v27.2d, v27.2d, v20.2d
    ldr q21, [x1, #160]
    add v20.2d, v31.2d, v23.2d
    ldr q31, [x1, #2704]
    str q20, [x0, #704]
    add v23.2d, v29.2d, v19.2d
    ldr q20, [x1, #2992]
    sub v19.2d, v27.2d, v24.2d
    smsubl x29, w8, w24, x29
    ldp w23, w24, [x2, #24]
    sub v29.2d, v23.2d, v24.2d
    ldr q27, [x1, #3552]
    smsubl x28, w6, w23, x28
    smlal v19.2d, v0.2s, v13.2s
    ldr q23, [x1, #3840]
    add v24.2d, v25.2d, v30.2d
    str q22, [x0, #1568]
    smsubl x29, w7, w23, x29
    sub v22.2d, v24.2d, v18.2d
    sub v25.2d, v24.2d, v26.2d
    ldr q30, [x1, #4400]
    smlal2 v19.2d, v0.4s, v12.4s
    smsubl x28, w5, w24, x28
    smsubl x29, w6, w24, x29
    ldr q18, [x1, #4688]
    smlal v19.2d, v1.2s, v12.2s
    add v24.2d, v22.2d, v21.2d
    smlal2 v19.2d, v1.4s, v11.4s
    add v31.2d, v28.2d, v31.2d
    ldp w23, w24, [x2, #40]
    smsubl x28, w4, w23, x28
    smlal v19.2d, v2.2s, v11.2s
    ldr q26, [x0, #5056]
    ldr q28, [x1, #5248]
    add v21.2d, v21.2d, v31.2d
    smlal2 v19.2d, v2.4s, v10.4s
    smsubl x29, w5, w23, x29
    add v20.2d, v20.2d, v27.2d
    ldr q27, [x1, #5536]
    smsubl x26, w22, w24, x26
    add v31.2d, v23.2d, v31.2d
    smlal v19.2d, v3.2s, v10.2s
    add v24.2d, v24.2d, v26.2d
    ldr q26, [x1, #6096]
    str q24, [x0, #448]
    smlal2 v19.2d, v3.4s, v9.4s
    smsubl x29, w4, w24, x29
    sub v24.2d, v20.2d, v30.2d
    smlal v19.2d, v4.2s, v9.2s
    sub v20.2d, v20.2d, v18.2d
    ldp w23, w24, [x2, #56]
    smsubl x26, w21, w23, x26
    ldr q30, [x1, #6384]
    add v18.2d, v20.2d, v23.2d
    smlal2 v29.2d, v4.4s, v17.4s
    smlal v29.2d, v5.2s, v17.2s
    smsubl x27, w22, w23, x27
    sub v23.2d, v21.2d, v28.2d
    smlal2 v29.2d, v5.4s, v16.4s
    smsubl x26, w20, w24, x26
    add v21.2d, v25.2d, v23.2d
    smlal v29.2d, v6.2s, v16.2s
    smlal2 v29.2d, v6.4s, v15.4s
    smsubl x27, w21, w24, x27
    add v28.2d, v27.2d, v26.2d
    str q18, [x0, #1888]
    ldr q27, [x0, #5344]
    ldr q26, [x1, #592]
    ldp w23, w24, [x2, #72]
    sub v31.2d, v31.2d, v30.2d
    ldr q18, [x1, #736]
    smlal v29.2d, v7.2s, v15.2s
    smlal2 v29.2d, v7.4s, v14.4s
    ldr q30, [x1, #1440]
    add v22.2d, v22.2d, v23.2d
    add v23.2d, v24.2d, v31.2d
    smsubl x26, w19, w23, x26
    add v21.2d, v21.2d, v27.2d
    ldr q27, [x1, #1584]
    str q21, [x0, #736]
    add v20.2d, v20.2d, v31.2d
    add v22.2d, v22.2d, v24.2d
    smlal v29.2d, v8.2s, v14.2s
    ldr q21, [x1, #2288]
    smsubl x27, w20, w23, x27
    add v20.2d, v20.2d, v25.2d
    ldr q31, [x1, #2432]
    smlal2 v29.2d, v8.4s, v13.4s
    ldr q25, [x1, #3136]
    smsubl x26, w17, w24, x26
    sub v22.2d, v22.2d, v28.2d
    smsubl x27, w19, w24, x27
    sub v20.2d, v20.2d, v28.2d
    ldr q24, [x1, #3280]
    ldr q28, [x1, #7264]
    str q23, [x0, #1600]
    ldp w23, w24, [x2, #88]
    smsubl x26, w16, w23, x26
    add v23.2d, v18.2d, v30.2d
    ldr q18, [x1, #3984]
    smlal v22.2d, v0.2s, v14.2s
    ldr q30, [x1, #4128]
    smsubl x27, w17, w23, x27
    sub v21.2d, v23.2d, v21.2d
    add v19.2d, v19.2d, v28.2d
    str q19, [x0, #992]
    ldr q28, [x1, #4832]
    sub v19.2d, v23.2d, v31.2d
    smlal2 v22.2d, v0.4s, v13.4s
    smsubl x26, w15, w24, x26
    str q29, [x0, #1280]
    smlal v22.2d, v1.2s, v13.2s
    ldr q23, [x1, #4976]
    add v31.2d, v21.2d, v26.2d
    smlal2 v22.2d, v1.4s, v12.4s
    smsubl x27, w16, w24, x27
    add v29.2d, v27.2d, v25.2d
    ldp w23, w24, [x2, #104]
    smlal v22.2d, v2.2s, v12.2s
    add v25.2d, v26.2d, v29.2d
    smlal2 v22.2d, v2.4s, v11.4s
    ldr q27, [x1, #5680]
    smsubl x26, w14, w23, x26
    add v26.2d, v24.2d, v18.2d
    smsubl x27, w15, w23, x27
    smlal v22.2d, v3.2s, v11.2s
    add v24.2d, v30.2d, v29.2d
    smlal2 v22.2d, v3.4s, v10.4s
    ldr q18, [x1, #6672]
    smsubl x26, w13, w24, x26
    str q31, [x2, #176]
    sub v29.2d, v26.2d, v28.2d
    smlal v22.2d, v4.2s, v10.2s
    smsubl x27, w14, w24, x27
    sub v31.2d, v26.2d, v23.2d
    smlal2 v22.2d, v4.4s, v9.4s
    ldp w23, w24, [x2, #120]
    add v28.2d, v31.2d, v30.2d
    smlal v22.2d, v5.2s, v9.2s
    sub v23.2d, v25.2d, v27.2d
    smsubl x26, w12, w23, x26
    add v26.2d, v19.2d, v23.2d
    smlal2 v20.2d, v5.4s, v17.4s
    smsubl x27, w13, w23, x27
    smlal v20.2d, v6.2s, v17.2s
    sub v25.2d, v24.2d, v18.2d
    smsubl x26, w11, w24, x26
    add v30.2d, v29.2d, v25.2d
    ldr q27, [x1, #1328]
    smlal2 v20.2d, v6.4s, v16.4s
    smsubl x27, w12, w24, x27
    str q28, [x2, #896]
    add v24.2d, v21.2d, v23.2d
    ldr q18, [x1, #1040]
    smlal v20.2d, v7.2s, v16.2s
    add v28.2d, v31.2d, v25.2d
    add v21.2d, v24.2d, v29.2d
    ldp w23, w24, [x2, #136]
    str q26, [x2, #320]
    add v29.2d, v28.2d, v19.2d
    smlal2 v20.2d, v7.4s, v15.4s
    smsubl x26, w10, w23, x26
    smlal v20.2d, v8.2s, v15.2s
    smsubl x27, w11, w23, x27
    ldr q23, [x1, #1888]
    smlal2 v20.2d, v8.4s, v14.4s
    ldr q31, [x1, #7296]
    smsubl x26, w9, w24, x26
    ldr q24, [x1, #2176]
    str q30, [x2, #752]
    smsubl x27, w10, w24, x27
    ldr q19, [x1, #480]
    ldr q25, [x1, #3024]
    ldr q26, [x1, #3584]
    add v28.2d, v22.2d, v31.2d
    ldr q30, [x1, #3872]
    str q28, [x0, #1024]
    ldr q28, [x1, #192]
    add v19.2d, v19.2d, v18.2d
    ldr q22, [x1, #2736]
    str q20, [x0, #1312]
    sub v23.2d, v19.2d, v23.2d
    ldr q31, [x1, #4432]
    sub v19.2d, v19.2d, v24.2d
    ldr q18, [x1, #4720]
    add v27.2d, v27.2d, v22.2d
    ldr q20, [x1, #5280]
    fmov d24, x28
    mov v24.d[1], x29
    sub v22.2d, v21.2d, v24.2d
    ldr q24, [x1, #5568]
    str q22, [x2, #464]
    add v21.2d, v25.2d, v26.2d
    add v25.2d, v23.2d, v28.2d
    add v28.2d, v28.2d, v27.2d
    ldr q22, [x1, #6128]
    add v27.2d, v30.2d, v27.2d
    ldr q26, [x0, #5088]
    sub v31.2d, v21.2d, v31.2d
    ldp x28, x29, [x3, #-304]
    sub v21.2d, v21.2d, v18.2d
    ldr q18, [x1, #6416]
    add v25.2d, v25.2d, v26.2d
    fmov d26, x26
    mov v26.d[1], x27
    sub v29.2d, v29.2d, v26.2d
    str q29, [x2, #608]
    ldp x26, x27, [x3, #400]
    add x26, x26, x28
    str q25, [x0, #480]
    add v26.2d, v21.2d, v30.2d
    add x27, x27, x29
    sub v29.2d, v28.2d, v20.2d
    smsubl x28, w12, w23, x26
    ldr q25, [x1, #512]
    add v20.2d, v19.2d, v29.2d
    add v24.2d, v24.2d, v22.2d
    ldr q30, [x1, #1072]
    sub v27.2d, v27.2d, v18.2d
    ldr q28, [x1, #1360]
    smsubl x29, w13, w23, x27
    ldr q22, [x0, #5376]
    add v29.2d, v23.2d, v29.2d
    add v23.2d, v31.2d, v27.2d
    ldr q18, [x1, #1920]
    str q26, [x0, #1920]
    ldr q26, [x1, #2208]
    add v21.2d, v21.2d, v27.2d
    smsubl x28, w11, w24, x28
    add v29.2d, v29.2d, v31.2d
    ldr q27, [x1, #224]
    add v31.2d, v20.2d, v22.2d
    ldr q20, [x1, #2768]
    str q31, [x0, #768]
    add v22.2d, v21.2d, v19.2d
    ldr q31, [x1, #3056]
    sub v19.2d, v29.2d, v24.2d
    smsubl x29, w12, w24, x29
    ldp w23, w24, [x2, #120]
    sub v21.2d, v22.2d, v24.2d
    ldr q29, [x1, #3616]
    smsubl x28, w14, w23, x28
    smlal v19.2d, v0.2s, v15.2s
    ldr q22, [x1, #3904]
    add v24.2d, v25.2d, v30.2d
    str q23, [x0, #1632]
    smsubl x29, w15, w23, x29
    sub v30.2d, v24.2d, v18.2d
    sub v26.2d, v24.2d, v26.2d
    ldr q25, [x1, #4464]
    smlal2 v19.2d, v0.4s, v14.4s
    smsubl x28, w13, w24, x28
    smsubl x29, w14, w24, x29
    ldr q23, [x1, #4752]
    smlal v19.2d, v1.2s, v14.2s
    add v18.2d, v30.2d, v27.2d
    smlal2 v19.2d, v1.4s, v13.4s
    add v28.2d, v28.2d, v20.2d
    ldp w23, w24, [x2, #104]
    smsubl x28, w16, w23, x28
    smlal v19.2d, v2.2s, v13.2s
    ldr q24, [x0, #5120]
    ldr q20, [x1, #5312]
    add v27.2d, v27.2d, v28.2d
    smlal2 v19.2d, v2.4s, v12.4s
    smsubl x29, w17, w23, x29
    add v31.2d, v31.2d, v29.2d
    ldr q29, [x1, #5600]
    smsubl x28, w15, w24, x28
    add v28.2d, v22.2d, v28.2d
    smlal v19.2d, v3.2s, v12.2s
    add v18.2d, v18.2d, v24.2d
    ldr q24, [x1, #6160]
    str q18, [x0, #512]
    smlal2 v19.2d, v3.4s, v11.4s
    smsubl x29, w16, w24, x29
    sub v25.2d, v31.2d, v25.2d
    smlal v19.2d, v4.2s, v11.2s
    sub v18.2d, v31.2d, v23.2d
    ldp w23, w24, [x2, #88]
    smsubl x28, w19, w23, x28
    ldr q31, [x1, #6448]
    add v23.2d, v18.2d, v22.2d
    smlal2 v19.2d, v4.4s, v10.4s
    smlal v19.2d, v5.2s, v10.2s
    smsubl x29, w20, w23, x29
    sub v22.2d, v27.2d, v20.2d
    smlal2 v19.2d, v5.4s, v9.4s
    smsubl x28, w17, w24, x28
    add v27.2d, v26.2d, v22.2d
    smlal v19.2d, v6.2s, v9.2s
    smlal2 v21.2d, v6.4s, v17.4s
    smsubl x29, w19, w24, x29
    add v20.2d, v29.2d, v24.2d
    str q23, [x0, #1952]
    ldr q29, [x0, #5408]
    ldr q24, [x1, #608]
    ldp w23, w24, [x2, #72]
    sub v28.2d, v28.2d, v31.2d
    ldr q31, [x1, #752]
    smlal v21.2d, v7.2s, v17.2s
    smlal2 v21.2d, v7.4s, v16.4s
    ldr q23, [x1, #1456]
    add v30.2d, v30.2d, v22.2d
    add v22.2d, v25.2d, v28.2d
    smsubl x28, w21, w23, x28
    add v27.2d, v27.2d, v29.2d
    ldr q29, [x1, #1600]
    str q27, [x0, #800]
    add v27.2d, v18.2d, v28.2d
    add v30.2d, v30.2d, v25.2d
    smlal v21.2d, v8.2s, v16.2s
    ldr q18, [x1, #2304]
    smsubl x29, w22, w23, x29
    add v28.2d, v27.2d, v26.2d
    ldr q25, [x1, #2448]
    smlal2 v21.2d, v8.4s, v15.4s
    ldr q27, [x1, #3152]
    smsubl x28, w20, w24, x28
    sub v30.2d, v30.2d, v20.2d
    smsubl x29, w21, w24, x29
    sub v26.2d, v28.2d, v20.2d
    ldr q28, [x1, #3296]
    ldr q20, [x1, #7328]
    str q22, [x0, #1664]
    ldp w23, w24, [x2, #56]
    smsubl x26, w4, w23, x26
    add v31.2d, v31.2d, v23.2d
    ldr q22, [x1, #4000]
    smlal v30.2d, v0.2s, v16.2s
    ldr q23, [x1, #4144]
    smsubl x27, w5, w23, x27
    sub v18.2d, v31.2d, v18.2d
    add v19.2d, v19.2d, v20.2d
    str q19, [x0, #1056]
    ldr q20, [x1, #4848]
    sub v31.2d, v31.2d, v25.2d
    smlal2 v30.2d, v0.4s, v15.4s
    smsubl x28, w22, w24, x28
    str q21, [x0, #1344]
    smlal v30.2d, v1.2s, v15.2s
    ldr q19, [x1, #4992]
    add v25.2d, v18.2d, v24.2d
    smlal2 v30.2d, v1.4s, v14.4s
    smsubl x27, w4, w24, x27
    add v21.2d, v29.2d, v27.2d
    ldp w23, w24, [x2, #40]
    smlal v30.2d, v2.2s, v14.2s
    add v29.2d, v24.2d, v21.2d
    smlal2 v30.2d, v2.4s, v13.4s
    ldr q27, [x1, #5696]
    smsubl x26, w6, w23, x26
    add v24.2d, v28.2d, v22.2d
    smsubl x27, w7, w23, x27
    smlal v30.2d, v3.2s, v13.2s
    add v28.2d, v23.2d, v21.2d
    smlal2 v30.2d, v3.4s, v12.4s
    ldr q22, [x1, #6688]
    smsubl x26, w5, w24, x26
    str q25, [x2, #192]
    sub v21.2d, v24.2d, v20.2d
    smlal v30.2d, v4.2s, v12.2s
    smsubl x27, w6, w24, x27
    sub v25.2d, v24.2d, v19.2d
    smlal2 v30.2d, v4.4s, v11.4s
    ldp w23, w24, [x2, #24]
    add v20.2d, v25.2d, v23.2d
    smlal v30.2d, v5.2s, v11.2s
    sub v24.2d, v29.2d, v27.2d
    smsubl x26, w8, w23, x26
    add v19.2d, v31.2d, v24.2d
    smlal2 v30.2d, v5.4s, v10.4s
    smsubl x27, w9, w23, x27
    smlal v30.2d, v6.2s, v10.2s
    sub v23.2d, v28.2d, v22.2d
    smsubl x26, w7, w24, x26
    add v27.2d, v21.2d, v23.2d
    ldr q29, [x1, #1392]
    smlal2 v30.2d, v6.4s, v9.4s
    smsubl x27, w8, w24, x27
    str q20, [x2, #912]
    add v24.2d, v18.2d, v24.2d
    ldr q20, [x1, #1104]
    smlal v30.2d, v7.2s, v9.2s
    add v28.2d, v25.2d, v23.2d
    add v22.2d, v24.2d, v21.2d
    ldp w23, w24, [x2, #8]
    str q19, [x2, #336]
    add v18.2d, v28.2d, v31.2d
    ldr q25, [x1, #544]
    smlal2 v26.2d, v7.4s, v17.4s
    smlal v26.2d, v8.2s, v17.2s
    smsubl x26, w10, w23, x26
    ldr q28, [x1, #3088]
    smlal2 v26.2d, v8.4s, v16.4s
    ldr q23, [x1, #7360]
    smsubl x27, w11, w23, x27
    ldr q24, [x1, #1952]
    smsubl x26, w9, w24, x26
    ldr q21, [x1, #2240]
    str q27, [x2, #768]
    ldr q19, [x1, #3648]
    smsubl x27, w10, w24, x27
    ldr q31, [x1, #3936]
    add v27.2d, v25.2d, v20.2d
    ldr q25, [x1, #256]
    add v20.2d, v30.2d, v23.2d
    ldr q30, [x1, #2800]
    str q20, [x0, #1088]
    str q26, [x0, #1376]
    ldr q20, [x1, #4496]
    sub v23.2d, v27.2d, v24.2d
    sub v26.2d, v27.2d, v21.2d
    ldr q24, [x1, #4784]
    add v27.2d, v29.2d, v30.2d
    ldr q21, [x1, #5344]
    fmov d29, x28
    mov v29.d[1], x29
    sub v29.2d, v18.2d, v29.2d
    ldr q30, [x1, #5632]
    str q29, [x2, #624]
    ldr q18, [x0, #5152]
    add v28.2d, v28.2d, v19.2d
    add v19.2d, v23.2d, v25.2d
    add v29.2d, v25.2d, v27.2d
    ldr q25, [x1, #6192]
    add v27.2d, v31.2d, v27.2d
    sub v20.2d, v28.2d, v20.2d
    ldp x28, x29, [x3, #-288]
    sub v28.2d, v28.2d, v24.2d
    ldr q24, [x1, #6480]
    add v19.2d, v19.2d, v18.2d
    fmov d18, x26
    str q19, [x0, #544]
    add v19.2d, v28.2d, v31.2d
    mov v18.d[1], x27
    sub v31.2d, v22.2d, v18.2d
    str q31, [x2, #480]
    ldp x26, x27, [x3, #416]
    ldr q22, [x1, #304]
    add x26, x26, x28
    add x27, x27, x29
    sub v18.2d, v29.2d, v21.2d
    add v31.2d, v26.2d, v18.2d
    smsubl x28, w12, w23, x26
    ldr q29, [x1, #864]
    add v21.2d, v30.2d, v25.2d
    sub v30.2d, v27.2d, v24.2d
    ldr q25, [x1, #1152]
    add v27.2d, v23.2d, v18.2d
    ldr q24, [x0, #5440]
    add v23.2d, v20.2d, v30.2d
    smsubl x29, w13, w23, x27
    ldr q18, [x1, #1712]
    str q19, [x0, #1984]
    ldr q19, [x1, #2000]
    add v28.2d, v28.2d, v30.2d
    add v30.2d, v27.2d, v20.2d
    smsubl x28, w11, w24, x28
    ldr q27, [x1, #16]
    add v20.2d, v31.2d, v24.2d
    ldr q31, [x1, #2560]
    str q20, [x0, #832]
    add v24.2d, v28.2d, v26.2d
    ldr q20, [x1, #2848]
    sub v28.2d, v30.2d, v21.2d
    smsubl x29, w12, w24, x29
    sub v26.2d, v24.2d, v21.2d
    ldp w23, w24, [x2, #24]
    ldr q30, [x1, #3408]
    smsubl x28, w10, w23, x28
    add v24.2d, v22.2d, v29.2d
    ldr q21, [x1, #3696]
    smlal v28.2d, v0.2s, v17.2s
    str q23, [x0, #1696]
    smsubl x29, w11, w23, x29
    sub v22.2d, v24.2d, v18.2d
    sub v29.2d, v24.2d, v19.2d
    smlal2 v28.2d, v0.4s, v16.4s
    smsubl x28, w9, w24, x28
    smsubl x29, w10, w24, x29
    ldr q23, [x1, #4256]
    ext v0.16b, v0.16b, v0.16b, #8
    smlal v28.2d, v1.2s, v16.2s
    add v24.2d, v22.2d, v27.2d
    ldr q18, [x1, #4544]
    smlal2 v28.2d, v1.4s, v15.4s
    ldr q19, [x0, #4912]
    ext v1.16b, v1.16b, v1.16b, #8
    ldp w23, w24, [x2, #40]
    add v31.2d, v25.2d, v31.2d
    smsubl x28, w8, w23, x28
    smlal v28.2d, v2.2s, v15.2s
    ldr q25, [x1, #5104]
    add v27.2d, v27.2d, v31.2d
    smlal2 v28.2d, v2.4s, v14.4s
    smsubl x29, w9, w23, x29
    add v24.2d, v24.2d, v19.2d
    str q24, [x0, #304]
    ext v2.16b, v2.16b, v2.16b, #8
    ldr q19, [x1, #5392]
    add v24.2d, v20.2d, v30.2d
    smsubl x28, w7, w24, x28
    add v20.2d, v21.2d, v31.2d
    smlal v28.2d, v3.2s, v14.2s
    smlal2 v28.2d, v3.4s, v13.4s
    smsubl x29, w8, w24, x29
    ext v3.16b, v3.16b, v3.16b, #8
    ldr q30, [x1, #5952]
    sub v31.2d, v24.2d, v23.2d
    smlal v28.2d, v4.2s, v13.2s
    sub v24.2d, v24.2d, v18.2d
    ldp w23, w24, [x2, #56]
    add v23.2d, v24.2d, v21.2d
    ldr q18, [x1, #6240]
    smlal2 v28.2d, v4.4s, v12.4s
    smsubl x28, w6, w23, x28
    smlal v28.2d, v5.2s, v12.2s
    ext v4.16b, v4.16b, v4.16b, #8
    smsubl x29, w7, w23, x29
    sub v25.2d, v27.2d, v25.2d
    smlal2 v28.2d, v5.4s, v11.4s
    smsubl x28, w5, w24, x28
    add v21.2d, v29.2d, v25.2d
    smsubl x29, w6, w24, x29
    smlal v28.2d, v6.2s, v11.2s
    ext v5.16b, v5.16b, v5.16b, #8
    smlal2 v28.2d, v6.4s, v10.4s
    str q23, [x0, #1744]
    add v27.2d, v19.2d, v30.2d
    ldp w23, w24, [x2, #72]
    ldr q23, [x1, #624]
    ldr q19, [x0, #5200]
    ext v6.16b, v6.16b, v6.16b, #8
    smsubl x28, w4, w23, x28
    sub v30.2d, v20.2d, v18.2d
    smlal v28.2d, v7.2s, v10.2s
    ldr q20, [x1, #768]
    ldr q18, [x1, #1472]
    smlal2 v28.2d, v7.4s, v9.4s
    add v22.2d, v22.2d, v25.2d
    add v25.2d, v31.2d, v30.2d
    smsubl x29, w5, w23, x29
    add v21.2d, v21.2d, v19.2d
    ldr q19, [x1, #1616]
    str q21, [x0, #592]
    ext v7.16b, v7.16b, v7.16b, #8
    add v24.2d, v24.2d, v30.2d
    smsubl x26, w22, w24, x26
    add v21.2d, v22.2d, v31.2d
    ldr q30, [x1, #2320]
    smlal v28.2d, v8.2s, v9.2s
    add v24.2d, v24.2d, v29.2d
    ldr q22, [x1, #2464]
    smlal2 v26.2d, v8.4s, v17.4s
    smsubl x29, w4, w24, x29
    ldr q31, [x1, #3168]
    sub v29.2d, v21.2d, v27.2d
    ldp w23, w24, [x2, #88]
    ext v8.16b, v8.16b, v8.16b, #8
    ldr q21, [x1, #3312]
    str q25, [x0, #1456]
    ldr q25, [x1, #7392]
    sub v24.2d, v24.2d, v27.2d
    smsubl x26, w21, w23, x26
    smsubl x27, w22, w23, x27
    add v20.2d, v20.2d, v18.2d
    ldr q27, [x1, #4016]
    smlal2 v29.2d, v0.4s, v9.4s
    ldr q18, [x1, #4160]
    smsubl x26, w20, w24, x26
    sub v30.2d, v20.2d, v30.2d
    add v28.2d, v28.2d, v25.2d
    str q28, [x0, #1120]
    ldr q25, [x1, #4864]
    sub v20.2d, v20.2d, v22.2d
    smlal v29.2d, v0.2s, v9.2s
    smsubl x27, w21, w24, x27
    str q26, [x0, #1408]
    smlal2 v24.2d, v1.4s, v17.4s
    ldr q28, [x1, #5008]
    add v22.2d, v30.2d, v23.2d
    smlal v24.2d, v1.2s, v17.2s
    ldp w23, w24, [x2, #104]
    add v31.2d, v19.2d, v31.2d
    smsubl x26, w19, w23, x26
    smlal2 v24.2d, v2.4s, v16.4s
    add v26.2d, v23.2d, v31.2d
    ldr q19, [x1, #5712]
    smlal v24.2d, v2.2s, v16.2s
    smsubl x27, w20, w23, x27
    add v23.2d, v21.2d, v27.2d
    smsubl x26, w17, w24, x26
    ldr q21, [x1, #6704]
    smlal2 v24.2d, v3.4s, v15.4s
    add v27.2d, v18.2d, v31.2d
    smlal v24.2d, v3.2s, v15.2s
    str q22, [x2, #208]
    smsubl x27, w19, w24, x27
    sub v31.2d, v23.2d, v25.2d
    sub v22.2d, v23.2d, v28.2d
    smlal2 v24.2d, v4.4s, v14.4s
    ldp w23, w24, [x2, #120]
    smlal v24.2d, v4.2s, v14.2s
    smsubl x26, w16, w23, x26
    add v18.2d, v22.2d, v18.2d
    smlal2 v24.2d, v5.4s, v13.4s
    sub v28.2d, v26.2d, v19.2d
    smsubl x27, w17, w23, x27
    add v26.2d, v20.2d, v28.2d
    smlal v24.2d, v5.2s, v13.2s
    smsubl x26, w15, w24, x26
    smlal2 v24.2d, v6.4s, v12.4s
    sub v25.2d, v27.2d, v21.2d
    smlal v24.2d, v6.2s, v12.2s
    smsubl x27, w16, w24, x27
    ldr q27, [x1, #1184]
    add v23.2d, v31.2d, v25.2d
    str q18, [x2, #928]
    ldr q19, [x1, #896]
    add v30.2d, v30.2d, v28.2d
    add v18.2d, v22.2d, v25.2d
    smlal2 v24.2d, v7.4s, v11.4s
    add v21.2d, v30.2d, v31.2d
    ldp w23, w24, [x2, #136]
    add v28.2d, v18.2d, v20.2d
    str q26, [x2, #352]
    smlal v24.2d, v7.2s, v11.2s
    smsubl x26, w14, w23, x26
    smlal2 v24.2d, v8.4s, v10.4s
    smsubl x27, w15, w23, x27
    ldr q31, [x1, #1744]
    ldr q22, [x1, #7152]
    smlal v24.2d, v8.2s, v10.2s
    smsubl x26, w13, w24, x26
    ldr q25, [x1, #336]
    smsubl x27, w14, w24, x27
    ldr q30, [x1, #2880]
    str q23, [x2, #784]
    ldr q18, [x1, #2032]
    ldr q20, [x1, #3440]
    add v26.2d, v29.2d, v22.2d
    ldr q23, [x1, #3728]
    str q26, [x0, #880]
    ldr q26, [x1, #48]
    add v22.2d, v25.2d, v19.2d
    ldr q25, [x1, #2592]
    str q24, [x0, #1168]
    sub v31.2d, v22.2d, v31.2d
    ldr q19, [x1, #4288]
    sub v22.2d, v22.2d, v18.2d
    ldr q29, [x1, #4576]
    add v27.2d, v27.2d, v25.2d
    ldr q24, [x1, #5136]
    fmov d25, x28
    mov v25.d[1], x29
    sub v18.2d, v21.2d, v25.2d
    ldr q21, [x1, #5424]
    str q18, [x2, #496]
    add v30.2d, v30.2d, v20.2d
    add v18.2d, v31.2d, v26.2d
    add v26.2d, v26.2d, v27.2d
    ldr q25, [x1, #5984]
    add v27.2d, v23.2d, v27.2d
    ldr q20, [x0, #4944]
    sub v19.2d, v30.2d, v19.2d
    ldp x28, x29, [x3, #-272]
    sub v30.2d, v30.2d, v29.2d
    ldr q29, [x1, #6272]
    add v18.2d, v18.2d, v20.2d
    fmov d20, x26
    mov v20.d[1], x27
    sub v28.2d, v28.2d, v20.2d
    str q28, [x2, #640]
    ldp x26, x27, [x3, #432]
    add x26, x26, x28
    str q18, [x0, #336]
    add v18.2d, v30.2d, v23.2d
    add x27, x27, x29
    sub v20.2d, v26.2d, v24.2d
    smsubl x28, w16, w23, x26
    ldr q28, [x1, #368]
    add v24.2d, v22.2d, v20.2d
    add v21.2d, v21.2d, v25.2d
    ldr q23, [x1, #928]
    sub v27.2d, v27.2d, v29.2d
    ldr q26, [x1, #1216]
    smsubl x29, w17, w23, x27
    ldr q25, [x0, #5232]
    add v31.2d, v31.2d, v20.2d
    add v20.2d, v19.2d, v27.2d
    ldr q29, [x1, #1776]
    str q18, [x0, #1776]
    ldr q18, [x1, #2064]
    add v30.2d, v30.2d, v27.2d
    smsubl x28, w15, w24, x28
    add v19.2d, v31.2d, v19.2d
    ldr q27, [x1, #80]
    add v31.2d, v24.2d, v25.2d
    ldr q24, [x1, #2624]
    str q31, [x0, #624]
    add v25.2d, v30.2d, v22.2d
    ldr q31, [x1, #2912]
    sub v22.2d, v19.2d, v21.2d
    smsubl x29, w16, w24, x29
    ldp w23, w24, [x2, #120]
    sub v30.2d, v25.2d, v21.2d
    ldr q19, [x1, #3472]
    smsubl x28, w19, w23, x28
    smlal2 v22.2d, v0.4s, v10.4s
    ldr q25, [x1, #3760]
    add v21.2d, v28.2d, v23.2d
    str q20, [x0, #1488]
    smsubl x29, w20, w23, x29
    sub v20.2d, v21.2d, v29.2d
    sub v28.2d, v21.2d, v18.2d
    ldr q23, [x1, #4320]
    smlal v22.2d, v0.2s, v10.2s
    smsubl x28, w17, w24, x28
    smsubl x29, w19, w24, x29
    ldr q29, [x1, #4608]
    smlal2 v22.2d, v1.4s, v9.4s
    add v21.2d, v20.2d, v27.2d
    smlal v22.2d, v1.2s, v9.2s
    add v26.2d, v26.2d, v24.2d
    ldp w23, w24, [x2, #104]
    smsubl x28, w21, w23, x28
    smlal2 v30.2d, v2.4s, v17.4s
    ldr q18, [x0, #4976]
    ldr q24, [x1, #5168]
    add v27.2d, v27.2d, v26.2d
    smlal v30.2d, v2.2s, v17.2s
    smsubl x29, w22, w23, x29
    add v31.2d, v31.2d, v19.2d
    ldr q19, [x1, #5456]
    smsubl x28, w20, w24, x28
    add v26.2d, v25.2d, v26.2d
    smlal2 v30.2d, v3.4s, v16.4s
    add v21.2d, v21.2d, v18.2d
    ldr q18, [x1, #6016]
    str q21, [x0, #368]
    smlal v30.2d, v3.2s, v16.2s
    smsubl x29, w21, w24, x29
    sub v21.2d, v31.2d, v23.2d
    smlal2 v30.2d, v4.4s, v15.4s
    sub v31.2d, v31.2d, v29.2d
    ldp w23, w24, [x2, #88]
    smsubl x26, w4, w23, x26
    ldr q23, [x1, #6304]
    add v29.2d, v31.2d, v25.2d
    smlal v30.2d, v4.2s, v15.2s
    smlal2 v30.2d, v5.4s, v14.4s
    smsubl x27, w5, w23, x27
    sub v25.2d, v27.2d, v24.2d
    smlal v30.2d, v5.2s, v14.2s
    smsubl x28, w22, w24, x28
    add v27.2d, v28.2d, v25.2d
    smlal2 v30.2d, v6.4s, v13.4s
    smlal v30.2d, v6.2s, v13.2s
    smsubl x27, w4, w24, x27
    add v24.2d, v19.2d, v18.2d
    str q29, [x0, #1808]
    ldr q19, [x0, #5264]
    ldr q18, [x1, #640]
    ldp w23, w24, [x2, #72]
    sub v26.2d, v26.2d, v23.2d
    ldr q29, [x1, #784]
    smlal2 v30.2d, v7.4s, v12.4s
    smlal v30.2d, v7.2s, v12.2s
    ldr q23, [x1, #1488]
    add v20.2d, v20.2d, v25.2d
    add v25.2d, v21.2d, v26.2d
    smsubl x26, w6, w23, x26
    add v27.2d, v27.2d, v19.2d
    ldr q19, [x1, #1632]
    str q27, [x0, #656]
    add v31.2d, v31.2d, v26.2d
    add v20.2d, v20.2d, v21.2d
    smlal2 v30.2d, v8.4s, v11.4s
    ldr q27, [x1, #2336]
    smsubl x27, w7, w23, x27
    add v31.2d, v31.2d, v28.2d
    ldr q26, [x1, #2480]
    smlal v30.2d, v8.2s, v11.2s
    ldr q28, [x1, #3184]
    smsubl x26, w5, w24, x26
    sub v20.2d, v20.2d, v24.2d
    smsubl x27, w6, w24, x27
    sub v31.2d, v31.2d, v24.2d
    ldr q21, [x1, #3328]
    ldr q24, [x1, #7184]
    str q25, [x0, #1520]
    ldp w23, w24, [x2, #56]
    smsubl x26, w8, w23, x26
    add v25.2d, v29.2d, v23.2d
    ldr q29, [x1, #4032]
    smlal2 v20.2d, v0.4s, v11.4s
    ldr q23, [x1, #4176]
    smsubl x27, w9, w23, x27
    sub v27.2d, v25.2d, v27.2d
    add v22.2d, v22.2d, v24.2d
    str q22, [x0, #912]
    ldr q24, [x1, #4880]
    sub v22.2d, v25.2d, v26.2d
    smlal v20.2d, v0.2s, v11.2s
    smsubl x26, w7, w24, x26
    str q30, [x0, #1200]
    smlal2 v20.2d, v1.4s, v10.4s
    ldr q25, [x1, #5024]
    add v26.2d, v27.2d, v18.2d
    smlal v20.2d, v1.2s, v10.2s
    smsubl x27, w8, w24, x27
    add v30.2d, v19.2d, v28.2d
    ldp w23, w24, [x2, #40]
    smlal2 v20.2d, v2.4s, v9.4s
    add v28.2d, v18.2d, v30.2d
    smlal v20.2d, v2.2s, v9.2s
    ldr q19, [x1, #5728]
    smsubl x26, w10, w23, x26
    add v18.2d, v21.2d, v29.2d
    smsubl x27, w11, w23, x27
    smlal2 v31.2d, v3.4s, v17.4s
    add v30.2d, v23.2d, v30.2d
    smlal v31.2d, v3.2s, v17.2s
    ldr q21, [x1, #6720]
    smsubl x26, w9, w24, x26
    str q26, [x2, #224]
    sub v29.2d, v18.2d, v24.2d
    smlal2 v31.2d, v4.4s, v16.4s
    smsubl x27, w10, w24, x27
    sub v26.2d, v18.2d, v25.2d
    smlal v31.2d, v4.2s, v16.2s
    ldp w23, w24, [x2, #24]
    add v24.2d, v26.2d, v23.2d
    smlal2 v31.2d, v5.4s, v15.4s
    sub v28.2d, v28.2d, v19.2d
    smsubl x26, w12, w23, x26
    add v25.2d, v22.2d, v28.2d
    smlal v31.2d, v5.2s, v15.2s
    smsubl x27, w13, w23, x27
    smlal2 v31.2d, v6.4s, v14.4s
    sub v19.2d, v30.2d, v21.2d
    smsubl x26, w11, w24, x26
    add v18.2d, v29.2d, v19.2d
    ldr q23, [x1, #1248]
    smlal v31.2d, v6.2s, v14.2s
    smsubl x27, w12, w24, x27
    str q24, [x2, #944]
    add v30.2d, v27.2d, v28.2d
    ldr q24, [x1, #960]
    smlal2 v31.2d, v7.4s, v13.4s
    add v21.2d, v26.2d, v19.2d
    add v26.2d, v30.2d, v29.2d
    ldp w23, w24, [x2, #8]
    str q25, [x2, #368]
    add v29.2d, v21.2d, v22.2d
    ldr q19, [x1, #400]
    smlal v31.2d, v7.2s, v13.2s
    smlal2 v31.2d, v8.4s, v12.4s
    smsubl x26, w14, w23, x26
    ldr q27, [x1, #2944]
    smlal v31.2d, v8.2s, v12.2s
    ldr q28, [x1, #7216]
    smsubl x27, w15, w23, x27
    ldr q30, [x1, #1808]
    smsubl x26, w13, w24, x26
    ldr q25, [x1, #2096]
    str q18, [x2, #800]
    ldr q21, [x1, #3504]
    smsubl x27, w14, w24, x27
    ldr q22, [x1, #3792]
    add v19.2d, v19.2d, v24.2d
    ldr q18, [x1, #112]
    add v24.2d, v20.2d, v28.2d
    ldr q20, [x1, #2656]
    str q24, [x0, #944]
    str q31, [x0, #1232]
    ldr q24, [x1, #4352]
    sub v28.2d, v19.2d, v30.2d
    sub v19.2d, v19.2d, v25.2d
    ldr q31, [x1, #4640]
    add v30.2d, v23.2d, v20.2d
    ldr q25, [x1, #5200]
    fmov d23, x28
    mov v23.d[1], x29
    sub v29.2d, v29.2d, v23.2d
    ldr q20, [x1, #5488]
    str q29, [x2, #656]
    ldr q23, [x0, #5008]
    add v29.2d, v27.2d, v21.2d
    add v21.2d, v28.2d, v18.2d
    add v18.2d, v18.2d, v30.2d
    ldr q27, [x1, #6048]
    add v30.2d, v22.2d, v30.2d
    sub v24.2d, v29.2d, v24.2d
    ldp x28, x29, [x3, #-256]
    sub v29.2d, v29.2d, v31.2d
    ldr q31, [x1, #6336]
    add v21.2d, v21.2d, v23.2d
    fmov d23, x26
    str q21, [x0, #400]
    add v21.2d, v29.2d, v22.2d
    mov v23.d[1], x27
    sub v26.2d, v26.2d, v23.2d
    str q26, [x2, #512]
    ldp x26, x27, [x3, #448]
    ldr q22, [x1, #432]
    add x26, x26, x28
    add x27, x27, x29
    sub v26.2d, v18.2d, v25.2d
    smsubl x28, w16, w23, x26
    add v23.2d, v19.2d, v26.2d
    add v18.2d, v20.2d, v27.2d
    ldr q20, [x1, #992]
    sub v25.2d, v30.2d, v31.2d
    ldr q27, [x1, #1280]
    smsubl x29, w17, w23, x27
    ldr q30, [x0, #5296]
    add v28.2d, v28.2d, v26.2d
    add v26.2d, v24.2d, v25.2d
    ldr q31, [x1, #1840]
    str q21, [x0, #1840]
    ldr q21, [x1, #2128]
    add v29.2d, v29.2d, v25.2d
    smsubl x28, w15, w24, x28
    add v28.2d, v28.2d, v24.2d
    ldr q25, [x1, #144]
    add v24.2d, v23.2d, v30.2d
    ldr q23, [x1, #2688]
    str q24, [x0, #688]
    add v30.2d, v29.2d, v19.2d
    ldr q24, [x1, #2976]
    sub v19.2d, v28.2d, v18.2d
    smsubl x29, w16, w24, x29
    ldp w23, w24, [x2, #24]
    sub v29.2d, v30.2d, v18.2d
    ldr q28, [x1, #3536]
    smsubl x28, w14, w23, x28
    smlal2 v19.2d, v0.4s, v12.4s
    ldr q30, [x1, #3824]
    add v18.2d, v22.2d, v20.2d
    str q26, [x0, #1552]
    smsubl x29, w15, w23, x29
    sub v26.2d, v18.2d, v31.2d
    sub v22.2d, v18.2d, v21.2d
    ldr q21, [x1, #4384]
    smlal v19.2d, v0.2s, v12.2s
    smsubl x28, w13, w24, x28
    smsubl x29, w14, w24, x29
    ldr q20, [x1, #4672]
    smlal2 v19.2d, v1.4s, v11.4s
    add v31.2d, v26.2d, v25.2d
    smlal v19.2d, v1.2s, v11.2s
    add v18.2d, v27.2d, v23.2d
    ldp w23, w24, [x2, #40]
    smsubl x28, w12, w23, x28
    smlal2 v19.2d, v2.4s, v10.4s
    ldr q27, [x0, #5040]
    ldr q23, [x1, #5232]
    add v25.2d, v25.2d, v18.2d
    smlal v19.2d, v2.2s, v10.2s
    smsubl x29, w13, w23, x29
    add v24.2d, v24.2d, v28.2d
    ldr q28, [x1, #5520]
    smsubl x28, w11, w24, x28
    add v18.2d, v30.2d, v18.2d
    smlal2 v19.2d, v3.4s, v9.4s
    add v31.2d, v31.2d, v27.2d
    ldr q27, [x1, #6080]
    str q31, [x0, #432]
    smlal v19.2d, v3.2s, v9.2s
    smsubl x29, w12, w24, x29
    sub v21.2d, v24.2d, v21.2d
    smlal2 v29.2d, v4.4s, v17.4s
    sub v20.2d, v24.2d, v20.2d
    ldp w23, w24, [x2, #56]
    smsubl x28, w10, w23, x28
    ldr q31, [x1, #6368]
    add v24.2d, v20.2d, v30.2d
    smlal v29.2d, v4.2s, v17.2s
    smlal2 v29.2d, v5.4s, v16.4s
    smsubl x29, w11, w23, x29
    sub v30.2d, v25.2d, v23.2d
    smlal v29.2d, v5.2s, v16.2s
    smsubl x28, w9, w24, x28
    add v25.2d, v22.2d, v30.2d
    smlal2 v29.2d, v6.4s, v15.4s
    smlal v29.2d, v6.2s, v15.2s
    smsubl x29, w10, w24, x29
    add v23.2d, v28.2d, v27.2d
    str q24, [x0, #1872]
    ldr q28, [x0, #5328]
    ldr q27, [x1, #656]
    ldp w23, w24, [x2, #72]
    sub v18.2d, v18.2d, v31.2d
    ldr q31, [x1, #800]
    smlal2 v29.2d, v7.4s, v14.4s
    smlal v29.2d, v7.2s, v14.2s
    ldr q24, [x1, #1504]
    add v26.2d, v26.2d, v30.2d
    add v30.2d, v21.2d, v18.2d
    smsubl x28, w8, w23, x28
    add v25.2d, v25.2d, v28.2d
    ldr q28, [x1, #1648]
    str q25, [x0, #720]
    add v18.2d, v20.2d, v18.2d
    add v25.2d, v26.2d, v21.2d
    smlal2 v29.2d, v8.4s, v13.4s
    ldr q20, [x1, #2352]
    smsubl x29, w9, w23, x29
    add v18.2d, v18.2d, v22.2d
    ldr q26, [x1, #2496]
    smlal v29.2d, v8.2s, v13.2s
    ldr q21, [x1, #3200]
    smsubl x28, w7, w24, x28
    sub v22.2d, v25.2d, v23.2d
    smsubl x29, w8, w24, x29
    sub v18.2d, v18.2d, v23.2d
    ldr q25, [x1, #3344]
    ldr q23, [x1, #7248]
    str q30, [x0, #1584]
    ldp w23, w24, [x2, #88]
    smsubl x28, w6, w23, x28
    add v31.2d, v31.2d, v24.2d
    ldr q30, [x1, #4048]
    smlal2 v22.2d, v0.4s, v13.4s
    ldr q24, [x1, #4192]
    smsubl x29, w7, w23, x29
    sub v20.2d, v31.2d, v20.2d
    add v19.2d, v19.2d, v23.2d
    str q19, [x0, #976]
    ldr q23, [x1, #4896]
    sub v31.2d, v31.2d, v26.2d
    smlal v22.2d, v0.2s, v13.2s
    smsubl x28, w5, w24, x28
    str q29, [x0, #1264]
    smlal2 v22.2d, v1.4s, v12.4s
    ldr q19, [x1, #5040]
    add v26.2d, v20.2d, v27.2d
    smlal v22.2d, v1.2s, v12.2s
    smsubl x29, w6, w24, x29
    add v29.2d, v28.2d, v21.2d
    ldp w23, w24, [x2, #104]
    smlal2 v22.2d, v2.4s, v11.4s
    add v21.2d, v27.2d, v29.2d
    smlal v22.2d, v2.2s, v11.2s
    ldr q28, [x1, #5744]
    smsubl x28, w4, w23, x28
    add v27.2d, v25.2d, v30.2d
    smsubl x29, w5, w23, x29
    smlal2 v22.2d, v3.4s, v10.4s
    add v25.2d, v24.2d, v29.2d
    smlal v22.2d, v3.2s, v10.2s
    ldr q29, [x1, #6736]
    smsubl x26, w22, w24, x26
    str q26, [x2, #240]
    sub v30.2d, v27.2d, v23.2d
    smlal2 v22.2d, v4.4s, v9.4s
    smsubl x29, w4, w24, x29
    sub v27.2d, v27.2d, v19.2d
    smlal v22.2d, v4.2s, v9.2s
    ldp w23, w24, [x2, #120]
    add v26.2d, v27.2d, v24.2d
    smlal2 v18.2d, v5.4s, v17.4s
    sub v24.2d, v21.2d, v28.2d
    smsubl x26, w21, w23, x26
    add v23.2d, v31.2d, v24.2d
    smlal v18.2d, v5.2s, v17.2s
    smsubl x27, w22, w23, x27
    smlal2 v18.2d, v6.4s, v16.4s
    sub v19.2d, v25.2d, v29.2d
    smsubl x26, w20, w24, x26
    add v21.2d, v30.2d, v19.2d
    ldr q28, [x1, #1312]
    smlal v18.2d, v6.2s, v16.2s
    smsubl x27, w21, w24, x27
    str q26, [x2, #960]
    add v25.2d, v20.2d, v24.2d
    ldr q29, [x1, #1024]
    smlal2 v18.2d, v7.4s, v15.4s
    add v20.2d, v27.2d, v19.2d
    add v26.2d, v25.2d, v30.2d
    ldp w23, w24, [x2, #136]
    str q23, [x2, #384]
    add v24.2d, v20.2d, v31.2d
    smlal v18.2d, v7.2s, v15.2s
    smsubl x26, w19, w23, x26
    smlal2 v18.2d, v8.4s, v14.4s
    smsubl x27, w20, w23, x27
    ldr q27, [x1, #1872]
    smlal v18.2d, v8.2s, v14.2s
    ldr q19, [x1, #7280]
    smsubl x26, w17, w24, x26
    ldr q25, [x1, #2160]
    str q21, [x2, #816]
    smsubl x27, w19, w24, x27
    ldr q30, [x1, #464]
    ldr q23, [x1, #3008]
    ldr q20, [x1, #3568]
    add v31.2d, v22.2d, v19.2d
    ldr q21, [x1, #3856]
    str q31, [x0, #1008]
    ldr q31, [x1, #176]
    add v22.2d, v30.2d, v29.2d
    ldr q19, [x1, #2720]
    str q18, [x0, #1296]
    sub v27.2d, v22.2d, v27.2d
    ldr q30, [x1, #4416]
    sub v25.2d, v22.2d, v25.2d
    ldr q29, [x1, #4704]
    add v18.2d, v28.2d, v19.2d
    ldr q22, [x1, #5264]
    fmov d28, x28
    mov v28.d[1], x29
    sub v19.2d, v26.2d, v28.2d
    ldr q26, [x1, #5552]
    str q19, [x2, #528]
    add v28.2d, v23.2d, v20.2d
    add v19.2d, v27.2d, v31.2d
    add v31.2d, v31.2d, v18.2d
    ldr q23, [x1, #6112]
    add v20.2d, v21.2d, v18.2d
    ldr q18, [x0, #5072]
    sub v30.2d, v28.2d, v30.2d
    ldp x28, x29, [x3, #-240]
    sub v28.2d, v28.2d, v29.2d
    ldr q29, [x1, #6400]
    add v19.2d, v19.2d, v18.2d
    fmov d18, x26
    mov v18.d[1], x27
    sub v24.2d, v24.2d, v18.2d
    str q24, [x2, #672]
    ldp x26, x27, [x3, #464]
    add x26, x26, x28
    str q19, [x0, #464]
    add v24.2d, v28.2d, v21.2d
    add x27, x27, x29
    sub v18.2d, v31.2d, v22.2d
    smsubl x28, w21, w23, x26
    ldr q19, [x1, #496]
    add v21.2d, v25.2d, v18.2d
    add v31.2d, v26.2d, v23.2d
    ldr q26, [x1, #1056]
    sub v22.2d, v20.2d, v29.2d
    ldr q23, [x1, #1344]
    smsubl x29, w22, w23, x27
    ldr q20, [x0, #5360]
    add v27.2d, v27.2d, v18.2d
    add v29.2d, v30.2d, v22.2d
    ldr q18, [x1, #1904]
    str q24, [x0, #1904]
    ldr q24, [x1, #2192]
    add v28.2d, v28.2d, v22.2d
    smsubl x28, w20, w24, x28
    add v27.2d, v27.2d, v30.2d
    ldr q22, [x1, #208]
    add v30.2d, v21.2d, v20.2d
    ldr q21, [x1, #2752]
    str q30, [x0, #752]
    add v20.2d, v28.2d, v25.2d
    ldr q28, [x1, #3040]
    sub v25.2d, v27.2d, v31.2d
    smsubl x29, w21, w24, x29
    ldp w23, w24, [x2, #120]
    sub v30.2d, v20.2d, v31.2d
    ldr q27, [x1, #3600]
    smsubl x26, w4, w23, x26
    smlal2 v25.2d, v0.4s, v14.4s
    ldr q20, [x1, #3888]
    add v19.2d, v19.2d, v26.2d
    str q29, [x0, #1616]
    smsubl x27, w5, w23, x27
    sub v31.2d, v19.2d, v18.2d
    sub v26.2d, v19.2d, v24.2d
    ldr q29, [x1, #4448]
    smlal v25.2d, v0.2s, v14.2s
    smsubl x28, w22, w24, x28
    smsubl x27, w4, w24, x27
    ldr q18, [x1, #4736]
    smlal2 v25.2d, v1.4s, v13.4s
    add v19.2d, v31.2d, v22.2d
    smlal v25.2d, v1.2s, v13.2s
    add v24.2d, v23.2d, v21.2d
    ldp w23, w24, [x2, #104]
    smsubl x26, w6, w23, x26
    smlal2 v25.2d, v2.4s, v12.4s
    ldr q23, [x0, #5104]
    ldr q21, [x1, #5296]
    add v22.2d, v22.2d, v24.2d
    smlal v25.2d, v2.2s, v12.2s
    smsubl x27, w7, w23, x27
    add v28.2d, v28.2d, v27.2d
    ldr q27, [x1, #5584]
    smsubl x26, w5, w24, x26
    add v24.2d, v20.2d, v24.2d
    smlal2 v25.2d, v3.4s, v11.4s
    add v19.2d, v19.2d, v23.2d
    ldr q23, [x1, #6144]
    str q19, [x0, #496]
    smlal v25.2d, v3.2s, v11.2s
    smsubl x27, w6, w24, x27
    sub v19.2d, v28.2d, v29.2d
    smlal2 v25.2d, v4.4s, v10.4s
    sub v28.2d, v28.2d, v18.2d
    ldp w23, w24, [x2, #88]
    smsubl x26, w8, w23, x26
    ldr q29, [x1, #6432]
    add v18.2d, v28.2d, v20.2d
    smlal v25.2d, v4.2s, v10.2s
    smlal2 v25.2d, v5.4s, v9.4s
    smsubl x27, w9, w23, x27
    sub v20.2d, v22.2d, v21.2d
    smlal v25.2d, v5.2s, v9.2s
    smsubl x26, w7, w24, x26
    add v22.2d, v26.2d, v20.2d
    smlal2 v30.2d, v6.4s, v17.4s
    smlal v30.2d, v6.2s, v17.2s
    smsubl x27, w8, w24, x27
    add v21.2d, v27.2d, v23.2d
    str q18, [x0, #1936]
    ldr q27, [x0, #5392]
    ldr q23, [x1, #672]
    ldp w23, w24, [x2, #72]
    sub v18.2d, v24.2d, v29.2d
    ldr q24, [x1, #816]
    smlal2 v30.2d, v7.4s, v16.4s
    smlal v30.2d, v7.2s, v16.2s
    ldr q29, [x1, #1520]
    add v20.2d, v31.2d, v20.2d
    add v31.2d, v19.2d, v18.2d
    smsubl x26, w10, w23, x26
    add v22.2d, v22.2d, v27.2d
    ldr q27, [x1, #1664]
    str q22, [x0, #784]
    add v28.2d, v28.2d, v18.2d
    add v20.2d, v20.2d, v19.2d
    smlal2 v30.2d, v8.4s, v15.4s
    ldr q22, [x1, #2368]
    smsubl x27, w11, w23, x27
    add v28.2d, v28.2d, v26.2d
    ldr q18, [x1, #2512]
    smlal v30.2d, v8.2s, v15.2s
    ldr q19, [x1, #3216]
    smsubl x26, w9, w24, x26
    sub v20.2d, v20.2d, v21.2d
    smsubl x27, w10, w24, x27
    sub v28.2d, v28.2d, v21.2d
    ldr q26, [x1, #3360]
    ldr q21, [x1, #7312]
    str q31, [x0, #1648]
    ldp w23, w24, [x2, #56]
    smsubl x26, w12, w23, x26
    add v31.2d, v24.2d, v29.2d
    ldr q24, [x1, #4064]
    smlal2 v20.2d, v0.4s, v15.4s
    ldr q29, [x1, #4208]
    smsubl x27, w13, w23, x27
    sub v22.2d, v31.2d, v22.2d
    add v25.2d, v25.2d, v21.2d
    str q25, [x0, #1040]
    ldr q21, [x1, #4912]
    sub v25.2d, v31.2d, v18.2d
    smlal v20.2d, v0.2s, v15.2s
    smsubl x26, w11, w24, x26
    str q30, [x0, #1328]
    smlal2 v20.2d, v1.4s, v14.4s
    ldr q31, [x1, #5056]
    add v18.2d, v22.2d, v23.2d
    smlal v20.2d, v1.2s, v14.2s
    smsubl x27, w12, w24, x27
    add v19.2d, v27.2d, v19.2d
    ldp w23, w24, [x2, #40]
    smlal2 v20.2d, v2.4s, v13.4s
    add v23.2d, v23.2d, v19.2d
    smlal v20.2d, v2.2s, v13.2s
    ldr q30, [x1, #5760]
    smsubl x26, w14, w23, x26
    add v27.2d, v26.2d, v24.2d
    smsubl x27, w15, w23, x27
    smlal2 v20.2d, v3.4s, v12.4s
    add v26.2d, v29.2d, v19.2d
    smlal v20.2d, v3.2s, v12.2s
    ldr q24, [x1, #6752]
    smsubl x26, w13, w24, x26
    str q18, [x2, #256]
    sub v19.2d, v27.2d, v21.2d
    smlal2 v20.2d, v4.4s, v11.4s
    smsubl x27, w14, w24, x27
    sub v31.2d, v27.2d, v31.2d
    smlal v20.2d, v4.2s, v11.2s
    ldp w23, w24, [x2, #24]
    add v18.2d, v31.2d, v29.2d
    smlal2 v20.2d, v5.4s, v10.4s
    sub v21.2d, v23.2d, v30.2d
    smsubl x26, w16, w23, x26
    add v27.2d, v25.2d, v21.2d
    smlal v20.2d, v5.2s, v10.2s
    smsubl x27, w17, w23, x27
    smlal2 v20.2d, v6.4s, v9.4s
    sub v23.2d, v26.2d, v24.2d
    smsubl x26, w15, w24, x26
    add v30.2d, v19.2d, v23.2d
    ldr q29, [x1, #1376]
    smlal v20.2d, v6.2s, v9.2s
    smsubl x27, w16, w24, x27
    str q18, [x2, #976]
    add v26.2d, v22.2d, v21.2d
    ldr q18, [x1, #1088]
    smlal2 v28.2d, v7.4s, v17.4s
    add v24.2d, v31.2d, v23.2d
    add v22.2d, v26.2d, v19.2d
    ldp w23, w24, [x2, #8]
    str q27, [x2, #400]
    add v31.2d, v24.2d, v25.2d
    ldr q24, [x1, #528]
    smlal v28.2d, v7.2s, v17.2s
    smlal2 v28.2d, v8.4s, v16.4s
    smsubl x26, w19, w23, x26
    ldr q21, [x1, #3072]
    smlal v28.2d, v8.2s, v16.2s
    ldr q23, [x1, #7344]
    smsubl x27, w20, w23, x27
    ldr q26, [x1, #1936]
    smsubl x26, w17, w24, x26
    ldr q19, [x1, #2224]
    str q30, [x2, #832]
    ldr q25, [x1, #3632]
    smsubl x27, w19, w24, x27
    ldr q27, [x1, #3920]
    add v24.2d, v24.2d, v18.2d
    ldr q30, [x1, #240]
    add v18.2d, v20.2d, v23.2d
    ldr q20, [x1, #2784]
    str q18, [x0, #1072]
    str q28, [x0, #1360]
    ldr q18, [x1, #4480]
    sub v23.2d, v24.2d, v26.2d
    sub v24.2d, v24.2d, v19.2d
    ldr q28, [x1, #4768]
    add v26.2d, v29.2d, v20.2d
    ldr q19, [x1, #5328]
    fmov d29, x28
    ldr q20, [x0, #5136]
    mov v29.d[1], x29
    sub v31.2d, v31.2d, v29.2d
    ldr q29, [x1, #5616]
    str q31, [x2, #688]
    add v31.2d, v23.2d, v30.2d
    add v30.2d, v30.2d, v26.2d
    add v21.2d, v21.2d, v25.2d
    ldr q25, [x1, #6176]
    ldp x28, x29, [x3, #-224]
    add v26.2d, v27.2d, v26.2d
    sub v18.2d, v21.2d, v18.2d
    add v31.2d, v31.2d, v20.2d
    ldr q20, [x1, #6464]
    str q31, [x0, #528]
    sub v31.2d, v21.2d, v28.2d
    fmov d21, x26
    mov v21.d[1], x27
    sub v28.2d, v22.2d, v21.2d
    str q28, [x2, #544]
    ldp x26, x27, [x3, #480]
    add x26, x26, x28
    add x27, x27, x29
    add v22.2d, v31.2d, v27.2d
    smsubl x28, w21, w23, x26
    sub v21.2d, v30.2d, v19.2d
    smsubl x29, w22, w23, x27
    add v28.2d, v24.2d, v21.2d
    ldr q27, [x1, #1120]
    add v19.2d, v29.2d, v25.2d
    ldr q30, [x1, #1968]
    smsubl x28, w20, w24, x28
    sub v29.2d, v26.2d, v20.2d
    ldr q25, [x0, #5424]
    ldr q26, [x1, #2816]
    add v23.2d, v23.2d, v21.2d
    add v20.2d, v18.2d, v29.2d
    str q22, [x0, #1968]
    ldr q21, [x1, #3664]
    smsubl x29, w21, w24, x29
    ldr q22, [x1, #4512]
    add v29.2d, v31.2d, v29.2d
    add v23.2d, v23.2d, v18.2d
    ldr q31, [x1, #272]
    add v18.2d, v28.2d, v25.2d
    str q18, [x0, #816]
    add v18.2d, v29.2d, v24.2d
    ldr q28, [x1, #5360]
    sub v25.2d, v23.2d, v19.2d
    ldp w23, w24, [x2, #24]
    smsubl x28, w19, w23, x28
    sub v24.2d, v18.2d, v19.2d
    smsubl x29, w20, w23, x29
    smsubl x28, w17, w24, x28
    sub v23.2d, v27.2d, v30.2d
    add v18.2d, v23.2d, v31.2d
    ldr q29, [x1, #6208]
    smlal2 v25.2d, v0.4s, v16.4s
    smsubl x29, w19, w24, x29
    str q20, [x0, #1680]
    add v19.2d, v31.2d, v26.2d
    smlal v25.2d, v0.2s, v16.2s
    ldr q30, [x0, #5168]
    ldp w23, w24, [x2, #40]
    smsubl x28, w16, w23, x28
    smlal2 v25.2d, v1.4s, v15.4s
    sub v20.2d, v21.2d, v22.2d
    smlal v25.2d, v1.2s, v15.2s
    smsubl x29, w17, w23, x29
    sub v31.2d, v19.2d, v28.2d
    smsubl x28, w15, w24, x28
    add v22.2d, v18.2d, v30.2d
    str q22, [x0, #560]
    add v30.2d, v27.2d, v31.2d
    smlal2 v25.2d, v2.4s, v14.4s
    ldr q22, [x1, #688]
    smlal v25.2d, v2.2s, v14.2s
    smsubl x29, w16, w24, x29
    add v18.2d, v20.2d, v26.2d
    smlal2 v25.2d, v3.4s, v13.4s
    ldr d19, [x1, #832]
    ldp w23, w24, [x2, #56]
    ldr q28, [x0, #5456]
    add v23.2d, v23.2d, v31.2d
    ldr q31, [x1, #1536]
    str q21, [x0, #2000]
    add v21.2d, v21.2d, v26.2d
    smlal v25.2d, v3.2s, v13.2s
    smsubl x28, w14, w23, x28
    ldr d26, [x1, #1680]
    add v23.2d, v23.2d, v20.2d
    add v20.2d, v30.2d, v28.2d
    ldr q28, [x1, #2384]
    str q20, [x0, #848]
    smlal2 v25.2d, v4.4s, v12.4s
    smsubl x29, w15, w23, x29
    ldr q20, [x1, #2528]
    add v30.2d, v21.2d, v27.2d
    sub v21.2d, v23.2d, v29.2d
    smsubl x28, w13, w24, x28
    sub v27.2d, v30.2d, v29.2d
    smlal v25.2d, v4.2s, v12.2s
    smlal2 v25.2d, v5.4s, v11.4s
    smsubl x29, w14, w24, x29
    str q18, [x0, #1712]
    smlal v25.2d, v5.2s, v11.2s
    smlal2 v25.2d, v6.4s, v10.4s
    ldp w23, w24, [x2, #72]
    smlal v25.2d, v6.2s, v10.2s
    smlal2 v25.2d, v7.4s, v9.4s
    ldr q23, [x1, #3232]
    smlal v25.2d, v7.2s, v9.2s
    smsubl x28, w12, w23, x28
    smlal2 v24.2d, v8.4s, v17.4s
    smsubl x29, w13, w23, x29
    ldr d30, [x1, #3376]
    smlal v24.2d, v8.2s, v17.2s
    ldr q29, [x1, #7376]
    smsubl x28, w11, w24, x28
    add v19.2d, v19.2d, v31.2d
    smsubl x29, w12, w24, x29
    smlal2 v21.2d, v0.4s, v17.4s
    ldr q18, [x1, #4080]
    ldr q31, [x1, #4224]
    sub v28.2d, v19.2d, v28.2d
    ldp w23, w24, [x2, #88]
    add v25.2d, v25.2d, v29.2d
    str q25, [x0, #1104]
    ldr q25, [x1, #4928]
    smlal v21.2d, v0.2s, v17.2s
    sub v19.2d, v19.2d, v20.2d
    smsubl x28, w10, w23, x28
    str q24, [x0, #1392]
    smsubl x29, w11, w23, x29
    ldr d29, [x1, #5072]
    smlal2 v21.2d, v1.4s, v16.4s
    add v20.2d, v28.2d, v22.2d
    smlal v21.2d, v1.2s, v16.2s
    add v23.2d, v26.2d, v23.2d
    smsubl x28, w9, w24, x28
    smsubl x29, w10, w24, x29
    smlal2 v21.2d, v2.4s, v15.4s
    add v26.2d, v22.2d, v23.2d
    ldr q24, [x1, #5776]
    smlal v21.2d, v2.2s, v15.2s
    ldp w23, w24, [x2, #104]
    add v30.2d, v30.2d, v18.2d
    smsubl x28, w8, w23, x28
    add v22.2d, v31.2d, v23.2d
    smlal2 v21.2d, v3.4s, v14.4s
    ldr d18, [x1, #6768]
    str q20, [x2, #272]
    smlal v21.2d, v3.2s, v14.2s
    smsubl x29, w9, w23, x29
    sub v20.2d, v30.2d, v25.2d
    smlal2 v21.2d, v4.4s, v13.4s
    smsubl x28, w7, w24, x28
    sub v23.2d, v30.2d, v29.2d
    smsubl x29, w8, w24, x29
    smlal v21.2d, v4.2s, v13.2s
    add v25.2d, v23.2d, v31.2d
    smlal2 v21.2d, v5.4s, v12.4s
    ldp w23, w24, [x2, #120]
    sub v26.2d, v26.2d, v24.2d
    smsubl x28, w6, w23, x28
    add v30.2d, v19.2d, v26.2d
    smlal v21.2d, v5.2s, v12.2s
    smlal2 v21.2d, v6.4s, v11.4s
    smsubl x29, w7, w23, x29
    sub v29.2d, v22.2d, v18.2d
    smsubl x28, w5, w24, x28
    add v18.2d, v20.2d, v29.2d
    smlal v21.2d, v6.2s, v11.2s
    str q25, [x2, #992]
    smlal2 v21.2d, v7.4s, v10.4s
    smsubl x29, w6, w24, x29
    add v31.2d, v28.2d, v26.2d
    add v24.2d, v23.2d, v29.2d
    add v22.2d, v31.2d, v20.2d
    ldp w23, w24, [x2, #136]
    smlal v21.2d, v7.2s, v10.2s
    add v25.2d, v24.2d, v19.2d
    smsubl x28, w4, w23, x28
    str q30, [x2, #416]
    smlal2 v21.2d, v8.4s, v9.4s
    smsubl x29, w5, w23, x29
    smlal v21.2d, v8.2s, v9.2s
    smsubl x26, w22, w24, x26
    str q18, [x2, #848]
    smsubl x29, w4, w24, x29
    str q21, [x0, #1136]
    str q27, [x0, #1424]
    fmov d28, x28
    fmov d23, x26
    mov v23.d[1], x27
    sub v26.2d, v25.2d, v23.2d
    str q26, [x2, #704]
    mov v28.d[1], x29
    sub v21.2d, v22.2d, v28.2d
    str q21, [x2, #560]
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
.word 536870912, -1, 536870912, -1
.section .note.GNU-stack,"",%progbits
