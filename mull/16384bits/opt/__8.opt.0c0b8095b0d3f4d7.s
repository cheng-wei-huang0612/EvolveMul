// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: tmp/wide-mul/ntt/16384/trial-0061/__8.sym.s; SHA-256: 5dc32b818cf22ea7bc85d6ba3a3fbf54bfe0041ff4b72721e9b95e5881db23b9
// SLOTHY version: 0.1.12; revision unavailable for the runtime snapshot.
// SLOTHY Python source tree SHA-256: a30eb1429baf7b59b69f3ddfb1526c4d5fed01478e121f4a3dc5a7b7f5254b44
// CPU timing model: slothy-related/my_cortex_a76_frontend.py; SHA-256: 7b4ee9e926e9712e410138aee331e0f4e0de7780ffa3cfbc8e986593430857d7
// CPU model revision: repository-local file; version unavailable.
// Architecture model: slothy-related/my_aarch64_neon.py; SHA-256: d20e6ce9134322a433b535ea96321ca6d776953567b8e3942ba27d824872f8a7
// Architecture runtime path: /work/slothy-related/my_aarch64_neon.py; version unavailable.
// CPU timing extension: slothy-related/neon_shsub.py; SHA-256: 5a1f34a70ca2e45dc5c2cbed43c2b6f20bd2bc2fa0f14a313d4e05b0684112ad
// Architecture extension: slothy-related/neon_shsub.py; SHA-256: 5a1f34a70ca2e45dc5c2cbed43c2b6f20bd2bc2fa0f14a313d4e05b0684112ad
// Architecture extension: slothy-related/neon_ssra.py; SHA-256: d90c619b00749fd20e080b2cb5286035c76f31467bbfff21f753bca5b6e11483
// Solver: OR-Tools 9.14.6206; execution host: hydra4.
// Effective configuration: {"allocation_stage": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "allow_renaming": false, "allow_reordering": true, "allow_spills": false, "allow_useless_instructions": true, "architecture_input_binding": "static", "callee_saved_gpr_pool": ["x19", "x20"], "callee_saved_vector_pool": ["v10", "v11", "v12", "v13", "v14", "v15", "v8", "v9"], "fixed_vector_regs": ["v28", "v29", "v30", "v31"], "functional_only": false, "hints": {"order_hint_orig_order": true, "rename_hint_orig_rename": true}, "inputs_are_outputs": false, "memory_output_contract": {"kind": "explicit per-word reads/writes annotations", "meaning": "Metadata-only memory state; no allocated CPU registers or spills", "outputs": ["hint_ntt_x5_0", "hint_ntt_x5_1024", "hint_ntt_x5_1040", "hint_ntt_x5_128", "hint_ntt_x5_144", "hint_ntt_x5_16", "hint_ntt_x5_2048", "hint_ntt_x5_2064", "hint_ntt_x5_256", "hint_ntt_x5_272", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x5_512", "hint_ntt_x5_528", "hint_ntt_x5_64", "hint_ntt_x5_80", "hint_ntt_x8_0", "hint_ntt_x8_1024", "hint_ntt_x8_1040", "hint_ntt_x8_128", "hint_ntt_x8_144", "hint_ntt_x8_16", "hint_ntt_x8_2048", "hint_ntt_x8_2064", "hint_ntt_x8_256", "hint_ntt_x8_272", "hint_ntt_x8_32", "hint_ntt_x8_48", "hint_ntt_x8_512", "hint_ntt_x8_528", "hint_ntt_x8_64", "hint_ntt_x8_80"]}, "mode": "window", "outputs": ["hint_ntt_x5_0", "hint_ntt_x5_1024", "hint_ntt_x5_1040", "hint_ntt_x5_128", "hint_ntt_x5_144", "hint_ntt_x5_16", "hint_ntt_x5_2048", "hint_ntt_x5_2064", "hint_ntt_x5_256", "hint_ntt_x5_272", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x5_512", "hint_ntt_x5_528", "hint_ntt_x5_64", "hint_ntt_x5_80", "hint_ntt_x8_0", "hint_ntt_x8_1024", "hint_ntt_x8_1040", "hint_ntt_x8_128", "hint_ntt_x8_144", "hint_ntt_x8_16", "hint_ntt_x8_2048", "hint_ntt_x8_2064", "hint_ntt_x8_256", "hint_ntt_x8_272", "hint_ntt_x8_32", "hint_ntt_x8_48", "hint_ntt_x8_512", "hint_ntt_x8_528", "hint_ntt_x8_64", "hint_ntt_x8_80", "v28", "v29", "v30", "v31", "x0", "x1", "x10", "x13", "x14", "x15", "x16", "x2", "x3", "x4", "x5", "x7", "x8", "x9"], "pass_scopes": {"allocation": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}, {"begin": "slothy_zone2_begin", "end": "slothy_zone2_end"}, {"begin": "slothy_zone3_begin", "end": "slothy_zone3_end"}, {"begin": "slothy_zone4_begin", "end": "slothy_zone4_end"}, {"begin": "slothy_zone5_begin", "end": "slothy_zone5_end"}, {"begin": "slothy_zone6_begin", "end": "slothy_zone6_end"}, {"begin": "slothy_zone7_begin", "end": "slothy_zone7_end"}, {"begin": "slothy_zone8_begin", "end": "slothy_zone8_end"}, {"begin": "slothy_zone9_begin", "end": "slothy_zone9_end"}, {"begin": "slothy_zone10_begin", "end": "slothy_zone10_end"}, {"begin": "slothy_zone11_begin", "end": "slothy_zone11_end"}, {"begin": "slothy_zone12_begin", "end": "slothy_zone12_end"}, {"begin": "slothy_zone13_begin", "end": "slothy_zone13_end"}, {"begin": "slothy_zone14_begin", "end": "slothy_zone14_end"}, {"begin": "slothy_zone15_begin", "end": "slothy_zone15_end"}, {"begin": "slothy_zone16_begin", "end": "slothy_zone16_end"}]}, "scheduling": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}, {"begin": "slothy_zone2_begin", "end": "slothy_zone2_end"}, {"begin": "slothy_zone3_begin", "end": "slothy_zone3_end"}, {"begin": "slothy_zone4_begin", "end": "slothy_zone4_end"}, {"begin": "slothy_zone5_begin", "end": "slothy_zone5_end"}, {"begin": "slothy_zone6_begin", "end": "slothy_zone6_end"}, {"begin": "slothy_zone7_begin", "end": "slothy_zone7_end"}, {"begin": "slothy_zone8_begin", "end": "slothy_zone8_end"}, {"begin": "slothy_zone9_begin", "end": "slothy_zone9_end"}, {"begin": "slothy_zone10_begin", "end": "slothy_zone10_end"}, {"begin": "slothy_zone11_begin", "end": "slothy_zone11_end"}, {"begin": "slothy_zone12_begin", "end": "slothy_zone12_end"}, {"begin": "slothy_zone13_begin", "end": "slothy_zone13_end"}, {"begin": "slothy_zone14_begin", "end": "slothy_zone14_end"}, {"begin": "slothy_zone15_begin", "end": "slothy_zone15_end"}, {"begin": "slothy_zone16_begin", "end": "slothy_zone16_end"}]}}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "region_boundary_contract": "Explicit shared register state is reserved and declared live in every region", "region_jobs": 6, "region_live_gprs": ["x10", "x13", "x14", "x15", "x16", "x3", "x4", "x5", "x7", "x8", "x9"], "region_stages": [{"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone1_begin", "slothy_zone1_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone2_begin", "slothy_zone2_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone3_begin", "slothy_zone3_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone4_begin", "slothy_zone4_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone5_begin", "slothy_zone5_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone6_begin", "slothy_zone6_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone7_begin", "slothy_zone7_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone8_begin", "slothy_zone8_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone9_begin", "slothy_zone9_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone10_begin", "slothy_zone10_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone11_begin", "slothy_zone11_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone12_begin", "slothy_zone12_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone13_begin", "slothy_zone13_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone14_begin", "slothy_zone14_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone15_begin", "slothy_zone15_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone16_begin", "slothy_zone16_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}], "region_vector_outputs": ["v28", "v29", "v30", "v31"], "regions": [["slothy_zone0_begin", "slothy_zone0_end"], ["slothy_zone1_begin", "slothy_zone1_end"], ["slothy_zone2_begin", "slothy_zone2_end"], ["slothy_zone3_begin", "slothy_zone3_end"], ["slothy_zone4_begin", "slothy_zone4_end"], ["slothy_zone5_begin", "slothy_zone5_end"], ["slothy_zone6_begin", "slothy_zone6_end"], ["slothy_zone7_begin", "slothy_zone7_end"], ["slothy_zone8_begin", "slothy_zone8_end"], ["slothy_zone9_begin", "slothy_zone9_end"], ["slothy_zone10_begin", "slothy_zone10_end"], ["slothy_zone11_begin", "slothy_zone11_end"], ["slothy_zone12_begin", "slothy_zone12_end"], ["slothy_zone13_begin", "slothy_zone13_end"], ["slothy_zone14_begin", "slothy_zone14_end"], ["slothy_zone15_begin", "slothy_zone15_end"], ["slothy_zone16_begin", "slothy_zone16_end"]], "reserved_regs": ["flags", "hint_ntt_x5_0", "hint_ntt_x5_1024", "hint_ntt_x5_1040", "hint_ntt_x5_128", "hint_ntt_x5_144", "hint_ntt_x5_16", "hint_ntt_x5_2048", "hint_ntt_x5_2064", "hint_ntt_x5_256", "hint_ntt_x5_272", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x5_512", "hint_ntt_x5_528", "hint_ntt_x5_64", "hint_ntt_x5_80", "hint_ntt_x8_0", "hint_ntt_x8_1024", "hint_ntt_x8_1040", "hint_ntt_x8_128", "hint_ntt_x8_144", "hint_ntt_x8_16", "hint_ntt_x8_2048", "hint_ntt_x8_2064", "hint_ntt_x8_256", "hint_ntt_x8_272", "hint_ntt_x8_32", "hint_ntt_x8_48", "hint_ntt_x8_512", "hint_ntt_x8_528", "hint_ntt_x8_64", "hint_ntt_x8_80", "sp", "t0", "t00", "t01", "t02", "t03", "t04", "t05", "t06", "t07", "t0_0", "t0_1", "t0_10", "t0_11", "t0_12", "t0_13", "t0_14", "t0_15", "t0_2", "t0_3", "t0_4", "t0_5", "t0_6", "t0_7", "t0_8", "t0_9", "t1", "t10", "t10_0", "t10_1", "t10_10", "t10_11", "t10_12", "t10_13", "t10_14", "t10_15", "t10_2", "t10_3", "t10_4", "t10_5", "t10_6", "t10_7", "t10_8", "t10_9", "t11", "t11_0", "t11_1", "t11_10", "t11_11", "t11_12", "t11_13", "t11_14", "t11_15", "t11_2", "t11_3", "t11_4", "t11_5", "t11_6", "t11_7", "t11_8", "t11_9", "t12", "t12_0", "t12_1", "t12_10", "t12_11", "t12_12", "t12_13", "t12_14", "t12_15", "t12_2", "t12_3", "t12_4", "t12_5", "t12_6", "t12_7", "t12_8", "t12_9", "t13", "t13_0", "t13_1", "t13_10", "t13_11", "t13_12", "t13_13", "t13_14", "t13_15", "t13_2", "t13_3", "t13_4", "t13_5", "t13_6", "t13_7", "t13_8", "t13_9", "t14", "t14_0", "t14_1", "t14_10", "t14_11", "t14_12", "t14_13", "t14_14", "t14_15", "t14_2", "t14_3", "t14_4", "t14_5", "t14_6", "t14_7", "t14_8", "t14_9", "t15", "t15_0", "t15_1", "t15_10", "t15_11", "t15_12", "t15_13", "t15_14", "t15_15", "t15_2", "t15_3", "t15_4", "t15_5", "t15_6", "t15_7", "t15_8", "t15_9", "t16", "t17", "t18", "t19", "t1_0", "t1_1", "t1_10", "t1_11", "t1_12", "t1_13", "t1_14", "t1_15", "t1_2", "t1_3", "t1_4", "t1_5", "t1_6", "t1_7", "t1_8", "t1_9", "t2", "t20", "t21", "t22", "t23", "t24", "t25", "t26", "t27", "t28", "t29", "t2_0", "t2_1", "t2_10", "t2_11", "t2_12", "t2_13", "t2_14", "t2_15", "t2_2", "t2_3", "t2_4", "t2_5", "t2_6", "t2_7", "t2_8", "t2_9", "t3", "t30", "t31", "t32", "t33", "t34", "t35", "t36", "t37", "t38", "t39", "t3_0", "t3_1", "t3_10", "t3_11", "t3_12", "t3_13", "t3_14", "t3_15", "t3_2", "t3_3", "t3_4", "t3_5", "t3_6", "t3_7", "t3_8", "t3_9", "t4", "t40", "t41", "t42", "t43", "t44", "t45", "t46", "t47", "t48", "t49", "t4_0", "t4_1", "t4_10", "t4_11", "t4_12", "t4_13", "t4_14", "t4_15", "t4_2", "t4_3", "t4_4", "t4_5", "t4_6", "t4_7", "t4_8", "t4_9", "t5", "t50", "t51", "t52", "t53", "t54", "t55", "t56", "t57", "t58", "t59", "t5_0", "t5_1", "t5_10", "t5_11", "t5_12", "t5_13", "t5_14", "t5_15", "t5_2", "t5_3", "t5_4", "t5_5", "t5_6", "t5_7", "t5_8", "t5_9", "t6", "t60", "t61", "t62", "t63", "t64", "t65", "t66", "t67", "t68", "t69", "t6_0", "t6_1", "t6_10", "t6_11", "t6_12", "t6_13", "t6_14", "t6_15", "t6_2", "t6_3", "t6_4", "t6_5", "t6_6", "t6_7", "t6_8", "t6_9", "t7", "t70", "t71", "t72", "t73", "t74", "t75", "t76", "t77", "t78", "t79", "t7_0", "t7_1", "t7_10", "t7_11", "t7_12", "t7_13", "t7_14", "t7_15", "t7_2", "t7_3", "t7_4", "t7_5", "t7_6", "t7_7", "t7_8", "t7_9", "t8", "t80", "t81", "t82", "t83", "t84", "t85", "t86", "t87", "t88", "t89", "t8_0", "t8_1", "t8_10", "t8_11", "t8_12", "t8_13", "t8_14", "t8_15", "t8_2", "t8_3", "t8_4", "t8_5", "t8_6", "t8_7", "t8_8", "t8_9", "t9", "t90", "t91", "t92", "t93", "t94", "t95", "t96", "t97", "t98", "t99", "t9_0", "t9_1", "t9_10", "t9_11", "t9_12", "t9_13", "t9_14", "t9_15", "t9_2", "t9_3", "t9_4", "t9_5", "t9_6", "t9_7", "t9_8", "t9_9", "v28", "v29", "v30", "v31", "x0", "x1", "x10", "x13", "x14", "x15", "x16", "x18", "x2", "x21", "x22", "x23", "x24", "x25", "x26", "x27", "x28", "x29", "x3", "x30", "x4", "x5", "x7", "x8", "x9"], "seed": 42, "selfcheck": true, "selftest": false, "software_pipelining": false, "source_metadata": {"id": "mull_16384bits__8", "note": "The NTT residue and a certified FFT interval give each signed coefficient.", "parent": "mull_16384bits__5", "tags": "ntt, fft, exact-lift, neon"}, "stalls_first_attempt": 32, "timeout_seconds_per_solver_call": 9.0, "variable_size": true, "vector_abi_preservation": "D8-D15 low 64 bits saved outside computation; upper halves are caller-saved under AAPCS64", "window_stage": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}, "workers": 3}
// Selfcheck passed. Callable correctness and speed are recorded in README.md.
// @id: mull_16384bits__8
// @tags: ntt, fft, exact-lift, neon
// @parent: mull_16384bits__5
// @note: The NTT residue and a certified FFT interval give each signed coefficient.
// @wide-recipe: wide-ntt fft-lift u2 parallel-fp twist four-cols pair-carry fuse-bias fuse-untwist vec-save
// @region-live-gprs: x3, x4, x5, x7, x8, x9, x10, x13, x14, x15, x16
// @region-live-vectors: v28, v29, v30, v31
// @wide-ntt-neon-pool: d8-d15
// 512 centered base-2^32 digits, 1024 points.
// Modulus 67104769; primitive root 12485859; spectrum bound 176146948.
// FFT coefficient error < 30408706; quotient error < 464873/1000000.

