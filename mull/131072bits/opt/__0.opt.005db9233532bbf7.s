// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: mull/131072bits/sym/__0.sym.s; SHA-256: 98b647b14ef3cdc38462971db8ca06e67c58668bfb0e8db8bffc392d95f4e72b
// SLOTHY version: 0.1.12; revision unavailable for the runtime snapshot.
// SLOTHY Python source tree SHA-256: 63bbf5d5a8b781c520d9efb9e17b8ebf950f6f043d8fe56c1e80c28f06fe7ac1
// CPU timing model: slothy-related/my_cortex_a76_frontend.py; SHA-256: 7b4ee9e926e9712e410138aee331e0f4e0de7780ffa3cfbc8e986593430857d7
// CPU model revision: repository-local file; version unavailable.
// Architecture model: slothy-related/my_aarch64_neon.py; SHA-256: d20e6ce9134322a433b535ea96321ca6d776953567b8e3942ba27d824872f8a7
// Architecture runtime path: /work/slothy-related/my_aarch64_neon.py; version unavailable.
// CPU timing extension: slothy-related/aarch64_asr.py; SHA-256: 77728e907f6bc8874b80a11a84da5d388d4daa7aabef247f7f21ec025398a325
// CPU timing extension: slothy-related/adds_shift_a76.py; SHA-256: 41d60e5f93ade8226fa445fe7e1e66425124e39b1082c77eeea96ac181f9ae4f
// CPU timing extension: slothy-related/smaddl_a76.py; SHA-256: 8616de846c2fcbd482e0f0605f35506d37cd4c1ec07d6a4bf50cc2d73931d1d8
// CPU timing extension: slothy-related/neon_addp_words.py; SHA-256: cc2fdd958a0a9657891e316f6a4621511ab2d3df757405a6f139f10823a46200
// Architecture extension: slothy-related/aarch64_asr.py; SHA-256: 77728e907f6bc8874b80a11a84da5d388d4daa7aabef247f7f21ec025398a325
// Architecture extension: slothy-related/adds_shift_a76.py; SHA-256: 41d60e5f93ade8226fa445fe7e1e66425124e39b1082c77eeea96ac181f9ae4f
// Architecture extension: slothy-related/smaddl_a76.py; SHA-256: 8616de846c2fcbd482e0f0605f35506d37cd4c1ec07d6a4bf50cc2d73931d1d8
// Architecture extension: slothy-related/neon_addp_words.py; SHA-256: cc2fdd958a0a9657891e316f6a4621511ab2d3df757405a6f139f10823a46200
// Solver: OR-Tools 9.14.6206; execution host: colossus0b.
// Effective configuration: {"allocation_stage": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "allow_renaming": false, "allow_reordering": true, "allow_spills": false, "allow_useless_instructions": true, "architecture_input_binding": "static", "callee_saved_gpr_pool": [], "fixed_vector_regs": [], "functional_only": false, "hints": {"order_hint_orig_order": true, "rename_hint_orig_rename": true}, "inputs_are_outputs": false, "mode": "window", "outputs": ["x0", "x1", "x2", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "pass_scopes": {"allocation": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}, {"begin": "slothy_zone2_begin", "end": "slothy_zone2_end"}, {"begin": "slothy_zone3_begin", "end": "slothy_zone3_end"}, {"begin": "slothy_zone4_begin", "end": "slothy_zone4_end"}, {"begin": "slothy_zone5_begin", "end": "slothy_zone5_end"}, {"begin": "slothy_zone6_begin", "end": "slothy_zone6_end"}, {"begin": "slothy_zone7_begin", "end": "slothy_zone7_end"}, {"begin": "slothy_zone8_begin", "end": "slothy_zone8_end"}, {"begin": "slothy_zone9_begin", "end": "slothy_zone9_end"}, {"begin": "slothy_zone10_begin", "end": "slothy_zone10_end"}, {"begin": "slothy_zone11_begin", "end": "slothy_zone11_end"}, {"begin": "slothy_zone12_begin", "end": "slothy_zone12_end"}, {"begin": "slothy_zone13_begin", "end": "slothy_zone13_end"}, {"begin": "slothy_zone14_begin", "end": "slothy_zone14_end"}, {"begin": "slothy_zone15_begin", "end": "slothy_zone15_end"}, {"begin": "slothy_zone16_begin", "end": "slothy_zone16_end"}, {"begin": "slothy_zone17_begin", "end": "slothy_zone17_end"}, {"begin": "slothy_zone18_begin", "end": "slothy_zone18_end"}, {"begin": "slothy_zone19_begin", "end": "slothy_zone19_end"}, {"begin": "slothy_zone20_begin", "end": "slothy_zone20_end"}, {"begin": "slothy_zone21_begin", "end": "slothy_zone21_end"}, {"begin": "slothy_zone22_begin", "end": "slothy_zone22_end"}, {"begin": "slothy_zone23_begin", "end": "slothy_zone23_end"}, {"begin": "slothy_zone24_begin", "end": "slothy_zone24_end"}]}, "scheduling": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}, {"begin": "slothy_zone2_begin", "end": "slothy_zone2_end"}, {"begin": "slothy_zone3_begin", "end": "slothy_zone3_end"}, {"begin": "slothy_zone4_begin", "end": "slothy_zone4_end"}, {"begin": "slothy_zone5_begin", "end": "slothy_zone5_end"}, {"begin": "slothy_zone6_begin", "end": "slothy_zone6_end"}, {"begin": "slothy_zone7_begin", "end": "slothy_zone7_end"}, {"begin": "slothy_zone8_begin", "end": "slothy_zone8_end"}, {"begin": "slothy_zone9_begin", "end": "slothy_zone9_end"}, {"begin": "slothy_zone10_begin", "end": "slothy_zone10_end"}, {"begin": "slothy_zone11_begin", "end": "slothy_zone11_end"}, {"begin": "slothy_zone12_begin", "end": "slothy_zone12_end"}, {"begin": "slothy_zone13_begin", "end": "slothy_zone13_end"}, {"begin": "slothy_zone14_begin", "end": "slothy_zone14_end"}, {"begin": "slothy_zone15_begin", "end": "slothy_zone15_end"}, {"begin": "slothy_zone16_begin", "end": "slothy_zone16_end"}, {"begin": "slothy_zone17_begin", "end": "slothy_zone17_end"}, {"begin": "slothy_zone18_begin", "end": "slothy_zone18_end"}, {"begin": "slothy_zone19_begin", "end": "slothy_zone19_end"}, {"begin": "slothy_zone20_begin", "end": "slothy_zone20_end"}, {"begin": "slothy_zone21_begin", "end": "slothy_zone21_end"}, {"begin": "slothy_zone22_begin", "end": "slothy_zone22_end"}, {"begin": "slothy_zone23_begin", "end": "slothy_zone23_end"}, {"begin": "slothy_zone24_begin", "end": "slothy_zone24_end"}]}}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "region_boundary_contract": "Explicit shared register state is reserved and declared live in every region", "region_jobs": 12, "region_live_gprs": ["x3", "x4", "x5", "x6", "x7", "x8", "x9"], "region_stages": [{"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 24}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone1_begin", "slothy_zone1_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 24}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone2_begin", "slothy_zone2_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 24}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone3_begin", "slothy_zone3_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 24}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone4_begin", "slothy_zone4_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 24}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone5_begin", "slothy_zone5_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 24}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone6_begin", "slothy_zone6_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 24}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone7_begin", "slothy_zone7_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 24}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone8_begin", "slothy_zone8_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 24}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone9_begin", "slothy_zone9_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 24}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone10_begin", "slothy_zone10_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 24}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone11_begin", "slothy_zone11_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 24}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone12_begin", "slothy_zone12_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 24}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone13_begin", "slothy_zone13_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 24}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone14_begin", "slothy_zone14_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 24}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone15_begin", "slothy_zone15_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 24}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone16_begin", "slothy_zone16_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 24}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone17_begin", "slothy_zone17_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 24}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone18_begin", "slothy_zone18_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 24}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone19_begin", "slothy_zone19_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 24}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone20_begin", "slothy_zone20_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 24}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone21_begin", "slothy_zone21_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 24}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone22_begin", "slothy_zone22_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 24}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone23_begin", "slothy_zone23_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 24}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone24_begin", "slothy_zone24_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 24}}], "regions": [["slothy_zone0_begin", "slothy_zone0_end"], ["slothy_zone1_begin", "slothy_zone1_end"], ["slothy_zone2_begin", "slothy_zone2_end"], ["slothy_zone3_begin", "slothy_zone3_end"], ["slothy_zone4_begin", "slothy_zone4_end"], ["slothy_zone5_begin", "slothy_zone5_end"], ["slothy_zone6_begin", "slothy_zone6_end"], ["slothy_zone7_begin", "slothy_zone7_end"], ["slothy_zone8_begin", "slothy_zone8_end"], ["slothy_zone9_begin", "slothy_zone9_end"], ["slothy_zone10_begin", "slothy_zone10_end"], ["slothy_zone11_begin", "slothy_zone11_end"], ["slothy_zone12_begin", "slothy_zone12_end"], ["slothy_zone13_begin", "slothy_zone13_end"], ["slothy_zone14_begin", "slothy_zone14_end"], ["slothy_zone15_begin", "slothy_zone15_end"], ["slothy_zone16_begin", "slothy_zone16_end"], ["slothy_zone17_begin", "slothy_zone17_end"], ["slothy_zone18_begin", "slothy_zone18_end"], ["slothy_zone19_begin", "slothy_zone19_end"], ["slothy_zone20_begin", "slothy_zone20_end"], ["slothy_zone21_begin", "slothy_zone21_end"], ["slothy_zone22_begin", "slothy_zone22_end"], ["slothy_zone23_begin", "slothy_zone23_end"], ["slothy_zone24_begin", "slothy_zone24_end"]], "reserved_regs": ["flags", "sp", "t0", "t00", "t01", "t02", "t03", "t04", "t05", "t06", "t07", "t0_0", "t0_1", "t0_10", "t0_11", "t0_12", "t0_13", "t0_14", "t0_15", "t0_2", "t0_3", "t0_4", "t0_5", "t0_6", "t0_7", "t0_8", "t0_9", "t1", "t10", "t10_0", "t10_1", "t10_10", "t10_11", "t10_12", "t10_13", "t10_14", "t10_15", "t10_2", "t10_3", "t10_4", "t10_5", "t10_6", "t10_7", "t10_8", "t10_9", "t11", "t11_0", "t11_1", "t11_10", "t11_11", "t11_12", "t11_13", "t11_14", "t11_15", "t11_2", "t11_3", "t11_4", "t11_5", "t11_6", "t11_7", "t11_8", "t11_9", "t12", "t12_0", "t12_1", "t12_10", "t12_11", "t12_12", "t12_13", "t12_14", "t12_15", "t12_2", "t12_3", "t12_4", "t12_5", "t12_6", "t12_7", "t12_8", "t12_9", "t13", "t13_0", "t13_1", "t13_10", "t13_11", "t13_12", "t13_13", "t13_14", "t13_15", "t13_2", "t13_3", "t13_4", "t13_5", "t13_6", "t13_7", "t13_8", "t13_9", "t14", "t14_0", "t14_1", "t14_10", "t14_11", "t14_12", "t14_13", "t14_14", "t14_15", "t14_2", "t14_3", "t14_4", "t14_5", "t14_6", "t14_7", "t14_8", "t14_9", "t15", "t15_0", "t15_1", "t15_10", "t15_11", "t15_12", "t15_13", "t15_14", "t15_15", "t15_2", "t15_3", "t15_4", "t15_5", "t15_6", "t15_7", "t15_8", "t15_9", "t16", "t17", "t18", "t19", "t1_0", "t1_1", "t1_10", "t1_11", "t1_12", "t1_13", "t1_14", "t1_15", "t1_2", "t1_3", "t1_4", "t1_5", "t1_6", "t1_7", "t1_8", "t1_9", "t2", "t20", "t21", "t22", "t23", "t24", "t25", "t26", "t27", "t28", "t29", "t2_0", "t2_1", "t2_10", "t2_11", "t2_12", "t2_13", "t2_14", "t2_15", "t2_2", "t2_3", "t2_4", "t2_5", "t2_6", "t2_7", "t2_8", "t2_9", "t3", "t30", "t31", "t32", "t33", "t34", "t35", "t36", "t37", "t38", "t39", "t3_0", "t3_1", "t3_10", "t3_11", "t3_12", "t3_13", "t3_14", "t3_15", "t3_2", "t3_3", "t3_4", "t3_5", "t3_6", "t3_7", "t3_8", "t3_9", "t4", "t40", "t41", "t42", "t43", "t44", "t45", "t46", "t47", "t48", "t49", "t4_0", "t4_1", "t4_10", "t4_11", "t4_12", "t4_13", "t4_14", "t4_15", "t4_2", "t4_3", "t4_4", "t4_5", "t4_6", "t4_7", "t4_8", "t4_9", "t5", "t50", "t51", "t52", "t53", "t54", "t55", "t56", "t57", "t58", "t59", "t5_0", "t5_1", "t5_10", "t5_11", "t5_12", "t5_13", "t5_14", "t5_15", "t5_2", "t5_3", "t5_4", "t5_5", "t5_6", "t5_7", "t5_8", "t5_9", "t6", "t60", "t61", "t62", "t63", "t64", "t65", "t66", "t67", "t68", "t69", "t6_0", "t6_1", "t6_10", "t6_11", "t6_12", "t6_13", "t6_14", "t6_15", "t6_2", "t6_3", "t6_4", "t6_5", "t6_6", "t6_7", "t6_8", "t6_9", "t7", "t70", "t71", "t72", "t73", "t74", "t75", "t76", "t77", "t78", "t79", "t7_0", "t7_1", "t7_10", "t7_11", "t7_12", "t7_13", "t7_14", "t7_15", "t7_2", "t7_3", "t7_4", "t7_5", "t7_6", "t7_7", "t7_8", "t7_9", "t8", "t80", "t81", "t82", "t83", "t84", "t85", "t86", "t87", "t88", "t89", "t8_0", "t8_1", "t8_10", "t8_11", "t8_12", "t8_13", "t8_14", "t8_15", "t8_2", "t8_3", "t8_4", "t8_5", "t8_6", "t8_7", "t8_8", "t8_9", "t9", "t90", "t91", "t92", "t93", "t94", "t95", "t96", "t97", "t98", "t99", "t9_0", "t9_1", "t9_10", "t9_11", "t9_12", "t9_13", "t9_14", "t9_15", "t9_2", "t9_3", "t9_4", "t9_5", "t9_6", "t9_7", "t9_8", "t9_9", "v10", "v11", "v12", "v13", "v14", "v15", "v8", "v9", "x0", "x1", "x18", "x19", "x2", "x20", "x21", "x22", "x23", "x24", "x25", "x26", "x27", "x28", "x29", "x3", "x30", "x4", "x5", "x6", "x7", "x8", "x9"], "seed": 53, "selfcheck": true, "selftest": false, "software_pipelining": false, "source_metadata": {"id": "mull_131072bits__0", "note": "Seven padded Toom products and exact scalar interpolation over pinned 32768-bit kernels.", "parent": "mull_32768bits__0", "tags": "toom4, signed-evaluation, exact-interpolation, neon-leaf"}, "stalls_first_attempt": 32, "timeout_seconds_per_solver_call": 15.0, "variable_size": true, "window_stage": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 24}, "workers": 3}
// Selfcheck passed. Callable correctness and speed are recorded in README.md.
// @id: mull_131072bits__0
// @tags: toom4, signed-evaluation, exact-interpolation, neon-leaf
// @parent: mull_32768bits__0
// @note: Seven padded Toom products and exact scalar interpolation over pinned 32768-bit kernels.
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9
// Leaf archive: mull/32768bits/opt/__0.opt.70155f1973c146c0.s; SHA-256: 70155f1973c146c0ce326c4a3496af562c563e39de77e3a06cd290b5040c1d6b

.text
.p2align 6
.global mul131072
.type mul131072, %function
mul131072:
    stp x19, x20, [sp, #-80]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x30, [sp, #64]
    mov x19, x0
    mov x20, x1
    mov x21, x2
    sub sp, sp, #20, lsl #12
    sub sp, sp, #192
    mov x22, sp
    add x23, x22, #65536
    add x23, x23, #128
    add x24, x22, #69632
    add x24, x24, #144
    add x0, x22, #0
    add x1, x20, #0
    add x2, x21, #0
    bl .Ltoom_leaf32768
    str xzr, [x22, #8192]
    str xzr, [x22, #8200]
    add x0, x22, #8192
    add x0, x0, #16
    add x1, x20, #12288
    add x2, x21, #12288
    bl .Ltoom_leaf32768
    str xzr, [x22, #16400]
    str xzr, [x22, #16408]
    mov x0, x23
    mov x1, x20
    add x2, x22, #73728
    add x2, x2, #160
    bl .Ltoom_eval_opposites_1
    mov x0, x24
    mov x1, x21
    add x2, x22, #77824
    add x2, x2, #176
    bl .Ltoom_eval_opposites_1
    add x0, x22, #16384
    add x0, x0, #32
    mov x1, x23
    mov x2, x24
    bl .Ltoom_widened_product
    add x0, x22, #24576
    add x0, x0, #48
    add x1, x22, #73728
    add x1, x1, #160
    add x2, x22, #77824
    add x2, x2, #176
    bl .Ltoom_signed_product
    mov x0, x23
    mov x1, x20
    add x2, x22, #73728
    add x2, x2, #160
    bl .Ltoom_eval_opposites_2
    mov x0, x24
    mov x1, x21
    add x2, x22, #77824
    add x2, x2, #176
    bl .Ltoom_eval_opposites_2
    add x0, x22, #32768
    add x0, x0, #64
    mov x1, x23
    mov x2, x24
    bl .Ltoom_widened_product
    add x0, x22, #40960
    add x0, x0, #80
    add x1, x22, #73728
    add x1, x1, #160
    add x2, x22, #77824
    add x2, x2, #176
    bl .Ltoom_signed_product
    mov x0, x23
    mov x1, x20
    bl .Ltoom_eval_half
    mov x0, x24
    mov x1, x21
    bl .Ltoom_eval_half
    add x0, x22, #49152
    add x0, x0, #96
    mov x1, x23
    mov x2, x24
    bl .Ltoom_widened_product
    add x0, x22, #57344
    add x0, x0, #112
    mov x1, x22
    bl .Ltoom_even_one
    add x0, x22, #16384
    add x0, x0, #32
    mov x1, x22
    bl .Ltoom_odd_one
    add x0, x22, #24576
    add x0, x0, #48
    mov x1, x22
    bl .Ltoom_coefficient_four
    add x0, x22, #57344
    add x0, x0, #112
    mov x1, x22
    bl .Ltoom_coefficient_two
    add x0, x22, #32768
    add x0, x0, #64
    mov x1, x22
    bl .Ltoom_odd_two
    add x0, x22, #49152
    add x0, x0, #96
    mov x1, x22
    bl .Ltoom_coefficient_three
    add x0, x22, #32768
    add x0, x0, #64
    add x2, x22, #16384
    add x2, x2, #32
    mov x1, x22
    bl .Ltoom_coefficient_five_one
    mov x0, x19
    mov x1, x22
    bl .Ltoom_copy_output
    mov x25, #0
    add x0, x19, #4096
    add x2, x22, #4096
    add x1, x22, #16384
    add x1, x1, #32
    mov x4, x25
    bl .Ltoom_sum_output
    mov x25, x0
    add x0, x19, #8192
    add x2, x22, #20480
    add x2, x2, #32
    add x1, x22, #57344
    add x1, x1, #112
    ldr x5, [x22, #8192]
    add x4, x25, x5
    bl .Ltoom_sum_output
    mov x25, x0
    add x0, x19, #12288
    add x2, x22, #61440
    add x2, x2, #112
    add x1, x22, #49152
    add x1, x1, #96
    ldr x5, [x22, #24608]
    add x4, x25, x5
    bl .Ltoom_sum_output
    mov x25, x0
    add x0, x19, #16384
    add x2, x22, #53248
    add x2, x2, #96
    add x1, x22, #24576
    add x1, x1, #48
    add x5, x22, #65536
    add x5, x5, #112
    ldr x5, [x5]
    add x4, x25, x5
    bl .Ltoom_sum_output
    mov x25, x0
    add x0, x19, #20480
    add x2, x22, #28672
    add x2, x2, #48
    add x1, x22, #32768
    add x1, x1, #64
    add x5, x22, #57344
    add x5, x5, #96
    ldr x5, [x5]
    add x4, x25, x5
    bl .Ltoom_sum_output
    mov x25, x0
    add x0, x19, #24576
    add x2, x22, #36864
    add x2, x2, #64
    add x1, x22, #8192
    add x1, x1, #16
    add x5, x22, #32768
    add x5, x5, #48
    ldr x5, [x5]
    add x4, x25, x5
    bl .Ltoom_sum_output
    mov x25, x0
    add x0, x19, #28672
    add x1, x22, #12288
    add x1, x1, #16
    add x5, x22, #40960
    add x5, x5, #64
    ldr x5, [x5]
    add x4, x25, x5
    bl .Ltoom_tail_output
    mov x25, x0
    add sp, sp, #192
    add sp, sp, #20, lsl #12
    ldp x27, x30, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #80
    ret
.size mul131072, .-mul131072

.p2align 4
.Ltoom_eval_opposites_1:
    mov x4, #0
    mov x5, #0
    mov x3, #512
.Ltoom_eval_opposites_1_loop:
        slothy_zone0_begin:
                                     // Instructions:    19
                                     // Expected cycles: 4
                                     // Expected IPC:    4.75
                                     //
                                     // ----- cycle (expected) ------>
                                     // 0                        25
                                     // |------------------------|----
        ldr x12, [x1, #0]            // *.............................
        ldr x10, [x1, #8192]         // *.............................
        ldr x17, [x1, #4096]         // *.............................
        adds x10, x12, x10           // *.............................
        ldr x13, [x1, #12288]        // .*............................
        adc x14, xzr, xzr            // .*............................
        adds x13, x17, x13           // .*............................
        adc x11, xzr, xzr            // .*............................
        adds x15, x10, x13           // ..*...........................
        adc x16, x14, x11            // ..*...........................
        adds x15, x15, x4            // ..*...........................
        adc x4, x16, xzr             // ..*...........................
        str x15, [x0]                // ...*..........................
        subs x15, x10, x13           // ...*..........................
        asr x16, x5, #63             // ...*..........................
        sbc x11, x14, x11            // ...*..........................
        adds x15, x15, x5            // ....*.........................
        adc x5, x11, x16             // ....*.........................
        str x15, [x2]                // ....*.........................

                                      // ------ cycle (expected) ------>
                                      // 0                        25
                                      // |------------------------|-----
        // ldr x12, [x1, #0]          // *..............................
        // ldr x10, [x1, #8192]       // *..............................
        // adds x10, x12, x10         // *..............................
        // adc x14, xzr, xzr          // .*.............................
        // ldr x17, [x1, #4096]       // *..............................
        // ldr x13, [x1, #12288]      // .*.............................
        // adds x13, x17, x13         // .*.............................
        // adc x11, xzr, xzr          // .*.............................
        // adds x15, x10, x13         // ..*............................
        // adc x16, x14, x11          // ..*............................
        // adds x15, x15, x4          // ..*............................
        // adc x4, x16, xzr           // ..*............................
        // str x15, [x0]              // ...*...........................
        // subs x15, x10, x13         // ...*...........................
        // sbc x11, x14, x11          // ...*...........................
        // asr x16, x5, #63           // ...*...........................
        // adds x15, x15, x5          // ....*..........................
        // adc x5, x11, x16           // ....*..........................
        // str x15, [x2]              // ....*..........................

        slothy_zone0_end:
    add x0, x0, #8
    add x1, x1, #8
    add x2, x2, #8
    sub x3, x3, #1
    cbnz x3, .Ltoom_eval_opposites_1_loop
    str x4, [x0]
    str x5, [x2]
    ret

.p2align 4
.Ltoom_eval_opposites_2:
    mov x4, #0
    mov x5, #0
    mov x3, #512
.Ltoom_eval_opposites_2_loop:
        slothy_zone1_begin:
                                                  // Instructions:    23
                                                  // Expected cycles: 5
                                                  // Expected IPC:    4.60
                                                  //
                                                  // ----- cycle (expected) ------>
                                                  // 0                        25
                                                  // |------------------------|----
        ldr x12, [x1, #0]                         // *.............................
        ldr x10, [x1, #8192]                      // *.............................
        ldr x13, [x1, #4096]                      // *.............................
        ldr x11, [x1, #12288]                     // *.............................
        adds x15, x12, x10, lsl         #2        // .*............................
        lsr x14, x10, #62                         // .*............................
        lsr x17, x11, #62                         // .*............................
        adc x12, x14, xzr                         // .*............................
        adds x11, x13, x11, lsl         #2        // ..*...........................
        adc x10, x17, xzr                         // ..*...........................
        extr x16, x10, x11, #63                   // ..*...........................
        lsl x14, x11, #1                          // ..*...........................
        adds x10, x15, x14                        // ...*..........................
        adc x11, x12, x16                         // ...*..........................
        adds x17, x10, x4                         // ...*..........................
        str x17, [x0]                             // ...*..........................
        adc x4, x11, xzr                          // ....*.........................
        subs x14, x15, x14                        // ....*.........................
        sbc x10, x12, x16                         // ....*.........................
        adds x11, x14, x5                         // ....*.........................
        asr x12, x5, #63                          // .....*........................
        adc x5, x10, x12                          // .....*........................
        str x11, [x2]                             // .....*........................

                                             // ------ cycle (expected) ------>
                                             // 0                        25
                                             // |------------------------|-----
        // ldr x12, [x1, #0]                 // *..............................
        // ldr x10, [x1, #8192]              // *..............................
        // lsr x14, x10, #62                 // .*.............................
        // adds x15, x12, x10, lsl   #2      // .*.............................
        // adc x12, x14, xzr                 // .*.............................
        // ldr x13, [x1, #4096]              // *..............................
        // ldr x11, [x1, #12288]             // *..............................
        // lsr x17, x11, #62                 // .*.............................
        // adds x11, x13, x11, lsl   #2      // ..*............................
        // adc x10, x17, xzr                 // ..*............................
        // extr x16, x10, x11, #63           // ..*............................
        // lsl x14, x11, #1                  // ..*............................
        // adds x10, x15, x14                // ...*...........................
        // adc x11, x12, x16                 // ...*...........................
        // adds x17, x10, x4                 // ...*...........................
        // adc x4, x11, xzr                  // ....*..........................
        // str x17, [x0]                     // ...*...........................
        // subs x14, x15, x14                // ....*..........................
        // sbc x10, x12, x16                 // ....*..........................
        // asr x12, x5, #63                  // .....*.........................
        // adds x11, x14, x5                 // ....*..........................
        // adc x5, x10, x12                  // .....*.........................
        // str x11, [x2]                     // .....*.........................

        slothy_zone1_end:
    add x0, x0, #8
    add x1, x1, #8
    add x2, x2, #8
    sub x3, x3, #1
    cbnz x3, .Ltoom_eval_opposites_2_loop
    str x4, [x0]
    str x5, [x2]
    ret

.p2align 4
.Ltoom_eval_half:
    mov x4, #0
    mov x3, #256
.Ltoom_eval_half_loop:
        slothy_zone2_begin:
                                       // Instructions:    34
                                       // Expected cycles: 8
                                       // Expected IPC:    4.25
                                       //
                                       // ----- cycle (expected) ------>
                                       // 0                        25
                                       // |------------------------|----
        mov x12, x4                    // *.............................
        asr x10, x4, #63               // *.............................
        ldr x11, [x1, #8]              // *.............................
        ldr x13, [x1, #0]              // *.............................
        mov x17, x10                   // .*............................
        lsl x16, x13, #3               // .*............................
        extr x14, x11, x13, #61        // .*............................
        adds x15, x12, x16             // .*............................
        lsr x13, x11, #61              // ..*...........................
        adcs x12, x10, x14             // ..*...........................
        ldr x10, [x1, #4096]           // ..*...........................
        adc x16, x17, x13              // ..*...........................
        lsl x14, x10, #2               // ...*..........................
        ldr x17, [x1, #4104]           // ...*..........................
        adds x15, x15, x14             // ...*..........................
        extr x11, x17, x10, #62        // ...*..........................
        lsr x13, x17, #62              // ....*.........................
        adcs x17, x12, x11             // ....*.........................
        adc x14, x16, x13              // ....*.........................
        ldr x11, [x1, #8200]           // ....*.........................
        ldr x13, [x1, #8192]           // .....*........................
        extr x16, x11, x13, #63        // .....*........................
        lsl x10, x13, #1               // .....*........................
        lsr x12, x11, #63              // .....*........................
        adds x13, x15, x10             // ......*.......................
        ldr x15, [x1, #12288]          // ......*.......................
        adcs x16, x17, x16             // ......*.......................
        adc x17, x14, x12              // ......*.......................
        ldr x14, [x1, #12296]          // .......*......................
        adds x15, x13, x15             // .......*......................
        adcs x14, x16, x14             // .......*......................
        adc x12, x17, xzr              // .......*......................
        stp x15, x14, [x0]             // ........*.....................
        mov x4, x12                    // ........*.....................

                                        // ------ cycle (expected) ------>
                                        // 0                        25
                                        // |------------------------|-----
        // mov x12, x4                  // *..............................
        // asr x10, x4, #63             // *..............................
        // mov x17, x10                 // .*.............................
        // ldr x13, [x1, #0]            // *..............................
        // ldr x11, [x1, #8]            // *..............................
        // lsl x16, x13, #3             // .*.............................
        // extr x14, x11, x13, #61      // .*.............................
        // lsr x13, x11, #61            // ..*............................
        // adds x15, x12, x16           // .*.............................
        // adcs x12, x10, x14           // ..*............................
        // adc x16, x17, x13            // ..*............................
        // ldr x10, [x1, #4096]         // ..*............................
        // ldr x17, [x1, #4104]         // ...*...........................
        // lsl x14, x10, #2             // ...*...........................
        // extr x11, x17, x10, #62      // ...*...........................
        // lsr x13, x17, #62            // ....*..........................
        // adds x15, x15, x14           // ...*...........................
        // adcs x17, x12, x11           // ....*..........................
        // adc x14, x16, x13            // ....*..........................
        // ldr x13, [x1, #8192]         // .....*.........................
        // ldr x11, [x1, #8200]         // ....*..........................
        // lsl x10, x13, #1             // .....*.........................
        // extr x16, x11, x13, #63      // .....*.........................
        // lsr x12, x11, #63            // .....*.........................
        // adds x13, x15, x10           // ......*........................
        // adcs x16, x17, x16           // ......*........................
        // adc x17, x14, x12            // ......*........................
        // ldr x15, [x1, #12288]        // ......*........................
        // ldr x14, [x1, #12296]        // .......*.......................
        // adds x15, x13, x15           // .......*.......................
        // adcs x14, x16, x14           // .......*.......................
        // adc x12, x17, xzr            // .......*.......................
        // mov x4, x12                  // ........*......................
        // stp x15, x14, [x0]           // ........*......................

        slothy_zone2_end:
    add x0, x0, #16
    add x1, x1, #16
    sub x3, x3, #1
    cbnz x3, .Ltoom_eval_half_loop
    str x4, [x0]
    ret

.p2align 4
.Ltoom_widened_product:
    stp x19, x20, [sp, #-32]!
    stp x21, x30, [sp, #16]
    mov x19, x0
    mov x20, x1
    mov x21, x2
    bl .Ltoom_leaf32768
    add x0, x19, #4096
    mov x1, x20
    mov x2, x21
    ldr x7, [x1, #4096]
    ldr x8, [x2, #4096]
    mov x4, #0
    mov x3, #512
.Ltoom_widened_product_loop:
        slothy_zone3_begin:
                                  // Instructions:    14
                                  // Expected cycles: 3
                                  // Expected IPC:    4.67
                                  //
                                  // ----- cycle (expected) ------>
                                  // 0                        25
                                  // |------------------------|----
        ldr x12, [x1]             // *.............................
        ldr x10, [x2]             // *.............................
        ldr x14, [x0]             // *.............................
        mul x17, x12, x8          // *.............................
        umulh x12, x12, x8        // .*............................
        mul x11, x10, x7          // .*............................
        umulh x10, x10, x7        // .*............................
        adds x11, x17, x11        // .*............................
        adc x13, x12, x10         // ..*...........................
        adds x12, x11, x14        // ..*...........................
        adc x14, x13, xzr         // ..*...........................
        adds x10, x12, x4         // ..*...........................
        adc x4, x14, xzr          // ...*..........................
        str x10, [x0]             // ...*..........................

                                   // ------ cycle (expected) ------>
                                   // 0                        25
                                   // |------------------------|-----
        // ldr x12, [x1]           // *..............................
        // ldr x10, [x2]           // *..............................
        // ldr x14, [x0]           // *..............................
        // mul x17, x12, x8        // *..............................
        // umulh x12, x12, x8      // .*.............................
        // mul x11, x10, x7        // .*.............................
        // umulh x10, x10, x7      // .*.............................
        // adds x11, x17, x11      // .*.............................
        // adc x13, x12, x10       // ..*............................
        // adds x12, x11, x14      // ..*............................
        // adc x14, x13, xzr       // ..*............................
        // adds x10, x12, x4       // ..*............................
        // adc x4, x14, xzr        // ...*...........................
        // str x10, [x0]           // ...*...........................

        slothy_zone3_end:
    add x0, x0, #8
    add x1, x1, #8
    add x2, x2, #8
    sub x3, x3, #1
    cbnz x3, .Ltoom_widened_product_loop
    madd x4, x7, x8, x4
    stp x4, xzr, [x0]
    ldp x21, x30, [sp, #16]
    ldp x19, x20, [sp], #32
    ret

.p2align 4
.Ltoom_signed_product:
    stp x19, x20, [sp, #-32]!
    stp x21, x30, [sp, #16]
    mov x19, x0
    mov x20, x1
    mov x21, x2
    bl .Ltoom_leaf32768
    add x0, x19, #4096
    mov x1, x20
    mov x2, x21
    ldr x7, [x1, #4096]
    ldr x8, [x2, #4096]
    mov x4, #0
    mov x3, #512
    asr x5, x7, #63
    asr x6, x8, #63
.Ltoom_signed_product_loop:
        slothy_zone4_begin:
                                  // Instructions:    19
                                  // Expected cycles: 4
                                  // Expected IPC:    4.75
                                  //
                                  // ----- cycle (expected) ------>
                                  // 0                        25
                                  // |------------------------|----
        ldr x12, [x1]             // *.............................
        ldr x10, [x2]             // *.............................
        ldr x14, [x0]             // *.............................
        mul x17, x12, x8          // *.............................
        and x15, x10, x5          // .*............................
        umulh x13, x12, x8        // .*............................
        and x12, x12, x6          // .*............................
        mul x11, x10, x7          // .*............................
        sub x12, x13, x12         // ..*...........................
        umulh x16, x10, x7        // ..*...........................
        adds x17, x17, x11        // ..*...........................
        sub x10, x16, x15         // ..*...........................
        asr x15, x4, #63          // ...*..........................
        adc x16, x12, x10         // ...*..........................
        adds x13, x17, x14        // ...*..........................
        adc x10, x16, xzr         // ...*..........................
        adds x13, x13, x4         // ....*.........................
        adc x4, x10, x15          // ....*.........................
        str x13, [x0]             // ....*.........................

                                   // ------ cycle (expected) ------>
                                   // 0                        25
                                   // |------------------------|-----
        // ldr x12, [x1]           // *..............................
        // ldr x10, [x2]           // *..............................
        // ldr x14, [x0]           // *..............................
        // mul x17, x12, x8        // *..............................
        // umulh x13, x12, x8      // .*.............................
        // mul x11, x10, x7        // .*.............................
        // umulh x16, x10, x7      // ..*............................
        // and x12, x12, x6        // .*.............................
        // and x15, x10, x5        // .*.............................
        // sub x12, x13, x12       // ..*............................
        // sub x10, x16, x15       // ..*............................
        // asr x15, x4, #63        // ...*...........................
        // adds x17, x17, x11      // ..*............................
        // adc x16, x12, x10       // ...*...........................
        // adds x13, x17, x14      // ...*...........................
        // adc x10, x16, xzr       // ...*...........................
        // adds x13, x13, x4       // ....*..........................
        // adc x4, x10, x15        // ....*..........................
        // str x13, [x0]           // ....*..........................

        slothy_zone4_end:
    add x0, x0, #8
    add x1, x1, #8
    add x2, x2, #8
    sub x3, x3, #1
    cbnz x3, .Ltoom_signed_product_loop
    madd x4, x7, x8, x4
    asr x5, x4, #63
    stp x4, x5, [x0]
    ldp x21, x30, [sp, #16]
    ldp x19, x20, [sp], #32
    ret

.p2align 4
.Ltoom_even_one:
    mov x4, #0
    mov x3, #512
        slothy_zone5_begin:
                                       // Instructions:    32
                                       // Expected cycles: 8
                                       // Expected IPC:    4.00
                                       //
                                       // ----- cycle (expected) ------>
                                       // 0                        25
                                       // |------------------------|----
        mov x12, x4                    // *.............................
        asr x10, x4, #63               // *.............................
        ldr x13, [x1, #16424]          // *.............................
        ldr x17, [x1, #16416]          // *.............................
        mov x14, x10                   // .*............................
        ldr x15, [x1, #24632]          // .*............................
        adds x17, x12, x17             // .*............................
        ldr x12, [x1, #24624]          // .*............................
        adcs x13, x10, x13             // ..*...........................
        adc x11, x14, xzr              // ..*...........................
        ldr x14, [x1, #8]              // ..*...........................
        adds x10, x17, x12             // ..*...........................
        ldr x17, [x1, #0]              // ...*..........................
        adcs x16, x13, x15             // ...*..........................
        adc x13, x11, xzr              // ...*..........................
        lsl x15, x17, #1               // ...*..........................
        extr x11, x14, x17, #63        // ....*.........................
        ldr x17, [x1, #8208]           // ....*.........................
        subs x15, x10, x15             // ....*.........................
        lsr x14, x14, #63              // ....*.........................
        sbcs x16, x16, x11             // .....*........................
        ldr x11, [x1, #8216]           // .....*........................
        sbc x12, x13, x14              // .....*........................
        extr x10, x11, x17, #63        // .....*........................
        lsr x11, x11, #63              // ......*.......................
        lsl x14, x17, #1               // ......*.......................
        subs x17, x15, x14             // ......*.......................
        mov x5, x17                    // ......*.......................
        sbcs x14, x16, x10             // .......*......................
        sbc x13, x12, x11              // .......*......................
        mov x9, x14                    // .......*......................
        mov x4, x13                    // .......*......................

                                        // ------ cycle (expected) ------>
                                        // 0                        25
                                        // |------------------------|-----
        // mov x12, x4                  // *..............................
        // asr x10, x4, #63             // *..............................
        // mov x14, x10                 // .*.............................
        // ldr x17, [x1, #16416]        // *..............................
        // ldr x13, [x1, #16424]        // *..............................
        // adds x17, x12, x17           // .*.............................
        // adcs x13, x10, x13           // ..*............................
        // adc x11, x14, xzr            // ..*............................
        // ldr x12, [x1, #24624]        // .*.............................
        // ldr x15, [x1, #24632]        // .*.............................
        // adds x10, x17, x12           // ..*............................
        // adcs x16, x13, x15           // ...*...........................
        // adc x13, x11, xzr            // ...*...........................
        // ldr x17, [x1, #0]            // ...*...........................
        // ldr x14, [x1, #8]            // ..*............................
        // lsl x15, x17, #1             // ...*...........................
        // extr x11, x14, x17, #63      // ....*..........................
        // lsr x14, x14, #63            // ....*..........................
        // subs x15, x10, x15           // ....*..........................
        // sbcs x16, x16, x11           // .....*.........................
        // sbc x12, x13, x14            // .....*.........................
        // ldr x17, [x1, #8208]         // ....*..........................
        // ldr x11, [x1, #8216]         // .....*.........................
        // lsl x14, x17, #1             // ......*........................
        // extr x10, x11, x17, #63      // .....*.........................
        // lsr x11, x11, #63            // ......*........................
        // subs x17, x15, x14           // ......*........................
        // sbcs x14, x16, x10           // .......*.......................
        // sbc x13, x12, x11            // .......*.......................
        // mov x4, x13                  // .......*.......................
        // mov x5, x17                  // ......*........................
        // mov x9, x14                  // .......*.......................

        slothy_zone5_end:
    add x1, x1, #16
.Ltoom_even_one_loop:
        slothy_zone6_begin:
                                       // Instructions:    35
                                       // Expected cycles: 8
                                       // Expected IPC:    4.38
                                       //
                                       // ----- cycle (expected) ------>
                                       // 0                        25
                                       // |------------------------|----
        mov x12, x4                    // *.............................
        asr x10, x4, #63               // *.............................
        ldr x13, [x1, #16424]          // *.............................
        ldr x17, [x1, #16416]          // *.............................
        mov x14, x10                   // .*............................
        ldr x11, [x1, #24632]          // .*............................
        adds x16, x12, x17             // .*............................
        adcs x17, x10, x13             // .*............................
        ldr x10, [x1, #24624]          // ..*...........................
        adc x13, x14, xzr              // ..*...........................
        adds x14, x16, x10             // ..*...........................
        ldr x10, [x1, #0]              // ..*...........................
        adcs x12, x17, x11             // ...*..........................
        adc x16, x13, xzr              // ...*..........................
        ldr x13, [x1, #8]              // ...*..........................
        lsl x15, x10, #1               // ...*..........................
        ldr x11, [x1, #8216]           // ....*.........................
        subs x14, x14, x15             // ....*.........................
        extr x10, x13, x10, #63        // ....*.........................
        lsr x17, x13, #63              // ....*.........................
        sbcs x15, x12, x10             // .....*........................
        ldr x12, [x1, #8208]           // .....*........................
        sbc x13, x16, x17              // .....*........................
        extr x16, x9, x5, #1           // .....*........................
        lsl x10, x12, #1               // ......*.......................
        extr x12, x11, x12, #63        // ......*.......................
        subs x10, x14, x10             // ......*.......................
        lsr x11, x11, #63              // ......*.......................
        mov x5, x10                    // .......*......................
        sbcs x17, x15, x12             // .......*......................
        extr x12, x10, x9, #1          // .......*......................
        mov x9, x17                    // .......*......................
        sbc x15, x13, x11              // ........*.....................
        mov x4, x15                    // ........*.....................
        stp x16, x12, [x0]             // ........*.....................

                                        // ------ cycle (expected) ------>
                                        // 0                        25
                                        // |------------------------|-----
        // mov x12, x4                  // *..............................
        // asr x10, x4, #63             // *..............................
        // mov x14, x10                 // .*.............................
        // ldr x17, [x1, #16416]        // *..............................
        // ldr x13, [x1, #16424]        // *..............................
        // adds x16, x12, x17           // .*.............................
        // adcs x17, x10, x13           // .*.............................
        // adc x13, x14, xzr            // ..*............................
        // ldr x10, [x1, #24624]        // ..*............................
        // ldr x11, [x1, #24632]        // .*.............................
        // adds x14, x16, x10           // ..*............................
        // adcs x12, x17, x11           // ...*...........................
        // adc x16, x13, xzr            // ...*...........................
        // ldr x10, [x1, #0]            // ..*............................
        // ldr x13, [x1, #8]            // ...*...........................
        // lsl x15, x10, #1             // ...*...........................
        // extr x10, x13, x10, #63      // ....*..........................
        // lsr x17, x13, #63            // ....*..........................
        // subs x14, x14, x15           // ....*..........................
        // sbcs x15, x12, x10           // .....*.........................
        // sbc x13, x16, x17            // .....*.........................
        // ldr x12, [x1, #8208]         // .....*.........................
        // ldr x11, [x1, #8216]         // ....*..........................
        // lsl x10, x12, #1             // ......*........................
        // extr x12, x11, x12, #63      // ......*........................
        // lsr x11, x11, #63            // ......*........................
        // subs x10, x14, x10           // ......*........................
        // sbcs x17, x15, x12           // .......*.......................
        // sbc x15, x13, x11            // ........*......................
        // mov x4, x15                  // ........*......................
        // extr x16, x9, x5, #1         // .....*.........................
        // extr x12, x10, x9, #1        // .......*.......................
        // mov x5, x10                  // .......*.......................
        // mov x9, x17                  // .......*.......................
        // stp x16, x12, [x0]           // ........*......................

        slothy_zone6_end:
    add x0, x0, #16
    add x1, x1, #16
    sub x3, x3, #1
    cbnz x3, .Ltoom_even_one_loop
        slothy_zone7_begin:
                                    // Instructions:    3
                                    // Expected cycles: 0
                                    // Expected IPC:    0.00
                                    //
                                    // ----- cycle (expected) ------>
                                    // 0                        25
                                    // |------------------------|----
        extr x12, x9, x5, #1        // *.............................
        lsr x10, x9, #1             // *.............................
        stp x12, x10, [x0]          // *.............................

                                     // ------ cycle (expected) ------>
                                     // 0                        25
                                     // |------------------------|-----
        // extr x12, x9, x5, #1      // *..............................
        // lsr x10, x9, #1           // *..............................
        // stp x12, x10, [x0]        // *..............................

        slothy_zone7_end:
    ret

.p2align 4
.Ltoom_odd_one:
    mov x4, #0
    mov x3, #512
        slothy_zone8_begin:
                                     // Instructions:    16
                                     // Expected cycles: 4
                                     // Expected IPC:    4.00
                                     //
                                     // ----- cycle (expected) ------>
                                     // 0                        25
                                     // |------------------------|----
        mov x12, x4                  // *.............................
        asr x10, x4, #63             // *.............................
        ldr x13, [x1, #16424]        // *.............................
        ldr x17, [x1, #16416]        // *.............................
        mov x14, x10                 // .*............................
        adds x11, x12, x17           // .*............................
        adcs x17, x10, x13           // .*............................
        ldr x16, [x1, #24624]        // .*............................
        ldr x15, [x1, #24632]        // ..*...........................
        adc x13, x14, xzr            // ..*...........................
        subs x11, x11, x16           // ..*...........................
        sbcs x16, x17, x15           // ..*...........................
        sbc x15, x13, xzr            // ...*..........................
        mov x5, x11                  // ...*..........................
        mov x9, x16                  // ...*..........................
        mov x4, x15                  // ...*..........................

                                      // ------ cycle (expected) ------>
                                      // 0                        25
                                      // |------------------------|-----
        // mov x12, x4                // *..............................
        // asr x10, x4, #63           // *..............................
        // mov x14, x10               // .*.............................
        // ldr x17, [x1, #16416]      // *..............................
        // ldr x13, [x1, #16424]      // *..............................
        // adds x11, x12, x17         // .*.............................
        // adcs x17, x10, x13         // .*.............................
        // adc x13, x14, xzr          // ..*............................
        // ldr x16, [x1, #24624]      // .*.............................
        // ldr x15, [x1, #24632]      // ..*............................
        // subs x11, x11, x16         // ..*............................
        // sbcs x16, x17, x15         // ..*............................
        // sbc x15, x13, xzr          // ...*...........................
        // mov x4, x15                // ...*...........................
        // mov x5, x11                // ...*...........................
        // mov x9, x16                // ...*...........................

        slothy_zone8_end:
    add x1, x1, #16
.Ltoom_odd_one_loop:
        slothy_zone9_begin:
                                     // Instructions:    19
                                     // Expected cycles: 4
                                     // Expected IPC:    4.75
                                     //
                                     // ----- cycle (expected) ------>
                                     // 0                        25
                                     // |------------------------|----
        mov x12, x4                  // *.............................
        asr x10, x4, #63             // *.............................
        ldr x13, [x1, #16424]        // *.............................
        ldr x17, [x1, #16416]        // *.............................
        mov x14, x10                 // .*............................
        ldr x16, [x1, #24624]        // .*............................
        ldr x15, [x1, #24632]        // .*............................
        adds x12, x12, x17           // .*............................
        adcs x11, x10, x13           // ..*...........................
        adc x17, x14, xzr            // ..*...........................
        subs x13, x12, x16           // ..*...........................
        extr x16, x9, x5, #1         // ..*...........................
        sbcs x11, x11, x15           // ...*..........................
        mov x5, x13                  // ...*..........................
        extr x15, x13, x9, #1        // ...*..........................
        mov x9, x11                  // ...*..........................
        stp x16, x15, [x0]           // ....*.........................
        sbc x15, x17, xzr            // ....*.........................
        mov x4, x15                  // ....*.........................

                                      // ------ cycle (expected) ------>
                                      // 0                        25
                                      // |------------------------|-----
        // mov x12, x4                // *..............................
        // asr x10, x4, #63           // *..............................
        // mov x14, x10               // .*.............................
        // ldr x17, [x1, #16416]      // *..............................
        // ldr x13, [x1, #16424]      // *..............................
        // adds x12, x12, x17         // .*.............................
        // adcs x11, x10, x13         // ..*............................
        // adc x17, x14, xzr          // ..*............................
        // ldr x16, [x1, #24624]      // .*.............................
        // ldr x15, [x1, #24632]      // .*.............................
        // subs x13, x12, x16         // ..*............................
        // sbcs x11, x11, x15         // ...*...........................
        // sbc x15, x17, xzr          // ....*..........................
        // mov x4, x15                // ....*..........................
        // extr x16, x9, x5, #1       // ..*............................
        // extr x15, x13, x9, #1      // ...*...........................
        // mov x5, x13                // ...*...........................
        // mov x9, x11                // ...*...........................
        // stp x16, x15, [x0]         // ....*..........................

        slothy_zone9_end:
    add x0, x0, #16
    add x1, x1, #16
    sub x3, x3, #1
    cbnz x3, .Ltoom_odd_one_loop
        slothy_zone10_begin:
                                    // Instructions:    3
                                    // Expected cycles: 0
                                    // Expected IPC:    0.00
                                    //
                                    // ----- cycle (expected) ------>
                                    // 0                        25
                                    // |------------------------|----
        extr x12, x9, x5, #1        // *.............................
        lsr x10, x9, #1             // *.............................
        stp x12, x10, [x0]          // *.............................

                                     // ------ cycle (expected) ------>
                                     // 0                        25
                                     // |------------------------|-----
        // extr x12, x9, x5, #1      // *..............................
        // lsr x10, x9, #1           // *..............................
        // stp x12, x10, [x0]        // *..............................

        slothy_zone10_end:
    ret

.p2align 4
.Ltoom_coefficient_four:
    add x2, x1, #32768
    mov x4, #0
    mov x3, #512
    mov x7, #3
    movz x8, #43691
    movk x8, #43690, lsl #16
    movk x8, #43690, lsl #32
    movk x8, #43690, lsl #48
    mov x6, #0
        slothy_zone11_begin:
                                       // Instructions:    40
                                       // Expected cycles: 10
                                       // Expected IPC:    4.00
                                       //
                                       // ----- cycle (expected) ------>
                                       // 0                        25
                                       // |------------------------|----
        mov x12, x4                    // *.............................
        asr x10, x4, #63               // *.............................
        ldr x13, [x2, #72]             // *.............................
        ldr x17, [x2, #64]             // *.............................
        mov x14, x10                   // .*............................
        ldr x15, [x2, #8280]           // .*............................
        adds x12, x12, x17             // .*............................
        adcs x11, x10, x13             // .*............................
        ldr x16, [x1, #0]              // ..*...........................
        ldr x17, [x2, #8272]           // ..*...........................
        adc x14, x14, xzr              // ..*...........................
        ldr x13, [x1, #8]              // ..*...........................
        adds x17, x12, x17             // ...*..........................
        extr x12, x13, x16, #63        // ...*..........................
        adcs x15, x11, x15             // ...*..........................
        lsr x11, x13, #63              // ...*..........................
        adc x10, x14, xzr              // ....*.........................
        lsl x14, x16, #1               // ....*.........................
        subs x13, x17, x14             // ....*.........................
        ldr x14, [x1, #8216]           // ....*.........................
        sbcs x16, x15, x12             // .....*........................
        ldr x15, [x1, #8208]           // .....*........................
        sbc x17, x10, x11              // .....*........................
        extr x10, x14, x15, #57        // .....*........................
        lsl x12, x15, #7               // ......*.......................
        subs x12, x13, x12             // ......*.......................
        lsr x14, x14, #57              // ......*.......................
        ldr x11, [x2, #24688]          // ......*.......................
        sbcs x10, x16, x10             // .......*......................
        sbc x17, x17, x14              // .......*......................
        lsl x15, x11, #3               // .......*......................
        ldr x14, [x2, #24696]          // .......*......................
        extr x13, x14, x11, #61        // ........*.....................
        subs x11, x12, x15             // ........*.....................
        lsr x14, x14, #61              // ........*.....................
        mov x5, x11                    // ........*.....................
        sbcs x13, x10, x13             // .........*....................
        sbc x12, x17, x14              // .........*....................
        mov x9, x13                    // .........*....................
        mov x4, x12                    // .........*....................

                                        // ------ cycle (expected) ------>
                                        // 0                        25
                                        // |------------------------|-----
        // mov x12, x4                  // *..............................
        // asr x10, x4, #63             // *..............................
        // mov x14, x10                 // .*.............................
        // ldr x17, [x2, #64]           // *..............................
        // ldr x13, [x2, #72]           // *..............................
        // adds x12, x12, x17           // .*.............................
        // adcs x11, x10, x13           // .*.............................
        // adc x14, x14, xzr            // ..*............................
        // ldr x17, [x2, #8272]         // ..*............................
        // ldr x15, [x2, #8280]         // .*.............................
        // adds x17, x12, x17           // ...*...........................
        // adcs x15, x11, x15           // ...*...........................
        // adc x10, x14, xzr            // ....*..........................
        // ldr x16, [x1, #0]            // ..*............................
        // ldr x13, [x1, #8]            // ..*............................
        // lsl x14, x16, #1             // ....*..........................
        // extr x12, x13, x16, #63      // ...*...........................
        // lsr x11, x13, #63            // ...*...........................
        // subs x13, x17, x14           // ....*..........................
        // sbcs x16, x15, x12           // .....*.........................
        // sbc x17, x10, x11            // .....*.........................
        // ldr x15, [x1, #8208]         // .....*.........................
        // ldr x14, [x1, #8216]         // ....*..........................
        // lsl x12, x15, #7             // ......*........................
        // extr x10, x14, x15, #57      // .....*.........................
        // lsr x14, x14, #57            // ......*........................
        // subs x12, x13, x12           // ......*........................
        // sbcs x10, x16, x10           // .......*.......................
        // sbc x17, x17, x14            // .......*.......................
        // ldr x11, [x2, #24688]        // ......*........................
        // ldr x14, [x2, #24696]        // .......*.......................
        // lsl x15, x11, #3             // .......*.......................
        // extr x13, x14, x11, #61      // ........*......................
        // lsr x14, x14, #61            // ........*......................
        // subs x11, x12, x15           // ........*......................
        // sbcs x13, x10, x13           // .........*.....................
        // sbc x12, x17, x14            // .........*.....................
        // mov x4, x12                  // .........*.....................
        // mov x5, x11                  // ........*......................
        // mov x9, x13                  // .........*.....................

        slothy_zone11_end:
    add x1, x1, #16
    add x2, x2, #16
.Ltoom_coefficient_four_loop:
        slothy_zone12_begin:
                                       // Instructions:    54
                                       // Expected cycles: 13
                                       // Expected IPC:    4.15
                                       //
                                       // ----- cycle (expected) ------>
                                       // 0                        25
                                       // |------------------------|----
        mov x12, x4                    // *.............................
        ldr x11, [x2, #8280]           // *.............................
        asr x10, x4, #63               // *.............................
        ldr x13, [x2, #64]             // *.............................
        mov x17, x10                   // .*............................
        ldr x14, [x2, #72]             // .*............................
        adds x13, x12, x13             // .*............................
        ldr x12, [x2, #8272]           // .*............................
        adcs x15, x10, x14             // ..*...........................
        adc x16, x17, xzr              // ..*...........................
        adds x14, x13, x12             // ..*...........................
        adcs x11, x15, x11             // ..*...........................
        ldr x15, [x1, #0]              // ...*..........................
        adc x13, x16, xzr              // ...*..........................
        ldr x16, [x1, #8]              // ...*..........................
        lsl x17, x15, #1               // ...*..........................
        extr x12, x16, x15, #63        // ....*.........................
        subs x14, x14, x17             // ....*.........................
        lsr x15, x16, #63              // ....*.........................
        ldr x17, [x1, #8216]           // ....*.........................
        sbcs x12, x11, x12             // .....*........................
        sbc x10, x13, x15              // .....*........................
        ldr x15, [x1, #8208]           // .....*........................
        lsl x13, x15, #7               // .....*........................
        extr x15, x17, x15, #57        // ......*.......................
        subs x16, x14, x13             // ......*.......................
        lsr x17, x17, #57              // ......*.......................
        sbcs x14, x12, x15             // ......*.......................
        ldr x12, [x2, #24696]          // .......*......................
        sbc x15, x10, x17              // .......*......................
        lsr x17, x12, #61              // .......*......................
        ldr x10, [x2, #24688]          // .......*......................
        extr x11, x12, x10, #61        // ........*.....................
        lsl x13, x10, #3               // ........*.....................
        subs x10, x16, x13             // ........*.....................
        extr x12, x10, x9, #3          // ........*.....................
        sbcs x13, x14, x11             // .........*....................
        sbc x14, x15, x17              // .........*....................
        mov x4, x14                    // .........*....................
        extr x14, x9, x5, #3           // .........*....................
        mov x9, x13                    // ..........*...................
        mov x5, x10                    // ..........*...................
        subs x10, x14, x6              // ..........*...................
        mul x15, x10, x8               // ..........*...................
        cset x16, cc                   // ...........*..................
        umulh x10, x15, x7             // ...........*..................
        str x15, [x0]                  // ...........*..................
        add x6, x10, x16               // ...........*..................
        subs x17, x12, x6              // ............*.................
        cset x12, cc                   // ............*.................
        mul x11, x17, x8               // ............*.................
        umulh x15, x11, x7             // ............*.................
        str x11, [x0, #8]              // .............*................
        add x6, x15, x12               // .............*................

                                        // ------ cycle (expected) ------>
                                        // 0                        25
                                        // |------------------------|-----
        // mov x12, x4                  // *..............................
        // asr x10, x4, #63             // *..............................
        // mov x17, x10                 // .*.............................
        // ldr x13, [x2, #64]           // *..............................
        // ldr x14, [x2, #72]           // .*.............................
        // adds x13, x12, x13           // .*.............................
        // adcs x15, x10, x14           // ..*............................
        // adc x16, x17, xzr            // ..*............................
        // ldr x12, [x2, #8272]         // .*.............................
        // ldr x11, [x2, #8280]         // *..............................
        // adds x14, x13, x12           // ..*............................
        // adcs x11, x15, x11           // ..*............................
        // adc x13, x16, xzr            // ...*...........................
        // ldr x15, [x1, #0]            // ...*...........................
        // ldr x16, [x1, #8]            // ...*...........................
        // lsl x17, x15, #1             // ...*...........................
        // extr x12, x16, x15, #63      // ....*..........................
        // lsr x15, x16, #63            // ....*..........................
        // subs x14, x14, x17           // ....*..........................
        // sbcs x12, x11, x12           // .....*.........................
        // sbc x10, x13, x15            // .....*.........................
        // ldr x15, [x1, #8208]         // .....*.........................
        // ldr x17, [x1, #8216]         // ....*..........................
        // lsl x13, x15, #7             // .....*.........................
        // extr x15, x17, x15, #57      // ......*........................
        // lsr x17, x17, #57            // ......*........................
        // subs x16, x14, x13           // ......*........................
        // sbcs x14, x12, x15           // ......*........................
        // sbc x15, x10, x17            // .......*.......................
        // ldr x10, [x2, #24688]        // .......*.......................
        // ldr x12, [x2, #24696]        // .......*.......................
        // lsl x13, x10, #3             // ........*......................
        // extr x11, x12, x10, #61      // ........*......................
        // lsr x17, x12, #61            // .......*.......................
        // subs x10, x16, x13           // ........*......................
        // sbcs x13, x14, x11           // .........*.....................
        // sbc x14, x15, x17            // .........*.....................
        // mov x4, x14                  // .........*.....................
        // extr x14, x9, x5, #3         // .........*.....................
        // extr x12, x10, x9, #3        // ........*......................
        // mov x5, x10                  // ..........*....................
        // mov x9, x13                  // ..........*....................
        // subs x10, x14, x6            // ..........*....................
        // mul x15, x10, x8             // ..........*....................
        // umulh x10, x15, x7           // ...........*...................
        // cset x16, cc                 // ...........*...................
        // add x6, x10, x16             // ...........*...................
        // str x15, [x0]                // ...........*...................
        // subs x17, x12, x6            // ............*..................
        // mul x11, x17, x8             // ............*..................
        // umulh x15, x11, x7           // ............*..................
        // cset x12, cc                 // ............*..................
        // add x6, x15, x12             // .............*.................
        // str x11, [x0, #8]            // .............*.................

        slothy_zone12_end:
    add x0, x0, #16
    add x1, x1, #16
    add x2, x2, #16
    sub x3, x3, #1
    cbnz x3, .Ltoom_coefficient_four_loop
        slothy_zone13_begin:
                                    // Instructions:    14
                                    // Expected cycles: 3
                                    // Expected IPC:    4.67
                                    //
                                    // ----- cycle (expected) ------>
                                    // 0                        25
                                    // |------------------------|----
        extr x12, x9, x5, #3        // *.............................
        lsr x10, x9, #3             // *.............................
        subs x16, x12, x6           // *.............................
        mul x14, x16, x8            // *.............................
        cset x11, cc                // .*............................
        umulh x12, x14, x7          // .*............................
        str x14, [x0]               // .*............................
        add x6, x12, x11            // .*............................
        subs x10, x10, x6           // ..*...........................
        mul x14, x10, x8            // ..*...........................
        cset x12, cc                // ..*...........................
        umulh x17, x14, x7          // ..*...........................
        str x14, [x0, #8]           // ...*..........................
        add x6, x17, x12            // ...*..........................

                                     // ------ cycle (expected) ------>
                                     // 0                        25
                                     // |------------------------|-----
        // extr x12, x9, x5, #3      // *..............................
        // lsr x10, x9, #3           // *..............................
        // subs x16, x12, x6         // *..............................
        // mul x14, x16, x8          // *..............................
        // umulh x12, x14, x7        // .*.............................
        // cset x11, cc              // .*.............................
        // add x6, x12, x11          // .*.............................
        // str x14, [x0]             // .*.............................
        // subs x10, x10, x6         // ..*............................
        // mul x14, x10, x8          // ..*............................
        // umulh x17, x14, x7        // ..*............................
        // cset x12, cc              // ..*............................
        // add x6, x17, x12          // ...*...........................
        // str x14, [x0, #8]         // ...*...........................

        slothy_zone13_end:
    ret

.p2align 4
.Ltoom_coefficient_two:
    add x2, x1, #32768
    mov x4, #0
    mov x3, #513
.Ltoom_coefficient_two_loop:
        slothy_zone14_begin:
                                     // Instructions:    15
                                     // Expected cycles: 3
                                     // Expected IPC:    5.00
                                     //
                                     // ----- cycle (expected) ------>
                                     // 0                        25
                                     // |------------------------|----
        mov x12, x4                  // *.............................
        asr x10, x4, #63             // *.............................
        ldr x13, [x2, #24696]        // *.............................
        mov x14, x10                 // *.............................
        ldr x17, [x2, #24688]        // .*............................
        adds x15, x12, x17           // .*............................
        ldr x16, [x1, #24632]        // .*............................
        adcs x12, x10, x13           // .*............................
        ldr x13, [x1, #24624]        // ..*...........................
        adc x14, x14, xzr            // ..*...........................
        subs x15, x15, x13           // ..*...........................
        sbcs x10, x12, x16           // ..*...........................
        sbc x14, x14, xzr            // ...*..........................
        stp x15, x10, [x0]           // ...*..........................
        mov x4, x14                  // ...*..........................

                                      // ------ cycle (expected) ------>
                                      // 0                        25
                                      // |------------------------|-----
        // mov x12, x4                // *..............................
        // asr x10, x4, #63           // *..............................
        // mov x14, x10               // *..............................
        // ldr x17, [x2, #24688]      // .*.............................
        // ldr x13, [x2, #24696]      // *..............................
        // adds x15, x12, x17         // .*.............................
        // adcs x12, x10, x13         // .*.............................
        // adc x14, x14, xzr          // ..*............................
        // ldr x13, [x1, #24624]      // ..*............................
        // ldr x16, [x1, #24632]      // .*.............................
        // subs x15, x15, x13         // ..*............................
        // sbcs x10, x12, x16         // ..*............................
        // sbc x14, x14, xzr          // ...*...........................
        // mov x4, x14                // ...*...........................
        // stp x15, x10, [x0]         // ...*...........................

        slothy_zone14_end:
    add x0, x0, #16
    add x1, x1, #16
    add x2, x2, #16
    sub x3, x3, #1
    cbnz x3, .Ltoom_coefficient_two_loop
    ret

.p2align 4
.Ltoom_odd_two:
    add x2, x1, #32768
    mov x4, #0
    mov x3, #512
        slothy_zone15_begin:
                                       // Instructions:    24
                                       // Expected cycles: 6
                                       // Expected IPC:    4.00
                                       //
                                       // ----- cycle (expected) ------>
                                       // 0                        25
                                       // |------------------------|----
        mov x12, x4                    // *.............................
        asr x10, x4, #63               // *.............................
        ldr x17, [x2, #64]             // *.............................
        mov x14, x10                   // *.............................
        ldr x13, [x2, #72]             // .*............................
        adds x17, x12, x17             // .*............................
        ldr x16, [x2, #8272]           // .*............................
        ldr x15, [x2, #8280]           // .*............................
        adcs x13, x10, x13             // ..*...........................
        adc x11, x14, xzr              // ..*...........................
        subs x14, x17, x16             // ..*...........................
        ldr x16, [x1, #16416]          // ..*...........................
        sbcs x17, x13, x15             // ...*..........................
        sbc x13, x11, xzr              // ...*..........................
        ldr x15, [x1, #16424]          // ...*..........................
        lsl x11, x16, #2               // ...*..........................
        subs x11, x14, x11             // ....*.........................
        extr x16, x15, x16, #62        // ....*.........................
        lsr x15, x15, #62              // ....*.........................
        mov x5, x11                    // ....*.........................
        sbcs x16, x17, x16             // .....*........................
        sbc x15, x13, x15              // .....*........................
        mov x9, x16                    // .....*........................
        mov x4, x15                    // .....*........................

                                        // ------ cycle (expected) ------>
                                        // 0                        25
                                        // |------------------------|-----
        // mov x12, x4                  // *..............................
        // asr x10, x4, #63             // *..............................
        // mov x14, x10                 // *..............................
        // ldr x17, [x2, #64]           // *..............................
        // ldr x13, [x2, #72]           // .*.............................
        // adds x17, x12, x17           // .*.............................
        // adcs x13, x10, x13           // ..*............................
        // adc x11, x14, xzr            // ..*............................
        // ldr x16, [x2, #8272]         // .*.............................
        // ldr x15, [x2, #8280]         // .*.............................
        // subs x14, x17, x16           // ..*............................
        // sbcs x17, x13, x15           // ...*...........................
        // sbc x13, x11, xzr            // ...*...........................
        // ldr x16, [x1, #16416]        // ..*............................
        // ldr x15, [x1, #16424]        // ...*...........................
        // lsl x11, x16, #2             // ...*...........................
        // extr x16, x15, x16, #62      // ....*..........................
        // lsr x15, x15, #62            // ....*..........................
        // subs x11, x14, x11           // ....*..........................
        // sbcs x16, x17, x16           // .....*.........................
        // sbc x15, x13, x15            // .....*.........................
        // mov x4, x15                  // .....*.........................
        // mov x5, x11                  // ....*..........................
        // mov x9, x16                  // .....*.........................

        slothy_zone15_end:
    add x1, x1, #16
    add x2, x2, #16
.Ltoom_odd_two_loop:
        slothy_zone16_begin:
                                       // Instructions:    27
                                       // Expected cycles: 6
                                       // Expected IPC:    4.50
                                       //
                                       // ----- cycle (expected) ------>
                                       // 0                        25
                                       // |------------------------|----
        mov x12, x4                    // *.............................
        ldr x17, [x2, #64]             // *.............................
        asr x10, x4, #63               // *.............................
        mov x14, x10                   // *.............................
        ldr x13, [x2, #72]             // .*............................
        adds x15, x12, x17             // .*............................
        ldr x12, [x2, #8272]           // .*............................
        adcs x10, x10, x13             // .*............................
        ldr x13, [x2, #8280]           // ..*...........................
        adc x14, x14, xzr              // ..*...........................
        subs x11, x15, x12             // ..*...........................
        sbcs x15, x10, x13             // ..*...........................
        ldr x13, [x1, #16416]          // ...*..........................
        ldr x10, [x1, #16424]          // ...*..........................
        sbc x16, x14, xzr              // ...*..........................
        lsr x17, x10, #62              // ...*..........................
        lsl x14, x13, #2               // ....*.........................
        extr x13, x10, x13, #62        // ....*.........................
        subs x14, x11, x14             // ....*.........................
        extr x11, x14, x9, #2          // ....*.........................
        sbcs x10, x15, x13             // .....*........................
        sbc x12, x16, x17              // .....*........................
        extr x17, x9, x5, #2           // .....*........................
        mov x9, x10                    // .....*........................
        mov x4, x12                    // ......*.......................
        mov x5, x14                    // ......*.......................
        stp x17, x11, [x0]             // ......*.......................

                                        // ------ cycle (expected) ------>
                                        // 0                        25
                                        // |------------------------|-----
        // mov x12, x4                  // *..............................
        // asr x10, x4, #63             // *..............................
        // mov x14, x10                 // *..............................
        // ldr x17, [x2, #64]           // *..............................
        // ldr x13, [x2, #72]           // .*.............................
        // adds x15, x12, x17           // .*.............................
        // adcs x10, x10, x13           // .*.............................
        // adc x14, x14, xzr            // ..*............................
        // ldr x12, [x2, #8272]         // .*.............................
        // ldr x13, [x2, #8280]         // ..*............................
        // subs x11, x15, x12           // ..*............................
        // sbcs x15, x10, x13           // ..*............................
        // sbc x16, x14, xzr            // ...*...........................
        // ldr x13, [x1, #16416]        // ...*...........................
        // ldr x10, [x1, #16424]        // ...*...........................
        // lsl x14, x13, #2             // ....*..........................
        // extr x13, x10, x13, #62      // ....*..........................
        // lsr x17, x10, #62            // ...*...........................
        // subs x14, x11, x14           // ....*..........................
        // sbcs x10, x15, x13           // .....*.........................
        // sbc x12, x16, x17            // .....*.........................
        // mov x4, x12                  // ......*........................
        // extr x17, x9, x5, #2         // .....*.........................
        // extr x11, x14, x9, #2        // ....*..........................
        // mov x5, x14                  // ......*........................
        // mov x9, x10                  // .....*.........................
        // stp x17, x11, [x0]           // ......*........................

        slothy_zone16_end:
    add x0, x0, #16
    add x1, x1, #16
    add x2, x2, #16
    sub x3, x3, #1
    cbnz x3, .Ltoom_odd_two_loop
        slothy_zone17_begin:
                                    // Instructions:    3
                                    // Expected cycles: 0
                                    // Expected IPC:    0.00
                                    //
                                    // ----- cycle (expected) ------>
                                    // 0                        25
                                    // |------------------------|----
        extr x12, x9, x5, #2        // *.............................
        lsr x10, x9, #2             // *.............................
        stp x12, x10, [x0]          // *.............................

                                     // ------ cycle (expected) ------>
                                     // 0                        25
                                     // |------------------------|-----
        // extr x12, x9, x5, #2      // *..............................
        // lsr x10, x9, #2           // *..............................
        // stp x12, x10, [x0]        // *..............................

        slothy_zone17_end:
    ret

.p2align 4
.Ltoom_coefficient_three:
    add x2, x1, #32768
    mov x4, #0
    mov x3, #512
    mov x7, #9
    movz x8, #36409
    movk x8, #14563, lsl #16
    movk x8, #58254, lsl #32
    movk x8, #36408, lsl #48
    mov x6, #0
        slothy_zone18_begin:
                                       // Instructions:    56
                                       // Expected cycles: 14
                                       // Expected IPC:    4.00
                                       //
                                       // ----- cycle (expected) ------>
                                       // 0                        25
                                       // |------------------------|----
        ldr x17, [x1, #16416]          // *.............................
        ldr x13, [x1, #16424]          // *.............................
        mov x12, x4                    // *.............................
        asr x10, x4, #63               // *.............................
        mov x14, x10                   // .*............................
        lsl x11, x17, #5               // .*............................
        extr x16, x13, x17, #59        // .*............................
        lsr x15, x13, #59              // .*............................
        adds x17, x12, x11             // ..*...........................
        adcs x13, x10, x16             // ..*...........................
        ldr x16, [x2, #64]             // ..*...........................
        adc x14, x14, x15              // ..*...........................
        ldr x15, [x2, #72]             // ...*..........................
        lsl x11, x16, #1               // ...*..........................
        extr x16, x15, x16, #63        // ...*..........................
        lsr x15, x15, #63              // ...*..........................
        subs x17, x17, x11             // ....*.........................
        sbcs x13, x13, x16             // ....*.........................
        ldr x16, [x2, #16480]          // ....*.........................
        sbc x11, x14, x15              // ....*.........................
        ldr x15, [x2, #16488]          // .....*........................
        subs x14, x17, x16             // .....*........................
        ldr x16, [x1, #0]              // .....*........................
        sbcs x17, x13, x15             // .....*........................
        ldr x15, [x1, #8]              // ......*.......................
        sbc x13, x11, xzr              // ......*.......................
        lsl x11, x16, #6               // ......*.......................
        adds x14, x14, x11             // ......*.......................
        extr x16, x15, x16, #58        // .......*......................
        lsr x15, x15, #58              // .......*......................
        adcs x17, x17, x16             // .......*......................
        ldr x16, [x2, #24688]          // .......*......................
        adc x13, x13, x15              // ........*.....................
        ldr x15, [x2, #24696]          // ........*.....................
        lsl x11, x16, #4               // ........*.....................
        extr x16, x15, x16, #60        // ........*.....................
        adds x14, x14, x11             // .........*....................
        lsr x15, x15, #60              // .........*....................
        adcs x17, x17, x16             // .........*....................
        ldr x16, [x1, #24624]          // .........*....................
        adc x13, x13, x15              // ..........*...................
        lsl x11, x16, #2               // ..........*...................
        ldr x15, [x1, #24632]          // ..........*...................
        adds x11, x14, x11             // ..........*...................
        extr x16, x15, x16, #62        // ...........*..................
        lsr x15, x15, #62              // ...........*..................
        adcs x17, x17, x16             // ...........*..................
        ldr x16, [x1, #8208]           // ...........*..................
        adc x13, x13, x15              // ............*.................
        ldr x15, [x1, #8216]           // ............*.................
        adds x11, x11, x16             // ............*.................
        adcs x16, x17, x15             // ............*.................
        mov x5, x11                    // .............*................
        adc x15, x13, xzr              // .............*................
        mov x9, x16                    // .............*................
        mov x4, x15                    // .............*................

                                        // ------ cycle (expected) ------>
                                        // 0                        25
                                        // |------------------------|-----
        // mov x12, x4                  // *..............................
        // asr x10, x4, #63             // *..............................
        // mov x14, x10                 // .*.............................
        // ldr x17, [x1, #16416]        // *..............................
        // ldr x13, [x1, #16424]        // *..............................
        // lsl x11, x17, #5             // .*.............................
        // extr x16, x13, x17, #59      // .*.............................
        // lsr x15, x13, #59            // .*.............................
        // adds x17, x12, x11           // ..*............................
        // adcs x13, x10, x16           // ..*............................
        // adc x14, x14, x15            // ..*............................
        // ldr x16, [x2, #64]           // ..*............................
        // ldr x15, [x2, #72]           // ...*...........................
        // lsl x11, x16, #1             // ...*...........................
        // extr x16, x15, x16, #63      // ...*...........................
        // lsr x15, x15, #63            // ...*...........................
        // subs x17, x17, x11           // ....*..........................
        // sbcs x13, x13, x16           // ....*..........................
        // sbc x11, x14, x15            // ....*..........................
        // ldr x16, [x2, #16480]        // ....*..........................
        // ldr x15, [x2, #16488]        // .....*.........................
        // subs x14, x17, x16           // .....*.........................
        // sbcs x17, x13, x15           // .....*.........................
        // sbc x13, x11, xzr            // ......*........................
        // ldr x16, [x1, #0]            // .....*.........................
        // ldr x15, [x1, #8]            // ......*........................
        // lsl x11, x16, #6             // ......*........................
        // extr x16, x15, x16, #58      // .......*.......................
        // lsr x15, x15, #58            // .......*.......................
        // adds x14, x14, x11           // ......*........................
        // adcs x17, x17, x16           // .......*.......................
        // adc x13, x13, x15            // ........*......................
        // ldr x16, [x2, #24688]        // .......*.......................
        // ldr x15, [x2, #24696]        // ........*......................
        // lsl x11, x16, #4             // ........*......................
        // extr x16, x15, x16, #60      // ........*......................
        // lsr x15, x15, #60            // .........*.....................
        // adds x14, x14, x11           // .........*.....................
        // adcs x17, x17, x16           // .........*.....................
        // adc x13, x13, x15            // ..........*....................
        // ldr x16, [x1, #24624]        // .........*.....................
        // ldr x15, [x1, #24632]        // ..........*....................
        // lsl x11, x16, #2             // ..........*....................
        // extr x16, x15, x16, #62      // ...........*...................
        // lsr x15, x15, #62            // ...........*...................
        // adds x11, x14, x11           // ..........*....................
        // adcs x17, x17, x16           // ...........*...................
        // adc x13, x13, x15            // ............*..................
        // ldr x16, [x1, #8208]         // ...........*...................
        // ldr x15, [x1, #8216]         // ............*..................
        // adds x11, x11, x16           // ............*..................
        // adcs x16, x17, x15           // ............*..................
        // adc x15, x13, xzr            // .............*.................
        // mov x4, x15                  // .............*.................
        // mov x5, x11                  // .............*.................
        // mov x9, x16                  // .............*.................

        slothy_zone18_end:
    add x1, x1, #16
    add x2, x2, #16
.Ltoom_coefficient_three_loop:
        slothy_zone19_begin:
                                       // Instructions:    70
                                       // Expected cycles: 17
                                       // Expected IPC:    4.12
                                       //
                                       // ----- cycle (expected) ------>
                                       // 0                        25
                                       // |------------------------|----
        ldr x13, [x1, #16416]          // *.............................
        ldr x17, [x1, #16424]          // *.............................
        mov x12, x4                    // *.............................
        asr x10, x4, #63               // *.............................
        mov x14, x10                   // .*............................
        lsl x16, x13, #5               // .*............................
        extr x11, x17, x13, #59        // .*............................
        lsr x13, x17, #59              // .*............................
        adds x12, x12, x16             // ..*...........................
        adcs x17, x10, x11             // ..*...........................
        ldr x11, [x2, #64]             // ..*...........................
        adc x16, x14, x13              // ..*...........................
        ldr x14, [x2, #72]             // ...*..........................
        lsl x13, x11, #1               // ...*..........................
        extr x11, x14, x11, #63        // ...*..........................
        lsr x14, x14, #63              // ...*..........................
        ldr x10, [x1, #0]              // ....*.........................
        subs x15, x12, x13             // ....*.........................
        ldr x13, [x2, #16488]          // ....*.........................
        sbcs x17, x17, x11             // ....*.........................
        sbc x11, x16, x14              // .....*........................
        ldr x14, [x2, #16480]          // .....*........................
        subs x16, x15, x14             // .....*........................
        ldr x14, [x1, #8]              // .....*........................
        sbcs x15, x17, x13             // ......*.......................
        sbc x13, x11, xzr              // ......*.......................
        lsl x11, x10, #6               // ......*.......................
        extr x10, x14, x10, #58        // ......*.......................
        lsr x17, x14, #58              // .......*......................
        adds x16, x16, x11             // .......*......................
        adcs x10, x15, x10             // .......*......................
        ldr x15, [x2, #24688]          // .......*......................
        adc x12, x13, x17              // ........*.....................
        ldr x17, [x2, #24696]          // ........*.....................
        lsl x14, x15, #4               // ........*.....................
        extr x15, x17, x15, #60        // ........*.....................
        lsr x13, x17, #60              // .........*....................
        adds x17, x16, x14             // .........*....................
        adcs x14, x10, x15             // .........*....................
        ldr x10, [x1, #24624]          // .........*....................
        ldr x15, [x1, #8216]           // ..........*...................
        adc x11, x12, x13              // ..........*...................
        ldr x12, [x1, #24632]          // ..........*...................
        extr x16, x12, x10, #62        // ..........*...................
        lsl x13, x10, #2               // ...........*..................
        adds x13, x17, x13             // ...........*..................
        lsr x10, x12, #62              // ...........*..................
        adcs x16, x14, x16             // ...........*..................
        adc x12, x11, x10              // ............*.................
        ldr x11, [x1, #8208]           // ............*.................
        extr x10, x9, x5, #1           // ............*.................
        adds x11, x13, x11             // ............*.................
        extr x17, x11, x9, #1          // .............*................
        adcs x13, x16, x15             // .............*................
        mov x5, x11                    // .............*................
        mov x9, x13                    // .............*................
        adc x16, x12, xzr              // ..............*...............
        subs x13, x10, x6              // ..............*...............
        mov x4, x16                    // ..............*...............
        cset x14, cc                   // ..............*...............
        mul x10, x13, x8               // ...............*..............
        umulh x12, x10, x7             // ...............*..............
        str x10, [x0]                  // ...............*..............
        add x6, x12, x14               // ...............*..............
        subs x16, x17, x6              // ................*.............
        cset x12, cc                   // ................*.............
        mul x13, x16, x8               // ................*.............
        umulh x16, x13, x7             // ................*.............
        str x13, [x0, #8]              // .................*............
        add x6, x16, x12               // .................*............

                                        // ------ cycle (expected) ------>
                                        // 0                        25
                                        // |------------------------|-----
        // mov x12, x4                  // *..............................
        // asr x10, x4, #63             // *..............................
        // mov x14, x10                 // .*.............................
        // ldr x13, [x1, #16416]        // *..............................
        // ldr x17, [x1, #16424]        // *..............................
        // lsl x16, x13, #5             // .*.............................
        // extr x11, x17, x13, #59      // .*.............................
        // lsr x13, x17, #59            // .*.............................
        // adds x12, x12, x16           // ..*............................
        // adcs x17, x10, x11           // ..*............................
        // adc x16, x14, x13            // ..*............................
        // ldr x11, [x2, #64]           // ..*............................
        // ldr x14, [x2, #72]           // ...*...........................
        // lsl x13, x11, #1             // ...*...........................
        // extr x11, x14, x11, #63      // ...*...........................
        // lsr x14, x14, #63            // ...*...........................
        // subs x15, x12, x13           // ....*..........................
        // sbcs x17, x17, x11           // ....*..........................
        // sbc x11, x16, x14            // .....*.........................
        // ldr x14, [x2, #16480]        // .....*.........................
        // ldr x13, [x2, #16488]        // ....*..........................
        // subs x16, x15, x14           // .....*.........................
        // sbcs x15, x17, x13           // ......*........................
        // sbc x13, x11, xzr            // ......*........................
        // ldr x10, [x1, #0]            // ....*..........................
        // ldr x14, [x1, #8]            // .....*.........................
        // lsl x11, x10, #6             // ......*........................
        // extr x10, x14, x10, #58      // ......*........................
        // lsr x17, x14, #58            // .......*.......................
        // adds x16, x16, x11           // .......*.......................
        // adcs x10, x15, x10           // .......*.......................
        // adc x12, x13, x17            // ........*......................
        // ldr x15, [x2, #24688]        // .......*.......................
        // ldr x17, [x2, #24696]        // ........*......................
        // lsl x14, x15, #4             // ........*......................
        // extr x15, x17, x15, #60      // ........*......................
        // lsr x13, x17, #60            // .........*.....................
        // adds x17, x16, x14           // .........*.....................
        // adcs x14, x10, x15           // .........*.....................
        // adc x11, x12, x13            // ..........*....................
        // ldr x10, [x1, #24624]        // .........*.....................
        // ldr x12, [x1, #24632]        // ..........*....................
        // lsl x13, x10, #2             // ...........*...................
        // extr x16, x12, x10, #62      // ..........*....................
        // lsr x10, x12, #62            // ...........*...................
        // adds x13, x17, x13           // ...........*...................
        // adcs x16, x14, x16           // ...........*...................
        // adc x12, x11, x10            // ............*..................
        // ldr x11, [x1, #8208]         // ............*..................
        // ldr x15, [x1, #8216]         // ..........*....................
        // adds x11, x13, x11           // ............*..................
        // adcs x13, x16, x15           // .............*.................
        // adc x16, x12, xzr            // ..............*................
        // mov x4, x16                  // ..............*................
        // extr x10, x9, x5, #1         // ............*..................
        // extr x17, x11, x9, #1        // .............*.................
        // mov x5, x11                  // .............*.................
        // mov x9, x13                  // .............*.................
        // subs x13, x10, x6            // ..............*................
        // mul x10, x13, x8             // ...............*...............
        // umulh x12, x10, x7           // ...............*...............
        // cset x14, cc                 // ..............*................
        // add x6, x12, x14             // ...............*...............
        // str x10, [x0]                // ...............*...............
        // subs x16, x17, x6            // ................*..............
        // mul x13, x16, x8             // ................*..............
        // umulh x16, x13, x7           // ................*..............
        // cset x12, cc                 // ................*..............
        // add x6, x16, x12             // .................*.............
        // str x13, [x0, #8]            // .................*.............

        slothy_zone19_end:
    add x0, x0, #16
    add x1, x1, #16
    add x2, x2, #16
    sub x3, x3, #1
    cbnz x3, .Ltoom_coefficient_three_loop
        slothy_zone20_begin:
                                    // Instructions:    14
                                    // Expected cycles: 3
                                    // Expected IPC:    4.67
                                    //
                                    // ----- cycle (expected) ------>
                                    // 0                        25
                                    // |------------------------|----
        extr x12, x9, x5, #1        // *.............................
        lsr x10, x9, #1             // *.............................
        subs x16, x12, x6           // *.............................
        mul x14, x16, x8            // *.............................
        cset x11, cc                // .*............................
        umulh x12, x14, x7          // .*............................
        str x14, [x0]               // .*............................
        add x6, x12, x11            // .*............................
        subs x10, x10, x6           // ..*...........................
        mul x14, x10, x8            // ..*...........................
        cset x12, cc                // ..*...........................
        umulh x17, x14, x7          // ..*...........................
        str x14, [x0, #8]           // ...*..........................
        add x6, x17, x12            // ...*..........................

                                     // ------ cycle (expected) ------>
                                     // 0                        25
                                     // |------------------------|-----
        // extr x12, x9, x5, #1      // *..............................
        // lsr x10, x9, #1           // *..............................
        // subs x16, x12, x6         // *..............................
        // mul x14, x16, x8          // *..............................
        // umulh x12, x14, x7        // .*.............................
        // cset x11, cc              // .*.............................
        // add x6, x12, x11          // .*.............................
        // str x14, [x0]             // .*.............................
        // subs x10, x10, x6         // ..*............................
        // mul x14, x10, x8          // ..*............................
        // umulh x17, x14, x7        // ..*............................
        // cset x12, cc              // ..*............................
        // add x6, x17, x12          // ...*...........................
        // str x14, [x0, #8]         // ...*...........................

        slothy_zone20_end:
    ret

.p2align 4
.Ltoom_coefficient_five_one:
    mov x4, #0
    mov x5, #1
    mov x9, #1
    mov x3, #513
    mov x7, #15
    movz x8, #61167
    movk x8, #61166, lsl #16
    movk x8, #61166, lsl #32
    movk x8, #61166, lsl #48
    mov x6, #0
.Ltoom_coefficient_five_one_loop:
        slothy_zone21_begin:
                                       // Instructions:    43
                                       // Expected cycles: 10
                                       // Expected IPC:    4.30
                                       //
                                       // ----- cycle (expected) ------>
                                       // 0                        25
                                       // |------------------------|----
        mov x12, x4                    // *.............................
        asr x10, x4, #63               // *.............................
        ldr x13, [x0, #8]              // *.............................
        ldr x17, [x0, #0]              // *.............................
        mov x14, x10                   // .*............................
        adds x15, x12, x17             // .*............................
        ldr x17, [x0, #16424]          // .*............................
        adcs x12, x10, x13             // .*............................
        adc x11, x14, xzr              // ..*...........................
        ldr x10, [x0, #16416]          // ..*...........................
        subs x14, x15, x10             // ..*...........................
        lsl x13, x10, #1               // ..*...........................
        sbcs x16, x12, x17             // ...*..........................
        extr x12, x17, x10, #63        // ...*..........................
        sbc x15, x11, xzr              // ...*..........................
        subs x13, x14, x13             // ...*..........................
        lsr x11, x17, #63              // ....*.........................
        sbcs x12, x16, x12             // ....*.........................
        sbc x15, x15, x11              // ....*.........................
        mov x4, x15                    // ....*.........................
        subs x15, x13, x6              // .....*........................
        mul x14, x15, x8               // .....*........................
        cset x15, cc                   // .....*........................
        umulh x16, x14, x7             // .....*........................
        str x14, [x0]                  // ......*.......................
        ldr x13, [x2, #8]              // ......*.......................
        add x6, x16, x15               // ......*.......................
        subs x16, x12, x6              // ......*.......................
        cset x15, cc                   // .......*......................
        mul x11, x16, x8               // .......*......................
        cmp x5, #1                     // .......*......................
        umulh x12, x11, x7             // .......*......................
        str x11, [x0, #8]              // ........*.....................
        add x6, x12, x15               // ........*.....................
        ldr x15, [x2, #0]              // ........*.....................
        sbcs x12, x15, x10             // ........*.....................
        sbcs x17, x13, x17             // .........*....................
        cset x5, cs                    // .........*....................
        cmp x9, #1                     // .........*....................
        sbcs x16, x12, x14             // .........*....................
        sbcs x14, x17, x11             // ..........*...................
        cset x9, cs                    // ..........*...................
        stp x16, x14, [x2]             // ..........*...................

                                        // ------ cycle (expected) ------>
                                        // 0                        25
                                        // |------------------------|-----
        // mov x12, x4                  // *..............................
        // asr x10, x4, #63             // *..............................
        // mov x14, x10                 // .*.............................
        // ldr x17, [x0, #0]            // *..............................
        // ldr x13, [x0, #8]            // *..............................
        // adds x15, x12, x17           // .*.............................
        // adcs x12, x10, x13           // .*.............................
        // adc x11, x14, xzr            // ..*............................
        // ldr x10, [x0, #16416]        // ..*............................
        // ldr x17, [x0, #16424]        // .*.............................
        // subs x14, x15, x10           // ..*............................
        // sbcs x16, x12, x17           // ...*...........................
        // sbc x15, x11, xzr            // ...*...........................
        // lsl x13, x10, #1             // ..*............................
        // extr x12, x17, x10, #63      // ...*...........................
        // lsr x11, x17, #63            // ....*..........................
        // subs x13, x14, x13           // ...*...........................
        // sbcs x12, x16, x12           // ....*..........................
        // sbc x15, x15, x11            // ....*..........................
        // mov x4, x15                  // ....*..........................
        // subs x15, x13, x6            // .....*.........................
        // mul x14, x15, x8             // .....*.........................
        // umulh x16, x14, x7           // .....*.........................
        // cset x15, cc                 // .....*.........................
        // add x6, x16, x15             // ......*........................
        // str x14, [x0]                // ......*........................
        // subs x16, x12, x6            // ......*........................
        // mul x11, x16, x8             // .......*.......................
        // umulh x12, x11, x7           // .......*.......................
        // cset x15, cc                 // .......*.......................
        // add x6, x12, x15             // ........*......................
        // str x11, [x0, #8]            // ........*......................
        // ldr x15, [x2, #0]            // ........*......................
        // ldr x13, [x2, #8]            // ......*........................
        // cmp x5, #1                   // .......*.......................
        // sbcs x12, x15, x10           // ........*......................
        // sbcs x17, x13, x17           // .........*.....................
        // cset x5, cs                  // .........*.....................
        // cmp x9, #1                   // .........*.....................
        // sbcs x16, x12, x14           // .........*.....................
        // sbcs x14, x17, x11           // ..........*....................
        // cset x9, cs                  // ..........*....................
        // stp x16, x14, [x2]           // ..........*....................

        slothy_zone21_end:
    add x0, x0, #16
    add x2, x2, #16
    sub x3, x3, #1
    cbnz x3, .Ltoom_coefficient_five_one_loop
    ret

.p2align 4
.Ltoom_copy_output:
    mov x3, #256
.Ltoom_copy_output_loop:
        slothy_zone22_begin:
                                  // Instructions:    2
                                  // Expected cycles: 0
                                  // Expected IPC:    0.00
                                  //
                                  // ----- cycle (expected) ------>
                                  // 0                        25
                                  // |------------------------|----
        ldp x12, x10, [x1]        // *.............................
        stp x12, x10, [x0]        // *.............................

                                   // ------ cycle (expected) ------>
                                   // 0                        25
                                   // |------------------------|-----
        // ldp x12, x10, [x1]      // *..............................
        // stp x12, x10, [x0]      // *..............................

        slothy_zone22_end:
    add x0, x0, #16
    add x1, x1, #16
    sub x3, x3, #1
    cbnz x3, .Ltoom_copy_output_loop
    ret

.p2align 4
.Ltoom_sum_output:
    mov x3, #128
    mov x5, #0
.Ltoom_sum_output_loop:
        slothy_zone23_begin:
                                       // Instructions:    17
                                       // Expected cycles: 4
                                       // Expected IPC:    4.25
                                       //
                                       // ----- cycle (expected) ------>
                                       // 0                        25
                                       // |------------------------|----
        cmp x5, #1                     // *.............................
        ldp x12, x10, [x1, #0]         // *.............................
        ldp x11, x14, [x2, #0]         // *.............................
        adcs x12, x12, x11             // *.............................
        adcs x11, x10, x14             // .*............................
        ldp x15, x14, [x2, #16]        // .*............................
        ldp x17, x10, [x1, #16]        // .*............................
        adcs x13, x17, x15             // .*............................
        adcs x15, x10, x14             // ..*...........................
        cset x5, cs                    // ..*...........................
        adds x10, x12, x4              // ..*...........................
        adcs x12, x11, xzr             // ..*...........................
        adcs x11, x13, xzr             // ...*..........................
        stp x10, x12, [x0, #0]         // ...*..........................
        adcs x14, x15, xzr             // ...*..........................
        stp x11, x14, [x0, #16]        // ...*..........................
        cset x4, cs                    // ....*.........................

                                        // ------ cycle (expected) ------>
                                        // 0                        25
                                        // |------------------------|-----
        // cmp x5, #1                   // *..............................
        // ldp x12, x10, [x1, #0]       // *..............................
        // ldp x11, x14, [x2, #0]       // *..............................
        // adcs x12, x12, x11           // *..............................
        // adcs x11, x10, x14           // .*.............................
        // ldp x17, x10, [x1, #16]      // .*.............................
        // ldp x15, x14, [x2, #16]      // .*.............................
        // adcs x13, x17, x15           // .*.............................
        // adcs x15, x10, x14           // ..*............................
        // cset x5, cs                  // ..*............................
        // adds x10, x12, x4            // ..*............................
        // adcs x12, x11, xzr           // ..*............................
        // adcs x11, x13, xzr           // ...*...........................
        // adcs x14, x15, xzr           // ...*...........................
        // cset x4, cs                  // ....*..........................
        // stp x10, x12, [x0, #0]       // ...*...........................
        // stp x11, x14, [x0, #16]      // ...*...........................

        slothy_zone23_end:
    add x0, x0, #32
    add x1, x1, #32
    add x2, x2, #32
    sub x3, x3, #1
    cbnz x3, .Ltoom_sum_output_loop
    add x0, x4, x5
    ret

.p2align 4
.Ltoom_tail_output:
    mov x3, #128
.Ltoom_tail_output_loop:
        slothy_zone24_begin:
                                       // Instructions:    9
                                       // Expected cycles: 2
                                       // Expected IPC:    4.50
                                       //
                                       // ----- cycle (expected) ------>
                                       // 0                        25
                                       // |------------------------|----
        ldp x12, x10, [x1, #0]         // *.............................
        ldp x15, x14, [x1, #16]        // *.............................
        adds x12, x12, x4              // *.............................
        adcs x17, x10, xzr             // *.............................
        adcs x11, x15, xzr             // .*............................
        adcs x14, x14, xzr             // .*............................
        stp x12, x17, [x0, #0]         // .*............................
        cset x4, cs                    // .*............................
        stp x11, x14, [x0, #16]        // ..*...........................

                                        // ------ cycle (expected) ------>
                                        // 0                        25
                                        // |------------------------|-----
        // ldp x12, x10, [x1, #0]       // *..............................
        // ldp x15, x14, [x1, #16]      // *..............................
        // adds x12, x12, x4            // *..............................
        // adcs x17, x10, xzr           // *..............................
        // adcs x11, x15, xzr           // .*.............................
        // adcs x14, x14, xzr           // .*.............................
        // cset x4, cs                  // .*.............................
        // stp x12, x17, [x0, #0]       // .*.............................
        // stp x11, x14, [x0, #16]      // ..*............................

        slothy_zone24_end:
    add x0, x0, #32
    add x1, x1, #32
    sub x3, x3, #1
    cbnz x3, .Ltoom_tail_output_loop
    mov x0, x4
    ret

.p2align 6
.type .Ltoom_leaf32768, %function
.Ltoom_leaf32768:
    stp x19, x20, [sp, #-48]!
    stp x21, x22, [sp, #16]
    stp x23, x30, [sp, #32]
    sub sp, sp, #8192
    mov x19, x0
    mov x20, x1
    mov x21, x2
    mov x22, sp
    bl .Ltoom_leaf32768_wide_leaf16384
    add x0, x19, #4096
    add x1, x20, #2048
    add x2, x21, #2048
    bl .Ltoom_leaf32768_wide_leaf16384
    add x0, x22, #4096
    mov x1, x20
    mov x2, x21
    mov x3, #2048
    bl .Ltoom_leaf32768_wide_diff_pair
    mov x23, x0
    mov x0, x22
    add x1, x22, #4096
    add x2, x22, #4096
    add x2, x2, #2048
    bl .Ltoom_leaf32768_wide_leaf16384
    mov x0, x19
    add x1, x19, #4096
    mov x2, x22
    mov x4, x23
    add x3, x19, #2048
    mov x8, #2048
    bl .Ltoom_leaf32768_wide_recombine
    add sp, sp, #8192
    ldp x23, x30, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #48
    ret
.size .Ltoom_leaf32768, .-.Ltoom_leaf32768
.p2align 4
.Ltoom_leaf32768_wide_diff_pair:
    mov x4, #1
    mov x5, #1
    add x6, x1, x3
    add x7, x2, x3
    add x8, x0, x3
.Ltoom_leaf32768_wide_dual_difference:
    cmp x4, #1
    ldp x9, x14, [x6, #0]
    ldp x17, x16, [x1, #0]
    ldp x11, x12, [x6, #16]
    ldp x10, x13, [x1, #16]
    sbcs x15, x9, x17
    sbcs x17, x14, x16
    sbcs x11, x11, x10
    stp x15, x17, [x0, #0]
    ldp x15, x17, [x7, #0]
    sbcs x10, x12, x13
    ldp x14, x12, [x2, #0]
    cset x4, cs
    cmp x5, #1
    stp x11, x10, [x0, #16]
    ldp x11, x10, [x7, #16]
    ldp x16, x13, [x2, #16]
    sbcs x15, x14, x15
    sbcs x17, x12, x17
    sbcs x11, x16, x11
    stp x15, x17, [x8, #0]
    sbcs x10, x13, x10
    stp x11, x10, [x8, #16]
    cset x5, cs
    add x0, x0, #32
    add x1, x1, #32
    add x2, x2, #32
    add x6, x6, #32
    add x7, x7, #32
    add x8, x8, #32
    sub x3, x3, #32
    cbnz x3, .Ltoom_leaf32768_wide_dual_difference
    sub x4, x4, #1
    sub x5, x5, #1
    sub x3, x8, x0
    sub x8, x8, x3
    sub x0, x0, x3
    and x6, x4, #1
    and x7, x5, #1
.Ltoom_leaf32768_wide_dual_absolute:
    ldp x9, x14, [x0, #0]
    ldp x10, x12, [x0, #16]
    cmp x6, #1
    eor x9, x9, x4
    eor x14, x14, x4
    adcs x15, x9, xzr
    eor x16, x10, x4
    adcs x17, x14, xzr
    eor x13, x12, x4
    adcs x11, x16, xzr
    stp x15, x17, [x0, #0]
    ldp x15, x17, [x8, #0]
    adcs x10, x13, xzr
    cset x6, cs
    stp x11, x10, [x0, #16]
    ldp x11, x10, [x8, #16]
    cmp x7, #1
    eor x17, x17, x5
    eor x15, x15, x5
    adcs x15, x15, xzr
    eor x11, x11, x5
    adcs x17, x17, xzr
    eor x10, x10, x5
    stp x15, x17, [x8, #0]
    adcs x11, x11, xzr
    adcs x10, x10, xzr
    stp x11, x10, [x8, #16]
    cset x7, cs
    add x0, x0, #32
    add x8, x8, #32
    sub x3, x3, #32
    cbnz x3, .Ltoom_leaf32768_wide_dual_absolute
    eor x0, x4, x5
    ret
.p2align 4
.Ltoom_leaf32768_wide_recombine:
    mov x5, #0
    and x6, x4, #1
    mov x7, #0
.Ltoom_leaf32768_wide_fused_low:
    ldp x9, x14, [x0, #0]
    ldp x10, x16, [x1, #0]
    ldp x11, x13, [x1, #16]
    cmp x5, #1
    ldp x15, x12, [x0, #16]
    adcs x17, x9, x10
    adcs x10, x14, x16
    adcs x9, x15, x11
    ldp x16, x15, [x2, #0]
    adcs x11, x12, x13
    ldp x14, x12, [x2, #16]
    cset x5, cs
    cmp x6, #1
    eor x13, x16, x4
    eor x15, x15, x4
    eor x16, x14, x4
    eor x14, x12, x4
    adcs x12, x17, x13
    adcs x10, x10, x15
    adcs x15, x9, x16
    ldp x16, x9, [x3, #0]
    adcs x17, x11, x14
    ldp x11, x14, [x3, #16]
    cset x6, cs
    cmp x7, #1
    adcs x12, x12, x16
    stp x16, x9, [x2, #0]
    adcs x10, x10, x9
    adcs x13, x15, x11
    stp x12, x10, [x3, #0]
    adcs x9, x17, x14
    stp x13, x9, [x3, #16]
    stp x11, x14, [x2, #16]
    cset x7, cs
    add x0, x0, #32
    add x1, x1, #32
    add x2, x2, #32
    add x3, x3, #32
    sub x8, x8, #32
    cbnz x8, .Ltoom_leaf32768_wide_fused_low
    sub x8, x3, x0
    sub x0, x2, x8
.Ltoom_leaf32768_wide_fused_high:
    cmp x5, #1
    ldp x9, x14, [x0, #0]
    ldp x15, x16, [x1, #0]
    ldp x17, x13, [x1, #16]
    ldp x11, x12, [x0, #16]
    adcs x15, x9, x15
    adcs x10, x14, x16
    ldp x16, x14, [x2, #0]
    adcs x9, x11, x17
    adcs x11, x12, x13
    ldp x17, x12, [x2, #16]
    cset x5, cs
    cmp x6, #1
    eor x16, x16, x4
    eor x14, x14, x4
    eor x13, x17, x4
    adcs x17, x15, x16
    eor x12, x12, x4
    ldp x15, x16, [x3, #0]
    adcs x14, x10, x14
    adcs x13, x9, x13
    ldp x10, x9, [x3, #16]
    adcs x12, x11, x12
    cset x6, cs
    cmp x7, #1
    adcs x15, x17, x15
    adcs x11, x14, x16
    adcs x10, x13, x10
    stp x15, x11, [x3, #0]
    adcs x17, x12, x9
    stp x10, x17, [x3, #16]
    cset x7, cs
    add x0, x0, #32
    add x1, x1, #32
    add x2, x2, #32
    add x3, x3, #32
    sub x8, x8, #32
    cbnz x8, .Ltoom_leaf32768_wide_fused_high
    add x7, x7, x5
    add x7, x7, x6
    add x7, x7, x4
    sub x8, x1, x3
.Ltoom_leaf32768_wide_fused_tail:
    ldp x9, x14, [x3, #0]
    ldp x17, x12, [x3, #16]
    adds x13, x9, x7
    adcs x15, x14, xzr
    adcs x17, x17, xzr
    stp x13, x15, [x3, #0]
    adcs x16, x12, xzr
    cset x7, cs
    stp x17, x16, [x3, #16]
    add x3, x3, #32
    sub x8, x8, #32
    cbnz x8, .Ltoom_leaf32768_wide_fused_tail
    ret
.p2align 6
.type .Ltoom_leaf32768_wide_leaf16384, %function
.Ltoom_leaf32768_wide_leaf16384:
    stp x19, x20, [sp, #-80]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x30, [sp, #64]
    mov x19, x0
    mov x20, x1
    mov x21, x2
    sub sp, sp, #2, lsl #12
    sub sp, sp, #2240
    mov x22, sp
    mov x23, #8320
    add x23, x22, x23
    mov x24, #8848
    add x24, x22, x24
    add x0, x22, #0
    add x1, x20, #0
    add x2, x21, #0
    bl .Ltoom_leaf32768_wide_leaf16384_toom_leaf4096
    str xzr, [x22, #1024]
    str xzr, [x22, #1032]
    add x0, x22, #1040
    add x1, x20, #1536
    add x2, x21, #1536
    bl .Ltoom_leaf32768_wide_leaf16384_toom_leaf4096
    str xzr, [x22, #2064]
    str xzr, [x22, #2072]
    mov x0, x23
    mov x1, x20
    mov x2, #9376
    add x2, x22, x2
    bl .Ltoom_leaf32768_wide_leaf16384_toom_eval_opposites_1
    mov x0, x24
    mov x1, x21
    mov x2, #9904
    add x2, x22, x2
    bl .Ltoom_leaf32768_wide_leaf16384_toom_eval_opposites_1
    add x0, x22, #2080
    mov x1, x23
    mov x2, x24
    bl .Ltoom_leaf32768_wide_leaf16384_toom_widened_product
    add x0, x22, #3120
    mov x1, #9376
    add x1, x22, x1
    mov x2, #9904
    add x2, x22, x2
    bl .Ltoom_leaf32768_wide_leaf16384_toom_signed_product
    mov x0, x23
    mov x1, x20
    mov x2, #9376
    add x2, x22, x2
    bl .Ltoom_leaf32768_wide_leaf16384_toom_eval_opposites_2
    mov x0, x24
    mov x1, x21
    mov x2, #9904
    add x2, x22, x2
    bl .Ltoom_leaf32768_wide_leaf16384_toom_eval_opposites_2
    mov x0, #4160
    add x0, x22, x0
    mov x1, x23
    mov x2, x24
    bl .Ltoom_leaf32768_wide_leaf16384_toom_widened_product
    mov x0, #5200
    add x0, x22, x0
    mov x1, #9376
    add x1, x22, x1
    mov x2, #9904
    add x2, x22, x2
    bl .Ltoom_leaf32768_wide_leaf16384_toom_signed_product
    mov x0, x23
    mov x1, x20
    bl .Ltoom_leaf32768_wide_leaf16384_toom_eval_half
    mov x0, x24
    mov x1, x21
    bl .Ltoom_leaf32768_wide_leaf16384_toom_eval_half
    mov x0, #6240
    add x0, x22, x0
    mov x1, x23
    mov x2, x24
    bl .Ltoom_leaf32768_wide_leaf16384_toom_widened_product
    mov x0, #7280
    add x0, x22, x0
    mov x1, x22
    bl .Ltoom_leaf32768_wide_leaf16384_toom_even_one
    add x0, x22, #2080
    mov x1, x22
    bl .Ltoom_leaf32768_wide_leaf16384_toom_odd_one
    add x0, x22, #3120
    mov x1, x22
    bl .Ltoom_leaf32768_wide_leaf16384_toom_coefficient_four
    mov x0, #7280
    add x0, x22, x0
    mov x1, x22
    bl .Ltoom_leaf32768_wide_leaf16384_toom_coefficient_two
    mov x0, #4160
    add x0, x22, x0
    mov x1, x22
    bl .Ltoom_leaf32768_wide_leaf16384_toom_odd_two
    mov x0, #6240
    add x0, x22, x0
    mov x1, x22
    bl .Ltoom_leaf32768_wide_leaf16384_toom_coefficient_three
    mov x0, #4160
    add x0, x22, x0
    add x2, x22, #2080
    mov x1, x22
    bl .Ltoom_leaf32768_wide_leaf16384_toom_coefficient_five_one
    mov x0, x19
    mov x1, x22
    bl .Ltoom_leaf32768_wide_leaf16384_toom_copy_output
    mov x25, #0
    add x0, x19, #512
    add x2, x22, #512
    add x1, x22, #2080
    mov x4, x25
    bl .Ltoom_leaf32768_wide_leaf16384_toom_sum_output
    mov x25, x0
    add x0, x19, #1024
    add x2, x22, #2592
    mov x1, #7280
    add x1, x22, x1
    ldr x5, [x22, #1024]
    add x4, x25, x5
    bl .Ltoom_leaf32768_wide_leaf16384_toom_sum_output
    mov x25, x0
    add x0, x19, #1536
    mov x2, #7792
    add x2, x22, x2
    mov x1, #6240
    add x1, x22, x1
    ldr x5, [x22, #3104]
    add x4, x25, x5
    bl .Ltoom_leaf32768_wide_leaf16384_toom_sum_output
    mov x25, x0
    add x0, x19, #2048
    mov x2, #6752
    add x2, x22, x2
    add x1, x22, #3120
    ldr x5, [x22, #8304]
    add x4, x25, x5
    bl .Ltoom_leaf32768_wide_leaf16384_toom_sum_output
    mov x25, x0
    add x0, x19, #2560
    add x2, x22, #3632
    mov x1, #4160
    add x1, x22, x1
    ldr x5, [x22, #7264]
    add x4, x25, x5
    bl .Ltoom_leaf32768_wide_leaf16384_toom_sum_output
    mov x25, x0
    add x0, x19, #3072
    mov x2, #4672
    add x2, x22, x2
    add x1, x22, #1040
    ldr x5, [x22, #4144]
    add x4, x25, x5
    bl .Ltoom_leaf32768_wide_leaf16384_toom_sum_output
    mov x25, x0
    add x0, x19, #3584
    add x1, x22, #1552
    ldr x5, [x22, #5184]
    add x4, x25, x5
    bl .Ltoom_leaf32768_wide_leaf16384_toom_tail_output
    mov x25, x0
    add sp, sp, #2240
    add sp, sp, #2, lsl #12
    ldp x27, x30, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #80
    ret
.size .Ltoom_leaf32768_wide_leaf16384, .-.Ltoom_leaf32768_wide_leaf16384
.p2align 4
.Ltoom_leaf32768_wide_leaf16384_toom_eval_opposites_1:
    mov x4, #0
    mov x5, #0
    mov x3, #64
.Ltoom_leaf32768_wide_leaf16384_toom_eval_opposites_1_loop:
    ldr x11, [x1, #0]
    ldr x16, [x1, #1024]
    ldr x10, [x1, #512]
    ldr x15, [x1, #1536]
    adds x16, x11, x16
    adc x14, xzr, xzr
    adds x15, x10, x15
    adc x17, xzr, xzr
    adds x12, x16, x15
    adc x13, x14, x17
    adds x12, x12, x4
    adc x4, x13, xzr
    str x12, [x0]
    subs x12, x16, x15
    asr x13, x5, #63
    sbc x17, x14, x17
    adds x12, x12, x5
    adc x5, x17, x13
    str x12, [x2]
    add x0, x0, #8
    add x1, x1, #8
    add x2, x2, #8
    sub x3, x3, #1
    cbnz x3, .Ltoom_leaf32768_wide_leaf16384_toom_eval_opposites_1_loop
    str x4, [x0]
    str x5, [x2]
    ret
.p2align 4
.Ltoom_leaf32768_wide_leaf16384_toom_eval_opposites_2:
    mov x4, #0
    mov x5, #0
    mov x3, #64
.Ltoom_leaf32768_wide_leaf16384_toom_eval_opposites_2_loop:
    ldr x11, [x1, #0]
    ldr x16, [x1, #1024]
    ldr x15, [x1, #512]
    ldr x17, [x1, #1536]
    adds x12, x11, x16, lsl         #2
    lsr x14, x16, #62
    lsr x10, x17, #62
    adc x11, x14, xzr
    adds x17, x15, x17, lsl         #2
    adc x16, x10, xzr
    extr x13, x16, x17, #63
    lsl x14, x17, #1
    adds x16, x12, x14
    adc x17, x11, x13
    adds x10, x16, x4
    str x10, [x0]
    adc x4, x17, xzr
    subs x14, x12, x14
    sbc x16, x11, x13
    adds x17, x14, x5
    asr x11, x5, #63
    adc x5, x16, x11
    str x17, [x2]
    add x0, x0, #8
    add x1, x1, #8
    add x2, x2, #8
    sub x3, x3, #1
    cbnz x3, .Ltoom_leaf32768_wide_leaf16384_toom_eval_opposites_2_loop
    str x4, [x0]
    str x5, [x2]
    ret
.p2align 4
.Ltoom_leaf32768_wide_leaf16384_toom_eval_half:
    mov x4, #0
    mov x3, #32
.Ltoom_leaf32768_wide_leaf16384_toom_eval_half_loop:
    mov x11, x4
    asr x16, x4, #63
    ldr x17, [x1, #8]
    ldr x15, [x1, #0]
    mov x10, x16
    lsl x13, x15, #3
    extr x14, x17, x15, #61
    adds x12, x11, x13
    lsr x15, x17, #61
    adcs x11, x16, x14
    ldr x16, [x1, #512]
    adc x13, x10, x15
    lsl x14, x16, #2
    ldr x10, [x1, #520]
    adds x12, x12, x14
    extr x17, x10, x16, #62
    lsr x15, x10, #62
    adcs x10, x11, x17
    ldr x17, [x1, #1032]
    adc x14, x13, x15
    ldr x15, [x1, #1024]
    lsr x11, x17, #63
    extr x13, x17, x15, #63
    lsl x16, x15, #1
    adds x15, x12, x16
    ldr x12, [x1, #1536]
    adcs x13, x10, x13
    adc x10, x14, x11
    ldr x14, [x1, #1544]
    adds x12, x15, x12
    adcs x14, x13, x14
    adc x11, x10, xzr
    stp x12, x14, [x0]
    mov x4, x11
    add x0, x0, #16
    add x1, x1, #16
    sub x3, x3, #1
    cbnz x3, .Ltoom_leaf32768_wide_leaf16384_toom_eval_half_loop
    str x4, [x0]
    ret
.p2align 4
.Ltoom_leaf32768_wide_leaf16384_toom_widened_product:
    stp x19, x20, [sp, #-32]!
    stp x21, x30, [sp, #16]
    mov x19, x0
    mov x20, x1
    mov x21, x2
    bl .Ltoom_leaf32768_wide_leaf16384_toom_leaf4096
    add x0, x19, #512
    mov x1, x20
    mov x2, x21
    ldr x7, [x1, #512]
    ldr x8, [x2, #512]
    mov x4, #0
    mov x3, #64
.Ltoom_leaf32768_wide_leaf16384_toom_widened_product_loop:
    ldr x11, [x1]
    ldr x16, [x2]
    ldr x14, [x0]
    mul x10, x11, x8
    umulh x11, x11, x8
    mul x17, x16, x7
    umulh x16, x16, x7
    adds x17, x10, x17
    adc x15, x11, x16
    adds x11, x17, x14
    adc x14, x15, xzr
    adds x16, x11, x4
    adc x4, x14, xzr
    str x16, [x0]
    add x0, x0, #8
    add x1, x1, #8
    add x2, x2, #8
    sub x3, x3, #1
    cbnz x3, .Ltoom_leaf32768_wide_leaf16384_toom_widened_product_loop
    madd x4, x7, x8, x4
    stp x4, xzr, [x0]
    ldp x21, x30, [sp, #16]
    ldp x19, x20, [sp], #32
    ret
.p2align 4
.Ltoom_leaf32768_wide_leaf16384_toom_signed_product:
    stp x19, x20, [sp, #-32]!
    stp x21, x30, [sp, #16]
    mov x19, x0
    mov x20, x1
    mov x21, x2
    bl .Ltoom_leaf32768_wide_leaf16384_toom_leaf4096
    add x0, x19, #512
    mov x1, x20
    mov x2, x21
    ldr x7, [x1, #512]
    ldr x8, [x2, #512]
    mov x4, #0
    mov x3, #64
    asr x5, x7, #63
    asr x6, x8, #63
.Ltoom_leaf32768_wide_leaf16384_toom_signed_product_loop:
    ldr x11, [x1]
    ldr x16, [x2]
    ldr x14, [x0]
    mul x10, x11, x8
    and x12, x16, x5
    umulh x15, x11, x8
    and x11, x11, x6
    mul x17, x16, x7
    sub x11, x15, x11
    umulh x13, x16, x7
    adds x10, x10, x17
    sub x16, x13, x12
    asr x12, x4, #63
    adc x13, x11, x16
    adds x15, x10, x14
    adc x16, x13, xzr
    adds x15, x15, x4
    adc x4, x16, x12
    str x15, [x0]
    add x0, x0, #8
    add x1, x1, #8
    add x2, x2, #8
    sub x3, x3, #1
    cbnz x3, .Ltoom_leaf32768_wide_leaf16384_toom_signed_product_loop
    madd x4, x7, x8, x4
    asr x5, x4, #63
    stp x4, x5, [x0]
    ldp x21, x30, [sp, #16]
    ldp x19, x20, [sp], #32
    ret
.p2align 4
.Ltoom_leaf32768_wide_leaf16384_toom_even_one:
    mov x4, #0
    mov x3, #64
    ldr x12, [x1, #3128]
    asr x16, x4, #63
    ldr x10, [x1, #2080]
    mov x14, x16
    ldr x15, [x1, #2088]
    ldr x13, [x1, #3120]
    mov x11, x4
    adds x10, x11, x10
    adcs x15, x16, x15
    adc x17, x14, xzr
    adds x14, x10, x13
    ldr x13, [x1, #0]
    adcs x10, x15, x12
    ldr x12, [x1, #8]
    adc x15, x17, xzr
    lsl x17, x13, #1
    subs x14, x14, x17
    extr x13, x12, x13, #63
    lsr x12, x12, #63
    sbcs x10, x10, x13
    ldr x13, [x1, #1040]
    sbc x15, x15, x12
    ldr x12, [x1, #1048]
    lsl x17, x13, #1
    extr x13, x12, x13, #63
    lsr x12, x12, #63
    subs x17, x14, x17
    mov x5, x17
    sbcs x13, x10, x13
    sbc x12, x15, x12
    mov x9, x13
    mov x4, x12
    add x1, x1, #16
.Ltoom_leaf32768_wide_leaf16384_toom_even_one_loop:
    mov x11, x4
    asr x16, x4, #63
    ldr x15, [x1, #2088]
    ldr x10, [x1, #2080]
    mov x14, x16
    ldr x17, [x1, #3128]
    adds x13, x11, x10
    adcs x10, x16, x15
    ldr x16, [x1, #3120]
    adc x15, x14, xzr
    adds x14, x13, x16
    ldr x16, [x1, #0]
    adcs x11, x10, x17
    adc x13, x15, xzr
    ldr x15, [x1, #8]
    lsl x12, x16, #1
    subs x14, x14, x12
    ldr x17, [x1, #1048]
    extr x16, x15, x16, #63
    lsr x10, x15, #63
    sbcs x12, x11, x16
    ldr x11, [x1, #1040]
    sbc x15, x13, x10
    extr x13, x9, x5, #1
    lsl x16, x11, #1
    extr x11, x17, x11, #63
    subs x16, x14, x16
    lsr x17, x17, #63
    mov x5, x16
    sbcs x10, x12, x11
    extr x11, x16, x9, #1
    mov x9, x10
    sbc x12, x15, x17
    mov x4, x12
    stp x13, x11, [x0]
    add x0, x0, #16
    add x1, x1, #16
    sub x3, x3, #1
    cbnz x3, .Ltoom_leaf32768_wide_leaf16384_toom_even_one_loop
    extr x11, x9, x5, #1
    lsr x16, x9, #1
    stp x11, x16, [x0]
    ret
.p2align 4
.Ltoom_leaf32768_wide_leaf16384_toom_odd_one:
    mov x4, #0
    mov x3, #64
    mov x11, x4
    asr x16, x4, #63
    ldr x10, [x1, #2080]
    mov x14, x16
    ldr x15, [x1, #2088]
    adds x10, x11, x10
    adcs x12, x16, x15
    ldr x13, [x1, #3120]
    ldr x11, [x1, #3128]
    adc x17, x14, xzr
    subs x15, x10, x13
    sbcs x10, x12, x11
    sbc x13, x17, xzr
    mov x5, x15
    mov x9, x10
    mov x4, x13
    add x1, x1, #16
.Ltoom_leaf32768_wide_leaf16384_toom_odd_one_loop:
    mov x11, x4
    asr x16, x4, #63
    ldr x15, [x1, #2088]
    ldr x10, [x1, #2080]
    mov x14, x16
    ldr x17, [x1, #3120]
    adds x13, x11, x10
    adcs x12, x16, x15
    ldr x16, [x1, #3128]
    adc x10, x14, xzr
    subs x15, x13, x17
    extr x17, x9, x5, #1
    sbcs x13, x12, x16
    extr x12, x15, x9, #1
    mov x5, x15
    stp x17, x12, [x0]
    mov x9, x13
    sbc x14, x10, xzr
    mov x4, x14
    add x0, x0, #16
    add x1, x1, #16
    sub x3, x3, #1
    cbnz x3, .Ltoom_leaf32768_wide_leaf16384_toom_odd_one_loop
    extr x11, x9, x5, #1
    lsr x16, x9, #1
    stp x11, x16, [x0]
    ret
.p2align 4
.Ltoom_leaf32768_wide_leaf16384_toom_coefficient_four:
    mov x4, #0
    mov x3, #64
    mov x7, #3
    movz x8, #43691
    movk x8, #43690, lsl #16
    movk x8, #43690, lsl #32
    movk x8, #43690, lsl #48
    mov x6, #0
    mov x11, x4
    asr x16, x4, #63
    ldr x15, [x1, #4168]
    ldr x10, [x1, #4160]
    mov x14, x16
    ldr x12, [x1, #5208]
    adds x11, x11, x10
    adcs x17, x16, x15
    ldr x13, [x1, #0]
    ldr x10, [x1, #5200]
    adc x14, x14, xzr
    ldr x15, [x1, #8]
    adds x10, x11, x10
    extr x11, x15, x13, #63
    adcs x12, x17, x12
    lsr x17, x15, #63
    adc x16, x14, xzr
    lsl x14, x13, #1
    subs x15, x10, x14
    ldr x14, [x1, #1048]
    sbcs x13, x12, x11
    ldr x12, [x1, #1040]
    sbc x10, x16, x17
    lsl x11, x12, #7
    extr x16, x14, x12, #57
    subs x11, x15, x11
    lsr x14, x14, #57
    ldr x17, [x1, #7280]
    sbcs x16, x13, x16
    sbc x10, x10, x14
    ldr x14, [x1, #7288]
    lsl x12, x17, #3
    extr x15, x14, x17, #61
    subs x17, x11, x12
    lsr x14, x14, #61
    mov x5, x17
    sbcs x15, x16, x15
    sbc x11, x10, x14
    mov x9, x15
    mov x4, x11
    add x1, x1, #16
.Ltoom_leaf32768_wide_leaf16384_toom_coefficient_four_loop:
    mov x11, x4
    ldr x17, [x1, #5208]
    asr x16, x4, #63
    ldr x15, [x1, #4160]
    mov x10, x16
    ldr x14, [x1, #4168]
    adds x15, x11, x15
    ldr x11, [x1, #5200]
    adcs x12, x16, x14
    adc x13, x10, xzr
    adds x14, x15, x11
    adcs x17, x12, x17
    ldr x12, [x1, #0]
    adc x15, x13, xzr
    ldr x13, [x1, #8]
    lsl x10, x12, #1
    extr x11, x13, x12, #63
    subs x14, x14, x10
    lsr x12, x13, #63
    ldr x10, [x1, #1048]
    sbcs x11, x17, x11
    sbc x16, x15, x12
    ldr x12, [x1, #1040]
    lsl x15, x12, #7
    extr x12, x10, x12, #57
    subs x13, x14, x15
    lsr x10, x10, #57
    sbcs x14, x11, x12
    ldr x11, [x1, #7288]
    sbc x12, x16, x10
    lsr x10, x11, #61
    ldr x16, [x1, #7280]
    extr x17, x11, x16, #61
    lsl x15, x16, #3
    subs x16, x13, x15
    extr x11, x16, x9, #3
    sbcs x15, x14, x17
    sbc x14, x12, x10
    mov x4, x14
    extr x14, x9, x5, #3
    mov x5, x16
    mov x9, x15
    subs x16, x14, x6
    mul x12, x16, x8
    cset x13, cc
    umulh x16, x12, x7
    str x12, [x0]
    add x6, x16, x13
    subs x10, x11, x6
    mul x17, x10, x8
    cset x11, cc
    umulh x12, x17, x7
    str x17, [x0, #8]
    add x6, x12, x11
    add x0, x0, #16
    add x1, x1, #16
    sub x3, x3, #1
    cbnz x3, .Ltoom_leaf32768_wide_leaf16384_toom_coefficient_four_loop
    extr x11, x9, x5, #3
    lsr x16, x9, #3
    subs x13, x11, x6
    mul x14, x13, x8
    cset x17, cc
    umulh x11, x14, x7
    str x14, [x0]
    add x6, x11, x17
    subs x16, x16, x6
    mul x14, x16, x8
    cset x11, cc
    umulh x10, x14, x7
    str x14, [x0, #8]
    add x6, x10, x11
    ret
.p2align 4
.Ltoom_leaf32768_wide_leaf16384_toom_coefficient_two:
    mov x4, #0
    mov x3, #65
.Ltoom_leaf32768_wide_leaf16384_toom_coefficient_two_loop:
    mov x11, x4
    asr x16, x4, #63
    ldr x10, [x1, #7280]
    mov x14, x16
    ldr x15, [x1, #7288]
    adds x12, x11, x10
    ldr x13, [x1, #3128]
    adcs x11, x16, x15
    ldr x15, [x1, #3120]
    adc x14, x14, xzr
    subs x12, x12, x15
    sbcs x16, x11, x13
    sbc x14, x14, xzr
    stp x12, x16, [x0]
    mov x4, x14
    add x0, x0, #16
    add x1, x1, #16
    sub x3, x3, #1
    cbnz x3, .Ltoom_leaf32768_wide_leaf16384_toom_coefficient_two_loop
    ret
.p2align 4
.Ltoom_leaf32768_wide_leaf16384_toom_odd_two:
    mov x4, #0
    mov x3, #64
    mov x11, x4
    asr x16, x4, #63
    ldr x10, [x1, #4160]
    mov x14, x16
    ldr x15, [x1, #4168]
    adds x13, x11, x10
    adcs x17, x16, x15
    ldr x15, [x1, #5200]
    adc x11, x14, xzr
    subs x12, x13, x15
    ldr x14, [x1, #5208]
    ldr x15, [x1, #2080]
    ldr x16, [x1, #2088]
    sbcs x17, x17, x14
    lsl x13, x15, #2
    lsr x14, x16, #62
    sbc x10, x11, xzr
    subs x13, x12, x13
    extr x11, x16, x15, #62
    mov x5, x13
    sbcs x12, x17, x11
    sbc x16, x10, x14
    mov x9, x12
    mov x4, x16
    add x1, x1, #16
.Ltoom_leaf32768_wide_leaf16384_toom_odd_two_loop:
    mov x11, x4
    asr x16, x4, #63
    ldr x10, [x1, #4160]
    ldr x15, [x1, #4168]
    mov x14, x16
    adds x12, x11, x10
    ldr x11, [x1, #5200]
    adcs x16, x16, x15
    ldr x15, [x1, #5208]
    adc x14, x14, xzr
    subs x17, x12, x11
    sbcs x12, x16, x15
    ldr x15, [x1, #2080]
    ldr x16, [x1, #2088]
    sbc x13, x14, xzr
    lsr x10, x16, #62
    lsl x14, x15, #2
    extr x15, x16, x15, #62
    subs x14, x17, x14
    extr x17, x14, x9, #2
    sbcs x16, x12, x15
    sbc x11, x13, x10
    extr x10, x9, x5, #2
    mov x9, x16
    mov x4, x11
    mov x5, x14
    stp x10, x17, [x0]
    add x0, x0, #16
    add x1, x1, #16
    sub x3, x3, #1
    cbnz x3, .Ltoom_leaf32768_wide_leaf16384_toom_odd_two_loop
    extr x11, x9, x5, #2
    lsr x16, x9, #2
    stp x11, x16, [x0]
    ret
.p2align 4
.Ltoom_leaf32768_wide_leaf16384_toom_coefficient_three:
    mov x4, #0
    mov x3, #64
    mov x7, #9
    movz x8, #36409
    movk x8, #14563, lsl #16
    movk x8, #58254, lsl #32
    movk x8, #36408, lsl #48
    mov x6, #0
    ldr x15, [x1, #2088]
    ldr x10, [x1, #2080]
    mov x11, x4
    asr x16, x4, #63
    mov x14, x16
    lsl x17, x10, #5
    extr x13, x15, x10, #59
    adds x10, x11, x17
    lsr x15, x15, #59
    adcs x12, x16, x13
    ldr x16, [x1, #4160]
    adc x13, x14, x15
    ldr x14, [x1, #4168]
    lsl x17, x16, #1
    extr x11, x14, x16, #63
    lsr x14, x14, #63
    subs x16, x10, x17
    ldr x17, [x1, #8]
    sbcs x15, x12, x11
    ldr x12, [x1, #6240]
    sbc x11, x13, x14
    subs x16, x16, x12
    ldr x14, [x1, #6248]
    lsr x10, x17, #58
    sbcs x13, x15, x14
    sbc x14, x11, xzr
    ldr x11, [x1, #0]
    extr x15, x17, x11, #58
    lsl x12, x11, #6
    adds x17, x16, x12
    ldr x16, [x1, #7280]
    adcs x11, x13, x15
    ldr x15, [x1, #7288]
    adc x13, x14, x10
    lsl x14, x16, #4
    extr x10, x15, x16, #60
    lsr x16, x15, #60
    adds x15, x17, x14
    ldr x14, [x1, #3128]
    adcs x10, x11, x10
    adc x13, x13, x16
    ldr x16, [x1, #3120]
    extr x12, x14, x16, #62
    lsl x11, x16, #2
    adds x16, x15, x11
    adcs x15, x10, x12
    ldr x10, [x1, #1048]
    lsr x17, x14, #62
    adc x11, x13, x17
    ldr x13, [x1, #1040]
    adds x16, x16, x13
    adcs x13, x15, x10
    mov x5, x16
    mov x9, x13
    adc x15, x11, xzr
    mov x4, x15
    add x1, x1, #16
.Ltoom_leaf32768_wide_leaf16384_toom_coefficient_three_loop:
    ldr x15, [x1, #2080]
    ldr x10, [x1, #2088]
    mov x11, x4
    asr x16, x4, #63
    mov x14, x16
    lsl x13, x15, #5
    extr x17, x10, x15, #59
    lsr x15, x10, #59
    adds x11, x11, x13
    adcs x10, x16, x17
    ldr x17, [x1, #4160]
    adc x13, x14, x15
    ldr x14, [x1, #4168]
    lsl x15, x17, #1
    extr x17, x14, x17, #63
    lsr x14, x14, #63
    ldr x16, [x1, #0]
    subs x12, x11, x15
    ldr x15, [x1, #6248]
    sbcs x10, x10, x17
    sbc x17, x13, x14
    ldr x14, [x1, #6240]
    subs x13, x12, x14
    ldr x14, [x1, #8]
    sbcs x12, x10, x15
    sbc x15, x17, xzr
    lsl x17, x16, #6
    extr x16, x14, x16, #58
    lsr x10, x14, #58
    adds x13, x13, x17
    adcs x16, x12, x16
    ldr x12, [x1, #7280]
    adc x11, x15, x10
    ldr x10, [x1, #7288]
    lsl x14, x12, #4
    extr x12, x10, x12, #60
    lsr x15, x10, #60
    adds x10, x13, x14
    adcs x14, x16, x12
    ldr x16, [x1, #3120]
    ldr x12, [x1, #1048]
    adc x17, x11, x15
    ldr x11, [x1, #3128]
    extr x13, x11, x16, #62
    lsl x15, x16, #2
    adds x15, x10, x15
    lsr x16, x11, #62
    adcs x13, x14, x13
    adc x11, x17, x16
    ldr x17, [x1, #1040]
    extr x16, x9, x5, #1
    adds x17, x15, x17
    extr x10, x17, x9, #1
    adcs x15, x13, x12
    mov x5, x17
    mov x9, x15
    adc x13, x11, xzr
    subs x15, x16, x6
    mov x4, x13
    cset x14, cc
    mul x16, x15, x8
    str x16, [x0]
    umulh x11, x16, x7
    add x6, x11, x14
    subs x13, x10, x6
    cset x11, cc
    mul x15, x13, x8
    umulh x13, x15, x7
    str x15, [x0, #8]
    add x6, x13, x11
    add x0, x0, #16
    add x1, x1, #16
    sub x3, x3, #1
    cbnz x3, .Ltoom_leaf32768_wide_leaf16384_toom_coefficient_three_loop
    extr x11, x9, x5, #1
    lsr x16, x9, #1
    subs x13, x11, x6
    mul x14, x13, x8
    cset x17, cc
    umulh x11, x14, x7
    str x14, [x0]
    add x6, x11, x17
    subs x16, x16, x6
    mul x14, x16, x8
    cset x11, cc
    umulh x10, x14, x7
    str x14, [x0, #8]
    add x6, x10, x11
    ret
.p2align 4
.Ltoom_leaf32768_wide_leaf16384_toom_coefficient_five_one:
    mov x4, #0
    mov x5, #1
    mov x9, #1
    mov x3, #65
    mov x7, #15
    movz x8, #61167
    movk x8, #61166, lsl #16
    movk x8, #61166, lsl #32
    movk x8, #61166, lsl #48
    mov x6, #0
.Ltoom_leaf32768_wide_leaf16384_toom_coefficient_five_one_loop:
    mov x11, x4
    asr x16, x4, #63
    ldr x15, [x1, #4168]
    ldr x10, [x1, #4160]
    mov x14, x16
    adds x12, x11, x10
    ldr x10, [x1, #6248]
    adcs x11, x16, x15
    adc x17, x14, xzr
    ldr x16, [x1, #6240]
    subs x14, x12, x16
    lsl x15, x16, #1
    sbcs x13, x11, x10
    extr x11, x10, x16, #63
    sbc x12, x17, xzr
    subs x15, x14, x15
    lsr x17, x10, #63
    sbcs x11, x13, x11
    sbc x12, x12, x17
    mov x4, x12
    subs x12, x15, x6
    mul x14, x12, x8
    cset x12, cc
    umulh x13, x14, x7
    str x14, [x0]
    ldr x15, [x1, #2088]
    add x6, x13, x12
    subs x13, x11, x6
    cset x12, cc
    mul x17, x13, x8
    cmp x5, #1
    umulh x11, x17, x7
    str x17, [x0, #8]
    add x6, x11, x12
    ldr x12, [x1, #2080]
    sbcs x11, x12, x16
    sbcs x10, x15, x10
    cset x5, cs
    cmp x9, #1
    sbcs x13, x11, x14
    sbcs x14, x10, x17
    cset x9, cs
    stp x13, x14, [x2]
    add x0, x0, #16
    add x1, x1, #16
    add x2, x2, #16
    sub x3, x3, #1
    cbnz x3, .Ltoom_leaf32768_wide_leaf16384_toom_coefficient_five_one_loop
    ret
.p2align 4
.Ltoom_leaf32768_wide_leaf16384_toom_copy_output:
    mov x3, #32
.Ltoom_leaf32768_wide_leaf16384_toom_copy_output_loop:
    ldp x11, x16, [x1]
    stp x11, x16, [x0]
    add x0, x0, #16
    add x1, x1, #16
    sub x3, x3, #1
    cbnz x3, .Ltoom_leaf32768_wide_leaf16384_toom_copy_output_loop
    ret
.p2align 4
.Ltoom_leaf32768_wide_leaf16384_toom_sum_output:
    mov x3, #16
    mov x5, #0
.Ltoom_leaf32768_wide_leaf16384_toom_sum_output_loop:
    cmp x5, #1
    ldp x11, x16, [x1, #0]
    ldp x17, x14, [x2, #0]
    adcs x11, x11, x17
    adcs x17, x16, x14
    ldp x12, x14, [x2, #16]
    ldp x10, x16, [x1, #16]
    adcs x15, x10, x12
    adcs x12, x16, x14
    cset x5, cs
    adds x16, x11, x4
    adcs x11, x17, xzr
    adcs x17, x15, xzr
    stp x16, x11, [x0, #0]
    adcs x14, x12, xzr
    cset x4, cs
    stp x17, x14, [x0, #16]
    add x0, x0, #32
    add x1, x1, #32
    add x2, x2, #32
    sub x3, x3, #1
    cbnz x3, .Ltoom_leaf32768_wide_leaf16384_toom_sum_output_loop
    add x0, x4, x5
    ret
.p2align 4
.Ltoom_leaf32768_wide_leaf16384_toom_tail_output:
    mov x3, #16
.Ltoom_leaf32768_wide_leaf16384_toom_tail_output_loop:
    ldp x11, x16, [x1, #0]
    ldp x12, x14, [x1, #16]
    adds x11, x11, x4
    adcs x10, x16, xzr
    adcs x17, x12, xzr
    adcs x14, x14, xzr
    stp x11, x10, [x0, #0]
    cset x4, cs
    stp x17, x14, [x0, #16]
    add x0, x0, #32
    add x1, x1, #32
    sub x3, x3, #1
    cbnz x3, .Ltoom_leaf32768_wide_leaf16384_toom_tail_output_loop
    mov x0, x4
    ret
.p2align 6
.type .Ltoom_leaf32768_wide_leaf16384_toom_leaf4096, %function
.Ltoom_leaf32768_wide_leaf16384_toom_leaf4096:
    stp x19, x20, [sp, #-48]!
    stp x21, x22, [sp, #16]
    stp x23, x30, [sp, #32]
    sub sp, sp, #1024
    mov x19, x0
    mov x20, x1
    mov x21, x2
    mov x22, sp
    bl .Ltoom_leaf32768_wide_leaf16384_toom_leaf4096_wide_leaf2048
    add x0, x19, #512
    add x1, x20, #256
    add x2, x21, #256
    bl .Ltoom_leaf32768_wide_leaf16384_toom_leaf4096_wide_leaf2048
    add x0, x22, #512
    mov x1, x20
    mov x2, x21
    bl .Ltoom_leaf32768_wide_leaf16384_toom_leaf4096_wide4096_joint_difference
    eor x23, x0, x1
    mov x0, x22
    add x1, x22, #512
    add x2, x22, #768
    bl .Ltoom_leaf32768_wide_leaf16384_toom_leaf4096_wide_leaf2048
    mov x0, x19
    add x1, x19, #512
    mov x2, x22
    mov x4, x23
    bl .Ltoom_leaf32768_wide_leaf16384_toom_leaf4096_wide4096_middle
    mov x4, x0
    add x0, x19, #256
    mov x1, x22
    bl .Ltoom_leaf32768_wide_leaf16384_toom_leaf4096_wide4096_add_middle
    add sp, sp, #1024
    ldp x23, x30, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #48
    ret
.size .Ltoom_leaf32768_wide_leaf16384_toom_leaf4096, .-.Ltoom_leaf32768_wide_leaf16384_toom_leaf4096
.p2align 4
.Ltoom_leaf32768_wide_leaf16384_toom_leaf4096_wide4096_joint_difference:
    mov x4, #1
    mov x5, #1
    cmp x4, #1
    ldp x9, x12, [x1, #256]
    ldp x8, x10, [x1, #0]
    sbcs x8, x9, x8
    sbcs x16, x12, x10
    stp x8, x16, [x0, #0]
    ldp x8, x11, [x1, #272]
    ldp x16, x17, [x1, #16]
    sbcs x8, x8, x16
    sbcs x16, x11, x17
    stp x8, x16, [x0, #16]
    ldp x16, x14, [x1, #32]
    ldp x8, x15, [x1, #288]
    sbcs x8, x8, x16
    sbcs x16, x15, x14
    stp x8, x16, [x0, #32]
    ldp x16, x13, [x1, #48]
    ldp x8, x14, [x1, #304]
    sbcs x8, x8, x16
    sbcs x16, x14, x13
    ldp x14, x13, [x1, #320]
    stp x8, x16, [x0, #48]
    ldp x8, x16, [x1, #64]
    sbcs x8, x14, x8
    sbcs x16, x13, x16
    ldp x14, x13, [x1, #336]
    stp x8, x16, [x0, #64]
    ldp x8, x16, [x1, #80]
    sbcs x8, x14, x8
    sbcs x16, x13, x16
    ldp x14, x13, [x1, #352]
    stp x8, x16, [x0, #80]
    ldp x8, x16, [x1, #96]
    sbcs x8, x14, x8
    sbcs x16, x13, x16
    ldp x14, x13, [x1, #368]
    stp x8, x16, [x0, #96]
    ldp x8, x16, [x1, #112]
    sbcs x8, x14, x8
    sbcs x16, x13, x16
    ldp x14, x13, [x1, #384]
    stp x8, x16, [x0, #112]
    ldp x8, x16, [x1, #128]
    sbcs x8, x14, x8
    sbcs x16, x13, x16
    ldp x14, x13, [x1, #400]
    stp x8, x16, [x0, #128]
    ldp x8, x16, [x1, #144]
    sbcs x8, x14, x8
    sbcs x16, x13, x16
    ldp x14, x13, [x1, #416]
    stp x8, x16, [x0, #144]
    ldp x8, x16, [x1, #160]
    sbcs x8, x14, x8
    sbcs x16, x13, x16
    ldp x14, x13, [x1, #432]
    stp x8, x16, [x0, #160]
    ldp x8, x16, [x1, #176]
    sbcs x8, x14, x8
    sbcs x16, x13, x16
    ldp x14, x13, [x1, #448]
    stp x8, x16, [x0, #176]
    ldp x8, x16, [x1, #192]
    sbcs x8, x14, x8
    sbcs x16, x13, x16
    ldp x14, x13, [x1, #464]
    stp x8, x16, [x0, #192]
    ldp x8, x16, [x1, #208]
    sbcs x8, x14, x8
    sbcs x16, x13, x16
    ldp x14, x13, [x1, #480]
    stp x8, x16, [x0, #208]
    ldp x8, x16, [x1, #224]
    sbcs x8, x14, x8
    sbcs x16, x13, x16
    ldp x14, x13, [x1, #496]
    stp x8, x16, [x0, #224]
    ldp x8, x16, [x1, #240]
    sbcs x8, x14, x8
    sbcs x16, x13, x16
    ldp x14, x13, [x2, #0]
    stp x8, x16, [x0, #240]
    cset x4, cs
    ldp x8, x16, [x2, #256]
    cmp x5, #1
    sbcs x8, x14, x8
    sbcs x16, x13, x16
    ldp x14, x13, [x2, #16]
    stp x8, x16, [x0, #256]
    ldp x8, x16, [x2, #272]
    sbcs x8, x14, x8
    sbcs x16, x13, x16
    ldp x14, x13, [x2, #32]
    stp x8, x16, [x0, #272]
    ldp x8, x16, [x2, #288]
    sbcs x8, x14, x8
    sbcs x16, x13, x16
    ldp x14, x13, [x2, #48]
    stp x8, x16, [x0, #288]
    ldp x8, x16, [x2, #304]
    sbcs x8, x14, x8
    sbcs x16, x13, x16
    ldp x14, x13, [x2, #64]
    stp x8, x16, [x0, #304]
    ldp x8, x16, [x2, #320]
    sbcs x8, x14, x8
    sbcs x16, x13, x16
    ldp x14, x13, [x2, #80]
    stp x8, x16, [x0, #320]
    ldp x8, x16, [x2, #336]
    sbcs x8, x14, x8
    sbcs x16, x13, x16
    ldp x14, x13, [x2, #96]
    stp x8, x16, [x0, #336]
    ldp x8, x16, [x2, #352]
    sbcs x8, x14, x8
    sbcs x16, x13, x16
    ldp x14, x13, [x2, #112]
    stp x8, x16, [x0, #352]
    ldp x8, x16, [x2, #368]
    sbcs x8, x14, x8
    sbcs x16, x13, x16
    ldp x14, x13, [x2, #128]
    stp x8, x16, [x0, #368]
    ldp x8, x16, [x2, #384]
    sbcs x8, x14, x8
    sbcs x16, x13, x16
    ldp x14, x13, [x2, #144]
    stp x8, x16, [x0, #384]
    ldp x8, x16, [x2, #400]
    sbcs x8, x14, x8
    sbcs x16, x13, x16
    ldp x14, x13, [x2, #160]
    stp x8, x16, [x0, #400]
    ldp x8, x16, [x2, #416]
    sbcs x8, x14, x8
    sbcs x16, x13, x16
    ldp x14, x13, [x2, #176]
    stp x8, x16, [x0, #416]
    ldp x8, x16, [x2, #432]
    sbcs x8, x14, x8
    sbcs x16, x13, x16
    ldp x14, x13, [x2, #192]
    stp x8, x16, [x0, #432]
    ldp x8, x16, [x2, #448]
    sbcs x8, x14, x8
    sbcs x16, x13, x16
    ldp x14, x13, [x2, #208]
    stp x8, x16, [x0, #448]
    ldp x8, x16, [x2, #464]
    sbcs x8, x14, x8
    sbcs x16, x13, x16
    ldp x14, x13, [x2, #224]
    stp x8, x16, [x0, #464]
    ldp x8, x16, [x2, #480]
    sbcs x8, x14, x8
    sbcs x16, x13, x16
    ldp x14, x13, [x2, #240]
    stp x8, x16, [x0, #480]
    ldp x8, x16, [x2, #496]
    sbcs x8, x14, x8
    sbcs x16, x13, x16
    stp x8, x16, [x0, #496]
    cset x5, cs
    sub x4, x4, #1
    sub x5, x5, #1
    and x6, x4, #1
    and x7, x5, #1
    ldp x9, x12, [x0, #0]
    cmp x6, #1
    eor x9, x9, x4
    adcs x11, x9, xzr
    eor x9, x12, x4
    adcs x17, x9, xzr
    stp x11, x17, [x0, #0]
    ldp x11, x9, [x0, #16]
    eor x15, x9, x4
    eor x11, x11, x4
    ldp x9, x8, [x0, #48]
    adcs x14, x11, xzr
    adcs x12, x15, xzr
    ldp x15, x11, [x0, #32]
    stp x14, x12, [x0, #16]
    eor x14, x8, x4
    eor x15, x15, x4
    adcs x8, x15, xzr
    eor x15, x11, x4
    eor x11, x9, x4
    ldp x12, x9, [x0, #64]
    adcs x17, x15, xzr
    stp x8, x17, [x0, #32]
    eor x16, x12, x4
    adcs x12, x11, xzr
    adcs x8, x14, xzr
    stp x12, x8, [x0, #48]
    adcs x12, x16, xzr
    ldp x17, x16, [x0, #80]
    eor x8, x9, x4
    ldp x13, x9, [x0, #96]
    adcs x11, x8, xzr
    eor x8, x16, x4
    stp x12, x11, [x0, #64]
    eor x11, x13, x4
    eor x12, x17, x4
    adcs x14, x12, xzr
    adcs x15, x8, xzr
    eor x8, x9, x4
    adcs x10, x11, xzr
    stp x14, x15, [x0, #80]
    adcs x14, x8, xzr
    stp x10, x14, [x0, #96]
    ldp x14, x13, [x0, #112]
    eor x14, x14, x4
    eor x9, x13, x4
    ldp x13, x12, [x0, #128]
    adcs x15, x14, xzr
    adcs x10, x9, xzr
    ldp x14, x9, [x0, #144]
    stp x15, x10, [x0, #112]
    eor x16, x13, x4
    eor x17, x12, x4
    adcs x16, x16, xzr
    eor x10, x14, x4
    ldp x8, x14, [x0, #160]
    adcs x11, x17, xzr
    stp x16, x11, [x0, #128]
    adcs x16, x10, xzr
    eor x10, x9, x4
    adcs x11, x10, xzr
    stp x16, x11, [x0, #144]
    eor x16, x8, x4
    eor x10, x14, x4
    adcs x16, x16, xzr
    ldp x11, x8, [x0, #176]
    adcs x15, x10, xzr
    stp x16, x15, [x0, #160]
    ldp x17, x15, [x0, #192]
    eor x13, x11, x4
    eor x11, x8, x4
    adcs x9, x13, xzr
    adcs x11, x11, xzr
    eor x10, x17, x4
    stp x9, x11, [x0, #176]
    eor x11, x15, x4
    adcs x9, x10, xzr
    adcs x8, x11, xzr
    ldp x12, x11, [x0, #208]
    stp x9, x8, [x0, #192]
    ldp x17, x9, [x0, #224]
    eor x8, x12, x4
    eor x13, x11, x4
    adcs x10, x8, xzr
    eor x14, x17, x4
    adcs x16, x13, xzr
    ldp x13, x12, [x0, #240]
    stp x10, x16, [x0, #208]
    ldp x10, x8, [x0, #256]
    adcs x15, x14, xzr
    eor x14, x9, x4
    adcs x11, x14, xzr
    eor x17, x13, x4
    stp x15, x11, [x0, #224]
    adcs x15, x17, xzr
    eor x9, x10, x5
    eor x10, x12, x4
    adcs x12, x10, xzr
    ldp x10, x14, [x0, #272]
    cset x6, cs
    stp x15, x12, [x0, #240]
    cmp x7, #1
    adcs x12, x9, xzr
    eor x17, x8, x5
    eor x9, x10, x5
    adcs x11, x17, xzr
    adcs x16, x9, xzr
    ldp x9, x10, [x0, #288]
    stp x12, x11, [x0, #256]
    eor x8, x14, x5
    adcs x14, x8, xzr
    stp x16, x14, [x0, #272]
    eor x15, x10, x5
    eor x9, x9, x5
    adcs x8, x9, xzr
    ldp x16, x9, [x0, #304]
    adcs x15, x15, xzr
    ldp x10, x12, [x0, #320]
    stp x8, x15, [x0, #288]
    eor x16, x16, x5
    eor x8, x9, x5
    adcs x15, x16, xzr
    adcs x14, x8, xzr
    eor x10, x10, x5
    eor x8, x12, x5
    adcs x17, x10, xzr
    ldp x16, x10, [x0, #336]
    stp x15, x14, [x0, #304]
    adcs x15, x8, xzr
    ldp x8, x9, [x0, #352]
    stp x17, x15, [x0, #320]
    eor x12, x16, x5
    eor x17, x9, x5
    eor x9, x10, x5
    adcs x11, x12, xzr
    adcs x15, x9, xzr
    stp x11, x15, [x0, #336]
    ldp x14, x11, [x0, #384]
    eor x15, x8, x5
    adcs x10, x15, xzr
    ldp x8, x15, [x0, #368]
    eor x16, x8, x5
    eor x8, x15, x5
    adcs x15, x17, xzr
    stp x10, x15, [x0, #352]
    adcs x9, x16, xzr
    adcs x16, x8, xzr
    stp x9, x16, [x0, #368]
    eor x16, x14, x5
    adcs x13, x16, xzr
    eor x14, x11, x5
    adcs x11, x14, xzr
    stp x13, x11, [x0, #384]
    ldp x11, x8, [x0, #400]
    eor x13, x11, x5
    adcs x12, x13, xzr
    eor x13, x8, x5
    adcs x10, x13, xzr
    stp x12, x10, [x0, #400]
    ldp x12, x16, [x0, #416]
    ldp x10, x13, [x0, #432]
    eor x16, x16, x5
    eor x12, x12, x5
    adcs x12, x12, xzr
    eor x9, x10, x5
    adcs x8, x16, xzr
    stp x12, x8, [x0, #416]
    eor x8, x13, x5
    adcs x14, x9, xzr
    ldp x16, x12, [x0, #448]
    adcs x9, x8, xzr
    stp x14, x9, [x0, #432]
    eor x17, x16, x5
    eor x15, x12, x5
    adcs x10, x17, xzr
    ldp x17, x12, [x0, #496]
    adcs x15, x15, xzr
    stp x10, x15, [x0, #448]
    ldp x9, x15, [x0, #464]
    eor x11, x12, x5
    eor x10, x17, x5
    eor x12, x15, x5
    eor x8, x9, x5
    adcs x13, x8, xzr
    adcs x8, x12, xzr
    ldp x16, x12, [x0, #480]
    stp x13, x8, [x0, #464]
    eor x8, x16, x5
    eor x16, x12, x5
    adcs x15, x8, xzr
    adcs x16, x16, xzr
    stp x15, x16, [x0, #480]
    adcs x14, x10, xzr
    adcs x12, x11, xzr
    stp x14, x12, [x0, #496]
    cset x7, cs
    mov x0, x4
    mov x1, x5
    ret
.p2align 4
.Ltoom_leaf32768_wide_leaf16384_toom_leaf4096_wide4096_middle:
    mov x5, #0
    and x6, x4, #1
    mov x3, #512
.Ltoom_leaf32768_wide_leaf16384_toom_leaf4096_wide4096_middle_loop:
    cmp x5, #1
    ldp x9, x12, [x0, #0]
    ldp x14, x10, [x1, #0]
    ldp x16, x11, [x0, #16]
    adcs x13, x9, x14
    adcs x15, x12, x10
    ldp x8, x12, [x1, #16]
    adcs x9, x16, x8
    ldp x8, x10, [x0, #32]
    adcs x11, x11, x12
    ldp x12, x14, [x1, #32]
    adcs x17, x8, x12
    ldp x8, x12, [x0, #48]
    adcs x10, x10, x14
    ldp x16, x14, [x1, #48]
    adcs x16, x8, x16
    adcs x14, x12, x14
    ldp x12, x8, [x2, #0]
    cset x5, cs
    cmp x6, #1
    eor x12, x12, x4
    eor x8, x8, x4
    adcs x12, x13, x12
    adcs x8, x15, x8
    stp x12, x8, [x2, #0]
    ldp x8, x15, [x2, #16]
    eor x12, x8, x4
    adcs x13, x9, x12
    eor x12, x15, x4
    adcs x15, x11, x12
    ldp x9, x12, [x2, #32]
    stp x13, x15, [x2, #16]
    eor x8, x9, x4
    eor x9, x12, x4
    adcs x8, x17, x8
    adcs x11, x10, x9
    stp x8, x11, [x2, #32]
    ldp x13, x8, [x2, #48]
    eor x11, x13, x4
    adcs x12, x16, x11
    eor x11, x8, x4
    adcs x17, x14, x11
    stp x12, x17, [x2, #48]
    cset x6, cs
    add x0, x0, #64
    add x1, x1, #64
    add x2, x2, #64
    sub x3, x3, #64
    cbnz x3, .Ltoom_leaf32768_wide_leaf16384_toom_leaf4096_wide4096_middle_loop
    add x0, x5, x6
    add x0, x0, x4
    ret
.p2align 4
.Ltoom_leaf32768_wide_leaf16384_toom_leaf4096_wide4096_add_middle:
    mov x5, #0
    mov x3, #512
.Ltoom_leaf32768_wide_leaf16384_toom_leaf4096_wide4096_add_middle_loop:
    cmp x5, #1
    ldp x9, x12, [x0, #0]
    ldp x11, x10, [x1, #0]
    adcs x11, x9, x11
    adcs x17, x12, x10
    ldp x13, x10, [x1, #16]
    stp x11, x17, [x0, #0]
    ldp x15, x11, [x0, #16]
    adcs x16, x15, x13
    adcs x17, x11, x10
    ldp x8, x11, [x1, #48]
    stp x16, x17, [x0, #16]
    ldp x16, x9, [x0, #32]
    ldp x10, x17, [x1, #32]
    adcs x13, x16, x10
    adcs x16, x9, x17
    ldp x12, x17, [x0, #48]
    stp x13, x16, [x0, #32]
    adcs x14, x12, x8
    ldp x15, x8, [x0, #96]
    adcs x13, x17, x11
    ldp x9, x11, [x0, #64]
    stp x14, x13, [x0, #48]
    ldp x14, x10, [x1, #64]
    ldp x13, x17, [x1, #80]
    adcs x12, x9, x14
    adcs x14, x11, x10
    stp x12, x14, [x0, #64]
    ldp x14, x16, [x0, #80]
    adcs x11, x14, x13
    adcs x13, x16, x17
    stp x11, x13, [x0, #80]
    ldp x13, x10, [x1, #96]
    adcs x17, x15, x13
    adcs x11, x8, x10
    ldp x10, x14, [x0, #112]
    stp x17, x11, [x0, #96]
    ldp x17, x15, [x1, #112]
    adcs x8, x10, x17
    ldp x11, x17, [x0, #128]
    adcs x15, x14, x15
    stp x8, x15, [x0, #112]
    ldp x14, x9, [x1, #128]
    adcs x16, x11, x14
    adcs x12, x17, x9
    stp x16, x12, [x0, #128]
    ldp x12, x17, [x0, #144]
    ldp x16, x13, [x1, #144]
    adcs x8, x12, x16
    adcs x11, x17, x13
    ldp x16, x13, [x1, #160]
    stp x8, x11, [x0, #144]
    ldp x8, x9, [x0, #160]
    adcs x15, x8, x16
    ldp x8, x14, [x1, #176]
    adcs x12, x9, x13
    ldp x9, x10, [x0, #176]
    stp x15, x12, [x0, #160]
    adcs x11, x9, x8
    adcs x8, x10, x14
    ldp x14, x15, [x0, #192]
    stp x11, x8, [x0, #176]
    ldp x16, x8, [x1, #192]
    ldp x11, x9, [x0, #208]
    adcs x16, x14, x16
    ldp x13, x14, [x1, #224]
    adcs x8, x15, x8
    stp x16, x8, [x0, #192]
    ldp x8, x12, [x1, #208]
    adcs x15, x11, x8
    adcs x12, x9, x12
    ldp x9, x8, [x0, #240]
    stp x15, x12, [x0, #208]
    ldp x12, x11, [x0, #224]
    ldp x15, x16, [x1, #240]
    adcs x17, x12, x13
    adcs x13, x11, x14
    adcs x12, x9, x15
    stp x17, x13, [x0, #224]
    adcs x16, x8, x16
    stp x12, x16, [x0, #240]
    cset x5, cs
    add x0, x0, #256
    add x1, x1, #256
    sub x3, x3, #256
    cbnz x3, .Ltoom_leaf32768_wide_leaf16384_toom_leaf4096_wide4096_add_middle_loop
    add x5, x5, x4
    ldp x9, x12, [x0, #0]
    adds x13, x9, x5
    adcs x11, x12, xzr
    ldp x10, x12, [x0, #16]
    stp x13, x11, [x0, #0]
    adcs x16, x10, xzr
    adcs x11, x12, xzr
    ldp x12, x9, [x0, #32]
    stp x16, x11, [x0, #16]
    adcs x16, x12, xzr
    adcs x12, x9, xzr
    ldp x8, x9, [x0, #48]
    stp x16, x12, [x0, #32]
    ldp x14, x17, [x0, #80]
    adcs x10, x8, xzr
    adcs x16, x9, xzr
    stp x10, x16, [x0, #48]
    ldp x12, x10, [x0, #64]
    adcs x13, x12, xzr
    adcs x9, x10, xzr
    adcs x11, x14, xzr
    stp x13, x9, [x0, #64]
    adcs x13, x17, xzr
    stp x11, x13, [x0, #80]
    ldp x16, x11, [x0, #96]
    adcs x10, x16, xzr
    ldp x16, x17, [x0, #128]
    adcs x14, x11, xzr
    ldp x11, x8, [x0, #112]
    stp x10, x14, [x0, #96]
    adcs x9, x11, xzr
    adcs x14, x8, xzr
    adcs x10, x16, xzr
    stp x9, x14, [x0, #112]
    ldp x13, x14, [x0, #144]
    adcs x12, x17, xzr
    ldp x16, x15, [x0, #160]
    stp x10, x12, [x0, #128]
    adcs x10, x13, xzr
    adcs x14, x14, xzr
    adcs x8, x16, xzr
    stp x10, x14, [x0, #144]
    adcs x9, x15, xzr
    ldp x13, x16, [x0, #192]
    stp x8, x9, [x0, #160]
    ldp x14, x8, [x0, #176]
    adcs x17, x14, xzr
    ldp x11, x14, [x0, #224]
    adcs x8, x8, xzr
    stp x17, x8, [x0, #176]
    adcs x10, x13, xzr
    adcs x12, x16, xzr
    stp x10, x12, [x0, #192]
    ldp x12, x16, [x0, #208]
    ldp x15, x10, [x0, #240]
    adcs x17, x12, xzr
    adcs x16, x16, xzr
    stp x17, x16, [x0, #208]
    adcs x13, x11, xzr
    adcs x17, x14, xzr
    stp x13, x17, [x0, #224]
    adcs x8, x15, xzr
    adcs x16, x10, xzr
    stp x8, x16, [x0, #240]
    cset x5, cs
    ret
.p2align 6
.type .Ltoom_leaf32768_wide_leaf16384_toom_leaf4096_wide_leaf2048, %function
.Ltoom_leaf32768_wide_leaf16384_toom_leaf4096_wide_leaf2048:
    stp x19, x20, [sp, #-144]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp d8, d9, [sp, #80]
    stp d10, d11, [sp, #96]
    stp d12, d13, [sp, #112]
    stp d14, d15, [sp, #128]
.Ltoom_leaf32768_wide_leaf16384_toom_leaf4096_mul2048_pinned10_workspace:
    sub sp, sp, #1888
    add x3, sp, #0
    ldr x27, [x1, #0]
    lsl x21, x27, #3
    lsr x25, x27, #26
    ldr x26, [x1, #8]
    extr x28, x26, x27, #55
    lsr x27, x26, #20
    bfi x21, x25, #32, #32
    bfi x28, x27, #32, #32
    fmov d24, x21
    ins v24.d[1], x28
    srshr v25.4S, v24.4S, #3
    str q25, [x3, #160]
    ldr x27, [x1, #8]
    ldr x20, [x1, #16]
    extr x21, x20, x27, #49
    lsr x23, x20, #14
    ldr x26, [x1, #24]
    extr x19, x26, x20, #43
    lsr x24, x26, #8
    bfi x21, x23, #32, #32
    bfi x19, x24, #32, #32
    fmov d24, x21
    ins v24.d[1], x19
    srshr v24.4S, v24.4S, #3
    str q24, [x3, #176]
    ldr x21, [x1, #24]
    ldr x26, [x1, #32]
    extr x21, x26, x21, #37
    lsr x23, x26, #2
    lsr x28, x26, #31
    ldr x25, [x1, #40]
    bfi x21, x23, #32, #32
    extr x22, x25, x26, #60
    bfi x28, x22, #32, #32
    fmov d24, x21
    ins v24.d[1], x28
    srshr v30.4S, v24.4S, #3
    str q30, [x3, #192]
    ldr x21, [x1, #40]
    ldr x24, [x1, #48]
    lsr x28, x21, #25
    extr x27, x24, x21, #54
    lsr x21, x24, #19
    ldr x25, [x1, #56]
    bfi x28, x27, #32, #32
    extr x20, x25, x24, #48
    bfi x21, x20, #32, #32
    fmov d24, x28
    ins v24.d[1], x21
    srshr v24.4S, v24.4S, #3
    str q24, [x3, #208]
    ldr x27, [x1, #56]
    ldr x26, [x1, #64]
    lsr x21, x27, #13
    extr x23, x26, x27, #42
    lsr x28, x26, #7
    ldr x20, [x1, #72]
    bfi x21, x23, #32, #32
    extr x27, x20, x26, #36
    bfi x28, x27, #32, #32
    fmov d24, x21
    ins v24.d[1], x28
    srshr v30.4S, v24.4S, #3
    str q30, [x3, #224]
    ldr x27, [x1, #72]
    lsr x21, x27, #1
    lsr x22, x27, #30
    ldr x25, [x1, #80]
    extr x28, x25, x27, #59
    lsr x26, x25, #24
    bfi x21, x22, #32, #32
    bfi x28, x26, #32, #32
    fmov d24, x21
    ins v24.d[1], x28
    srshr v24.4S, v24.4S, #3
    str q24, [x3, #240]
    ldr x21, [x1, #80]
    ldr x25, [x1, #88]
    extr x21, x25, x21, #53
    lsr x23, x25, #18
    ldr x19, [x1, #96]
    bfi x21, x23, #32, #32
    extr x28, x19, x25, #47
    lsr x19, x19, #12
    bfi x28, x19, #32, #32
    fmov d24, x21
    ins v24.d[1], x28
    srshr v30.4S, v24.4S, #3
    str q30, [x3, #256]
    ldr x27, [x1, #96]
    ldr x21, [x1, #104]
    extr x28, x21, x27, #41
    lsr x19, x21, #6
    ldr x20, [x1, #112]
    extr x21, x20, x21, #35
    mov x23, x20
    bfi x28, x19, #32, #32
    bfi x21, x23, #32, #32
    fmov d24, x28
    ins v24.d[1], x21
    srshr v30.4S, v24.4S, #3
    str q30, [x3, #272]
    ldr x28, [x1, #112]
    lsr x21, x28, #29
    ldr x27, [x1, #120]
    extr x26, x27, x28, #58
    lsr x28, x27, #23
    ldr x25, [x1, #128]
    extr x23, x25, x27, #52
    bfi x21, x26, #32, #32
    bfi x28, x23, #32, #32
    fmov d24, x21
    ins v24.d[1], x28
    srshr v25.4S, v24.4S, #3
    str q25, [x3, #288]
    ldr x27, [x2, #0]
    lsl x21, x27, #3
    lsr x25, x27, #26
    ldr x26, [x2, #8]
    extr x28, x26, x27, #55
    lsr x27, x26, #20
    bfi x21, x25, #32, #32
    bfi x28, x27, #32, #32
    fmov d24, x21
    ins v24.d[1], x28
    srshr v25.4S, v24.4S, #3
    str q25, [x3, #448]
    ldr x27, [x2, #8]
    ldr x20, [x2, #16]
    extr x21, x20, x27, #49
    lsr x23, x20, #14
    ldr x26, [x2, #24]
    extr x19, x26, x20, #43
    lsr x24, x26, #8
    bfi x21, x23, #32, #32
    bfi x19, x24, #32, #32
    fmov d24, x21
    ins v24.d[1], x19
    srshr v24.4S, v24.4S, #3
    str q24, [x3, #464]
    ldr x21, [x2, #24]
    ldr x26, [x2, #32]
    extr x21, x26, x21, #37
    lsr x23, x26, #2
    lsr x28, x26, #31
    ldr x25, [x2, #40]
    bfi x21, x23, #32, #32
    extr x22, x25, x26, #60
    bfi x28, x22, #32, #32
    fmov d24, x21
    ins v24.d[1], x28
    srshr v30.4S, v24.4S, #3
    str q30, [x3, #480]
    ldr x21, [x2, #40]
    ldr x24, [x2, #48]
    lsr x28, x21, #25
    extr x27, x24, x21, #54
    lsr x21, x24, #19
    ldr x25, [x2, #56]
    bfi x28, x27, #32, #32
    extr x20, x25, x24, #48
    bfi x21, x20, #32, #32
    fmov d24, x28
    ins v24.d[1], x21
    srshr v24.4S, v24.4S, #3
    str q24, [x3, #496]
    ldr x27, [x2, #56]
    ldr x26, [x2, #64]
    lsr x21, x27, #13
    extr x23, x26, x27, #42
    lsr x28, x26, #7
    ldr x20, [x2, #72]
    bfi x21, x23, #32, #32
    extr x27, x20, x26, #36
    bfi x28, x27, #32, #32
    fmov d24, x21
    ins v24.d[1], x28
    srshr v30.4S, v24.4S, #3
    str q30, [x3, #512]
    ldr x27, [x2, #72]
    lsr x21, x27, #1
    lsr x22, x27, #30
    ldr x25, [x2, #80]
    extr x28, x25, x27, #59
    lsr x26, x25, #24
    bfi x21, x22, #32, #32
    bfi x28, x26, #32, #32
    fmov d24, x21
    ins v24.d[1], x28
    srshr v24.4S, v24.4S, #3
    str q24, [x3, #528]
    ldr x21, [x2, #80]
    ldr x25, [x2, #88]
    extr x21, x25, x21, #53
    lsr x23, x25, #18
    ldr x19, [x2, #96]
    bfi x21, x23, #32, #32
    extr x28, x19, x25, #47
    lsr x19, x19, #12
    bfi x28, x19, #32, #32
    fmov d24, x21
    ins v24.d[1], x28
    srshr v30.4S, v24.4S, #3
    str q30, [x3, #544]
    ldr x27, [x2, #96]
    ldr x21, [x2, #104]
    extr x28, x21, x27, #41
    lsr x19, x21, #6
    ldr x20, [x2, #112]
    extr x21, x20, x21, #35
    mov x23, x20
    bfi x28, x19, #32, #32
    bfi x21, x23, #32, #32
    fmov d24, x28
    ins v24.d[1], x21
    srshr v30.4S, v24.4S, #3
    str q30, [x3, #560]
    ldr x28, [x2, #112]
    lsr x21, x28, #29
    ldr x27, [x2, #120]
    extr x26, x27, x28, #58
    lsr x28, x27, #23
    ldr x25, [x2, #128]
    extr x27, x25, x27, #52
    bfi x21, x26, #32, #32
    bfi x28, x27, #32, #32
    fmov d24, x21
    ins v24.d[1], x28
    srshr v25.4S, v24.4S, #3
    str q25, [x3, #576]
    ldr q0, [x3, #448]
    ldr q1, [x3, #464]
    ldr q2, [x3, #480]
    ldr q3, [x3, #496]
    ldr q4, [x3, #512]
    ldr q5, [x3, #528]
    ldr q6, [x3, #544]
    ldr q7, [x3, #560]
    ldr q8, [x3, #576]
    ldr q9, [x3, #160]
    ldr q10, [x3, #176]
    addp v24.4s, v9.4s, v0.4s
    addp v25.4s, v10.4s, v1.4s
    umov x8, v24.d[0]
    umov x12, v24.d[1]
    umov x10, v25.d[0]
    umov x14, v25.d[1]
    ldr q11, [x3, #192]
    ldr q12, [x3, #208]
    addp v28.4s, v11.4s, v2.4s
    addp v26.4s, v12.4s, v3.4s
    umov x21, v28.d[0]
    umov x16, v28.d[1]
    str x21, [x3, #16]
    umov x21, v26.d[0]
    str x21, [x3, #24]
    umov x27, v26.d[1]
    ldr q13, [x3, #224]
    str x27, [x3, #104]
    addp v30.4s, v13.4s, v4.4s
    umov x19, v30.d[0]
    str x19, [x3, #32]
    umov x21, v30.d[1]
    str x21, [x3, #112]
    ldr q14, [x3, #240]
    ldr q15, [x3, #256]
    addp v29.4s, v14.4s, v5.4s
    umov x28, v29.d[0]
    str x28, [x3, #40]
    umov x28, v29.d[1]
    str x28, [x3, #120]
    addp v27.4s, v15.4s, v6.4s
    umov x27, v27.d[0]
    ldr q16, [x3, #272]
    umov x17, v27.d[1]
    str x27, [x3, #48]
    addp v22.4s, v16.4s, v7.4s
    umov x11, v22.d[0]
    umov x15, v22.d[1]
    ldr q17, [x3, #288]
    addp v24.4s, v17.4s, v8.4s
    umov x9, v24.d[0]
    ext v18.16B, v9.16B, v9.16B, #8
    umov x13, v24.d[1]
    ext v21.16B, v12.16B, v12.16B, #8
    ext v20.16B, v11.16B, v11.16B, #8
    ext v19.16B, v10.16B, v10.16B, #8
    mov x4, #0
    smull v25.2D, v9.2S, v0.2S
    smull x21, w8, w12
    smull2 v24.2D, v18.4S, v0.4S
    lsr x28, x12, #32
    smull x27, w8, w28
    lsr x19, x8, #32
    smlal v24.2D, v18.2S, v0.2S
    smaddl x19, w19, w12, x27
    umov x28, v25.d[0]
    add x23, x28, x4
    str x23, [x3, #736]
    umov x4, v25.d[1]
    sub x21, x21, x28
    sub x23, x21, x4
    str x23, [x3, #744]
    umov x25, v24.d[0]
    add x27, x25, x4
    str x27, [x3, #752]
    umov x4, v24.d[1]
    sub x22, x19, x25
    sub x21, x22, x4
    str x21, [x3, #760]
    smull v25.2D, v9.2S, v1.2S
    smull x21, w8, w14
    lsr x28, x14, #32
    smull2 v24.2D, v18.4S, v1.4S
    smull x27, w8, w28
    lsr x28, x8, #32
    smlal2 v25.2D, v9.4S, v0.4S
    lsr x26, x12, #32
    smaddl x21, w28, w26, x21
    smlal v24.2D, v18.2S, v1.2S
    smaddl x23, w28, w14, x27
    smlal v25.2D, v10.2S, v0.2S
    smaddl x28, w10, w12, x21
    smlal2 v24.2D, v19.4S, v0.4S
    smaddl x19, w10, w26, x23
    lsr x20, x10, #32
    smlal v24.2D, v19.2S, v0.2S
    smaddl x22, w20, w12, x19
    umov x27, v25.d[0]
    add x23, x27, x4
    str x23, [x3, #768]
    umov x4, v25.d[1]
    sub x20, x28, x27
    umov x28, v24.d[0]
    sub x25, x20, x4
    str x25, [x3, #776]
    add x21, x28, x4
    str x21, [x3, #784]
    umov x4, v24.d[1]
    sub x19, x22, x28
    sub x27, x19, x4
    str x27, [x3, #792]
    smull v25.2D, v9.2S, v2.2S
    smull x21, w8, w16
    lsr x28, x16, #32
    smull x28, w8, w28
    lsr x27, x8, #32
    smull2 v24.2D, v18.4S, v2.4S
    smlal2 v25.2D, v9.4S, v1.4S
    lsr x26, x14, #32
    smlal v24.2D, v18.2S, v2.2S
    smaddl x25, w27, w16, x28
    smaddl x19, w27, w26, x21
    smlal v25.2D, v10.2S, v1.2S
    smaddl x27, w10, w14, x19
    smlal2 v24.2D, v19.4S, v1.4S
    smaddl x21, w10, w26, x25
    lsr x26, x10, #32
    smlal2 v25.2D, v10.4S, v0.4S
    lsr x20, x12, #32
    smaddl x23, w26, w20, x27
    smlal v24.2D, v19.2S, v1.2S
    smaddl x22, w26, w14, x21
    ldp w28, w24, [x3, #16]
    smlal v25.2D, v11.2S, v0.2S
    smlal2 v24.2D, v20.4S, v0.4S
    smlal v24.2D, v20.2S, v0.2S
    smaddl x27, w28, w12, x23
    smaddl x28, w28, w20, x22
    smaddl x21, w24, w12, x28
    umov x28, v25.d[0]
    add x25, x28, x4
    umov x4, v25.d[1]
    sub x19, x27, x28
    str x25, [x3, #800]
    sub x23, x19, x4
    str x23, [x3, #808]
    umov x22, v24.d[0]
    add x25, x22, x4
    umov x4, v24.d[1]
    sub x20, x21, x22
    str x25, [x3, #816]
    sub x21, x20, x4
    str x21, [x3, #824]
    lsr x19, x8, #32
    ldp w21, w22, [x3, #104]
    smull v25.2D, v9.2S, v3.2S
    smull2 v24.2D, v18.4S, v3.4S
    smlal2 v25.2D, v9.4S, v2.4S
    smull x27, w8, w22
    smull x28, w8, w21
    lsr x26, x16, #32
    smaddl x28, w19, w26, x28
    smlal v24.2D, v18.2S, v3.2S
    smaddl x23, w19, w21, x27
    smlal2 v24.2D, v19.4S, v2.4S
    smaddl x21, w10, w26, x23
    lsr x25, x10, #32
    smlal v25.2D, v10.2S, v2.2S
    smaddl x27, w10, w16, x28
    smlal2 v25.2D, v10.4S, v1.4S
    lsr x23, x14, #32
    smaddl x20, w25, w23, x27
    smlal v24.2D, v19.2S, v2.2S
    ldp w19, w28, [x3, #16]
    smlal v25.2D, v11.2S, v1.2S
    smaddl x27, w25, w16, x21
    smlal2 v24.2D, v20.4S, v1.4S
    smaddl x20, w19, w14, x20
    smaddl x26, w19, w23, x27
    smlal2 v25.2D, v11.4S, v0.4S
    lsr x23, x12, #32
    ldp w25, w22, [x3, #24]
    smlal v24.2D, v20.2S, v1.2S
    smaddl x19, w28, w23, x20
    smlal v25.2D, v12.2S, v0.2S
    smaddl x20, w28, w14, x26
    smaddl x27, w25, w12, x19
    smlal2 v24.2D, v21.4S, v0.4S
    smaddl x20, w25, w23, x20
    smlal v24.2D, v21.2S, v0.2S
    umov x26, v25.d[0]
    smaddl x25, w22, w12, x20
    add x28, x26, x4
    umov x4, v25.d[1]
    str x28, [x3, #832]
    sub x20, x27, x26
    sub x23, x20, x4
    str x23, [x3, #840]
    umov x19, v24.d[0]
    add x21, x19, x4
    umov x4, v24.d[1]
    str x21, [x3, #848]
    sub x19, x25, x19
    sub x24, x19, x4
    str x24, [x3, #856]
    smull v25.2D, v9.2S, v4.2S
    ldp w21, w24, [x3, #112]
    smull2 v24.2D, v18.4S, v4.4S
    lsr x19, x8, #32
    ldp w23, w26, [x3, #104]
    smull x28, w8, w21
    smlal2 v25.2D, v9.4S, v3.4S
    smull x27, w8, w24
    smaddl x28, w19, w26, x28
    smlal v24.2D, v18.2S, v4.2S
    smaddl x25, w19, w21, x27
    smlal v25.2D, v10.2S, v3.2S
    smaddl x19, w10, w23, x28
    lsr x24, x10, #32
    smlal2 v25.2D, v10.4S, v2.4S
    smaddl x20, w10, w26, x25
    lsr x25, x16, #32
    smlal2 v24.2D, v19.4S, v3.4S
    smaddl x22, w24, w25, x19
    smlal v24.2D, v19.2S, v3.2S
    smaddl x23, w24, w23, x20
    ldp w24, w20, [x3, #16]
    smlal v25.2D, v11.2S, v2.2S
    smaddl x22, w24, w16, x22
    smlal2 v25.2D, v11.4S, v1.4S
    smaddl x24, w24, w25, x23
    lsr x25, x14, #32
    smlal2 v24.2D, v20.4S, v2.4S
    smaddl x22, w20, w25, x22
    smlal v24.2D, v20.2S, v2.2S
    smaddl x23, w20, w16, x24
    ldp w24, w20, [x3, #24]
    smlal v25.2D, v12.2S, v1.2S
    smaddl x22, w24, w14, x22
    smlal2 v24.2D, v21.4S, v1.4S
    smaddl x24, w24, w25, x23
    lsr x25, x12, #32
    smlal v24.2D, v21.2S, v1.2S
    smlal2 v25.2D, v12.4S, v0.4S
    smaddl x23, w20, w25, x22
    smaddl x20, w20, w14, x24
    ldp w24, w22, [x3, #32]
    ext v30.16B, v13.16B, v13.16B, #8
    smlal v25.2D, v13.2S, v0.2S
    smaddl x23, w24, w12, x23
    smlal2 v24.2D, v30.4S, v0.4S
    ext v28.16B, v13.16B, v13.16B, #8
    smaddl x24, w24, w25, x20
    smlal v24.2D, v28.2S, v0.2S
    smaddl x20, w22, w12, x24
    umov x22, v25.d[0]
    add x24, x22, x4
    str x24, [x3, #864]
    umov x4, v25.d[1]
    sub x24, x23, x22
    umov x22, v24.d[0]
    sub x24, x24, x4
    str x24, [x3, #872]
    add x24, x22, x4
    umov x4, v24.d[1]
    str x24, [x3, #880]
    sub x24, x20, x22
    sub x24, x24, x4
    str x24, [x3, #888]
    smull v25.2D, v9.2S, v5.2S
    ldp w21, w24, [x3, #120]
    smull2 v24.2D, v18.4S, v5.4S
    lsr x19, x8, #32
    ldp w23, w26, [x3, #112]
    smull x28, w8, w21
    smlal2 v25.2D, v9.4S, v4.4S
    smull x27, w8, w24
    smlal v24.2D, v18.2S, v5.2S
    smaddl x28, w19, w26, x28
    smaddl x25, w19, w21, x27
    smlal v25.2D, v10.2S, v4.2S
    smaddl x19, w10, w23, x28
    smlal2 v24.2D, v19.4S, v4.4S
    smaddl x20, w10, w26, x25
    lsr x24, x10, #32
    ldp w26, w25, [x3, #104]
    smlal v24.2D, v19.2S, v4.2S
    smaddl x23, w24, w23, x20
    smlal2 v25.2D, v10.4S, v3.4S
    smlal v25.2D, v11.2S, v3.2S
    smaddl x22, w24, w25, x19
    ldp w24, w20, [x3, #16]
    smaddl x22, w24, w26, x22
    smlal2 v24.2D, v20.4S, v3.4S
    smaddl x24, w24, w25, x23
    smlal2 v25.2D, v11.4S, v2.4S
    lsr x25, x16, #32
    smaddl x23, w20, w26, x24
    smaddl x22, w20, w25, x22
    ldp w24, w20, [x3, #24]
    smlal v25.2D, v12.2S, v2.2S
    smlal v24.2D, v20.2S, v3.2S
    smlal2 v24.2D, v21.4S, v2.4S
    smaddl x22, w24, w16, x22
    smaddl x24, w24, w25, x23
    smlal2 v25.2D, v12.4S, v1.4S
    lsr x25, x14, #32
    smaddl x22, w20, w25, x22
    smlal v24.2D, v21.2S, v2.2S
    smaddl x23, w20, w16, x24
    ldp w24, w20, [x3, #32]
    ext v30.16B, v13.16B, v13.16B, #8
    smlal v25.2D, v13.2S, v1.2S
    smlal2 v24.2D, v30.4S, v1.4S
    ext v30.16B, v13.16B, v13.16B, #8
    smlal2 v25.2D, v13.4S, v0.4S
    smaddl x22, w24, w14, x22
    smaddl x24, w24, w25, x23
    lsr x25, x12, #32
    smaddl x23, w20, w25, x22
    smlal v24.2D, v30.2S, v1.2S
    smaddl x20, w20, w14, x24
    ldp w24, w22, [x3, #40]
    ext v26.16B, v14.16B, v14.16B, #8
    smlal v25.2D, v14.2S, v0.2S
    ext v31.16B, v14.16B, v14.16B, #8
    smlal2 v24.2D, v26.4S, v0.4S
    smlal v24.2D, v31.2S, v0.2S
    smaddl x23, w24, w12, x23
    smaddl x24, w24, w25, x20
    smaddl x20, w22, w12, x24
    umov x22, v25.d[0]
    add x24, x22, x4
    str x24, [x3, #896]
    umov x4, v25.d[1]
    sub x24, x23, x22
    umov x22, v24.d[0]
    sub x24, x24, x4
    str x24, [x3, #904]
    add x24, x22, x4
    umov x4, v24.d[1]
    str x24, [x3, #912]
    sub x24, x20, x22
    sub x24, x24, x4
    str x24, [x3, #920]
    smull v25.2D, v9.2S, v6.2S
    smull x21, w8, w17
    lsr x28, x17, #32
    smull x27, w8, w28
    lsr x28, x8, #32
    smull2 v24.2D, v18.4S, v6.4S
    ldp w25, w19, [x3, #120]
    smaddl x26, w28, w17, x27
    smlal2 v25.2D, v9.4S, v5.4S
    smlal v25.2D, v10.2S, v5.2S
    smaddl x21, w28, w19, x21
    smlal v24.2D, v18.2S, v6.2S
    smaddl x28, w10, w25, x21
    smlal2 v24.2D, v19.4S, v5.4S
    smaddl x20, w10, w19, x26
    lsr x19, x10, #32
    smlal2 v25.2D, v10.4S, v4.4S
    ldp w23, w24, [x3, #112]
    smlal v24.2D, v19.2S, v5.2S
    smaddl x20, w19, w25, x20
    smlal2 v24.2D, v20.4S, v4.4S
    smlal v25.2D, v11.2S, v4.2S
    smaddl x26, w19, w24, x28
    ldp w19, w28, [x3, #16]
    smlal2 v25.2D, v11.4S, v3.4S
    smaddl x27, w19, w23, x26
    smaddl x26, w19, w24, x20
    ldp w24, w20, [x3, #104]
    smaddl x25, w28, w20, x27
    smlal v24.2D, v20.2S, v4.2S
    smaddl x28, w28, w23, x26
    ldp w23, w22, [x3, #24]
    smlal v25.2D, v12.2S, v3.2S
    smlal2 v24.2D, v21.4S, v3.4S
    smlal v24.2D, v21.2S, v3.2S
    smlal2 v25.2D, v12.4S, v2.4S
    smaddl x26, w23, w24, x25
    smaddl x20, w23, w20, x28
    lsr x28, x16, #32
    smaddl x19, w22, w28, x26
    ldp w26, w23, [x3, #32]
    smaddl x22, w22, w24, x20
    ext v30.16B, v13.16B, v13.16B, #8
    smlal v25.2D, v13.2S, v2.2S
    smaddl x21, w26, w16, x19
    smlal2 v24.2D, v30.4S, v2.4S
    smaddl x26, w26, w28, x22
    ext v30.16B, v13.16B, v13.16B, #8
    ldp w19, w22, [x3, #40]
    lsr x25, x14, #32
    smlal2 v25.2D, v13.4S, v1.4S
    smlal v24.2D, v30.2S, v2.2S
    ext v26.16B, v14.16B, v14.16B, #8
    smaddl x27, w23, w25, x21
    smaddl x21, w23, w16, x26
    smlal v25.2D, v14.2S, v1.2S
    smaddl x23, w19, w14, x27
    smlal2 v24.2D, v26.4S, v1.4S
    smaddl x28, w19, w25, x21
    ext v30.16B, v14.16B, v14.16B, #8
    smlal2 v25.2D, v14.4S, v0.4S
    lsr x25, x12, #32
    smaddl x20, w22, w14, x28
    smaddl x23, w22, w25, x23
    ldp w22, w24, [x3, #48]
    ext v29.16B, v15.16B, v15.16B, #8
    smlal v25.2D, v15.2S, v0.2S
    smlal v24.2D, v30.2S, v1.2S
    ext v30.16B, v15.16B, v15.16B, #8
    smlal2 v24.2D, v29.4S, v0.4S
    smaddl x19, w22, w12, x23
    smaddl x28, w22, w25, x20
    smlal v24.2D, v30.2S, v0.2S
    smaddl x28, w24, w12, x28
    umov x23, v25.d[0]
    add x20, x23, x4
    umov x4, v25.d[1]
    sub x25, x19, x23
    str x20, [x3, #928]
    umov x22, v24.d[0]
    add x21, x22, x4
    sub x27, x28, x22
    sub x22, x25, x4
    umov x4, v24.d[1]
    str x21, [x3, #944]
    str x22, [x3, #936]
    sub x20, x27, x4
    str x20, [x3, #952]
    smull v25.2D, v9.2S, v7.2S
    smull x21, w8, w15
    lsr x28, x15, #32
    smull x28, w8, w28
    lsr x27, x8, #32
    smull2 v24.2D, v18.4S, v7.4S
    lsr x19, x17, #32
    smaddl x26, w27, w19, x21
    smaddl x25, w27, w15, x28
    smlal2 v25.2D, v9.4S, v6.4S
    smaddl x23, w10, w17, x26
    smlal v25.2D, v10.2S, v6.2S
    smlal v24.2D, v18.2S, v7.2S
    smlal2 v24.2D, v19.4S, v6.4S
    smaddl x20, w10, w19, x25
    lsr x24, x10, #32
    smlal2 v25.2D, v10.4S, v5.4S
    ldp w26, w25, [x3, #120]
    smlal v24.2D, v19.2S, v6.2S
    smlal v25.2D, v11.2S, v5.2S
    smlal2 v24.2D, v20.4S, v5.4S
    smlal2 v25.2D, v11.4S, v4.4S
    smaddl x22, w24, w25, x23
    smlal v24.2D, v20.2S, v5.2S
    smaddl x23, w24, w17, x20
    ldp w24, w20, [x3, #16]
    smaddl x22, w24, w26, x22
    smaddl x24, w24, w25, x23
    ldp w19, w25, [x3, #112]
    smaddl x22, w20, w25, x22
    smaddl x23, w20, w26, x24
    ldp w24, w20, [x3, #24]
    smlal v25.2D, v12.2S, v4.2S
    smaddl x22, w24, w19, x22
    smlal2 v24.2D, v21.4S, v4.4S
    smaddl x24, w24, w25, x23
    ldp w26, w25, [x3, #104]
    smlal v24.2D, v21.2S, v4.2S
    smaddl x23, w20, w19, x24
    ext v30.16B, v13.16B, v13.16B, #8
    smlal2 v25.2D, v12.4S, v3.4S
    smlal v25.2D, v13.2S, v3.2S
    smaddl x22, w20, w25, x22
    ldp w24, w20, [x3, #32]
    smlal2 v24.2D, v30.4S, v3.4S
    smaddl x22, w24, w26, x22
    smaddl x24, w24, w25, x23
    ext v30.16B, v13.16B, v13.16B, #8
    smlal2 v25.2D, v13.4S, v2.4S
    lsr x25, x16, #32
    smaddl x22, w20, w25, x22
    smlal v24.2D, v30.2S, v3.2S
    smaddl x23, w20, w26, x24
    ldp w24, w20, [x3, #40]
    ext v26.16B, v14.16B, v14.16B, #8
    smlal v25.2D, v14.2S, v2.2S
    ext v31.16B, v14.16B, v14.16B, #8
    smlal2 v24.2D, v26.4S, v2.4S
    smlal v24.2D, v31.2S, v2.2S
    smaddl x22, w24, w16, x22
    smlal2 v25.2D, v14.4S, v1.4S
    smaddl x24, w24, w25, x23
    lsr x25, x14, #32
    smaddl x22, w20, w25, x22
    smaddl x20, w20, w16, x24
    ldp w24, w23, [x3, #48]
    ext v29.16B, v15.16B, v15.16B, #8
    smlal v25.2D, v15.2S, v1.2S
    smaddl x22, w24, w14, x22
    smlal2 v24.2D, v29.4S, v1.4S
    ext v27.16B, v15.16B, v15.16B, #8
    smlal2 v25.2D, v15.4S, v0.4S
    smaddl x24, w24, w25, x20
    lsr x20, x12, #32
    smlal v24.2D, v27.2S, v1.2S
    ext v22.16B, v16.16B, v16.16B, #8
    smaddl x22, w23, w20, x22
    smaddl x24, w23, w14, x24
    smlal v25.2D, v16.2S, v0.2S
    smaddl x23, w11, w12, x22
    smlal2 v24.2D, v22.4S, v0.4S
    smaddl x22, w11, w20, x24
    lsr x24, x11, #32
    ext v23.16B, v16.16B, v16.16B, #8
    smlal v24.2D, v23.2S, v0.2S
    smaddl x20, w24, w12, x22
    umov x22, v25.d[0]
    add x24, x22, x4
    umov x4, v25.d[1]
    str x24, [x3, #960]
    sub x24, x23, x22
    umov x22, v24.d[0]
    sub x24, x24, x4
    str x24, [x3, #968]
    add x24, x22, x4
    umov x4, v24.d[1]
    str x24, [x3, #976]
    sub x24, x20, x22
    sub x24, x24, x4
    str x24, [x3, #984]
    smull v25.2D, v9.2S, v8.2S
    smull x21, w8, w13
    lsr x28, x13, #32
    smull x28, w8, w28
    lsr x27, x8, #32
    smull2 v24.2D, v18.4S, v8.4S
    lsr x19, x15, #32
    smaddl x26, w27, w19, x21
    smaddl x25, w27, w13, x28
    smlal2 v25.2D, v9.4S, v7.4S
    smaddl x23, w10, w15, x26
    smlal v25.2D, v10.2S, v7.2S
    smaddl x20, w10, w19, x25
    smlal v24.2D, v18.2S, v8.2S
    smlal2 v24.2D, v19.4S, v7.4S
    lsr x24, x10, #32
    smlal2 v25.2D, v10.4S, v6.4S
    lsr x25, x17, #32
    smaddl x22, w24, w25, x23
    smlal v24.2D, v19.2S, v7.2S
    smaddl x23, w24, w15, x20
    ldp w24, w20, [x3, #16]
    smlal2 v24.2D, v20.4S, v6.4S
    smlal v24.2D, v20.2S, v6.2S
    smlal v25.2D, v11.2S, v6.2S
    smaddl x22, w24, w17, x22
    smlal2 v25.2D, v11.4S, v5.4S
    smaddl x24, w24, w25, x23
    ldp w26, w25, [x3, #120]
    smlal v25.2D, v12.2S, v5.2S
    smaddl x23, w20, w17, x24
    smaddl x22, w20, w25, x22
    ldp w24, w20, [x3, #24]
    smaddl x22, w24, w26, x22
    smlal2 v24.2D, v21.4S, v5.4S
    smaddl x24, w24, w25, x23
    smlal2 v25.2D, v12.4S, v4.4S
    ldp w19, w25, [x3, #112]
    smaddl x22, w20, w25, x22
    smlal v24.2D, v21.2S, v5.2S
    ext v30.16B, v13.16B, v13.16B, #8
    smlal v25.2D, v13.2S, v4.2S
    smaddl x23, w20, w26, x24
    ldp w24, w20, [x3, #32]
    smlal2 v25.2D, v13.4S, v3.4S
    smlal2 v24.2D, v30.4S, v4.4S
    ext v30.16B, v13.16B, v13.16B, #8
    smaddl x22, w24, w19, x22
    smlal v24.2D, v30.2S, v4.2S
    smaddl x24, w24, w25, x23
    ldp w26, w25, [x3, #104]
    smaddl x23, w20, w19, x24
    smaddl x22, w20, w25, x22
    ldp w24, w20, [x3, #40]
    ext v26.16B, v14.16B, v14.16B, #8
    smlal v25.2D, v14.2S, v3.2S
    smaddl x22, w24, w26, x22
    smlal2 v24.2D, v26.4S, v3.4S
    smaddl x24, w24, w25, x23
    ext v31.16B, v14.16B, v14.16B, #8
    lsr x25, x16, #32
    smlal2 v25.2D, v14.4S, v2.4S
    smaddl x22, w20, w25, x22
    smlal v24.2D, v31.2S, v3.2S
    ext v29.16B, v15.16B, v15.16B, #8
    smaddl x20, w20, w26, x24
    ldp w24, w23, [x3, #48]
    smlal v25.2D, v15.2S, v2.2S
    ext v27.16B, v15.16B, v15.16B, #8
    smlal2 v24.2D, v29.4S, v2.4S
    smaddl x22, w24, w16, x22
    smaddl x24, w24, w25, x20
    smlal2 v25.2D, v15.4S, v1.4S
    lsr x20, x14, #32
    smaddl x22, w23, w20, x22
    smlal v24.2D, v27.2S, v2.2S
    smaddl x24, w23, w16, x24
    ext v22.16B, v16.16B, v16.16B, #8
    smlal v25.2D, v16.2S, v1.2S
    smaddl x22, w11, w14, x22
    ext v23.16B, v16.16B, v16.16B, #8
    smlal2 v25.2D, v16.4S, v0.4S
    smlal2 v24.2D, v22.4S, v1.4S
    smaddl x23, w11, w20, x24
    lsr x24, x11, #32
    lsr x20, x12, #32
    smaddl x22, w24, w20, x22
    smlal v24.2D, v23.2S, v1.2S
    ext v23.16B, v17.16B, v17.16B, #8
    smaddl x24, w24, w14, x23
    smlal v25.2D, v17.2S, v0.2S
    smaddl x23, w9, w12, x22
    smlal2 v24.2D, v23.4S, v0.4S
    smaddl x22, w9, w20, x24
    lsr x24, x9, #32
    ext v23.16B, v17.16B, v17.16B, #8
    smaddl x20, w24, w12, x22
    umov x22, v25.d[0]
    smlal v24.2D, v23.2S, v0.2S
    add x24, x22, x4
    umov x4, v25.d[1]
    str x24, [x3, #992]
    sub x24, x23, x22
    sub x24, x24, x4
    str x24, [x3, #1000]
    umov x22, v24.d[0]
    add x24, x22, x4
    umov x4, v24.d[1]
    str x24, [x3, #1008]
    sub x24, x20, x22
    sub x24, x24, x4
    str x24, [x3, #1016]
    lsr x21, x8, #32
    smull2 v24.2D, v9.4S, v8.4S
    lsr x28, x13, #32
    smull x21, w21, w28
    smull2 v25.2D, v19.4S, v8.4S
    lsr x19, x10, #32
    smull x27, w10, w28
    lsr x26, x15, #32
    smaddl x21, w10, w13, x21
    smlal v24.2D, v10.2S, v8.2S
    smaddl x25, w19, w26, x21
    smlal2 v24.2D, v10.4S, v7.4S
    smaddl x23, w19, w13, x27
    smlal v25.2D, v19.2S, v8.2S
    ldp w24, w20, [x3, #16]
    smlal v24.2D, v11.2S, v7.2S
    smaddl x22, w24, w15, x25
    smlal2 v25.2D, v20.4S, v7.4S
    smaddl x24, w24, w26, x23
    smlal2 v24.2D, v11.4S, v6.4S
    lsr x25, x17, #32
    smaddl x22, w20, w25, x22
    smlal v24.2D, v12.2S, v6.2S
    smaddl x23, w20, w15, x24
    ldp w24, w20, [x3, #24]
    smlal2 v24.2D, v12.4S, v5.4S
    smlal v25.2D, v20.2S, v7.2S
    smlal2 v25.2D, v21.4S, v6.4S
    smlal v25.2D, v21.2S, v6.2S
    smaddl x22, w24, w17, x22
    smaddl x24, w24, w25, x23
    ldp w26, w25, [x3, #120]
    smaddl x22, w20, w25, x22
    smaddl x23, w20, w17, x24
    ldp w24, w20, [x3, #32]
    ext v30.16B, v13.16B, v13.16B, #8
    smlal v24.2D, v13.2S, v5.2S
    smaddl x22, w24, w26, x22
    smlal2 v25.2D, v30.4S, v5.4S
    ext v30.16B, v13.16B, v13.16B, #8
    smlal2 v24.2D, v13.4S, v4.4S
    smaddl x24, w24, w25, x23
    ldp w19, w25, [x3, #112]
    smlal v25.2D, v30.2S, v5.2S
    smaddl x23, w20, w26, x24
    ext v26.16B, v14.16B, v14.16B, #8
    smlal v24.2D, v14.2S, v4.2S
    smlal2 v25.2D, v26.4S, v4.4S
    smaddl x22, w20, w25, x22
    ldp w24, w20, [x3, #40]
    smaddl x22, w24, w19, x22
    smaddl x24, w24, w25, x23
    ext v31.16B, v14.16B, v14.16B, #8
    smlal2 v24.2D, v14.4S, v3.4S
    ldp w26, w25, [x3, #104]
    smaddl x22, w20, w25, x22
    smlal v25.2D, v31.2S, v4.2S
    ext v29.16B, v15.16B, v15.16B, #8
    smaddl x20, w20, w19, x24
    ldp w24, w23, [x3, #48]
    smlal v24.2D, v15.2S, v3.2S
    ext v27.16B, v15.16B, v15.16B, #8
    smlal2 v25.2D, v29.4S, v3.4S
    smlal2 v24.2D, v15.4S, v2.4S
    smlal v25.2D, v27.2S, v3.2S
    smaddl x22, w24, w26, x22
    smaddl x24, w24, w25, x20
    lsr x20, x16, #32
    smaddl x22, w23, w20, x22
    smaddl x24, w23, w26, x24
    ext v22.16B, v16.16B, v16.16B, #8
    smlal v24.2D, v16.2S, v2.2S
    smaddl x22, w11, w16, x22
    smlal2 v25.2D, v22.4S, v2.4S
    smaddl x23, w11, w20, x24
    lsr x24, x11, #32
    ext v23.16B, v16.16B, v16.16B, #8
    smlal2 v24.2D, v16.4S, v1.4S
    lsr x20, x14, #32
    smlal v25.2D, v23.2S, v2.2S
    ext v23.16B, v17.16B, v17.16B, #8
    smaddl x22, w24, w20, x22
    smaddl x24, w24, w16, x23
    smlal v24.2D, v17.2S, v1.2S
    smaddl x23, w9, w14, x22
    smlal2 v25.2D, v23.4S, v1.4S
    lsr x22, x9, #32
    smaddl x20, w9, w20, x24
    ext v23.16B, v17.16B, v17.16B, #8
    smlal2 v24.2D, v17.4S, v0.4S
    lsr x24, x12, #32
    smaddl x23, w22, w24, x23
    smlal v25.2D, v23.2S, v1.2S
    smaddl x20, w22, w14, x20
    umov x22, v24.d[0]
    add x24, x22, x4
    umov x4, v24.d[1]
    str x24, [x3, #1024]
    sub x24, x23, x22
    sub x24, x24, x4
    umov x22, v25.d[0]
    str x24, [x3, #1032]
    add x24, x22, x4
    umov x4, v25.d[1]
    str x24, [x3, #1040]
    sub x24, x20, x22
    sub x24, x24, x4
    str x24, [x3, #1048]
    lsr x21, x10, #32
    smull2 v24.2D, v10.4S, v8.4S
    lsr x28, x13, #32
    ldp w24, w19, [x3, #16]
    smull x27, w21, w28
    smull2 v25.2D, v20.4S, v8.4S
    lsr x25, x15, #32
    smlal v24.2D, v11.2S, v8.2S
    smaddl x26, w24, w13, x27
    smlal2 v24.2D, v11.4S, v7.4S
    smull x23, w24, w28
    smaddl x22, w19, w25, x26
    smlal v25.2D, v20.2S, v8.2S
    smaddl x23, w19, w13, x23
    ldp w24, w20, [x3, #24]
    smlal v24.2D, v12.2S, v7.2S
    smaddl x22, w24, w15, x22
    smlal2 v25.2D, v21.4S, v7.4S
    smaddl x24, w24, w25, x23
    lsr x25, x17, #32
    smaddl x22, w20, w25, x22
    smlal v25.2D, v21.2S, v7.2S
    ext v30.16B, v13.16B, v13.16B, #8
    smlal2 v24.2D, v12.4S, v6.4S
    smaddl x23, w20, w15, x24
    ldp w24, w20, [x3, #32]
    smlal v24.2D, v13.2S, v6.2S
    smlal2 v25.2D, v30.4S, v6.4S
    smaddl x22, w24, w17, x22
    smaddl x24, w24, w25, x23
    ext v28.16B, v13.16B, v13.16B, #8
    smlal2 v24.2D, v13.4S, v5.4S
    ldp w19, w25, [x3, #120]
    smaddl x22, w20, w25, x22
    smlal v25.2D, v28.2S, v6.2S
    ext v26.16B, v14.16B, v14.16B, #8
    smaddl x23, w20, w17, x24
    ldp w24, w20, [x3, #40]
    smlal v24.2D, v14.2S, v5.2S
    ext v31.16B, v14.16B, v14.16B, #8
    smlal2 v25.2D, v26.4S, v5.4S
    smlal2 v24.2D, v14.4S, v4.4S
    smaddl x22, w24, w19, x22
    smaddl x24, w24, w25, x23
    ldp w26, w25, [x3, #112]
    smaddl x22, w20, w25, x22
    smlal v25.2D, v31.2S, v5.2S
    smaddl x20, w20, w19, x24
    ldp w24, w23, [x3, #48]
    ext v29.16B, v15.16B, v15.16B, #8
    smlal v24.2D, v15.2S, v4.2S
    smaddl x22, w24, w26, x22
    ext v27.16B, v15.16B, v15.16B, #8
    smlal2 v24.2D, v15.4S, v3.4S
    smaddl x24, w24, w25, x20
    ldp w25, w20, [x3, #104]
    smaddl x24, w23, w26, x24
    ext v22.16B, v16.16B, v16.16B, #8
    smlal v24.2D, v16.2S, v3.2S
    smlal2 v25.2D, v29.4S, v4.4S
    smlal v25.2D, v27.2S, v4.2S
    smaddl x22, w23, w20, x22
    smaddl x22, w11, w25, x22
    smlal2 v25.2D, v22.4S, v3.4S
    smaddl x23, w11, w20, x24
    lsr x24, x11, #32
    ext v23.16B, v16.16B, v16.16B, #8
    smlal2 v24.2D, v16.4S, v2.4S
    lsr x20, x16, #32
    smaddl x22, w24, w20, x22
    smlal v24.2D, v17.2S, v2.2S
    smlal v25.2D, v23.2S, v3.2S
    smaddl x24, w24, w25, x23
    ext v23.16B, v17.16B, v17.16B, #8
    smlal2 v24.2D, v17.4S, v1.4S
    smaddl x23, w9, w16, x22
    lsr x22, x9, #32
    smlal2 v25.2D, v23.4S, v2.4S
    smaddl x20, w9, w20, x24
    ext v23.16B, v17.16B, v17.16B, #8
    lsr x24, x14, #32
    smaddl x23, w22, w24, x23
    smlal v25.2D, v23.2S, v2.2S
    smaddl x20, w22, w16, x20
    umov x22, v24.d[0]
    add x24, x22, x4
    umov x4, v24.d[1]
    str x24, [x3, #1056]
    sub x24, x23, x22
    umov x22, v25.d[0]
    sub x24, x24, x4
    str x24, [x3, #1064]
    add x24, x22, x4
    umov x4, v25.d[1]
    str x24, [x3, #1072]
    sub x24, x20, x22
    sub x21, x24, x4
    str x21, [x3, #1080]
    ldp w21, w28, [x3, #16]
    smull2 v24.2D, v11.4S, v8.4S
    lsr x21, x13, #32
    ldp w24, w19, [x3, #24]
    smull2 v25.2D, v21.4S, v8.4S
    lsr x25, x15, #32
    smull x27, w28, w21
    smlal v24.2D, v12.2S, v8.2S
    smlal2 v24.2D, v12.4S, v7.4S
    smull x23, w24, w21
    smaddl x26, w24, w13, x27
    smaddl x22, w19, w25, x26
    smlal v25.2D, v21.2S, v8.2S
    smaddl x23, w19, w13, x23
    ldp w24, w20, [x3, #32]
    ext v30.16B, v13.16B, v13.16B, #8
    smlal v24.2D, v13.2S, v7.2S
    smaddl x22, w24, w15, x22
    smaddl x24, w24, w25, x23
    smlal2 v24.2D, v13.4S, v6.4S
    lsr x25, x17, #32
    smlal2 v25.2D, v30.4S, v7.4S
    ext v30.16B, v13.16B, v13.16B, #8
    smaddl x23, w20, w15, x24
    smaddl x22, w20, w25, x22
    ldp w24, w20, [x3, #40]
    smlal v25.2D, v30.2S, v7.2S
    ext v26.16B, v14.16B, v14.16B, #8
    smlal v24.2D, v14.2S, v6.2S
    smaddl x22, w24, w17, x22
    smlal2 v25.2D, v26.4S, v6.4S
    smaddl x24, w24, w25, x23
    ext v31.16B, v14.16B, v14.16B, #8
    ldp w19, w25, [x3, #120]
    smlal2 v24.2D, v14.4S, v5.4S
    smlal v25.2D, v31.2S, v6.2S
    ext v29.16B, v15.16B, v15.16B, #8
    smlal v24.2D, v15.2S, v5.2S
    smaddl x22, w20, w25, x22
    smaddl x20, w20, w17, x24
    ldp w24, w23, [x3, #48]
    smaddl x22, w24, w19, x22
    smlal2 v25.2D, v29.4S, v5.4S
    smaddl x24, w24, w25, x20
    ext v27.16B, v15.16B, v15.16B, #8
    smlal2 v24.2D, v15.4S, v4.4S
    ldp w26, w20, [x3, #112]
    smaddl x24, w23, w19, x24
    ext v22.16B, v16.16B, v16.16B, #8
    smlal v24.2D, v16.2S, v4.2S
    smlal v25.2D, v27.2S, v5.2S
    ext v23.16B, v16.16B, v16.16B, #8
    smlal2 v25.2D, v22.4S, v4.4S
    smaddl x22, w23, w20, x22
    smaddl x22, w11, w26, x22
    smaddl x23, w11, w20, x24
    lsr x24, x11, #32
    smlal2 v24.2D, v16.4S, v3.4S
    ldp w25, w20, [x3, #104]
    smaddl x22, w24, w20, x22
    smlal v25.2D, v23.2S, v4.2S
    smaddl x24, w24, w26, x23
    ext v23.16B, v17.16B, v17.16B, #8
    smaddl x23, w9, w25, x22
    smlal v24.2D, v17.2S, v3.2S
    lsr x22, x9, #32
    smlal2 v25.2D, v23.4S, v3.4S
    smaddl x20, w9, w20, x24
    lsr x24, x16, #32
    ext v23.16B, v17.16B, v17.16B, #8
    smlal2 v24.2D, v17.4S, v2.4S
    smaddl x23, w22, w24, x23
    smlal v25.2D, v23.2S, v3.2S
    smaddl x20, w22, w25, x20
    umov x22, v24.d[0]
    add x24, x22, x4
    umov x4, v24.d[1]
    str x24, [x3, #1088]
    sub x24, x23, x22
    umov x22, v25.d[0]
    sub x24, x24, x4
    str x24, [x3, #1096]
    add x24, x22, x4
    umov x4, v25.d[1]
    str x24, [x3, #1104]
    sub x24, x20, x22
    sub x24, x24, x4
    str x24, [x3, #1112]
    ldp w21, w28, [x3, #24]
    smull2 v24.2D, v12.4S, v8.4S
    lsr x27, x13, #32
    ldp w23, w21, [x3, #32]
    ext v25.16B, v13.16B, v13.16B, #8
    smull2 v25.2D, v25.4S, v8.4S
    smull x19, w28, w27
    smlal v24.2D, v13.2S, v8.2S
    smull x27, w23, w27
    smaddl x25, w23, w13, x19
    ext v30.16B, v13.16B, v13.16B, #8
    smlal2 v24.2D, v13.4S, v7.4S
    lsr x26, x15, #32
    smaddl x20, w21, w26, x25
    smlal v25.2D, v30.2S, v8.2S
    ldp w28, w25, [x3, #40]
    ext v30.16B, v14.16B, v14.16B, #8
    smlal v24.2D, v14.2S, v7.2S
    smaddl x22, w21, w13, x27
    ext v26.16B, v14.16B, v14.16B, #8
    smlal2 v24.2D, v14.4S, v6.4S
    smlal2 v25.2D, v30.4S, v7.4S
    smaddl x24, w28, w15, x20
    smaddl x22, w28, w26, x22
    lsr x23, x17, #32
    smaddl x27, w25, w23, x24
    smlal v25.2D, v26.2S, v7.2S
    smaddl x25, w25, w15, x22
    ldp w28, w20, [x3, #48]
    ext v31.16B, v15.16B, v15.16B, #8
    smlal v24.2D, v15.2S, v6.2S
    smlal2 v24.2D, v15.4S, v5.4S
    ext v29.16B, v15.16B, v15.16B, #8
    smlal2 v25.2D, v31.4S, v6.4S
    smaddl x19, w28, w17, x27
    smaddl x24, w28, w23, x25
    ldp w22, w23, [x3, #120]
    smaddl x19, w20, w23, x19
    smlal v25.2D, v29.2S, v6.2S
    smaddl x21, w20, w17, x24
    ext v22.16B, v16.16B, v16.16B, #8
    smlal v24.2D, v16.2S, v5.2S
    smaddl x24, w11, w22, x19
    ldp w27, w28, [x3, #112]
    smaddl x23, w11, w23, x21
    lsr x25, x11, #32
    ext v27.16B, v16.16B, v16.16B, #8
    smlal2 v24.2D, v16.4S, v4.4S
    smlal2 v25.2D, v22.4S, v5.4S
    smaddl x19, w25, w28, x24
    smlal v25.2D, v27.2S, v5.2S
    smaddl x26, w25, w22, x23
    ext v30.16B, v17.16B, v17.16B, #8
    smlal v24.2D, v17.2S, v4.2S
    smaddl x23, w9, w27, x19
    ext v23.16B, v17.16B, v17.16B, #8
    ldp w19, w21, [x3, #104]
    smlal2 v25.2D, v30.4S, v4.4S
    smaddl x20, w9, w28, x26
    lsr x28, x9, #32
    smlal2 v24.2D, v17.4S, v3.4S
    smlal v25.2D, v23.2S, v4.2S
    smaddl x25, w28, w21, x23
    smaddl x19, w28, w27, x20
    umov x20, v24.d[0]
    add x23, x20, x4
    str x23, [x3, #1120]
    umov x4, v24.d[1]
    sub x20, x25, x20
    umov x28, v25.d[0]
    sub x20, x20, x4
    str x20, [x3, #1128]
    add x27, x28, x4
    umov x4, v25.d[1]
    sub x25, x19, x28
    str x27, [x3, #1136]
    sub x21, x25, x4
    str x21, [x3, #1144]
    ldp w21, w27, [x3, #32]
    smull2 v24.2D, v13.4S, v8.4S
    lsr x28, x13, #32
    ldp w21, w26, [x3, #40]
    ext v25.16B, v14.16B, v14.16B, #8
    smull2 v25.2D, v25.4S, v8.4S
    smull x27, w27, w28
    smlal v24.2D, v14.2S, v8.2S
    smaddl x23, w21, w13, x27
    smull x27, w21, w28
    ext v30.16B, v14.16B, v14.16B, #8
    smlal2 v24.2D, v14.4S, v7.4S
    lsr x25, x15, #32
    smaddl x24, w26, w13, x27
    smaddl x28, w26, w25, x23
    ldp w23, w21, [x3, #48]
    ext v28.16B, v15.16B, v15.16B, #8
    smlal v24.2D, v15.2S, v7.2S
    smlal v25.2D, v30.2S, v8.2S
    smaddl x26, w23, w15, x28
    smlal2 v25.2D, v28.4S, v7.4S
    smaddl x28, w23, w25, x24
    ext v26.16B, v15.16B, v15.16B, #8
    smlal2 v24.2D, v15.4S, v6.4S
    lsr x27, x17, #32
    smaddl x28, w21, w15, x28
    smaddl x25, w21, w27, x26
    smlal v24.2D, v16.2S, v6.2S
    smlal v25.2D, v26.2S, v7.2S
    ext v26.16B, v16.16B, v16.16B, #8
    smaddl x23, w11, w17, x25
    smlal2 v25.2D, v26.4S, v6.4S
    smaddl x19, w11, w27, x28
    lsr x22, x11, #32
    ext v28.16B, v16.16B, v16.16B, #8
    smlal2 v24.2D, v16.4S, v5.4S
    ldp w28, w27, [x3, #120]
    ext v27.16B, v17.16B, v17.16B, #8
    smlal v24.2D, v17.2S, v5.2S
    smlal v25.2D, v28.2S, v6.2S
    smaddl x20, w22, w27, x23
    smaddl x23, w22, w17, x19
    smaddl x22, w9, w28, x20
    smlal2 v25.2D, v27.4S, v5.4S
    smaddl x24, w9, w27, x23
    lsr x25, x9, #32
    ext v28.16B, v17.16B, v17.16B, #8
    smlal2 v24.2D, v17.4S, v4.4S
    ldp w21, w23, [x3, #112]
    smaddl x21, w25, w28, x24
    smlal v25.2D, v28.2S, v5.2S
    smaddl x26, w25, w23, x22
    umov x25, v24.d[0]
    add x22, x25, x4
    str x22, [x3, #1152]
    umov x4, v24.d[1]
    sub x28, x26, x25
    sub x26, x28, x4
    umov x28, v25.d[0]
    str x26, [x3, #1160]
    add x23, x28, x4
    umov x4, v25.d[1]
    str x23, [x3, #1168]
    sub x25, x21, x28
    sub x21, x25, x4
    str x21, [x3, #1176]
    ldp w21, w28, [x3, #40]
    smull2 v24.2D, v14.4S, v8.4S
    lsr x27, x13, #32
    ldp w24, w26, [x3, #48]
    ext v25.16B, v15.16B, v15.16B, #8
    smull x21, w28, w27
    smlal v24.2D, v15.2S, v8.2S
    smaddl x28, w24, w13, x21
    smull2 v25.2D, v25.4S, v8.4S
    smull x23, w24, w27
    ext v30.16B, v15.16B, v15.16B, #8
    smlal2 v24.2D, v15.4S, v7.4S
    lsr x20, x15, #32
    smaddl x25, w26, w20, x28
    smlal v25.2D, v30.2S, v8.2S
    smaddl x23, w26, w13, x23
    ext v30.16B, v16.16B, v16.16B, #8
    smlal v24.2D, v16.2S, v7.2S
    smaddl x24, w11, w15, x25
    smlal2 v25.2D, v30.4S, v7.4S
    lsr x21, x11, #32
    ext v30.16B, v16.16B, v16.16B, #8
    smlal2 v24.2D, v16.4S, v6.4S
    smaddl x19, w11, w20, x23
    lsr x23, x17, #32
    smaddl x28, w21, w23, x24
    smlal v25.2D, v30.2S, v7.2S
    smaddl x27, w21, w15, x19
    ext v30.16B, v17.16B, v17.16B, #8
    smlal v24.2D, v17.2S, v6.2S
    smaddl x20, w9, w17, x28
    smaddl x27, w9, w23, x27
    lsr x28, x9, #32
    ext v28.16B, v17.16B, v17.16B, #8
    smlal2 v25.2D, v30.4S, v6.4S
    smlal2 v24.2D, v17.4S, v5.4S
    ldp w23, w21, [x3, #120]
    smaddl x25, w28, w21, x20
    smlal v25.2D, v28.2S, v6.2S
    umov x20, v24.d[0]
    smaddl x28, w28, w17, x27
    add x19, x20, x4
    umov x4, v24.d[1]
    str x19, [x3, #1184]
    sub x20, x25, x20
    sub x23, x20, x4
    str x23, [x3, #1192]
    umov x24, v25.d[0]
    add x27, x24, x4
    umov x4, v25.d[1]
    sub x25, x28, x24
    str x27, [x3, #1200]
    sub x21, x25, x4
    str x21, [x3, #1208]
    ldp w21, w28, [x3, #48]
    smull2 v24.2D, v15.4S, v8.4S
    lsr x21, x13, #32
    ext v25.16B, v16.16B, v16.16B, #8
    smull x26, w28, w21
    smlal v24.2D, v16.2S, v8.2S
    smaddl x19, w11, w13, x26
    smull2 v25.2D, v25.4S, v8.4S
    smull x26, w11, w21
    lsr x25, x11, #32
    ext v30.16B, v16.16B, v16.16B, #8
    smlal2 v24.2D, v16.4S, v7.4S
    lsr x21, x15, #32
    smaddl x23, w25, w21, x19
    smlal v25.2D, v30.2S, v8.2S
    smaddl x27, w25, w13, x26
    ext v30.16B, v17.16B, v17.16B, #8
    smaddl x20, w9, w15, x23
    smlal v24.2D, v17.2S, v7.2S
    smlal2 v25.2D, v30.4S, v7.4S
    smaddl x23, w9, w21, x27
    lsr x27, x9, #32
    ext v31.16B, v17.16B, v17.16B, #8
    smlal2 v24.2D, v17.4S, v6.4S
    lsr x24, x17, #32
    smaddl x22, w27, w24, x20
    smlal v25.2D, v31.2S, v7.2S
    smaddl x26, w27, w15, x23
    umov x24, v24.d[0]
    add x23, x24, x4
    umov x4, v24.d[1]
    sub x28, x22, x24
    str x23, [x3, #1216]
    sub x25, x28, x4
    str x25, [x3, #1224]
    umov x24, v25.d[0]
    add x20, x24, x4
    umov x4, v25.d[1]
    sub x28, x26, x24
    str x20, [x3, #1232]
    sub x21, x28, x4
    str x21, [x3, #1240]
    lsr x21, x11, #32
    smull2 v24.2D, v16.4S, v8.4S
    lsr x27, x13, #32
    smull x28, w21, w27
    ext v30.16B, v17.16B, v17.16B, #8
    smlal v24.2D, v17.2S, v8.2S
    smaddl x19, w9, w13, x28
    smull2 v25.2D, v30.4S, v8.4S
    smull x21, w9, w27
    lsr x23, x9, #32
    ext v28.16B, v17.16B, v17.16B, #8
    smlal2 v24.2D, v17.4S, v7.4S
    lsr x28, x15, #32
    smaddl x26, w23, w28, x19
    smlal v25.2D, v28.2S, v8.2S
    smaddl x28, w23, w13, x21
    umov x19, v24.d[0]
    add x21, x19, x4
    str x21, [x3, #1248]
    umov x4, v24.d[1]
    sub x24, x26, x19
    umov x22, v25.d[0]
    sub x23, x24, x4
    str x23, [x3, #1256]
    add x26, x22, x4
    str x26, [x3, #1264]
    umov x4, v25.d[1]
    sub x19, x28, x22
    sub x21, x19, x4
    str x21, [x3, #1272]
    lsr x21, x9, #32
    smull2 v24.2D, v17.4S, v8.4S
    lsr x28, x13, #32
    smull x28, w21, w28
    umov x21, v24.d[0]
    add x26, x21, x4
    str x26, [x3, #1280]
    umov x4, v24.d[1]
    sub x19, x28, x21
    sub x19, x19, x4
    str x19, [x3, #1288]
    str x4, [x3, #1296]
    ldr x28, [x1, #128]
    ldr x26, [x1, #136]
    lsr x21, x28, #17
    extr x19, x26, x28, #46
    lsr x28, x26, #11
    ldr x20, [x1, #144]
    bfi x21, x19, #32, #32
    extr x23, x20, x26, #40
    bfi x28, x23, #32, #32
    fmov d24, x21
    ins v24.d[1], x28
    srshr v30.4S, v24.4S, #3
    str q30, [x3, #304]
    ldr x23, [x1, #144]
    ldr x26, [x1, #152]
    lsr x27, x23, #5
    extr x20, x26, x23, #34
    extr x28, x26, x23, #63
    lsr x21, x26, #28
    bfi x27, x20, #32, #32
    bfi x28, x21, #32, #32
    fmov d24, x27
    ins v24.d[1], x28
    srshr v24.4S, v24.4S, #3
    str q24, [x3, #320]
    ldr x21, [x1, #152]
    ldr x25, [x1, #160]
    extr x21, x25, x21, #57
    lsr x23, x25, #22
    ldr x19, [x1, #168]
    bfi x21, x23, #32, #32
    extr x28, x19, x25, #51
    lsr x19, x19, #16
    bfi x28, x19, #32, #32
    fmov d24, x21
    ins v24.d[1], x28
    srshr v30.4S, v24.4S, #3
    str q30, [x3, #336]
    ldr x27, [x1, #168]
    ldr x21, [x1, #176]
    extr x28, x21, x27, #45
    lsr x19, x21, #10
    ldr x20, [x1, #184]
    extr x21, x20, x21, #39
    lsr x23, x20, #4
    bfi x28, x19, #32, #32
    bfi x21, x23, #32, #32
    fmov d24, x28
    ins v24.d[1], x21
    srshr v30.4S, v24.4S, #3
    str q30, [x3, #352]
    ldr x28, [x1, #184]
    ldr x25, [x1, #192]
    extr x21, x25, x28, #33
    extr x26, x25, x28, #62
    lsr x28, x25, #27
    ldr x19, [x1, #200]
    bfi x21, x26, #32, #32
    extr x27, x19, x25, #56
    bfi x28, x27, #32, #32
    fmov d24, x21
    ins v24.d[1], x28
    srshr v30.4S, v24.4S, #3
    str q30, [x3, #368]
    ldr x19, [x1, #200]
    ldr x24, [x1, #208]
    lsr x21, x19, #21
    extr x26, x24, x19, #50
    lsr x28, x24, #15
    ldr x25, [x1, #216]
    bfi x21, x26, #32, #32
    extr x20, x25, x24, #44
    bfi x28, x20, #32, #32
    fmov d24, x21
    ins v24.d[1], x28
    srshr v25.4S, v24.4S, #3
    str q25, [x3, #384]
    ldr x26, [x1, #216]
    ldr x19, [x1, #224]
    lsr x21, x26, #9
    extr x23, x19, x26, #38
    lsr x28, x19, #3
    lsr x20, x19, #32
    bfi x21, x23, #32, #32
    bfi x28, x20, #32, #32
    fmov d24, x21
    ins v24.d[1], x28
    srshr v25.4S, v24.4S, #3
    str q25, [x3, #400]
    ldr x22, [x1, #224]
    ldr x26, [x1, #232]
    extr x21, x26, x22, #61
    lsr x25, x26, #26
    ldr x19, [x1, #240]
    extr x28, x19, x26, #55
    lsr x24, x19, #20
    bfi x21, x25, #32, #32
    bfi x28, x24, #32, #32
    fmov d24, x21
    ins v24.d[1], x28
    srshr v24.4S, v24.4S, #3
    str q24, [x3, #416]
    ldr x21, [x1, #240]
    ldr x27, [x1, #248]
    extr x21, x27, x21, #49
    lsr x26, x27, #14
    lsr x28, x27, #43
    mov x25, #0
    bfi x21, x26, #32, #32
    bfi x28, x25, #32, #32
    fmov d24, x21
    ins v24.d[1], x28
    srshr v25.4S, v24.4S, #3
    str q25, [x3, #432]
    ldr x28, [x2, #128]
    ldr x26, [x2, #136]
    lsr x21, x28, #17
    extr x19, x26, x28, #46
    lsr x28, x26, #11
    ldr x20, [x2, #144]
    bfi x21, x19, #32, #32
    extr x23, x20, x26, #40
    bfi x28, x23, #32, #32
    fmov d24, x21
    ins v24.d[1], x28
    srshr v30.4S, v24.4S, #3
    str q30, [x3, #592]
    ldr x23, [x2, #144]
    ldr x26, [x2, #152]
    lsr x27, x23, #5
    extr x20, x26, x23, #34
    extr x28, x26, x23, #63
    lsr x21, x26, #28
    bfi x27, x20, #32, #32
    bfi x28, x21, #32, #32
    fmov d24, x27
    ins v24.d[1], x28
    srshr v24.4S, v24.4S, #3
    str q24, [x3, #608]
    ldr x21, [x2, #152]
    ldr x25, [x2, #160]
    extr x21, x25, x21, #57
    lsr x23, x25, #22
    ldr x19, [x2, #168]
    bfi x21, x23, #32, #32
    extr x28, x19, x25, #51
    lsr x19, x19, #16
    bfi x28, x19, #32, #32
    fmov d24, x21
    ins v24.d[1], x28
    srshr v30.4S, v24.4S, #3
    str q30, [x3, #624]
    ldr x27, [x2, #168]
    ldr x21, [x2, #176]
    extr x28, x21, x27, #45
    lsr x19, x21, #10
    ldr x20, [x2, #184]
    extr x21, x20, x21, #39
    lsr x23, x20, #4
    bfi x28, x19, #32, #32
    bfi x21, x23, #32, #32
    fmov d24, x28
    ins v24.d[1], x21
    srshr v30.4S, v24.4S, #3
    str q30, [x3, #640]
    ldr x28, [x2, #184]
    ldr x25, [x2, #192]
    extr x21, x25, x28, #33
    extr x26, x25, x28, #62
    lsr x28, x25, #27
    ldr x19, [x2, #200]
    bfi x21, x26, #32, #32
    extr x27, x19, x25, #56
    bfi x28, x27, #32, #32
    fmov d24, x21
    ins v24.d[1], x28
    srshr v30.4S, v24.4S, #3
    str q30, [x3, #656]
    ldr x19, [x2, #200]
    ldr x24, [x2, #208]
    lsr x21, x19, #21
    extr x26, x24, x19, #50
    lsr x28, x24, #15
    ldr x25, [x2, #216]
    bfi x21, x26, #32, #32
    extr x20, x25, x24, #44
    bfi x28, x20, #32, #32
    fmov d24, x21
    ins v24.d[1], x28
    srshr v25.4S, v24.4S, #3
    str q25, [x3, #672]
    ldr x26, [x2, #216]
    ldr x19, [x2, #224]
    lsr x21, x26, #9
    extr x23, x19, x26, #38
    lsr x28, x19, #3
    lsr x20, x19, #32
    bfi x21, x23, #32, #32
    bfi x28, x20, #32, #32
    fmov d24, x21
    ins v24.d[1], x28
    srshr v25.4S, v24.4S, #3
    str q25, [x3, #688]
    ldr x22, [x2, #224]
    ldr x26, [x2, #232]
    extr x21, x26, x22, #61
    lsr x25, x26, #26
    ldr x19, [x2, #240]
    extr x28, x19, x26, #55
    lsr x24, x19, #20
    bfi x21, x25, #32, #32
    bfi x28, x24, #32, #32
    fmov d24, x21
    ins v24.d[1], x28
    srshr v24.4S, v24.4S, #3
    str q24, [x3, #704]
    ldr x28, [x2, #240]
    ldr x27, [x2, #248]
    extr x21, x27, x28, #49
    lsr x26, x27, #14
    lsr x28, x27, #43
    mov x19, #0
    bfi x21, x26, #32, #32
    bfi x28, x19, #32, #32
    fmov d24, x21
    ins v24.d[1], x28
    srshr v25.4S, v24.4S, #3
    str q25, [x3, #720]
    ldr q0, [x3, #592]
    ldr q1, [x3, #608]
    ldr q2, [x3, #624]
    ldr q3, [x3, #640]
    ldr q4, [x3, #656]
    ldr q5, [x3, #672]
    ldr q6, [x3, #688]
    ldr q7, [x3, #704]
    ldr q8, [x3, #720]
    ldr q9, [x3, #304]
    ldr q10, [x3, #320]
    addp v24.4s, v9.4s, v0.4s
    addp v25.4s, v10.4s, v1.4s
    umov x8, v24.d[0]
    umov x12, v24.d[1]
    umov x10, v25.d[0]
    umov x14, v25.d[1]
    ldr q11, [x3, #336]
    ldr q12, [x3, #352]
    addp v28.4s, v11.4s, v2.4s
    addp v26.4s, v12.4s, v3.4s
    umov x21, v28.d[0]
    umov x16, v28.d[1]
    str x21, [x3, #16]
    umov x21, v26.d[0]
    str x21, [x3, #24]
    umov x27, v26.d[1]
    ldr q13, [x3, #368]
    str x27, [x3, #104]
    addp v30.4s, v13.4s, v4.4s
    umov x19, v30.d[0]
    str x19, [x3, #32]
    umov x21, v30.d[1]
    str x21, [x3, #112]
    ldr q14, [x3, #384]
    ldr q15, [x3, #400]
    addp v29.4s, v14.4s, v5.4s
    umov x28, v29.d[0]
    str x28, [x3, #40]
    umov x28, v29.d[1]
    str x28, [x3, #120]
    addp v27.4s, v15.4s, v6.4s
    umov x27, v27.d[0]
    ldr q16, [x3, #416]
    umov x17, v27.d[1]
    str x27, [x3, #48]
    addp v22.4s, v16.4s, v7.4s
    umov x11, v22.d[0]
    umov x15, v22.d[1]
    ldr q17, [x3, #432]
    addp v24.4s, v17.4s, v8.4s
    umov x9, v24.d[0]
    ext v18.16B, v9.16B, v9.16B, #8
    umov x13, v24.d[1]
    ext v19.16B, v10.16B, v10.16B, #8
    ext v20.16B, v11.16B, v11.16B, #8
    ext v21.16B, v12.16B, v12.16B, #8
    mov x4, #0
    smull v25.2D, v9.2S, v0.2S
    smull x21, w8, w12
    smull2 v24.2D, v18.4S, v0.4S
    lsr x28, x12, #32
    smull x27, w8, w28
    lsr x19, x8, #32
    smlal v24.2D, v18.2S, v0.2S
    smaddl x19, w19, w12, x27
    umov x28, v25.d[0]
    add x23, x28, x4
    str x23, [x3, #1312]
    umov x4, v25.d[1]
    sub x21, x21, x28
    sub x23, x21, x4
    str x23, [x3, #1320]
    umov x25, v24.d[0]
    add x27, x25, x4
    str x27, [x3, #1328]
    umov x4, v24.d[1]
    sub x22, x19, x25
    sub x21, x22, x4
    str x21, [x3, #1336]
    smull v25.2D, v9.2S, v1.2S
    smull x21, w8, w14
    lsr x28, x14, #32
    smull2 v24.2D, v18.4S, v1.4S
    smull x27, w8, w28
    lsr x28, x8, #32
    smlal2 v25.2D, v9.4S, v0.4S
    lsr x26, x12, #32
    smaddl x21, w28, w26, x21
    smlal v24.2D, v18.2S, v1.2S
    smaddl x23, w28, w14, x27
    smlal v25.2D, v10.2S, v0.2S
    smaddl x28, w10, w12, x21
    smlal2 v24.2D, v19.4S, v0.4S
    smaddl x19, w10, w26, x23
    lsr x20, x10, #32
    smlal v24.2D, v19.2S, v0.2S
    smaddl x22, w20, w12, x19
    umov x27, v25.d[0]
    add x23, x27, x4
    str x23, [x3, #1344]
    umov x4, v25.d[1]
    sub x20, x28, x27
    umov x28, v24.d[0]
    sub x25, x20, x4
    str x25, [x3, #1352]
    add x21, x28, x4
    str x21, [x3, #1360]
    umov x4, v24.d[1]
    sub x19, x22, x28
    sub x27, x19, x4
    str x27, [x3, #1368]
    smull v25.2D, v9.2S, v2.2S
    smull x21, w8, w16
    lsr x28, x16, #32
    smull x28, w8, w28
    lsr x27, x8, #32
    smull2 v24.2D, v18.4S, v2.4S
    smlal2 v25.2D, v9.4S, v1.4S
    lsr x26, x14, #32
    smlal v24.2D, v18.2S, v2.2S
    smaddl x25, w27, w16, x28
    smaddl x19, w27, w26, x21
    smlal v25.2D, v10.2S, v1.2S
    smaddl x27, w10, w14, x19
    smlal2 v24.2D, v19.4S, v1.4S
    smaddl x21, w10, w26, x25
    lsr x26, x10, #32
    smlal2 v25.2D, v10.4S, v0.4S
    lsr x20, x12, #32
    smaddl x23, w26, w20, x27
    smlal v24.2D, v19.2S, v1.2S
    smaddl x22, w26, w14, x21
    ldp w28, w24, [x3, #16]
    smlal v25.2D, v11.2S, v0.2S
    smlal2 v24.2D, v20.4S, v0.4S
    smlal v24.2D, v20.2S, v0.2S
    smaddl x27, w28, w12, x23
    smaddl x28, w28, w20, x22
    smaddl x21, w24, w12, x28
    umov x28, v25.d[0]
    add x25, x28, x4
    umov x4, v25.d[1]
    sub x19, x27, x28
    str x25, [x3, #1376]
    sub x23, x19, x4
    str x23, [x3, #1384]
    umov x22, v24.d[0]
    add x25, x22, x4
    umov x4, v24.d[1]
    sub x20, x21, x22
    str x25, [x3, #1392]
    sub x21, x20, x4
    str x21, [x3, #1400]
    smull v25.2D, v9.2S, v3.2S
    ldp w21, w27, [x3, #104]
    smull2 v24.2D, v18.4S, v3.4S
    lsr x19, x8, #32
    smull x28, w8, w21
    smlal2 v25.2D, v9.4S, v2.4S
    smull x27, w8, w27
    lsr x26, x16, #32
    smaddl x28, w19, w26, x28
    smlal v24.2D, v18.2S, v3.2S
    smaddl x21, w19, w21, x27
    lsr x23, x10, #32
    smlal v25.2D, v10.2S, v2.2S
    smaddl x25, w10, w16, x28
    smlal2 v24.2D, v19.4S, v2.4S
    smaddl x20, w10, w26, x21
    smlal2 v25.2D, v10.4S, v1.4S
    lsr x26, x14, #32
    smaddl x27, w23, w26, x25
    smlal v24.2D, v19.2S, v2.2S
    ldp w28, w22, [x3, #16]
    smlal v25.2D, v11.2S, v1.2S
    smaddl x20, w23, w16, x20
    smlal2 v24.2D, v20.4S, v1.4S
    smaddl x21, w28, w14, x27
    smaddl x25, w28, w26, x20
    smlal2 v25.2D, v11.4S, v0.4S
    lsr x28, x12, #32
    ldp w19, w27, [x3, #24]
    smlal v24.2D, v20.2S, v1.2S
    smaddl x23, w22, w28, x21
    smlal v25.2D, v12.2S, v0.2S
    smaddl x22, w22, w14, x25
    smaddl x21, w19, w12, x23
    smlal2 v24.2D, v21.4S, v0.4S
    smaddl x19, w19, w28, x22
    smlal v24.2D, v21.2S, v0.2S
    umov x22, v25.d[0]
    smaddl x26, w27, w12, x19
    add x19, x22, x4
    umov x4, v25.d[1]
    str x19, [x3, #1408]
    sub x22, x21, x22
    sub x27, x22, x4
    str x27, [x3, #1416]
    umov x19, v24.d[0]
    add x24, x19, x4
    umov x4, v24.d[1]
    str x24, [x3, #1424]
    sub x22, x26, x19
    sub x19, x22, x4
    str x19, [x3, #1432]
    smull v25.2D, v9.2S, v4.2S
    ldp w21, w23, [x3, #112]
    smull2 v24.2D, v18.4S, v4.4S
    lsr x19, x8, #32
    ldp w24, w26, [x3, #104]
    smull x28, w8, w21
    smlal2 v25.2D, v9.4S, v3.4S
    smull x27, w8, w23
    smaddl x28, w19, w26, x28
    smlal v24.2D, v18.2S, v4.2S
    smaddl x19, w19, w21, x27
    smlal v25.2D, v10.2S, v3.2S
    smaddl x21, w10, w24, x28
    lsr x27, x16, #32
    smlal2 v24.2D, v19.4S, v3.4S
    smaddl x28, w10, w26, x19
    lsr x26, x10, #32
    smlal2 v25.2D, v10.4S, v2.4S
    smaddl x25, w26, w27, x21
    smlal v24.2D, v19.2S, v3.2S
    smaddl x23, w26, w24, x28
    ldp w28, w21, [x3, #16]
    smlal v25.2D, v11.2S, v2.2S
    smaddl x20, w28, w16, x25
    smlal2 v25.2D, v11.4S, v1.4S
    lsr x24, x14, #32
    smaddl x28, w28, w27, x23
    smlal2 v24.2D, v20.4S, v2.4S
    smaddl x27, w21, w24, x20
    smlal v24.2D, v20.2S, v2.2S
    smaddl x22, w21, w16, x28
    ldp w23, w20, [x3, #24]
    smlal v25.2D, v12.2S, v1.2S
    smaddl x28, w23, w14, x27
    smlal2 v24.2D, v21.4S, v1.4S
    lsr x25, x12, #32
    smaddl x21, w23, w24, x22
    smlal v24.2D, v21.2S, v1.2S
    smlal2 v25.2D, v12.4S, v0.4S
    smaddl x22, w20, w25, x28
    smaddl x21, w20, w14, x21
    ldp w28, w24, [x3, #32]
    ext v30.16B, v13.16B, v13.16B, #8
    smlal v25.2D, v13.2S, v0.2S
    smaddl x26, w28, w25, x21
    umov x25, v25.d[0]
    ext v28.16B, v13.16B, v13.16B, #8
    smaddl x19, w28, w12, x22
    smlal2 v24.2D, v30.4S, v0.4S
    smlal v24.2D, v28.2S, v0.2S
    smaddl x23, w24, w12, x26
    add x21, x25, x4
    str x21, [x3, #1440]
    umov x4, v25.d[1]
    sub x27, x19, x25
    umov x22, v24.d[0]
    sub x28, x27, x4
    str x28, [x3, #1448]
    add x28, x22, x4
    umov x4, v24.d[1]
    str x28, [x3, #1456]
    sub x28, x23, x22
    sub x22, x28, x4
    str x22, [x3, #1464]
    smull v25.2D, v9.2S, v5.2S
    ldp w21, w24, [x3, #120]
    smull2 v24.2D, v18.4S, v5.4S
    lsr x19, x8, #32
    smull x27, w8, w24
    smlal2 v25.2D, v9.4S, v4.4S
    ldp w24, w26, [x3, #112]
    smull x28, w8, w21
    smlal v24.2D, v18.2S, v5.2S
    smaddl x28, w19, w26, x28
    smaddl x27, w19, w21, x27
    smlal v25.2D, v10.2S, v4.2S
    smaddl x25, w10, w24, x28
    smlal2 v24.2D, v19.4S, v4.4S
    smaddl x19, w10, w26, x27
    lsr x23, x10, #32
    ldp w20, w28, [x3, #104]
    smlal2 v25.2D, v10.4S, v3.4S
    smaddl x22, w23, w24, x19
    smlal v24.2D, v19.2S, v4.2S
    smlal v25.2D, v11.2S, v3.2S
    smaddl x26, w23, w28, x25
    ldp w23, w24, [x3, #16]
    smaddl x26, w23, w20, x26
    smlal2 v24.2D, v20.4S, v3.4S
    smaddl x28, w23, w28, x22
    smlal2 v25.2D, v11.4S, v2.4S
    lsr x23, x16, #32
    smaddl x22, w24, w20, x28
    ldp w19, w28, [x3, #24]
    smaddl x27, w24, w23, x26
    smlal v24.2D, v20.2S, v3.2S
    smlal v25.2D, v12.2S, v2.2S
    smlal2 v24.2D, v21.4S, v2.4S
    smaddl x21, w19, w16, x27
    smaddl x25, w19, w23, x22
    smlal2 v25.2D, v12.4S, v1.4S
    lsr x23, x14, #32
    smaddl x26, w28, w23, x21
    smlal v24.2D, v21.2S, v2.2S
    smaddl x25, w28, w16, x25
    ldp w21, w20, [x3, #32]
    ext v30.16B, v13.16B, v13.16B, #8
    smlal v25.2D, v13.2S, v1.2S
    smlal2 v24.2D, v30.4S, v1.4S
    ext v30.16B, v13.16B, v13.16B, #8
    smlal2 v25.2D, v13.4S, v0.4S
    smaddl x19, w21, w14, x26
    smaddl x25, w21, w23, x25
    lsr x21, x12, #32
    smaddl x26, w20, w21, x19
    smlal v24.2D, v30.2S, v1.2S
    smaddl x20, w20, w14, x25
    ldp w25, w19, [x3, #40]
    ext v26.16B, v14.16B, v14.16B, #8
    smlal v25.2D, v14.2S, v0.2S
    ext v30.16B, v14.16B, v14.16B, #8
    smlal2 v24.2D, v26.4S, v0.4S
    smlal v24.2D, v30.2S, v0.2S
    smaddl x26, w25, w12, x26
    smaddl x22, w25, w21, x20
    smaddl x21, w19, w12, x22
    umov x19, v25.d[0]
    add x20, x19, x4
    str x20, [x3, #1472]
    umov x4, v25.d[1]
    sub x24, x26, x19
    umov x26, v24.d[0]
    sub x27, x24, x4
    str x27, [x3, #1480]
    add x20, x26, x4
    umov x4, v24.d[1]
    sub x24, x21, x26
    str x20, [x3, #1488]
    sub x24, x24, x4
    str x24, [x3, #1496]
    smull v25.2D, v9.2S, v6.2S
    smull x21, w8, w17
    lsr x28, x17, #32
    smull x27, w8, w28
    lsr x28, x8, #32
    smull2 v24.2D, v18.4S, v6.4S
    ldp w25, w19, [x3, #120]
    smaddl x26, w28, w17, x27
    smlal2 v25.2D, v9.4S, v5.4S
    smlal v25.2D, v10.2S, v5.2S
    smaddl x21, w28, w19, x21
    smlal v24.2D, v18.2S, v6.2S
    smaddl x28, w10, w25, x21
    smlal2 v24.2D, v19.4S, v5.4S
    smaddl x20, w10, w19, x26
    lsr x19, x10, #32
    smlal2 v25.2D, v10.4S, v4.4S
    ldp w23, w24, [x3, #112]
    smlal v24.2D, v19.2S, v5.2S
    smaddl x20, w19, w25, x20
    smlal2 v24.2D, v20.4S, v4.4S
    smlal v25.2D, v11.2S, v4.2S
    smaddl x26, w19, w24, x28
    ldp w19, w28, [x3, #16]
    smlal2 v25.2D, v11.4S, v3.4S
    smaddl x27, w19, w23, x26
    smaddl x26, w19, w24, x20
    ldp w24, w20, [x3, #104]
    smaddl x25, w28, w20, x27
    smlal v24.2D, v20.2S, v4.2S
    smaddl x28, w28, w23, x26
    ldp w23, w22, [x3, #24]
    smlal v25.2D, v12.2S, v3.2S
    smlal2 v24.2D, v21.4S, v3.4S
    smlal v24.2D, v21.2S, v3.2S
    smlal2 v25.2D, v12.4S, v2.4S
    smaddl x26, w23, w24, x25
    smaddl x20, w23, w20, x28
    lsr x28, x16, #32
    smaddl x19, w22, w28, x26
    ldp w26, w23, [x3, #32]
    smaddl x22, w22, w24, x20
    ext v30.16B, v13.16B, v13.16B, #8
    smlal v25.2D, v13.2S, v2.2S
    smaddl x21, w26, w16, x19
    smlal2 v24.2D, v30.4S, v2.4S
    smaddl x26, w26, w28, x22
    ext v30.16B, v13.16B, v13.16B, #8
    ldp w19, w22, [x3, #40]
    lsr x25, x14, #32
    smlal2 v25.2D, v13.4S, v1.4S
    smlal v24.2D, v30.2S, v2.2S
    ext v26.16B, v14.16B, v14.16B, #8
    smaddl x27, w23, w25, x21
    smaddl x21, w23, w16, x26
    smlal v25.2D, v14.2S, v1.2S
    smaddl x23, w19, w14, x27
    smlal2 v24.2D, v26.4S, v1.4S
    smaddl x28, w19, w25, x21
    ext v30.16B, v14.16B, v14.16B, #8
    smlal2 v25.2D, v14.4S, v0.4S
    lsr x25, x12, #32
    smaddl x20, w22, w14, x28
    smaddl x23, w22, w25, x23
    ldp w22, w24, [x3, #48]
    ext v29.16B, v15.16B, v15.16B, #8
    smlal v25.2D, v15.2S, v0.2S
    smlal v24.2D, v30.2S, v1.2S
    ext v30.16B, v15.16B, v15.16B, #8
    smlal2 v24.2D, v29.4S, v0.4S
    smaddl x19, w22, w12, x23
    smaddl x28, w22, w25, x20
    smlal v24.2D, v30.2S, v0.2S
    smaddl x28, w24, w12, x28
    umov x23, v25.d[0]
    add x20, x23, x4
    umov x4, v25.d[1]
    sub x25, x19, x23
    str x20, [x3, #1504]
    umov x22, v24.d[0]
    add x21, x22, x4
    sub x27, x28, x22
    sub x22, x25, x4
    umov x4, v24.d[1]
    str x21, [x3, #1520]
    str x22, [x3, #1512]
    sub x20, x27, x4
    str x20, [x3, #1528]
    smull v25.2D, v9.2S, v7.2S
    smull x21, w8, w15
    lsr x28, x15, #32
    smull x27, w8, w28
    lsr x28, x8, #32
    smull2 v24.2D, v18.4S, v7.4S
    lsr x19, x17, #32
    smaddl x26, w28, w19, x21
    smaddl x23, w28, w15, x27
    smlal2 v25.2D, v9.4S, v6.4S
    smaddl x25, w10, w17, x26
    smlal v25.2D, v10.2S, v6.2S
    smlal v24.2D, v18.2S, v7.2S
    smlal2 v24.2D, v19.4S, v6.4S
    smaddl x22, w10, w19, x23
    lsr x20, x10, #32
    smlal2 v25.2D, v10.4S, v5.4S
    ldp w27, w28, [x3, #120]
    smlal v24.2D, v19.2S, v6.2S
    smaddl x26, w20, w17, x22
    smlal v25.2D, v11.2S, v5.2S
    smlal2 v25.2D, v11.4S, v4.4S
    smlal2 v24.2D, v20.4S, v5.4S
    smaddl x21, w20, w28, x25
    ldp w23, w20, [x3, #16]
    smlal v24.2D, v20.2S, v5.2S
    smaddl x24, w23, w28, x26
    ldp w19, w26, [x3, #112]
    smaddl x22, w23, w27, x21
    smaddl x21, w20, w26, x22
    smaddl x24, w20, w27, x24
    ldp w25, w22, [x3, #24]
    smlal v25.2D, v12.2S, v4.2S
    smaddl x23, w25, w19, x21
    smlal2 v24.2D, v21.4S, v4.4S
    smaddl x25, w25, w26, x24
    ldp w20, w27, [x3, #104]
    smlal v24.2D, v21.2S, v4.2S
    smaddl x21, w22, w19, x25
    ldp w26, w25, [x3, #32]
    ext v30.16B, v13.16B, v13.16B, #8
    smlal2 v25.2D, v12.4S, v3.4S
    smlal v25.2D, v13.2S, v3.2S
    smaddl x23, w22, w27, x23
    smlal2 v24.2D, v30.4S, v3.4S
    smaddl x22, w26, w20, x23
    smaddl x27, w26, w27, x21
    ext v30.16B, v13.16B, v13.16B, #8
    smlal2 v25.2D, v13.4S, v2.4S
    lsr x28, x16, #32
    smaddl x19, w25, w28, x22
    smlal v24.2D, v30.2S, v3.2S
    smaddl x23, w25, w20, x27
    ldp w22, w27, [x3, #40]
    ext v30.16B, v14.16B, v14.16B, #8
    smlal v25.2D, v14.2S, v2.2S
    ext v28.16B, v14.16B, v14.16B, #8
    smlal2 v24.2D, v30.4S, v2.4S
    lsr x26, x14, #32
    smlal v24.2D, v28.2S, v2.2S
    smaddl x19, w22, w16, x19
    smlal2 v25.2D, v14.4S, v1.4S
    smaddl x20, w27, w26, x19
    smaddl x28, w22, w28, x23
    smaddl x21, w27, w16, x28
    ldp w22, w27, [x3, #48]
    ext v26.16B, v15.16B, v15.16B, #8
    smlal v25.2D, v15.2S, v1.2S
    smaddl x23, w22, w14, x20
    smlal2 v24.2D, v26.4S, v1.4S
    ext v28.16B, v15.16B, v15.16B, #8
    smlal2 v25.2D, v15.4S, v0.4S
    lsr x24, x12, #32
    smaddl x19, w22, w26, x21
    smlal v24.2D, v28.2S, v1.2S
    ext v28.16B, v16.16B, v16.16B, #8
    smaddl x26, w27, w24, x23
    smaddl x19, w27, w14, x19
    smlal v25.2D, v16.2S, v0.2S
    smaddl x25, w11, w12, x26
    smlal2 v24.2D, v28.4S, v0.4S
    smaddl x28, w11, w24, x19
    lsr x19, x11, #32
    ext v30.16B, v16.16B, v16.16B, #8
    smlal v24.2D, v30.2S, v0.2S
    smaddl x21, w19, w12, x28
    umov x22, v25.d[0]
    umov x26, v24.d[0]
    add x24, x22, x4
    umov x4, v25.d[1]
    sub x23, x25, x22
    str x24, [x3, #1536]
    sub x24, x23, x4
    str x24, [x3, #1544]
    add x24, x26, x4
    umov x4, v24.d[1]
    str x24, [x3, #1552]
    sub x24, x21, x26
    sub x24, x24, x4
    str x24, [x3, #1560]
    smull v25.2D, v9.2S, v8.2S
    smull x21, w8, w13
    lsr x28, x13, #32
    smull x28, w8, w28
    lsr x27, x8, #32
    smull2 v24.2D, v18.4S, v8.4S
    lsr x19, x15, #32
    smaddl x26, w27, w19, x21
    smaddl x28, w27, w13, x28
    smlal2 v25.2D, v9.4S, v7.4S
    smaddl x27, w10, w15, x26
    smlal v25.2D, v10.2S, v7.2S
    smaddl x28, w10, w19, x28
    smlal v24.2D, v18.2S, v8.2S
    smlal2 v24.2D, v19.4S, v7.4S
    lsr x26, x10, #32
    smlal2 v25.2D, v10.4S, v6.4S
    lsr x21, x17, #32
    smaddl x22, w26, w21, x27
    smlal v24.2D, v19.2S, v7.2S
    smaddl x26, w26, w15, x28
    ldp w19, w27, [x3, #16]
    smlal2 v24.2D, v20.4S, v6.4S
    smlal v24.2D, v20.2S, v6.2S
    smlal v25.2D, v11.2S, v6.2S
    smaddl x26, w19, w21, x26
    smlal2 v25.2D, v11.4S, v5.4S
    ldp w21, w20, [x3, #120]
    smaddl x28, w19, w17, x22
    smlal v25.2D, v12.2S, v5.2S
    smaddl x26, w27, w17, x26
    smaddl x28, w27, w20, x28
    ldp w27, w22, [x3, #24]
    smaddl x19, w27, w21, x28
    smlal2 v24.2D, v21.4S, v5.4S
    smaddl x28, w27, w20, x26
    smlal2 v25.2D, v12.4S, v4.4S
    ldp w20, w26, [x3, #112]
    smlal v24.2D, v21.2S, v5.2S
    smaddl x21, w22, w21, x28
    ldp w28, w27, [x3, #32]
    ext v30.16B, v13.16B, v13.16B, #8
    smlal v25.2D, v13.2S, v4.2S
    smaddl x25, w22, w26, x19
    smlal2 v25.2D, v13.4S, v3.4S
    ldp w19, w23, [x3, #104]
    smlal2 v24.2D, v30.4S, v4.4S
    ext v30.16B, v13.16B, v13.16B, #8
    smaddl x25, w28, w20, x25
    smaddl x21, w28, w26, x21
    smlal v24.2D, v30.2S, v4.2S
    smaddl x26, w27, w23, x25
    smaddl x25, w27, w20, x21
    ldp w24, w21, [x3, #40]
    ext v30.16B, v14.16B, v14.16B, #8
    smlal v25.2D, v14.2S, v3.2S
    smaddl x26, w24, w19, x26
    smlal2 v24.2D, v30.4S, v3.4S
    smaddl x25, w24, w23, x25
    ext v30.16B, v14.16B, v14.16B, #8
    lsr x24, x16, #32
    smlal2 v25.2D, v14.4S, v2.4S
    smaddl x20, w21, w19, x25
    ldp w23, w25, [x3, #48]
    smlal v24.2D, v30.2S, v3.2S
    ext v28.16B, v15.16B, v15.16B, #8
    smaddl x26, w21, w24, x26
    smlal v25.2D, v15.2S, v2.2S
    ext v31.16B, v15.16B, v15.16B, #8
    smlal2 v24.2D, v28.4S, v2.4S
    smaddl x21, w23, w16, x26
    smaddl x20, w23, w24, x20
    smlal2 v25.2D, v15.4S, v1.4S
    lsr x26, x14, #32
    smaddl x28, w25, w26, x21
    smlal v24.2D, v31.2S, v2.2S
    smaddl x27, w25, w16, x20
    ext v26.16B, v16.16B, v16.16B, #8
    smlal v25.2D, v16.2S, v1.2S
    smlal2 v25.2D, v16.4S, v0.4S
    smaddl x23, w11, w26, x27
    lsr x27, x11, #32
    ext v27.16B, v16.16B, v16.16B, #8
    smlal2 v24.2D, v26.4S, v1.4S
    lsr x21, x12, #32
    smaddl x19, w11, w14, x28
    smlal v24.2D, v27.2S, v1.2S
    ext v28.16B, v17.16B, v17.16B, #8
    smaddl x26, w27, w21, x19
    smaddl x19, w27, w14, x23
    smlal v25.2D, v17.2S, v0.2S
    smaddl x24, w9, w12, x26
    smlal2 v24.2D, v28.4S, v0.4S
    smaddl x20, w9, w21, x19
    lsr x25, x9, #32
    ext v23.16B, v17.16B, v17.16B, #8
    smaddl x26, w25, w12, x20
    umov x27, v25.d[0]
    smlal v24.2D, v23.2S, v0.2S
    add x22, x27, x4
    umov x4, v25.d[1]
    sub x27, x24, x27
    str x22, [x3, #1568]
    sub x25, x27, x4
    str x25, [x3, #1576]
    umov x27, v24.d[0]
    add x22, x27, x4
    umov x4, v24.d[1]
    str x22, [x3, #1584]
    sub x21, x26, x27
    sub x19, x21, x4
    str x19, [x3, #1592]
    lsr x21, x8, #32
    smull2 v24.2D, v9.4S, v8.4S
    lsr x28, x13, #32
    smull x21, w21, w28
    smull2 v25.2D, v19.4S, v8.4S
    lsr x25, x10, #32
    smull x26, w10, w28
    smaddl x19, w10, w13, x21
    lsr x21, x15, #32
    smlal v24.2D, v10.2S, v8.2S
    smaddl x19, w25, w21, x19
    smlal2 v24.2D, v10.4S, v7.4S
    smaddl x28, w25, w13, x26
    smlal v25.2D, v19.2S, v8.2S
    ldp w23, w27, [x3, #16]
    smlal v24.2D, v11.2S, v7.2S
    smaddl x26, w23, w15, x19
    smlal2 v25.2D, v20.4S, v7.4S
    smaddl x21, w23, w21, x28
    smlal2 v24.2D, v11.4S, v6.4S
    lsr x20, x17, #32
    smaddl x22, w27, w20, x26
    smlal v24.2D, v12.2S, v6.2S
    smaddl x21, w27, w15, x21
    ldp w27, w24, [x3, #24]
    smlal2 v24.2D, v12.4S, v5.4S
    smlal v25.2D, v20.2S, v7.2S
    smlal2 v25.2D, v21.4S, v6.4S
    smlal v25.2D, v21.2S, v6.2S
    smaddl x28, w27, w17, x22
    smaddl x21, w27, w20, x21
    ldp w27, w23, [x3, #120]
    smaddl x22, w24, w23, x28
    smaddl x26, w24, w17, x21
    ldp w21, w28, [x3, #32]
    ext v30.16B, v13.16B, v13.16B, #8
    smlal v24.2D, v13.2S, v5.2S
    smaddl x24, w21, w27, x22
    smlal2 v25.2D, v30.4S, v5.4S
    ext v30.16B, v13.16B, v13.16B, #8
    smlal2 v24.2D, v13.4S, v4.4S
    smaddl x21, w21, w23, x26
    ldp w23, w22, [x3, #112]
    smlal v25.2D, v30.2S, v5.2S
    ext v26.16B, v14.16B, v14.16B, #8
    smlal v24.2D, v14.2S, v4.2S
    smlal2 v25.2D, v26.4S, v4.4S
    smaddl x25, w28, w22, x24
    smaddl x28, w28, w27, x21
    ldp w27, w24, [x3, #40]
    smaddl x26, w27, w23, x25
    smaddl x27, w27, w22, x28
    ext v28.16B, v14.16B, v14.16B, #8
    smlal2 v24.2D, v14.4S, v3.4S
    ldp w21, w20, [x3, #104]
    smaddl x28, w24, w20, x26
    smlal v25.2D, v28.2S, v4.2S
    ldp w22, w19, [x3, #48]
    ext v30.16B, v15.16B, v15.16B, #8
    smlal v24.2D, v15.2S, v3.2S
    smaddl x27, w24, w23, x27
    ext v28.16B, v15.16B, v15.16B, #8
    smlal2 v24.2D, v15.4S, v2.4S
    smlal2 v25.2D, v30.4S, v3.4S
    smaddl x25, w22, w21, x28
    smlal v25.2D, v28.2S, v3.2S
    smaddl x24, w22, w20, x27
    lsr x22, x16, #32
    smaddl x27, w19, w22, x25
    smaddl x24, w19, w21, x24
    ext v30.16B, v16.16B, v16.16B, #8
    smlal v24.2D, v16.2S, v2.2S
    smaddl x26, w11, w16, x27
    smlal2 v25.2D, v30.4S, v2.4S
    smaddl x24, w11, w22, x24
    lsr x22, x11, #32
    ext v27.16B, v16.16B, v16.16B, #8
    smlal2 v24.2D, v16.4S, v1.4S
    lsr x27, x14, #32
    smaddl x28, w22, w16, x24
    smlal v25.2D, v27.2S, v2.2S
    ext v26.16B, v17.16B, v17.16B, #8
    smaddl x19, w22, w27, x26
    smlal v24.2D, v17.2S, v1.2S
    smaddl x24, w9, w27, x28
    lsr x20, x9, #32
    smaddl x26, w9, w14, x19
    smlal2 v25.2D, v26.4S, v1.4S
    ext v28.16B, v17.16B, v17.16B, #8
    smlal2 v24.2D, v17.4S, v0.4S
    lsr x27, x12, #32
    smaddl x28, w20, w27, x26
    smlal v25.2D, v28.2S, v1.2S
    smaddl x21, w20, w14, x24
    umov x25, v24.d[0]
    add x22, x25, x4
    umov x4, v24.d[1]
    sub x24, x28, x25
    str x22, [x3, #1600]
    sub x25, x24, x4
    umov x20, v25.d[0]
    str x25, [x3, #1608]
    add x24, x20, x4
    umov x4, v25.d[1]
    str x24, [x3, #1616]
    sub x26, x21, x20
    sub x26, x26, x4
    str x26, [x3, #1624]
    lsr x21, x10, #32
    smull2 v24.2D, v10.4S, v8.4S
    lsr x28, x13, #32
    ldp w24, w19, [x3, #16]
    smull x27, w21, w28
    smull2 v25.2D, v20.4S, v8.4S
    lsr x25, x15, #32
    smlal v24.2D, v11.2S, v8.2S
    smaddl x26, w24, w13, x27
    smlal2 v24.2D, v11.4S, v7.4S
    smull x23, w24, w28
    smaddl x22, w19, w25, x26
    smlal v25.2D, v20.2S, v8.2S
    smaddl x23, w19, w13, x23
    ldp w24, w20, [x3, #24]
    smlal v24.2D, v12.2S, v7.2S
    smaddl x22, w24, w15, x22
    smlal2 v25.2D, v21.4S, v7.4S
    smaddl x24, w24, w25, x23
    lsr x25, x17, #32
    smaddl x22, w20, w25, x22
    smlal v25.2D, v21.2S, v7.2S
    ext v30.16B, v13.16B, v13.16B, #8
    smlal2 v24.2D, v12.4S, v6.4S
    smaddl x23, w20, w15, x24
    ldp w24, w20, [x3, #32]
    smlal v24.2D, v13.2S, v6.2S
    smlal2 v25.2D, v30.4S, v6.4S
    smaddl x22, w24, w17, x22
    smaddl x24, w24, w25, x23
    ext v28.16B, v13.16B, v13.16B, #8
    smlal2 v24.2D, v13.4S, v5.4S
    ldp w19, w25, [x3, #120]
    smaddl x22, w20, w25, x22
    smlal v25.2D, v28.2S, v6.2S
    ext v26.16B, v14.16B, v14.16B, #8
    smaddl x23, w20, w17, x24
    ldp w24, w20, [x3, #40]
    smlal v24.2D, v14.2S, v5.2S
    ext v31.16B, v14.16B, v14.16B, #8
    smlal2 v25.2D, v26.4S, v5.4S
    smlal2 v24.2D, v14.4S, v4.4S
    smaddl x22, w24, w19, x22
    smaddl x24, w24, w25, x23
    ldp w26, w25, [x3, #112]
    smaddl x22, w20, w25, x22
    smlal v25.2D, v31.2S, v5.2S
    smaddl x20, w20, w19, x24
    ldp w24, w23, [x3, #48]
    ext v29.16B, v15.16B, v15.16B, #8
    smlal v24.2D, v15.2S, v4.2S
    smaddl x22, w24, w26, x22
    ext v27.16B, v15.16B, v15.16B, #8
    smlal2 v24.2D, v15.4S, v3.4S
    smaddl x24, w24, w25, x20
    ldp w25, w20, [x3, #104]
    smaddl x24, w23, w26, x24
    ext v22.16B, v16.16B, v16.16B, #8
    smlal v24.2D, v16.2S, v3.2S
    smlal2 v25.2D, v29.4S, v4.4S
    smlal v25.2D, v27.2S, v4.2S
    smaddl x22, w23, w20, x22
    smaddl x22, w11, w25, x22
    smlal2 v25.2D, v22.4S, v3.4S
    smaddl x23, w11, w20, x24
    lsr x24, x11, #32
    ext v23.16B, v16.16B, v16.16B, #8
    smlal2 v24.2D, v16.4S, v2.4S
    lsr x20, x16, #32
    smaddl x22, w24, w20, x22
    smlal v25.2D, v23.2S, v3.2S
    ext v23.16B, v17.16B, v17.16B, #8
    smaddl x24, w24, w25, x23
    smlal v24.2D, v17.2S, v2.2S
    smaddl x23, w9, w16, x22
    smlal2 v25.2D, v23.4S, v2.4S
    lsr x22, x9, #32
    ext v23.16B, v17.16B, v17.16B, #8
    smaddl x20, w9, w20, x24
    smlal2 v24.2D, v17.4S, v1.4S
    lsr x24, x14, #32
    smaddl x23, w22, w24, x23
    smlal v25.2D, v23.2S, v2.2S
    smaddl x20, w22, w16, x20
    umov x22, v24.d[0]
    add x24, x22, x4
    umov x4, v24.d[1]
    str x24, [x3, #1632]
    sub x24, x23, x22
    umov x22, v25.d[0]
    sub x24, x24, x4
    str x24, [x3, #1640]
    add x24, x22, x4
    umov x4, v25.d[1]
    str x24, [x3, #1648]
    sub x24, x20, x22
    sub x21, x24, x4
    str x21, [x3, #1656]
    ldp w21, w28, [x3, #16]
    smull2 v24.2D, v11.4S, v8.4S
    lsr x27, x13, #32
    ldp w19, w26, [x3, #24]
    smull2 v25.2D, v21.4S, v8.4S
    smull x28, w28, w27
    smlal v24.2D, v12.2S, v8.2S
    smlal2 v24.2D, v12.4S, v7.4S
    smull x23, w19, w27
    lsr x27, x15, #32
    smaddl x21, w19, w13, x28
    smaddl x28, w26, w27, x21
    smlal v25.2D, v21.2S, v8.2S
    smaddl x25, w26, w13, x23
    ldp w22, w23, [x3, #32]
    ext v30.16B, v13.16B, v13.16B, #8
    smlal v24.2D, v13.2S, v7.2S
    smaddl x28, w22, w15, x28
    smaddl x27, w22, w27, x25
    smlal2 v24.2D, v13.4S, v6.4S
    lsr x22, x17, #32
    smlal2 v25.2D, v30.4S, v7.4S
    ext v30.16B, v13.16B, v13.16B, #8
    smaddl x24, w23, w15, x27
    ldp w25, w20, [x3, #40]
    smaddl x26, w23, w22, x28
    smlal v25.2D, v30.2S, v7.2S
    ext v30.16B, v14.16B, v14.16B, #8
    smlal v24.2D, v14.2S, v6.2S
    smaddl x27, w25, w17, x26
    smlal2 v25.2D, v30.4S, v6.4S
    smaddl x25, w25, w22, x24
    ext v31.16B, v14.16B, v14.16B, #8
    ldp w26, w28, [x3, #120]
    smlal2 v24.2D, v14.4S, v5.4S
    ldp w23, w24, [x3, #48]
    smaddl x25, w20, w17, x25
    smlal v25.2D, v31.2S, v6.2S
    ext v28.16B, v15.16B, v15.16B, #8
    smlal v24.2D, v15.2S, v5.2S
    smaddl x22, w20, w28, x27
    smaddl x19, w23, w26, x22
    smlal2 v25.2D, v28.4S, v5.4S
    smaddl x27, w23, w28, x25
    ext v28.16B, v15.16B, v15.16B, #8
    smlal2 v24.2D, v15.4S, v4.4S
    ldp w20, w21, [x3, #112]
    smaddl x27, w24, w26, x27
    ext v22.16B, v16.16B, v16.16B, #8
    smlal v24.2D, v16.2S, v4.2S
    smlal v25.2D, v28.2S, v5.2S
    ext v29.16B, v16.16B, v16.16B, #8
    smlal2 v25.2D, v22.4S, v4.4S
    smaddl x28, w24, w21, x19
    lsr x19, x11, #32
    smaddl x26, w11, w20, x28
    smaddl x24, w11, w21, x27
    smlal2 v24.2D, v16.4S, v3.4S
    ldp w28, w21, [x3, #104]
    smaddl x23, w19, w21, x26
    smlal v25.2D, v29.2S, v4.2S
    smaddl x19, w19, w20, x24
    ext v29.16B, v17.16B, v17.16B, #8
    smaddl x22, w9, w28, x23
    smlal v24.2D, v17.2S, v3.2S
    ext v22.16B, v17.16B, v17.16B, #8
    lsr x26, x9, #32
    smlal2 v25.2D, v29.4S, v3.4S
    smaddl x24, w9, w21, x19
    lsr x27, x16, #32
    smlal2 v24.2D, v17.4S, v2.4S
    smaddl x21, w26, w27, x22
    smlal v25.2D, v22.2S, v3.2S
    smaddl x22, w26, w28, x24
    umov x24, v24.d[0]
    add x23, x24, x4
    umov x4, v24.d[1]
    sub x25, x21, x24
    str x23, [x3, #1664]
    umov x19, v25.d[0]
    sub x25, x25, x4
    str x25, [x3, #1672]
    add x26, x19, x4
    umov x4, v25.d[1]
    str x26, [x3, #1680]
    sub x26, x22, x19
    sub x28, x26, x4
    str x28, [x3, #1688]
    ldp w21, w28, [x3, #24]
    smull2 v24.2D, v12.4S, v8.4S
    lsr x27, x13, #32
    ldp w23, w21, [x3, #32]
    ext v25.16B, v13.16B, v13.16B, #8
    smull2 v25.2D, v25.4S, v8.4S
    smull x19, w28, w27
    smlal v24.2D, v13.2S, v8.2S
    smull x27, w23, w27
    smaddl x25, w23, w13, x19
    ext v30.16B, v13.16B, v13.16B, #8
    smlal2 v24.2D, v13.4S, v7.4S
    lsr x26, x15, #32
    smaddl x20, w21, w26, x25
    smlal v25.2D, v30.2S, v8.2S
    ldp w28, w25, [x3, #40]
    ext v30.16B, v14.16B, v14.16B, #8
    smlal v24.2D, v14.2S, v7.2S
    smaddl x22, w21, w13, x27
    ext v26.16B, v14.16B, v14.16B, #8
    smlal2 v24.2D, v14.4S, v6.4S
    smlal2 v25.2D, v30.4S, v7.4S
    smaddl x24, w28, w15, x20
    smaddl x22, w28, w26, x22
    lsr x23, x17, #32
    smaddl x27, w25, w23, x24
    smlal v25.2D, v26.2S, v7.2S
    smaddl x25, w25, w15, x22
    ldp w28, w20, [x3, #48]
    ext v31.16B, v15.16B, v15.16B, #8
    smlal v24.2D, v15.2S, v6.2S
    smlal2 v24.2D, v15.4S, v5.4S
    ext v29.16B, v15.16B, v15.16B, #8
    smlal2 v25.2D, v31.4S, v6.4S
    smaddl x19, w28, w17, x27
    smaddl x24, w28, w23, x25
    ldp w22, w23, [x3, #120]
    smaddl x19, w20, w23, x19
    smlal v25.2D, v29.2S, v6.2S
    smaddl x21, w20, w17, x24
    ext v22.16B, v16.16B, v16.16B, #8
    smlal v24.2D, v16.2S, v5.2S
    smaddl x24, w11, w22, x19
    ldp w27, w28, [x3, #112]
    smaddl x23, w11, w23, x21
    lsr x25, x11, #32
    ext v27.16B, v16.16B, v16.16B, #8
    smlal2 v24.2D, v16.4S, v4.4S
    smlal2 v25.2D, v22.4S, v5.4S
    smaddl x19, w25, w28, x24
    smlal v25.2D, v27.2S, v5.2S
    smaddl x26, w25, w22, x23
    ext v30.16B, v17.16B, v17.16B, #8
    smlal v24.2D, v17.2S, v4.2S
    smaddl x23, w9, w27, x19
    ext v23.16B, v17.16B, v17.16B, #8
    ldp w19, w21, [x3, #104]
    smlal2 v25.2D, v30.4S, v4.4S
    smaddl x20, w9, w28, x26
    lsr x28, x9, #32
    smlal2 v24.2D, v17.4S, v3.4S
    smlal v25.2D, v23.2S, v4.2S
    smaddl x25, w28, w21, x23
    smaddl x19, w28, w27, x20
    umov x20, v24.d[0]
    add x23, x20, x4
    str x23, [x3, #1696]
    umov x4, v24.d[1]
    sub x20, x25, x20
    umov x28, v25.d[0]
    sub x20, x20, x4
    str x20, [x3, #1704]
    add x27, x28, x4
    umov x4, v25.d[1]
    sub x25, x19, x28
    str x27, [x3, #1712]
    sub x21, x25, x4
    str x21, [x3, #1720]
    ldp w21, w27, [x3, #32]
    smull2 v24.2D, v13.4S, v8.4S
    lsr x28, x13, #32
    ldp w21, w26, [x3, #40]
    ext v25.16B, v14.16B, v14.16B, #8
    smull2 v25.2D, v25.4S, v8.4S
    smull x27, w27, w28
    smlal v24.2D, v14.2S, v8.2S
    smaddl x23, w21, w13, x27
    smull x27, w21, w28
    ext v30.16B, v14.16B, v14.16B, #8
    smlal2 v24.2D, v14.4S, v7.4S
    lsr x25, x15, #32
    smaddl x24, w26, w13, x27
    smaddl x28, w26, w25, x23
    ldp w23, w21, [x3, #48]
    ext v28.16B, v15.16B, v15.16B, #8
    smlal v24.2D, v15.2S, v7.2S
    smlal v25.2D, v30.2S, v8.2S
    smaddl x26, w23, w15, x28
    smlal2 v25.2D, v28.4S, v7.4S
    smaddl x28, w23, w25, x24
    ext v26.16B, v15.16B, v15.16B, #8
    smlal2 v24.2D, v15.4S, v6.4S
    lsr x27, x17, #32
    smaddl x28, w21, w15, x28
    smaddl x25, w21, w27, x26
    smlal v24.2D, v16.2S, v6.2S
    smlal v25.2D, v26.2S, v7.2S
    ext v26.16B, v16.16B, v16.16B, #8
    smaddl x23, w11, w17, x25
    smlal2 v25.2D, v26.4S, v6.4S
    smaddl x19, w11, w27, x28
    lsr x22, x11, #32
    ext v28.16B, v16.16B, v16.16B, #8
    smlal2 v24.2D, v16.4S, v5.4S
    ldp w28, w27, [x3, #120]
    ext v27.16B, v17.16B, v17.16B, #8
    smlal v24.2D, v17.2S, v5.2S
    smlal v25.2D, v28.2S, v6.2S
    smaddl x20, w22, w27, x23
    smaddl x23, w22, w17, x19
    smaddl x22, w9, w28, x20
    smlal2 v25.2D, v27.4S, v5.4S
    smaddl x24, w9, w27, x23
    lsr x25, x9, #32
    ext v28.16B, v17.16B, v17.16B, #8
    smlal2 v24.2D, v17.4S, v4.4S
    ldp w21, w23, [x3, #112]
    smaddl x21, w25, w28, x24
    smlal v25.2D, v28.2S, v5.2S
    smaddl x26, w25, w23, x22
    umov x25, v24.d[0]
    add x22, x25, x4
    str x22, [x3, #1728]
    umov x4, v24.d[1]
    sub x28, x26, x25
    sub x26, x28, x4
    umov x28, v25.d[0]
    str x26, [x3, #1736]
    add x23, x28, x4
    umov x4, v25.d[1]
    str x23, [x3, #1744]
    sub x25, x21, x28
    sub x21, x25, x4
    str x21, [x3, #1752]
    ldp w21, w28, [x3, #40]
    smull2 v24.2D, v14.4S, v8.4S
    lsr x27, x13, #32
    ldp w24, w26, [x3, #48]
    ext v25.16B, v15.16B, v15.16B, #8
    smull x21, w28, w27
    smlal v24.2D, v15.2S, v8.2S
    smaddl x28, w24, w13, x21
    smull2 v25.2D, v25.4S, v8.4S
    smull x23, w24, w27
    ext v30.16B, v15.16B, v15.16B, #8
    smlal2 v24.2D, v15.4S, v7.4S
    lsr x20, x15, #32
    smaddl x25, w26, w20, x28
    smlal v25.2D, v30.2S, v8.2S
    smaddl x23, w26, w13, x23
    ext v30.16B, v16.16B, v16.16B, #8
    smlal v24.2D, v16.2S, v7.2S
    smaddl x24, w11, w15, x25
    smlal2 v25.2D, v30.4S, v7.4S
    lsr x21, x11, #32
    ext v30.16B, v16.16B, v16.16B, #8
    smlal2 v24.2D, v16.4S, v6.4S
    smaddl x19, w11, w20, x23
    lsr x23, x17, #32
    smaddl x28, w21, w23, x24
    smlal v25.2D, v30.2S, v7.2S
    smaddl x27, w21, w15, x19
    ext v30.16B, v17.16B, v17.16B, #8
    smlal v24.2D, v17.2S, v6.2S
    smaddl x20, w9, w17, x28
    smaddl x27, w9, w23, x27
    lsr x28, x9, #32
    ext v28.16B, v17.16B, v17.16B, #8
    smlal2 v25.2D, v30.4S, v6.4S
    smlal2 v24.2D, v17.4S, v5.4S
    ldp w23, w21, [x3, #120]
    smaddl x25, w28, w21, x20
    smlal v25.2D, v28.2S, v6.2S
    umov x20, v24.d[0]
    smaddl x28, w28, w17, x27
    add x19, x20, x4
    umov x4, v24.d[1]
    str x19, [x3, #1760]
    sub x20, x25, x20
    sub x23, x20, x4
    str x23, [x3, #1768]
    umov x24, v25.d[0]
    add x27, x24, x4
    umov x4, v25.d[1]
    sub x25, x28, x24
    str x27, [x3, #1776]
    sub x21, x25, x4
    str x21, [x3, #1784]
    ldp w21, w28, [x3, #48]
    smull2 v24.2D, v15.4S, v8.4S
    lsr x21, x13, #32
    ext v25.16B, v16.16B, v16.16B, #8
    smull x26, w28, w21
    smlal v24.2D, v16.2S, v8.2S
    smaddl x19, w11, w13, x26
    smull2 v25.2D, v25.4S, v8.4S
    smull x26, w11, w21
    lsr x25, x11, #32
    ext v30.16B, v16.16B, v16.16B, #8
    smlal2 v24.2D, v16.4S, v7.4S
    lsr x21, x15, #32
    smaddl x23, w25, w21, x19
    smlal v25.2D, v30.2S, v8.2S
    smaddl x27, w25, w13, x26
    ext v30.16B, v17.16B, v17.16B, #8
    smaddl x20, w9, w15, x23
    smlal v24.2D, v17.2S, v7.2S
    smlal2 v25.2D, v30.4S, v7.4S
    smaddl x23, w9, w21, x27
    lsr x27, x9, #32
    ext v31.16B, v17.16B, v17.16B, #8
    smlal2 v24.2D, v17.4S, v6.4S
    lsr x24, x17, #32
    smaddl x22, w27, w24, x20
    smlal v25.2D, v31.2S, v7.2S
    smaddl x26, w27, w15, x23
    umov x24, v24.d[0]
    add x23, x24, x4
    umov x4, v24.d[1]
    sub x28, x22, x24
    str x23, [x3, #1792]
    sub x25, x28, x4
    str x25, [x3, #1800]
    umov x24, v25.d[0]
    add x20, x24, x4
    umov x4, v25.d[1]
    sub x28, x26, x24
    str x20, [x3, #1808]
    sub x21, x28, x4
    str x21, [x3, #1816]
    lsr x21, x11, #32
    smull2 v24.2D, v16.4S, v8.4S
    lsr x27, x13, #32
    smull x28, w21, w27
    ext v30.16B, v17.16B, v17.16B, #8
    smlal v24.2D, v17.2S, v8.2S
    smaddl x19, w9, w13, x28
    smull2 v25.2D, v30.4S, v8.4S
    smull x21, w9, w27
    lsr x23, x9, #32
    ext v28.16B, v17.16B, v17.16B, #8
    smlal2 v24.2D, v17.4S, v7.4S
    lsr x28, x15, #32
    smaddl x26, w23, w28, x19
    smlal v25.2D, v28.2S, v8.2S
    smaddl x28, w23, w13, x21
    umov x19, v24.d[0]
    add x21, x19, x4
    str x21, [x3, #1824]
    umov x4, v24.d[1]
    sub x24, x26, x19
    umov x22, v25.d[0]
    sub x23, x24, x4
    str x23, [x3, #1832]
    add x26, x22, x4
    str x26, [x3, #1840]
    umov x4, v25.d[1]
    sub x19, x28, x22
    sub x21, x19, x4
    str x21, [x3, #1848]
    lsr x21, x9, #32
    smull2 v24.2D, v17.4S, v8.4S
    lsr x28, x13, #32
    smull x28, w21, w28
    umov x21, v24.d[0]
    add x26, x21, x4
    str x26, [x3, #1856]
    umov x4, v24.d[1]
    sub x19, x28, x21
    sub x19, x19, x4
    str x19, [x3, #1864]
    str x4, [x3, #1872]
    ldr q24, [x3, #160]
    ldr q25, [x3, #304]
    sub v24.4S, v25.4S, v24.4S
    ldr q25, [x3, #176]
    str q24, [x3, #304]
    ldr q30, [x3, #320]
    sub v28.4S, v30.4S, v25.4S
    ldr q29, [x3, #336]
    str q28, [x3, #320]
    ldr q28, [x3, #192]
    sub v22.4S, v29.4S, v28.4S
    str q22, [x3, #336]
    ldr q30, [x3, #208]
    ldr q23, [x3, #352]
    sub v26.4S, v23.4S, v30.4S
    ldr q23, [x3, #224]
    str q26, [x3, #352]
    ldr q28, [x3, #368]
    sub v30.4S, v28.4S, v23.4S
    ldr q24, [x3, #240]
    ldr q28, [x3, #384]
    str q30, [x3, #368]
    sub v31.4S, v28.4S, v24.4S
    str q31, [x3, #384]
    ldr q31, [x3, #256]
    ldr q24, [x3, #400]
    ldr q30, [x3, #272]
    sub v28.4S, v24.4S, v31.4S
    str q28, [x3, #400]
    ldr q26, [x3, #416]
    sub v25.4S, v26.4S, v30.4S
    str q25, [x3, #416]
    ldr q31, [x3, #288]
    ldr q29, [x3, #432]
    sub v30.4S, v29.4S, v31.4S
    str q30, [x3, #432]
    ldr q24, [x3, #448]
    ldr q25, [x3, #592]
    sub v24.4S, v25.4S, v24.4S
    ldr q25, [x3, #464]
    str q24, [x3, #592]
    ldr q30, [x3, #608]
    sub v28.4S, v30.4S, v25.4S
    ldr q29, [x3, #624]
    str q28, [x3, #608]
    ldr q28, [x3, #480]
    sub v22.4S, v29.4S, v28.4S
    str q22, [x3, #624]
    ldr q30, [x3, #496]
    ldr q23, [x3, #640]
    sub v26.4S, v23.4S, v30.4S
    ldr q23, [x3, #512]
    str q26, [x3, #640]
    ldr q28, [x3, #656]
    sub v30.4S, v28.4S, v23.4S
    ldr q24, [x3, #528]
    ldr q28, [x3, #672]
    str q30, [x3, #656]
    sub v31.4S, v28.4S, v24.4S
    str q31, [x3, #672]
    ldr q31, [x3, #544]
    ldr q24, [x3, #688]
    ldr q30, [x3, #560]
    sub v28.4S, v24.4S, v31.4S
    str q28, [x3, #688]
    ldr q26, [x3, #704]
    sub v25.4S, v26.4S, v30.4S
    str q25, [x3, #704]
    ldr q31, [x3, #576]
    ldr q29, [x3, #720]
    sub v30.4S, v29.4S, v31.4S
    str q30, [x3, #720]
    ldr q0, [x3, #592]
    ldr q1, [x3, #608]
    ldr q2, [x3, #624]
    ldr q3, [x3, #640]
    ldr q4, [x3, #656]
    ldr q5, [x3, #672]
    ldr q6, [x3, #688]
    ldr q7, [x3, #704]
    ldr q8, [x3, #720]
    mov x4, #0
    mov x5, #0
    mov x6, #0
    ldr x21, [x3, #1024]
    ldr x28, [x3, #1312]
    add x27, x21, x28
    str x27, [x3, #1024]
    ldr x21, [x3, #1032]
    ldr x19, [x3, #1320]
    ldr x27, [x3, #1328]
    add x26, x21, x19
    ldr x21, [x3, #1040]
    str x26, [x3, #1032]
    add x26, x21, x27
    str x26, [x3, #1040]
    ldr x21, [x3, #1048]
    ldr x24, [x3, #1336]
    add x20, x21, x24
    str x20, [x3, #1048]
    ldr x24, [x3, #1056]
    ldr x25, [x3, #1344]
    ldr x20, [x3, #1064]
    add x25, x24, x25
    str x25, [x3, #1056]
    ldr x27, [x3, #1352]
    add x22, x20, x27
    ldr x24, [x3, #1072]
    ldr x20, [x3, #1360]
    str x22, [x3, #1064]
    add x28, x24, x20
    str x28, [x3, #1072]
    ldr x21, [x3, #1080]
    ldr x19, [x3, #1368]
    add x23, x21, x19
    str x23, [x3, #1080]
    ldr x21, [x3, #1088]
    ldr x28, [x3, #1376]
    add x27, x21, x28
    str x27, [x3, #1088]
    ldr x21, [x3, #1096]
    ldr x19, [x3, #1384]
    ldr x27, [x3, #1392]
    add x26, x21, x19
    ldr x21, [x3, #1104]
    str x26, [x3, #1096]
    add x26, x21, x27
    str x26, [x3, #1104]
    ldr x21, [x3, #1112]
    ldr x24, [x3, #1400]
    add x20, x21, x24
    str x20, [x3, #1112]
    ldr x24, [x3, #1120]
    ldr x25, [x3, #1408]
    ldr x20, [x3, #1128]
    add x25, x24, x25
    str x25, [x3, #1120]
    ldr x27, [x3, #1416]
    add x22, x20, x27
    ldr x24, [x3, #1136]
    ldr x20, [x3, #1424]
    str x22, [x3, #1128]
    add x28, x24, x20
    str x28, [x3, #1136]
    ldr x21, [x3, #1144]
    ldr x19, [x3, #1432]
    add x23, x21, x19
    str x23, [x3, #1144]
    ldr x21, [x3, #1152]
    ldr x28, [x3, #1440]
    add x27, x21, x28
    str x27, [x3, #1152]
    ldr x21, [x3, #1160]
    ldr x19, [x3, #1448]
    ldr x27, [x3, #1456]
    add x26, x21, x19
    ldr x21, [x3, #1168]
    str x26, [x3, #1160]
    add x26, x21, x27
    str x26, [x3, #1168]
    ldr x21, [x3, #1176]
    ldr x24, [x3, #1464]
    add x20, x21, x24
    str x20, [x3, #1176]
    ldr x24, [x3, #1184]
    ldr x25, [x3, #1472]
    ldr x20, [x3, #1192]
    add x25, x24, x25
    str x25, [x3, #1184]
    ldr x27, [x3, #1480]
    add x22, x20, x27
    ldr x24, [x3, #1200]
    ldr x20, [x3, #1488]
    str x22, [x3, #1192]
    add x28, x24, x20
    str x28, [x3, #1200]
    ldr x21, [x3, #1208]
    ldr x19, [x3, #1496]
    add x23, x21, x19
    str x23, [x3, #1208]
    ldr x21, [x3, #1216]
    ldr x28, [x3, #1504]
    add x27, x21, x28
    str x27, [x3, #1216]
    ldr x21, [x3, #1224]
    ldr x19, [x3, #1512]
    ldr x27, [x3, #1520]
    add x26, x21, x19
    ldr x21, [x3, #1232]
    str x26, [x3, #1224]
    add x26, x21, x27
    str x26, [x3, #1232]
    ldr x21, [x3, #1240]
    ldr x24, [x3, #1528]
    add x20, x21, x24
    str x20, [x3, #1240]
    ldr x24, [x3, #1248]
    ldr x25, [x3, #1536]
    ldr x20, [x3, #1256]
    add x25, x24, x25
    str x25, [x3, #1248]
    ldr x27, [x3, #1544]
    add x22, x20, x27
    ldr x24, [x3, #1264]
    ldr x20, [x3, #1552]
    str x22, [x3, #1256]
    add x28, x24, x20
    str x28, [x3, #1264]
    ldr x21, [x3, #1272]
    ldr x19, [x3, #1560]
    add x23, x21, x19
    str x23, [x3, #1272]
    ldr x21, [x3, #1280]
    ldr x27, [x3, #1568]
    add x27, x21, x27
    str x27, [x3, #1280]
    ldr x21, [x3, #1288]
    ldr x19, [x3, #1576]
    add x26, x21, x19
    str x26, [x3, #1288]
    ldr x27, [x3, #1296]
    ldr x22, [x3, #1584]
    add x23, x27, x22
    str x23, [x3, #1296]
    ldr x21, [x3, #1592]
    str x21, [x3, #1304]
    ldr x21, [x3, #736]
    ldr x27, [x3, #744]
    mov x5, x21
    asr x6, x21, #63
    asr x21, x27, #35
    adds x5, x5, x27, lsl     #29
    adc x6, x6, x21
    ldr x26, [x3, #752]
    asr x25, x26, #6
    adds x5, x5, x26, lsl       #58
    adc x6, x6, x25
    mov x4, x6
    str x5, [x0, #0]
    ldr x27, [x3, #760]
    ldr x25, [x3, #768]
    lsl x5, x27, #23
    asr x21, x25, #12
    asr x6, x27, #41
    adds x5, x5, x25, lsl     #52
    adc x6, x6, x21
    asr x20, x4, #63
    adds x5, x5, x4
    adc x4, x6, x20
    str x5, [x0, #8]
    ldr x23, [x3, #776]
    lsl x5, x23, #17
    asr x6, x23, #47
    ldr x22, [x3, #784]
    asr x25, x22, #18
    adds x5, x5, x22, lsl       #46
    adc x6, x6, x25
    asr x26, x4, #63
    adds x5, x5, x4
    ldr x21, [x3, #792]
    adc x4, x6, x26
    str x5, [x0, #16]
    lsl x5, x21, #11
    asr x6, x21, #53
    ldr x21, [x3, #800]
    asr x28, x21, #24
    adds x5, x5, x21, lsl       #40
    adc x6, x6, x28
    asr x28, x4, #63
    adds x5, x5, x4
    adc x4, x6, x28
    str x5, [x0, #24]
    ldr x27, [x3, #808]
    ldr x25, [x3, #816]
    lsl x5, x27, #5
    asr x6, x27, #59
    asr x23, x25, #30
    adds x5, x5, x25, lsl       #34
    adc x6, x6, x23
    ldr x19, [x3, #824]
    asr x27, x4, #63
    adds x5, x5, x19, lsl       #63
    asr x25, x19, #1
    adc x6, x6, x25
    adds x5, x5, x4
    adc x4, x6, x27
    str x5, [x0, #32]
    ldr x23, [x3, #832]
    ldr x27, [x3, #840]
    lsl x5, x23, #28
    asr x6, x23, #36
    adds x5, x5, x27, lsl       #57
    asr x26, x27, #7
    adc x6, x6, x26
    asr x27, x4, #63
    adds x5, x5, x4
    ldr x23, [x3, #848]
    adc x4, x6, x27
    str x5, [x0, #40]
    lsl x5, x23, #22
    asr x6, x23, #42
    ldr x21, [x3, #856]
    asr x22, x21, #13
    adds x5, x5, x21, lsl       #51
    asr x21, x4, #63
    adc x6, x6, x22
    adds x5, x5, x4
    adc x4, x6, x21
    str x5, [x0, #48]
    ldr x21, [x3, #864]
    lsl x5, x21, #16
    asr x6, x21, #48
    ldr x21, [x3, #872]
    asr x28, x21, #19
    adds x5, x5, x21, lsl     #45
    adc x6, x6, x28
    asr x28, x4, #63
    adds x5, x5, x4
    ldr x27, [x3, #880]
    adc x4, x6, x28
    str x5, [x0, #56]
    lsl x5, x27, #10
    asr x6, x27, #54
    ldr x21, [x3, #888]
    asr x20, x4, #63
    asr x25, x21, #25
    adds x5, x5, x21, lsl       #39
    adc x6, x6, x25
    adds x5, x5, x4
    adc x4, x6, x20
    str x5, [x0, #64]
    ldr x28, [x3, #896]
    ldr x22, [x3, #904]
    lsl x5, x28, #4
    asr x6, x28, #60
    asr x25, x22, #31
    adds x5, x5, x22, lsl       #33
    ldr x22, [x3, #912]
    adc x6, x6, x25
    asr x21, x22, #2
    adds x5, x5, x22, lsl       #62
    adc x6, x6, x21
    asr x22, x4, #63
    adds x5, x5, x4
    ldr x27, [x3, #920]
    adc x4, x6, x22
    str x5, [x0, #72]
    lsl x5, x27, #27
    asr x6, x27, #37
    ldr x21, [x3, #928]
    asr x28, x21, #8
    adds x5, x5, x21, lsl       #56
    asr x21, x4, #63
    adc x6, x6, x28
    adds x5, x5, x4
    adc x4, x6, x21
    str x5, [x0, #80]
    ldr x19, [x3, #936]
    ldr x21, [x3, #944]
    lsl x5, x19, #21
    asr x6, x19, #43
    asr x25, x21, #14
    adds x5, x5, x21, lsl     #50
    adc x6, x6, x25
    asr x25, x4, #63
    adds x5, x5, x4
    adc x4, x6, x25
    str x5, [x0, #88]
    ldr x25, [x3, #952]
    lsl x5, x25, #15
    asr x6, x25, #49
    ldr x21, [x3, #960]
    adds x5, x5, x21, lsl       #44
    asr x22, x21, #20
    adc x6, x6, x22
    adds x5, x5, x4
    asr x21, x4, #63
    adc x4, x6, x21
    str x5, [x0, #96]
    ldr x24, [x3, #968]
    ldr x22, [x3, #976]
    asr x6, x24, #55
    lsl x5, x24, #9
    asr x24, x22, #26
    adds x5, x5, x22, lsl       #38
    adc x6, x6, x24
    asr x27, x4, #63
    adds x5, x5, x4
    adc x4, x6, x27
    str x5, [x0, #104]
    ldr x27, [x3, #984]
    lsl x5, x27, #3
    asr x6, x27, #61
    ldr x21, [x3, #992]
    asr x28, x21, #32
    adds x5, x5, x21, lsl       #32
    adc x6, x6, x28
    ldr x27, [x3, #1000]
    asr x28, x27, #3
    adds x5, x5, x27, lsl       #61
    adc x6, x6, x28
    asr x26, x4, #63
    adds x5, x5, x4
    adc x4, x6, x26
    str x5, [x0, #112]
    ldr x27, [x3, #1008]
    lsl x5, x27, #26
    asr x6, x27, #38
    ldr x28, [x3, #1016]
    asr x20, x28, #9
    adds x5, x5, x28, lsl       #55
    adc x6, x6, x20
    asr x19, x4, #63
    adds x5, x5, x4
    adc x4, x6, x19
    str x5, [x0, #120]
    ldr q9, [x3, #304]
    ldr q10, [x3, #320]
    addp v24.4s, v9.4s, v0.4s
    addp v25.4s, v10.4s, v1.4s
    umov x8, v24.d[0]
    umov x12, v24.d[1]
    umov x10, v25.d[0]
    umov x14, v25.d[1]
    ldr q11, [x3, #336]
    ldr q12, [x3, #352]
    addp v28.4s, v11.4s, v2.4s
    addp v26.4s, v12.4s, v3.4s
    umov x21, v28.d[0]
    umov x16, v28.d[1]
    str x21, [x3, #16]
    umov x21, v26.d[0]
    str x21, [x3, #24]
    umov x27, v26.d[1]
    ldr q13, [x3, #368]
    str x27, [x3, #104]
    addp v30.4s, v13.4s, v4.4s
    umov x19, v30.d[0]
    str x19, [x3, #32]
    umov x21, v30.d[1]
    str x21, [x3, #112]
    ldr q14, [x3, #384]
    ldr q15, [x3, #400]
    addp v29.4s, v14.4s, v5.4s
    umov x28, v29.d[0]
    str x28, [x3, #40]
    umov x28, v29.d[1]
    str x28, [x3, #120]
    addp v27.4s, v15.4s, v6.4s
    umov x27, v27.d[0]
    ldr q16, [x3, #416]
    umov x17, v27.d[1]
    str x27, [x3, #48]
    addp v22.4s, v16.4s, v7.4s
    umov x11, v22.d[0]
    umov x15, v22.d[1]
    ldr q17, [x3, #432]
    addp v24.4s, v17.4s, v8.4s
    umov x9, v24.d[0]
    ext v18.16B, v9.16B, v9.16B, #8
    umov x13, v24.d[1]
    ext v21.16B, v12.16B, v12.16B, #8
    ext v20.16B, v11.16B, v11.16B, #8
    ext v19.16B, v10.16B, v10.16B, #8
    mov x7, #0
    smull x21, w8, w12
    smull2 v24.2D, v18.4S, v0.4S
    lsr x28, x12, #32
    smull x28, w8, w28
    lsr x27, x8, #32
    smull v25.2D, v9.2S, v0.2S
    smlal v24.2D, v18.2S, v0.2S
    smaddl x19, w27, w12, x28
    umov x25, v25.d[0]
    add x23, x25, x7
    ldr x27, [x3, #736]
    ldr x26, [x3, #1024]
    add x26, x27, x26
    sub x22, x26, x23
    lsl x5, x22, #20
    asr x6, x22, #44
    umov x7, v25.d[1]
    sub x28, x21, x25
    sub x21, x28, x7
    ldr x23, [x3, #744]
    ldr x22, [x3, #1032]
    add x24, x23, x22
    sub x22, x24, x21
    asr x21, x22, #15
    adds x5, x5, x22, lsl       #49
    adc x6, x6, x21
    asr x27, x4, #63
    adds x5, x5, x4
    ldr x21, [x3, #752]
    umov x26, v24.d[0]
    adc x4, x6, x27
    str x5, [x0, #128]
    add x23, x26, x7
    ldr x27, [x3, #1040]
    add x24, x21, x27
    sub x27, x24, x23
    sub x19, x19, x26
    umov x7, v24.d[1]
    lsl x5, x27, #14
    asr x6, x27, #50
    ldr x28, [x3, #760]
    sub x25, x19, x7
    ldr x22, [x3, #1048]
    add x28, x28, x22
    sub x19, x28, x25
    asr x21, x4, #63
    asr x23, x19, #21
    adds x5, x5, x19, lsl       #43
    adc x6, x6, x23
    adds x5, x5, x4
    adc x4, x6, x21
    str x5, [x0, #136]
    smull v25.2D, v9.2S, v1.2S
    smull x21, w8, w14
    lsr x28, x14, #32
    smull x28, w8, w28
    lsr x19, x8, #32
    smull2 v24.2D, v18.4S, v1.4S
    lsr x27, x12, #32
    smlal2 v25.2D, v9.4S, v0.4S
    smaddl x26, w19, w27, x21
    smlal v24.2D, v18.2S, v1.2S
    smaddl x21, w19, w14, x28
    smlal v25.2D, v10.2S, v0.2S
    smaddl x23, w10, w27, x21
    lsr x27, x10, #32
    smlal2 v24.2D, v19.4S, v0.4S
    smaddl x19, w27, w12, x23
    smlal v24.2D, v19.2S, v0.2S
    smaddl x26, w10, w12, x26
    umov x20, v25.d[0]
    add x24, x20, x7
    umov x7, v25.d[1]
    ldr x25, [x3, #1056]
    ldr x28, [x3, #768]
    add x25, x28, x25
    sub x22, x25, x24
    lsl x5, x22, #8
    asr x6, x22, #56
    sub x21, x26, x20
    sub x26, x21, x7
    ldr x28, [x3, #776]
    ldr x21, [x3, #1064]
    asr x25, x4, #63
    add x28, x28, x21
    sub x22, x28, x26
    asr x21, x22, #27
    adds x5, x5, x22, lsl       #37
    adc x6, x6, x21
    adds x5, x5, x4
    adc x4, x6, x25
    str x5, [x0, #144]
    umov x20, v24.d[0]
    ldr x23, [x3, #1072]
    ldr x24, [x3, #784]
    add x22, x20, x7
    add x24, x24, x23
    sub x24, x24, x22
    lsl x5, x24, #2
    asr x6, x24, #62
    umov x7, v24.d[1]
    sub x20, x19, x20
    ldr x27, [x3, #1080]
    sub x23, x20, x7
    ldr x20, [x3, #792]
    add x24, x20, x27
    sub x28, x24, x23
    asr x21, x28, #33
    adds x5, x5, x28, lsl       #31
    adc x6, x6, x21
    smull v25.2D, v9.2S, v2.2S
    smull x21, w8, w16
    lsr x28, x16, #32
    smull x27, w8, w28
    lsr x28, x8, #32
    smull2 v24.2D, v18.4S, v2.4S
    lsr x26, x14, #32
    smaddl x25, w28, w26, x21
    smlal2 v25.2D, v9.4S, v1.4S
    smlal v24.2D, v18.2S, v2.2S
    smaddl x19, w28, w16, x27
    smlal v25.2D, v10.2S, v1.2S
    smaddl x25, w10, w14, x25
    smlal2 v24.2D, v19.4S, v1.4S
    lsr x23, x10, #32
    smlal2 v25.2D, v10.4S, v0.4S
    lsr x20, x12, #32
    smaddl x19, w10, w26, x19
    smaddl x26, w23, w20, x25
    ldp w28, w24, [x3, #16]
    smlal v24.2D, v19.2S, v1.2S
    smaddl x23, w23, w14, x19
    smlal v25.2D, v11.2S, v0.2S
    smaddl x25, w28, w12, x26
    smaddl x26, w28, w20, x23
    umov x21, v25.d[0]
    ldr x19, [x3, #800]
    ldr x23, [x3, #1088]
    smlal2 v24.2D, v20.4S, v0.4S
    smaddl x20, w24, w12, x26
    add x28, x21, x7
    smlal v24.2D, v20.2S, v0.2S
    add x23, x19, x23
    sub x22, x23, x28
    asr x27, x22, #4
    adds x5, x5, x22, lsl     #60
    adc x6, x6, x27
    asr x28, x4, #63
    adds x5, x5, x4
    umov x7, v25.d[1]
    adc x4, x6, x28
    sub x21, x25, x21
    ldr x25, [x3, #1096]
    ldr x24, [x3, #808]
    sub x28, x21, x7
    str x5, [x0, #152]
    add x21, x24, x25
    sub x25, x21, x28
    lsl x5, x25, #25
    asr x6, x25, #39
    umov x27, v24.d[0]
    ldr x28, [x3, #1104]
    ldr x22, [x3, #816]
    add x21, x27, x7
    add x25, x22, x28
    sub x19, x25, x21
    asr x25, x19, #10
    adds x5, x5, x19, lsl       #54
    adc x6, x6, x25
    asr x19, x4, #63
    adds x5, x5, x4
    adc x4, x6, x19
    umov x7, v24.d[1]
    ldr x28, [x3, #824]
    ldr x19, [x3, #1112]
    str x5, [x0, #160]
    sub x22, x20, x27
    sub x24, x22, x7
    add x25, x28, x19
    sub x27, x25, x24
    lsl x5, x27, #19
    asr x6, x27, #45
    smull v25.2D, v9.2S, v3.2S
    ldp w21, w19, [x3, #104]
    smull2 v24.2D, v18.4S, v3.4S
    lsr x25, x16, #32
    smull x27, w8, w21
    smlal2 v25.2D, v9.4S, v2.4S
    smull x28, w8, w19
    lsr x19, x8, #32
    smlal v24.2D, v18.2S, v3.2S
    smaddl x26, w19, w25, x27
    smaddl x28, w19, w21, x28
    smlal v25.2D, v10.2S, v2.2S
    smaddl x21, w10, w16, x26
    smlal2 v24.2D, v19.4S, v2.4S
    smaddl x20, w10, w25, x28
    lsr x22, x10, #32
    smlal2 v25.2D, v10.4S, v1.4S
    ldp w28, w24, [x3, #16]
    lsr x25, x14, #32
    smlal v24.2D, v19.2S, v2.2S
    smaddl x23, w22, w16, x20
    smlal v25.2D, v11.2S, v1.2S
    smaddl x19, w22, w25, x21
    smlal2 v24.2D, v20.4S, v1.4S
    smaddl x19, w28, w14, x19
    smaddl x25, w28, w25, x23
    smlal2 v25.2D, v11.4S, v0.4S
    lsr x23, x12, #32
    smaddl x19, w24, w23, x19
    smlal v24.2D, v20.2S, v1.2S
    ldp w28, w26, [x3, #24]
    smlal v25.2D, v12.2S, v0.2S
    smaddl x20, w24, w14, x25
    smlal2 v24.2D, v21.4S, v0.4S
    smlal v24.2D, v21.2S, v0.2S
    smaddl x25, w28, w12, x19
    smaddl x21, w28, w23, x20
    umov x23, v25.d[0]
    smaddl x20, w26, w12, x21
    add x19, x23, x7
    ldr x26, [x3, #832]
    ldr x28, [x3, #1120]
    add x28, x26, x28
    sub x21, x28, x19
    asr x19, x4, #63
    asr x24, x21, #16
    umov x7, v25.d[1]
    sub x25, x25, x23
    adds x5, x5, x21, lsl       #48
    adc x6, x6, x24
    adds x5, x5, x4
    adc x4, x6, x19
    str x5, [x0, #168]
    sub x22, x25, x7
    ldr x25, [x3, #840]
    ldr x19, [x3, #1128]
    add x27, x25, x19
    ldr x23, [x3, #1136]
    umov x21, v24.d[0]
    ldr x19, [x3, #848]
    sub x27, x27, x22
    lsl x5, x27, #13
    asr x6, x27, #51
    add x28, x21, x7
    add x25, x19, x23
    sub x24, x25, x28
    asr x27, x24, #22
    adds x5, x5, x24, lsl     #42
    adc x6, x6, x27
    asr x26, x4, #63
    adds x5, x5, x4
    umov x7, v24.d[1]
    ldr x22, [x3, #856]
    ldr x25, [x3, #1144]
    adc x4, x6, x26
    str x5, [x0, #176]
    sub x21, x20, x21
    sub x27, x21, x7
    add x20, x22, x25
    sub x21, x20, x27
    lsl x5, x21, #7
    asr x6, x21, #57
    smull v25.2D, v9.2S, v4.2S
    ldp w21, w26, [x3, #112]
    smull2 v24.2D, v18.4S, v4.4S
    lsr x19, x8, #32
    smull x27, w8, w26
    smlal2 v25.2D, v9.4S, v3.4S
    ldp w20, w26, [x3, #104]
    smlal v25.2D, v10.2S, v3.2S
    smull x28, w8, w21
    smlal v24.2D, v18.2S, v4.2S
    smaddl x23, w19, w21, x27
    smaddl x28, w19, w26, x28
    smaddl x27, w10, w20, x28
    smlal2 v24.2D, v19.4S, v3.4S
    smaddl x23, w10, w26, x23
    lsr x24, x10, #32
    smlal2 v25.2D, v10.4S, v2.4S
    lsr x19, x16, #32
    smaddl x21, w24, w20, x23
    ldp w26, w25, [x3, #16]
    smaddl x27, w24, w19, x27
    smlal v25.2D, v11.2S, v2.2S
    smlal2 v25.2D, v11.4S, v1.4S
    lsr x22, x14, #32
    smlal v24.2D, v19.2S, v3.2S
    smlal2 v24.2D, v20.4S, v2.4S
    smaddl x24, w26, w16, x27
    smaddl x23, w26, w19, x21
    smaddl x19, w25, w22, x24
    smlal v24.2D, v20.2S, v2.2S
    smaddl x23, w25, w16, x23
    ldp w20, w28, [x3, #24]
    smlal v25.2D, v12.2S, v1.2S
    smaddl x27, w20, w14, x19
    smlal2 v25.2D, v12.4S, v0.4S
    lsr x26, x12, #32
    smaddl x24, w20, w22, x23
    ldp w22, w19, [x3, #32]
    smaddl x23, w28, w14, x24
    smlal v25.2D, v13.2S, v0.2S
    ext v30.16B, v13.16B, v13.16B, #8
    smlal2 v24.2D, v21.4S, v1.4S
    smaddl x21, w28, w26, x27
    smlal v24.2D, v21.2S, v1.2S
    smaddl x27, w22, w12, x21
    smlal2 v24.2D, v30.4S, v0.4S
    smaddl x25, w22, w26, x23
    ext v28.16B, v13.16B, v13.16B, #8
    smlal v24.2D, v28.2S, v0.2S
    smaddl x20, w19, w12, x25
    ldr x19, [x3, #864]
    ldr x25, [x3, #1152]
    umov x24, v25.d[0]
    add x26, x24, x7
    add x23, x19, x25
    sub x25, x23, x26
    adds x5, x5, x25, lsl       #36
    asr x26, x25, #28
    adc x6, x6, x26
    adds x5, x5, x4
    asr x23, x4, #63
    adc x4, x6, x23
    str x5, [x0, #184]
    umov x7, v25.d[1]
    sub x25, x27, x24
    sub x23, x25, x7
    ldr x25, [x3, #872]
    ldr x19, [x3, #1160]
    umov x28, v24.d[0]
    ldr x24, [x3, #880]
    add x21, x28, x7
    add x25, x25, x19
    ldr x19, [x3, #1168]
    add x26, x24, x19
    sub x19, x25, x23
    lsl x5, x19, #1
    asr x6, x19, #63
    sub x19, x26, x21
    asr x26, x19, #34
    adds x5, x5, x19, lsl     #30
    adc x6, x6, x26
    umov x7, v24.d[1]
    sub x21, x20, x28
    ldr x27, [x3, #888]
    ldr x23, [x3, #1176]
    asr x19, x4, #63
    sub x20, x21, x7
    add x24, x27, x23
    sub x23, x24, x20
    asr x26, x23, #5
    adds x5, x5, x23, lsl       #59
    adc x6, x6, x26
    adds x5, x5, x4
    adc x4, x6, x19
    str x5, [x0, #192]
    smull v25.2D, v9.2S, v5.2S
    ldp w21, w22, [x3, #120]
    smull2 v24.2D, v18.4S, v5.4S
    lsr x26, x8, #32
    ldp w19, w25, [x3, #112]
    smull x28, w8, w21
    smlal2 v25.2D, v9.4S, v4.4S
    smlal v25.2D, v10.2S, v4.2S
    smull x27, w8, w22
    smaddl x23, w26, w25, x28
    smlal v24.2D, v18.2S, v5.2S
    smaddl x22, w10, w19, x23
    smlal2 v24.2D, v19.4S, v4.4S
    smaddl x20, w26, w21, x27
    smaddl x20, w10, w25, x20
    lsr x24, x10, #32
    smlal2 v25.2D, v10.4S, v3.4S
    ldp w26, w25, [x3, #104]
    smaddl x22, w24, w25, x22
    smlal v24.2D, v19.2S, v4.2S
    smaddl x23, w24, w19, x20
    ldp w24, w20, [x3, #16]
    smlal2 v24.2D, v20.4S, v3.4S
    smlal v24.2D, v20.2S, v3.2S
    smlal v25.2D, v11.2S, v3.2S
    smlal2 v25.2D, v11.4S, v2.4S
    smaddl x22, w24, w26, x22
    smaddl x24, w24, w25, x23
    lsr x25, x16, #32
    smaddl x23, w20, w26, x24
    smaddl x22, w20, w25, x22
    ldp w24, w20, [x3, #24]
    smlal v25.2D, v12.2S, v2.2S
    smaddl x22, w24, w16, x22
    smlal2 v24.2D, v21.4S, v2.4S
    smaddl x24, w24, w25, x23
    smlal2 v25.2D, v12.4S, v1.4S
    lsr x25, x14, #32
    smaddl x23, w20, w16, x24
    smaddl x22, w20, w25, x22
    ldp w24, w20, [x3, #32]
    ext v30.16B, v13.16B, v13.16B, #8
    smlal v25.2D, v13.2S, v1.2S
    smlal v24.2D, v21.2S, v2.2S
    ext v28.16B, v13.16B, v13.16B, #8
    smlal2 v25.2D, v13.4S, v0.4S
    smlal2 v24.2D, v30.4S, v1.4S
    smaddl x22, w24, w14, x22
    smaddl x24, w24, w25, x23
    lsr x25, x12, #32
    smaddl x23, w20, w25, x22
    smlal v24.2D, v28.2S, v1.2S
    smaddl x20, w20, w14, x24
    ldp w24, w22, [x3, #40]
    ext v26.16B, v14.16B, v14.16B, #8
    smlal v25.2D, v14.2S, v0.2S
    smaddl x26, w24, w12, x23
    smaddl x24, w24, w25, x20
    ext v31.16B, v14.16B, v14.16B, #8
    smlal2 v24.2D, v26.4S, v0.4S
    smaddl x25, w22, w12, x24
    ldr x22, [x3, #896]
    ldr x24, [x3, #1184]
    smlal v24.2D, v31.2S, v0.2S
    umov x23, v25.d[0]
    add x20, x23, x7
    add x24, x22, x24
    sub x24, x24, x20
    lsl x5, x24, #24
    asr x6, x24, #40
    umov x7, v25.d[1]
    sub x24, x26, x23
    sub x20, x24, x7
    ldr x22, [x3, #904]
    ldr x24, [x3, #1192]
    umov x23, v24.d[0]
    add x24, x22, x24
    sub x22, x24, x20
    asr x24, x22, #11
    adds x5, x5, x22, lsl       #53
    add x20, x23, x7
    adc x6, x6, x24
    asr x24, x4, #63
    adds x5, x5, x4
    adc x4, x6, x24
    str x5, [x0, #200]
    ldr x22, [x3, #912]
    ldr x24, [x3, #1200]
    add x24, x22, x24
    sub x24, x24, x20
    lsl x5, x24, #18
    asr x6, x24, #46
    umov x7, v24.d[1]
    sub x24, x25, x23
    ldr x22, [x3, #920]
    asr x21, x4, #63
    sub x20, x24, x7
    ldr x24, [x3, #1208]
    add x24, x22, x24
    sub x22, x24, x20
    asr x24, x22, #17
    adds x5, x5, x22, lsl       #47
    adc x6, x6, x24
    adds x5, x5, x4
    adc x4, x6, x21
    str x5, [x0, #208]
    smull v25.2D, v9.2S, v6.2S
    smull x21, w8, w17
    lsr x27, x17, #32
    smull x27, w8, w27
    lsr x19, x8, #32
    smull2 v24.2D, v18.4S, v6.4S
    ldp w26, w25, [x3, #120]
    smaddl x20, w19, w17, x27
    lsr x24, x10, #32
    smlal2 v25.2D, v9.4S, v5.4S
    smlal v25.2D, v10.2S, v5.2S
    smaddl x23, w19, w25, x21
    smlal v24.2D, v18.2S, v6.2S
    smaddl x22, w10, w26, x23
    smlal2 v24.2D, v19.4S, v5.4S
    smaddl x20, w10, w25, x20
    smlal2 v25.2D, v10.4S, v4.4S
    ldp w19, w25, [x3, #112]
    smaddl x22, w24, w25, x22
    smlal v24.2D, v19.2S, v5.2S
    smaddl x23, w24, w26, x20
    ldp w24, w20, [x3, #16]
    smlal v25.2D, v11.2S, v4.2S
    smlal2 v24.2D, v20.4S, v4.4S
    smlal v24.2D, v20.2S, v4.2S
    smlal2 v24.2D, v21.4S, v3.4S
    smaddl x22, w24, w19, x22
    smlal2 v25.2D, v11.4S, v3.4S
    smaddl x24, w24, w25, x23
    ldp w26, w25, [x3, #104]
    smlal v25.2D, v12.2S, v3.2S
    smaddl x23, w20, w19, x24
    smaddl x22, w20, w25, x22
    ldp w24, w20, [x3, #24]
    smaddl x22, w24, w26, x22
    smaddl x24, w24, w25, x23
    smlal2 v25.2D, v12.4S, v2.4S
    lsr x25, x16, #32
    smaddl x22, w20, w25, x22
    smlal v24.2D, v21.2S, v3.2S
    smaddl x23, w20, w26, x24
    ldp w24, w20, [x3, #32]
    ext v30.16B, v13.16B, v13.16B, #8
    smlal v25.2D, v13.2S, v2.2S
    smlal2 v25.2D, v13.4S, v1.4S
    ext v28.16B, v13.16B, v13.16B, #8
    smlal2 v24.2D, v30.4S, v2.4S
    smlal v24.2D, v28.2S, v2.2S
    ext v26.16B, v14.16B, v14.16B, #8
    smaddl x22, w24, w16, x22
    smlal v25.2D, v14.2S, v1.2S
    smaddl x24, w24, w25, x23
    lsr x25, x14, #32
    smaddl x22, w20, w25, x22
    smaddl x23, w20, w16, x24
    ldp w24, w20, [x3, #40]
    smaddl x22, w24, w14, x22
    smlal2 v24.2D, v26.4S, v1.4S
    smaddl x24, w24, w25, x23
    ext v31.16B, v14.16B, v14.16B, #8
    smlal2 v25.2D, v14.4S, v0.4S
    lsr x25, x12, #32
    smaddl x23, w20, w25, x22
    ext v29.16B, v15.16B, v15.16B, #8
    smlal v25.2D, v15.2S, v0.2S
    smlal v24.2D, v31.2S, v1.2S
    smaddl x20, w20, w14, x24
    ldp w24, w22, [x3, #48]
    ext v27.16B, v15.16B, v15.16B, #8
    smlal2 v24.2D, v29.4S, v0.4S
    smlal v24.2D, v27.2S, v0.2S
    smaddl x26, w24, w12, x23
    umov x23, v25.d[0]
    smaddl x24, w24, w25, x20
    smaddl x25, w22, w12, x24
    add x20, x23, x7
    ldr x22, [x3, #928]
    ldr x24, [x3, #1216]
    add x24, x22, x24
    sub x24, x24, x20
    lsl x5, x24, #12
    asr x6, x24, #52
    umov x7, v25.d[1]
    sub x24, x26, x23
    ldr x22, [x3, #936]
    sub x20, x24, x7
    ldr x24, [x3, #1224]
    add x24, x22, x24
    sub x22, x24, x20
    asr x24, x22, #23
    adds x5, x5, x22, lsl       #41
    adc x6, x6, x24
    asr x24, x4, #63
    adds x5, x5, x4
    adc x4, x6, x24
    str x5, [x0, #216]
    umov x23, v24.d[0]
    add x20, x23, x7
    ldr x22, [x3, #944]
    ldr x24, [x3, #1232]
    add x24, x22, x24
    umov x7, v24.d[1]
    ldr x22, [x3, #952]
    asr x21, x4, #63
    sub x24, x24, x20
    lsl x5, x24, #6
    asr x6, x24, #58
    sub x24, x25, x23
    sub x20, x24, x7
    ldr x24, [x3, #1240]
    add x24, x22, x24
    sub x22, x24, x20
    asr x24, x22, #29
    adds x5, x5, x22, lsl       #35
    adc x6, x6, x24
    adds x5, x5, x4
    adc x4, x6, x21
    str x5, [x0, #224]
    smull v25.2D, v9.2S, v7.2S
    smull x21, w8, w15
    lsr x27, x15, #32
    smull x27, w8, w27
    lsr x26, x8, #32
    smull2 v24.2D, v18.4S, v7.4S
    lsr x25, x17, #32
    smaddl x23, w26, w25, x21
    smaddl x20, w26, w15, x27
    lsr x24, x10, #32
    smlal2 v25.2D, v9.4S, v6.4S
    smaddl x22, w10, w17, x23
    smlal v25.2D, v10.2S, v6.2S
    smaddl x20, w10, w25, x20
    smlal2 v25.2D, v10.4S, v5.4S
    smlal v24.2D, v18.2S, v7.2S
    smlal2 v24.2D, v19.4S, v6.4S
    ldp w26, w25, [x3, #120]
    smaddl x22, w24, w25, x22
    smlal v24.2D, v19.2S, v6.2S
    smaddl x23, w24, w17, x20
    ldp w24, w20, [x3, #16]
    smlal v25.2D, v11.2S, v5.2S
    smlal2 v25.2D, v11.4S, v4.4S
    smlal v25.2D, v12.2S, v4.2S
    smlal2 v25.2D, v12.4S, v3.4S
    smaddl x22, w24, w26, x22
    smlal2 v24.2D, v20.4S, v5.4S
    smaddl x24, w24, w25, x23
    ldp w19, w25, [x3, #112]
    smlal v24.2D, v20.2S, v5.2S
    smaddl x23, w20, w26, x24
    smlal2 v24.2D, v21.4S, v4.4S
    smaddl x22, w20, w25, x22
    ldp w24, w20, [x3, #24]
    smaddl x22, w24, w19, x22
    smaddl x24, w24, w25, x23
    ldp w26, w25, [x3, #104]
    smaddl x22, w20, w25, x22
    smlal v24.2D, v21.2S, v4.2S
    smaddl x23, w20, w19, x24
    ldp w24, w20, [x3, #32]
    ext v30.16B, v13.16B, v13.16B, #8
    smlal v25.2D, v13.2S, v3.2S
    smaddl x22, w24, w26, x22
    smaddl x24, w24, w25, x23
    smlal2 v25.2D, v13.4S, v2.4S
    lsr x25, x16, #32
    smlal2 v24.2D, v30.4S, v3.4S
    smaddl x23, w20, w26, x24
    ext v26.16B, v14.16B, v14.16B, #8
    smlal v25.2D, v14.2S, v2.2S
    ext v30.16B, v13.16B, v13.16B, #8
    smaddl x22, w20, w25, x22
    ldp w24, w20, [x3, #40]
    ext v31.16B, v14.16B, v14.16B, #8
    smlal v24.2D, v30.2S, v3.2S
    smlal2 v24.2D, v26.4S, v2.4S
    smaddl x22, w24, w16, x22
    smaddl x24, w24, w25, x23
    smlal2 v25.2D, v14.4S, v1.4S
    lsr x25, x14, #32
    smaddl x22, w20, w25, x22
    smlal v24.2D, v31.2S, v2.2S
    smaddl x20, w20, w16, x24
    ldp w24, w23, [x3, #48]
    ext v29.16B, v15.16B, v15.16B, #8
    smlal v25.2D, v15.2S, v1.2S
    smlal2 v25.2D, v15.4S, v0.4S
    ext v27.16B, v15.16B, v15.16B, #8
    smlal2 v24.2D, v29.4S, v1.4S
    smlal v24.2D, v27.2S, v1.2S
    ext v22.16B, v16.16B, v16.16B, #8
    smaddl x22, w24, w14, x22
    smlal v25.2D, v16.2S, v0.2S
    smaddl x24, w24, w25, x20
    lsr x20, x12, #32
    smlal2 v24.2D, v22.4S, v0.4S
    smaddl x22, w23, w20, x22
    smaddl x24, w23, w14, x24
    smaddl x26, w11, w12, x22
    smaddl x22, w11, w20, x24
    lsr x24, x11, #32
    ext v23.16B, v16.16B, v16.16B, #8
    smlal v24.2D, v23.2S, v0.2S
    smaddl x25, w24, w12, x22
    umov x23, v25.d[0]
    ldr x22, [x3, #960]
    ldr x24, [x3, #1248]
    add x20, x23, x7
    umov x7, v25.d[1]
    add x24, x22, x24
    ldr x22, [x3, #968]
    sub x24, x24, x20
    mov x5, x24
    asr x6, x24, #63
    sub x24, x26, x23
    sub x20, x24, x7
    ldr x24, [x3, #1256]
    add x24, x22, x24
    sub x22, x24, x20
    asr x24, x22, #35
    adds x5, x5, x22, lsl     #29
    adc x6, x6, x24
    umov x23, v24.d[0]
    add x20, x23, x7
    ldr x22, [x3, #976]
    ldr x24, [x3, #1264]
    umov x7, v24.d[1]
    add x24, x22, x24
    sub x22, x24, x20
    sub x24, x25, x23
    adds x5, x5, x22, lsl       #58
    sub x20, x24, x7
    asr x24, x22, #6
    ldr x22, [x3, #984]
    adc x6, x6, x24
    asr x24, x4, #63
    adds x5, x5, x4
    adc x4, x6, x24
    str x5, [x0, #232]
    ldr x24, [x3, #1272]
    add x24, x22, x24
    sub x21, x24, x20
    lsl x5, x21, #23
    asr x6, x21, #41
    smull v25.2D, v9.2S, v8.2S
    smull x21, w8, w13
    lsr x27, x13, #32
    smull x27, w8, w27
    lsr x26, x8, #32
    smull2 v24.2D, v18.4S, v8.4S
    lsr x25, x15, #32
    smaddl x23, w26, w25, x21
    smaddl x20, w26, w13, x27
    lsr x24, x10, #32
    smlal2 v25.2D, v9.4S, v7.4S
    smaddl x22, w10, w15, x23
    smlal v25.2D, v10.2S, v7.2S
    smaddl x20, w10, w25, x20
    lsr x25, x17, #32
    smlal2 v25.2D, v10.4S, v6.4S
    smaddl x22, w24, w25, x22
    smlal v24.2D, v18.2S, v8.2S
    smlal2 v24.2D, v19.4S, v7.4S
    smlal v24.2D, v19.2S, v7.2S
    smaddl x23, w24, w15, x20
    ldp w24, w20, [x3, #16]
    smlal v25.2D, v11.2S, v6.2S
    smaddl x22, w24, w17, x22
    smlal2 v24.2D, v20.4S, v6.4S
    smaddl x24, w24, w25, x23
    ldp w26, w25, [x3, #120]
    ext v30.16B, v13.16B, v13.16B, #8
    smlal2 v25.2D, v11.4S, v5.4S
    smaddl x23, w20, w17, x24
    smlal v24.2D, v20.2S, v6.2S
    smlal v25.2D, v12.2S, v5.2S
    smaddl x22, w20, w25, x22
    ldp w24, w20, [x3, #24]
    smlal2 v24.2D, v21.4S, v5.4S
    smlal2 v25.2D, v12.4S, v4.4S
    smlal v24.2D, v21.2S, v5.2S
    smaddl x22, w24, w26, x22
    smaddl x24, w24, w25, x23
    ldp w19, w25, [x3, #112]
    smaddl x23, w20, w26, x24
    smaddl x22, w20, w25, x22
    ldp w24, w20, [x3, #32]
    smlal v25.2D, v13.2S, v4.2S
    smaddl x22, w24, w19, x22
    smlal2 v24.2D, v30.4S, v4.4S
    smaddl x24, w24, w25, x23
    ext v30.16B, v13.16B, v13.16B, #8
    smlal2 v25.2D, v13.4S, v3.4S
    ldp w26, w25, [x3, #104]
    smaddl x23, w20, w19, x24
    ext v26.16B, v14.16B, v14.16B, #8
    smlal v25.2D, v14.2S, v3.2S
    smlal v24.2D, v30.2S, v4.2S
    ext v31.16B, v14.16B, v14.16B, #8
    smlal2 v25.2D, v14.4S, v2.4S
    smaddl x22, w20, w25, x22
    ldp w24, w20, [x3, #40]
    ext v29.16B, v15.16B, v15.16B, #8
    smlal2 v24.2D, v26.4S, v3.4S
    smlal v24.2D, v31.2S, v3.2S
    smaddl x22, w24, w26, x22
    smaddl x24, w24, w25, x23
    lsr x25, x16, #32
    smaddl x22, w20, w25, x22
    smaddl x20, w20, w26, x24
    ldp w24, w23, [x3, #48]
    smlal v25.2D, v15.2S, v2.2S
    smaddl x22, w24, w16, x22
    smlal2 v24.2D, v29.4S, v2.4S
    smaddl x24, w24, w25, x20
    ext v27.16B, v15.16B, v15.16B, #8
    smlal2 v25.2D, v15.4S, v1.4S
    lsr x20, x14, #32
    smaddl x24, w23, w16, x24
    smaddl x22, w23, w20, x22
    ext v22.16B, v16.16B, v16.16B, #8
    smlal v25.2D, v16.2S, v1.2S
    smaddl x22, w11, w14, x22
    smlal v24.2D, v27.2S, v2.2S
    ext v23.16B, v16.16B, v16.16B, #8
    smlal2 v25.2D, v16.4S, v0.4S
    smaddl x23, w11, w20, x24
    lsr x24, x11, #32
    lsr x20, x12, #32
    smaddl x22, w24, w20, x22
    smlal v25.2D, v17.2S, v0.2S
    smlal2 v24.2D, v22.4S, v1.4S
    smaddl x24, w24, w14, x23
    smlal v24.2D, v23.2S, v1.2S
    ext v23.16B, v17.16B, v17.16B, #8
    smaddl x26, w9, w12, x22
    smlal2 v24.2D, v23.4S, v0.4S
    smaddl x22, w9, w20, x24
    lsr x24, x9, #32
    ext v23.16B, v17.16B, v17.16B, #8
    smlal v24.2D, v23.2S, v0.2S
    smaddl x25, w24, w12, x22
    umov x23, v25.d[0]
    ldr x22, [x3, #992]
    ldr x24, [x3, #1280]
    add x20, x23, x7
    umov x7, v25.d[1]
    add x24, x22, x24
    sub x22, x24, x20
    sub x24, x26, x23
    adds x5, x5, x22, lsl       #52
    sub x20, x24, x7
    asr x24, x22, #12
    ldr x22, [x3, #1000]
    adc x6, x6, x24
    asr x24, x4, #63
    adds x5, x5, x4
    adc x4, x6, x24
    str x5, [x0, #240]
    ldr x24, [x3, #1288]
    add x24, x22, x24
    sub x24, x24, x20
    lsl x5, x24, #17
    asr x6, x24, #47
    umov x23, v24.d[0]
    add x20, x23, x7
    ldr x22, [x3, #1008]
    ldr x24, [x3, #1296]
    umov x7, v24.d[1]
    add x24, x22, x24
    sub x22, x24, x20
    sub x24, x25, x23
    adds x5, x5, x22, lsl       #46
    sub x20, x24, x7
    asr x24, x22, #18
    ldr x22, [x3, #1016]
    adc x6, x6, x24
    asr x24, x4, #63
    adds x5, x5, x4
    adc x4, x6, x24
    str x5, [x0, #248]
    ldr x24, [x3, #1304]
    add x24, x22, x24
    sub x21, x24, x20
    lsl x5, x21, #11
    asr x6, x21, #53
    lsr x21, x8, #32
    smull2 v24.2D, v9.4S, v8.4S
    lsr x28, x13, #32
    smull x21, w21, w28
    smull2 v25.2D, v19.4S, v8.4S
    lsr x25, x10, #32
    smaddl x27, w10, w13, x21
    ldp w24, w26, [x3, #16]
    smlal v24.2D, v10.2S, v8.2S
    smull x21, w10, w28
    lsr x28, x15, #32
    smlal2 v24.2D, v10.4S, v7.4S
    smaddl x23, w25, w28, x27
    smlal v24.2D, v11.2S, v7.2S
    smaddl x20, w25, w13, x21
    smlal v25.2D, v19.2S, v8.2S
    smaddl x19, w24, w15, x23
    smlal2 v25.2D, v20.4S, v7.4S
    smaddl x27, w24, w28, x20
    smlal2 v24.2D, v11.4S, v6.4S
    lsr x22, x17, #32
    smaddl x28, w26, w22, x19
    smlal v25.2D, v20.2S, v7.2S
    smaddl x24, w26, w15, x27
    ldp w27, w21, [x3, #24]
    smlal v24.2D, v12.2S, v6.2S
    smlal2 v24.2D, v12.4S, v5.4S
    smlal2 v25.2D, v21.4S, v6.4S
    ext v30.16B, v13.16B, v13.16B, #8
    smlal v24.2D, v13.2S, v5.2S
    smaddl x20, w27, w17, x28
    smlal2 v24.2D, v13.4S, v4.4S
    ldp w19, w28, [x3, #120]
    smaddl x23, w27, w22, x24
    smlal v25.2D, v21.2S, v6.2S
    smaddl x26, w21, w17, x23
    ldp w25, w23, [x3, #32]
    smlal2 v25.2D, v30.4S, v5.4S
    ext v30.16B, v13.16B, v13.16B, #8
    smaddl x24, w21, w28, x20
    smaddl x21, w25, w19, x24
    smaddl x27, w25, w28, x26
    ldp w20, w24, [x3, #112]
    smaddl x26, w23, w24, x21
    smlal v25.2D, v30.2S, v5.2S
    smaddl x21, w23, w19, x27
    ldp w25, w23, [x3, #40]
    ext v28.16B, v14.16B, v14.16B, #8
    smlal v24.2D, v14.2S, v4.2S
    smaddl x19, w25, w20, x26
    smaddl x25, w25, w24, x21
    ext v30.16B, v14.16B, v14.16B, #8
    smlal2 v24.2D, v14.4S, v3.4S
    ldp w22, w27, [x3, #104]
    smlal2 v25.2D, v28.4S, v4.4S
    ext v31.16B, v15.16B, v15.16B, #8
    smaddl x25, w23, w20, x25
    ldp w20, w28, [x3, #48]
    smlal v25.2D, v30.2S, v4.2S
    smlal2 v25.2D, v31.4S, v3.4S
    ext v31.16B, v15.16B, v15.16B, #8
    smaddl x26, w23, w27, x19
    smlal v24.2D, v15.2S, v3.2S
    smaddl x24, w20, w22, x26
    smlal2 v24.2D, v15.4S, v2.4S
    smaddl x20, w20, w27, x25
    lsr x23, x16, #32
    smaddl x19, w28, w23, x24
    smlal v25.2D, v31.2S, v3.2S
    smaddl x27, w28, w22, x20
    ext v28.16B, v16.16B, v16.16B, #8
    smlal v24.2D, v16.2S, v2.2S
    smaddl x20, w11, w16, x19
    lsr x26, x11, #32
    ext v27.16B, v16.16B, v16.16B, #8
    smlal2 v25.2D, v28.4S, v2.4S
    smaddl x19, w11, w23, x27
    lsr x27, x14, #32
    ext v29.16B, v17.16B, v17.16B, #8
    smlal2 v24.2D, v16.4S, v1.4S
    smaddl x24, w26, w27, x20
    lsr x23, x9, #32
    ext v22.16B, v17.16B, v17.16B, #8
    smlal v25.2D, v27.2S, v2.2S
    smaddl x26, w26, w16, x19
    smlal v24.2D, v17.2S, v1.2S
    smaddl x28, w9, w14, x24
    smlal2 v25.2D, v29.4S, v1.4S
    smaddl x20, w9, w27, x26
    smlal2 v24.2D, v17.4S, v0.4S
    lsr x26, x12, #32
    smaddl x24, w23, w26, x28
    smlal v25.2D, v22.2S, v1.2S
    smaddl x19, w23, w14, x20
    umov x27, v24.d[0]
    add x22, x27, x7
    ldr x26, [x3, #1600]
    ldr x23, [x3, #1024]
    umov x7, v24.d[1]
    sub x27, x24, x27
    add x23, x26, x23
    ldr x26, [x3, #1608]
    sub x28, x23, x22
    ldr x23, [x3, #1032]
    asr x22, x4, #63
    asr x21, x28, #24
    adds x5, x5, x28, lsl       #40
    sub x27, x27, x7
    adc x6, x6, x21
    adds x5, x5, x4
    adc x4, x6, x22
    str x5, [x0, #256]
    add x21, x26, x23
    sub x26, x21, x27
    lsl x5, x26, #5
    asr x6, x26, #59
    umov x21, v25.d[0]
    add x28, x21, x7
    ldr x25, [x3, #1616]
    ldr x27, [x3, #1040]
    umov x7, v25.d[1]
    sub x19, x19, x21
    ldr x20, [x3, #1624]
    add x25, x25, x27
    sub x28, x25, x28
    asr x27, x28, #30
    adds x5, x5, x28, lsl       #34
    ldr x28, [x3, #1048]
    sub x25, x19, x7
    adc x6, x6, x27
    add x28, x20, x28
    sub x24, x28, x25
    asr x23, x24, #1
    adds x5, x5, x24, lsl       #63
    asr x28, x4, #63
    adc x6, x6, x23
    adds x5, x5, x4
    adc x4, x6, x28
    str x5, [x0, #264]
    lsr x21, x10, #32
    smull2 v24.2D, v10.4S, v8.4S
    lsr x28, x13, #32
    ldp w22, w27, [x3, #16]
    smull x21, w21, w28
    smull2 v25.2D, v20.4S, v8.4S
    smlal v24.2D, v11.2S, v8.2S
    smull x26, w22, w28
    lsr x28, x15, #32
    smlal2 v24.2D, v11.4S, v7.4S
    smaddl x19, w22, w13, x21
    smaddl x23, w27, w13, x26
    smlal v25.2D, v20.2S, v8.2S
    smaddl x20, w27, w28, x19
    ldp w26, w27, [x3, #24]
    smlal v24.2D, v12.2S, v7.2S
    smaddl x19, w26, w15, x20
    smlal2 v25.2D, v21.4S, v7.4S
    smaddl x21, w26, w28, x23
    smlal2 v24.2D, v12.4S, v6.4S
    lsr x26, x17, #32
    smaddl x28, w27, w26, x19
    smlal v25.2D, v21.2S, v7.2S
    smaddl x24, w27, w15, x21
    ldp w27, w25, [x3, #32]
    ext v30.16B, v13.16B, v13.16B, #8
    smlal v24.2D, v13.2S, v6.2S
    smlal2 v25.2D, v30.4S, v6.4S
    ext v30.16B, v13.16B, v13.16B, #8
    smlal2 v24.2D, v13.4S, v5.4S
    smaddl x22, w27, w17, x28
    smlal v25.2D, v30.2S, v6.2S
    ext v30.16B, v14.16B, v14.16B, #8
    smaddl x28, w27, w26, x24
    ldp w21, w26, [x3, #120]
    smlal v24.2D, v14.2S, v5.2S
    smaddl x19, w25, w17, x28
    smaddl x20, w25, w26, x22
    ldp w23, w22, [x3, #40]
    smaddl x25, w23, w21, x20
    smlal2 v25.2D, v30.4S, v5.4S
    smaddl x23, w23, w26, x19
    ext v28.16B, v14.16B, v14.16B, #8
    smlal2 v24.2D, v14.4S, v4.4S
    ldp w24, w28, [x3, #112]
    ext v29.16B, v16.16B, v16.16B, #8
    smlal v25.2D, v28.2S, v5.2S
    ext v30.16B, v15.16B, v15.16B, #8
    smlal v24.2D, v15.2S, v4.2S
    ext v28.16B, v15.16B, v15.16B, #8
    smlal2 v24.2D, v15.4S, v3.4S
    smlal2 v25.2D, v30.4S, v4.4S
    smaddl x19, w22, w28, x25
    smlal v25.2D, v28.2S, v4.2S
    smaddl x25, w22, w21, x23
    ldp w22, w20, [x3, #48]
    smaddl x21, w22, w24, x19
    smaddl x22, w22, w28, x25
    ldp w27, w25, [x3, #104]
    smaddl x23, w20, w25, x21
    smaddl x21, w20, w24, x22
    smlal v24.2D, v16.2S, v3.2S
    smaddl x28, w11, w27, x23
    smlal2 v25.2D, v29.4S, v3.4S
    smaddl x19, w11, w25, x21
    lsr x23, x11, #32
    ext v31.16B, v16.16B, v16.16B, #8
    smlal2 v24.2D, v16.4S, v2.4S
    lsr x26, x16, #32
    smaddl x22, w23, w26, x28
    smlal v24.2D, v17.2S, v2.2S
    ext v29.16B, v17.16B, v17.16B, #8
    smlal v25.2D, v31.2S, v3.2S
    smaddl x20, w9, w16, x22
    smlal2 v25.2D, v29.4S, v2.4S
    ext v30.16B, v17.16B, v17.16B, #8
    smaddl x21, w23, w27, x19
    smaddl x27, w9, w26, x21
    lsr x21, x9, #32
    smlal2 v24.2D, v17.4S, v1.4S
    lsr x26, x14, #32
    smaddl x28, w21, w26, x20
    smlal v25.2D, v30.2S, v2.2S
    smaddl x26, w21, w16, x27
    umov x22, v24.d[0]
    add x24, x22, x7
    ldr x19, [x3, #1632]
    ldr x23, [x3, #1056]
    ldr x20, [x3, #1640]
    ldr x25, [x3, #1064]
    umov x7, v24.d[1]
    sub x28, x28, x22
    add x19, x19, x23
    sub x24, x19, x24
    sub x19, x28, x7
    add x28, x20, x25
    lsl x5, x24, #28
    sub x21, x28, x19
    asr x6, x24, #36
    asr x28, x21, #7
    adds x5, x5, x21, lsl       #57
    asr x25, x4, #63
    adc x6, x6, x28
    adds x5, x5, x4
    adc x4, x6, x25
    str x5, [x0, #272]
    umov x23, v25.d[0]
    add x28, x23, x7
    ldr x21, [x3, #1648]
    ldr x20, [x3, #1072]
    sub x25, x26, x23
    ldr x26, [x3, #1656]
    ldr x23, [x3, #1080]
    umov x7, v25.d[1]
    add x24, x21, x20
    sub x21, x25, x7
    sub x22, x24, x28
    add x27, x26, x23
    lsl x5, x22, #22
    sub x26, x27, x21
    asr x6, x22, #42
    adds x5, x5, x26, lsl       #51
    asr x20, x26, #13
    adc x6, x6, x20
    asr x20, x4, #63
    adds x5, x5, x4
    adc x4, x6, x20
    str x5, [x0, #280]
    ldp w21, w28, [x3, #16]
    smull2 v24.2D, v11.4S, v8.4S
    lsr x19, x13, #32
    ldp w27, w26, [x3, #24]
    smull2 v25.2D, v21.4S, v8.4S
    ext v30.16B, v13.16B, v13.16B, #8
    smull x21, w28, w19
    smlal v24.2D, v12.2S, v8.2S
    smlal2 v24.2D, v12.4S, v7.4S
    smull x28, w27, w19
    lsr x19, x15, #32
    smaddl x25, w27, w13, x21
    smlal v25.2D, v21.2S, v8.2S
    smaddl x20, w26, w19, x25
    smaddl x28, w26, w13, x28
    ldp w26, w27, [x3, #32]
    smlal v24.2D, v13.2S, v7.2S
    smaddl x23, w26, w15, x20
    smlal2 v25.2D, v30.4S, v7.4S
    smaddl x24, w26, w19, x28
    ext v30.16B, v13.16B, v13.16B, #8
    smlal2 v24.2D, v13.4S, v6.4S
    smaddl x20, w27, w15, x24
    ldp w24, w26, [x3, #40]
    lsr x19, x17, #32
    smlal v24.2D, v14.2S, v6.2S
    ext v26.16B, v14.16B, v14.16B, #8
    smlal v25.2D, v30.2S, v7.2S
    smaddl x21, w27, w19, x23
    smlal2 v25.2D, v26.4S, v6.4S
    ext v26.16B, v14.16B, v14.16B, #8
    smaddl x27, w24, w17, x21
    smlal2 v24.2D, v14.4S, v5.4S
    smaddl x23, w24, w19, x20
    ldp w24, w20, [x3, #120]
    smaddl x28, w26, w20, x27
    smlal v25.2D, v26.2S, v6.2S
    smaddl x19, w26, w17, x23
    ldp w27, w26, [x3, #48]
    ext v30.16B, v15.16B, v15.16B, #8
    smlal v24.2D, v15.2S, v5.2S
    smaddl x28, w27, w24, x28
    ldp w22, w25, [x3, #112]
    ext v26.16B, v15.16B, v15.16B, #8
    smlal2 v24.2D, v15.4S, v4.4S
    smaddl x23, w27, w20, x19
    smaddl x19, w26, w24, x23
    ext v31.16B, v16.16B, v16.16B, #8
    smlal v24.2D, v16.2S, v4.2S
    smlal2 v25.2D, v30.4S, v5.4S
    smlal v25.2D, v26.2S, v5.2S
    smaddl x27, w26, w25, x28
    smaddl x28, w11, w22, x27
    smlal2 v25.2D, v31.4S, v4.4S
    smaddl x20, w11, w25, x19
    lsr x19, x11, #32
    ext v27.16B, v16.16B, v16.16B, #8
    smlal2 v24.2D, v16.4S, v3.4S
    ldp w21, w23, [x3, #104]
    smaddl x24, w19, w23, x28
    smaddl x26, w19, w22, x20
    ext v26.16B, v17.16B, v17.16B, #8
    smlal v24.2D, v17.2S, v3.2S
    smaddl x19, w9, w21, x24
    smlal2 v24.2D, v17.4S, v2.4S
    lsr x22, x9, #32
    smlal v25.2D, v27.2S, v4.2S
    smaddl x28, w9, w23, x26
    lsr x26, x16, #32
    ext v27.16B, v17.16B, v17.16B, #8
    smlal2 v25.2D, v26.4S, v3.4S
    smaddl x21, w22, w21, x28
    smaddl x24, w22, w26, x19
    smlal v25.2D, v27.2S, v3.2S
    umov x19, v24.d[0]
    add x28, x19, x7
    ldr x27, [x3, #1664]
    ldr x23, [x3, #1088]
    add x25, x27, x23
    sub x27, x25, x28
    umov x7, v24.d[1]
    sub x22, x24, x19
    ldr x26, [x3, #1672]
    ldr x28, [x3, #1096]
    lsl x5, x27, #16
    asr x6, x27, #48
    sub x24, x22, x7
    asr x22, x4, #63
    add x25, x26, x28
    sub x27, x25, x24
    asr x24, x27, #19
    adds x5, x5, x27, lsl       #45
    adc x6, x6, x24
    adds x5, x5, x4
    adc x4, x6, x22
    str x5, [x0, #288]
    umov x26, v25.d[0]
    add x23, x26, x7
    ldr x25, [x3, #1680]
    ldr x28, [x3, #1104]
    add x25, x25, x28
    sub x21, x21, x26
    ldr x26, [x3, #1688]
    ldr x28, [x3, #1112]
    sub x27, x25, x23
    umov x7, v25.d[1]
    lsl x5, x27, #10
    asr x6, x27, #54
    sub x24, x21, x7
    asr x21, x4, #63
    add x28, x26, x28
    sub x23, x28, x24
    asr x24, x23, #25
    adds x5, x5, x23, lsl       #39
    adc x6, x6, x24
    adds x5, x5, x4
    adc x4, x6, x21
    str x5, [x0, #296]
    ldp w21, w28, [x3, #24]
    smull2 v24.2D, v12.4S, v8.4S
    lsr x21, x13, #32
    ldp w24, w19, [x3, #32]
    ext v25.16B, v13.16B, v13.16B, #8
    ext v30.16B, v13.16B, v13.16B, #8
    lsr x25, x15, #32
    smull2 v25.2D, v25.4S, v8.4S
    smull x27, w28, w21
    smlal v24.2D, v13.2S, v8.2S
    smlal2 v24.2D, v13.4S, v7.4S
    smull x23, w24, w21
    smaddl x26, w24, w13, x27
    smaddl x22, w19, w25, x26
    smlal v25.2D, v30.2S, v8.2S
    smaddl x23, w19, w13, x23
    ldp w24, w20, [x3, #40]
    ext v26.16B, v14.16B, v14.16B, #8
    smlal v24.2D, v14.2S, v7.2S
    smaddl x22, w24, w15, x22
    ext v31.16B, v14.16B, v14.16B, #8
    smlal2 v24.2D, v14.4S, v6.4S
    smaddl x24, w24, w25, x23
    lsr x25, x17, #32
    smlal2 v25.2D, v26.4S, v7.4S
    smaddl x22, w20, w25, x22
    ext v29.16B, v15.16B, v15.16B, #8
    smlal v24.2D, v15.2S, v6.2S
    smaddl x20, w20, w15, x24
    ldp w24, w23, [x3, #48]
    smlal v25.2D, v31.2S, v7.2S
    smaddl x22, w24, w17, x22
    smlal2 v25.2D, v29.4S, v6.4S
    smaddl x24, w24, w25, x20
    ext v27.16B, v15.16B, v15.16B, #8
    smlal2 v24.2D, v15.4S, v5.4S
    ldp w25, w20, [x3, #120]
    smaddl x24, w23, w17, x24
    ext v22.16B, v16.16B, v16.16B, #8
    smlal v24.2D, v16.2S, v5.2S
    smlal v25.2D, v27.2S, v6.2S
    ext v23.16B, v16.16B, v16.16B, #8
    smlal2 v24.2D, v16.4S, v4.4S
    smaddl x22, w23, w20, x22
    smlal2 v25.2D, v22.4S, v5.4S
    smaddl x22, w11, w25, x22
    smaddl x23, w11, w20, x24
    lsr x24, x11, #32
    ldp w19, w20, [x3, #112]
    smaddl x22, w24, w20, x22
    smlal v25.2D, v23.2S, v5.2S
    smaddl x24, w24, w25, x23
    ext v23.16B, v17.16B, v17.16B, #8
    smlal v24.2D, v17.2S, v4.2S
    smaddl x25, w9, w19, x22
    smlal2 v25.2D, v23.4S, v4.4S
    ext v23.16B, v17.16B, v17.16B, #8
    smaddl x23, w9, w20, x24
    ldp w22, w24, [x3, #104]
    lsr x20, x9, #32
    smlal2 v24.2D, v17.4S, v3.4S
    smlal v25.2D, v23.2S, v4.2S
    ldr x22, [x3, #1696]
    smaddl x26, w20, w24, x25
    smaddl x25, w20, w19, x23
    umov x23, v24.d[0]
    add x20, x23, x7
    ldr x24, [x3, #1120]
    add x24, x22, x24
    sub x24, x24, x20
    lsl x5, x24, #4
    asr x6, x24, #60
    umov x7, v24.d[1]
    sub x24, x26, x23
    ldr x22, [x3, #1704]
    sub x20, x24, x7
    ldr x24, [x3, #1128]
    umov x23, v25.d[0]
    add x24, x22, x24
    sub x22, x24, x20
    asr x24, x22, #31
    adds x5, x5, x22, lsl       #33
    ldr x22, [x3, #1712]
    add x20, x23, x7
    adc x6, x6, x24
    ldr x24, [x3, #1136]
    add x24, x22, x24
    sub x22, x24, x20
    asr x24, x22, #2
    adds x5, x5, x22, lsl       #62
    umov x7, v25.d[1]
    ldr x22, [x3, #1720]
    adc x6, x6, x24
    asr x24, x4, #63
    adds x5, x5, x4
    adc x4, x6, x24
    str x5, [x0, #304]
    sub x24, x25, x23
    sub x20, x24, x7
    ldr x24, [x3, #1144]
    add x24, x22, x24
    sub x24, x24, x20
    lsl x5, x24, #27
    asr x6, x24, #37
    ldp w21, w28, [x3, #32]
    smull2 v24.2D, v13.4S, v8.4S
    lsr x21, x13, #32
    ldp w19, w26, [x3, #40]
    ext v25.16B, v14.16B, v14.16B, #8
    ext v30.16B, v14.16B, v14.16B, #8
    smull2 v25.2D, v25.4S, v8.4S
    smull x28, w28, w21
    smlal v24.2D, v14.2S, v8.2S
    smlal2 v24.2D, v14.4S, v7.4S
    smaddl x28, w19, w13, x28
    smull x19, w19, w21
    lsr x21, x15, #32
    smaddl x27, w26, w21, x28
    smlal v25.2D, v30.2S, v8.2S
    smaddl x26, w26, w13, x19
    ldp w23, w20, [x3, #48]
    ext v28.16B, v15.16B, v15.16B, #8
    smlal v24.2D, v15.2S, v7.2S
    ext v30.16B, v15.16B, v15.16B, #8
    smlal2 v24.2D, v15.4S, v6.4S
    smlal2 v25.2D, v28.4S, v7.4S
    ext v31.16B, v16.16B, v16.16B, #8
    smlal v25.2D, v30.2S, v7.2S
    smaddl x24, w23, w15, x27
    smaddl x21, w23, w21, x26
    lsr x23, x17, #32
    smaddl x25, w20, w23, x24
    smaddl x27, w20, w15, x21
    smlal v24.2D, v16.2S, v6.2S
    smaddl x24, w11, w17, x25
    smlal2 v25.2D, v31.4S, v6.4S
    smaddl x20, w11, w23, x27
    lsr x23, x11, #32
    ext v29.16B, v16.16B, v16.16B, #8
    smlal2 v24.2D, v16.4S, v5.4S
    ldp w22, w26, [x3, #120]
    smlal v24.2D, v17.2S, v5.2S
    smaddl x27, w23, w17, x20
    ext v26.16B, v17.16B, v17.16B, #8
    smlal v25.2D, v29.2S, v6.2S
    smlal2 v25.2D, v26.4S, v5.4S
    smaddl x19, w23, w26, x24
    smaddl x21, w9, w22, x19
    smaddl x28, w9, w26, x27
    lsr x27, x9, #32
    ext v31.16B, v17.16B, v17.16B, #8
    smlal2 v24.2D, v17.4S, v4.4S
    ldp w24, w19, [x3, #112]
    smaddl x26, w27, w19, x21
    smlal v25.2D, v31.2S, v5.2S
    ldr x24, [x3, #1728]
    ldr x23, [x3, #1152]
    smaddl x21, w27, w22, x28
    umov x22, v24.d[0]
    add x25, x22, x7
    add x28, x24, x23
    sub x23, x28, x25
    asr x27, x23, #8
    adds x5, x5, x23, lsl       #56
    adc x6, x6, x27
    asr x27, x4, #63
    adds x5, x5, x4
    adc x4, x6, x27
    str x5, [x0, #312]
    umov x7, v24.d[1]
    sub x19, x26, x22
    ldr x25, [x3, #1160]
    ldr x22, [x3, #1736]
    sub x19, x19, x7
    add x26, x22, x25
    ldr x25, [x3, #1168]
    sub x20, x26, x19
    ldr x26, [x3, #1744]
    lsl x5, x20, #21
    asr x6, x20, #43
    umov x20, v25.d[0]
    add x28, x20, x7
    add x27, x26, x25
    sub x26, x27, x28
    asr x25, x26, #14
    adds x5, x5, x26, lsl     #50
    adc x6, x6, x25
    ldr x27, [x3, #1752]
    ldr x28, [x3, #1176]
    adds x5, x5, x4
    str x5, [x0, #320]
    umov x7, v25.d[1]
    asr x23, x4, #63
    adc x4, x6, x23
    sub x23, x21, x20
    sub x23, x23, x7
    add x19, x27, x28
    sub x24, x19, x23
    lsl x5, x24, #15
    asr x6, x24, #49
    ldp w21, w28, [x3, #40]
    smull2 v24.2D, v14.4S, v8.4S
    lsr x27, x13, #32
    ldp w24, w26, [x3, #48]
    ext v25.16B, v15.16B, v15.16B, #8
    ext v30.16B, v15.16B, v15.16B, #8
    smull2 v25.2D, v25.4S, v8.4S
    smull x19, w28, w27
    smlal v24.2D, v15.2S, v8.2S
    smull x23, w24, w27
    smaddl x25, w24, w13, x19
    smlal2 v24.2D, v15.4S, v7.4S
    lsr x20, x15, #32
    smaddl x22, w26, w20, x25
    smlal v25.2D, v30.2S, v8.2S
    smaddl x24, w26, w13, x23
    ext v26.16B, v16.16B, v16.16B, #8
    smaddl x22, w11, w15, x22
    smlal v24.2D, v16.2S, v7.2S
    ext v31.16B, v16.16B, v16.16B, #8
    smlal2 v25.2D, v26.4S, v7.4S
    smaddl x23, w11, w20, x24
    lsr x20, x17, #32
    lsr x24, x11, #32
    smlal2 v24.2D, v16.4S, v6.4S
    smaddl x22, w24, w20, x22
    smlal v25.2D, v31.2S, v7.2S
    smaddl x24, w24, w15, x23
    ext v29.16B, v17.16B, v17.16B, #8
    smlal v24.2D, v17.2S, v6.2S
    smaddl x25, w9, w17, x22
    smaddl x23, w9, w20, x24
    ext v27.16B, v17.16B, v17.16B, #8
    smlal2 v24.2D, v17.4S, v5.4S
    ldp w22, w24, [x3, #120]
    smlal2 v25.2D, v29.4S, v6.4S
    lsr x20, x9, #32
    smlal v25.2D, v27.2S, v6.2S
    smaddl x26, w20, w24, x25
    smaddl x25, w20, w17, x23
    umov x23, v24.d[0]
    add x20, x23, x7
    ldr x22, [x3, #1760]
    ldr x24, [x3, #1184]
    umov x7, v24.d[1]
    add x24, x22, x24
    sub x22, x24, x20
    asr x24, x22, #20
    adds x5, x5, x22, lsl       #44
    adc x6, x6, x24
    asr x24, x4, #63
    adds x5, x5, x4
    adc x4, x6, x24
    str x5, [x0, #328]
    sub x24, x26, x23
    sub x20, x24, x7
    ldr x22, [x3, #1768]
    ldr x24, [x3, #1192]
    umov x23, v25.d[0]
    add x24, x22, x24
    ldr x22, [x3, #1776]
    sub x24, x24, x20
    lsl x5, x24, #9
    asr x6, x24, #55
    ldr x24, [x3, #1200]
    add x20, x23, x7
    add x24, x22, x24
    sub x22, x24, x20
    asr x24, x22, #26
    adds x5, x5, x22, lsl     #38
    adc x6, x6, x24
    asr x24, x4, #63
    adds x5, x5, x4
    umov x7, v25.d[1]
    adc x4, x6, x24
    sub x24, x25, x23
    str x5, [x0, #336]
    ldr x22, [x3, #1784]
    sub x20, x24, x7
    ldr x24, [x3, #1208]
    add x24, x22, x24
    sub x24, x24, x20
    lsl x5, x24, #3
    asr x6, x24, #61
    ldp w21, w28, [x3, #48]
    smull2 v24.2D, v15.4S, v8.4S
    lsr x27, x13, #32
    ext v30.16B, v16.16B, v16.16B, #8
    smull x26, w11, w27
    lsr x25, x11, #32
    smull2 v25.2D, v30.4S, v8.4S
    smull x21, w28, w27
    smlal v24.2D, v16.2S, v8.2S
    smaddl x28, w11, w13, x21
    ext v30.16B, v16.16B, v16.16B, #8
    smlal2 v24.2D, v16.4S, v7.4S
    lsr x19, x15, #32
    ext v26.16B, v17.16B, v17.16B, #8
    smlal v25.2D, v30.2S, v8.2S
    smaddl x26, w25, w13, x26
    smaddl x28, w25, w19, x28
    smlal v24.2D, v17.2S, v7.2S
    smaddl x23, w9, w15, x28
    lsr x28, x9, #32
    smlal2 v25.2D, v26.4S, v7.4S
    smaddl x27, w9, w19, x26
    ext v28.16B, v17.16B, v17.16B, #8
    smlal2 v24.2D, v17.4S, v6.4S
    lsr x24, x17, #32
    smaddl x20, w28, w24, x23
    smlal v25.2D, v28.2S, v7.2S
    ldr x21, [x3, #1792]
    ldr x25, [x3, #1216]
    smaddl x26, w28, w15, x27
    umov x28, v24.d[0]
    add x27, x28, x7
    add x23, x21, x25
    sub x24, x23, x27
    asr x22, x24, #32
    adds x5, x5, x24, lsl     #32
    adc x6, x6, x22
    umov x7, v24.d[1]
    ldr x24, [x3, #1224]
    ldr x25, [x3, #1800]
    add x27, x25, x24
    sub x24, x20, x28
    sub x28, x24, x7
    sub x22, x27, x28
    asr x20, x22, #3
    adds x5, x5, x22, lsl       #61
    adc x6, x6, x20
    asr x20, x4, #63
    adds x5, x5, x4
    adc x4, x6, x20
    str x5, [x0, #344]
    umov x23, v25.d[0]
    ldr x24, [x3, #1232]
    ldr x21, [x3, #1808]
    add x20, x23, x7
    add x24, x21, x24
    sub x22, x24, x20
    lsl x5, x22, #26
    asr x6, x22, #38
    umov x7, v25.d[1]
    sub x24, x26, x23
    sub x20, x24, x7
    ldr x24, [x3, #1816]
    ldr x26, [x3, #1240]
    add x25, x24, x26
    sub x21, x25, x20
    asr x25, x21, #9
    adds x5, x5, x21, lsl       #55
    asr x21, x4, #63
    adc x6, x6, x25
    adds x5, x5, x4
    adc x4, x6, x21
    str x5, [x0, #352]
    lsr x21, x11, #32
    smull2 v24.2D, v16.4S, v8.4S
    lsr x28, x13, #32
    ext v30.16B, v17.16B, v17.16B, #8
    smull x21, w21, w28
    smull2 v25.2D, v30.4S, v8.4S
    smaddl x27, w9, w13, x21
    smlal v24.2D, v17.2S, v8.2S
    smull x28, w9, w28
    lsr x25, x9, #32
    ext v28.16B, v17.16B, v17.16B, #8
    smlal2 v24.2D, v17.4S, v7.4S
    lsr x23, x15, #32
    smaddl x21, w25, w23, x27
    smlal v25.2D, v28.2S, v8.2S
    smaddl x27, w25, w13, x28
    umov x26, v24.d[0]
    add x28, x26, x7
    ldr x19, [x3, #1824]
    ldr x20, [x3, #1248]
    add x20, x19, x20
    umov x7, v24.d[1]
    sub x22, x21, x26
    ldr x24, [x3, #1832]
    sub x20, x20, x28
    lsl x5, x20, #20
    asr x6, x20, #44
    sub x25, x22, x7
    ldr x26, [x3, #1256]
    add x22, x24, x26
    sub x21, x22, x25
    asr x28, x21, #15
    adds x5, x5, x21, lsl       #49
    asr x19, x4, #63
    umov x24, v25.d[0]
    adc x6, x6, x28
    adds x5, x5, x4
    adc x4, x6, x19
    str x5, [x0, #360]
    add x26, x24, x7
    ldr x19, [x3, #1840]
    ldr x23, [x3, #1264]
    umov x7, v25.d[1]
    sub x25, x27, x24
    add x28, x19, x23
    sub x19, x28, x26
    sub x26, x25, x7
    asr x6, x19, #50
    lsl x5, x19, #14
    ldr x27, [x3, #1848]
    ldr x20, [x3, #1272]
    add x23, x27, x20
    sub x25, x23, x26
    asr x23, x4, #63
    asr x28, x25, #21
    adds x5, x5, x25, lsl       #43
    adc x6, x6, x28
    adds x5, x5, x4
    adc x4, x6, x23
    str x5, [x0, #368]
    lsr x21, x9, #32
    smull2 v24.2D, v17.4S, v8.4S
    lsr x28, x13, #32
    smull x27, w21, w28
    umov x28, v24.d[0]
    ldr x25, [x3, #1856]
    ldr x19, [x3, #1280]
    add x26, x28, x7
    add x22, x25, x19
    sub x26, x22, x26
    lsl x5, x26, #8
    asr x6, x26, #56
    umov x7, v24.d[1]
    sub x19, x27, x28
    ldr x28, [x3, #1864]
    ldr x23, [x3, #1288]
    sub x20, x19, x7
    add x23, x28, x23
    sub x20, x23, x20
    adds x5, x5, x20, lsl       #37
    asr x28, x20, #27
    adc x6, x6, x28
    asr x21, x4, #63
    adds x5, x5, x4
    adc x4, x6, x21
    str x5, [x0, #376]
    ldr x21, [x3, #1872]
    ldr x28, [x3, #1296]
    add x19, x21, x28
    sub x21, x19, x7
    lsl x5, x21, #2
    asr x6, x21, #62
    ldr x21, [x3, #1592]
    asr x28, x21, #33
    adds x5, x5, x21, lsl       #31
    adc x6, x6, x28
    ldr x28, [x3, #1600]
    asr x27, x28, #4
    adds x5, x5, x28, lsl     #60
    adc x6, x6, x27
    asr x25, x4, #63
    adds x5, x5, x4
    ldr x23, [x3, #1608]
    adc x4, x6, x25
    str x5, [x0, #384]
    lsl x5, x23, #25
    asr x6, x23, #39
    ldr x19, [x3, #1616]
    asr x27, x4, #63
    asr x25, x19, #10
    adds x5, x5, x19, lsl       #54
    adc x6, x6, x25
    adds x5, x5, x4
    adc x4, x6, x27
    str x5, [x0, #392]
    ldr x23, [x3, #1624]
    ldr x27, [x3, #1632]
    lsl x5, x23, #19
    asr x6, x23, #45
    asr x26, x27, #16
    adds x5, x5, x27, lsl       #48
    adc x6, x6, x26
    asr x27, x4, #63
    adds x5, x5, x4
    ldr x23, [x3, #1640]
    adc x4, x6, x27
    str x5, [x0, #400]
    lsl x5, x23, #13
    asr x6, x23, #51
    ldr x21, [x3, #1648]
    asr x22, x21, #22
    adds x5, x5, x21, lsl       #42
    asr x21, x4, #63
    adc x6, x6, x22
    adds x5, x5, x4
    adc x4, x6, x21
    str x5, [x0, #408]
    ldr x21, [x3, #1656]
    lsl x5, x21, #7
    asr x6, x21, #57
    ldr x21, [x3, #1664]
    asr x28, x21, #28
    adds x5, x5, x21, lsl     #36
    adc x6, x6, x28
    asr x28, x4, #63
    adds x5, x5, x4
    ldr x27, [x3, #1672]
    adc x4, x6, x28
    str x5, [x0, #416]
    lsl x5, x27, #1
    asr x6, x27, #63
    ldr x21, [x3, #1680]
    ldr x20, [x3, #1688]
    asr x25, x21, #34
    adds x5, x5, x21, lsl       #30
    adc x6, x6, x25
    asr x28, x20, #5
    adds x5, x5, x20, lsl       #59
    asr x22, x4, #63
    adc x6, x6, x28
    adds x5, x5, x4
    adc x4, x6, x22
    str x5, [x0, #424]
    ldr x25, [x3, #1696]
    lsl x5, x25, #24
    asr x6, x25, #40
    ldr x22, [x3, #1704]
    asr x21, x22, #11
    adds x5, x5, x22, lsl       #53
    adc x6, x6, x21
    asr x22, x4, #63
    adds x5, x5, x4
    ldr x27, [x3, #1712]
    adc x4, x6, x22
    str x5, [x0, #432]
    lsl x5, x27, #18
    asr x6, x27, #46
    ldr x21, [x3, #1720]
    asr x28, x21, #17
    adds x5, x5, x21, lsl       #47
    adc x6, x6, x28
    asr x28, x4, #63
    adds x5, x5, x4
    adc x4, x6, x28
    str x5, [x0, #440]
    ldr x27, [x3, #1728]
    ldr x25, [x3, #1736]
    lsl x5, x27, #12
    asr x6, x27, #52
    asr x23, x25, #23
    adds x5, x5, x25, lsl       #41
    adc x6, x6, x23
    asr x19, x4, #63
    adds x5, x5, x4
    ldr x25, [x3, #1744]
    adc x4, x6, x19
    str x5, [x0, #448]
    lsl x5, x25, #6
    asr x6, x25, #58
    ldr x27, [x3, #1752]
    asr x23, x27, #29
    adds x5, x5, x27, lsl       #35
    asr x27, x4, #63
    adc x6, x6, x23
    adds x5, x5, x4
    adc x4, x6, x27
    str x5, [x0, #456]
    ldr x26, [x3, #1760]
    mov x5, x26
    asr x6, x26, #63
    ldr x27, [x3, #1768]
    asr x23, x27, #35
    adds x5, x5, x27, lsl       #29
    adc x6, x6, x23
    ldr x21, [x3, #1776]
    asr x22, x21, #6
    adds x5, x5, x21, lsl       #58
    asr x21, x4, #63
    adc x6, x6, x22
    adds x5, x5, x4
    adc x4, x6, x21
    str x5, [x0, #464]
    ldr x21, [x3, #1784]
    lsl x5, x21, #23
    asr x6, x21, #41
    ldr x21, [x3, #1792]
    asr x28, x21, #12
    adds x5, x5, x21, lsl     #52
    adc x6, x6, x28
    asr x19, x4, #63
    adds x5, x5, x4
    ldr x28, [x3, #1800]
    adc x4, x6, x19
    str x5, [x0, #472]
    lsl x5, x28, #17
    asr x6, x28, #47
    ldr x21, [x3, #1808]
    asr x26, x4, #63
    asr x25, x21, #18
    adds x5, x5, x21, lsl       #46
    adc x6, x6, x25
    adds x5, x5, x4
    adc x4, x6, x26
    str x5, [x0, #480]
    ldr x23, [x3, #1816]
    ldr x22, [x3, #1824]
    lsl x5, x23, #11
    asr x6, x23, #53
    asr x20, x22, #24
    adds x5, x5, x22, lsl       #40
    asr x28, x4, #63
    adc x6, x6, x20
    adds x5, x5, x4
    adc x4, x6, x28
    str x5, [x0, #488]
    ldr x21, [x3, #1832]
    lsl x5, x21, #5
    asr x6, x21, #59
    ldr x22, [x3, #1840]
    asr x23, x22, #30
    adds x5, x5, x22, lsl       #34
    adc x6, x6, x23
    ldr x21, [x3, #1848]
    asr x28, x21, #1
    adds x5, x5, x21, lsl       #63
    adc x6, x6, x28
    asr x21, x4, #63
    adds x5, x5, x4
    adc x4, x6, x21
    str x5, [x0, #496]
    ldr x19, [x3, #1856]
    lsl x5, x19, #28
    ldr x26, [x3, #1864]
    add x5, x5, x26, lsl     #57
    add x5, x5, x4
    str x5, [x0, #504]
    add sp, sp, #1888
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
.size .Ltoom_leaf32768_wide_leaf16384_toom_leaf4096_wide_leaf2048, .-.Ltoom_leaf32768_wide_leaf16384_toom_leaf4096_wide_leaf2048
.section .note.GNU-stack,"",%progbits