.text
.p2align 6
.global mul16384
.type mul16384, %function
mul16384:
    str x30, [sp, #-16]!
    stp x19, x20, [sp, #-16]!
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
    mrs x19, fpcr
    mrs x20, fpsr
    msr fpcr, xzr
    isb
    sub sp, sp, #6, lsl #12
    add x3, sp, #0
    add x4, x3, #1, lsl #12
    add x13, x3, #2, lsl #12
    add x14, x3, #4, lsl #12
    mov x5, x1
    mov x6, x3
    bl .Lwntt_recenter
    neg x15, x8
    mov x5, x2
    mov x6, x4
    bl .Lwntt_recenter
    neg x16, x8
    bl .Lwntt_fp_twist
    bl .Lwntt_fp_forward_512
    bl .Lwntt_fp_forward_128
    bl .Lwntt_fp_forward_32
    bl .Lwntt_fp_forward_8
    add x13, x13, #1, lsl #12
    add x14, x14, #1, lsl #12
    bl .Lwntt_fp_forward_512
    bl .Lwntt_fp_forward_128
    bl .Lwntt_fp_forward_32
    bl .Lwntt_fp_forward_8
    sub x13, x13, #1, lsl #12
    sub x14, x14, #1, lsl #12
    bl .Lwntt_fp_spectral
    bl .Lwntt_fp_inverse_8
    bl .Lwntt_fp_inverse_32
    bl .Lwntt_fp_inverse_128
    bl .Lwntt_fp_inverse_512
    adr x7, .Lwntt_constants
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    bl .Lwntt_ntt_first
    bl .Lwntt_ntt_forward_512
    bl .Lwntt_ntt_forward_256
    bl .Lwntt_ntt_forward_128
    bl .Lwntt_ntt_forward_64
    bl .Lwntt_ntt_forward_32
    bl .Lwntt_ntt_forward_16
    bl .Lwntt_ntt_forward_8
    mov x5, x3
    mov x8, x4
    adr x7, .Lwntt_bottom
    mov x9, #4096
    bl .Lwntt_spectral
    bl .Lwntt_ntt_inverse_8
    bl .Lwntt_ntt_inverse_16
    bl .Lwntt_ntt_inverse_32
    bl .Lwntt_ntt_inverse_64
    bl .Lwntt_ntt_inverse_128
    bl .Lwntt_ntt_inverse_256
    bl .Lwntt_ntt_inverse_512
    bl .Lwntt_ntt_inverse_1024
    bl .Lwntt_lift
    b .Lwntt_return
.Lwntt_recenter:
    mov x7, #0x8000000080000000
    mov x9, #256
    cmn xzr, xzr
.Lwntt_recenter_loop:
    ldr x8, [x5], #8
    adcs x8, x8, x7
    eor x8, x8, x7
    str x8, [x6], #8
    sub x9, x9, #1
    cbnz x9, .Lwntt_recenter_loop
    cset x8, cs
    ret
.Lwntt_fp_twist:
    mov x5, x3
    mov x6, x4
    mov x11, x13
    mov x12, x14
    mov x9, #512
    adr x7, .Lwntt_twist_weights
.Lwntt_fp_twist_loop:
    ldr d0, [x5], #8
    ldr d1, [x6], #8
    ldp q24, q25, [x7], #32
    sxtl v0.2d, v0.2s
    sxtl v1.2d, v1.2s
    scvtf v0.2d, v0.2d
    scvtf v1.2d, v1.2d
    fmul v2.2d, v0.2d, v24.2d
    fmul v3.2d, v0.2d, v25.2d
    fmul v4.2d, v1.2d, v24.2d
    fmul v5.2d, v1.2d, v25.2d
    str q4, [x11, #4096]
    str q5, [x12, #4096]
    str q2, [x11], #16
    str q3, [x12], #16
    subs x9, x9, #2
    b.ne .Lwntt_fp_twist_loop
    ret
.Lwntt_fp_forward_512:
    mov x5, x13
    mov x6, x14
    mov x9, #1
.Lwntt_fp_forward_512_group:
    adr x7, .Lwntt_fp_weights_512
    mov x10, #1024
.Lwntt_fp_forward_512_loop:
    ldr q0, [x5]
    ldr q1, [x6]
    ldr q2, [x5, #1024]
    ldr q3, [x6, #1024]
    ldr q4, [x5, #2048]
    ldr q5, [x6, #2048]
    ldr q6, [x5, #3072]
    ldr q7, [x6, #3072]
    fadd v16.2d, v0.2d, v4.2d
    fadd v17.2d, v1.2d, v5.2d
    fadd v18.2d, v2.2d, v6.2d
    fadd v19.2d, v3.2d, v7.2d
    fsub v20.2d, v0.2d, v4.2d
    fsub v21.2d, v1.2d, v5.2d
    fsub v22.2d, v2.2d, v6.2d
    fsub v23.2d, v3.2d, v7.2d
    fadd v0.2d, v16.2d, v18.2d
    fadd v1.2d, v17.2d, v19.2d
    fsub v2.2d, v16.2d, v18.2d
    fsub v3.2d, v17.2d, v19.2d
    fadd v4.2d, v20.2d, v23.2d
    fsub v5.2d, v21.2d, v22.2d
    fsub v6.2d, v20.2d, v23.2d
    fadd v7.2d, v21.2d, v22.2d
    str q0, [x5]
    str q1, [x6]
    ldp q10, q11, [x7, #32]
    ldp q12, q13, [x7]
    ldp q14, q15, [x7, #64]
    fmul v24.2d, v2.2d, v10.2d
    fmul v25.2d, v3.2d, v10.2d
    fmul v26.2d, v4.2d, v12.2d
    fmul v27.2d, v5.2d, v12.2d
    fmul v30.2d, v6.2d, v14.2d
    fmul v31.2d, v7.2d, v14.2d
    fmla v24.2d, v3.2d, v11.2d
    fmls v25.2d, v2.2d, v11.2d
    fmla v26.2d, v5.2d, v13.2d
    fmls v27.2d, v4.2d, v13.2d
    fmla v30.2d, v7.2d, v15.2d
    fmls v31.2d, v6.2d, v15.2d
    str q24, [x5, #1024]
    str q25, [x6, #1024]
    str q26, [x5, #2048]
    str q27, [x6, #2048]
    str q30, [x5, #3072]
    str q31, [x6, #3072]
    add x5, x5, #16
    add x6, x6, #16
    add x7, x7, #96
    subs x10, x10, #16
    b.ne .Lwntt_fp_forward_512_loop
    add x5, x5, #3072
    add x6, x6, #3072
    subs x9, x9, #1
    b.ne .Lwntt_fp_forward_512_group
    ret
.Lwntt_fp_forward_128:
    mov x5, x13
    mov x6, x14
    mov x9, #4
.Lwntt_fp_forward_128_group:
    adr x7, .Lwntt_fp_weights_128
    mov x10, #256
.Lwntt_fp_forward_128_loop:
    ldr q0, [x5]
    ldr q1, [x6]
    ldr q2, [x5, #256]
    ldr q3, [x6, #256]
    ldr q4, [x5, #512]
    ldr q5, [x6, #512]
    ldr q6, [x5, #768]
    ldr q7, [x6, #768]
    fadd v16.2d, v0.2d, v4.2d
    fadd v17.2d, v1.2d, v5.2d
    fadd v18.2d, v2.2d, v6.2d
    fadd v19.2d, v3.2d, v7.2d
    fsub v20.2d, v0.2d, v4.2d
    fsub v21.2d, v1.2d, v5.2d
    fsub v22.2d, v2.2d, v6.2d
    fsub v23.2d, v3.2d, v7.2d
    fadd v0.2d, v16.2d, v18.2d
    fadd v1.2d, v17.2d, v19.2d
    fsub v2.2d, v16.2d, v18.2d
    fsub v3.2d, v17.2d, v19.2d
    fadd v4.2d, v20.2d, v23.2d
    fsub v5.2d, v21.2d, v22.2d
    fsub v6.2d, v20.2d, v23.2d
    fadd v7.2d, v21.2d, v22.2d
    str q0, [x5]
    str q1, [x6]
    ldp q10, q11, [x7, #32]
    ldp q12, q13, [x7]
    ldp q14, q15, [x7, #64]
    fmul v24.2d, v2.2d, v10.2d
    fmul v25.2d, v3.2d, v10.2d
    fmul v26.2d, v4.2d, v12.2d
    fmul v27.2d, v5.2d, v12.2d
    fmul v30.2d, v6.2d, v14.2d
    fmul v31.2d, v7.2d, v14.2d
    fmla v24.2d, v3.2d, v11.2d
    fmls v25.2d, v2.2d, v11.2d
    fmla v26.2d, v5.2d, v13.2d
    fmls v27.2d, v4.2d, v13.2d
    fmla v30.2d, v7.2d, v15.2d
    fmls v31.2d, v6.2d, v15.2d
    str q24, [x5, #256]
    str q25, [x6, #256]
    str q26, [x5, #512]
    str q27, [x6, #512]
    str q30, [x5, #768]
    str q31, [x6, #768]
    add x5, x5, #16
    add x6, x6, #16
    add x7, x7, #96
    subs x10, x10, #16
    b.ne .Lwntt_fp_forward_128_loop
    add x5, x5, #768
    add x6, x6, #768
    subs x9, x9, #1
    b.ne .Lwntt_fp_forward_128_group
    ret
.Lwntt_fp_forward_32:
    mov x5, x13
    mov x6, x14
    mov x9, #16
.Lwntt_fp_forward_32_group:
    adr x7, .Lwntt_fp_weights_32
    mov x10, #64
.Lwntt_fp_forward_32_loop:
    ldr q0, [x5]
    ldr q1, [x6]
    ldr q2, [x5, #64]
    ldr q3, [x6, #64]
    ldr q4, [x5, #128]
    ldr q5, [x6, #128]
    ldr q6, [x5, #192]
    ldr q7, [x6, #192]
    fadd v16.2d, v0.2d, v4.2d
    fadd v17.2d, v1.2d, v5.2d
    fadd v18.2d, v2.2d, v6.2d
    fadd v19.2d, v3.2d, v7.2d
    fsub v20.2d, v0.2d, v4.2d
    fsub v21.2d, v1.2d, v5.2d
    fsub v22.2d, v2.2d, v6.2d
    fsub v23.2d, v3.2d, v7.2d
    fadd v0.2d, v16.2d, v18.2d
    fadd v1.2d, v17.2d, v19.2d
    fsub v2.2d, v16.2d, v18.2d
    fsub v3.2d, v17.2d, v19.2d
    fadd v4.2d, v20.2d, v23.2d
    fsub v5.2d, v21.2d, v22.2d
    fsub v6.2d, v20.2d, v23.2d
    fadd v7.2d, v21.2d, v22.2d
    str q0, [x5]
    str q1, [x6]
    ldp q10, q11, [x7, #32]
    ldp q12, q13, [x7]
    ldp q14, q15, [x7, #64]
    fmul v24.2d, v2.2d, v10.2d
    fmul v25.2d, v3.2d, v10.2d
    fmul v26.2d, v4.2d, v12.2d
    fmul v27.2d, v5.2d, v12.2d
    fmul v30.2d, v6.2d, v14.2d
    fmul v31.2d, v7.2d, v14.2d
    fmla v24.2d, v3.2d, v11.2d
    fmls v25.2d, v2.2d, v11.2d
    fmla v26.2d, v5.2d, v13.2d
    fmls v27.2d, v4.2d, v13.2d
    fmla v30.2d, v7.2d, v15.2d
    fmls v31.2d, v6.2d, v15.2d
    str q24, [x5, #64]
    str q25, [x6, #64]
    str q26, [x5, #128]
    str q27, [x6, #128]
    str q30, [x5, #192]
    str q31, [x6, #192]
    add x5, x5, #16
    add x6, x6, #16
    add x7, x7, #96
    subs x10, x10, #16
    b.ne .Lwntt_fp_forward_32_loop
    add x5, x5, #192
    add x6, x6, #192
    subs x9, x9, #1
    b.ne .Lwntt_fp_forward_32_group
    ret
.Lwntt_fp_forward_8:
    mov x5, x13
    mov x6, x14
    mov x9, #64
.Lwntt_fp_forward_8_group:
    adr x7, .Lwntt_fp_weights_8
    mov x10, #16
.Lwntt_fp_forward_8_loop:
    ldr q0, [x5]
    ldr q1, [x6]
    ldr q2, [x5, #16]
    ldr q3, [x6, #16]
    ldr q4, [x5, #32]
    ldr q5, [x6, #32]
    ldr q6, [x5, #48]
    ldr q7, [x6, #48]
    fadd v16.2d, v0.2d, v4.2d
    fadd v17.2d, v1.2d, v5.2d
    fadd v18.2d, v2.2d, v6.2d
    fadd v19.2d, v3.2d, v7.2d
    fsub v20.2d, v0.2d, v4.2d
    fsub v21.2d, v1.2d, v5.2d
    fsub v22.2d, v2.2d, v6.2d
    fsub v23.2d, v3.2d, v7.2d
    fadd v0.2d, v16.2d, v18.2d
    fadd v1.2d, v17.2d, v19.2d
    fsub v2.2d, v16.2d, v18.2d
    fsub v3.2d, v17.2d, v19.2d
    fadd v4.2d, v20.2d, v23.2d
    fsub v5.2d, v21.2d, v22.2d
    fsub v6.2d, v20.2d, v23.2d
    fadd v7.2d, v21.2d, v22.2d
    str q0, [x5]
    str q1, [x6]
    ldp q10, q11, [x7, #32]
    ldp q12, q13, [x7]
    ldp q14, q15, [x7, #64]
    fmul v24.2d, v2.2d, v10.2d
    fmul v25.2d, v3.2d, v10.2d
    fmul v26.2d, v4.2d, v12.2d
    fmul v27.2d, v5.2d, v12.2d
    fmul v30.2d, v6.2d, v14.2d
    fmul v31.2d, v7.2d, v14.2d
    fmla v24.2d, v3.2d, v11.2d
    fmls v25.2d, v2.2d, v11.2d
    fmla v26.2d, v5.2d, v13.2d
    fmls v27.2d, v4.2d, v13.2d
    fmla v30.2d, v7.2d, v15.2d
    fmls v31.2d, v6.2d, v15.2d
    str q24, [x5, #16]
    str q25, [x6, #16]
    str q26, [x5, #32]
    str q27, [x6, #32]
    str q30, [x5, #48]
    str q31, [x6, #48]
    add x5, x5, #16
    add x6, x6, #16
    add x7, x7, #96
    subs x10, x10, #16
    b.ne .Lwntt_fp_forward_8_loop
    add x5, x5, #48
    add x6, x6, #48
    subs x9, x9, #1
    b.ne .Lwntt_fp_forward_8_group
    ret
.Lwntt_fp_spectral:
    mov x5, x13
    mov x6, x14
    add x11, x13, #1, lsl #12
    add x12, x14, #1, lsl #12
    mov x9, #128
.Lwntt_fp_spectral_loop:
    ld2 {v0.2d, v1.2d}, [x5]
    ld2 {v2.2d, v3.2d}, [x6]
    ld2 {v8.2d, v9.2d}, [x11], #32
    ld2 {v10.2d, v11.2d}, [x12], #32
    fadd v16.2d, v0.2d, v1.2d
    fadd v17.2d, v2.2d, v3.2d
    fsub v1.2d, v0.2d, v1.2d
    fsub v3.2d, v2.2d, v3.2d
    mov v0.16b, v16.16b
    mov v2.16b, v17.16b
    fadd v16.2d, v8.2d, v9.2d
    fadd v17.2d, v10.2d, v11.2d
    fsub v9.2d, v8.2d, v9.2d
    fsub v11.2d, v10.2d, v11.2d
    mov v8.16b, v16.16b
    mov v10.16b, v17.16b
    fmul v26.2d, v0.2d, v8.2d
    fmul v27.2d, v2.2d, v8.2d
    fmls v26.2d, v2.2d, v10.2d
    fmla v27.2d, v0.2d, v10.2d
    mov v0.16b, v26.16b
    mov v2.16b, v27.16b
    fmul v26.2d, v1.2d, v9.2d
    fmul v27.2d, v3.2d, v9.2d
    fmls v26.2d, v3.2d, v11.2d
    fmla v27.2d, v1.2d, v11.2d
    mov v1.16b, v26.16b
    mov v3.16b, v27.16b
    fadd v16.2d, v0.2d, v1.2d
    fadd v17.2d, v2.2d, v3.2d
    fsub v1.2d, v0.2d, v1.2d
    fsub v3.2d, v2.2d, v3.2d
    mov v0.16b, v16.16b
    mov v2.16b, v17.16b
    st2 {v0.2d, v1.2d}, [x5], #32
    st2 {v2.2d, v3.2d}, [x6], #32
    subs x9, x9, #1
    b.ne .Lwntt_fp_spectral_loop
    ret
.Lwntt_fp_inverse_8:
    mov x5, x13
    mov x6, x14
    mov x9, #64
.Lwntt_fp_inverse_8_group:
    adr x7, .Lwntt_fp_weights_8
    mov x10, #16
.Lwntt_fp_inverse_8_loop:
    ldr q0, [x5]
    ldr q1, [x6]
    ldr q2, [x5, #16]
    ldr q3, [x6, #16]
    ldr q4, [x5, #32]
    ldr q5, [x6, #32]
    ldr q6, [x5, #48]
    ldr q7, [x6, #48]
    ldp q10, q11, [x7, #32]
    ldp q12, q13, [x7]
    ldp q14, q15, [x7, #64]
    fmul v24.2d, v2.2d, v10.2d
    fmul v25.2d, v3.2d, v10.2d
    fmul v26.2d, v4.2d, v12.2d
    fmul v27.2d, v5.2d, v12.2d
    fmul v30.2d, v6.2d, v14.2d
    fmul v31.2d, v7.2d, v14.2d
    fmls v24.2d, v3.2d, v11.2d
    fmla v25.2d, v2.2d, v11.2d
    fmls v26.2d, v5.2d, v13.2d
    fmla v27.2d, v4.2d, v13.2d
    fmls v30.2d, v7.2d, v15.2d
    fmla v31.2d, v6.2d, v15.2d
    fadd v16.2d, v0.2d, v24.2d
    fadd v17.2d, v1.2d, v25.2d
    fsub v18.2d, v0.2d, v24.2d
    fsub v19.2d, v1.2d, v25.2d
    fadd v20.2d, v26.2d, v30.2d
    fadd v21.2d, v27.2d, v31.2d
    fsub v22.2d, v26.2d, v30.2d
    fsub v23.2d, v27.2d, v31.2d
    fadd v0.2d, v16.2d, v20.2d
    fadd v1.2d, v17.2d, v21.2d
    fsub v24.2d, v18.2d, v23.2d
    fadd v25.2d, v19.2d, v22.2d
    fsub v26.2d, v16.2d, v20.2d
    fsub v27.2d, v17.2d, v21.2d
    fadd v30.2d, v18.2d, v23.2d
    fsub v31.2d, v19.2d, v22.2d
    str q0, [x5]
    str q1, [x6]
    str q24, [x5, #16]
    str q25, [x6, #16]
    str q26, [x5, #32]
    str q27, [x6, #32]
    str q30, [x5, #48]
    str q31, [x6, #48]
    add x5, x5, #16
    add x6, x6, #16
    add x7, x7, #96
    subs x10, x10, #16
    b.ne .Lwntt_fp_inverse_8_loop
    add x5, x5, #48
    add x6, x6, #48
    subs x9, x9, #1
    b.ne .Lwntt_fp_inverse_8_group
    ret
.Lwntt_fp_inverse_32:
    mov x5, x13
    mov x6, x14
    mov x9, #16
.Lwntt_fp_inverse_32_group:
    adr x7, .Lwntt_fp_weights_32
    mov x10, #64
.Lwntt_fp_inverse_32_loop:
    ldr q0, [x5]
    ldr q1, [x6]
    ldr q2, [x5, #64]
    ldr q3, [x6, #64]
    ldr q4, [x5, #128]
    ldr q5, [x6, #128]
    ldr q6, [x5, #192]
    ldr q7, [x6, #192]
    ldp q10, q11, [x7, #32]
    ldp q12, q13, [x7]
    ldp q14, q15, [x7, #64]
    fmul v24.2d, v2.2d, v10.2d
    fmul v25.2d, v3.2d, v10.2d
    fmul v26.2d, v4.2d, v12.2d
    fmul v27.2d, v5.2d, v12.2d
    fmul v30.2d, v6.2d, v14.2d
    fmul v31.2d, v7.2d, v14.2d
    fmls v24.2d, v3.2d, v11.2d
    fmla v25.2d, v2.2d, v11.2d
    fmls v26.2d, v5.2d, v13.2d
    fmla v27.2d, v4.2d, v13.2d
    fmls v30.2d, v7.2d, v15.2d
    fmla v31.2d, v6.2d, v15.2d
    fadd v16.2d, v0.2d, v24.2d
    fadd v17.2d, v1.2d, v25.2d
    fsub v18.2d, v0.2d, v24.2d
    fsub v19.2d, v1.2d, v25.2d
    fadd v20.2d, v26.2d, v30.2d
    fadd v21.2d, v27.2d, v31.2d
    fsub v22.2d, v26.2d, v30.2d
    fsub v23.2d, v27.2d, v31.2d
    fadd v0.2d, v16.2d, v20.2d
    fadd v1.2d, v17.2d, v21.2d
    fsub v24.2d, v18.2d, v23.2d
    fadd v25.2d, v19.2d, v22.2d
    fsub v26.2d, v16.2d, v20.2d
    fsub v27.2d, v17.2d, v21.2d
    fadd v30.2d, v18.2d, v23.2d
    fsub v31.2d, v19.2d, v22.2d
    str q0, [x5]
    str q1, [x6]
    str q24, [x5, #64]
    str q25, [x6, #64]
    str q26, [x5, #128]
    str q27, [x6, #128]
    str q30, [x5, #192]
    str q31, [x6, #192]
    add x5, x5, #16
    add x6, x6, #16
    add x7, x7, #96
    subs x10, x10, #16
    b.ne .Lwntt_fp_inverse_32_loop
    add x5, x5, #192
    add x6, x6, #192
    subs x9, x9, #1
    b.ne .Lwntt_fp_inverse_32_group
    ret
.Lwntt_fp_inverse_128:
    mov x5, x13
    mov x6, x14
    mov x9, #4
.Lwntt_fp_inverse_128_group:
    adr x7, .Lwntt_fp_weights_128
    mov x10, #256
.Lwntt_fp_inverse_128_loop:
    ldr q0, [x5]
    ldr q1, [x6]
    ldr q2, [x5, #256]
    ldr q3, [x6, #256]
    ldr q4, [x5, #512]
    ldr q5, [x6, #512]
    ldr q6, [x5, #768]
    ldr q7, [x6, #768]
    ldp q10, q11, [x7, #32]
    ldp q12, q13, [x7]
    ldp q14, q15, [x7, #64]
    fmul v24.2d, v2.2d, v10.2d
    fmul v25.2d, v3.2d, v10.2d
    fmul v26.2d, v4.2d, v12.2d
    fmul v27.2d, v5.2d, v12.2d
    fmul v30.2d, v6.2d, v14.2d
    fmul v31.2d, v7.2d, v14.2d
    fmls v24.2d, v3.2d, v11.2d
    fmla v25.2d, v2.2d, v11.2d
    fmls v26.2d, v5.2d, v13.2d
    fmla v27.2d, v4.2d, v13.2d
    fmls v30.2d, v7.2d, v15.2d
    fmla v31.2d, v6.2d, v15.2d
    fadd v16.2d, v0.2d, v24.2d
    fadd v17.2d, v1.2d, v25.2d
    fsub v18.2d, v0.2d, v24.2d
    fsub v19.2d, v1.2d, v25.2d
    fadd v20.2d, v26.2d, v30.2d
    fadd v21.2d, v27.2d, v31.2d
    fsub v22.2d, v26.2d, v30.2d
    fsub v23.2d, v27.2d, v31.2d
    fadd v0.2d, v16.2d, v20.2d
    fadd v1.2d, v17.2d, v21.2d
    fsub v24.2d, v18.2d, v23.2d
    fadd v25.2d, v19.2d, v22.2d
    fsub v26.2d, v16.2d, v20.2d
    fsub v27.2d, v17.2d, v21.2d
    fadd v30.2d, v18.2d, v23.2d
    fsub v31.2d, v19.2d, v22.2d
    str q0, [x5]
    str q1, [x6]
    str q24, [x5, #256]
    str q25, [x6, #256]
    str q26, [x5, #512]
    str q27, [x6, #512]
    str q30, [x5, #768]
    str q31, [x6, #768]
    add x5, x5, #16
    add x6, x6, #16
    add x7, x7, #96
    subs x10, x10, #16
    b.ne .Lwntt_fp_inverse_128_loop
    add x5, x5, #768
    add x6, x6, #768
    subs x9, x9, #1
    b.ne .Lwntt_fp_inverse_128_group
    ret
.Lwntt_fp_inverse_512:
    mov x5, x13
    mov x6, x14
    mov x9, #1
    adr x11, .Lwntt_twist_weights
.Lwntt_fp_inverse_512_group:
    adr x7, .Lwntt_fp_weights_512
    mov x10, #1024
.Lwntt_fp_inverse_512_loop:
    ldr q0, [x5]
    ldr q1, [x6]
    ldr q2, [x5, #1024]
    ldr q3, [x6, #1024]
    ldr q4, [x5, #2048]
    ldr q5, [x6, #2048]
    ldr q6, [x5, #3072]
    ldr q7, [x6, #3072]
    ldp q10, q11, [x7, #32]
    ldp q12, q13, [x7]
    ldp q14, q15, [x7, #64]
    fmul v24.2d, v2.2d, v10.2d
    fmul v25.2d, v3.2d, v10.2d
    fmul v26.2d, v4.2d, v12.2d
    fmul v27.2d, v5.2d, v12.2d
    fmul v30.2d, v6.2d, v14.2d
    fmul v31.2d, v7.2d, v14.2d
    fmls v24.2d, v3.2d, v11.2d
    fmla v25.2d, v2.2d, v11.2d
    fmls v26.2d, v5.2d, v13.2d
    fmla v27.2d, v4.2d, v13.2d
    fmls v30.2d, v7.2d, v15.2d
    fmla v31.2d, v6.2d, v15.2d
    fadd v16.2d, v0.2d, v24.2d
    fadd v17.2d, v1.2d, v25.2d
    fsub v18.2d, v0.2d, v24.2d
    fsub v19.2d, v1.2d, v25.2d
    fadd v20.2d, v26.2d, v30.2d
    fadd v21.2d, v27.2d, v31.2d
    fsub v22.2d, v26.2d, v30.2d
    fsub v23.2d, v27.2d, v31.2d
    fadd v0.2d, v16.2d, v20.2d
    fadd v1.2d, v17.2d, v21.2d
    fsub v24.2d, v18.2d, v23.2d
    fadd v25.2d, v19.2d, v22.2d
    fsub v26.2d, v16.2d, v20.2d
    fsub v27.2d, v17.2d, v21.2d
    fadd v30.2d, v18.2d, v23.2d
    fsub v31.2d, v19.2d, v22.2d
    ldr q10, [x11]
    ldr q11, [x11, #16]
    fmul v12.2d, v0.2d, v10.2d
    fmul v13.2d, v1.2d, v10.2d
    fmla v12.2d, v1.2d, v11.2d
    fmls v13.2d, v0.2d, v11.2d
    str q12, [x5]
    str q13, [x5, #4096]
    ldr q10, [x11, #2048]
    ldr q11, [x11, #2064]
    fmul v12.2d, v24.2d, v10.2d
    fmul v13.2d, v25.2d, v10.2d
    fmla v12.2d, v25.2d, v11.2d
    fmls v13.2d, v24.2d, v11.2d
    str q12, [x5, #1024]
    str q13, [x5, #5120]
    ldr q10, [x11, #4096]
    ldr q11, [x11, #4112]
    fmul v12.2d, v26.2d, v10.2d
    fmul v13.2d, v27.2d, v10.2d
    fmla v12.2d, v27.2d, v11.2d
    fmls v13.2d, v26.2d, v11.2d
    str q12, [x5, #2048]
    str q13, [x5, #6144]
    ldr q10, [x11, #6144]
    ldr q11, [x11, #6160]
    fmul v12.2d, v30.2d, v10.2d
    fmul v13.2d, v31.2d, v10.2d
    fmla v12.2d, v31.2d, v11.2d
    fmls v13.2d, v30.2d, v11.2d
    str q12, [x5, #3072]
    str q13, [x5, #7168]
    add x11, x11, #32
    add x5, x5, #16
    add x6, x6, #16
    add x7, x7, #96
    subs x10, x10, #16
    b.ne .Lwntt_fp_inverse_512_loop
    add x5, x5, #3072
    add x6, x6, #3072
    subs x9, x9, #1
    b.ne .Lwntt_fp_inverse_512_group
    ret
.Lwntt_ntt_first:
    mov x5, x3
    mov x8, x4
    mov x9, #2048
    adr x7, .Lwntt_ntt_forward_weights_1024
.Lwntt_ntt_first_loop:

    // Reduce the centered digits and specialize the zero-padded DIF input.
        slothy_zone0_begin:
                                              // Instructions:    34
                                              // Expected cycles: 8
                                              // Expected IPC:    4.25
                                              //
                                              // ----- cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|----
        ldr q17, [x5]                         // *............................. // @slothy:reads=["ntt_x5_0"]
        ldp q7, q6, [x7, #0]                  // *.............................
        srshr v9.4S, v17.4S, #26              // *.............................
        mls v17.4S, v9.4S, v28.4S             // *.............................
        sqrdmulh v14.4S, v17.4S, v6.4S        // .*............................
        str q17, [x5]                         // .*............................ // @slothy:writes=["ntt_x5_0"]
        mul v12.4S, v17.4S, v7.4S             // .*............................
        mls v12.4S, v14.4S, v28.4S            // .*............................
        str q12, [x5, #2048]                  // ..*........................... // @slothy:writes=["ntt_x5_2048"]
        ldr q12, [x8]                         // ..*........................... // @slothy:reads=["ntt_x8_0"]
        srshr v26.4S, v12.4S, #26             // ..*...........................
        mls v12.4S, v26.4S, v28.4S            // ..*...........................
        str q12, [x8]                         // ...*.......................... // @slothy:writes=["ntt_x8_0"]
        sqrdmulh v18.4S, v12.4S, v6.4S        // ...*..........................
        ldp q2, q6, [x7, #32]                 // ...*..........................
        mul v26.4S, v12.4S, v7.4S             // ...*..........................
        mls v26.4S, v18.4S, v28.4S            // ....*.........................
        str q26, [x8, #2048]                  // ....*......................... // @slothy:writes=["ntt_x8_2048"]
        ldr q26, [x5, #16]                    // ....*......................... // @slothy:reads=["ntt_x5_16"]
        srshr v18.4S, v26.4S, #26             // ....*.........................
        mls v26.4S, v18.4S, v28.4S            // .....*........................
        ldr q12, [x8, #16]                    // .....*........................ // @slothy:reads=["ntt_x8_16"]
        srshr v17.4S, v12.4S, #26             // .....*........................
        str q26, [x5, #16]                    // .....*........................ // @slothy:writes=["ntt_x5_16"]
        sqrdmulh v19.4S, v26.4S, v6.4S        // ......*.......................
        mul v9.4S, v26.4S, v2.4S              // ......*.......................
        mls v12.4S, v17.4S, v28.4S            // ......*.......................
        mls v9.4S, v19.4S, v28.4S             // ......*.......................
        str q12, [x8, #16]                    // .......*...................... // @slothy:writes=["ntt_x8_16"]
        mul v17.4S, v12.4S, v2.4S             // .......*......................
        str q9, [x5, #2064]                   // .......*...................... // @slothy:writes=["ntt_x5_2064"]
        sqrdmulh v27.4S, v12.4S, v6.4S        // .......*......................
        mls v17.4S, v27.4S, v28.4S            // ........*.....................
        str q17, [x8, #2064]                  // ........*..................... // @slothy:writes=["ntt_x8_2064"]

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ldp q7, q6, [x7, #0]                // *..............................
        // ldr q17, [x5]                       // *..............................
        // srshr v9.4S, v17.4S, #26            // *..............................
        // mls v17.4S, v9.4S, v28.4S           // *..............................
        // str q17, [x5]                       // .*.............................
        // mul v12.4S, v17.4S, v7.4S           // .*.............................
        // sqrdmulh v14.4S, v17.4S, v6.4S      // .*.............................
        // mls v12.4S, v14.4S, v28.4S          // .*.............................
        // str q12, [x5, #2048]                // ..*............................
        // ldr q12, [x8]                       // ..*............................
        // srshr v26.4S, v12.4S, #26           // ..*............................
        // mls v12.4S, v26.4S, v28.4S          // ..*............................
        // str q12, [x8]                       // ...*...........................
        // mul v26.4S, v12.4S, v7.4S           // ...*...........................
        // sqrdmulh v18.4S, v12.4S, v6.4S      // ...*...........................
        // mls v26.4S, v18.4S, v28.4S          // ....*..........................
        // str q26, [x8, #2048]                // ....*..........................
        // ldp q2, q6, [x7, #32]               // ...*...........................
        // ldr q26, [x5, #16]                  // ....*..........................
        // srshr v18.4S, v26.4S, #26           // ....*..........................
        // mls v26.4S, v18.4S, v28.4S          // .....*.........................
        // str q26, [x5, #16]                  // .....*.........................
        // mul v9.4S, v26.4S, v2.4S            // ......*........................
        // sqrdmulh v19.4S, v26.4S, v6.4S      // ......*........................
        // mls v9.4S, v19.4S, v28.4S           // ......*........................
        // str q9, [x5, #2064]                 // .......*.......................
        // ldr q12, [x8, #16]                  // .....*.........................
        // srshr v17.4S, v12.4S, #26           // .....*.........................
        // mls v12.4S, v17.4S, v28.4S          // ......*........................
        // str q12, [x8, #16]                  // .......*.......................
        // mul v17.4S, v12.4S, v2.4S           // .......*.......................
        // sqrdmulh v27.4S, v12.4S, v6.4S      // .......*.......................
        // mls v17.4S, v27.4S, v28.4S          // ........*......................
        // str q17, [x8, #2064]                // ........*......................

        slothy_zone0_end:
    add x5, x5, #32
    add x8, x8, #32
    add x7, x7, #64
    subs x9, x9, #32
    b.ne .Lwntt_ntt_first_loop
    ret
.Lwntt_ntt_forward_512:
    mov x5, x3
    mov x9, #2
    mov x8, x4
.Lwntt_ntt_forward_512_group:
    adr x7, .Lwntt_ntt_forward_weights_512
    mov x10, #1024
.Lwntt_ntt_forward_512_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone1_begin:
                                              // Instructions:    38
                                              // Expected cycles: 9
                                              // Expected IPC:    4.22
                                              //
                                              // ----- cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|----
        ldr q7, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q14, [x5, #1024]                  // *............................. // @slothy:reads=["ntt_x5_1024"]
        ldr q15, [x8]                         // *............................. // @slothy:reads=["ntt_x8_0"]
        ldr q25, [x8, #1024]                  // *............................. // @slothy:reads=["ntt_x8_1024"]
        ldp q12, q9, [x7, #0]                 // .*............................
        add v6.4S, v7.4S, v14.4S              // .*............................
        sub v4.4S, v7.4S, v14.4S              // .*............................
        add v26.4S, v15.4S, v25.4S            // .*............................
        mul v17.4S, v4.4S, v12.4S             // ..*...........................
        str q6, [x5]                          // ..*........................... // @slothy:writes=["ntt_x5_0"]
        sqrdmulh v4.4S, v4.4S, v9.4S          // ..*...........................
        mls v17.4S, v4.4S, v28.4S             // ..*...........................
        ldr q0, [x5, #1040]                   // ...*.......................... // @slothy:reads=["ntt_x5_1040"]
        str q26, [x8]                         // ...*.......................... // @slothy:writes=["ntt_x8_0"]
        ldp q3, q4, [x7, #32]                 // ...*..........................
        str q17, [x5, #1024]                  // ...*.......................... // @slothy:writes=["ntt_x5_1024"]
        sub v17.4S, v15.4S, v25.4S            // ....*.........................
        ldr q15, [x5, #16]                    // ....*......................... // @slothy:reads=["ntt_x5_16"]
        sqrdmulh v14.4S, v17.4S, v9.4S        // ....*.........................
        sub v2.4S, v15.4S, v0.4S              // ....*.........................
        add v8.4S, v15.4S, v0.4S              // .....*........................
        mul v12.4S, v17.4S, v12.4S            // .....*........................
        mls v12.4S, v14.4S, v28.4S            // .....*........................
        sqrdmulh v13.4S, v2.4S, v4.4S         // .....*........................
        str q8, [x5, #16]                     // ......*....................... // @slothy:writes=["ntt_x5_16"]
        ldr q16, [x8, #16]                    // ......*....................... // @slothy:reads=["ntt_x8_16"]
        str q12, [x8, #1024]                  // ......*....................... // @slothy:writes=["ntt_x8_1024"]
        mul v9.4S, v2.4S, v3.4S               // ......*.......................
        ldr q2, [x8, #1040]                   // .......*...................... // @slothy:reads=["ntt_x8_1040"]
        mls v9.4S, v13.4S, v28.4S             // .......*......................
        sub v0.4S, v16.4S, v2.4S              // .......*......................
        add v8.4S, v16.4S, v2.4S              // .......*......................
        sqrdmulh v16.4S, v0.4S, v4.4S         // ........*.....................
        str q9, [x5, #1040]                   // ........*..................... // @slothy:writes=["ntt_x5_1040"]
        str q8, [x8, #16]                     // ........*..................... // @slothy:writes=["ntt_x8_16"]
        mul v17.4S, v0.4S, v3.4S              // ........*.....................
        mls v17.4S, v16.4S, v28.4S            // .........*....................
        str q17, [x8, #1040]                  // .........*.................... // @slothy:writes=["ntt_x8_1040"]

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ldp q12, q9, [x7, #0]               // .*.............................
        // ldr q7, [x5]                        // *..............................
        // ldr q14, [x5, #1024]                // *..............................
        // add v6.4S, v7.4S, v14.4S            // .*.............................
        // sub v4.4S, v7.4S, v14.4S            // .*.............................
        // mul v17.4S, v4.4S, v12.4S           // ..*............................
        // sqrdmulh v4.4S, v4.4S, v9.4S        // ..*............................
        // mls v17.4S, v4.4S, v28.4S           // ..*............................
        // str q6, [x5]                        // ..*............................
        // str q17, [x5, #1024]                // ...*...........................
        // ldr q15, [x8]                       // *..............................
        // ldr q25, [x8, #1024]                // *..............................
        // add v26.4S, v15.4S, v25.4S          // .*.............................
        // sub v17.4S, v15.4S, v25.4S          // ....*..........................
        // mul v12.4S, v17.4S, v12.4S          // .....*.........................
        // sqrdmulh v14.4S, v17.4S, v9.4S      // ....*..........................
        // mls v12.4S, v14.4S, v28.4S          // .....*.........................
        // str q26, [x8]                       // ...*...........................
        // str q12, [x8, #1024]                // ......*........................
        // ldp q3, q4, [x7, #32]               // ...*...........................
        // ldr q15, [x5, #16]                  // ....*..........................
        // ldr q0, [x5, #1040]                 // ...*...........................
        // add v8.4S, v15.4S, v0.4S            // .....*.........................
        // sub v2.4S, v15.4S, v0.4S            // ....*..........................
        // mul v9.4S, v2.4S, v3.4S             // ......*........................
        // sqrdmulh v13.4S, v2.4S, v4.4S       // .....*.........................
        // mls v9.4S, v13.4S, v28.4S           // .......*.......................
        // str q8, [x5, #16]                   // ......*........................
        // str q9, [x5, #1040]                 // ........*......................
        // ldr q16, [x8, #16]                  // ......*........................
        // ldr q2, [x8, #1040]                 // .......*.......................
        // add v8.4S, v16.4S, v2.4S            // .......*.......................
        // sub v0.4S, v16.4S, v2.4S            // .......*.......................
        // mul v17.4S, v0.4S, v3.4S            // ........*......................
        // sqrdmulh v16.4S, v0.4S, v4.4S       // ........*......................
        // mls v17.4S, v16.4S, v28.4S          // .........*.....................
        // str q8, [x8, #16]                   // ........*......................
        // str q17, [x8, #1040]                // .........*.....................

        slothy_zone1_end:
    add x5, x5, #32
    add x8, x8, #32
    add x7, x7, #64
    subs x10, x10, #32
    b.ne .Lwntt_ntt_forward_512_loop
    add x5, x5, #1024
    add x8, x8, #1024
    subs x9, x9, #1
    b.ne .Lwntt_ntt_forward_512_group
    ret
.Lwntt_ntt_forward_256:
    mov x5, x3
    mov x9, #4
    mov x8, x4
.Lwntt_ntt_forward_256_group:
    adr x7, .Lwntt_ntt_forward_weights_256
    mov x10, #512
.Lwntt_ntt_forward_256_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone2_begin:
                                              // Instructions:    38
                                              // Expected cycles: 9
                                              // Expected IPC:    4.22
                                              //
                                              // ----- cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|----
        ldr q7, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q14, [x5, #512]                   // *............................. // @slothy:reads=["ntt_x5_512"]
        ldr q15, [x8]                         // *............................. // @slothy:reads=["ntt_x8_0"]
        ldr q25, [x8, #512]                   // *............................. // @slothy:reads=["ntt_x8_512"]
        ldp q12, q9, [x7, #0]                 // .*............................
        add v6.4S, v7.4S, v14.4S              // .*............................
        sub v4.4S, v7.4S, v14.4S              // .*............................
        add v26.4S, v15.4S, v25.4S            // .*............................
        mul v17.4S, v4.4S, v12.4S             // ..*...........................
        str q6, [x5]                          // ..*........................... // @slothy:writes=["ntt_x5_0"]
        sqrdmulh v4.4S, v4.4S, v9.4S          // ..*...........................
        mls v17.4S, v4.4S, v28.4S             // ..*...........................
        str q26, [x8]                         // ...*.......................... // @slothy:writes=["ntt_x8_0"]
        ldp q3, q4, [x7, #32]                 // ...*..........................
        ldr q0, [x5, #528]                    // ...*.......................... // @slothy:reads=["ntt_x5_528"]
        str q17, [x5, #512]                   // ...*.......................... // @slothy:writes=["ntt_x5_512"]
        sub v17.4S, v15.4S, v25.4S            // ....*.........................
        ldr q15, [x5, #16]                    // ....*......................... // @slothy:reads=["ntt_x5_16"]
        sqrdmulh v14.4S, v17.4S, v9.4S        // ....*.........................
        mul v12.4S, v17.4S, v12.4S            // ....*.........................
        add v8.4S, v15.4S, v0.4S              // .....*........................
        sub v2.4S, v15.4S, v0.4S              // .....*........................
        mls v12.4S, v14.4S, v28.4S            // .....*........................
        str q12, [x8, #512]                   // .....*........................ // @slothy:writes=["ntt_x8_512"]
        sqrdmulh v13.4S, v2.4S, v4.4S         // ......*.......................
        str q8, [x5, #16]                     // ......*....................... // @slothy:writes=["ntt_x5_16"]
        ldr q16, [x8, #16]                    // ......*....................... // @slothy:reads=["ntt_x8_16"]
        mul v9.4S, v2.4S, v3.4S               // ......*.......................
        ldr q2, [x8, #528]                    // .......*...................... // @slothy:reads=["ntt_x8_528"]
        mls v9.4S, v13.4S, v28.4S             // .......*......................
        sub v0.4S, v16.4S, v2.4S              // .......*......................
        add v8.4S, v16.4S, v2.4S              // .......*......................
        mul v17.4S, v0.4S, v3.4S              // ........*.....................
        str q9, [x5, #528]                    // ........*..................... // @slothy:writes=["ntt_x5_528"]
        sqrdmulh v16.4S, v0.4S, v4.4S         // ........*.....................
        str q8, [x8, #16]                     // ........*..................... // @slothy:writes=["ntt_x8_16"]
        mls v17.4S, v16.4S, v28.4S            // .........*....................
        str q17, [x8, #528]                   // .........*.................... // @slothy:writes=["ntt_x8_528"]

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ldp q12, q9, [x7, #0]               // .*.............................
        // ldr q7, [x5]                        // *..............................
        // ldr q14, [x5, #512]                 // *..............................
        // add v6.4S, v7.4S, v14.4S            // .*.............................
        // sub v4.4S, v7.4S, v14.4S            // .*.............................
        // mul v17.4S, v4.4S, v12.4S           // ..*............................
        // sqrdmulh v4.4S, v4.4S, v9.4S        // ..*............................
        // mls v17.4S, v4.4S, v28.4S           // ..*............................
        // str q6, [x5]                        // ..*............................
        // str q17, [x5, #512]                 // ...*...........................
        // ldr q15, [x8]                       // *..............................
        // ldr q25, [x8, #512]                 // *..............................
        // add v26.4S, v15.4S, v25.4S          // .*.............................
        // sub v17.4S, v15.4S, v25.4S          // ....*..........................
        // mul v12.4S, v17.4S, v12.4S          // ....*..........................
        // sqrdmulh v14.4S, v17.4S, v9.4S      // ....*..........................
        // mls v12.4S, v14.4S, v28.4S          // .....*.........................
        // str q26, [x8]                       // ...*...........................
        // str q12, [x8, #512]                 // .....*.........................
        // ldp q3, q4, [x7, #32]               // ...*...........................
        // ldr q15, [x5, #16]                  // ....*..........................
        // ldr q0, [x5, #528]                  // ...*...........................
        // add v8.4S, v15.4S, v0.4S            // .....*.........................
        // sub v2.4S, v15.4S, v0.4S            // .....*.........................
        // mul v9.4S, v2.4S, v3.4S             // ......*........................
        // sqrdmulh v13.4S, v2.4S, v4.4S       // ......*........................
        // mls v9.4S, v13.4S, v28.4S           // .......*.......................
        // str q8, [x5, #16]                   // ......*........................
        // str q9, [x5, #528]                  // ........*......................
        // ldr q16, [x8, #16]                  // ......*........................
        // ldr q2, [x8, #528]                  // .......*.......................
        // add v8.4S, v16.4S, v2.4S            // .......*.......................
        // sub v0.4S, v16.4S, v2.4S            // .......*.......................
        // mul v17.4S, v0.4S, v3.4S            // ........*......................
        // sqrdmulh v16.4S, v0.4S, v4.4S       // ........*......................
        // mls v17.4S, v16.4S, v28.4S          // .........*.....................
        // str q8, [x8, #16]                   // ........*......................
        // str q17, [x8, #528]                 // .........*.....................

        slothy_zone2_end:
    add x5, x5, #32
    add x8, x8, #32
    add x7, x7, #64
    subs x10, x10, #32
    b.ne .Lwntt_ntt_forward_256_loop
    add x5, x5, #512
    add x8, x8, #512
    subs x9, x9, #1
    b.ne .Lwntt_ntt_forward_256_group
    ret
.Lwntt_ntt_forward_128:
    mov x5, x3
    mov x9, #8
    mov x8, x4
.Lwntt_ntt_forward_128_group:
    adr x7, .Lwntt_ntt_forward_weights_128
    mov x10, #256
.Lwntt_ntt_forward_128_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone3_begin:
                                               // Instructions:    46
                                               // Expected cycles: 11
                                               // Expected IPC:    4.18
                                               //
                                               // ----- cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|----
        ldr q25, [x5, #256]                    // *............................. // @slothy:reads=["ntt_x5_256"]
        ldr q12, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q27, [x8, #256]                    // *............................. // @slothy:reads=["ntt_x8_256"]
        ldp q6, q26, [x7, #0]                  // *.............................
        add v17.4S, v12.4S, v25.4S             // .*............................
        sub v18.4S, v12.4S, v25.4S             // .*............................
        srshr v15.4S, v17.4S, #26              // .*............................
        sqrdmulh v0.4S, v18.4S, v26.4S         // .*............................
        mul v12.4S, v18.4S, v6.4S              // ..*...........................
        mls v17.4S, v15.4S, v28.4S             // ..*...........................
        mls v12.4S, v0.4S, v28.4S              // ..*...........................
        ldr q0, [x8]                           // ..*........................... // @slothy:reads=["ntt_x8_0"]
        str q17, [x5]                          // ...*.......................... // @slothy:writes=["ntt_x5_0"]
        add v7.4S, v0.4S, v27.4S               // ...*..........................
        ldp q25, q19, [x7, #32]                // ...*..........................
        sub v0.4S, v0.4S, v27.4S               // ...*..........................
        srshr v27.4S, v7.4S, #26               // ....*.........................
        str q12, [x5, #256]                    // ....*......................... // @slothy:writes=["ntt_x5_256"]
        ldr q23, [x5, #16]                     // ....*......................... // @slothy:reads=["ntt_x5_16"]
        ldr q8, [x5, #272]                     // ....*......................... // @slothy:reads=["ntt_x5_272"]
        sqrdmulh v14.4S, v0.4S, v26.4S         // .....*........................
        mls v7.4S, v27.4S, v28.4S              // .....*........................
        add v9.4S, v23.4S, v8.4S               // .....*........................
        mul v17.4S, v0.4S, v6.4S               // .....*........................
        mls v17.4S, v14.4S, v28.4S             // ......*.......................
        str q7, [x8]                           // ......*....................... // @slothy:writes=["ntt_x8_0"]
        sub v22.4S, v23.4S, v8.4S              // ......*.......................
        str q17, [x8, #256]                    // ......*....................... // @slothy:writes=["ntt_x8_256"]
        mul v12.4S, v22.4S, v25.4S             // .......*......................
        srshr v27.4S, v9.4S, #26               // .......*......................
        ldr q13, [x8, #16]                     // .......*...................... // @slothy:reads=["ntt_x8_16"]
        ldr q7, [x8, #272]                     // .......*...................... // @slothy:reads=["ntt_x8_272"]
        sqrdmulh v17.4S, v22.4S, v19.4S        // ........*.....................
        mls v9.4S, v27.4S, v28.4S              // ........*.....................
        sub v5.4S, v13.4S, v7.4S               // ........*.....................
        mul v14.4S, v5.4S, v25.4S              // ........*.....................
        mls v12.4S, v17.4S, v28.4S             // .........*....................
        add v17.4S, v13.4S, v7.4S              // .........*....................
        str q9, [x5, #16]                      // .........*.................... // @slothy:writes=["ntt_x5_16"]
        sqrdmulh v25.4S, v5.4S, v19.4S         // .........*....................
        srshr v18.4S, v17.4S, #26              // ..........*...................
        str q12, [x5, #272]                    // ..........*................... // @slothy:writes=["ntt_x5_272"]
        mls v14.4S, v25.4S, v28.4S             // ..........*...................
        mls v17.4S, v18.4S, v28.4S             // ..........*...................
        str q14, [x8, #272]                    // ...........*.................. // @slothy:writes=["ntt_x8_272"]
        str q17, [x8, #16]                     // ...........*.................. // @slothy:writes=["ntt_x8_16"]

                                                // ------ cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|-----
        // ldp q6, q26, [x7, #0]                // *..............................
        // ldr q12, [x5]                        // *..............................
        // ldr q25, [x5, #256]                  // *..............................
        // add v17.4S, v12.4S, v25.4S           // .*.............................
        // sub v18.4S, v12.4S, v25.4S           // .*.............................
        // mul v12.4S, v18.4S, v6.4S            // ..*............................
        // sqrdmulh v0.4S, v18.4S, v26.4S       // .*.............................
        // mls v12.4S, v0.4S, v28.4S            // ..*............................
        // srshr v15.4S, v17.4S, #26            // .*.............................
        // mls v17.4S, v15.4S, v28.4S           // ..*............................
        // str q17, [x5]                        // ...*...........................
        // str q12, [x5, #256]                  // ....*..........................
        // ldr q0, [x8]                         // ..*............................
        // ldr q27, [x8, #256]                  // *..............................
        // add v7.4S, v0.4S, v27.4S             // ...*...........................
        // sub v0.4S, v0.4S, v27.4S             // ...*...........................
        // mul v17.4S, v0.4S, v6.4S             // .....*.........................
        // sqrdmulh v14.4S, v0.4S, v26.4S       // .....*.........................
        // mls v17.4S, v14.4S, v28.4S           // ......*........................
        // srshr v27.4S, v7.4S, #26             // ....*..........................
        // mls v7.4S, v27.4S, v28.4S            // .....*.........................
        // str q7, [x8]                         // ......*........................
        // str q17, [x8, #256]                  // ......*........................
        // ldp q25, q19, [x7, #32]              // ...*...........................
        // ldr q23, [x5, #16]                   // ....*..........................
        // ldr q8, [x5, #272]                   // ....*..........................
        // add v9.4S, v23.4S, v8.4S             // .....*.........................
        // sub v22.4S, v23.4S, v8.4S            // ......*........................
        // mul v12.4S, v22.4S, v25.4S           // .......*.......................
        // sqrdmulh v17.4S, v22.4S, v19.4S      // ........*......................
        // mls v12.4S, v17.4S, v28.4S           // .........*.....................
        // srshr v27.4S, v9.4S, #26             // .......*.......................
        // mls v9.4S, v27.4S, v28.4S            // ........*......................
        // str q9, [x5, #16]                    // .........*.....................
        // str q12, [x5, #272]                  // ..........*....................
        // ldr q13, [x8, #16]                   // .......*.......................
        // ldr q7, [x8, #272]                   // .......*.......................
        // add v17.4S, v13.4S, v7.4S            // .........*.....................
        // sub v5.4S, v13.4S, v7.4S             // ........*......................
        // mul v14.4S, v5.4S, v25.4S            // ........*......................
        // sqrdmulh v25.4S, v5.4S, v19.4S       // .........*.....................
        // mls v14.4S, v25.4S, v28.4S           // ..........*....................
        // srshr v18.4S, v17.4S, #26            // ..........*....................
        // mls v17.4S, v18.4S, v28.4S           // ..........*....................
        // str q17, [x8, #16]                   // ...........*...................
        // str q14, [x8, #272]                  // ...........*...................

        slothy_zone3_end:
    add x5, x5, #32
    add x8, x8, #32
    add x7, x7, #64
    subs x10, x10, #32
    b.ne .Lwntt_ntt_forward_128_loop
    add x5, x5, #256
    add x8, x8, #256
    subs x9, x9, #1
    b.ne .Lwntt_ntt_forward_128_group
    ret
.Lwntt_ntt_forward_64:
    mov x5, x3
    mov x9, #16
    mov x8, x4
.Lwntt_ntt_forward_64_group:
    adr x7, .Lwntt_ntt_forward_weights_64
    mov x10, #128
.Lwntt_ntt_forward_64_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone4_begin:
                                              // Instructions:    38
                                              // Expected cycles: 9
                                              // Expected IPC:    4.22
                                              //
                                              // ----- cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|----
        ldr q7, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q14, [x5, #128]                   // *............................. // @slothy:reads=["ntt_x5_128"]
        ldr q15, [x8]                         // *............................. // @slothy:reads=["ntt_x8_0"]
        ldr q25, [x8, #128]                   // *............................. // @slothy:reads=["ntt_x8_128"]
        ldp q12, q9, [x7, #0]                 // .*............................
        add v6.4S, v7.4S, v14.4S              // .*............................
        sub v4.4S, v7.4S, v14.4S              // .*............................
        add v26.4S, v15.4S, v25.4S            // .*............................
        mul v17.4S, v4.4S, v12.4S             // ..*...........................
        str q6, [x5]                          // ..*........................... // @slothy:writes=["ntt_x5_0"]
        sqrdmulh v4.4S, v4.4S, v9.4S          // ..*...........................
        mls v17.4S, v4.4S, v28.4S             // ..*...........................
        ldr q0, [x5, #144]                    // ...*.......................... // @slothy:reads=["ntt_x5_144"]
        str q26, [x8]                         // ...*.......................... // @slothy:writes=["ntt_x8_0"]
        ldp q3, q4, [x7, #32]                 // ...*..........................
        str q17, [x5, #128]                   // ...*.......................... // @slothy:writes=["ntt_x5_128"]
        sub v17.4S, v15.4S, v25.4S            // ....*.........................
        ldr q15, [x5, #16]                    // ....*......................... // @slothy:reads=["ntt_x5_16"]
        sqrdmulh v14.4S, v17.4S, v9.4S        // ....*.........................
        sub v2.4S, v15.4S, v0.4S              // ....*.........................
        add v8.4S, v15.4S, v0.4S              // .....*........................
        mul v12.4S, v17.4S, v12.4S            // .....*........................
        mls v12.4S, v14.4S, v28.4S            // .....*........................
        sqrdmulh v13.4S, v2.4S, v4.4S         // .....*........................
        str q8, [x5, #16]                     // ......*....................... // @slothy:writes=["ntt_x5_16"]
        ldr q16, [x8, #16]                    // ......*....................... // @slothy:reads=["ntt_x8_16"]
        str q12, [x8, #128]                   // ......*....................... // @slothy:writes=["ntt_x8_128"]
        mul v9.4S, v2.4S, v3.4S               // ......*.......................
        ldr q2, [x8, #144]                    // .......*...................... // @slothy:reads=["ntt_x8_144"]
        mls v9.4S, v13.4S, v28.4S             // .......*......................
        sub v0.4S, v16.4S, v2.4S              // .......*......................
        add v8.4S, v16.4S, v2.4S              // .......*......................
        mul v17.4S, v0.4S, v3.4S              // ........*.....................
        str q9, [x5, #144]                    // ........*..................... // @slothy:writes=["ntt_x5_144"]
        sqrdmulh v16.4S, v0.4S, v4.4S         // ........*.....................
        str q8, [x8, #16]                     // ........*..................... // @slothy:writes=["ntt_x8_16"]
        mls v17.4S, v16.4S, v28.4S            // .........*....................
        str q17, [x8, #144]                   // .........*.................... // @slothy:writes=["ntt_x8_144"]

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ldp q12, q9, [x7, #0]               // .*.............................
        // ldr q7, [x5]                        // *..............................
        // ldr q14, [x5, #128]                 // *..............................
        // add v6.4S, v7.4S, v14.4S            // .*.............................
        // sub v4.4S, v7.4S, v14.4S            // .*.............................
        // mul v17.4S, v4.4S, v12.4S           // ..*............................
        // sqrdmulh v4.4S, v4.4S, v9.4S        // ..*............................
        // mls v17.4S, v4.4S, v28.4S           // ..*............................
        // str q6, [x5]                        // ..*............................
        // str q17, [x5, #128]                 // ...*...........................
        // ldr q15, [x8]                       // *..............................
        // ldr q25, [x8, #128]                 // *..............................
        // add v26.4S, v15.4S, v25.4S          // .*.............................
        // sub v17.4S, v15.4S, v25.4S          // ....*..........................
        // mul v12.4S, v17.4S, v12.4S          // .....*.........................
        // sqrdmulh v14.4S, v17.4S, v9.4S      // ....*..........................
        // mls v12.4S, v14.4S, v28.4S          // .....*.........................
        // str q26, [x8]                       // ...*...........................
        // str q12, [x8, #128]                 // ......*........................
        // ldp q3, q4, [x7, #32]               // ...*...........................
        // ldr q15, [x5, #16]                  // ....*..........................
        // ldr q0, [x5, #144]                  // ...*...........................
        // add v8.4S, v15.4S, v0.4S            // .....*.........................
        // sub v2.4S, v15.4S, v0.4S            // ....*..........................
        // mul v9.4S, v2.4S, v3.4S             // ......*........................
        // sqrdmulh v13.4S, v2.4S, v4.4S       // .....*.........................
        // mls v9.4S, v13.4S, v28.4S           // .......*.......................
        // str q8, [x5, #16]                   // ......*........................
        // str q9, [x5, #144]                  // ........*......................
        // ldr q16, [x8, #16]                  // ......*........................
        // ldr q2, [x8, #144]                  // .......*.......................
        // add v8.4S, v16.4S, v2.4S            // .......*.......................
        // sub v0.4S, v16.4S, v2.4S            // .......*.......................
        // mul v17.4S, v0.4S, v3.4S            // ........*......................
        // sqrdmulh v16.4S, v0.4S, v4.4S       // ........*......................
        // mls v17.4S, v16.4S, v28.4S          // .........*.....................
        // str q8, [x8, #16]                   // ........*......................
        // str q17, [x8, #144]                 // .........*.....................

        slothy_zone4_end:
    add x5, x5, #32
    add x8, x8, #32
    add x7, x7, #64
    subs x10, x10, #32
    b.ne .Lwntt_ntt_forward_64_loop
    add x5, x5, #128
    add x8, x8, #128
    subs x9, x9, #1
    b.ne .Lwntt_ntt_forward_64_group
    ret
.Lwntt_ntt_forward_32:
    mov x5, x3
    mov x9, #32
    mov x8, x4
.Lwntt_ntt_forward_32_group:
    adr x7, .Lwntt_ntt_forward_weights_32
    mov x10, #64
.Lwntt_ntt_forward_32_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone5_begin:
                                              // Instructions:    38
                                              // Expected cycles: 9
                                              // Expected IPC:    4.22
                                              //
                                              // ----- cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|----
        ldr q7, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q14, [x5, #64]                    // *............................. // @slothy:reads=["ntt_x5_64"]
        ldr q15, [x8]                         // *............................. // @slothy:reads=["ntt_x8_0"]
        ldr q25, [x8, #64]                    // *............................. // @slothy:reads=["ntt_x8_64"]
        ldp q12, q9, [x7, #0]                 // .*............................
        add v6.4S, v7.4S, v14.4S              // .*............................
        sub v4.4S, v7.4S, v14.4S              // .*............................
        add v26.4S, v15.4S, v25.4S            // .*............................
        mul v17.4S, v4.4S, v12.4S             // ..*...........................
        str q6, [x5]                          // ..*........................... // @slothy:writes=["ntt_x5_0"]
        sqrdmulh v4.4S, v4.4S, v9.4S          // ..*...........................
        mls v17.4S, v4.4S, v28.4S             // ..*...........................
        str q26, [x8]                         // ...*.......................... // @slothy:writes=["ntt_x8_0"]
        ldp q3, q4, [x7, #32]                 // ...*..........................
        ldr q0, [x5, #80]                     // ...*.......................... // @slothy:reads=["ntt_x5_80"]
        str q17, [x5, #64]                    // ...*.......................... // @slothy:writes=["ntt_x5_64"]
        sub v17.4S, v15.4S, v25.4S            // ....*.........................
        ldr q15, [x5, #16]                    // ....*......................... // @slothy:reads=["ntt_x5_16"]
        sqrdmulh v14.4S, v17.4S, v9.4S        // ....*.........................
        mul v12.4S, v17.4S, v12.4S            // ....*.........................
        add v8.4S, v15.4S, v0.4S              // .....*........................
        sub v2.4S, v15.4S, v0.4S              // .....*........................
        mls v12.4S, v14.4S, v28.4S            // .....*........................
        sqrdmulh v13.4S, v2.4S, v4.4S         // .....*........................
        str q8, [x5, #16]                     // ......*....................... // @slothy:writes=["ntt_x5_16"]
        ldr q16, [x8, #16]                    // ......*....................... // @slothy:reads=["ntt_x8_16"]
        str q12, [x8, #64]                    // ......*....................... // @slothy:writes=["ntt_x8_64"]
        mul v9.4S, v2.4S, v3.4S               // ......*.......................
        ldr q2, [x8, #80]                     // .......*...................... // @slothy:reads=["ntt_x8_80"]
        mls v9.4S, v13.4S, v28.4S             // .......*......................
        sub v0.4S, v16.4S, v2.4S              // .......*......................
        add v8.4S, v16.4S, v2.4S              // .......*......................
        mul v17.4S, v0.4S, v3.4S              // ........*.....................
        str q9, [x5, #80]                     // ........*..................... // @slothy:writes=["ntt_x5_80"]
        sqrdmulh v16.4S, v0.4S, v4.4S         // ........*.....................
        str q8, [x8, #16]                     // ........*..................... // @slothy:writes=["ntt_x8_16"]
        mls v17.4S, v16.4S, v28.4S            // .........*....................
        str q17, [x8, #80]                    // .........*.................... // @slothy:writes=["ntt_x8_80"]

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ldp q12, q9, [x7, #0]               // .*.............................
        // ldr q7, [x5]                        // *..............................
        // ldr q14, [x5, #64]                  // *..............................
        // add v6.4S, v7.4S, v14.4S            // .*.............................
        // sub v4.4S, v7.4S, v14.4S            // .*.............................
        // mul v17.4S, v4.4S, v12.4S           // ..*............................
        // sqrdmulh v4.4S, v4.4S, v9.4S        // ..*............................
        // mls v17.4S, v4.4S, v28.4S           // ..*............................
        // str q6, [x5]                        // ..*............................
        // str q17, [x5, #64]                  // ...*...........................
        // ldr q15, [x8]                       // *..............................
        // ldr q25, [x8, #64]                  // *..............................
        // add v26.4S, v15.4S, v25.4S          // .*.............................
        // sub v17.4S, v15.4S, v25.4S          // ....*..........................
        // mul v12.4S, v17.4S, v12.4S          // ....*..........................
        // sqrdmulh v14.4S, v17.4S, v9.4S      // ....*..........................
        // mls v12.4S, v14.4S, v28.4S          // .....*.........................
        // str q26, [x8]                       // ...*...........................
        // str q12, [x8, #64]                  // ......*........................
        // ldp q3, q4, [x7, #32]               // ...*...........................
        // ldr q15, [x5, #16]                  // ....*..........................
        // ldr q0, [x5, #80]                   // ...*...........................
        // add v8.4S, v15.4S, v0.4S            // .....*.........................
        // sub v2.4S, v15.4S, v0.4S            // .....*.........................
        // mul v9.4S, v2.4S, v3.4S             // ......*........................
        // sqrdmulh v13.4S, v2.4S, v4.4S       // .....*.........................
        // mls v9.4S, v13.4S, v28.4S           // .......*.......................
        // str q8, [x5, #16]                   // ......*........................
        // str q9, [x5, #80]                   // ........*......................
        // ldr q16, [x8, #16]                  // ......*........................
        // ldr q2, [x8, #80]                   // .......*.......................
        // add v8.4S, v16.4S, v2.4S            // .......*.......................
        // sub v0.4S, v16.4S, v2.4S            // .......*.......................
        // mul v17.4S, v0.4S, v3.4S            // ........*......................
        // sqrdmulh v16.4S, v0.4S, v4.4S       // ........*......................
        // mls v17.4S, v16.4S, v28.4S          // .........*.....................
        // str q8, [x8, #16]                   // ........*......................
        // str q17, [x8, #80]                  // .........*.....................

        slothy_zone5_end:
    add x5, x5, #32
    add x8, x8, #32
    add x7, x7, #64
    subs x10, x10, #32
    b.ne .Lwntt_ntt_forward_32_loop
    add x5, x5, #64
    add x8, x8, #64
    subs x9, x9, #1
    b.ne .Lwntt_ntt_forward_32_group
    ret
.Lwntt_ntt_forward_16:
    mov x5, x3
    mov x9, #64
    mov x8, x4
.Lwntt_ntt_forward_16_group:
    adr x7, .Lwntt_ntt_forward_weights_16
    mov x10, #32
.Lwntt_ntt_forward_16_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone6_begin:
                                              // Instructions:    38
                                              // Expected cycles: 9
                                              // Expected IPC:    4.22
                                              //
                                              // ----- cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|----
        ldr q14, [x5, #32]                    // *............................. // @slothy:reads=["ntt_x5_32"]
        ldr q7, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q15, [x8]                         // *............................. // @slothy:reads=["ntt_x8_0"]
        ldr q25, [x8, #32]                    // *............................. // @slothy:reads=["ntt_x8_32"]
        ldp q12, q9, [x7, #0]                 // .*............................
        sub v4.4S, v7.4S, v14.4S              // .*............................
        add v6.4S, v7.4S, v14.4S              // .*............................
        add v26.4S, v15.4S, v25.4S            // .*............................
        mul v17.4S, v4.4S, v12.4S             // ..*...........................
        str q6, [x5]                          // ..*........................... // @slothy:writes=["ntt_x5_0"]
        sqrdmulh v4.4S, v4.4S, v9.4S          // ..*...........................
        mls v17.4S, v4.4S, v28.4S             // ..*...........................
        str q26, [x8]                         // ...*.......................... // @slothy:writes=["ntt_x8_0"]
        ldp q3, q4, [x7, #32]                 // ...*..........................
        ldr q0, [x5, #48]                     // ...*.......................... // @slothy:reads=["ntt_x5_48"]
        str q17, [x5, #32]                    // ...*.......................... // @slothy:writes=["ntt_x5_32"]
        sub v17.4S, v15.4S, v25.4S            // ....*.........................
        ldr q15, [x5, #16]                    // ....*......................... // @slothy:reads=["ntt_x5_16"]
        sqrdmulh v14.4S, v17.4S, v9.4S        // ....*.........................
        mul v12.4S, v17.4S, v12.4S            // ....*.........................
        add v8.4S, v15.4S, v0.4S              // .....*........................
        sub v2.4S, v15.4S, v0.4S              // .....*........................
        mls v12.4S, v14.4S, v28.4S            // .....*........................
        sqrdmulh v13.4S, v2.4S, v4.4S         // .....*........................
        str q8, [x5, #16]                     // ......*....................... // @slothy:writes=["ntt_x5_16"]
        ldr q16, [x8, #16]                    // ......*....................... // @slothy:reads=["ntt_x8_16"]
        str q12, [x8, #32]                    // ......*....................... // @slothy:writes=["ntt_x8_32"]
        mul v9.4S, v2.4S, v3.4S               // ......*.......................
        ldr q2, [x8, #48]                     // .......*...................... // @slothy:reads=["ntt_x8_48"]
        mls v9.4S, v13.4S, v28.4S             // .......*......................
        sub v0.4S, v16.4S, v2.4S              // .......*......................
        add v8.4S, v16.4S, v2.4S              // .......*......................
        mul v17.4S, v0.4S, v3.4S              // ........*.....................
        str q9, [x5, #48]                     // ........*..................... // @slothy:writes=["ntt_x5_48"]
        sqrdmulh v16.4S, v0.4S, v4.4S         // ........*.....................
        str q8, [x8, #16]                     // ........*..................... // @slothy:writes=["ntt_x8_16"]
        mls v17.4S, v16.4S, v28.4S            // .........*....................
        str q17, [x8, #48]                    // .........*.................... // @slothy:writes=["ntt_x8_48"]

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ldp q12, q9, [x7, #0]               // .*.............................
        // ldr q7, [x5]                        // *..............................
        // ldr q14, [x5, #32]                  // *..............................
        // add v6.4S, v7.4S, v14.4S            // .*.............................
        // sub v4.4S, v7.4S, v14.4S            // .*.............................
        // mul v17.4S, v4.4S, v12.4S           // ..*............................
        // sqrdmulh v4.4S, v4.4S, v9.4S        // ..*............................
        // mls v17.4S, v4.4S, v28.4S           // ..*............................
        // str q6, [x5]                        // ..*............................
        // str q17, [x5, #32]                  // ...*...........................
        // ldr q15, [x8]                       // *..............................
        // ldr q25, [x8, #32]                  // *..............................
        // add v26.4S, v15.4S, v25.4S          // .*.............................
        // sub v17.4S, v15.4S, v25.4S          // ....*..........................
        // mul v12.4S, v17.4S, v12.4S          // ....*..........................
        // sqrdmulh v14.4S, v17.4S, v9.4S      // ....*..........................
        // mls v12.4S, v14.4S, v28.4S          // .....*.........................
        // str q26, [x8]                       // ...*...........................
        // str q12, [x8, #32]                  // ......*........................
        // ldp q3, q4, [x7, #32]               // ...*...........................
        // ldr q15, [x5, #16]                  // ....*..........................
        // ldr q0, [x5, #48]                   // ...*...........................
        // add v8.4S, v15.4S, v0.4S            // .....*.........................
        // sub v2.4S, v15.4S, v0.4S            // .....*.........................
        // mul v9.4S, v2.4S, v3.4S             // ......*........................
        // sqrdmulh v13.4S, v2.4S, v4.4S       // .....*.........................
        // mls v9.4S, v13.4S, v28.4S           // .......*.......................
        // str q8, [x5, #16]                   // ......*........................
        // str q9, [x5, #48]                   // ........*......................
        // ldr q16, [x8, #16]                  // ......*........................
        // ldr q2, [x8, #48]                   // .......*.......................
        // add v8.4S, v16.4S, v2.4S            // .......*.......................
        // sub v0.4S, v16.4S, v2.4S            // .......*.......................
        // mul v17.4S, v0.4S, v3.4S            // ........*......................
        // sqrdmulh v16.4S, v0.4S, v4.4S       // ........*......................
        // mls v17.4S, v16.4S, v28.4S          // .........*.....................
        // str q8, [x8, #16]                   // ........*......................
        // str q17, [x8, #48]                  // .........*.....................

        slothy_zone6_end:
    add x5, x5, #32
    add x8, x8, #32
    add x7, x7, #64
    subs x10, x10, #32
    b.ne .Lwntt_ntt_forward_16_loop
    add x5, x5, #32
    add x8, x8, #32
    subs x9, x9, #1
    b.ne .Lwntt_ntt_forward_16_group
    ret
.Lwntt_ntt_forward_8:
    mov x5, x3
    mov x9, #128
    mov x8, x4
.Lwntt_ntt_forward_8_group:
    adr x7, .Lwntt_ntt_forward_weights_8
    mov x10, #16
.Lwntt_ntt_forward_8_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone7_begin:
                                               // Instructions:    23
                                               // Expected cycles: 5
                                               // Expected IPC:    4.60
                                               //
                                               // ----- cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|----
        ldr q14, [x5, #16]                     // *............................. // @slothy:reads=["ntt_x5_16"]
        ldr q7, [x5]                           // *............................. // @slothy:reads=["ntt_x5_0"]
        ldp q12, q26, [x7, #0]                 // *.............................
        sub v25.4S, v7.4S, v14.4S              // *.............................
        add v17.4S, v7.4S, v14.4S              // .*............................
        sqrdmulh v6.4S, v25.4S, v26.4S         // .*............................
        mul v9.4S, v25.4S, v12.4S              // .*............................
        mls v9.4S, v6.4S, v28.4S               // .*............................
        srshr v15.4S, v17.4S, #26              // ..*...........................
        ldr q7, [x8]                           // ..*........................... // @slothy:reads=["ntt_x8_0"]
        mls v17.4S, v15.4S, v28.4S             // ..*...........................
        str q9, [x5, #16]                      // ..*........................... // @slothy:writes=["ntt_x5_16"]
        ldr q9, [x8, #16]                      // ...*.......................... // @slothy:reads=["ntt_x8_16"]
        str q17, [x5]                          // ...*.......................... // @slothy:writes=["ntt_x5_0"]
        add v17.4S, v7.4S, v9.4S               // ...*..........................
        sub v15.4S, v7.4S, v9.4S               // ...*..........................
        sqrdmulh v26.4S, v15.4S, v26.4S        // ....*.........................
        srshr v19.4S, v17.4S, #26              // ....*.........................
        mul v7.4S, v15.4S, v12.4S              // ....*.........................
        mls v17.4S, v19.4S, v28.4S             // ....*.........................
        mls v7.4S, v26.4S, v28.4S              // .....*........................
        str q17, [x8]                          // .....*........................ // @slothy:writes=["ntt_x8_0"]
        str q7, [x8, #16]                      // .....*........................ // @slothy:writes=["ntt_x8_16"]

                                                // ------ cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|-----
        // ldp q12, q26, [x7, #0]               // *..............................
        // ldr q7, [x5]                         // *..............................
        // ldr q14, [x5, #16]                   // *..............................
        // add v17.4S, v7.4S, v14.4S            // .*.............................
        // sub v25.4S, v7.4S, v14.4S            // *..............................
        // mul v9.4S, v25.4S, v12.4S            // .*.............................
        // sqrdmulh v6.4S, v25.4S, v26.4S       // .*.............................
        // mls v9.4S, v6.4S, v28.4S             // .*.............................
        // srshr v15.4S, v17.4S, #26            // ..*............................
        // mls v17.4S, v15.4S, v28.4S           // ..*............................
        // str q17, [x5]                        // ...*...........................
        // str q9, [x5, #16]                    // ..*............................
        // ldr q7, [x8]                         // ..*............................
        // ldr q9, [x8, #16]                    // ...*...........................
        // add v17.4S, v7.4S, v9.4S             // ...*...........................
        // sub v15.4S, v7.4S, v9.4S             // ...*...........................
        // mul v7.4S, v15.4S, v12.4S            // ....*..........................
        // sqrdmulh v26.4S, v15.4S, v26.4S      // ....*..........................
        // mls v7.4S, v26.4S, v28.4S            // .....*.........................
        // srshr v19.4S, v17.4S, #26            // ....*..........................
        // mls v17.4S, v19.4S, v28.4S           // ....*..........................
        // str q17, [x8]                        // .....*.........................
        // str q7, [x8, #16]                    // .....*.........................

        slothy_zone7_end:
    add x5, x5, #16
    add x8, x8, #16
    add x7, x7, #32
    subs x10, x10, #16
    b.ne .Lwntt_ntt_forward_8_loop
    add x5, x5, #16
    add x8, x8, #16
    subs x9, x9, #1
    b.ne .Lwntt_ntt_forward_8_group
    ret
.Lwntt_spectral:
.Lwntt_spectral_loop:

    // Apply unit butterflies directly to four transposed four-point transforms.
        slothy_zone8_begin:
                                                          // Instructions:    58
                                                          // Expected cycles: 14
                                                          // Expected IPC:    4.14
                                                          //
                                                          // ----- cycle (expected) ------>
                                                          // 0                        25
                                                          // |------------------------|----
        ld4 {v20.4S, v21.4S, v22.4S, v23.4S}, [x5]        // *............................. // @slothy:reads=["ntt_x5_0", "ntt_x5_16", "ntt_x5_32", "ntt_x5_48"]
        add v7.4S, v20.4S, v22.4S                         // *.............................
        sub v2.4S, v20.4S, v22.4S                         // *.............................
        ldp q26, q20, [x7, #0]                            // *.............................
        add v14.4S, v21.4S, v23.4S                        // .*............................
        sub v18.4S, v21.4S, v23.4S                        // .*............................
        sub v11.4S, v7.4S, v14.4S                         // .*............................
        add v25.4S, v7.4S, v14.4S                         // .*............................
        ld4 {v21.4S, v22.4S, v23.4S, v24.4S}, [x8]        // ..*........................... // @slothy:reads=["ntt_x8_0", "ntt_x8_16", "ntt_x8_32", "ntt_x8_48"]
        sqrdmulh v10.4S, v18.4S, v20.S[1]                 // ..*...........................
        mul v16.4S, v18.4S, v26.S[1]                      // ..*...........................
        add v7.4S, v21.4S, v23.4S                         // ..*...........................
        add v17.4S, v22.4S, v24.4S                        // ...*..........................
        mls v16.4S, v10.4S, v28.4S                        // ...*..........................
        sub v1.4S, v22.4S, v24.4S                         // ...*..........................
        sub v27.4S, v21.4S, v23.4S                        // ...*..........................
        mul v5.4S, v1.4S, v26.S[1]                        // ....*.........................
        add v15.4S, v2.4S, v16.4S                         // ....*.........................
        sqrdmulh v21.4S, v1.4S, v20.S[1]                  // ....*.........................
        add v0.4S, v7.4S, v17.4S                          // ....*.........................
        sub v8.4S, v2.4S, v16.4S                          // .....*........................
        sub v3.4S, v7.4S, v17.4S                          // .....*........................
        mul v12.4S, v0.4S, v29.4S                         // .....*........................
        mls v5.4S, v21.4S, v28.4S                         // .....*........................
        sqdmulh v19.4S, v25.4S, v0.4S                     // ......*.......................
        mul v16.4S, v12.4S, v25.4S                        // ......*.......................
        add v23.4S, v27.4S, v5.4S                         // ......*.......................
        sub v26.4S, v27.4S, v5.4S                         // ......*.......................
        mul v27.4S, v3.4S, v29.4S                         // .......*......................
        sqdmulh v5.4S, v11.4S, v3.4S                      // .......*......................
        mul v2.4S, v27.4S, v11.4S                         // .......*......................
        sqdmulh v13.4S, v16.4S, v28.4S                    // .......*......................
        sqdmulh v20.4S, v2.4S, v28.4S                     // ........*.....................
        shsub v19.4S, v19.4S, v13.4S                      // ........*.....................
        sqdmulh v6.4S, v15.4S, v23.4S                     // ........*.....................
        shsub v5.4S, v5.4S, v20.4S                        // ........*.....................
        mul v20.4S, v23.4S, v29.4S                        // .........*....................
        mul v7.4S, v26.4S, v29.4S                         // .........*....................
        add v16.4S, v19.4S, v5.4S                         // .........*....................
        sqdmulh v12.4S, v8.4S, v26.4S                     // .........*....................
        mul v13.4S, v20.4S, v15.4S                        // ..........*...................
        ldp q2, q15, [x7, #32]                            // ..........*...................
        mul v22.4S, v7.4S, v8.4S                          // ..........*...................
        sub v8.4S, v19.4S, v5.4S                          // ..........*...................
        sqdmulh v20.4S, v13.4S, v28.4S                    // ...........*..................
        sqdmulh v21.4S, v22.4S, v28.4S                    // ...........*..................
        shsub v11.4S, v6.4S, v20.4S                       // ...........*..................
        shsub v20.4S, v12.4S, v21.4S                      // ...........*..................
        add v7.4S, v11.4S, v20.4S                         // ............*.................
        sub v0.4S, v11.4S, v20.4S                         // ............*.................
        sqrdmulh v9.4S, v0.4S, v15.S[1]                   // ............*.................
        add v22.4S, v16.4S, v7.4S                         // ............*.................
        mul v18.4S, v0.4S, v2.S[1]                        // .............*................
        sub v24.4S, v16.4S, v7.4S                         // .............*................
        mls v18.4S, v9.4S, v28.4S                         // .............*................
        add v23.4S, v8.4S, v18.4S                         // .............*................
        sub v25.4S, v8.4S, v18.4S                         // ..............*...............
        st4 {v22.4S, v23.4S, v24.4S, v25.4S}, [x5]        // ..............*............... // @slothy:writes=["ntt_x5_0", "ntt_x5_16", "ntt_x5_32", "ntt_x5_48"]

                                                           // ------ cycle (expected) ------>
                                                           // 0                        25
                                                           // |------------------------|-----
        // ld4 {v20.4S, v21.4S, v22.4S, v23.4S}, [x5]      // *..............................
        // add v7.4S, v20.4S, v22.4S                       // *..............................
        // add v14.4S, v21.4S, v23.4S                      // .*.............................
        // sub v2.4S, v20.4S, v22.4S                       // *..............................
        // sub v18.4S, v21.4S, v23.4S                      // .*.............................
        // ldp q26, q20, [x7, #0]                          // *..............................
        // mul v16.4S, v18.4S, v26.S[1]                    // ..*............................
        // sqrdmulh v10.4S, v18.4S, v20.S[1]               // ..*............................
        // mls v16.4S, v10.4S, v28.4S                      // ...*...........................
        // add v25.4S, v7.4S, v14.4S                       // .*.............................
        // sub v11.4S, v7.4S, v14.4S                       // .*.............................
        // add v15.4S, v2.4S, v16.4S                       // ....*..........................
        // sub v8.4S, v2.4S, v16.4S                        // .....*.........................
        // ld4 {v21.4S, v22.4S, v23.4S, v24.4S}, [x8]      // ..*............................
        // add v7.4S, v21.4S, v23.4S                       // ..*............................
        // add v17.4S, v22.4S, v24.4S                      // ...*...........................
        // sub v27.4S, v21.4S, v23.4S                      // ...*...........................
        // sub v1.4S, v22.4S, v24.4S                       // ...*...........................
        // mul v5.4S, v1.4S, v26.S[1]                      // ....*..........................
        // sqrdmulh v21.4S, v1.4S, v20.S[1]                // ....*..........................
        // mls v5.4S, v21.4S, v28.4S                       // .....*.........................
        // add v0.4S, v7.4S, v17.4S                        // ....*..........................
        // sub v3.4S, v7.4S, v17.4S                        // .....*.........................
        // add v23.4S, v27.4S, v5.4S                       // ......*........................
        // sub v26.4S, v27.4S, v5.4S                       // ......*........................
        // sqdmulh v19.4S, v25.4S, v0.4S                   // ......*........................
        // mul v12.4S, v0.4S, v29.4S                       // .....*.........................
        // mul v16.4S, v12.4S, v25.4S                      // ......*........................
        // sqdmulh v13.4S, v16.4S, v28.4S                  // .......*.......................
        // shsub v19.4S, v19.4S, v13.4S                    // ........*......................
        // sqdmulh v5.4S, v11.4S, v3.4S                    // .......*.......................
        // mul v27.4S, v3.4S, v29.4S                       // .......*.......................
        // mul v2.4S, v27.4S, v11.4S                       // .......*.......................
        // sqdmulh v20.4S, v2.4S, v28.4S                   // ........*......................
        // shsub v5.4S, v5.4S, v20.4S                      // ........*......................
        // sqdmulh v6.4S, v15.4S, v23.4S                   // ........*......................
        // mul v20.4S, v23.4S, v29.4S                      // .........*.....................
        // mul v13.4S, v20.4S, v15.4S                      // ..........*....................
        // sqdmulh v20.4S, v13.4S, v28.4S                  // ...........*...................
        // shsub v11.4S, v6.4S, v20.4S                     // ...........*...................
        // sqdmulh v12.4S, v8.4S, v26.4S                   // .........*.....................
        // mul v7.4S, v26.4S, v29.4S                       // .........*.....................
        // mul v22.4S, v7.4S, v8.4S                        // ..........*....................
        // sqdmulh v21.4S, v22.4S, v28.4S                  // ...........*...................
        // shsub v20.4S, v12.4S, v21.4S                    // ...........*...................
        // add v16.4S, v19.4S, v5.4S                       // .........*.....................
        // sub v8.4S, v19.4S, v5.4S                        // ..........*....................
        // add v7.4S, v11.4S, v20.4S                       // ............*..................
        // sub v0.4S, v11.4S, v20.4S                       // ............*..................
        // ldp q2, q15, [x7, #32]                          // ..........*....................
        // mul v18.4S, v0.4S, v2.S[1]                      // .............*.................
        // sqrdmulh v9.4S, v0.4S, v15.S[1]                 // ............*..................
        // mls v18.4S, v9.4S, v28.4S                       // .............*.................
        // add v22.4S, v16.4S, v7.4S                       // ............*..................
        // add v23.4S, v8.4S, v18.4S                       // .............*.................
        // sub v24.4S, v16.4S, v7.4S                       // .............*.................
        // sub v25.4S, v8.4S, v18.4S                       // ..............*................
        // st4 {v22.4S, v23.4S, v24.4S, v25.4S}, [x5]      // ..............*................

        slothy_zone8_end:
    add x5, x5, #64
    add x8, x8, #64
    subs x9, x9, #64
    b.ne .Lwntt_spectral_loop
    ret
.Lwntt_ntt_inverse_8:
    mov x5, x3
    mov x9, #128
.Lwntt_ntt_inverse_8_group:
    adr x7, .Lwntt_ntt_inverse_weights_8
    mov x10, #16
.Lwntt_ntt_inverse_8_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone9_begin:
                                              // Instructions:    10
                                              // Expected cycles: 2
                                              // Expected IPC:    5.00
                                              //
                                              // ----- cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|----
        ldr q9, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q26, [x5, #16]                    // *............................. // @slothy:reads=["ntt_x5_16"]
        ldp q17, q7, [x7, #0]                 // *.............................
        mul v17.4S, v26.4S, v17.4S            // *.............................
        sqrdmulh v26.4S, v26.4S, v7.4S        // .*............................
        mls v17.4S, v26.4S, v28.4S            // .*............................
        add v26.4S, v9.4S, v17.4S             // .*............................
        sub v17.4S, v9.4S, v17.4S             // .*............................
        str q26, [x5]                         // ..*........................... // @slothy:writes=["ntt_x5_0"]
        str q17, [x5, #16]                    // ..*........................... // @slothy:writes=["ntt_x5_16"]

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ldp q17, q7, [x7, #0]               // *..............................
        // ldr q9, [x5]                        // *..............................
        // ldr q26, [x5, #16]                  // *..............................
        // mul v17.4S, v26.4S, v17.4S          // *..............................
        // sqrdmulh v26.4S, v26.4S, v7.4S      // .*.............................
        // mls v17.4S, v26.4S, v28.4S          // .*.............................
        // add v26.4S, v9.4S, v17.4S           // .*.............................
        // sub v17.4S, v9.4S, v17.4S           // .*.............................
        // str q26, [x5]                       // ..*............................
        // str q17, [x5, #16]                  // ..*............................

        slothy_zone9_end:
    add x5, x5, #16
    add x7, x7, #32
    subs x10, x10, #16
    b.ne .Lwntt_ntt_inverse_8_loop
    add x5, x5, #16
    subs x9, x9, #1
    b.ne .Lwntt_ntt_inverse_8_group
    ret
.Lwntt_ntt_inverse_16:
    mov x5, x3
    mov x9, #64
.Lwntt_ntt_inverse_16_group:
    adr x7, .Lwntt_ntt_inverse_weights_16
    mov x10, #32
.Lwntt_ntt_inverse_16_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone10_begin:
                                             // Instructions:    20
                                             // Expected cycles: 5
                                             // Expected IPC:    4.00
                                             //
                                             // ----- cycle (expected) ------>
                                             // 0                        25
                                             // |------------------------|----
        ldp q12, q9, [x7, #0]                // *.............................
        ldr q26, [x5, #32]                   // *............................. // @slothy:reads=["ntt_x5_32"]
        ldr q7, [x5]                         // *............................. // @slothy:reads=["ntt_x5_0"]
        sqrdmulh v9.4S, v26.4S, v9.4S        // *.............................
        mul v17.4S, v26.4S, v12.4S           // .*............................
        mls v17.4S, v9.4S, v28.4S            // .*............................
        add v12.4S, v7.4S, v17.4S            // .*............................
        sub v15.4S, v7.4S, v17.4S            // .*............................
        ldp q11, q4, [x7, #32]               // ..*...........................
        ldr q9, [x5, #16]                    // ..*........................... // @slothy:reads=["ntt_x5_16"]
        ldr q7, [x5, #48]                    // ..*........................... // @slothy:reads=["ntt_x5_48"]
        str q12, [x5]                        // ..*........................... // @slothy:writes=["ntt_x5_0"]
        str q15, [x5, #32]                   // ...*.......................... // @slothy:writes=["ntt_x5_32"]
        mul v17.4S, v7.4S, v11.4S            // ...*..........................
        sqrdmulh v7.4S, v7.4S, v4.4S         // ...*..........................
        mls v17.4S, v7.4S, v28.4S            // ...*..........................
        add v4.4S, v9.4S, v17.4S             // ....*.........................
        sub v6.4S, v9.4S, v17.4S             // ....*.........................
        str q4, [x5, #16]                    // ....*......................... // @slothy:writes=["ntt_x5_16"]
        str q6, [x5, #48]                    // ....*......................... // @slothy:writes=["ntt_x5_48"]

                                              // ------ cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|-----
        // ldp q12, q9, [x7, #0]              // *..............................
        // ldr q7, [x5]                       // *..............................
        // ldr q26, [x5, #32]                 // *..............................
        // mul v17.4S, v26.4S, v12.4S         // .*.............................
        // sqrdmulh v9.4S, v26.4S, v9.4S      // *..............................
        // mls v17.4S, v9.4S, v28.4S          // .*.............................
        // add v12.4S, v7.4S, v17.4S          // .*.............................
        // sub v15.4S, v7.4S, v17.4S          // .*.............................
        // str q12, [x5]                      // ..*............................
        // str q15, [x5, #32]                 // ...*...........................
        // ldp q11, q4, [x7, #32]             // ..*............................
        // ldr q9, [x5, #16]                  // ..*............................
        // ldr q7, [x5, #48]                  // ..*............................
        // mul v17.4S, v7.4S, v11.4S          // ...*...........................
        // sqrdmulh v7.4S, v7.4S, v4.4S       // ...*...........................
        // mls v17.4S, v7.4S, v28.4S          // ...*...........................
        // add v4.4S, v9.4S, v17.4S           // ....*..........................
        // sub v6.4S, v9.4S, v17.4S           // ....*..........................
        // str q4, [x5, #16]                  // ....*..........................
        // str q6, [x5, #48]                  // ....*..........................

        slothy_zone10_end:
    add x5, x5, #32
    add x7, x7, #64
    subs x10, x10, #32
    b.ne .Lwntt_ntt_inverse_16_loop
    add x5, x5, #32
    subs x9, x9, #1
    b.ne .Lwntt_ntt_inverse_16_group
    ret
.Lwntt_ntt_inverse_32:
    mov x5, x3
    mov x9, #32
.Lwntt_ntt_inverse_32_group:
    adr x7, .Lwntt_ntt_inverse_weights_32
    mov x10, #64
.Lwntt_ntt_inverse_32_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone11_begin:
                                             // Instructions:    20
                                             // Expected cycles: 5
                                             // Expected IPC:    4.00
                                             //
                                             // ----- cycle (expected) ------>
                                             // 0                        25
                                             // |------------------------|----
        ldp q12, q9, [x7, #0]                // *.............................
        ldr q7, [x5]                         // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q26, [x5, #64]                   // *............................. // @slothy:reads=["ntt_x5_64"]
        sqrdmulh v9.4S, v26.4S, v9.4S        // *.............................
        mul v17.4S, v26.4S, v12.4S           // .*............................
        mls v17.4S, v9.4S, v28.4S            // .*............................
        add v12.4S, v7.4S, v17.4S            // .*............................
        sub v15.4S, v7.4S, v17.4S            // .*............................
        ldp q11, q4, [x7, #32]               // ..*...........................
        ldr q9, [x5, #16]                    // ..*........................... // @slothy:reads=["ntt_x5_16"]
        ldr q7, [x5, #80]                    // ..*........................... // @slothy:reads=["ntt_x5_80"]
        str q12, [x5]                        // ..*........................... // @slothy:writes=["ntt_x5_0"]
        str q15, [x5, #64]                   // ...*.......................... // @slothy:writes=["ntt_x5_64"]
        mul v17.4S, v7.4S, v11.4S            // ...*..........................
        sqrdmulh v7.4S, v7.4S, v4.4S         // ...*..........................
        mls v17.4S, v7.4S, v28.4S            // ...*..........................
        add v4.4S, v9.4S, v17.4S             // ....*.........................
        sub v6.4S, v9.4S, v17.4S             // ....*.........................
        str q4, [x5, #16]                    // ....*......................... // @slothy:writes=["ntt_x5_16"]
        str q6, [x5, #80]                    // ....*......................... // @slothy:writes=["ntt_x5_80"]

                                              // ------ cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|-----
        // ldp q12, q9, [x7, #0]              // *..............................
        // ldr q7, [x5]                       // *..............................
        // ldr q26, [x5, #64]                 // *..............................
        // mul v17.4S, v26.4S, v12.4S         // .*.............................
        // sqrdmulh v9.4S, v26.4S, v9.4S      // *..............................
        // mls v17.4S, v9.4S, v28.4S          // .*.............................
        // add v12.4S, v7.4S, v17.4S          // .*.............................
        // sub v15.4S, v7.4S, v17.4S          // .*.............................
        // str q12, [x5]                      // ..*............................
        // str q15, [x5, #64]                 // ...*...........................
        // ldp q11, q4, [x7, #32]             // ..*............................
        // ldr q9, [x5, #16]                  // ..*............................
        // ldr q7, [x5, #80]                  // ..*............................
        // mul v17.4S, v7.4S, v11.4S          // ...*...........................
        // sqrdmulh v7.4S, v7.4S, v4.4S       // ...*...........................
        // mls v17.4S, v7.4S, v28.4S          // ...*...........................
        // add v4.4S, v9.4S, v17.4S           // ....*..........................
        // sub v6.4S, v9.4S, v17.4S           // ....*..........................
        // str q4, [x5, #16]                  // ....*..........................
        // str q6, [x5, #80]                  // ....*..........................

        slothy_zone11_end:
    add x5, x5, #32
    add x7, x7, #64
    subs x10, x10, #32
    b.ne .Lwntt_ntt_inverse_32_loop
    add x5, x5, #64
    subs x9, x9, #1
    b.ne .Lwntt_ntt_inverse_32_group
    ret
.Lwntt_ntt_inverse_64:
    mov x5, x3
    mov x9, #16
.Lwntt_ntt_inverse_64_group:
    adr x7, .Lwntt_ntt_inverse_weights_64
    mov x10, #128
.Lwntt_ntt_inverse_64_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone12_begin:
                                             // Instructions:    20
                                             // Expected cycles: 5
                                             // Expected IPC:    4.00
                                             //
                                             // ----- cycle (expected) ------>
                                             // 0                        25
                                             // |------------------------|----
        ldr q7, [x5]                         // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q26, [x5, #128]                  // *............................. // @slothy:reads=["ntt_x5_128"]
        ldp q12, q9, [x7, #0]                // *.............................
        sqrdmulh v9.4S, v26.4S, v9.4S        // *.............................
        mul v17.4S, v26.4S, v12.4S           // .*............................
        mls v17.4S, v9.4S, v28.4S            // .*............................
        ldp q11, q4, [x7, #32]               // .*............................
        sub v15.4S, v7.4S, v17.4S            // .*............................
        add v12.4S, v7.4S, v17.4S            // ..*...........................
        ldr q7, [x5, #144]                   // ..*........................... // @slothy:reads=["ntt_x5_144"]
        ldr q9, [x5, #16]                    // ..*........................... // @slothy:reads=["ntt_x5_16"]
        str q12, [x5]                        // ..*........................... // @slothy:writes=["ntt_x5_0"]
        str q15, [x5, #128]                  // ...*.......................... // @slothy:writes=["ntt_x5_128"]
        mul v17.4S, v7.4S, v11.4S            // ...*..........................
        sqrdmulh v7.4S, v7.4S, v4.4S         // ...*..........................
        mls v17.4S, v7.4S, v28.4S            // ...*..........................
        add v4.4S, v9.4S, v17.4S             // ....*.........................
        sub v6.4S, v9.4S, v17.4S             // ....*.........................
        str q4, [x5, #16]                    // ....*......................... // @slothy:writes=["ntt_x5_16"]
        str q6, [x5, #144]                   // ....*......................... // @slothy:writes=["ntt_x5_144"]

                                              // ------ cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|-----
        // ldp q12, q9, [x7, #0]              // *..............................
        // ldr q7, [x5]                       // *..............................
        // ldr q26, [x5, #128]                // *..............................
        // mul v17.4S, v26.4S, v12.4S         // .*.............................
        // sqrdmulh v9.4S, v26.4S, v9.4S      // *..............................
        // mls v17.4S, v9.4S, v28.4S          // .*.............................
        // add v12.4S, v7.4S, v17.4S          // ..*............................
        // sub v15.4S, v7.4S, v17.4S          // .*.............................
        // str q12, [x5]                      // ..*............................
        // str q15, [x5, #128]                // ...*...........................
        // ldp q11, q4, [x7, #32]             // .*.............................
        // ldr q9, [x5, #16]                  // ..*............................
        // ldr q7, [x5, #144]                 // ..*............................
        // mul v17.4S, v7.4S, v11.4S          // ...*...........................
        // sqrdmulh v7.4S, v7.4S, v4.4S       // ...*...........................
        // mls v17.4S, v7.4S, v28.4S          // ...*...........................
        // add v4.4S, v9.4S, v17.4S           // ....*..........................
        // sub v6.4S, v9.4S, v17.4S           // ....*..........................
        // str q4, [x5, #16]                  // ....*..........................
        // str q6, [x5, #144]                 // ....*..........................

        slothy_zone12_end:
    add x5, x5, #32
    add x7, x7, #64
    subs x10, x10, #32
    b.ne .Lwntt_ntt_inverse_64_loop
    add x5, x5, #128
    subs x9, x9, #1
    b.ne .Lwntt_ntt_inverse_64_group
    ret
.Lwntt_ntt_inverse_128:
    mov x5, x3
    mov x9, #8
.Lwntt_ntt_inverse_128_group:
    adr x7, .Lwntt_ntt_inverse_weights_128
    mov x10, #256
.Lwntt_ntt_inverse_128_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone13_begin:
                                             // Instructions:    20
                                             // Expected cycles: 5
                                             // Expected IPC:    4.00
                                             //
                                             // ----- cycle (expected) ------>
                                             // 0                        25
                                             // |------------------------|----
        ldp q12, q9, [x7, #0]                // *.............................
        ldr q26, [x5, #256]                  // *............................. // @slothy:reads=["ntt_x5_256"]
        ldr q7, [x5]                         // *............................. // @slothy:reads=["ntt_x5_0"]
        sqrdmulh v9.4S, v26.4S, v9.4S        // *.............................
        mul v17.4S, v26.4S, v12.4S           // .*............................
        mls v17.4S, v9.4S, v28.4S            // .*............................
        add v12.4S, v7.4S, v17.4S            // .*............................
        sub v15.4S, v7.4S, v17.4S            // .*............................
        ldp q11, q4, [x7, #32]               // ..*...........................
        ldr q9, [x5, #16]                    // ..*........................... // @slothy:reads=["ntt_x5_16"]
        ldr q7, [x5, #272]                   // ..*........................... // @slothy:reads=["ntt_x5_272"]
        str q12, [x5]                        // ..*........................... // @slothy:writes=["ntt_x5_0"]
        str q15, [x5, #256]                  // ...*.......................... // @slothy:writes=["ntt_x5_256"]
        mul v17.4S, v7.4S, v11.4S            // ...*..........................
        sqrdmulh v7.4S, v7.4S, v4.4S         // ...*..........................
        mls v17.4S, v7.4S, v28.4S            // ...*..........................
        add v4.4S, v9.4S, v17.4S             // ....*.........................
        sub v6.4S, v9.4S, v17.4S             // ....*.........................
        str q4, [x5, #16]                    // ....*......................... // @slothy:writes=["ntt_x5_16"]
        str q6, [x5, #272]                   // ....*......................... // @slothy:writes=["ntt_x5_272"]

                                              // ------ cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|-----
        // ldp q12, q9, [x7, #0]              // *..............................
        // ldr q7, [x5]                       // *..............................
        // ldr q26, [x5, #256]                // *..............................
        // mul v17.4S, v26.4S, v12.4S         // .*.............................
        // sqrdmulh v9.4S, v26.4S, v9.4S      // *..............................
        // mls v17.4S, v9.4S, v28.4S          // .*.............................
        // add v12.4S, v7.4S, v17.4S          // .*.............................
        // sub v15.4S, v7.4S, v17.4S          // .*.............................
        // str q12, [x5]                      // ..*............................
        // str q15, [x5, #256]                // ...*...........................
        // ldp q11, q4, [x7, #32]             // ..*............................
        // ldr q9, [x5, #16]                  // ..*............................
        // ldr q7, [x5, #272]                 // ..*............................
        // mul v17.4S, v7.4S, v11.4S          // ...*...........................
        // sqrdmulh v7.4S, v7.4S, v4.4S       // ...*...........................
        // mls v17.4S, v7.4S, v28.4S          // ...*...........................
        // add v4.4S, v9.4S, v17.4S           // ....*..........................
        // sub v6.4S, v9.4S, v17.4S           // ....*..........................
        // str q4, [x5, #16]                  // ....*..........................
        // str q6, [x5, #272]                 // ....*..........................

        slothy_zone13_end:
    add x5, x5, #32
    add x7, x7, #64
    subs x10, x10, #32
    b.ne .Lwntt_ntt_inverse_128_loop
    add x5, x5, #256
    subs x9, x9, #1
    b.ne .Lwntt_ntt_inverse_128_group
    ret
.Lwntt_ntt_inverse_256:
    mov x5, x3
    mov x9, #4
.Lwntt_ntt_inverse_256_group:
    adr x7, .Lwntt_ntt_inverse_weights_256
    mov x10, #512
.Lwntt_ntt_inverse_256_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone14_begin:
                                             // Instructions:    20
                                             // Expected cycles: 5
                                             // Expected IPC:    4.00
                                             //
                                             // ----- cycle (expected) ------>
                                             // 0                        25
                                             // |------------------------|----
        ldr q7, [x5]                         // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q26, [x5, #512]                  // *............................. // @slothy:reads=["ntt_x5_512"]
        ldp q12, q9, [x7, #0]                // *.............................
        sqrdmulh v9.4S, v26.4S, v9.4S        // *.............................
        mul v17.4S, v26.4S, v12.4S           // .*............................
        mls v17.4S, v9.4S, v28.4S            // .*............................
        add v12.4S, v7.4S, v17.4S            // .*............................
        sub v15.4S, v7.4S, v17.4S            // .*............................
        ldp q11, q4, [x7, #32]               // ..*...........................
        ldr q9, [x5, #16]                    // ..*........................... // @slothy:reads=["ntt_x5_16"]
        ldr q7, [x5, #528]                   // ..*........................... // @slothy:reads=["ntt_x5_528"]
        str q12, [x5]                        // ..*........................... // @slothy:writes=["ntt_x5_0"]
        str q15, [x5, #512]                  // ...*.......................... // @slothy:writes=["ntt_x5_512"]
        mul v17.4S, v7.4S, v11.4S            // ...*..........................
        sqrdmulh v7.4S, v7.4S, v4.4S         // ...*..........................
        mls v17.4S, v7.4S, v28.4S            // ...*..........................
        add v4.4S, v9.4S, v17.4S             // ....*.........................
        sub v6.4S, v9.4S, v17.4S             // ....*.........................
        str q4, [x5, #16]                    // ....*......................... // @slothy:writes=["ntt_x5_16"]
        str q6, [x5, #528]                   // ....*......................... // @slothy:writes=["ntt_x5_528"]

                                              // ------ cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|-----
        // ldp q12, q9, [x7, #0]              // *..............................
        // ldr q7, [x5]                       // *..............................
        // ldr q26, [x5, #512]                // *..............................
        // mul v17.4S, v26.4S, v12.4S         // .*.............................
        // sqrdmulh v9.4S, v26.4S, v9.4S      // *..............................
        // mls v17.4S, v9.4S, v28.4S          // .*.............................
        // add v12.4S, v7.4S, v17.4S          // .*.............................
        // sub v15.4S, v7.4S, v17.4S          // .*.............................
        // str q12, [x5]                      // ..*............................
        // str q15, [x5, #512]                // ...*...........................
        // ldp q11, q4, [x7, #32]             // ..*............................
        // ldr q9, [x5, #16]                  // ..*............................
        // ldr q7, [x5, #528]                 // ..*............................
        // mul v17.4S, v7.4S, v11.4S          // ...*...........................
        // sqrdmulh v7.4S, v7.4S, v4.4S       // ...*...........................
        // mls v17.4S, v7.4S, v28.4S          // ...*...........................
        // add v4.4S, v9.4S, v17.4S           // ....*..........................
        // sub v6.4S, v9.4S, v17.4S           // ....*..........................
        // str q4, [x5, #16]                  // ....*..........................
        // str q6, [x5, #528]                 // ....*..........................

        slothy_zone14_end:
    add x5, x5, #32
    add x7, x7, #64
    subs x10, x10, #32
    b.ne .Lwntt_ntt_inverse_256_loop
    add x5, x5, #512
    subs x9, x9, #1
    b.ne .Lwntt_ntt_inverse_256_group
    ret
.Lwntt_ntt_inverse_512:
    mov x5, x3
    mov x9, #2
.Lwntt_ntt_inverse_512_group:
    adr x7, .Lwntt_ntt_inverse_weights_512
    mov x10, #1024
.Lwntt_ntt_inverse_512_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone15_begin:
                                             // Instructions:    20
                                             // Expected cycles: 5
                                             // Expected IPC:    4.00
                                             //
                                             // ----- cycle (expected) ------>
                                             // 0                        25
                                             // |------------------------|----
        ldr q7, [x5]                         // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q26, [x5, #1024]                 // *............................. // @slothy:reads=["ntt_x5_1024"]
        ldp q12, q9, [x7, #0]                // *.............................
        sqrdmulh v9.4S, v26.4S, v9.4S        // *.............................
        mul v17.4S, v26.4S, v12.4S           // .*............................
        mls v17.4S, v9.4S, v28.4S            // .*............................
        add v12.4S, v7.4S, v17.4S            // .*............................
        sub v15.4S, v7.4S, v17.4S            // .*............................
        ldp q11, q4, [x7, #32]               // ..*...........................
        ldr q9, [x5, #16]                    // ..*........................... // @slothy:reads=["ntt_x5_16"]
        ldr q7, [x5, #1040]                  // ..*........................... // @slothy:reads=["ntt_x5_1040"]
        str q12, [x5]                        // ..*........................... // @slothy:writes=["ntt_x5_0"]
        str q15, [x5, #1024]                 // ...*.......................... // @slothy:writes=["ntt_x5_1024"]
        mul v17.4S, v7.4S, v11.4S            // ...*..........................
        sqrdmulh v7.4S, v7.4S, v4.4S         // ...*..........................
        mls v17.4S, v7.4S, v28.4S            // ...*..........................
        add v4.4S, v9.4S, v17.4S             // ....*.........................
        sub v6.4S, v9.4S, v17.4S             // ....*.........................
        str q4, [x5, #16]                    // ....*......................... // @slothy:writes=["ntt_x5_16"]
        str q6, [x5, #1040]                  // ....*......................... // @slothy:writes=["ntt_x5_1040"]

                                              // ------ cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|-----
        // ldp q12, q9, [x7, #0]              // *..............................
        // ldr q7, [x5]                       // *..............................
        // ldr q26, [x5, #1024]               // *..............................
        // mul v17.4S, v26.4S, v12.4S         // .*.............................
        // sqrdmulh v9.4S, v26.4S, v9.4S      // *..............................
        // mls v17.4S, v9.4S, v28.4S          // .*.............................
        // add v12.4S, v7.4S, v17.4S          // .*.............................
        // sub v15.4S, v7.4S, v17.4S          // .*.............................
        // str q12, [x5]                      // ..*............................
        // str q15, [x5, #1024]               // ...*...........................
        // ldp q11, q4, [x7, #32]             // ..*............................
        // ldr q9, [x5, #16]                  // ..*............................
        // ldr q7, [x5, #1040]                // ..*............................
        // mul v17.4S, v7.4S, v11.4S          // ...*...........................
        // sqrdmulh v7.4S, v7.4S, v4.4S       // ...*...........................
        // mls v17.4S, v7.4S, v28.4S          // ...*...........................
        // add v4.4S, v9.4S, v17.4S           // ....*..........................
        // sub v6.4S, v9.4S, v17.4S           // ....*..........................
        // str q4, [x5, #16]                  // ....*..........................
        // str q6, [x5, #1040]                // ....*..........................

        slothy_zone15_end:
    add x5, x5, #32
    add x7, x7, #64
    subs x10, x10, #32
    b.ne .Lwntt_ntt_inverse_512_loop
    add x5, x5, #1024
    subs x9, x9, #1
    b.ne .Lwntt_ntt_inverse_512_group
    ret
.Lwntt_ntt_inverse_1024:
    mov x5, x3
    mov x9, #1
.Lwntt_ntt_inverse_1024_group:
    adr x7, .Lwntt_ntt_inverse_weights_1024
    mov x10, #2048
.Lwntt_ntt_inverse_1024_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone16_begin:
                                               // Instructions:    26
                                               // Expected cycles: 6
                                               // Expected IPC:    4.33
                                               //
                                               // ----- cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|----
        ldr q26, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q14, [x5, #2048]                   // *............................. // @slothy:reads=["ntt_x5_2048"]
        ldp q7, q25, [x7, #0]                  // *.............................
        mul v17.4S, v26.4S, v30.4S             // *.............................
        sqrdmulh v15.4S, v26.4S, v31.4S        // .*............................
        sqrdmulh v25.4S, v14.4S, v25.4S        // .*............................
        mul v9.4S, v14.4S, v7.4S               // .*............................
        mls v17.4S, v15.4S, v28.4S             // .*............................
        mls v9.4S, v25.4S, v28.4S              // ..*...........................
        ldp q2, q26, [x7, #32]                 // ..*...........................
        ldr q4, [x5, #2064]                    // ..*........................... // @slothy:reads=["ntt_x5_2064"]
        ldr q7, [x5, #16]                      // ..*........................... // @slothy:reads=["ntt_x5_16"]
        add v25.4S, v17.4S, v9.4S              // ...*..........................
        sub v15.4S, v17.4S, v9.4S              // ...*..........................
        str q25, [x5]                          // ...*.......................... // @slothy:writes=["ntt_x5_0"]
        str q15, [x5, #2048]                   // ...*.......................... // @slothy:writes=["ntt_x5_2048"]
        mul v17.4S, v7.4S, v30.4S              // ....*.........................
        sqrdmulh v6.4S, v7.4S, v31.4S          // ....*.........................
        sqrdmulh v15.4S, v4.4S, v26.4S         // ....*.........................
        mul v9.4S, v4.4S, v2.4S                // ....*.........................
        mls v17.4S, v6.4S, v28.4S              // .....*........................
        mls v9.4S, v15.4S, v28.4S              // .....*........................
        add v12.4S, v17.4S, v9.4S              // .....*........................
        sub v7.4S, v17.4S, v9.4S               // .....*........................
        str q12, [x5, #16]                     // ......*....................... // @slothy:writes=["ntt_x5_16"]
        str q7, [x5, #2064]                    // ......*....................... // @slothy:writes=["ntt_x5_2064"]

                                                // ------ cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|-----
        // ldp q7, q25, [x7, #0]                // *..............................
        // ldr q26, [x5]                        // *..............................
        // ldr q14, [x5, #2048]                 // *..............................
        // mul v17.4S, v26.4S, v30.4S           // *..............................
        // sqrdmulh v15.4S, v26.4S, v31.4S      // .*.............................
        // mls v17.4S, v15.4S, v28.4S           // .*.............................
        // mul v9.4S, v14.4S, v7.4S             // .*.............................
        // sqrdmulh v25.4S, v14.4S, v25.4S      // .*.............................
        // mls v9.4S, v25.4S, v28.4S            // ..*............................
        // add v25.4S, v17.4S, v9.4S            // ...*...........................
        // sub v15.4S, v17.4S, v9.4S            // ...*...........................
        // str q25, [x5]                        // ...*...........................
        // str q15, [x5, #2048]                 // ...*...........................
        // ldp q2, q26, [x7, #32]               // ..*............................
        // ldr q7, [x5, #16]                    // ..*............................
        // ldr q4, [x5, #2064]                  // ..*............................
        // mul v17.4S, v7.4S, v30.4S            // ....*..........................
        // sqrdmulh v6.4S, v7.4S, v31.4S        // ....*..........................
        // mls v17.4S, v6.4S, v28.4S            // .....*.........................
        // mul v9.4S, v4.4S, v2.4S              // ....*..........................
        // sqrdmulh v15.4S, v4.4S, v26.4S       // ....*..........................
        // mls v9.4S, v15.4S, v28.4S            // .....*.........................
        // add v12.4S, v17.4S, v9.4S            // .....*.........................
        // sub v7.4S, v17.4S, v9.4S             // .....*.........................
        // str q12, [x5, #16]                   // ......*........................
        // str q7, [x5, #2064]                  // ......*........................

        slothy_zone16_end:
    add x5, x5, #32
    add x7, x7, #64
    subs x10, x10, #32
    b.ne .Lwntt_ntt_inverse_1024_loop
    add x5, x5, #2048
    subs x9, x9, #1
    b.ne .Lwntt_ntt_inverse_1024_group
    ret
.Lwntt_lift:
    mov x5, x3
    mov x6, x13
    mov x7, x0
    mov x9, #128
    mov x10, #0
    adr x8, .Lwntt_lift_constants
    ldp q24, q25, [x8]
.Lwntt_lift_loop:
    ldr q0, [x5], #16
    ldp q3, q4, [x6], #32
    sxtl v1.2d, v0.2s
    sxtl2 v2.2d, v0.4s
    scvtf v1.2d, v1.2d
    scvtf v2.2d, v2.2d
    fmul v3.2d, v3.2d, v24.2d
    fmul v4.2d, v4.2d, v24.2d
    fsub v3.2d, v3.2d, v1.2d
    fsub v4.2d, v4.2d, v2.2d
    fmul v3.2d, v3.2d, v25.2d
    fmul v4.2d, v4.2d, v25.2d
    fcvtns v3.2d, v3.2d
    fcvtns v4.2d, v4.2d
    xtn v5.2s, v3.2d
    xtn2 v5.4s, v4.2d
    shrn v6.2s, v3.2d, #32
    shrn2 v6.4s, v4.2d, #32
    umull v7.2d, v5.2s, v28.2s
    umull2 v16.2d, v5.4s, v28.4s
    saddw v7.2d, v7.2d, v0.2s
    saddw2 v16.2d, v16.2d, v0.4s
    smull v17.2d, v6.2s, v28.2s
    smull2 v18.2d, v6.4s, v28.4s
    uzp1 v19.2d, v7.2d, v16.2d
    uzp2 v20.2d, v7.2d, v16.2d
    uzp1 v21.2d, v17.2d, v18.2d
    uzp2 v22.2d, v17.2d, v18.2d
    add v20.2d, v20.2d, v21.2d
    ssra v20.2d, v19.2d, #32
    ssra v22.2d, v20.2d, #32
    sli v19.2d, v20.2d, #32
    mov x11, v19.d[0]
    mov x12, v22.d[0]
    add x12, x12, x10, asr #63
    adds x11, x11, x10
    adc x10, x12, xzr
    str x11, [x7], #8
    mov x11, v19.d[1]
    mov x12, v22.d[1]
    add x12, x12, x10, asr #63
    adds x11, x11, x10
    adc x10, x12, xzr
    str x11, [x7], #8
    subs x9, x9, #1
    b.ne .Lwntt_lift_loop
    mov x13, x1
    mov x14, x2
    dup v30.4s, w16
    dup v31.4s, w15
    mov x9, #128
.Lwntt_lift_high_loop:
    ldr q0, [x5], #16
    ldp q3, q4, [x6], #32
    sxtl v1.2d, v0.2s
    sxtl2 v2.2d, v0.4s
    scvtf v1.2d, v1.2d
    scvtf v2.2d, v2.2d
    fmul v3.2d, v3.2d, v24.2d
    fmul v4.2d, v4.2d, v24.2d
    fsub v3.2d, v3.2d, v1.2d
    fsub v4.2d, v4.2d, v2.2d
    fmul v3.2d, v3.2d, v25.2d
    fmul v4.2d, v4.2d, v25.2d
    fcvtns v3.2d, v3.2d
    fcvtns v4.2d, v4.2d
    xtn v5.2s, v3.2d
    xtn2 v5.4s, v4.2d
    shrn v6.2s, v3.2d, #32
    shrn2 v6.4s, v4.2d, #32
    umull v7.2d, v5.2s, v28.2s
    umull2 v16.2d, v5.4s, v28.4s
    saddw v7.2d, v7.2d, v0.2s
    saddw2 v16.2d, v16.2d, v0.4s
    smull v17.2d, v6.2s, v28.2s
    smull2 v18.2d, v6.4s, v28.4s
    ldr q19, [x13], #16
    ldr q20, [x14], #16
    and v19.16b, v19.16b, v30.16b
    and v20.16b, v20.16b, v31.16b
    uaddw v7.2d, v7.2d, v19.2s
    uaddw v7.2d, v7.2d, v20.2s
    uaddw2 v16.2d, v16.2d, v19.4s
    uaddw2 v16.2d, v16.2d, v20.4s
    uzp1 v19.2d, v7.2d, v16.2d
    uzp2 v20.2d, v7.2d, v16.2d
    uzp1 v21.2d, v17.2d, v18.2d
    uzp2 v22.2d, v17.2d, v18.2d
    add v20.2d, v20.2d, v21.2d
    ssra v20.2d, v19.2d, #32
    ssra v22.2d, v20.2d, #32
    sli v19.2d, v20.2d, #32
    mov x11, v19.d[0]
    mov x12, v22.d[0]
    add x12, x12, x10, asr #63
    adds x11, x11, x10
    adc x10, x12, xzr
    str x11, [x7], #8
    mov x11, v19.d[1]
    mov x12, v22.d[1]
    add x12, x12, x10, asr #63
    adds x11, x11, x10
    adc x10, x12, xzr
    str x11, [x7], #8
    subs x9, x9, #1
    b.ne .Lwntt_lift_high_loop
    ret
.Lwntt_return:
    add sp, sp, #6, lsl #12
    msr fpsr, x20
    msr fpcr, x19
    isb
    ldp d14, d15, [sp, #48]
    ldp d12, d13, [sp, #32]
    ldp d10, d11, [sp, #16]
    ldp d8, d9, [sp], #64
    ldp x19, x20, [sp], #16
    ldr x30, [sp], #16
    ret
.size mul16384, .-mul16384

.section .rodata
.p2align 4
.Lwntt_constants:
    .word 67104769, 67104769, 67104769, 67104769
    .word 4244639745, 4244639745, 4244639745, 4244639745
    .word 4194304, 4194304, 4194304, 4194304
    .word 134225918, 134225918, 134225918, 134225918
.Lwntt_lift_constants:
    .quad 0x3f60000000000000, 0x3f60000000000000
    .quad 0x3e50003ffcffe400, 0x3e50003ffcffe400
.Lwntt_twist_weights:
    .quad 0x3ff0000000000000, 0x3feffff621621d02, 0x0000000000000000, 0x3f6921f8becca4ba
    .quad 0x3fefffd8858e8a92, 0x3fefffa72c978c4f, 0x3f7921f0fe670071, 0x3f82d96b0e509703
    .quad 0x3fefff62169b92db, 0x3fefff0943c53bd1, 0x3f8921d1fcdec784, 0x3f8f6a296ab997cb
    .quad 0x3feffe9cb44b51a1, 0x3feffe1c6870cb77, 0x3f92d936bbe30efd, 0x3f95fd4d21fab226
    .quad 0x3feffd886084cd0d, 0x3feffce09ce2a679, 0x3f992155f7a3667e, 0x3f9c454f4ce53b1d
    .quad 0x3feffc251df1d3f8, 0x3feffb55e425fdae, 0x3f9f693731d1cf01, 0x3fa14685db42c17f
    .quad 0x3feffa72effef75d, 0x3feff97c4208c014, 0x3fa2d865759455cd, 0x3fa46a396ff86179
    .quad 0x3feff871dadb81df, 0x3feff753bb1b9164, 0x3fa5fc00d290cd43, 0x3fa78dbaa5874686
    .quad 0x3feff621e3796d7e, 0x3feff4dc54b1bed3, 0x3fa91f65f10dd814, 0x3faab101bd5f8317
    .quad 0x3feff3830f8d575c, 0x3feff21614e131ed, 0x3fac428d12c0d7e3, 0x3fadd406f9808ec9
    .quad 0x3feff095658e71ad, 0x3fefef0102826191, 0x3faf656e79f820e0, 0x3fb07b614e463064
    .quad 0x3fefed58ecb673c4, 0x3fefeb9d2530410f, 0x3fb1440134d709b3, 0x3fb20c9674ed444d
    .quad 0x3fefe9cdad01883a, 0x3fefe7ea85482d60, 0x3fb2d52092ce19f6, 0x3fb39d9f12c5a299
    .quad 0x3fefe5f3af2e3940, 0x3fefe3e92be9d886, 0x3fb4661179272096, 0x3fb52e774a4d4d0a
    .quad 0x3fefe1cafcbd5b09, 0x3fefdf9922f73307, 0x3fb5f6d00a9aa419, 0x3fb6bf1b3e79b129
    .quad 0x3fefdd539ff1f456, 0x3fefdafa7514538c, 0x3fb787586a5d5b21, 0x3fb84f8712c130a1
    .quad 0x3fefd88da3d12526, 0x3fefd60d2da75c9e, 0x3fb917a6bc29b42c, 0x3fb9dfb6eb24a85c
    .quad 0x3fefd37914220b84, 0x3fefd0d158d86087, 0x3fbaa7b724495c03, 0x3fbb6fa6ec38f64c
    .quad 0x3fefce15fd6da67b, 0x3fefcb4703914354, 0x3fbc3785c79ec2d5, 0x3fbcff533b307dc1
    .quad 0x3fefc8646cfeb721, 0x3fefc56e3b7d9af6, 0x3fbdc70ecbae9fc9, 0x3fbe8eb7fde4aa3f
    .quad 0x3fefc26470e19fd3, 0x3fefbf470f0a8d88, 0x3fbf564e56a9730e, 0x3fc00ee8ad6fb85b
    .quad 0x3fefbc1617e44186, 0x3fefb8d18d66adb7, 0x3fc072a047ba831d, 0x3fc0d64dbcb26786
    .quad 0x3fefb5797195d741, 0x3fefb20dc681d54d, 0x3fc139f0cedaf577, 0x3fc19d8940be24e7
    .quad 0x3fefae8e8e46cfbb, 0x3fefaafbcb0cfddc, 0x3fc20116d4ec7bcf, 0x3fc264994dfd3409
    .quad 0x3fefa7557f08a517, 0x3fefa39bac7a1791, 0x3fc2c8106e8e613a, 0x3fc32b7bf94516a7
    .quad 0x3fef9fce55adb2c8, 0x3fef9bed7cfbde29, 0x3fc38edbb0cd8d14, 0x3fc3f22f57db4893
    .quad 0x3fef97f924c9099b, 0x3fef93f14f85ac08, 0x3fc45576b1293e5a, 0x3fc4b8b17f79fa88
    .quad 0x3fef8fd5ffae41db, 0x3fef8ba737cb4b78, 0x3fc51bdf8597c5f2, 0x3fc57f008654cbde
    .quad 0x3fef8764fa714ba9, 0x3fef830f4a40c60c, 0x3fc5e214448b3fc6, 0x3fc6451a831d830d
    .quad 0x3fef7ea629e63d6e, 0x3fef7a299c1a322a, 0x3fc6a81304f64ab2, 0x3fc70afd8d08c4ff
    .quad 0x3fef7599a3a12077, 0x3fef70f6434b7eb7, 0x3fc76dd9de50bf31, 0x3fc7d0a7bbd2cb1c
    .quad 0x3fef6c3f7df5bbb7, 0x3fef677556883cee, 0x3fc83366e89c64c6, 0x3fc8961727c41804
    .quad 0x3fef6297cff75cb0, 0x3fef5da6ed43685d, 0x3fc8f8b83c69a60b, 0x3fc95b49e9b62afa
    .quad 0x3fef58a2b1789e84, 0x3fef538b1faf2d07, 0x3fc9bdcbf2dc4366, 0x3fca203e1b1831da
    .quad 0x3fef4e603b0b2f2d, 0x3fef492206bcabb4, 0x3fca82a025b00451, 0x3fcae4f1d5f3b9ab
    .quad 0x3fef43d085ff92dd, 0x3fef3e6bbc1bbc65, 0x3fcb4732ef3d6722, 0x3fcba96334f15dad
    .quad 0x3fef38f3ac64e589, 0x3fef33685a3aaef0, 0x3fcc0b826a7e4f63, 0x3fcc6d90535d74dd
    .quad 0x3fef2dc9c9089a9d, 0x3fef2817fc4609ce, 0x3fcccf8cb312b286, 0x3fcd31774d2cbdee
    .quad 0x3fef2252f7763ada, 0x3fef1c7abe284708, 0x3fcd934fe5454311, 0x3fcdf5163f01099a
    .quad 0x3fef168f53f7205d, 0x3fef1090bc898f5f, 0x3fce56ca1e101a1b, 0x3fceb86b462de348
    .quad 0x3fef0a7efb9230d7, 0x3fef045a14cf738c, 0x3fcf19f97b215f1b, 0x3fcf7b7480bd3802
    .quad 0x3feefe220c0b95ec, 0x3feef7d6e51ca3c0, 0x3fcfdcdc1adfedf9, 0x3fd01f1806b9fdd2
    .quad 0x3feef178a3e473c2, 0x3feeeb074c50a544, 0x3fd04fb80e37fdae, 0x3fd0804e05eb661e
    .quad 0x3feee482e25a9dbc, 0x3feeddeb6a078651, 0x3fd0b0d9cfdbdb90, 0x3fd0e15b4e1749ce
    .quad 0x3feed740e7684963, 0x3feed0835e999009, 0x3fd111d262b1f677, 0x3fd1423eefc69378
    .quad 0x3feec9b2d3c3bf84, 0x3feec2cf4b1af6b2, 0x3fd172a0d7765177, 0x3fd1a2f7fbe8f243
    .quad 0x3feebbd8c8df0b74, 0x3feeb4cf515b8811, 0x3fd1d3443f4cdb3e, 0x3fd2038583d727be
    .quad 0x3feeadb2e8e7a88e, 0x3feea68393e65800, 0x3fd233bbabc3bb71, 0x3fd263e6995554ba
    .quad 0x3fee9f4156c62dda, 0x3fee97ec36016b30, 0x3fd294062ed59f06, 0x3fd2c41a4e954520
    .quad 0x3fee9084361df7f2, 0x3fee89095bad6025, 0x3fd2f422daec0387, 0x3fd3241fb638baaf
    .quad 0x3fee817bab4cd10d, 0x3fee79db29a5165a, 0x3fd35410c2e18152, 0x3fd383f5e353b6ab
    .quad 0x3fee7227db6a9744, 0x3fee6a61c55d53a7, 0x3fd3b3cefa0414b7, 0x3fd3e39be96ec271
    .quad 0x3fee6288ec48e112, 0x3fee5a9d550467d3, 0x3fd4135c94176601, 0x3fd44310dc8936f0
    .quad 0x3fee529f04729ffc, 0x3fee4a8dff81ce5e, 0x3fd472b8a5571054, 0x3fd4a253d11b82f3
    .quad 0x3fee426a4b2bc17e, 0x3fee3a33ec75ce85, 0x3fd4d1e24278e76a, 0x3fd50163dc197048
    .quad 0x3fee31eae870ce25, 0x3fee298f4439197a, 0x3fd530d880af3c24, 0x3fd5604012f467b4
    .quad 0x3fee212104f686e5, 0x3fee18a02fdc66d9, 0x3fd58f9a75ab1fdd, 0x3fd5bee78b9db3b6
    .quad 0x3fee100cca2980ac, 0x3fee0766d9280f54, 0x3fd5ee27379ea693, 0x3fd61d595c88c202
    .quad 0x3fedfeae622dbe2b, 0x3fedf5e36a9ba59c, 0x3fd64c7ddd3f27c6, 0x3fd67b949cad63cb
    .quad 0x3feded05f7de47da, 0x3fede4160f6d8d81, 0x3fd6aa9d7dc77e17, 0x3fd6d998638a0cb6
    .quad 0x3feddb13b6ccc23c, 0x3fedd1fef38a915a, 0x3fd7088530fa459f, 0x3fd73763c9261092
    .quad 0x3fedc8d7cb410260, 0x3fedbf9e4395759a, 0x3fd766340f2418f6, 0x3fd794f5e613dfae
    .quad 0x3fedb6526238a09b, 0x3fedacf42ce68ab9, 0x3fd7c3a9311dcce7, 0x3fd7f24dd37341e4
    .quad 0x3feda383a9668988, 0x3fed9a00dd8b3d46, 0x3fd820e3b04eaac4, 0x3fd84f6aaaf3903f
    .quad 0x3fed906bcf328d46, 0x3fed86c48445a44f, 0x3fd87de2a6aea963, 0x3fd8ac4b86d5ed44
    .quad 0x3fed7d0b02b8ecf9, 0x3fed733f508c0dff, 0x3fd8daa52ec8a4b0, 0x3fd908ef81ef7bd1
    .quad 0x3fed696173c9e68b, 0x3fed5f7172888a7f, 0x3fd9372a63bc93d7, 0x3fd96555b7ab948f
    .quad 0x3fed556f52e93eb1, 0x3fed4b5b1b187524, 0x3fd993716141bdff, 0x3fd9c17d440df9f2
    .quad 0x3fed4134d14dc93a, 0x3fed36fc7bcbfbdc, 0x3fd9ef7943a8ed8a, 0x3fda1d6543b50ac0
    .quad 0x3fed2cb220e0ef9f, 0x3fed2255c6e5a4e1, 0x3fda4b4127dea1e5, 0x3fda790cd3dbf31b
    .quad 0x3fed17e7743e35dc, 0x3fed0d672f59d2b9, 0x3fdaa6c82b6d3fca, 0x3fdad473125cdc09
    .quad 0x3fed02d4feb2bd92, 0x3fecf830e8ce467b, 0x3fdb020d6c7f4009, 0x3fdb2f971db31972
    .quad 0x3feced7af43cc773, 0x3fece2b32799a060, 0x3fdb5d1009e15cc0, 0x3fdb8a7814fd5693
    .quad 0x3fecd7d9898b32f6, 0x3fecccee20c2dea0, 0x3fdbb7cf2304bd01, 0x3fdbe51517ffc0d9
    .quad 0x3fecc1f0f3fcfc5c, 0x3fecb6e20a00da99, 0x3fdc1249d8011ee7, 0x3fdc3f6d47263129
    .quad 0x3fecabc169a0b900, 0x3feca08f19b9c449, 0x3fdc6c7f4997000b, 0x3fdc997fc3865389
    .quad 0x3fec954b213411f5, 0x3fec89f587029c13, 0x3fdcc66e9931c45e, 0x3fdcf34baee1cd21
    .quad 0x3fec7e8e52233cf3, 0x3fec7315899eaad7, 0x3fdd2016e8e9db5b, 0x3fdd4cd02ba8609d
    .quad 0x3fec678b3488739b, 0x3fec5bef59fef85a, 0x3fdd79775b86e389, 0x3fdda60c5cfa10d9
    .quad 0x3fec5042012b6907, 0x3fec44833141c004, 0x3fddd28f1481cc58, 0x3fddfeff66a941de
    .quad 0x3fec38b2f180bdb1, 0x3fec2cd14931e3f1, 0x3fde2b5d3806f63b, 0x3fde57a86d3cd825
    .quad 0x3fec20de3fa971b0, 0x3fec14d9dc465e57, 0x3fde83e0eaf85114, 0x3fdeb00695f25620
    .quad 0x3fec08c426725549, 0x3febfc9d25a1b147, 0x3fdedc1952ef78d6, 0x3fdf081906bff7fe
    .quad 0x3febf064e15377dd, 0x3febe41b611154c1, 0x3fdf3405963fd067, 0x3fdf5fdee656cda3
    .quad 0x3febd7c0ac6f952a, 0x3febcb54cb0d2327, 0x3fdf8ba4dbf89aba, 0x3fdfb7575c24d2de
    .quad 0x3febbed7c49380ea, 0x3febb249a0b6c40d, 0x3fdfe2f64be71210, 0x3fe00740c82b82e1
    .quad 0x3feba5aa673590d2, 0x3feb98fa1fd9155e, 0x3fe01cfc874c3eb7, 0x3fe032ae55edbd96
    .quad 0x3feb8c38d27504e9, 0x3feb7f6686e792e9, 0x3fe0485626ae221a, 0x3fe05df3ec31b8b7
    .quad 0x3feb728345196e3e, 0x3feb658f14fdbc47, 0x3fe073879922ffee, 0x3fe089112032b08c
    .quad 0x3feb5889fe921405, 0x3feb4b7409de7925, 0x3fe09e907417c5e1, 0x3fe0b405878f85ec
    .quad 0x3feb3e4d3ef55712, 0x3feb3115a5f37bf3, 0x3fe0c9704d5d898f, 0x3fe0ded0b84bc4b6
    .quad 0x3feb23cd470013b4, 0x3feb16742a4ca2f5, 0x3fe0f426bb2a8e7e, 0x3fe1097248d0a957
    .quad 0x3feb090a58150200, 0x3feafb8fd89f57b6, 0x3fe11eb3541b4b23, 0x3fe133e9cfee254f
    .quad 0x3feaee04b43c1474, 0x3feae068f345ecef, 0x3fe14915af336ceb, 0x3fe15e36e4dbe2bc
    .quad 0x3fead2bc9e21d511, 0x3feac4ffbd3efac8, 0x3fe1734d63dedb49, 0x3fe188591f3a46e5
    .quad 0x3feab7325916c0d4, 0x3feaa9547a2cb98e, 0x3fe19d5a09f2b9b8, 0x3fe1b250171373bf
    .quad 0x3fea9b66290ea1a3, 0x3fea8d676e545ad2, 0x3fe1c73b39ae68c8, 0x3fe1dc1b64dc4872
    .quad 0x3fea7f58529fe69d, 0x3fea7138de9d60f5, 0x3fe1f0f08bbc861b, 0x3fe205baa17560d6
    .quad 0x3fea63091b02fae2, 0x3fea54c91090f523, 0x3fe21a799933eb59, 0x3fe22f2d662c13e2
    .quad 0x3fea4678c8119ac8, 0x3fea38184a593bc6, 0x3fe243d5fb98ac1f, 0x3fe258734cbb7110
    .quad 0x3fea29a7a0462782, 0x3fea1b26d2c0a75e, 0x3fe26d054cdd12df, 0x3fe2818bef4d3cba
    .quad 0x3fea0c95eabaf937, 0x3fe9fdf4f13149de, 0x3fe2960727629ca8, 0x3fe2aa76e87aeb58
    .quad 0x3fe9ef43ef29af94, 0x3fe9e082edb42472, 0x3fe2bedb25faf3ea, 0x3fe2d333d34e9bb8
    .quad 0x3fe9d1b1f5ea80d5, 0x3fe9c2d110f075c2, 0x3fe2e780e3e8ea17, 0x3fe2fbc24b441015
    .quad 0x3fe9b3e047f38741, 0x3fe9a4dfa42b06b2, 0x3fe30ff7fce17035, 0x3fe32421ec49a61f
    .quad 0x3fe995cf2ed80d22, 0x3fe986aef1457594, 0x3fe338400d0c8e57, 0x3fe34c5252c14de1
    .quad 0x3fe9777ef4c7d742, 0x3fe9683f42bd7fe1, 0x3fe36058b10659f3, 0x3fe374531b817f8d
    .quad 0x3fe958efe48e6dd7, 0x3fe94990e3ac4a6c, 0x3fe3884185dfeb22, 0x3fe39c23e3d63029
    .quad 0x3fe93a22499263fb, 0x3fe92aa41fc5a815, 0x3fe3affa292050b9, 0x3fe3c3c44981c518
    .quad 0x3fe91b166fd49da2, 0x3fe90b7943575efe, 0x3fe3d78238c58344, 0x3fe3eb33eabe0680
    .quad 0x3fe8fbcca3ef940d, 0x3fe8ec109b486c49, 0x3fe3fed9534556d4, 0x3fe41272663d108c
    .quad 0x3fe8dc45331698cc, 0x3fe8cc6a75184655, 0x3fe425ff178e6bb1, 0x3fe4397f5b2a4380
    .quad 0x3fe8bc806b151741, 0x3fe8ac871ede1d88, 0x3fe44cf325091dd6, 0x3fe4605a692b32a2
    .quad 0x3fe89c7e9a4dd4aa, 0x3fe88c66e7481ba1, 0x3fe473b51b987347, 0x3fe48703306091ff
    .quad 0x3fe87c400fba2ebf, 0x3fe86c0a1d9aa195, 0x3fe49a449b9b0939, 0x3fe4ad79516722f1
    .quad 0x3fe85bc51ae958cc, 0x3fe84b7111af83fa, 0x3fe4c0a145ec0004, 0x3fe4d3bc6d589f7f
    .quad 0x3fe83b0e0bff976e, 0x3fe82a9c13f545ff, 0x3fe4e6cabbe3e5e9, 0x3fe4f9cc25cca486
    .quad 0x3fe81a1b33b57acc, 0x3fe8098b756e52fa, 0x3fe50cc09f59a09b, 0x3fe51fa81cd99aa6
    .quad 0x3fe7f8ece3571771, 0x3fe7e83f87b03686, 0x3fe5328292a35596, 0x3fe5454ff5159dfc
    .quad 0x3fe7d7836cc33db2, 0x3fe7c6b89ce2d333, 0x3fe5581038975137, 0x3fe56ac35197649f
    .quad 0x3fe7b5df226aafaf, 0x3fe7a4f707bf97d2, 0x3fe57d69348ceca0, 0x3fe59001d5f723df
    .quad 0x3fe79400574f55e5, 0x3fe782fb1b90b35b, 0x3fe5a28d2a5d7250, 0x3fe5b50b264f7448
    .quad 0x3fe771e75f037261, 0x3fe760c52c304764, 0x3fe5c77bbe65018c, 0x3fe5d9dee73e345c
    .quad 0x3fe74f948da8d28d, 0x3fe73e558e079942, 0x3fe5ec3495837074, 0x3fe5fe7cbde56a10
    .quad 0x3fe72d0837efff96, 0x3fe71bac960e41bf, 0x3fe610b7551d2cdf, 0x3fe622e44fec22ff
    .quad 0x3fe70a42b3176d7a, 0x3fe6f8ca99c95b75, 0x3fe63503a31c1be9, 0x3fe64715437f535b
    .quad 0x3fe6e74454eaa8af, 0x3fe6d5afef4aafcd, 0x3fe6591925f0783d, 0x3fe66b0f3f52b386
    .quad 0x3fe6c40d73c18275, 0x3fe6b25ced2fe29c, 0x3fe67cf78491af10, 0x3fe68ed1eaa19c71
    .quad 0x3fe6a09e667f3bcd, 0x3fe68ed1eaa19c71, 0x3fe6a09e667f3bcd, 0x3fe6b25ced2fe29c
    .quad 0x3fe67cf78491af10, 0x3fe66b0f3f52b386, 0x3fe6c40d73c18275, 0x3fe6d5afef4aafcd
    .quad 0x3fe6591925f0783d, 0x3fe64715437f535b, 0x3fe6e74454eaa8af, 0x3fe6f8ca99c95b75
    .quad 0x3fe63503a31c1be9, 0x3fe622e44fec22ff, 0x3fe70a42b3176d7a, 0x3fe71bac960e41bf
    .quad 0x3fe610b7551d2cdf, 0x3fe5fe7cbde56a10, 0x3fe72d0837efff96, 0x3fe73e558e079942
    .quad 0x3fe5ec3495837074, 0x3fe5d9dee73e345c, 0x3fe74f948da8d28d, 0x3fe760c52c304764
    .quad 0x3fe5c77bbe65018c, 0x3fe5b50b264f7448, 0x3fe771e75f037261, 0x3fe782fb1b90b35b
    .quad 0x3fe5a28d2a5d7250, 0x3fe59001d5f723df, 0x3fe79400574f55e5, 0x3fe7a4f707bf97d2
    .quad 0x3fe57d69348ceca0, 0x3fe56ac35197649f, 0x3fe7b5df226aafaf, 0x3fe7c6b89ce2d333
    .quad 0x3fe5581038975137, 0x3fe5454ff5159dfc, 0x3fe7d7836cc33db2, 0x3fe7e83f87b03686
    .quad 0x3fe5328292a35596, 0x3fe51fa81cd99aa6, 0x3fe7f8ece3571771, 0x3fe8098b756e52fa
    .quad 0x3fe50cc09f59a09b, 0x3fe4f9cc25cca486, 0x3fe81a1b33b57acc, 0x3fe82a9c13f545ff
    .quad 0x3fe4e6cabbe3e5e9, 0x3fe4d3bc6d589f7f, 0x3fe83b0e0bff976e, 0x3fe84b7111af83fa
    .quad 0x3fe4c0a145ec0004, 0x3fe4ad79516722f1, 0x3fe85bc51ae958cc, 0x3fe86c0a1d9aa195
    .quad 0x3fe49a449b9b0939, 0x3fe48703306091ff, 0x3fe87c400fba2ebf, 0x3fe88c66e7481ba1
    .quad 0x3fe473b51b987347, 0x3fe4605a692b32a2, 0x3fe89c7e9a4dd4aa, 0x3fe8ac871ede1d88
    .quad 0x3fe44cf325091dd6, 0x3fe4397f5b2a4380, 0x3fe8bc806b151741, 0x3fe8cc6a75184655
    .quad 0x3fe425ff178e6bb1, 0x3fe41272663d108c, 0x3fe8dc45331698cc, 0x3fe8ec109b486c49
    .quad 0x3fe3fed9534556d4, 0x3fe3eb33eabe0680, 0x3fe8fbcca3ef940d, 0x3fe90b7943575efe
    .quad 0x3fe3d78238c58344, 0x3fe3c3c44981c518, 0x3fe91b166fd49da2, 0x3fe92aa41fc5a815
    .quad 0x3fe3affa292050b9, 0x3fe39c23e3d63029, 0x3fe93a22499263fb, 0x3fe94990e3ac4a6c
    .quad 0x3fe3884185dfeb22, 0x3fe374531b817f8d, 0x3fe958efe48e6dd7, 0x3fe9683f42bd7fe1
    .quad 0x3fe36058b10659f3, 0x3fe34c5252c14de1, 0x3fe9777ef4c7d742, 0x3fe986aef1457594
    .quad 0x3fe338400d0c8e57, 0x3fe32421ec49a61f, 0x3fe995cf2ed80d22, 0x3fe9a4dfa42b06b2
    .quad 0x3fe30ff7fce17035, 0x3fe2fbc24b441015, 0x3fe9b3e047f38741, 0x3fe9c2d110f075c2
    .quad 0x3fe2e780e3e8ea17, 0x3fe2d333d34e9bb8, 0x3fe9d1b1f5ea80d5, 0x3fe9e082edb42472
    .quad 0x3fe2bedb25faf3ea, 0x3fe2aa76e87aeb58, 0x3fe9ef43ef29af94, 0x3fe9fdf4f13149de
    .quad 0x3fe2960727629ca8, 0x3fe2818bef4d3cba, 0x3fea0c95eabaf937, 0x3fea1b26d2c0a75e
    .quad 0x3fe26d054cdd12df, 0x3fe258734cbb7110, 0x3fea29a7a0462782, 0x3fea38184a593bc6
    .quad 0x3fe243d5fb98ac1f, 0x3fe22f2d662c13e2, 0x3fea4678c8119ac8, 0x3fea54c91090f523
    .quad 0x3fe21a799933eb59, 0x3fe205baa17560d6, 0x3fea63091b02fae2, 0x3fea7138de9d60f5
    .quad 0x3fe1f0f08bbc861b, 0x3fe1dc1b64dc4872, 0x3fea7f58529fe69d, 0x3fea8d676e545ad2
    .quad 0x3fe1c73b39ae68c8, 0x3fe1b250171373bf, 0x3fea9b66290ea1a3, 0x3feaa9547a2cb98e
    .quad 0x3fe19d5a09f2b9b8, 0x3fe188591f3a46e5, 0x3feab7325916c0d4, 0x3feac4ffbd3efac8
    .quad 0x3fe1734d63dedb49, 0x3fe15e36e4dbe2bc, 0x3fead2bc9e21d511, 0x3feae068f345ecef
    .quad 0x3fe14915af336ceb, 0x3fe133e9cfee254f, 0x3feaee04b43c1474, 0x3feafb8fd89f57b6
    .quad 0x3fe11eb3541b4b23, 0x3fe1097248d0a957, 0x3feb090a58150200, 0x3feb16742a4ca2f5
    .quad 0x3fe0f426bb2a8e7e, 0x3fe0ded0b84bc4b6, 0x3feb23cd470013b4, 0x3feb3115a5f37bf3
    .quad 0x3fe0c9704d5d898f, 0x3fe0b405878f85ec, 0x3feb3e4d3ef55712, 0x3feb4b7409de7925
    .quad 0x3fe09e907417c5e1, 0x3fe089112032b08c, 0x3feb5889fe921405, 0x3feb658f14fdbc47
    .quad 0x3fe073879922ffee, 0x3fe05df3ec31b8b7, 0x3feb728345196e3e, 0x3feb7f6686e792e9
    .quad 0x3fe0485626ae221a, 0x3fe032ae55edbd96, 0x3feb8c38d27504e9, 0x3feb98fa1fd9155e
    .quad 0x3fe01cfc874c3eb7, 0x3fe00740c82b82e1, 0x3feba5aa673590d2, 0x3febb249a0b6c40d
    .quad 0x3fdfe2f64be71210, 0x3fdfb7575c24d2de, 0x3febbed7c49380ea, 0x3febcb54cb0d2327
    .quad 0x3fdf8ba4dbf89aba, 0x3fdf5fdee656cda3, 0x3febd7c0ac6f952a, 0x3febe41b611154c1
    .quad 0x3fdf3405963fd067, 0x3fdf081906bff7fe, 0x3febf064e15377dd, 0x3febfc9d25a1b147
    .quad 0x3fdedc1952ef78d6, 0x3fdeb00695f25620, 0x3fec08c426725549, 0x3fec14d9dc465e57
    .quad 0x3fde83e0eaf85114, 0x3fde57a86d3cd825, 0x3fec20de3fa971b0, 0x3fec2cd14931e3f1
    .quad 0x3fde2b5d3806f63b, 0x3fddfeff66a941de, 0x3fec38b2f180bdb1, 0x3fec44833141c004
    .quad 0x3fddd28f1481cc58, 0x3fdda60c5cfa10d9, 0x3fec5042012b6907, 0x3fec5bef59fef85a
    .quad 0x3fdd79775b86e389, 0x3fdd4cd02ba8609d, 0x3fec678b3488739b, 0x3fec7315899eaad7
    .quad 0x3fdd2016e8e9db5b, 0x3fdcf34baee1cd21, 0x3fec7e8e52233cf3, 0x3fec89f587029c13
    .quad 0x3fdcc66e9931c45e, 0x3fdc997fc3865389, 0x3fec954b213411f5, 0x3feca08f19b9c449
    .quad 0x3fdc6c7f4997000b, 0x3fdc3f6d47263129, 0x3fecabc169a0b900, 0x3fecb6e20a00da99
    .quad 0x3fdc1249d8011ee7, 0x3fdbe51517ffc0d9, 0x3fecc1f0f3fcfc5c, 0x3fecccee20c2dea0
    .quad 0x3fdbb7cf2304bd01, 0x3fdb8a7814fd5693, 0x3fecd7d9898b32f6, 0x3fece2b32799a060
    .quad 0x3fdb5d1009e15cc0, 0x3fdb2f971db31972, 0x3feced7af43cc773, 0x3fecf830e8ce467b
    .quad 0x3fdb020d6c7f4009, 0x3fdad473125cdc09, 0x3fed02d4feb2bd92, 0x3fed0d672f59d2b9
    .quad 0x3fdaa6c82b6d3fca, 0x3fda790cd3dbf31b, 0x3fed17e7743e35dc, 0x3fed2255c6e5a4e1
    .quad 0x3fda4b4127dea1e5, 0x3fda1d6543b50ac0, 0x3fed2cb220e0ef9f, 0x3fed36fc7bcbfbdc
    .quad 0x3fd9ef7943a8ed8a, 0x3fd9c17d440df9f2, 0x3fed4134d14dc93a, 0x3fed4b5b1b187524
    .quad 0x3fd993716141bdff, 0x3fd96555b7ab948f, 0x3fed556f52e93eb1, 0x3fed5f7172888a7f
    .quad 0x3fd9372a63bc93d7, 0x3fd908ef81ef7bd1, 0x3fed696173c9e68b, 0x3fed733f508c0dff
    .quad 0x3fd8daa52ec8a4b0, 0x3fd8ac4b86d5ed44, 0x3fed7d0b02b8ecf9, 0x3fed86c48445a44f
    .quad 0x3fd87de2a6aea963, 0x3fd84f6aaaf3903f, 0x3fed906bcf328d46, 0x3fed9a00dd8b3d46
    .quad 0x3fd820e3b04eaac4, 0x3fd7f24dd37341e4, 0x3feda383a9668988, 0x3fedacf42ce68ab9
    .quad 0x3fd7c3a9311dcce7, 0x3fd794f5e613dfae, 0x3fedb6526238a09b, 0x3fedbf9e4395759a
    .quad 0x3fd766340f2418f6, 0x3fd73763c9261092, 0x3fedc8d7cb410260, 0x3fedd1fef38a915a
    .quad 0x3fd7088530fa459f, 0x3fd6d998638a0cb6, 0x3feddb13b6ccc23c, 0x3fede4160f6d8d81
    .quad 0x3fd6aa9d7dc77e17, 0x3fd67b949cad63cb, 0x3feded05f7de47da, 0x3fedf5e36a9ba59c
    .quad 0x3fd64c7ddd3f27c6, 0x3fd61d595c88c202, 0x3fedfeae622dbe2b, 0x3fee0766d9280f54
    .quad 0x3fd5ee27379ea693, 0x3fd5bee78b9db3b6, 0x3fee100cca2980ac, 0x3fee18a02fdc66d9
    .quad 0x3fd58f9a75ab1fdd, 0x3fd5604012f467b4, 0x3fee212104f686e5, 0x3fee298f4439197a
    .quad 0x3fd530d880af3c24, 0x3fd50163dc197048, 0x3fee31eae870ce25, 0x3fee3a33ec75ce85
    .quad 0x3fd4d1e24278e76a, 0x3fd4a253d11b82f3, 0x3fee426a4b2bc17e, 0x3fee4a8dff81ce5e
    .quad 0x3fd472b8a5571054, 0x3fd44310dc8936f0, 0x3fee529f04729ffc, 0x3fee5a9d550467d3
    .quad 0x3fd4135c94176601, 0x3fd3e39be96ec271, 0x3fee6288ec48e112, 0x3fee6a61c55d53a7
    .quad 0x3fd3b3cefa0414b7, 0x3fd383f5e353b6ab, 0x3fee7227db6a9744, 0x3fee79db29a5165a
    .quad 0x3fd35410c2e18152, 0x3fd3241fb638baaf, 0x3fee817bab4cd10d, 0x3fee89095bad6025
    .quad 0x3fd2f422daec0387, 0x3fd2c41a4e954520, 0x3fee9084361df7f2, 0x3fee97ec36016b30
    .quad 0x3fd294062ed59f06, 0x3fd263e6995554ba, 0x3fee9f4156c62dda, 0x3feea68393e65800
    .quad 0x3fd233bbabc3bb71, 0x3fd2038583d727be, 0x3feeadb2e8e7a88e, 0x3feeb4cf515b8811
    .quad 0x3fd1d3443f4cdb3e, 0x3fd1a2f7fbe8f243, 0x3feebbd8c8df0b74, 0x3feec2cf4b1af6b2
    .quad 0x3fd172a0d7765177, 0x3fd1423eefc69378, 0x3feec9b2d3c3bf84, 0x3feed0835e999009
    .quad 0x3fd111d262b1f677, 0x3fd0e15b4e1749ce, 0x3feed740e7684963, 0x3feeddeb6a078651
    .quad 0x3fd0b0d9cfdbdb90, 0x3fd0804e05eb661e, 0x3feee482e25a9dbc, 0x3feeeb074c50a544
    .quad 0x3fd04fb80e37fdae, 0x3fd01f1806b9fdd2, 0x3feef178a3e473c2, 0x3feef7d6e51ca3c0
    .quad 0x3fcfdcdc1adfedf9, 0x3fcf7b7480bd3802, 0x3feefe220c0b95ec, 0x3fef045a14cf738c
    .quad 0x3fcf19f97b215f1b, 0x3fceb86b462de348, 0x3fef0a7efb9230d7, 0x3fef1090bc898f5f
    .quad 0x3fce56ca1e101a1b, 0x3fcdf5163f01099a, 0x3fef168f53f7205d, 0x3fef1c7abe284708
    .quad 0x3fcd934fe5454311, 0x3fcd31774d2cbdee, 0x3fef2252f7763ada, 0x3fef2817fc4609ce
    .quad 0x3fcccf8cb312b286, 0x3fcc6d90535d74dd, 0x3fef2dc9c9089a9d, 0x3fef33685a3aaef0
    .quad 0x3fcc0b826a7e4f63, 0x3fcba96334f15dad, 0x3fef38f3ac64e589, 0x3fef3e6bbc1bbc65
    .quad 0x3fcb4732ef3d6722, 0x3fcae4f1d5f3b9ab, 0x3fef43d085ff92dd, 0x3fef492206bcabb4
    .quad 0x3fca82a025b00451, 0x3fca203e1b1831da, 0x3fef4e603b0b2f2d, 0x3fef538b1faf2d07
    .quad 0x3fc9bdcbf2dc4366, 0x3fc95b49e9b62afa, 0x3fef58a2b1789e84, 0x3fef5da6ed43685d
    .quad 0x3fc8f8b83c69a60b, 0x3fc8961727c41804, 0x3fef6297cff75cb0, 0x3fef677556883cee
    .quad 0x3fc83366e89c64c6, 0x3fc7d0a7bbd2cb1c, 0x3fef6c3f7df5bbb7, 0x3fef70f6434b7eb7
    .quad 0x3fc76dd9de50bf31, 0x3fc70afd8d08c4ff, 0x3fef7599a3a12077, 0x3fef7a299c1a322a
    .quad 0x3fc6a81304f64ab2, 0x3fc6451a831d830d, 0x3fef7ea629e63d6e, 0x3fef830f4a40c60c
    .quad 0x3fc5e214448b3fc6, 0x3fc57f008654cbde, 0x3fef8764fa714ba9, 0x3fef8ba737cb4b78
    .quad 0x3fc51bdf8597c5f2, 0x3fc4b8b17f79fa88, 0x3fef8fd5ffae41db, 0x3fef93f14f85ac08
    .quad 0x3fc45576b1293e5a, 0x3fc3f22f57db4893, 0x3fef97f924c9099b, 0x3fef9bed7cfbde29
    .quad 0x3fc38edbb0cd8d14, 0x3fc32b7bf94516a7, 0x3fef9fce55adb2c8, 0x3fefa39bac7a1791
    .quad 0x3fc2c8106e8e613a, 0x3fc264994dfd3409, 0x3fefa7557f08a517, 0x3fefaafbcb0cfddc
    .quad 0x3fc20116d4ec7bcf, 0x3fc19d8940be24e7, 0x3fefae8e8e46cfbb, 0x3fefb20dc681d54d
    .quad 0x3fc139f0cedaf577, 0x3fc0d64dbcb26786, 0x3fefb5797195d741, 0x3fefb8d18d66adb7
    .quad 0x3fc072a047ba831d, 0x3fc00ee8ad6fb85b, 0x3fefbc1617e44186, 0x3fefbf470f0a8d88
    .quad 0x3fbf564e56a9730e, 0x3fbe8eb7fde4aa3f, 0x3fefc26470e19fd3, 0x3fefc56e3b7d9af6
    .quad 0x3fbdc70ecbae9fc9, 0x3fbcff533b307dc1, 0x3fefc8646cfeb721, 0x3fefcb4703914354
    .quad 0x3fbc3785c79ec2d5, 0x3fbb6fa6ec38f64c, 0x3fefce15fd6da67b, 0x3fefd0d158d86087
    .quad 0x3fbaa7b724495c03, 0x3fb9dfb6eb24a85c, 0x3fefd37914220b84, 0x3fefd60d2da75c9e
    .quad 0x3fb917a6bc29b42c, 0x3fb84f8712c130a1, 0x3fefd88da3d12526, 0x3fefdafa7514538c
    .quad 0x3fb787586a5d5b21, 0x3fb6bf1b3e79b129, 0x3fefdd539ff1f456, 0x3fefdf9922f73307
    .quad 0x3fb5f6d00a9aa419, 0x3fb52e774a4d4d0a, 0x3fefe1cafcbd5b09, 0x3fefe3e92be9d886
    .quad 0x3fb4661179272096, 0x3fb39d9f12c5a299, 0x3fefe5f3af2e3940, 0x3fefe7ea85482d60
    .quad 0x3fb2d52092ce19f6, 0x3fb20c9674ed444d, 0x3fefe9cdad01883a, 0x3fefeb9d2530410f
    .quad 0x3fb1440134d709b3, 0x3fb07b614e463064, 0x3fefed58ecb673c4, 0x3fefef0102826191
    .quad 0x3faf656e79f820e0, 0x3fadd406f9808ec9, 0x3feff095658e71ad, 0x3feff21614e131ed
    .quad 0x3fac428d12c0d7e3, 0x3faab101bd5f8317, 0x3feff3830f8d575c, 0x3feff4dc54b1bed3
    .quad 0x3fa91f65f10dd814, 0x3fa78dbaa5874686, 0x3feff621e3796d7e, 0x3feff753bb1b9164
    .quad 0x3fa5fc00d290cd43, 0x3fa46a396ff86179, 0x3feff871dadb81df, 0x3feff97c4208c014
    .quad 0x3fa2d865759455cd, 0x3fa14685db42c17f, 0x3feffa72effef75d, 0x3feffb55e425fdae
    .quad 0x3f9f693731d1cf01, 0x3f9c454f4ce53b1d, 0x3feffc251df1d3f8, 0x3feffce09ce2a679
    .quad 0x3f992155f7a3667e, 0x3f95fd4d21fab226, 0x3feffd886084cd0d, 0x3feffe1c6870cb77
    .quad 0x3f92d936bbe30efd, 0x3f8f6a296ab997cb, 0x3feffe9cb44b51a1, 0x3fefff0943c53bd1
    .quad 0x3f8921d1fcdec784, 0x3f82d96b0e509703, 0x3fefff62169b92db, 0x3fefffa72c978c4f
    .quad 0x3f7921f0fe670071, 0x3f6921f8becca4ba, 0x3fefffd8858e8a92, 0x3feffff621621d02
.Lwntt_fp_weights_512:
    .quad 0x3ff0000000000000, 0x3fefff62169b92db, 0x0000000000000000, 0x3f8921d1fcdec784
    .quad 0x3ff0000000000000, 0x3feffd886084cd0d, 0x0000000000000000, 0x3f992155f7a3667e
    .quad 0x3ff0000000000000, 0x3feffa72effef75d, 0x0000000000000000, 0x3fa2d865759455cd
    .quad 0x3feffd886084cd0d, 0x3feffa72effef75d, 0x3f992155f7a3667e, 0x3fa2d865759455cd
    .quad 0x3feff621e3796d7e, 0x3fefe9cdad01883a, 0x3fa91f65f10dd814, 0x3fb2d52092ce19f6
    .quad 0x3fefe9cdad01883a, 0x3fefce15fd6da67b, 0x3fb2d52092ce19f6, 0x3fbc3785c79ec2d5
    .quad 0x3feff621e3796d7e, 0x3feff095658e71ad, 0x3fa91f65f10dd814, 0x3faf656e79f820e0
    .quad 0x3fefd88da3d12526, 0x3fefc26470e19fd3, 0x3fb917a6bc29b42c, 0x3fbf564e56a9730e
    .quad 0x3fefa7557f08a517, 0x3fef7599a3a12077, 0x3fc2c8106e8e613a, 0x3fc76dd9de50bf31
    .quad 0x3fefe9cdad01883a, 0x3fefe1cafcbd5b09, 0x3fb2d52092ce19f6, 0x3fb5f6d00a9aa419
    .quad 0x3fefa7557f08a517, 0x3fef8764fa714ba9, 0x3fc2c8106e8e613a, 0x3fc5e214448b3fc6
    .quad 0x3fef38f3ac64e589, 0x3feef178a3e473c2, 0x3fcc0b826a7e4f63, 0x3fd04fb80e37fdae
    .quad 0x3fefd88da3d12526, 0x3fefce15fd6da67b, 0x3fb917a6bc29b42c, 0x3fbc3785c79ec2d5
    .quad 0x3fef6297cff75cb0, 0x3fef38f3ac64e589, 0x3fc8f8b83c69a60b, 0x3fcc0b826a7e4f63
    .quad 0x3fee9f4156c62dda, 0x3fee426a4b2bc17e, 0x3fd294062ed59f06, 0x3fd4d1e24278e76a
    .quad 0x3fefc26470e19fd3, 0x3fefb5797195d741, 0x3fbf564e56a9730e, 0x3fc139f0cedaf577
    .quad 0x3fef0a7efb9230d7, 0x3feed740e7684963, 0x3fcf19f97b215f1b, 0x3fd111d262b1f677
    .quad 0x3feddb13b6ccc23c, 0x3fed696173c9e68b, 0x3fd7088530fa459f, 0x3fd9372a63bc93d7
    .quad 0x3fefa7557f08a517, 0x3fef97f924c9099b, 0x3fc2c8106e8e613a, 0x3fc45576b1293e5a
    .quad 0x3fee9f4156c62dda, 0x3fee6288ec48e112, 0x3fd294062ed59f06, 0x3fd4135c94176601
    .quad 0x3feced7af43cc773, 0x3fec678b3488739b, 0x3fdb5d1009e15cc0, 0x3fdd79775b86e389
    .quad 0x3fef8764fa714ba9, 0x3fef7599a3a12077, 0x3fc5e214448b3fc6, 0x3fc76dd9de50bf31
    .quad 0x3fee212104f686e5, 0x3feddb13b6ccc23c, 0x3fd58f9a75ab1fdd, 0x3fd7088530fa459f
    .quad 0x3febd7c0ac6f952a, 0x3feb3e4d3ef55712, 0x3fdf8ba4dbf89aba, 0x3fe0c9704d5d898f
    .quad 0x3fef6297cff75cb0, 0x3fef4e603b0b2f2d, 0x3fc8f8b83c69a60b, 0x3fca82a025b00451
    .quad 0x3fed906bcf328d46, 0x3fed4134d14dc93a, 0x3fd87de2a6aea963, 0x3fd9ef7943a8ed8a
    .quad 0x3fea9b66290ea1a3, 0x3fe9ef43ef29af94, 0x3fe1c73b39ae68c8, 0x3fe2bedb25faf3ea
    .quad 0x3fef38f3ac64e589, 0x3fef2252f7763ada, 0x3fcc0b826a7e4f63, 0x3fcd934fe5454311
    .quad 0x3feced7af43cc773, 0x3fec954b213411f5, 0x3fdb5d1009e15cc0, 0x3fdcc66e9931c45e
    .quad 0x3fe93a22499263fb, 0x3fe87c400fba2ebf, 0x3fe3affa292050b9, 0x3fe49a449b9b0939
    .quad 0x3fef0a7efb9230d7, 0x3feef178a3e473c2, 0x3fcf19f97b215f1b, 0x3fd04fb80e37fdae
    .quad 0x3fec38b2f180bdb1, 0x3febd7c0ac6f952a, 0x3fde2b5d3806f63b, 0x3fdf8ba4dbf89aba
    .quad 0x3fe7b5df226aafaf, 0x3fe6e74454eaa8af, 0x3fe57d69348ceca0, 0x3fe6591925f0783d
    .quad 0x3feed740e7684963, 0x3feebbd8c8df0b74, 0x3fd111d262b1f677, 0x3fd1d3443f4cdb3e
    .quad 0x3feb728345196e3e, 0x3feb090a58150200, 0x3fe073879922ffee, 0x3fe11eb3541b4b23
    .quad 0x3fe610b7551d2cdf, 0x3fe5328292a35596, 0x3fe72d0837efff96, 0x3fe7f8ece3571771
    .quad 0x3fee9f4156c62dda, 0x3fee817bab4cd10d, 0x3fd294062ed59f06, 0x3fd35410c2e18152
    .quad 0x3fea9b66290ea1a3, 0x3fea29a7a0462782, 0x3fe1c73b39ae68c8, 0x3fe26d054cdd12df
    .quad 0x3fe44cf325091dd6, 0x3fe36058b10659f3, 0x3fe8bc806b151741, 0x3fe9777ef4c7d742
    .quad 0x3fee6288ec48e112, 0x3fee426a4b2bc17e, 0x3fd4135c94176601, 0x3fd4d1e24278e76a
    .quad 0x3fe9b3e047f38741, 0x3fe93a22499263fb, 0x3fe30ff7fce17035, 0x3fe3affa292050b9
    .quad 0x3fe26d054cdd12df, 0x3fe1734d63dedb49, 0x3fea29a7a0462782, 0x3fead2bc9e21d511
    .quad 0x3fee212104f686e5, 0x3fedfeae622dbe2b, 0x3fd58f9a75ab1fdd, 0x3fd64c7ddd3f27c6
    .quad 0x3fe8bc806b151741, 0x3fe83b0e0bff976e, 0x3fe44cf325091dd6, 0x3fe4e6cabbe3e5e9
    .quad 0x3fe073879922ffee, 0x3fdedc1952ef78d6, 0x3feb728345196e3e, 0x3fec08c426725549
    .quad 0x3feddb13b6ccc23c, 0x3fedb6526238a09b, 0x3fd7088530fa459f, 0x3fd7c3a9311dcce7
    .quad 0x3fe7b5df226aafaf, 0x3fe72d0837efff96, 0x3fe57d69348ceca0, 0x3fe610b7551d2cdf
    .quad 0x3fdcc66e9931c45e, 0x3fdaa6c82b6d3fca, 0x3fec954b213411f5, 0x3fed17e7743e35dc
    .quad 0x3fed906bcf328d46, 0x3fed696173c9e68b, 0x3fd87de2a6aea963, 0x3fd9372a63bc93d7
    .quad 0x3fe6a09e667f3bcd, 0x3fe610b7551d2cdf, 0x3fe6a09e667f3bcd, 0x3fe72d0837efff96
    .quad 0x3fd87de2a6aea963, 0x3fd64c7ddd3f27c6, 0x3fed906bcf328d46, 0x3fedfeae622dbe2b
    .quad 0x3fed4134d14dc93a, 0x3fed17e7743e35dc, 0x3fd9ef7943a8ed8a, 0x3fdaa6c82b6d3fca
    .quad 0x3fe57d69348ceca0, 0x3fe4e6cabbe3e5e9, 0x3fe7b5df226aafaf, 0x3fe83b0e0bff976e
    .quad 0x3fd4135c94176601, 0x3fd1d3443f4cdb3e, 0x3fee6288ec48e112, 0x3feebbd8c8df0b74
    .quad 0x3feced7af43cc773, 0x3fecc1f0f3fcfc5c, 0x3fdb5d1009e15cc0, 0x3fdc1249d8011ee7
    .quad 0x3fe44cf325091dd6, 0x3fe3affa292050b9, 0x3fe8bc806b151741, 0x3fe93a22499263fb
    .quad 0x3fcf19f97b215f1b, 0x3fca82a025b00451, 0x3fef0a7efb9230d7, 0x3fef4e603b0b2f2d
    .quad 0x3fec954b213411f5, 0x3fec678b3488739b, 0x3fdcc66e9931c45e, 0x3fdd79775b86e389
    .quad 0x3fe30ff7fce17035, 0x3fe26d054cdd12df, 0x3fe9b3e047f38741, 0x3fea29a7a0462782
    .quad 0x3fc5e214448b3fc6, 0x3fc139f0cedaf577, 0x3fef8764fa714ba9, 0x3fefb5797195d741
    .quad 0x3fec38b2f180bdb1, 0x3fec08c426725549, 0x3fde2b5d3806f63b, 0x3fdedc1952ef78d6
    .quad 0x3fe1c73b39ae68c8, 0x3fe11eb3541b4b23, 0x3fea9b66290ea1a3, 0x3feb090a58150200
    .quad 0x3fb917a6bc29b42c, 0x3faf656e79f820e0, 0x3fefd88da3d12526, 0x3feff095658e71ad
    .quad 0x3febd7c0ac6f952a, 0x3feba5aa673590d2, 0x3fdf8ba4dbf89aba, 0x3fe01cfc874c3eb7
    .quad 0x3fe073879922ffee, 0x3fdf8ba4dbf89aba, 0x3feb728345196e3e, 0x3febd7c0ac6f952a
    .quad 0x3f992155f7a3667e, 0xbf8921d1fcdec784, 0x3feffd886084cd0d, 0x3fefff62169b92db
    .quad 0x3feb728345196e3e, 0x3feb3e4d3ef55712, 0x3fe073879922ffee, 0x3fe0c9704d5d898f
    .quad 0x3fde2b5d3806f63b, 0x3fdcc66e9931c45e, 0x3fec38b2f180bdb1, 0x3fec954b213411f5
    .quad 0xbfa91f65f10dd814, 0xbfb5f6d00a9aa419, 0x3feff621e3796d7e, 0x3fefe1cafcbd5b09
    .quad 0x3feb090a58150200, 0x3fead2bc9e21d511, 0x3fe11eb3541b4b23, 0x3fe1734d63dedb49
    .quad 0x3fdb5d1009e15cc0, 0x3fd9ef7943a8ed8a, 0x3feced7af43cc773, 0x3fed4134d14dc93a
    .quad 0xbfbf564e56a9730e, 0xbfc45576b1293e5a, 0x3fefc26470e19fd3, 0x3fef97f924c9099b
    .quad 0x3fea9b66290ea1a3, 0x3fea63091b02fae2, 0x3fe1c73b39ae68c8, 0x3fe21a799933eb59
    .quad 0x3fd87de2a6aea963, 0x3fd7088530fa459f, 0x3fed906bcf328d46, 0x3feddb13b6ccc23c
    .quad 0xbfc8f8b83c69a60b, 0xbfcd934fe5454311, 0x3fef6297cff75cb0, 0x3fef2252f7763ada
    .quad 0x3fea29a7a0462782, 0x3fe9ef43ef29af94, 0x3fe26d054cdd12df, 0x3fe2bedb25faf3ea
    .quad 0x3fd58f9a75ab1fdd, 0x3fd4135c94176601, 0x3fee212104f686e5, 0x3fee6288ec48e112
    .quad 0xbfd111d262b1f677, 0xbfd35410c2e18152, 0x3feed740e7684963, 0x3fee817bab4cd10d
    .quad 0x3fe9b3e047f38741, 0x3fe9777ef4c7d742, 0x3fe30ff7fce17035, 0x3fe36058b10659f3
    .quad 0x3fd294062ed59f06, 0x3fd111d262b1f677, 0x3fee9f4156c62dda, 0x3feed740e7684963
    .quad 0xbfd58f9a75ab1fdd, 0xbfd7c3a9311dcce7, 0x3fee212104f686e5, 0x3fedb6526238a09b
    .quad 0x3fe93a22499263fb, 0x3fe8fbcca3ef940d, 0x3fe3affa292050b9, 0x3fe3fed9534556d4
    .quad 0x3fcf19f97b215f1b, 0x3fcc0b826a7e4f63, 0x3fef0a7efb9230d7, 0x3fef38f3ac64e589
    .quad 0xbfd9ef7943a8ed8a, 0xbfdc1249d8011ee7, 0x3fed4134d14dc93a, 0x3fecc1f0f3fcfc5c
    .quad 0x3fe8bc806b151741, 0x3fe87c400fba2ebf, 0x3fe44cf325091dd6, 0x3fe49a449b9b0939
    .quad 0x3fc8f8b83c69a60b, 0x3fc5e214448b3fc6, 0x3fef6297cff75cb0, 0x3fef8764fa714ba9
    .quad 0xbfde2b5d3806f63b, 0xbfe01cfc874c3eb7, 0x3fec38b2f180bdb1, 0x3feba5aa673590d2
    .quad 0x3fe83b0e0bff976e, 0x3fe7f8ece3571771, 0x3fe4e6cabbe3e5e9, 0x3fe5328292a35596
    .quad 0x3fc2c8106e8e613a, 0x3fbf564e56a9730e, 0x3fefa7557f08a517, 0x3fefc26470e19fd3
    .quad 0xbfe11eb3541b4b23, 0xbfe21a799933eb59, 0x3feb090a58150200, 0x3fea63091b02fae2
    .quad 0x3fe7b5df226aafaf, 0x3fe771e75f037261, 0x3fe57d69348ceca0, 0x3fe5c77bbe65018c
    .quad 0x3fb917a6bc29b42c, 0x3fb2d52092ce19f6, 0x3fefd88da3d12526, 0x3fefe9cdad01883a
    .quad 0xbfe30ff7fce17035, 0xbfe3fed9534556d4, 0x3fe9b3e047f38741, 0x3fe8fbcca3ef940d
    .quad 0x3fe72d0837efff96, 0x3fe6e74454eaa8af, 0x3fe610b7551d2cdf, 0x3fe6591925f0783d
    .quad 0x3fa91f65f10dd814, 0x3f992155f7a3667e, 0x3feff621e3796d7e, 0x3feffd886084cd0d
    .quad 0xbfe4e6cabbe3e5e9, 0xbfe5c77bbe65018c, 0x3fe83b0e0bff976e, 0x3fe771e75f037261
    .quad 0x3fe6a09e667f3bcd, 0x3fe6591925f0783d, 0x3fe6a09e667f3bcd, 0x3fe6e74454eaa8af
    .quad 0x8000000000000000, 0xbf992155f7a3667e, 0x3ff0000000000000, 0x3feffd886084cd0d
    .quad 0xbfe6a09e667f3bcd, 0xbfe771e75f037261, 0x3fe6a09e667f3bcd, 0x3fe5c77bbe65018c
    .quad 0x3fe610b7551d2cdf, 0x3fe5c77bbe65018c, 0x3fe72d0837efff96, 0x3fe771e75f037261
    .quad 0xbfa91f65f10dd814, 0xbfb2d52092ce19f6, 0x3feff621e3796d7e, 0x3fefe9cdad01883a
    .quad 0xbfe83b0e0bff976e, 0xbfe8fbcca3ef940d, 0x3fe4e6cabbe3e5e9, 0x3fe3fed9534556d4
    .quad 0x3fe57d69348ceca0, 0x3fe5328292a35596, 0x3fe7b5df226aafaf, 0x3fe7f8ece3571771
    .quad 0xbfb917a6bc29b42c, 0xbfbf564e56a9730e, 0x3fefd88da3d12526, 0x3fefc26470e19fd3
    .quad 0xbfe9b3e047f38741, 0xbfea63091b02fae2, 0x3fe30ff7fce17035, 0x3fe21a799933eb59
    .quad 0x3fe4e6cabbe3e5e9, 0x3fe49a449b9b0939, 0x3fe83b0e0bff976e, 0x3fe87c400fba2ebf
    .quad 0xbfc2c8106e8e613a, 0xbfc5e214448b3fc6, 0x3fefa7557f08a517, 0x3fef8764fa714ba9
    .quad 0xbfeb090a58150200, 0xbfeba5aa673590d2, 0x3fe11eb3541b4b23, 0x3fe01cfc874c3eb7
    .quad 0x3fe44cf325091dd6, 0x3fe3fed9534556d4, 0x3fe8bc806b151741, 0x3fe8fbcca3ef940d
    .quad 0xbfc8f8b83c69a60b, 0xbfcc0b826a7e4f63, 0x3fef6297cff75cb0, 0x3fef38f3ac64e589
    .quad 0xbfec38b2f180bdb1, 0xbfecc1f0f3fcfc5c, 0x3fde2b5d3806f63b, 0x3fdc1249d8011ee7
    .quad 0x3fe3affa292050b9, 0x3fe36058b10659f3, 0x3fe93a22499263fb, 0x3fe9777ef4c7d742
    .quad 0xbfcf19f97b215f1b, 0xbfd111d262b1f677, 0x3fef0a7efb9230d7, 0x3feed740e7684963
    .quad 0xbfed4134d14dc93a, 0xbfedb6526238a09b, 0x3fd9ef7943a8ed8a, 0x3fd7c3a9311dcce7
    .quad 0x3fe30ff7fce17035, 0x3fe2bedb25faf3ea, 0x3fe9b3e047f38741, 0x3fe9ef43ef29af94
    .quad 0xbfd294062ed59f06, 0xbfd4135c94176601, 0x3fee9f4156c62dda, 0x3fee6288ec48e112
    .quad 0xbfee212104f686e5, 0xbfee817bab4cd10d, 0x3fd58f9a75ab1fdd, 0x3fd35410c2e18152
    .quad 0x3fe26d054cdd12df, 0x3fe21a799933eb59, 0x3fea29a7a0462782, 0x3fea63091b02fae2
    .quad 0xbfd58f9a75ab1fdd, 0xbfd7088530fa459f, 0x3fee212104f686e5, 0x3feddb13b6ccc23c
    .quad 0xbfeed740e7684963, 0xbfef2252f7763ada, 0x3fd111d262b1f677, 0x3fcd934fe5454311
    .quad 0x3fe1c73b39ae68c8, 0x3fe1734d63dedb49, 0x3fea9b66290ea1a3, 0x3fead2bc9e21d511
    .quad 0xbfd87de2a6aea963, 0xbfd9ef7943a8ed8a, 0x3fed906bcf328d46, 0x3fed4134d14dc93a
    .quad 0xbfef6297cff75cb0, 0xbfef97f924c9099b, 0x3fc8f8b83c69a60b, 0x3fc45576b1293e5a
    .quad 0x3fe11eb3541b4b23, 0x3fe0c9704d5d898f, 0x3feb090a58150200, 0x3feb3e4d3ef55712
    .quad 0xbfdb5d1009e15cc0, 0xbfdcc66e9931c45e, 0x3feced7af43cc773, 0x3fec954b213411f5
    .quad 0xbfefc26470e19fd3, 0xbfefe1cafcbd5b09, 0x3fbf564e56a9730e, 0x3fb5f6d00a9aa419
    .quad 0x3fe073879922ffee, 0x3fe01cfc874c3eb7, 0x3feb728345196e3e, 0x3feba5aa673590d2
    .quad 0xbfde2b5d3806f63b, 0xbfdf8ba4dbf89aba, 0x3fec38b2f180bdb1, 0x3febd7c0ac6f952a
    .quad 0xbfeff621e3796d7e, 0xbfefff62169b92db, 0x3fa91f65f10dd814, 0x3f8921d1fcdec784
    .quad 0x3fdf8ba4dbf89aba, 0x3fdedc1952ef78d6, 0x3febd7c0ac6f952a, 0x3fec08c426725549
    .quad 0xbfe073879922ffee, 0xbfe11eb3541b4b23, 0x3feb728345196e3e, 0x3feb090a58150200
    .quad 0xbfeffd886084cd0d, 0xbfeff095658e71ad, 0xbf992155f7a3667e, 0xbfaf656e79f820e0
    .quad 0x3fde2b5d3806f63b, 0x3fdd79775b86e389, 0x3fec38b2f180bdb1, 0x3fec678b3488739b
    .quad 0xbfe1c73b39ae68c8, 0xbfe26d054cdd12df, 0x3fea9b66290ea1a3, 0x3fea29a7a0462782
    .quad 0xbfefd88da3d12526, 0xbfefb5797195d741, 0xbfb917a6bc29b42c, 0xbfc139f0cedaf577
    .quad 0x3fdcc66e9931c45e, 0x3fdc1249d8011ee7, 0x3fec954b213411f5, 0x3fecc1f0f3fcfc5c
    .quad 0xbfe30ff7fce17035, 0xbfe3affa292050b9, 0x3fe9b3e047f38741, 0x3fe93a22499263fb
    .quad 0xbfef8764fa714ba9, 0xbfef4e603b0b2f2d, 0xbfc5e214448b3fc6, 0xbfca82a025b00451
    .quad 0x3fdb5d1009e15cc0, 0x3fdaa6c82b6d3fca, 0x3feced7af43cc773, 0x3fed17e7743e35dc
    .quad 0xbfe44cf325091dd6, 0xbfe4e6cabbe3e5e9, 0x3fe8bc806b151741, 0x3fe83b0e0bff976e
    .quad 0xbfef0a7efb9230d7, 0xbfeebbd8c8df0b74, 0xbfcf19f97b215f1b, 0xbfd1d3443f4cdb3e
    .quad 0x3fd9ef7943a8ed8a, 0x3fd9372a63bc93d7, 0x3fed4134d14dc93a, 0x3fed696173c9e68b
    .quad 0xbfe57d69348ceca0, 0xbfe610b7551d2cdf, 0x3fe7b5df226aafaf, 0x3fe72d0837efff96
    .quad 0xbfee6288ec48e112, 0xbfedfeae622dbe2b, 0xbfd4135c94176601, 0xbfd64c7ddd3f27c6
    .quad 0x3fd87de2a6aea963, 0x3fd7c3a9311dcce7, 0x3fed906bcf328d46, 0x3fedb6526238a09b
    .quad 0xbfe6a09e667f3bcd, 0xbfe72d0837efff96, 0x3fe6a09e667f3bcd, 0x3fe610b7551d2cdf
    .quad 0xbfed906bcf328d46, 0xbfed17e7743e35dc, 0xbfd87de2a6aea963, 0xbfdaa6c82b6d3fca
    .quad 0x3fd7088530fa459f, 0x3fd64c7ddd3f27c6, 0x3feddb13b6ccc23c, 0x3fedfeae622dbe2b
    .quad 0xbfe7b5df226aafaf, 0xbfe83b0e0bff976e, 0x3fe57d69348ceca0, 0x3fe4e6cabbe3e5e9
    .quad 0xbfec954b213411f5, 0xbfec08c426725549, 0xbfdcc66e9931c45e, 0xbfdedc1952ef78d6
    .quad 0x3fd58f9a75ab1fdd, 0x3fd4d1e24278e76a, 0x3fee212104f686e5, 0x3fee426a4b2bc17e
    .quad 0xbfe8bc806b151741, 0xbfe93a22499263fb, 0x3fe44cf325091dd6, 0x3fe3affa292050b9
    .quad 0xbfeb728345196e3e, 0xbfead2bc9e21d511, 0xbfe073879922ffee, 0xbfe1734d63dedb49
    .quad 0x3fd4135c94176601, 0x3fd35410c2e18152, 0x3fee6288ec48e112, 0x3fee817bab4cd10d
    .quad 0xbfe9b3e047f38741, 0xbfea29a7a0462782, 0x3fe30ff7fce17035, 0x3fe26d054cdd12df
    .quad 0xbfea29a7a0462782, 0xbfe9777ef4c7d742, 0xbfe26d054cdd12df, 0xbfe36058b10659f3
    .quad 0x3fd294062ed59f06, 0x3fd1d3443f4cdb3e, 0x3fee9f4156c62dda, 0x3feebbd8c8df0b74
    .quad 0xbfea9b66290ea1a3, 0xbfeb090a58150200, 0x3fe1c73b39ae68c8, 0x3fe11eb3541b4b23
    .quad 0xbfe8bc806b151741, 0xbfe7f8ece3571771, 0xbfe44cf325091dd6, 0xbfe5328292a35596
    .quad 0x3fd111d262b1f677, 0x3fd04fb80e37fdae, 0x3feed740e7684963, 0x3feef178a3e473c2
    .quad 0xbfeb728345196e3e, 0xbfebd7c0ac6f952a, 0x3fe073879922ffee, 0x3fdf8ba4dbf89aba
    .quad 0xbfe72d0837efff96, 0xbfe6591925f0783d, 0xbfe610b7551d2cdf, 0xbfe6e74454eaa8af
    .quad 0x3fcf19f97b215f1b, 0x3fcd934fe5454311, 0x3fef0a7efb9230d7, 0x3fef2252f7763ada
    .quad 0xbfec38b2f180bdb1, 0xbfec954b213411f5, 0x3fde2b5d3806f63b, 0x3fdcc66e9931c45e
    .quad 0xbfe57d69348ceca0, 0xbfe49a449b9b0939, 0xbfe7b5df226aafaf, 0xbfe87c400fba2ebf
    .quad 0x3fcc0b826a7e4f63, 0x3fca82a025b00451, 0x3fef38f3ac64e589, 0x3fef4e603b0b2f2d
    .quad 0xbfeced7af43cc773, 0xbfed4134d14dc93a, 0x3fdb5d1009e15cc0, 0x3fd9ef7943a8ed8a
    .quad 0xbfe3affa292050b9, 0xbfe2bedb25faf3ea, 0xbfe93a22499263fb, 0xbfe9ef43ef29af94
    .quad 0x3fc8f8b83c69a60b, 0x3fc76dd9de50bf31, 0x3fef6297cff75cb0, 0x3fef7599a3a12077
    .quad 0xbfed906bcf328d46, 0xbfeddb13b6ccc23c, 0x3fd87de2a6aea963, 0x3fd7088530fa459f
    .quad 0xbfe1c73b39ae68c8, 0xbfe0c9704d5d898f, 0xbfea9b66290ea1a3, 0xbfeb3e4d3ef55712
    .quad 0x3fc5e214448b3fc6, 0x3fc45576b1293e5a, 0x3fef8764fa714ba9, 0x3fef97f924c9099b
    .quad 0xbfee212104f686e5, 0xbfee6288ec48e112, 0x3fd58f9a75ab1fdd, 0x3fd4135c94176601
    .quad 0xbfdf8ba4dbf89aba, 0xbfdd79775b86e389, 0xbfebd7c0ac6f952a, 0xbfec678b3488739b
    .quad 0x3fc2c8106e8e613a, 0x3fc139f0cedaf577, 0x3fefa7557f08a517, 0x3fefb5797195d741
    .quad 0xbfee9f4156c62dda, 0xbfeed740e7684963, 0x3fd294062ed59f06, 0x3fd111d262b1f677
    .quad 0xbfdb5d1009e15cc0, 0xbfd9372a63bc93d7, 0xbfeced7af43cc773, 0xbfed696173c9e68b
    .quad 0x3fbf564e56a9730e, 0x3fbc3785c79ec2d5, 0x3fefc26470e19fd3, 0x3fefce15fd6da67b
    .quad 0xbfef0a7efb9230d7, 0xbfef38f3ac64e589, 0x3fcf19f97b215f1b, 0x3fcc0b826a7e4f63
    .quad 0xbfd7088530fa459f, 0xbfd4d1e24278e76a, 0xbfeddb13b6ccc23c, 0xbfee426a4b2bc17e
    .quad 0x3fb917a6bc29b42c, 0x3fb5f6d00a9aa419, 0x3fefd88da3d12526, 0x3fefe1cafcbd5b09
    .quad 0xbfef6297cff75cb0, 0xbfef8764fa714ba9, 0x3fc8f8b83c69a60b, 0x3fc5e214448b3fc6
    .quad 0xbfd294062ed59f06, 0xbfd04fb80e37fdae, 0xbfee9f4156c62dda, 0xbfeef178a3e473c2
    .quad 0x3fb2d52092ce19f6, 0x3faf656e79f820e0, 0x3fefe9cdad01883a, 0x3feff095658e71ad
    .quad 0xbfefa7557f08a517, 0xbfefc26470e19fd3, 0x3fc2c8106e8e613a, 0x3fbf564e56a9730e
    .quad 0xbfcc0b826a7e4f63, 0xbfc76dd9de50bf31, 0xbfef38f3ac64e589, 0xbfef7599a3a12077
    .quad 0x3fa91f65f10dd814, 0x3fa2d865759455cd, 0x3feff621e3796d7e, 0x3feffa72effef75d
    .quad 0xbfefd88da3d12526, 0xbfefe9cdad01883a, 0x3fb917a6bc29b42c, 0x3fb2d52092ce19f6
    .quad 0xbfc2c8106e8e613a, 0xbfbc3785c79ec2d5, 0xbfefa7557f08a517, 0xbfefce15fd6da67b
    .quad 0x3f992155f7a3667e, 0x3f8921d1fcdec784, 0x3feffd886084cd0d, 0x3fefff62169b92db
    .quad 0xbfeff621e3796d7e, 0xbfeffd886084cd0d, 0x3fa91f65f10dd814, 0x3f992155f7a3667e
    .quad 0xbfb2d52092ce19f6, 0xbfa2d865759455cd, 0xbfefe9cdad01883a, 0xbfeffa72effef75d
.Lwntt_fp_weights_128:
    .quad 0x3ff0000000000000, 0x3feff621e3796d7e, 0x0000000000000000, 0x3fa91f65f10dd814
    .quad 0x3ff0000000000000, 0x3fefd88da3d12526, 0x0000000000000000, 0x3fb917a6bc29b42c
    .quad 0x3ff0000000000000, 0x3fefa7557f08a517, 0x0000000000000000, 0x3fc2c8106e8e613a
    .quad 0x3fefd88da3d12526, 0x3fefa7557f08a517, 0x3fb917a6bc29b42c, 0x3fc2c8106e8e613a
    .quad 0x3fef6297cff75cb0, 0x3fee9f4156c62dda, 0x3fc8f8b83c69a60b, 0x3fd294062ed59f06
    .quad 0x3fee9f4156c62dda, 0x3feced7af43cc773, 0x3fd294062ed59f06, 0x3fdb5d1009e15cc0
    .quad 0x3fef6297cff75cb0, 0x3fef0a7efb9230d7, 0x3fc8f8b83c69a60b, 0x3fcf19f97b215f1b
    .quad 0x3fed906bcf328d46, 0x3fec38b2f180bdb1, 0x3fd87de2a6aea963, 0x3fde2b5d3806f63b
    .quad 0x3fea9b66290ea1a3, 0x3fe7b5df226aafaf, 0x3fe1c73b39ae68c8, 0x3fe57d69348ceca0
    .quad 0x3fee9f4156c62dda, 0x3fee212104f686e5, 0x3fd294062ed59f06, 0x3fd58f9a75ab1fdd
    .quad 0x3fea9b66290ea1a3, 0x3fe8bc806b151741, 0x3fe1c73b39ae68c8, 0x3fe44cf325091dd6
    .quad 0x3fe44cf325091dd6, 0x3fe073879922ffee, 0x3fe8bc806b151741, 0x3feb728345196e3e
    .quad 0x3fed906bcf328d46, 0x3feced7af43cc773, 0x3fd87de2a6aea963, 0x3fdb5d1009e15cc0
    .quad 0x3fe6a09e667f3bcd, 0x3fe44cf325091dd6, 0x3fe6a09e667f3bcd, 0x3fe8bc806b151741
    .quad 0x3fd87de2a6aea963, 0x3fcf19f97b215f1b, 0x3fed906bcf328d46, 0x3fef0a7efb9230d7
    .quad 0x3fec38b2f180bdb1, 0x3feb728345196e3e, 0x3fde2b5d3806f63b, 0x3fe073879922ffee
    .quad 0x3fe1c73b39ae68c8, 0x3fde2b5d3806f63b, 0x3fea9b66290ea1a3, 0x3fec38b2f180bdb1
    .quad 0x3fb917a6bc29b42c, 0xbfa91f65f10dd814, 0x3fefd88da3d12526, 0x3feff621e3796d7e
    .quad 0x3fea9b66290ea1a3, 0x3fe9b3e047f38741, 0x3fe1c73b39ae68c8, 0x3fe30ff7fce17035
    .quad 0x3fd87de2a6aea963, 0x3fd294062ed59f06, 0x3fed906bcf328d46, 0x3fee9f4156c62dda
    .quad 0xbfc8f8b83c69a60b, 0xbfd58f9a75ab1fdd, 0x3fef6297cff75cb0, 0x3fee212104f686e5
    .quad 0x3fe8bc806b151741, 0x3fe7b5df226aafaf, 0x3fe44cf325091dd6, 0x3fe57d69348ceca0
    .quad 0x3fc8f8b83c69a60b, 0x3fb917a6bc29b42c, 0x3fef6297cff75cb0, 0x3fefd88da3d12526
    .quad 0xbfde2b5d3806f63b, 0xbfe30ff7fce17035, 0x3fec38b2f180bdb1, 0x3fe9b3e047f38741
    .quad 0x3fe6a09e667f3bcd, 0x3fe57d69348ceca0, 0x3fe6a09e667f3bcd, 0x3fe7b5df226aafaf
    .quad 0x8000000000000000, 0xbfb917a6bc29b42c, 0x3ff0000000000000, 0x3fefd88da3d12526
    .quad 0xbfe6a09e667f3bcd, 0xbfe9b3e047f38741, 0x3fe6a09e667f3bcd, 0x3fe30ff7fce17035
    .quad 0x3fe44cf325091dd6, 0x3fe30ff7fce17035, 0x3fe8bc806b151741, 0x3fe9b3e047f38741
    .quad 0xbfc8f8b83c69a60b, 0xbfd294062ed59f06, 0x3fef6297cff75cb0, 0x3fee9f4156c62dda
    .quad 0xbfec38b2f180bdb1, 0xbfee212104f686e5, 0x3fde2b5d3806f63b, 0x3fd58f9a75ab1fdd
    .quad 0x3fe1c73b39ae68c8, 0x3fe073879922ffee, 0x3fea9b66290ea1a3, 0x3feb728345196e3e
    .quad 0xbfd87de2a6aea963, 0xbfde2b5d3806f63b, 0x3fed906bcf328d46, 0x3fec38b2f180bdb1
    .quad 0xbfef6297cff75cb0, 0xbfeff621e3796d7e, 0x3fc8f8b83c69a60b, 0x3fa91f65f10dd814
    .quad 0x3fde2b5d3806f63b, 0x3fdb5d1009e15cc0, 0x3fec38b2f180bdb1, 0x3feced7af43cc773
    .quad 0xbfe1c73b39ae68c8, 0xbfe44cf325091dd6, 0x3fea9b66290ea1a3, 0x3fe8bc806b151741
    .quad 0xbfefd88da3d12526, 0xbfef0a7efb9230d7, 0xbfb917a6bc29b42c, 0xbfcf19f97b215f1b
    .quad 0x3fd87de2a6aea963, 0x3fd58f9a75ab1fdd, 0x3fed906bcf328d46, 0x3fee212104f686e5
    .quad 0xbfe6a09e667f3bcd, 0xbfe8bc806b151741, 0x3fe6a09e667f3bcd, 0x3fe44cf325091dd6
    .quad 0xbfed906bcf328d46, 0xbfeb728345196e3e, 0xbfd87de2a6aea963, 0xbfe073879922ffee
    .quad 0x3fd294062ed59f06, 0x3fcf19f97b215f1b, 0x3fee9f4156c62dda, 0x3fef0a7efb9230d7
    .quad 0xbfea9b66290ea1a3, 0xbfec38b2f180bdb1, 0x3fe1c73b39ae68c8, 0x3fde2b5d3806f63b
    .quad 0xbfe8bc806b151741, 0xbfe57d69348ceca0, 0xbfe44cf325091dd6, 0xbfe7b5df226aafaf
    .quad 0x3fc8f8b83c69a60b, 0x3fc2c8106e8e613a, 0x3fef6297cff75cb0, 0x3fefa7557f08a517
    .quad 0xbfed906bcf328d46, 0xbfee9f4156c62dda, 0x3fd87de2a6aea963, 0x3fd294062ed59f06
    .quad 0xbfe1c73b39ae68c8, 0xbfdb5d1009e15cc0, 0xbfea9b66290ea1a3, 0xbfeced7af43cc773
    .quad 0x3fb917a6bc29b42c, 0x3fa91f65f10dd814, 0x3fefd88da3d12526, 0x3feff621e3796d7e
    .quad 0xbfef6297cff75cb0, 0xbfefd88da3d12526, 0x3fc8f8b83c69a60b, 0x3fb917a6bc29b42c
    .quad 0xbfd294062ed59f06, 0xbfc2c8106e8e613a, 0xbfee9f4156c62dda, 0xbfefa7557f08a517
.Lwntt_fp_weights_32:
    .quad 0x3ff0000000000000, 0x3fef6297cff75cb0, 0x0000000000000000, 0x3fc8f8b83c69a60b
    .quad 0x3ff0000000000000, 0x3fed906bcf328d46, 0x0000000000000000, 0x3fd87de2a6aea963
    .quad 0x3ff0000000000000, 0x3fea9b66290ea1a3, 0x0000000000000000, 0x3fe1c73b39ae68c8
    .quad 0x3fed906bcf328d46, 0x3fea9b66290ea1a3, 0x3fd87de2a6aea963, 0x3fe1c73b39ae68c8
    .quad 0x3fe6a09e667f3bcd, 0x3fd87de2a6aea963, 0x3fe6a09e667f3bcd, 0x3fed906bcf328d46
    .quad 0x3fd87de2a6aea963, 0xbfc8f8b83c69a60b, 0x3fed906bcf328d46, 0x3fef6297cff75cb0
    .quad 0x3fe6a09e667f3bcd, 0x3fe1c73b39ae68c8, 0x3fe6a09e667f3bcd, 0x3fea9b66290ea1a3
    .quad 0x8000000000000000, 0xbfd87de2a6aea963, 0x3ff0000000000000, 0x3fed906bcf328d46
    .quad 0xbfe6a09e667f3bcd, 0xbfef6297cff75cb0, 0x3fe6a09e667f3bcd, 0x3fc8f8b83c69a60b
    .quad 0x3fd87de2a6aea963, 0x3fc8f8b83c69a60b, 0x3fed906bcf328d46, 0x3fef6297cff75cb0
    .quad 0xbfe6a09e667f3bcd, 0xbfed906bcf328d46, 0x3fe6a09e667f3bcd, 0x3fd87de2a6aea963
    .quad 0xbfed906bcf328d46, 0xbfe1c73b39ae68c8, 0xbfd87de2a6aea963, 0xbfea9b66290ea1a3
.Lwntt_fp_weights_8:
    .quad 0x3ff0000000000000, 0x3fe6a09e667f3bcd, 0x0000000000000000, 0x3fe6a09e667f3bcd
    .quad 0x3ff0000000000000, 0x8000000000000000, 0x0000000000000000, 0x3ff0000000000000
    .quad 0x3ff0000000000000, 0xbfe6a09e667f3bcd, 0x0000000000000000, 0x3fe6a09e667f3bcd
.Lwntt_ntt_forward_weights_1024:
    .word 1, 12485859, 16408154, -22995948
    .word 32, 399571870, 525092969, -735915242
    .word 30535573, 783193, -5094738, -13222085
    .word 977197965, 25063705, -163041565, -423132540
    .word -16550054, -20285014, -13418180, 20635844
    .word -529634046, -649160060, -429407963, 660387305
    .word 29325137, 3632849, -26908952, -15194726
    .word 938461649, 116258262, -861139011, -486260904
    .word 480087, 30889270, -20298743, 20908404
    .word 15363721, 988516960, -649599415, 669109757
    .word 23799111, 12757084, -15756925, 24502160
    .word 761618026, 408251600, -504252370, 784116967
    .word 7293978, 8084907, 29832802, -12132887
    .word 233421539, 258732812, 954707921, -388276077
    .word -30594050, 30631553, -30539558, -32297479
    .word -979069343, 980269512, -977325493, -1033582397
    .word -21353946, -13039589, -6762154, -13919717
    .word -683367971, -417292311, -216402133, -445458126
    .word -16795897, -7870784, 25756895, -29098704
    .word -537501502, -251880458, 824270937, -931215351
    .word 15855359, -15301589, -31748203, -13162431
    .word 507402450, -489680728, -1016004493, -421223495
    .word 19051601, 1573068, 9092495, 30753081
    .word 609688435, 50341248, 290977596, 984158646
    .word -22103634, -369002, -27712716, 20350255
    .word -707359451, -11808785, -886861028, 651247899
    .word 18554308, 8464182, 20456697, 28407941
    .word 593774088, 270870353, 654654251, 909109586
    .word -10630513, -686275, 9277923, 9875695
    .word -340197175, -21962140, 296911654, 316041525
    .word -21150182, 12426590, 23423615, 31541743
    .word -676847125, 397675146, 749601421, 1009397370
    .word 12414426, 3526986, 12339493, -24656063
    .word 397285874, 112870439, 394887872, -789042164
    .word -6286571, 14457039, 10035182, -22975924
    .word -201182548, 462653479, 321145420, -735274435
    .word 15006895, 12709865, -3032612, -27563461
    .word 480249945, 406740499, -97049506, -882084577
    .word 30695401, 29034923, 22970254, -14296130
    .word 982312773, 929174234, 735092984, -457504077
    .word 27371558, 5491605, 21168571, 24619812
    .word 875943306, 175742084, 677435609, 787882061
    .word 3078867, -9775277, -26469521, -28916244
    .word 98529756, -312827953, -847076361, -925376275
    .word -21219051, 4313085, -12529020, -168614
    .word -679051068, 138027142, -400953106, -5395977
    .word -12711589, 18042545, -8986286, 22505241
    .word -406795671, 577396673, -287578700, 720211659
    .word 4880890, -31099606, 6899703, 18986291
    .word 156198011, -995248122, 220803970, 607598388
    .word 7274666, -11389084, 24281972, -13746353
    .word 232803518, -364472928, 777070521, -439910139
    .word -16869854, 4181362, -16550656, -21038004
    .word -539868271, 133811749, -529653312, -673257210
    .word -26725845, -26490643, -33487872, 1884046
    .word -855279229, -847752306, -1071677298, 60293151
    .word 20408719, 26137702, 32106783, 29399740
    .word 653118861, 836457505, 1027479753, 940849091
    .word 4873337, 12512581, 18620884, -26865406
    .word 155956300, 400427026, 595904650, -859745454
    .word 11182850, -21626141, -13299320, 765380
    .word 357873038, -692078743, -425604210, 24493655
    .word -30496639, 16704477, 2761694, 810651
    .word -975952001, 534575884, 88379601, 25942415
    .word -6643137, -19548619, 16586052, 18494534
    .word -212593357, -625593982, 530786053, 591861204
    .word 17969134, -24341564, 14115497, 5745785
    .word 575047378, -778977581, 451723468, 183876340
    .word 23864105, 20705413, -13184797, -16726984
    .word 763697961, 662613649, -421939251, -535296152
    .word 12782365, -21588922, -2638524, -24653563
    .word 409060641, -690887662, -84437920, -788962159
    .word 4643344, -33276589, 28952215, 17834223
    .word 148596075, -1064915829, 926527417, 570729962
    .word 26951094, 25770975, 24406005, 944012
    .word 862487637, 824721525, 781039819, 30210227
    .word -17739004, -31135346, 9012893, 20138622
    .word -567682768, -996391872, 288430176, 644475230
    .word -16754526, -27909857, 15652825, 16951470
    .word -536177550, -893169925, 500920966, 542480142
    .word -11335252, -25427413, -30074572, 14035922
    .word -362750199, -813726870, -962445033, 449176913
    .word -3274326, 2499988, -23783117, -17720782
    .word -104784826, 80004498, -761106187, -567099629
    .word 1020442, -20455583, -9848198, -30287868
    .word 32656137, -654618601, -315161567, -969270921
    .word 17221961, -14767484, -9760690, -17587354
    .word 551136382, -472588325, -312361140, -562829672
    .word 21219900, -6372296, -14740186, 4096541
    .word 679078238, -203925916, -471714736, 131097312
    .word -32132537, -24159378, -21741060, 25545786
    .word -1028303931, -773147274, -695756375, 817515037
    .word -30980015, -12056416, 8876207, -13499444
    .word -991420977, -385828855, 284055957, -432008569
    .word -6102652, 8858511, 12744009, -2460373
    .word -195296781, 283489651, 407833174, -78736741
    .word 21835103, -17155811, 28843482, -10490785
    .word 698765935, -549019453, 923047749, -335725606
    .word -33469154, -13717619, 9707578, -2028596
    .word -1071078285, -438990595, 310661453, -64919033
    .word -1460145, -6738097, -2555798, 3913623
    .word -46727491, -215632262, -81790527, 125243578
    .word -9676184, 24130313, 22839977, -14948513
    .word -309656783, 772217137, 730923865, -478381607
    .word -22395374, 23301965, -23864061, -8165769
    .word -716695701, 745708383, -763696553, -261320554
    .word -3008886, 11476807, -11312533, -11055355
    .word -96290228, 367280236, -362023147, -353792949
    .word -20215641, -20280025, 5306739, 13097970
    .word -646939988, -649000402, 169826011, 419160617
    .word -15409214, 17780916, -11635677, -135157
    .word -493124939, 569024034, -372364386, -4325288
    .word -514051, 1535734, -28241937, -18936923
    .word -16450636, 49146487, -903797134, -606018515
    .word -29795588, 27469157, -9760894, -14721368
    .word -953517000, 879066665, -312367669, -471112523
    .word 29194934, -12532734, -3253561, -21465293
    .word 934294899, -401071962, -104120305, -686931293
    .word 622480, -11044798, -768494, 3192964
    .word 19920576, -353455104, -24593309, 102181083
    .word 22137945, 5831855, -1127300, -16448181
    .word 708457470, 186630748, -36075801, -526373911
    .word -19267502, 21763241, -18088970, 3976833
    .word -616597689, 696466211, -578882364, 127266422
    .word 2282997, 12234989, 5368206, 4150070
    .word 73060362, 391543540, 171793075, 132810344
    .word 27019403, 20699416, -1959016, 26269601
    .word 864673659, 662421733, -62692338, 840678530
    .word 19182226, -14505602, -2113115, -4179672
    .word 613868690, -464207590, -67623806, -133757666
    .word -20349869, -30556102, 17234976, 28041652
    .word -651235547, -977854933, 551552888, 897387623
    .word 14988662, -22580834, -19844292, -13040289
    .word 479666453, -722630783, -635056095, -417314713
    .word -23243484, -24712018, -24776857, 23649427
    .word -743836877, -790832833, -792907807, 756827846
    .word 14359947, -19334861, 10856737, 27715943
    .word 459546346, -618753308, 347436785, 886964299
    .word 8655338, -15104091, 1486136, 8036482
    .word 276987718, -483360407, 47559254, 257183117
    .word 16079417, 10579392, 11651064, -906057
    .word 514572743, 338561203, 372856800, -28995593
    .word 24638671, 3259327, 11511150, -8930806
    .word 788485586, 104304829, 368379279, -285803232
    .word 15432174, -14031444, 16678351, -6508431
    .word 493859703, -449033608, 533739801, -208282501
    .word -13356381, -3502546, 16669824, 21840279
    .word -427430274, -112088312, 533466920, 698931577
    .word -12242174, 2811032, 6342573, -13074301
    .word -391773474, 89958513, 202974722, -418403163
    .word 13803209, 11517907, 7323824, 28250364
    .word 441729642, 368595516, 234376670, 904066814
    .word 16992924, -1619563, -15750081, -13754550
    .word 543806751, -51829179, -504033348, -440172459
    .word -28683352, -15499900, -16061021, -20341515
    .word -917923276, -496027068, -513984035, -650968202
    .word -4501042, -4089575, -26259062, -23166234
    .word -144042133, -130874386, -840341262, -741364726
    .word 11050895, 30242771, -15888605, 20534309
    .word 353650220, 967827729, -508466387, 657137987
    .word 20927520, 11816422, 23338642, -2957174
    .word 669721507, 378148579, 746882119, -94635343
    .word -1869903, 14447879, -13906882, -6984004
    .word -59840547, 462360341, -445047381, -223501766
    .word 16020684, -461623, 3129791, 2422164
    .word 512693173, -14772837, 100159424, 77513978
    .word 20885956, -29248377, 20593133, 27400631
    .word 668391377, -936005179, 659020470, 876873699
    .word -29929978, 7626992, 28237155, -32301174
    .word -957817742, 244078638, 903644101, -1033700645
    .word 11478121, 21542557, 8628152, 27359506
    .word 367322286, 689403892, 276117713, 875557619
    .word -25188965, 27850806, 29089138, -9093733
    .word -806096068, 891280178, 930909220, -291017214
    .word 12955116, -25550780, 16930570, 4658289
    .word 414589010, -817674855, 541811301, 149074345
    .word 16628346, -19116950, -13086588, 1555610
    .word 532139543, -611779731, -418796371, 49782558
    .word -12744215, -19645359, 20428392, -10117500
    .word -407839766, -628689851, 653748436, -323779757
    .word -11323234, -16637435, 9308878, -13828400
    .word -362365600, -532430409, 297902274, -442535804
    .word -22739673, 20245802, 14309696, -16645320
    .word -727713941, 647905199, 457938216, -532682744
    .word 1006786, -14128058, -16775531, 19163869
    .word 32219118, -452125445, -536849751, 613281231
    .word 12471639, 26711948, -23664015, 31376796
    .word 399116802, 854834498, -757294690, 1004118744
    .word 19895332, -2707544, 27906524, -26064092
    .word 636689475, -86646695, 893063263, -834101841
    .word -14942017, 23183738, -18807592, -30326475
    .word -478173722, 741924888, -601879671, -970506421
    .word -10780725, -15349602, -1290124, -7872373
    .word -345004252, -491217238, -41286487, -251931309
    .word -18366201, 2099731, -15682374, -19579099
    .word -587754297, 67195492, -501866592, -626569401
    .word -1251269, 29803971, 25151969, -5460574
    .word -40043051, 953785272, 804912124, -174749031
    .word 31690621, 12924559, 1772291, -27302009
    .word 1014161756, 413611127, 56716773, -873717602
    .word -29299643, 32937130, 5257082, -16241602
    .word -937645791, 1054052479, 168236890, -519762980
    .word -9007194, 5716679, -17223814, 29616062
    .word -288247797, 182944891, -551195682, 947771817
    .word 3911685, 17550683, 32788367, 31420585
    .word 125181559, 561656128, 1049291772, 1005520077
    .word -6482729, 3186279, 32503166, -33485089
    .word -207459987, 101967150, 1040164783, -1071588237
    .word -10240699, -14046388, -20740725, -9135881
    .word -327722366, -449511845, -663743702, -292366032
    .word -5431518, -14676258, -11136562, -6307864
    .word -173819182, -469668915, -356391731, -201863966
    .word 22156130, -21360526, 33350216, -842153
    .word 709039426, -683578544, 1067272037, -26950541
    .word -21835972, -29187851, 5786489, -3251565
    .word -698793745, -934068229, 185178948, -104056430
    .word 4439972, 4170592, -11295010, 17104962
    .word 142087774, 133467088, -361462377, 547392186
    .word 23036505, -14138984, -13275588, -19488736
    .word 737213145, -452475098, -424844740, -623677609
    .word 25944351, -27151951, 8579699, -474086
    .word 830269895, -868915453, 274567122, -15171678
    .word 7828385, -24169995, 14917481, 24155092
    .word 250523607, -773487038, 477388522, 773010113
    .word -10149721, -25095918, 14707482, -9109912
    .word -324810892, -803118382, 470668144, -291534974
    .word -10402955, -26608182, -27570843, -5067900
    .word -332914875, -851513784, -882320815, -162182696
    .word 28150140, 3992820, -22976945, 16850966
    .word 900859451, 127778037, -735307109, 539263818
    .word -30927888, -10838854, -665909, -30792193
    .word -989752811, -346864494, -21310388, -985410306
    .word -3409561, -32444299, -27092784, 2997231
    .word -109112610, -1038280924, -867021994, 95917245
    .word 16080509, 22869313, 12381909, -15297667
    .word 514607689, 731862674, 396245267, -489555217
    .word 18414194, -13855914, 17753081, -19922291
    .word 589290167, -443416305, 568133260, -637552216
    .word -6043933, -20692962, -7134567, -19369167
    .word -193417658, -662215193, -228320076, -619851167
    .word 718410, 4387191, 23983062, 4077430
    .word 22990523, 140398679, 767504817, 130485722
    .word -24825322, -19804935, -15311013, 3281407
    .word -794458782, -633796594, -489982315, 105011432
    .word 32886818, -15538317, -20417412, 9806253
    .word 1052442396, -497256487, -653397054, 313819245
    .word -3450611, -30730627, 15856738, 23877108
    .word -110426290, -983440074, 507446581, 764114082
    .word -19210990, 15981014, -14188164, 7919911
    .word -614789195, 511423655, -454048954, 253452618
    .word 29449538, -17109735, -29006640, 9285365
    .word 942442724, -547544931, -928269123, 297149812
    .word -10466692, 24757075, -6257476, -14694722
    .word -334954583, 792274745, -200251451, -470259799
    .word 21949146, 11568715, -19638230, -15911260
    .word 702415534, 370221471, -628461709, -509191391
.Lwntt_ntt_forward_weights_512:
    .word 1, 16408154, 30535573, -5094738
    .word 32, 525092969, 977197965, -163041565
    .word -16550054, -13418180, 29325137, -26908952
    .word -529634046, -429407963, 938461649, -861139011
    .word 480087, -20298743, 23799111, -15756925
    .word 15363721, -649599415, 761618026, -504252370
    .word 7293978, 29832802, -30594050, -30539558
    .word 233421539, 954707921, -979069343, -977325493
    .word -21353946, -6762154, -16795897, 25756895
    .word -683367971, -216402133, -537501502, 824270937
    .word 15855359, -31748203, 19051601, 9092495
    .word 507402450, -1016004493, 609688435, 290977596
    .word -22103634, -27712716, 18554308, 20456697
    .word -707359451, -886861028, 593774088, 654654251
    .word -10630513, 9277923, -21150182, 23423615
    .word -340197175, 296911654, -676847125, 749601421
    .word 12414426, 12339493, -6286571, 10035182
    .word 397285874, 394887872, -201182548, 321145420
    .word 15006895, -3032612, 30695401, 22970254
    .word 480249945, -97049506, 982312773, 735092984
    .word 27371558, 21168571, 3078867, -26469521
    .word 875943306, 677435609, 98529756, -847076361
    .word -21219051, -12529020, -12711589, -8986286
    .word -679051068, -400953106, -406795671, -287578700
    .word 4880890, 6899703, 7274666, 24281972
    .word 156198011, 220803970, 232803518, 777070521
    .word -16869854, -16550656, -26725845, -33487872
    .word -539868271, -529653312, -855279229, -1071677298
    .word 20408719, 32106783, 4873337, 18620884
    .word 653118861, 1027479753, 155956300, 595904650
    .word 11182850, -13299320, -30496639, 2761694
    .word 357873038, -425604210, -975952001, 88379601
    .word -6643137, 16586052, 17969134, 14115497
    .word -212593357, 530786053, 575047378, 451723468
    .word 23864105, -13184797, 12782365, -2638524
    .word 763697961, -421939251, 409060641, -84437920
    .word 4643344, 28952215, 26951094, 24406005
    .word 148596075, 926527417, 862487637, 781039819
    .word -17739004, 9012893, -16754526, 15652825
    .word -567682768, 288430176, -536177550, 500920966
    .word -11335252, -30074572, -3274326, -23783117
    .word -362750199, -962445033, -104784826, -761106187
    .word 1020442, -9848198, 17221961, -9760690
    .word 32656137, -315161567, 551136382, -312361140
    .word 21219900, -14740186, -32132537, -21741060
    .word 679078238, -471714736, -1028303931, -695756375
    .word -30980015, 8876207, -6102652, 12744009
    .word -991420977, 284055957, -195296781, 407833174
    .word 21835103, 28843482, -33469154, 9707578
    .word 698765935, 923047749, -1071078285, 310661453
    .word -1460145, -2555798, -9676184, 22839977
    .word -46727491, -81790527, -309656783, 730923865
    .word -22395374, -23864061, -3008886, -11312533
    .word -716695701, -763696553, -96290228, -362023147
    .word -20215641, 5306739, -15409214, -11635677
    .word -646939988, 169826011, -493124939, -372364386
    .word -514051, -28241937, -29795588, -9760894
    .word -16450636, -903797134, -953517000, -312367669
    .word 29194934, -3253561, 622480, -768494
    .word 934294899, -104120305, 19920576, -24593309
    .word 22137945, -1127300, -19267502, -18088970
    .word 708457470, -36075801, -616597689, -578882364
    .word 2282997, 5368206, 27019403, -1959016
    .word 73060362, 171793075, 864673659, -62692338
    .word 19182226, -2113115, -20349869, 17234976
    .word 613868690, -67623806, -651235547, 551552888
    .word 14988662, -19844292, -23243484, -24776857
    .word 479666453, -635056095, -743836877, -792907807
    .word 14359947, 10856737, 8655338, 1486136
    .word 459546346, 347436785, 276987718, 47559254
    .word 16079417, 11651064, 24638671, 11511150
    .word 514572743, 372856800, 788485586, 368379279
    .word 15432174, 16678351, -13356381, 16669824
    .word 493859703, 533739801, -427430274, 533466920
    .word -12242174, 6342573, 13803209, 7323824
    .word -391773474, 202974722, 441729642, 234376670
    .word 16992924, -15750081, -28683352, -16061021
    .word 543806751, -504033348, -917923276, -513984035
    .word -4501042, -26259062, 11050895, -15888605
    .word -144042133, -840341262, 353650220, -508466387
    .word 20927520, 23338642, -1869903, -13906882
    .word 669721507, 746882119, -59840547, -445047381
    .word 16020684, 3129791, 20885956, 20593133
    .word 512693173, 100159424, 668391377, 659020470
    .word -29929978, 28237155, 11478121, 8628152
    .word -957817742, 903644101, 367322286, 276117713
    .word -25188965, 29089138, 12955116, 16930570
    .word -806096068, 930909220, 414589010, 541811301
    .word 16628346, -13086588, -12744215, 20428392
    .word 532139543, -418796371, -407839766, 653748436
    .word -11323234, 9308878, -22739673, 14309696
    .word -362365600, 297902274, -727713941, 457938216
    .word 1006786, -16775531, 12471639, -23664015
    .word 32219118, -536849751, 399116802, -757294690
    .word 19895332, 27906524, -14942017, -18807592
    .word 636689475, 893063263, -478173722, -601879671
    .word -10780725, -1290124, -18366201, -15682374
    .word -345004252, -41286487, -587754297, -501866592
    .word -1251269, 25151969, 31690621, 1772291
    .word -40043051, 804912124, 1014161756, 56716773
    .word -29299643, 5257082, -9007194, -17223814
    .word -937645791, 168236890, -288247797, -551195682
    .word 3911685, 32788367, -6482729, 32503166
    .word 125181559, 1049291772, -207459987, 1040164783
    .word -10240699, -20740725, -5431518, -11136562
    .word -327722366, -663743702, -173819182, -356391731
    .word 22156130, 33350216, -21835972, 5786489
    .word 709039426, 1067272037, -698793745, 185178948
    .word 4439972, -11295010, 23036505, -13275588
    .word 142087774, -361462377, 737213145, -424844740
    .word 25944351, 8579699, 7828385, 14917481
    .word 830269895, 274567122, 250523607, 477388522
    .word -10149721, 14707482, -10402955, -27570843
    .word -324810892, 470668144, -332914875, -882320815
    .word 28150140, -22976945, -30927888, -665909
    .word 900859451, -735307109, -989752811, -21310388
    .word -3409561, -27092784, 16080509, 12381909
    .word -109112610, -867021994, 514607689, 396245267
    .word 18414194, 17753081, -6043933, -7134567
    .word 589290167, 568133260, -193417658, -228320076
    .word 718410, 23983062, -24825322, -15311013
    .word 22990523, 767504817, -794458782, -489982315
    .word 32886818, -20417412, -3450611, 15856738
    .word 1052442396, -653397054, -110426290, 507446581
    .word -19210990, -14188164, 29449538, -29006640
    .word -614789195, -454048954, 942442724, -928269123
    .word -10466692, -6257476, 21949146, -19638230
    .word -334954583, -200251451, 702415534, -628461709
.Lwntt_ntt_forward_weights_256:
    .word 1, 30535573, -16550054, 29325137
    .word 32, 977197965, -529634046, 938461649
    .word 480087, 23799111, 7293978, -30594050
    .word 15363721, 761618026, 233421539, -979069343
    .word -21353946, -16795897, 15855359, 19051601
    .word -683367971, -537501502, 507402450, 609688435
    .word -22103634, 18554308, -10630513, -21150182
    .word -707359451, 593774088, -340197175, -676847125
    .word 12414426, -6286571, 15006895, 30695401
    .word 397285874, -201182548, 480249945, 982312773
    .word 27371558, 3078867, -21219051, -12711589
    .word 875943306, 98529756, -679051068, -406795671
    .word 4880890, 7274666, -16869854, -26725845
    .word 156198011, 232803518, -539868271, -855279229
    .word 20408719, 4873337, 11182850, -30496639
    .word 653118861, 155956300, 357873038, -975952001
    .word -6643137, 17969134, 23864105, 12782365
    .word -212593357, 575047378, 763697961, 409060641
    .word 4643344, 26951094, -17739004, -16754526
    .word 148596075, 862487637, -567682768, -536177550
    .word -11335252, -3274326, 1020442, 17221961
    .word -362750199, -104784826, 32656137, 551136382
    .word 21219900, -32132537, -30980015, -6102652
    .word 679078238, -1028303931, -991420977, -195296781
    .word 21835103, -33469154, -1460145, -9676184
    .word 698765935, -1071078285, -46727491, -309656783
    .word -22395374, -3008886, -20215641, -15409214
    .word -716695701, -96290228, -646939988, -493124939
    .word -514051, -29795588, 29194934, 622480
    .word -16450636, -953517000, 934294899, 19920576
    .word 22137945, -19267502, 2282997, 27019403
    .word 708457470, -616597689, 73060362, 864673659
    .word 19182226, -20349869, 14988662, -23243484
    .word 613868690, -651235547, 479666453, -743836877
    .word 14359947, 8655338, 16079417, 24638671
    .word 459546346, 276987718, 514572743, 788485586
    .word 15432174, -13356381, -12242174, 13803209
    .word 493859703, -427430274, -391773474, 441729642
    .word 16992924, -28683352, -4501042, 11050895
    .word 543806751, -917923276, -144042133, 353650220
    .word 20927520, -1869903, 16020684, 20885956
    .word 669721507, -59840547, 512693173, 668391377
    .word -29929978, 11478121, -25188965, 12955116
    .word -957817742, 367322286, -806096068, 414589010
    .word 16628346, -12744215, -11323234, -22739673
    .word 532139543, -407839766, -362365600, -727713941
    .word 1006786, 12471639, 19895332, -14942017
    .word 32219118, 399116802, 636689475, -478173722
    .word -10780725, -18366201, -1251269, 31690621
    .word -345004252, -587754297, -40043051, 1014161756
    .word -29299643, -9007194, 3911685, -6482729
    .word -937645791, -288247797, 125181559, -207459987
    .word -10240699, -5431518, 22156130, -21835972
    .word -327722366, -173819182, 709039426, -698793745
    .word 4439972, 23036505, 25944351, 7828385
    .word 142087774, 737213145, 830269895, 250523607
    .word -10149721, -10402955, 28150140, -30927888
    .word -324810892, -332914875, 900859451, -989752811
    .word -3409561, 16080509, 18414194, -6043933
    .word -109112610, 514607689, 589290167, -193417658
    .word 718410, -24825322, 32886818, -3450611
    .word 22990523, -794458782, 1052442396, -110426290
    .word -19210990, 29449538, -10466692, 21949146
    .word -614789195, 942442724, -334954583, 702415534
.Lwntt_ntt_forward_weights_128:
    .word 1, -16550054, 480087, 7293978
    .word 32, -529634046, 15363721, 233421539
    .word -21353946, 15855359, -22103634, -10630513
    .word -683367971, 507402450, -707359451, -340197175
    .word 12414426, 15006895, 27371558, -21219051
    .word 397285874, 480249945, 875943306, -679051068
    .word 4880890, -16869854, 20408719, 11182850
    .word 156198011, -539868271, 653118861, 357873038
    .word -6643137, 23864105, 4643344, -17739004
    .word -212593357, 763697961, 148596075, -567682768
    .word -11335252, 1020442, 21219900, -30980015
    .word -362750199, 32656137, 679078238, -991420977
    .word 21835103, -1460145, -22395374, -20215641
    .word 698765935, -46727491, -716695701, -646939988
    .word -514051, 29194934, 22137945, 2282997
    .word -16450636, 934294899, 708457470, 73060362
    .word 19182226, 14988662, 14359947, 16079417
    .word 613868690, 479666453, 459546346, 514572743
    .word 15432174, -12242174, 16992924, -4501042
    .word 493859703, -391773474, 543806751, -144042133
    .word 20927520, 16020684, -29929978, -25188965
    .word 669721507, 512693173, -957817742, -806096068
    .word 16628346, -11323234, 1006786, 19895332
    .word 532139543, -362365600, 32219118, 636689475
    .word -10780725, -1251269, -29299643, 3911685
    .word -345004252, -40043051, -937645791, 125181559
    .word -10240699, 22156130, 4439972, 25944351
    .word -327722366, 709039426, 142087774, 830269895
    .word -10149721, 28150140, -3409561, 18414194
    .word -324810892, 900859451, -109112610, 589290167
    .word 718410, 32886818, -19210990, -10466692
    .word 22990523, 1052442396, -614789195, -334954583
.Lwntt_ntt_forward_weights_64:
    .word 1, 480087, -21353946, -22103634
    .word 32, 15363721, -683367971, -707359451
    .word 12414426, 27371558, 4880890, 20408719
    .word 397285874, 875943306, 156198011, 653118861
    .word -6643137, 4643344, -11335252, 21219900
    .word -212593357, 148596075, -362750199, 679078238
    .word 21835103, -22395374, -514051, 22137945
    .word 698765935, -716695701, -16450636, 708457470
    .word 19182226, 14359947, 15432174, 16992924
    .word 613868690, 459546346, 493859703, 543806751
    .word 20927520, -29929978, 16628346, 1006786
    .word 669721507, -957817742, 532139543, 32219118
    .word -10780725, -29299643, -10240699, 4439972
    .word -345004252, -937645791, -327722366, 142087774
    .word -10149721, -3409561, 718410, -19210990
    .word -324810892, -109112610, 22990523, -614789195
.Lwntt_ntt_forward_weights_32:
    .word 1, -21353946, 12414426, 4880890
    .word 32, -683367971, 397285874, 156198011
    .word -6643137, -11335252, 21835103, -514051
    .word -212593357, -362750199, 698765935, -16450636
    .word 19182226, 15432174, 20927520, 16628346
    .word 613868690, 493859703, 669721507, 532139543
    .word -10780725, -10240699, -10149721, 718410
    .word -345004252, -327722366, -324810892, 22990523
.Lwntt_ntt_forward_weights_16:
    .word 1, 12414426, -6643137, 21835103
    .word 32, 397285874, -212593357, 698765935
    .word 19182226, 20927520, -10780725, -10149721
    .word 613868690, 669721507, -345004252, -324810892
.Lwntt_ntt_forward_weights_8:
    .word 1, -6643137, 19182226, -10780725
    .word 32, -212593357, 613868690, -345004252
.Lwntt_ntt_inverse_weights_1024:
    .word 4194304, 29225774, 18466104, 12712081
    .word 134225918, 935281839, 590951388, 406811416
    .word -22749439, 11451444, 7784500, 26107028
    .word -728026472, 366468570, 249119201, 835475877
    .word 11404416, 18328339, -24742434, -20533616
    .word 364963582, 586542639, -791806204, -657115809
    .word -29895100, 23887281, 24401890, -21914150
    .word -956701578, 764439638, 780908131, -701295593
    .word 9776520, -21289542, 26668931, 26444019
    .word 312867731, -681306918, 853457870, 846260247
    .word 23360900, -14329280, 8185594, 5074492
    .word 747594418, -458564942, 261954993, 162393653
    .word 29842816, -30383828, -19548741, -1778556
    .word 955028388, -972341829, -625597886, -56917265
    .word 20718275, 4944775, 10309529, -11423960
    .word 663025258, 158242456, 329925060, -365589028
    .word -24494233, -12650775, -23571954, 3216307
    .word -783863288, -404849504, -754348559, 102928105
    .word -9122729, 11481053, -18301309, 31635713
    .word -291945143, 367416116, -585677626, 1012404593
    .word -23937043, -31352579, 31063837, -19193941
    .word -766032119, -1003343752, 994103444, -614243593
    .word -9632219, -24757302, 22268198, 28855948
    .word -308249817, -792282009, 712625821, 923446685
    .word -29085815, -33291798, -9912982, -19166814
    .word -930802878, -1065402547, -317234782, -613375476
    .word -2756407, 23851586, -20363763, -32117026
    .word -88210407, 763297329, -651680182, -1027807549
    .word -7689981, 5298853, -10558355, -9490569
    .word -246094409, 169573643, -337887978, -303716741
    .word 24450064, 16453572, 18835178, -27459407
    .word 782449793, 526546434, 602762477, -878754646
    .word 18354660, -25331303, -30717393, -8600893
    .word 587384962, -810651162, -983016560, -275245372
    .word 5371736, 12291136, 6008520, 33217204
    .word 171906042, 393340354, 192284373, 1063015393
    .word 7433845, 22145464, -7846223, 28591076
    .word 237897557, 708698093, -251094458, 914970264
    .word -28432259, -24379323, 13699651, 6265414
    .word -909887810, -780185943, 438415584, 200505483
    .word -12350453, 14358045, 24683726, 666016
    .word -395238614, 459485478, 789927434, 21313813
    .word -31380320, -15134110, 20287140, 23085238
    .word -1004231518, -484321073, 649228096, 738772696
    .word 24932747, -29647898, -26853134, 6725814
    .word 797896592, -948790631, -859352726, 215239182
    .word -27459107, 27294061, 28022794, -11883905
    .word -878745045, 873463251, 896784130, -380308167
    .word -17077331, -15126418, 10600404, 27515379
    .word -546507940, -484074914, 339233628, 880545859
    .word 19300661, -26880126, 517494, 25111833
    .word 617658842, -860216523, 16560819, 803627694
    .word -15545585, 11366125, 4469430, -16165950
    .word -497489077, 363738195, 143030488, -517341968
    .word -1447720, 4727430, 21775244, -16586296
    .word -46329867, 151286992, 696850330, -530793861
    .word 29277781, -20646384, 3555511, -15551590
    .word 936946165, -660724606, 113783295, -497681249
    .word 21440881, -20022587, 531710, 9407694
    .word 686150061, -640761883, 17015758, 301064579
    .word 5693055, 24302504, 12585744, -13143895
    .word 182188877, 777727585, 402768385, -420630307
    .word -26092598, 22662635, -22108926, -22254513
    .word -835014089, 725248575, -707528806, -712187874
    .word 28866516, 23663520, 15577094, -3203984
    .word 923784882, 757278849, 498497426, -102533745
    .word 3444691, 10630223, -12444280, -11638032
    .word 110236839, 340187894, -398241261, -372439750
    .word -8775282, -28255023, 12885581, 24873439
    .word -280826160, -904215911, 412363755, 795998620
    .word -289531, 6477559, -22187991, -32921970
    .word -9265557, 207294537, -710059040, -1053567329
    .word 2356688, -991244, 28374475, 10571552
    .word 75418618, -31721744, 908038609, 338310308
    .word 19566588, -17346632, -25435952, 9572833
    .word 626169025, -555126098, -814000134, 306349350
    .word 20923231, 22690242, -27771980, -9067654
    .word 669584250, 726132053, -888757592, -290182635
    .word 2947182, 29653968, -22666026, 19260542
    .word 94315579, 948984883, -725357093, 616374955
    .word -3052569, 11460953, -13298255, 13463971
    .word -97688169, 366772877, -425570128, 430873364
    .word -10790128, -269385, -4759994, 26980334
    .word -345305167, -8620846, -152329103, 863423374
    .word 25713146, -31815687, -27362660, 1625020
    .word 822870884, -1018164113, -875658553, 52003813
    .word -22818190, -28745347, 7786050, -5994964
    .word -730226639, -919907237, 249168804, -191850555
    .word -14904210, 3793412, -23800851, 7768793
    .word -476963824, 121396592, -761673710, 248616547
    .word 6105964, -32755870, 8420392, 13295435
    .word 195402772, -1048251805, 269468987, 425479883
    .word 9873290, -7584047, 11127951, 30754696
    .word 315964560, -242704314, 356116162, 984210329
    .word 4650868, -23241219, -9297342, -29715189
    .word 148836858, -743764393, -297533100, -950944075
    .word 12244370, 24806801, 27621558, 31311857
    .word 391843750, 793866074, 883943794, 1002040569
    .word -5744093, -1275946, -31738700, 2357634
    .word -183822193, -40832764, -1015700378, 75448892
    .word 19592460, 18119042, 4644509, -8951907
    .word 626996980, 579844726, 148633358, -286478505
    .word -6826803, -11083328, 8944264, -9091949
    .word -218471027, -354688139, 286233914, -290960122
    .word 29459691, -33341061, 4492327, -7836631
    .word 942767640, -1066979059, 143763236, -250787495
    .word -13952479, -21616682, -205677, -14848428
    .word -446506574, -691776036, -6582066, -475178692
    .word -29080831, 17695853, 28272136, 32458966
    .word -930643380, 566301852, 904763561, 1038750297
    .word -16526601, -16061714, 30283805, -15708635
    .word -528883505, -514006213, 969140897, -502706995
    .word 17897434, 29330303, 14862979, -24732728
    .word 572752838, 938626971, 475644352, -791495593
    .word 6082475, 1221320, 4218028, -23472380
    .word 194651078, 39084625, 134985133, -751161996
    .word 7423457, 15022631, -11281703, 19761217
    .word 237565120, 480753528, -361036527, 632397533
    .word 24396096, -9801984, -31544645, -29819063
    .word 780722712, -313682629, -1009490239, -954268246
    .word -30621169, -25928157, 4120216, 25271917
    .word -979937204, -829751656, 131854958, 808750694
    .word 26883322, -13545436, -4287768, 16660164
    .word 860318801, -433480403, -137216949, 533157781
    .word 30751633, -13476218, 17838084, -5641329
    .word 984112307, -431265292, 570853522, -180533544
    .word 28645240, 29610883, -16983022, 30153313
    .word 916703617, 947606079, -543489868, 964964898
    .word -19190926, -17093154, -1900110, -30032416
    .word -614147107, -547014307, -60807230, -961095958
    .word 17482992, -13646525, -23441747, -31990979
    .word 559489884, -436715448, -750181680, -1023773799
    .word -1331864, -15443209, -25747590, 29024670
    .word -42622249, -494212845, -823973159, 928846118
    .word 24240060, 3076118, -30229309, -12091423
    .word 775729255, 98441783, -967396919, -386949148
    .word 228634, -28718188, -13015970, -10406
    .word 7316734, -919038096, -416536457, -333012
    .word -25106437, -21399775, -1907296, -21820400
    .word -803455011, -684834589, -61037197, -698295410
    .word 18491419, -23669326, 6914259, -5356865
    .word 591761517, -757464653, 221269790, -171430141
    .word -7359170, -5844878, -14950253, -15587595
    .word -235507811, -187047510, -478437290, -498833479
    .word 9937534, -11542784, 12814102, -4455089
    .word 318020494, -369391628, 410076287, -142571548
    .word -23773759, -5411343, -28680277, -6006651
    .word -760806713, -173173543, -917824870, -192224562
    .word -22484931, -9890618, 30766588, -14093792
    .word -719561700, -316519090, 984590896, -451028866
    .word -10006179, -19679672, -11408011, 21059918
    .word -320217268, -629787934, -365078629, 673958501
    .word 19522572, 5107261, 21866626, 27145101
    .word 624760427, 163442325, 699774732, 868696240
    .word 27174274, -24429688, 8241149, -15998245
    .word 869629833, -781797721, 263732861, -511975081
    .word -24728705, -868171, 23507497, -33117500
    .word -791366849, -27783167, 752285809, -1059824671
    .word -15010734, 4988574, 24560204, -25517232
    .word -480372800, 159644110, 785974488, -816601253
    .word -14531799, -20375735, -11282555, 18531035
    .word -465045945, -652063309, -361063792, 593029307
    .word 1711617, -17657847, 14001965, -1130404
    .word 54775086, -565085586, 448090223, -36175135
    .word 6390799, -3797723, 11432909, 18040155
    .word 204518048, -121534552, 365875414, 577320188
    .word 7781034, -29304783, -10464998, -13157333
    .word 249008283, -937810281, -334900372, -421060349
    .word 21294325, -19920397, 23638240, 4909680
    .word 681459983, -637491604, 756469840, 157119347
    .word -16577322, 17976589, -4293758, -3015256
    .word -530506676, 575285952, -137408641, -96494080
    .word 32413990, 31005024, -32124616, 14430819
    .word 1037310977, 992221314, -1028050444, 461814388
    .word -9174898, 22950643, 30490913, 19636162
    .word -293614652, 734465393, 975768758, 628395529
    .word 32387184, 31681228, -17605191, -32837209
    .word 1036453133, 1013861162, -563400491, -1050854811
    .word -14981814, 21226741, -12593012, -8376798
    .word -479447304, 679297163, -403000975, -268073894
    .word 27280621, -23517572, -26638628, -15297504
    .word 873033145, -752608228, -852488115, -489550000
    .word -11168702, 2871891, 9313496, -18160810
    .word -357420274, 91906120, 298050059, -581181384
    .word 19479987, -19047246, -12526646, -2340622
    .word 623397624, -609549067, -400877134, -74904475
    .word 29229283, 19909636, 6663388, -18985129
    .word 935394134, 637147231, 213241428, -607561202
    .word 28172942, -32003363, -26773920, -27600673
    .word 901589159, -1024170111, -856817723, -883275434
    .word -27462845, 5829515, 32936340, 16501529
    .word -878864669, 186555864, 1054027197, 528081152
    .word 26802699, 14808557, -27385272, 31985278
    .word 857738707, 473902742, -876382181, 1023591356
    .word 16886292, -11351329, 15003878, 19767260
    .word 540394319, -363264695, 480153395, 632590921
    .word 15006299, 22790314, -18120092, -2380028
    .word 480230872, 729334552, -579878328, -76165544
    .word -10025510, 8014364, -26353908, -4305494
    .word -320835897, 256475298, -843376519, -137784216
    .word 15009511, -4076544, -18608192, 14949418
    .word 480333662, -130457369, -595498481, 478410569
    .word 16429757, 32808821, 8333073, -4879129
    .word 525784307, 1049946340, 266674609, -156141656
    .word 14534946, 32953281, 9300116, 12612427
    .word 465146655, 1054569342, 297621873, 403622293
    .word -24866778, 26762140, 16577690, -747812
    .word -795785455, 856440740, 530518452, -23931444
    .word -16152654, -26671417, 9977331, 8271152
    .word -516916470, -853537427, 319294075, 264693016
    .word -13791131, 1214165, -31159048, -17621744
    .word -441343123, 38855651, -997150382, -563930219
    .word -25705664, -31101968, 1155410, 6401360
    .word -822631445, -995323711, 36975376, 204856020
    .word 4677561, -10061040, -28479380, -17277746
    .word 149691086, -321972927, -911395774, -552921611
    .word 15428331, -23458427, -32446384, -28630775
    .word 493736720, -750715473, -1038347648, -916240709
    .word 24512116, 29492795, -12321902, -2543825
    .word 784435578, 943827033, -394324926, -81407367
    .word -11661308, -8042931, -10010075, -5142076
    .word -373184628, -257389498, -320341947, -164556473
    .word -22515431, -1631210, -25185087, -5161694
    .word -720537759, -52201905, -805971965, -165184288
    .word 1771277, -15948521, -18462975, -18118139
    .word 56684323, -510383816, -590851254, -579815829
    .word 2802705, 26614581, 28621122, -13088655
    .word 89692033, 851718564, 915931794, -418862519
    .word -26354560, 22792181, 27894430, 22991508
    .word -843397384, 729394300, 892676231, 735773153
    .word -1080797, 29972641, 29946314, 2172392
    .word -34587615, 959183042, 958340526, 69520786
    .word 28736327, 9749641, 25750524, 16797715
    .word 919618579, 312007551, 824067053, 537559682
    .word 18434958, 9327186, -15091584, -21960696
    .word 589954655, 298488166, -482960158, -702785156
    .word -27500756, -1179804, -11693904, 1285710
    .word -880077895, -37756032, -374227763, 41145231
    .word -25363664, 26995053, 27905276, 3051600
    .word -811686777, 863894411, 893023325, 97657159
    .word 4624977, -25496988, -9875559, 7300829
    .word 148008296, -815953406, -316037173, 233640785
    .word -12705205, -19305040, 6222808, 31987194
    .word -406591370, -617798978, 199142008, 1023652672
    .word -29809443, -30278058, -6080292, -27211082
    .word -953960387, -968956982, -194581217, -870807761
    .word -13909329, 360679, -9604109, -12524087
    .word -445125690, 11542432, -307350243, -400795241
    .word -18021065, 21987872, 8771080, 5490427
    .word -576709271, 703654841, 280691688, 175704386
    .word 6137829, 3014235, 28648417, -17311923
    .word 196422514, 96461406, 916805288, -554015342
    .word 33343287, -17345599, -29772777, 30224185
    .word 1067050296, -555093040, -952787003, 967232941
    .word 15089518, 30634346, -13801948, 12847230
    .word 482894042, 980358894, -441689288, 411136448
.Lwntt_ntt_inverse_weights_512:
    .word 1, 19638230, -21949146, 6257476
    .word 32, 628461709, -702415534, 200251451
    .word 10466692, 29006640, -29449538, 14188164
    .word 334954583, 928269123, -942442724, 454048954
    .word 19210990, -15856738, 3450611, 20417412
    .word 614789195, -507446581, 110426290, 653397054
    .word -32886818, 15311013, 24825322, -23983062
    .word -1052442396, 489982315, 794458782, -767504817
    .word -718410, 7134567, 6043933, -17753081
    .word -22990523, 228320076, 193417658, -568133260
    .word -18414194, -12381909, -16080509, 27092784
    .word -589290167, -396245267, -514607689, 867021994
    .word 3409561, 665909, 30927888, 22976945
    .word 109112610, 21310388, 989752811, 735307109
    .word -28150140, 27570843, 10402955, -14707482
    .word -900859451, 882320815, 332914875, -470668144
    .word 10149721, -14917481, -7828385, -8579699
    .word 324810892, -477388522, -250523607, -274567122
    .word -25944351, 13275588, -23036505, 11295010
    .word -830269895, 424844740, -737213145, 361462377
    .word -4439972, -5786489, 21835972, -33350216
    .word -142087774, -185178948, 698793745, -1067272037
    .word -22156130, 11136562, 5431518, 20740725
    .word -709039426, 356391731, 173819182, 663743702
    .word 10240699, -32503166, 6482729, -32788367
    .word 327722366, -1040164783, 207459987, -1049291772
    .word -3911685, 17223814, 9007194, -5257082
    .word -125181559, 551195682, 288247797, -168236890
    .word 29299643, -1772291, -31690621, -25151969
    .word 937645791, -56716773, -1014161756, -804912124
    .word 1251269, 15682374, 18366201, 1290124
    .word 40043051, 501866592, 587754297, 41286487
    .word 10780725, 18807592, 14942017, -27906524
    .word 345004252, 601879671, 478173722, -893063263
    .word -19895332, 23664015, -12471639, 16775531
    .word -636689475, 757294690, -399116802, 536849751
    .word -1006786, -14309696, 22739673, -9308878
    .word -32219118, -457938216, 727713941, -297902274
    .word 11323234, -20428392, 12744215, 13086588
    .word 362365600, -653748436, 407839766, 418796371
    .word -16628346, -16930570, -12955116, -29089138
    .word -532139543, -541811301, -414589010, -930909220
    .word 25188965, -8628152, -11478121, -28237155
    .word 806096068, -276117713, -367322286, -903644101
    .word 29929978, -20593133, -20885956, -3129791
    .word 957817742, -659020470, -668391377, -100159424
    .word -16020684, 13906882, 1869903, -23338642
    .word -512693173, 445047381, 59840547, -746882119
    .word -20927520, 15888605, -11050895, 26259062
    .word -669721507, 508466387, -353650220, 840341262
    .word 4501042, 16061021, 28683352, 15750081
    .word 144042133, 513984035, 917923276, 504033348
    .word -16992924, -7323824, -13803209, -6342573
    .word -543806751, -234376670, -441729642, -202974722
    .word 12242174, -16669824, 13356381, -16678351
    .word 391773474, -533466920, 427430274, -533739801
    .word -15432174, -11511150, -24638671, -11651064
    .word -493859703, -368379279, -788485586, -372856800
    .word -16079417, -1486136, -8655338, -10856737
    .word -514572743, -47559254, -276987718, -347436785
    .word -14359947, 24776857, 23243484, 19844292
    .word -459546346, 792907807, 743836877, 635056095
    .word -14988662, -17234976, 20349869, 2113115
    .word -479666453, -551552888, 651235547, 67623806
    .word -19182226, 1959016, -27019403, -5368206
    .word -613868690, 62692338, -864673659, -171793075
    .word -2282997, 18088970, 19267502, 1127300
    .word -73060362, 578882364, 616597689, 36075801
    .word -22137945, 768494, -622480, 3253561
    .word -708457470, 24593309, -19920576, 104120305
    .word -29194934, 9760894, 29795588, 28241937
    .word -934294899, 312367669, 953517000, 903797134
    .word 514051, 11635677, 15409214, -5306739
    .word 16450636, 372364386, 493124939, -169826011
    .word 20215641, 11312533, 3008886, 23864061
    .word 646939988, 362023147, 96290228, 763696553
    .word 22395374, -22839977, 9676184, 2555798
    .word 716695701, -730923865, 309656783, 81790527
    .word 1460145, -9707578, 33469154, -28843482
    .word 46727491, -310661453, 1071078285, -923047749
    .word -21835103, -12744009, 6102652, -8876207
    .word -698765935, -407833174, 195296781, -284055957
    .word 30980015, 21741060, 32132537, 14740186
    .word 991420977, 695756375, 1028303931, 471714736
    .word -21219900, 9760690, -17221961, 9848198
    .word -679078238, 312361140, -551136382, 315161567
    .word -1020442, 23783117, 3274326, 30074572
    .word -32656137, 761106187, 104784826, 962445033
    .word 11335252, -15652825, 16754526, -9012893
    .word 362750199, -500920966, 536177550, -288430176
    .word 17739004, -24406005, -26951094, -28952215
    .word 567682768, -781039819, -862487637, -926527417
    .word -4643344, 2638524, -12782365, 13184797
    .word -148596075, 84437920, -409060641, 421939251
    .word -23864105, -14115497, -17969134, -16586052
    .word -763697961, -451723468, -575047378, -530786053
    .word 6643137, -2761694, 30496639, 13299320
    .word 212593357, -88379601, 975952001, 425604210
    .word -11182850, -18620884, -4873337, -32106783
    .word -357873038, -595904650, -155956300, -1027479753
    .word -20408719, 33487872, 26725845, 16550656
    .word -653118861, 1071677298, 855279229, 529653312
    .word 16869854, -24281972, -7274666, -6899703
    .word 539868271, -777070521, -232803518, -220803970
    .word -4880890, 8986286, 12711589, 12529020
    .word -156198011, 287578700, 406795671, 400953106
    .word 21219051, 26469521, -3078867, -21168571
    .word 679051068, 847076361, -98529756, -677435609
    .word -27371558, -22970254, -30695401, 3032612
    .word -875943306, -735092984, -982312773, 97049506
    .word -15006895, -10035182, 6286571, -12339493
    .word -480249945, -321145420, 201182548, -394887872
    .word -12414426, -23423615, 21150182, -9277923
    .word -397285874, -749601421, 676847125, -296911654
    .word 10630513, -20456697, -18554308, 27712716
    .word 340197175, -654654251, -593774088, 886861028
    .word 22103634, -9092495, -19051601, 31748203
    .word 707359451, -290977596, -609688435, 1016004493
    .word -15855359, -25756895, 16795897, 6762154
    .word -507402450, -824270937, 537501502, 216402133
    .word 21353946, 30539558, 30594050, -29832802
    .word 683367971, 977325493, 979069343, -954707921
    .word -7293978, 15756925, -23799111, 20298743
    .word -233421539, 504252370, -761618026, 649599415
    .word -480087, 26908952, -29325137, 13418180
    .word -15363721, 861139011, -938461649, 429407963
    .word 16550054, 5094738, -30535573, -16408154
    .word 529634046, 163041565, -977197965, -525092969
.Lwntt_ntt_inverse_weights_256:
    .word 1, -21949146, 10466692, -29449538
    .word 32, -702415534, 334954583, -942442724
    .word 19210990, 3450611, -32886818, 24825322
    .word 614789195, 110426290, -1052442396, 794458782
    .word -718410, 6043933, -18414194, -16080509
    .word -22990523, 193417658, -589290167, -514607689
    .word 3409561, 30927888, -28150140, 10402955
    .word 109112610, 989752811, -900859451, 332914875
    .word 10149721, -7828385, -25944351, -23036505
    .word 324810892, -250523607, -830269895, -737213145
    .word -4439972, 21835972, -22156130, 5431518
    .word -142087774, 698793745, -709039426, 173819182
    .word 10240699, 6482729, -3911685, 9007194
    .word 327722366, 207459987, -125181559, 288247797
    .word 29299643, -31690621, 1251269, 18366201
    .word 937645791, -1014161756, 40043051, 587754297
    .word 10780725, 14942017, -19895332, -12471639
    .word 345004252, 478173722, -636689475, -399116802
    .word -1006786, 22739673, 11323234, 12744215
    .word -32219118, 727713941, 362365600, 407839766
    .word -16628346, -12955116, 25188965, -11478121
    .word -532139543, -414589010, 806096068, -367322286
    .word 29929978, -20885956, -16020684, 1869903
    .word 957817742, -668391377, -512693173, 59840547
    .word -20927520, -11050895, 4501042, 28683352
    .word -669721507, -353650220, 144042133, 917923276
    .word -16992924, -13803209, 12242174, 13356381
    .word -543806751, -441729642, 391773474, 427430274
    .word -15432174, -24638671, -16079417, -8655338
    .word -493859703, -788485586, -514572743, -276987718
    .word -14359947, 23243484, -14988662, 20349869
    .word -459546346, 743836877, -479666453, 651235547
    .word -19182226, -27019403, -2282997, 19267502
    .word -613868690, -864673659, -73060362, 616597689
    .word -22137945, -622480, -29194934, 29795588
    .word -708457470, -19920576, -934294899, 953517000
    .word 514051, 15409214, 20215641, 3008886
    .word 16450636, 493124939, 646939988, 96290228
    .word 22395374, 9676184, 1460145, 33469154
    .word 716695701, 309656783, 46727491, 1071078285
    .word -21835103, 6102652, 30980015, 32132537
    .word -698765935, 195296781, 991420977, 1028303931
    .word -21219900, -17221961, -1020442, 3274326
    .word -679078238, -551136382, -32656137, 104784826
    .word 11335252, 16754526, 17739004, -26951094
    .word 362750199, 536177550, 567682768, -862487637
    .word -4643344, -12782365, -23864105, -17969134
    .word -148596075, -409060641, -763697961, -575047378
    .word 6643137, 30496639, -11182850, -4873337
    .word 212593357, 975952001, -357873038, -155956300
    .word -20408719, 26725845, 16869854, -7274666
    .word -653118861, 855279229, 539868271, -232803518
    .word -4880890, 12711589, 21219051, -3078867
    .word -156198011, 406795671, 679051068, -98529756
    .word -27371558, -30695401, -15006895, 6286571
    .word -875943306, -982312773, -480249945, 201182548
    .word -12414426, 21150182, 10630513, -18554308
    .word -397285874, 676847125, 340197175, -593774088
    .word 22103634, -19051601, -15855359, 16795897
    .word 707359451, -609688435, -507402450, 537501502
    .word 21353946, 30594050, -7293978, -23799111
    .word 683367971, 979069343, -233421539, -761618026
    .word -480087, -29325137, 16550054, -30535573
    .word -15363721, -938461649, 529634046, -977197965
.Lwntt_ntt_inverse_weights_128:
    .word 1, 10466692, 19210990, -32886818
    .word 32, 334954583, 614789195, -1052442396
    .word -718410, -18414194, 3409561, -28150140
    .word -22990523, -589290167, 109112610, -900859451
    .word 10149721, -25944351, -4439972, -22156130
    .word 324810892, -830269895, -142087774, -709039426
    .word 10240699, -3911685, 29299643, 1251269
    .word 327722366, -125181559, 937645791, 40043051
    .word 10780725, -19895332, -1006786, 11323234
    .word 345004252, -636689475, -32219118, 362365600
    .word -16628346, 25188965, 29929978, -16020684
    .word -532139543, 806096068, 957817742, -512693173
    .word -20927520, 4501042, -16992924, 12242174
    .word -669721507, 144042133, -543806751, 391773474
    .word -15432174, -16079417, -14359947, -14988662
    .word -493859703, -514572743, -459546346, -479666453
    .word -19182226, -2282997, -22137945, -29194934
    .word -613868690, -73060362, -708457470, -934294899
    .word 514051, 20215641, 22395374, 1460145
    .word 16450636, 646939988, 716695701, 46727491
    .word -21835103, 30980015, -21219900, -1020442
    .word -698765935, 991420977, -679078238, -32656137
    .word 11335252, 17739004, -4643344, -23864105
    .word 362750199, 567682768, -148596075, -763697961
    .word 6643137, -11182850, -20408719, 16869854
    .word 212593357, -357873038, -653118861, 539868271
    .word -4880890, 21219051, -27371558, -15006895
    .word -156198011, 679051068, -875943306, -480249945
    .word -12414426, 10630513, 22103634, -15855359
    .word -397285874, 340197175, 707359451, -507402450
    .word 21353946, -7293978, -480087, 16550054
    .word 683367971, -233421539, -15363721, 529634046
.Lwntt_ntt_inverse_weights_64:
    .word 1, 19210990, -718410, 3409561
    .word 32, 614789195, -22990523, 109112610
    .word 10149721, -4439972, 10240699, 29299643
    .word 324810892, -142087774, 327722366, 937645791
    .word 10780725, -1006786, -16628346, 29929978
    .word 345004252, -32219118, -532139543, 957817742
    .word -20927520, -16992924, -15432174, -14359947
    .word -669721507, -543806751, -493859703, -459546346
    .word -19182226, -22137945, 514051, 22395374
    .word -613868690, -708457470, 16450636, 716695701
    .word -21835103, -21219900, 11335252, -4643344
    .word -698765935, -679078238, 362750199, -148596075
    .word 6643137, -20408719, -4880890, -27371558
    .word 212593357, -653118861, -156198011, -875943306
    .word -12414426, 22103634, 21353946, -480087
    .word -397285874, 707359451, 683367971, -15363721
.Lwntt_ntt_inverse_weights_32:
    .word 1, -718410, 10149721, 10240699
    .word 32, -22990523, 324810892, 327722366
    .word 10780725, -16628346, -20927520, -15432174
    .word 345004252, -532139543, -669721507, -493859703
    .word -19182226, 514051, -21835103, 11335252
    .word -613868690, 16450636, -698765935, 362750199
    .word 6643137, -4880890, -12414426, 21353946
    .word 212593357, -156198011, -397285874, 683367971
.Lwntt_ntt_inverse_weights_16:
    .word 1, 10149721, 10780725, -20927520
    .word 32, 324810892, 345004252, -669721507
    .word -19182226, -21835103, 6643137, -12414426
    .word -613868690, -698765935, 212593357, -397285874
.Lwntt_ntt_inverse_weights_8:
    .word 1, 10780725, -19182226, 6643137
    .word 32, 345004252, -613868690, 212593357
.Lwntt_bottom:
    .word 1, 19182226, 1, 19182226
    .word 32, 613868690, 32, 613868690
    .word 1, -19182226, 1, -19182226
    .word 32, -613868690, 32, -613868690
.section .note.GNU-stack,"",%progbits
