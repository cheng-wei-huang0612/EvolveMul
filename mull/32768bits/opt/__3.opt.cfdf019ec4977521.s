// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: tmp/mull-large-campaign/32768/trial-0027/__3.sym.s; SHA-256: 3415e384e63eeeecc5e7919bd73dd9298a988bed12c54d7f9ae4c3d97e8f8c4b
// SLOTHY version: 0.1.12; revision unavailable for the runtime snapshot.
// SLOTHY Python source tree SHA-256: a30eb1429baf7b59b69f3ddfb1526c4d5fed01478e121f4a3dc5a7b7f5254b44
// CPU timing model: slothy-related/my_cortex_a76_frontend.py; SHA-256: 7b4ee9e926e9712e410138aee331e0f4e0de7780ffa3cfbc8e986593430857d7
// CPU model revision: repository-local file; version unavailable.
// Architecture model: slothy-related/my_aarch64_neon.py; SHA-256: d20e6ce9134322a433b535ea96321ca6d776953567b8e3942ba27d824872f8a7
// Architecture runtime path: /work/slothy-related/my_aarch64_neon.py; version unavailable.
// CPU timing extension: slothy-related/aarch64_asr.py; SHA-256: 77728e907f6bc8874b80a11a84da5d388d4daa7aabef247f7f21ec025398a325
// CPU timing extension: slothy-related/ntt_scalar_words_a76.py; SHA-256: 8c54b882ec0f9813f0b8183193eff97ddebea8900f6b990833247c70ebbe58ae
// CPU timing extension: slothy-related/smaddl_a76.py; SHA-256: 8616de846c2fcbd482e0f0605f35506d37cd4c1ec07d6a4bf50cc2d73931d1d8
// Architecture extension: slothy-related/aarch64_asr.py; SHA-256: 77728e907f6bc8874b80a11a84da5d388d4daa7aabef247f7f21ec025398a325
// Architecture extension: slothy-related/ntt_scalar_words_a76.py; SHA-256: 8c54b882ec0f9813f0b8183193eff97ddebea8900f6b990833247c70ebbe58ae
// Architecture extension: slothy-related/smaddl_a76.py; SHA-256: 8616de846c2fcbd482e0f0605f35506d37cd4c1ec07d6a4bf50cc2d73931d1d8
// Solver: OR-Tools 9.14.6206; execution host: hydra4.
// Effective configuration: {"allocation_stage": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 65.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "8534786e3922c587607d368dade9eae5c3bb1f82b93327328ef84a8f89fb00bb", "definitions": 28}]}}, "allow_renaming": false, "allow_reordering": true, "allow_spills": false, "allow_useless_instructions": true, "architecture_input_binding": "static", "callee_saved_gpr_pool": ["x19", "x20", "x21", "x22", "x23", "x24", "x25", "x26", "x27", "x28"], "callee_saved_vector_pool": ["v10", "v11", "v12", "v13", "v14", "v15", "v8", "v9"], "fixed_vector_regs": ["v27", "v28", "v29", "v30", "v31"], "functional_only": false, "hints": {"order_hint_orig_order": true, "rename_hint_orig_rename": true}, "inputs_are_outputs": false, "memory_output_contract": {"kind": "explicit per-word reads/writes annotations", "meaning": "Metadata-only memory state; no allocated CPU registers or spills", "outputs": ["hint_ntt_x0_0", "hint_ntt_x0_8", "hint_ntt_x5_0", "hint_ntt_x5_112", "hint_ntt_x5_16", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x5_52", "hint_ntt_x5_56", "hint_ntt_x5_60", "hint_ntt_x5_64", "hint_ntt_x5_80", "hint_ntt_x5_96", "hint_ntt_x6_0", "hint_ntt_x6_16", "hint_ntt_x6_32", "hint_ntt_x6_48", "hint_ntt_x8_0", "hint_ntt_x8_16", "hint_ntt_x8_2048", "hint_ntt_x8_32", "hint_ntt_x8_4096", "hint_ntt_x8_48", "hint_ntt_x8_52", "hint_ntt_x8_56", "hint_ntt_x8_60", "hint_ntt_x8_6144"]}, "mode": "window", "outputs": ["hint_ntt_x0_0", "hint_ntt_x0_8", "hint_ntt_x5_0", "hint_ntt_x5_112", "hint_ntt_x5_16", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x5_52", "hint_ntt_x5_56", "hint_ntt_x5_60", "hint_ntt_x5_64", "hint_ntt_x5_80", "hint_ntt_x5_96", "hint_ntt_x6_0", "hint_ntt_x6_16", "hint_ntt_x6_32", "hint_ntt_x6_48", "hint_ntt_x8_0", "hint_ntt_x8_16", "hint_ntt_x8_2048", "hint_ntt_x8_32", "hint_ntt_x8_4096", "hint_ntt_x8_48", "hint_ntt_x8_52", "hint_ntt_x8_56", "hint_ntt_x8_60", "hint_ntt_x8_6144", "v27", "v28", "v29", "v30", "v31", "x0", "x1", "x10", "x11", "x12", "x13", "x14", "x15", "x2", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "pass_scopes": {"allocation": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}, {"begin": "slothy_zone2_begin", "end": "slothy_zone2_end"}, {"begin": "slothy_zone3_begin", "end": "slothy_zone3_end"}, {"begin": "slothy_zone4_begin", "end": "slothy_zone4_end"}, {"begin": "slothy_zone5_begin", "end": "slothy_zone5_end"}, {"begin": "slothy_zone6_begin", "end": "slothy_zone6_end"}, {"begin": "slothy_zone7_begin", "end": "slothy_zone7_end"}, {"begin": "slothy_zone8_begin", "end": "slothy_zone8_end"}, {"begin": "slothy_zone9_begin", "end": "slothy_zone9_end"}, {"begin": "slothy_zone10_begin", "end": "slothy_zone10_end"}, {"begin": "slothy_zone11_begin", "end": "slothy_zone11_end"}, {"begin": "slothy_zone12_begin", "end": "slothy_zone12_end"}]}, "scheduling": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}, {"begin": "slothy_zone2_begin", "end": "slothy_zone2_end"}, {"begin": "slothy_zone3_begin", "end": "slothy_zone3_end"}, {"begin": "slothy_zone4_begin", "end": "slothy_zone4_end"}, {"begin": "slothy_zone5_begin", "end": "slothy_zone5_end"}, {"begin": "slothy_zone6_begin", "end": "slothy_zone6_end"}, {"begin": "slothy_zone7_begin", "end": "slothy_zone7_end"}, {"begin": "slothy_zone8_begin", "end": "slothy_zone8_end"}, {"begin": "slothy_zone9_begin", "end": "slothy_zone9_end"}, {"begin": "slothy_zone10_begin", "end": "slothy_zone10_end"}, {"begin": "slothy_zone11_begin", "end": "slothy_zone11_end"}, {"begin": "slothy_zone12_begin", "end": "slothy_zone12_end"}]}}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "region_boundary_contract": "Explicit shared register state is reserved and declared live in every region", "region_jobs": 6, "region_live_gprs": ["x10", "x11", "x12", "x13", "x14", "x15", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "region_stages": [{"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 65.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "caf9186471ca4bb980414e7802cf54bfe9a8054501c155e91a8a429ea9262208", "definitions": 30}]}}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5, "target_window_instructions": 30}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 65.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "2b3814eb868fd164e1ced5ebfc9ec20237519d75d8811a21c56147f95763a0c7", "definitions": 30}]}}, "region": ["slothy_zone1_begin", "slothy_zone1_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5, "target_window_instructions": 30}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 65.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "fae8ebda1d9e12d43fca58495c6a05b17e343865c1c082f3de5e6e45c26833fa", "definitions": 53}]}}, "region": ["slothy_zone2_begin", "slothy_zone2_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5, "target_window_instructions": 30}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 65.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "cb6b5deb83b46ef55b3c3ed78f9a623f24597e29c9c99b1fc228ea16d1a4e3aa", "definitions": 54}]}}, "region": ["slothy_zone3_begin", "slothy_zone3_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5, "target_window_instructions": 30}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 65.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "2d4401802119a1ed000fdc7d74b1705dfa872cc4d6d4ce03312b331cc1b2ab3b", "definitions": 68}]}}, "region": ["slothy_zone4_begin", "slothy_zone4_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5, "target_window_instructions": 30}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 65.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "c81ee1c9b7f27057e6aa141a2ab5be0308f5c2dca39ee72b245ae33551cca6f9", "definitions": 69}]}}, "region": ["slothy_zone5_begin", "slothy_zone5_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5, "target_window_instructions": 30}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 65.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "59d9801e0480a9d58f01b7a608443fca3f35880e5016174912a143162d66dc3c", "definitions": 53}]}}, "region": ["slothy_zone6_begin", "slothy_zone6_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5, "target_window_instructions": 30}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 65.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "bfdf654d6e7f5702dac89e91d8f19886e51fae79ce6e5aa4c554499e49c7f9de", "definitions": 54}]}}, "region": ["slothy_zone7_begin", "slothy_zone7_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5, "target_window_instructions": 30}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 65.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "eb586ad58fcce68b37a7972772eaad7ba5baa0cd81a823879cf189b78de67a23", "definitions": 166}]}}, "region": ["slothy_zone8_begin", "slothy_zone8_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5, "target_window_instructions": 30}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 65.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "2eb3e8ea009adb3183769d778b999f4592fa62b79cf31af5fb1b4e8512d5f492", "definitions": 168}]}}, "region": ["slothy_zone9_begin", "slothy_zone9_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5, "target_window_instructions": 30}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 65.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "43e7d5aeef9d2037bab4d72b50d7f92bc49c5ca25f80c0dca9a9910db8f2bb4a", "definitions": 170}]}}, "region": ["slothy_zone10_begin", "slothy_zone10_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5, "target_window_instructions": 30}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 65.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "ccdf71e87a0a022414a48236b05dfd50d87dd329476920e3f97f050b8afd4f91", "definitions": 174}]}}, "region": ["slothy_zone11_begin", "slothy_zone11_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5, "target_window_instructions": 30}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 65.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "8534786e3922c587607d368dade9eae5c3bb1f82b93327328ef84a8f89fb00bb", "definitions": 28}]}}, "region": ["slothy_zone12_begin", "slothy_zone12_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5, "target_window_instructions": 30}}], "region_vector_outputs": ["v27", "v28", "v29", "v30", "v31"], "regions": [["slothy_zone0_begin", "slothy_zone0_end"], ["slothy_zone1_begin", "slothy_zone1_end"], ["slothy_zone2_begin", "slothy_zone2_end"], ["slothy_zone3_begin", "slothy_zone3_end"], ["slothy_zone4_begin", "slothy_zone4_end"], ["slothy_zone5_begin", "slothy_zone5_end"], ["slothy_zone6_begin", "slothy_zone6_end"], ["slothy_zone7_begin", "slothy_zone7_end"], ["slothy_zone8_begin", "slothy_zone8_end"], ["slothy_zone9_begin", "slothy_zone9_end"], ["slothy_zone10_begin", "slothy_zone10_end"], ["slothy_zone11_begin", "slothy_zone11_end"], ["slothy_zone12_begin", "slothy_zone12_end"]], "reserved_regs": ["flags", "hint_ntt_x0_0", "hint_ntt_x0_8", "hint_ntt_x5_0", "hint_ntt_x5_112", "hint_ntt_x5_16", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x5_52", "hint_ntt_x5_56", "hint_ntt_x5_60", "hint_ntt_x5_64", "hint_ntt_x5_80", "hint_ntt_x5_96", "hint_ntt_x6_0", "hint_ntt_x6_16", "hint_ntt_x6_32", "hint_ntt_x6_48", "hint_ntt_x8_0", "hint_ntt_x8_16", "hint_ntt_x8_2048", "hint_ntt_x8_32", "hint_ntt_x8_4096", "hint_ntt_x8_48", "hint_ntt_x8_52", "hint_ntt_x8_56", "hint_ntt_x8_60", "hint_ntt_x8_6144", "sp", "t0", "t00", "t01", "t02", "t03", "t04", "t05", "t06", "t07", "t0_0", "t0_1", "t0_10", "t0_11", "t0_12", "t0_13", "t0_14", "t0_15", "t0_2", "t0_3", "t0_4", "t0_5", "t0_6", "t0_7", "t0_8", "t0_9", "t1", "t10", "t10_0", "t10_1", "t10_10", "t10_11", "t10_12", "t10_13", "t10_14", "t10_15", "t10_2", "t10_3", "t10_4", "t10_5", "t10_6", "t10_7", "t10_8", "t10_9", "t11", "t11_0", "t11_1", "t11_10", "t11_11", "t11_12", "t11_13", "t11_14", "t11_15", "t11_2", "t11_3", "t11_4", "t11_5", "t11_6", "t11_7", "t11_8", "t11_9", "t12", "t12_0", "t12_1", "t12_10", "t12_11", "t12_12", "t12_13", "t12_14", "t12_15", "t12_2", "t12_3", "t12_4", "t12_5", "t12_6", "t12_7", "t12_8", "t12_9", "t13", "t13_0", "t13_1", "t13_10", "t13_11", "t13_12", "t13_13", "t13_14", "t13_15", "t13_2", "t13_3", "t13_4", "t13_5", "t13_6", "t13_7", "t13_8", "t13_9", "t14", "t14_0", "t14_1", "t14_10", "t14_11", "t14_12", "t14_13", "t14_14", "t14_15", "t14_2", "t14_3", "t14_4", "t14_5", "t14_6", "t14_7", "t14_8", "t14_9", "t15", "t15_0", "t15_1", "t15_10", "t15_11", "t15_12", "t15_13", "t15_14", "t15_15", "t15_2", "t15_3", "t15_4", "t15_5", "t15_6", "t15_7", "t15_8", "t15_9", "t16", "t17", "t18", "t19", "t1_0", "t1_1", "t1_10", "t1_11", "t1_12", "t1_13", "t1_14", "t1_15", "t1_2", "t1_3", "t1_4", "t1_5", "t1_6", "t1_7", "t1_8", "t1_9", "t2", "t20", "t21", "t22", "t23", "t24", "t25", "t26", "t27", "t28", "t29", "t2_0", "t2_1", "t2_10", "t2_11", "t2_12", "t2_13", "t2_14", "t2_15", "t2_2", "t2_3", "t2_4", "t2_5", "t2_6", "t2_7", "t2_8", "t2_9", "t3", "t30", "t31", "t32", "t33", "t34", "t35", "t36", "t37", "t38", "t39", "t3_0", "t3_1", "t3_10", "t3_11", "t3_12", "t3_13", "t3_14", "t3_15", "t3_2", "t3_3", "t3_4", "t3_5", "t3_6", "t3_7", "t3_8", "t3_9", "t4", "t40", "t41", "t42", "t43", "t44", "t45", "t46", "t47", "t48", "t49", "t4_0", "t4_1", "t4_10", "t4_11", "t4_12", "t4_13", "t4_14", "t4_15", "t4_2", "t4_3", "t4_4", "t4_5", "t4_6", "t4_7", "t4_8", "t4_9", "t5", "t50", "t51", "t52", "t53", "t54", "t55", "t56", "t57", "t58", "t59", "t5_0", "t5_1", "t5_10", "t5_11", "t5_12", "t5_13", "t5_14", "t5_15", "t5_2", "t5_3", "t5_4", "t5_5", "t5_6", "t5_7", "t5_8", "t5_9", "t6", "t60", "t61", "t62", "t63", "t64", "t65", "t66", "t67", "t68", "t69", "t6_0", "t6_1", "t6_10", "t6_11", "t6_12", "t6_13", "t6_14", "t6_15", "t6_2", "t6_3", "t6_4", "t6_5", "t6_6", "t6_7", "t6_8", "t6_9", "t7", "t70", "t71", "t72", "t73", "t74", "t75", "t76", "t77", "t78", "t79", "t7_0", "t7_1", "t7_10", "t7_11", "t7_12", "t7_13", "t7_14", "t7_15", "t7_2", "t7_3", "t7_4", "t7_5", "t7_6", "t7_7", "t7_8", "t7_9", "t8", "t80", "t81", "t82", "t83", "t84", "t85", "t86", "t87", "t88", "t89", "t8_0", "t8_1", "t8_10", "t8_11", "t8_12", "t8_13", "t8_14", "t8_15", "t8_2", "t8_3", "t8_4", "t8_5", "t8_6", "t8_7", "t8_8", "t8_9", "t9", "t90", "t91", "t92", "t93", "t94", "t95", "t96", "t97", "t98", "t99", "t9_0", "t9_1", "t9_10", "t9_11", "t9_12", "t9_13", "t9_14", "t9_15", "t9_2", "t9_3", "t9_4", "t9_5", "t9_6", "t9_7", "t9_8", "t9_9", "v27", "v28", "v29", "v30", "v31", "x0", "x1", "x10", "x11", "x12", "x13", "x14", "x15", "x18", "x2", "x29", "x3", "x30", "x4", "x5", "x6", "x7", "x8", "x9"], "seed": 42, "selfcheck": true, "selftest": false, "software_pipelining": false, "source_metadata": {"id": "mull_32768bits__3", "note": "Exact integer convolution with fixed public NTT loops and signed lane bounds.", "parent": "mull_32768bits__0", "tags": "ntt, neon, dif-dit, tri32"}, "stalls_first_attempt": 32, "timeout_seconds_per_solver_call": 10.0, "variable_size": true, "vector_abi_preservation": "D8-D15 low 64 bits saved outside computation; upper halves are caller-saved under AAPCS64", "window_stage": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5, "target_window_instructions": 30}, "workers": 2}
// Selfcheck passed. Callable correctness and speed are recorded in README.md.
// @id: mull_32768bits__3
// @tags: ntt, neon, dif-dit, tri32
// @parent: mull_32768bits__0
// @note: Exact integer convolution with fixed public NTT loops and signed lane bounds.
// @wide-recipe: wide-ntt tri32 b8 u4 l29 columns tile-ranges select-outer ld4 join-scale scale-tail pack4 paircarry direct-crt short-crt tight-crt shift fold-modulus peel-units wide-points mixed-stage vec-save
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15
// @region-live-vectors: v27, v28, v29, v30, v31
// @wide-ntt-gpr-pool: x19-x28
// Digits: 1024 unsigned radix-2^32; transform length: 2048.
// @wide-ntt-neon-pool: d8-d15
// Modulus 33538049; root 15173085; maximum spectrum magnitude 1358158976; normalize sum after spans 128.
// Modulus 33540097; root 3232679; maximum spectrum magnitude 1356162048; normalize sum after spans 128.
// Modulus 33550337; root 21935027; maximum spectrum magnitude 1346173504; normalize sum after spans 128.

.text
.p2align 6
.global mul32768
.type mul32768, %function
mul32768:
    stp x19, x20, [sp, #-80]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    mov x13, #0x40000000
    mov w15, #16777216
    str x30, [sp, #-16]!
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
    sub sp, sp, #8, lsl #12
    add x3, sp, #0
    add x4, x3, #2, lsl #12
    adr x7, .Lwntt_constants0
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldr w14, [x7]
    mov x5, x1
    mov x6, x3
    adr x7, .Lwntt_f0_pair2048
    mov x9, #512
    bl .Lwntt_partition0
    mov x5, x3
    mov x6, #4096
    adr x7, .Lwntt_f0_512
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #2048
    adr x7, .Lwntt_f0_256
    mov x9, #2
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #1024
    adr x7, .Lwntt_f0_128
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_f0_64
    mov x9, #8
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #256
    adr x7, .Lwntt_f0_32
    mov x9, #16
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #128
    adr x7, .Lwntt_f0_16
    mov x9, #8
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f0_pair2048
    mov x9, #512
    bl .Lwntt_partition0
    mov x5, x4
    mov x6, #4096
    adr x7, .Lwntt_f0_512
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #2048
    adr x7, .Lwntt_f0_256
    mov x9, #2
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #1024
    adr x7, .Lwntt_f0_128
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #512
    adr x7, .Lwntt_f0_64
    mov x9, #8
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #256
    adr x7, .Lwntt_f0_32
    mov x9, #16
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #128
    adr x7, .Lwntt_f0_16
    mov x9, #8
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x5, x3
    mov x8, x4
    mov x9, #128
    adr x7, .Lwntt_bottom0
    bl .Lwntt_spectral_11111111
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111111
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111111
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111111
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111111
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x5, x3
    mov x6, #128
    mov x9, #32
    adr x7, .Lwntt_i0_16
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #256
    mov x9, #16
    adr x7, .Lwntt_i0_32
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #512
    mov x9, #8
    adr x7, .Lwntt_i0_64
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #1024
    mov x9, #4
    adr x7, .Lwntt_i0_128
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #2048
    mov x9, #2
    adr x7, .Lwntt_i0_256
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #4096
    mov x9, #1
    adr x7, .Lwntt_i0_512
    bl .Lwntt_inverse
    mov x5, x3
    add x8, x4, #2, lsl #12
    mov x9, #512
    adr x7, .Lwntt_i0_pair2048
    bl .Lwntt_join_fused
    adr x7, .Lwntt_constants1
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldr w14, [x7]
    mov x5, x1
    mov x6, x3
    adr x7, .Lwntt_f1_pair2048
    mov x9, #512
    bl .Lwntt_partition0
    mov x5, x3
    mov x6, #4096
    adr x7, .Lwntt_f1_512
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #2048
    adr x7, .Lwntt_f1_256
    mov x9, #2
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #1024
    adr x7, .Lwntt_f1_128
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_f1_64
    mov x9, #8
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #256
    adr x7, .Lwntt_f1_32
    mov x9, #16
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #128
    adr x7, .Lwntt_f1_16
    mov x9, #8
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f1_pair2048
    mov x9, #512
    bl .Lwntt_partition0
    mov x5, x4
    mov x6, #4096
    adr x7, .Lwntt_f1_512
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #2048
    adr x7, .Lwntt_f1_256
    mov x9, #2
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #1024
    adr x7, .Lwntt_f1_128
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #512
    adr x7, .Lwntt_f1_64
    mov x9, #8
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #256
    adr x7, .Lwntt_f1_32
    mov x9, #16
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #128
    adr x7, .Lwntt_f1_16
    mov x9, #8
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x5, x3
    mov x8, x4
    mov x9, #128
    adr x7, .Lwntt_bottom1
    bl .Lwntt_spectral_11111111
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111111
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111111
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111111
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111111
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x5, x3
    mov x6, #128
    mov x9, #32
    adr x7, .Lwntt_i1_16
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #256
    mov x9, #16
    adr x7, .Lwntt_i1_32
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #512
    mov x9, #8
    adr x7, .Lwntt_i1_64
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #1024
    mov x9, #4
    adr x7, .Lwntt_i1_128
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #2048
    mov x9, #2
    adr x7, .Lwntt_i1_256
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #4096
    mov x9, #1
    adr x7, .Lwntt_i1_512
    bl .Lwntt_inverse
    mov x5, x3
    add x8, x4, #4, lsl #12
    mov x9, #512
    adr x7, .Lwntt_i1_pair2048
    bl .Lwntt_join_fused
    adr x7, .Lwntt_constants2
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldr w14, [x7]
    mov x5, x1
    mov x6, x3
    adr x7, .Lwntt_f2_pair2048
    mov x9, #512
    bl .Lwntt_partition0
    mov x5, x3
    mov x6, #4096
    adr x7, .Lwntt_f2_512
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #2048
    adr x7, .Lwntt_f2_256
    mov x9, #2
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #1024
    adr x7, .Lwntt_f2_128
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_f2_64
    mov x9, #8
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #256
    adr x7, .Lwntt_f2_32
    mov x9, #16
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #128
    adr x7, .Lwntt_f2_16
    mov x9, #8
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f2_pair2048
    mov x9, #512
    bl .Lwntt_partition0
    mov x5, x4
    mov x6, #4096
    adr x7, .Lwntt_f2_512
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #2048
    adr x7, .Lwntt_f2_256
    mov x9, #2
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #1024
    adr x7, .Lwntt_f2_128
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #512
    adr x7, .Lwntt_f2_64
    mov x9, #8
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #256
    adr x7, .Lwntt_f2_32
    mov x9, #16
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #128
    adr x7, .Lwntt_f2_16
    mov x9, #8
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x5, x3
    mov x8, x4
    mov x9, #128
    adr x7, .Lwntt_bottom2
    bl .Lwntt_spectral_11111111
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111111
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111111
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111111
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #384
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11111111
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x5, x3
    mov x6, #128
    mov x9, #32
    adr x7, .Lwntt_i2_16
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #256
    mov x9, #16
    adr x7, .Lwntt_i2_32
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #512
    mov x9, #8
    adr x7, .Lwntt_i2_64
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #1024
    mov x9, #4
    adr x7, .Lwntt_i2_128
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #2048
    mov x9, #2
    adr x7, .Lwntt_i2_256
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #4096
    mov x9, #1
    adr x7, .Lwntt_i2_512
    bl .Lwntt_inverse
    mov x5, x3
    mov x8, x4
    mov x9, #512
    adr x7, .Lwntt_i2_pair2048
    bl .Lwntt_join_fused
    mov x12, #8388608
    dup v27.4s, w12
    mov x5, x4
    adr x7, .Lwntt_crt
    mov x11, #0
    add x8, x4, #2, lsl #12
    add x6, x4, #4, lsl #12
    mov x9, #8192
    bl .Lwntt_pack
    b .Lwntt_restore
.Lwntt_partition0:

    // Fuse the first two DIF layers and put the four quadrants in different lanes.
        slothy_zone0_begin:
                                            // Instructions:    37
                                            // Expected cycles: 9
                                            // Expected IPC:    4.11
                                            //
                                            // ----- cycle (expected) ------>
                                            // 0                        25
                                            // |------------------------|----
        ldr q0, [x5]                        // *............................. // @slothy:reads=["ntt_x5_0"]
        ushr v1.4S, v0.4S, #25              // *.............................
        mls v0.4S, v1.4S, v28.4S            // *.............................
        ldr q1, [x5, #2048]                 // *............................. // @slothy:reads=["ntt_x5_2048"]
        ushr v2.4S, v1.4S, #25              // .*............................
        mls v1.4S, v2.4S, v28.4S            // .*............................
        ldp q2, q3, [x7, #0]                // .*............................
        ldp q4, q5, [x7, #32]               // .*............................
        ldp q6, q7, [x7, #64]               // ..*...........................
        mul v2.4S, v0.4S, v2.4S             // ..*...........................
        sqrdmulh v3.4S, v0.4S, v3.4S        // ..*...........................
        mls v2.4S, v3.4S, v28.4S            // ..*...........................
        mul v3.4S, v1.4S, v4.4S             // ...*..........................
        sqrdmulh v4.4S, v1.4S, v5.4S        // ...*..........................
        mls v3.4S, v4.4S, v28.4S            // ...*..........................
        add v4.4S, v0.4S, v1.4S             // ...*..........................
        sub v0.4S, v0.4S, v1.4S             // ....*.........................
        mul v1.4S, v0.4S, v6.4S             // ....*.........................
        sqrdmulh v0.4S, v0.4S, v7.4S        // ....*.........................
        mls v1.4S, v0.4S, v28.4S            // ....*.........................
        add v0.4S, v2.4S, v3.4S             // .....*........................
        sub v2.4S, v2.4S, v3.4S             // .....*........................
        mul v3.4S, v2.4S, v6.4S             // .....*........................
        sqrdmulh v2.4S, v2.4S, v7.4S        // .....*........................
        mls v3.4S, v2.4S, v28.4S            // ......*.......................
        zip1 v2.4S, v4.4S, v1.4S            // ......*.......................
        zip2 v1.4S, v4.4S, v1.4S            // ......*.......................
        zip1 v4.4S, v0.4S, v3.4S            // ......*.......................
        zip2 v0.4S, v0.4S, v3.4S            // .......*......................
        zip1 v3.2D, v2.2D, v4.2D            // .......*......................
        zip2 v2.2D, v2.2D, v4.2D            // .......*......................
        zip1 v4.2D, v1.2D, v0.2D            // .......*......................
        zip2 v0.2D, v1.2D, v0.2D            // ........*.....................
        str q3, [x6]                        // ........*..................... // @slothy:writes=["ntt_x6_0"]
        str q2, [x6, #16]                   // ........*..................... // @slothy:writes=["ntt_x6_16"]
        str q4, [x6, #32]                   // ........*..................... // @slothy:writes=["ntt_x6_32"]
        str q0, [x6, #48]                   // .........*.................... // @slothy:writes=["ntt_x6_48"]

                                             // ------ cycle (expected) ------>
                                             // 0                        25
                                             // |------------------------|-----
        // ldr q0, [x5]                      // *..............................
        // ushr v1.4S, v0.4S, #25            // *..............................
        // mls v0.4S, v1.4S, v28.4S          // *..............................
        // ldr q1, [x5, #2048]               // *..............................
        // ushr v2.4S, v1.4S, #25            // .*.............................
        // mls v1.4S, v2.4S, v28.4S          // .*.............................
        // ldp q2, q3, [x7, #0]              // .*.............................
        // ldp q4, q5, [x7, #32]             // .*.............................
        // ldp q6, q7, [x7, #64]             // ..*............................
        // mul v2.4S, v0.4S, v2.4S           // ..*............................
        // sqrdmulh v3.4S, v0.4S, v3.4S      // ..*............................
        // mls v2.4S, v3.4S, v28.4S          // ..*............................
        // mul v3.4S, v1.4S, v4.4S           // ...*...........................
        // sqrdmulh v4.4S, v1.4S, v5.4S      // ...*...........................
        // mls v3.4S, v4.4S, v28.4S          // ...*...........................
        // add v4.4S, v0.4S, v1.4S           // ...*...........................
        // sub v0.4S, v0.4S, v1.4S           // ....*..........................
        // mul v1.4S, v0.4S, v6.4S           // ....*..........................
        // sqrdmulh v0.4S, v0.4S, v7.4S      // ....*..........................
        // mls v1.4S, v0.4S, v28.4S          // ....*..........................
        // add v0.4S, v2.4S, v3.4S           // .....*.........................
        // sub v2.4S, v2.4S, v3.4S           // .....*.........................
        // mul v3.4S, v2.4S, v6.4S           // .....*.........................
        // sqrdmulh v2.4S, v2.4S, v7.4S      // .....*.........................
        // mls v3.4S, v2.4S, v28.4S          // ......*........................
        // zip1 v2.4S, v4.4S, v1.4S          // ......*........................
        // zip2 v1.4S, v4.4S, v1.4S          // ......*........................
        // zip1 v4.4S, v0.4S, v3.4S          // ......*........................
        // zip2 v0.4S, v0.4S, v3.4S          // .......*.......................
        // zip1 v3.2D, v2.2D, v4.2D          // .......*.......................
        // zip2 v2.2D, v2.2D, v4.2D          // .......*.......................
        // zip1 v4.2D, v1.2D, v0.2D          // .......*.......................
        // zip2 v0.2D, v1.2D, v0.2D          // ........*......................
        // str q3, [x6]                      // ........*......................
        // str q2, [x6, #16]                 // ........*......................
        // str q4, [x6, #32]                 // ........*......................
        // str q0, [x6, #48]                 // .........*.....................

        slothy_zone0_end:
    add x5, x5, #16
    add x6, x6, #64
    add x7, x7, #96
    subs x9, x9, #4
    b.ne .Lwntt_partition0
    ret
.Lwntt_join_fused:

    // Return to natural coefficient order while performing the final two inverse layers.
        slothy_zone1_begin:
                                                      // Instructions:    34
                                                      // Expected cycles: 8
                                                      // Expected IPC:    4.25
                                                      //
                                                      // ----- cycle (expected) ------>
                                                      // 0                        25
                                                      // |------------------------|----
        ldp q8, q9, [x7, #64]                         // *.............................
        ld4 {v0.4S, v1.4S, v2.4S, v3.4S}, [x5]        // *............................. // @slothy:reads=["ntt_x5_0", "ntt_x5_16", "ntt_x5_32", "ntt_x5_48"]
        mul v10.4S, v1.4S, v8.4S                      // *.............................
        ldp q6, q7, [x7, #32]                         // *.............................
        ldp q4, q5, [x7, #0]                          // .*............................
        sqrdmulh v1.4S, v1.4S, v9.4S                  // .*............................
        mls v10.4S, v1.4S, v28.4S                     // .*............................
        add v1.4S, v0.4S, v10.4S                      // .*............................
        sub v0.4S, v0.4S, v10.4S                      // ..*...........................
        mul v8.4S, v3.4S, v8.4S                       // ..*...........................
        sqrdmulh v3.4S, v3.4S, v9.4S                  // ..*...........................
        mls v8.4S, v3.4S, v28.4S                      // ..*...........................
        add v3.4S, v2.4S, v8.4S                       // ...*..........................
        sub v2.4S, v2.4S, v8.4S                       // ...*..........................
        mul v8.4S, v1.4S, v30.4S                      // ...*..........................
        sqrdmulh v1.4S, v1.4S, v31.4S                 // ...*..........................
        mls v8.4S, v1.4S, v28.4S                      // ....*.........................
        mul v1.4S, v0.4S, v30.4S                      // ....*.........................
        sqrdmulh v0.4S, v0.4S, v31.4S                 // ....*.........................
        mls v1.4S, v0.4S, v28.4S                      // ....*.........................
        mul v0.4S, v3.4S, v4.4S                       // .....*........................
        sqrdmulh v3.4S, v3.4S, v5.4S                  // .....*........................
        mls v0.4S, v3.4S, v28.4S                      // .....*........................
        add v3.4S, v8.4S, v0.4S                       // .....*........................
        sub v0.4S, v8.4S, v0.4S                       // ......*.......................
        mul v4.4S, v2.4S, v6.4S                       // ......*.......................
        sqrdmulh v2.4S, v2.4S, v7.4S                  // ......*.......................
        mls v4.4S, v2.4S, v28.4S                      // ......*.......................
        add v2.4S, v1.4S, v4.4S                       // .......*......................
        sub v1.4S, v1.4S, v4.4S                       // .......*......................
        str q3, [x8]                                  // .......*...................... // @slothy:writes=["ntt_x8_0"]
        str q2, [x8, #2048]                           // .......*...................... // @slothy:writes=["ntt_x8_2048"]
        str q0, [x8, #4096]                           // ........*..................... // @slothy:writes=["ntt_x8_4096"]
        str q1, [x8, #6144]                           // ........*..................... // @slothy:writes=["ntt_x8_6144"]

                                                       // ------ cycle (expected) ------>
                                                       // 0                        25
                                                       // |------------------------|-----
        // ld4 {v0.4S, v1.4S, v2.4S, v3.4S}, [x5]      // *..............................
        // ldp q4, q5, [x7, #0]                        // .*.............................
        // ldp q6, q7, [x7, #32]                       // *..............................
        // ldp q8, q9, [x7, #64]                       // *..............................
        // mul v10.4S, v1.4S, v8.4S                    // *..............................
        // sqrdmulh v1.4S, v1.4S, v9.4S                // .*.............................
        // mls v10.4S, v1.4S, v28.4S                   // .*.............................
        // add v1.4S, v0.4S, v10.4S                    // .*.............................
        // sub v0.4S, v0.4S, v10.4S                    // ..*............................
        // mul v8.4S, v3.4S, v8.4S                     // ..*............................
        // sqrdmulh v3.4S, v3.4S, v9.4S                // ..*............................
        // mls v8.4S, v3.4S, v28.4S                    // ..*............................
        // add v3.4S, v2.4S, v8.4S                     // ...*...........................
        // sub v2.4S, v2.4S, v8.4S                     // ...*...........................
        // mul v8.4S, v1.4S, v30.4S                    // ...*...........................
        // sqrdmulh v1.4S, v1.4S, v31.4S               // ...*...........................
        // mls v8.4S, v1.4S, v28.4S                    // ....*..........................
        // mul v1.4S, v0.4S, v30.4S                    // ....*..........................
        // sqrdmulh v0.4S, v0.4S, v31.4S               // ....*..........................
        // mls v1.4S, v0.4S, v28.4S                    // ....*..........................
        // mul v0.4S, v3.4S, v4.4S                     // .....*.........................
        // sqrdmulh v3.4S, v3.4S, v5.4S                // .....*.........................
        // mls v0.4S, v3.4S, v28.4S                    // .....*.........................
        // add v3.4S, v8.4S, v0.4S                     // .....*.........................
        // sub v0.4S, v8.4S, v0.4S                     // ......*........................
        // mul v4.4S, v2.4S, v6.4S                     // ......*........................
        // sqrdmulh v2.4S, v2.4S, v7.4S                // ......*........................
        // mls v4.4S, v2.4S, v28.4S                    // ......*........................
        // add v2.4S, v1.4S, v4.4S                     // .......*.......................
        // sub v1.4S, v1.4S, v4.4S                     // .......*.......................
        // str q3, [x8]                                // .......*.......................
        // str q2, [x8, #2048]                         // .......*.......................
        // str q0, [x8, #4096]                         // ........*......................
        // str q1, [x8, #6144]                         // ........*......................

        slothy_zone1_end:
    add x5, x5, #64
    add x8, x8, #16
    add x7, x7, #96
    subs x9, x9, #4
    b.ne .Lwntt_join_fused
    ret
.Lwntt_forward:
    mov x12, x7
.Lwntt_forward_group:
    add x8, x5, x6
    mov x10, x6
    mov x7, x12

    // Use the same rounded residue for the unit twiddle without a low multiply.
        slothy_zone2_begin:
                                              // Instructions:    61
                                              // Expected cycles: 15
                                              // Expected IPC:    4.07
                                              //
                                              // ----- cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|----
        ldr q1, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldp w21, w22, [x8, #48]               // *............................. // @slothy:reads=["ntt_x8_48", "ntt_x8_52"]
        ldr q2, [x8]                          // *............................. // @slothy:reads=["ntt_x8_0"]
        ldp w19, w20, [x5, #48]               // *............................. // @slothy:reads=["ntt_x5_48", "ntt_x5_52"]
        ldp w16, w17, [x7, #24]               // .*............................ // @slothy:reads=["ntt_x7_24", "ntt_x7_28"]
        ldr q0, [x7]                          // .*............................ // @slothy:reads=["ntt_x7_0"]
        add w23, w19, w21                     // .*............................
        add v3.4S, v1.4S, v2.4S               // .*............................
        sub w19, w19, w21                     // ..*...........................
        sub v1.4S, v1.4S, v2.4S               // ..*...........................
        smaddl x21, w19, w17, x13             // ..*...........................
        mul w19, w19, w16                     // ..*...........................
        srshr v2.4S, v1.4S, #25               // ...*..........................
        asr x21, x21, #31                     // ...*..........................
        mls v1.4S, v2.4S, v28.4S              // ...*..........................
        msub w19, w21, w14, w19               // ...*..........................
        str q3, [x5]                          // ....*......................... // @slothy:writes=["ntt_x5_0"]
        add w21, w20, w22                     // ....*.........................
        str q1, [x8]                          // ....*......................... // @slothy:writes=["ntt_x8_0"]
        sub w20, w20, w22                     // ....*.........................
        ldr q1, [x5, #16]                     // .....*........................ // @slothy:reads=["ntt_x5_16"]
        smaddl x22, w20, w17, x13             // .....*........................
        ldr q2, [x8, #16]                     // .....*........................ // @slothy:reads=["ntt_x8_16"]
        mul w20, w20, w16                     // .....*........................
        asr x22, x22, #31                     // ......*.......................
        add v3.4S, v1.4S, v2.4S               // ......*.......................
        msub w20, w22, w14, w20               // ......*.......................
        sub v1.4S, v1.4S, v2.4S               // ......*.......................
        stp w23, w21, [x5, #48]               // .......*...................... // @slothy:writes=["ntt_x5_48", "ntt_x5_52"]
        mul v2.4S, v1.4S, v0.S[2]             // .......*......................
        stp w19, w20, [x8, #48]               // .......*...................... // @slothy:writes=["ntt_x8_48", "ntt_x8_52"]
        sqrdmulh v0.4S, v1.4S, v0.S[3]        // .......*......................
        ldp w19, w20, [x5, #56]               // ........*..................... // @slothy:reads=["ntt_x5_56", "ntt_x5_60"]
        ldp w21, w22, [x8, #56]               // ........*..................... // @slothy:reads=["ntt_x8_56", "ntt_x8_60"]
        str q3, [x5, #16]                     // ........*..................... // @slothy:writes=["ntt_x5_16"]
        mls v2.4S, v0.4S, v28.4S              // ........*.....................
        add w23, w19, w21                     // .........*....................
        sub w19, w19, w21                     // .........*....................
        str q2, [x8, #16]                     // .........*.................... // @slothy:writes=["ntt_x8_16"]
        smaddl x21, w19, w17, x13             // .........*....................
        ldr q0, [x7, #16]                     // ..........*................... // @slothy:reads=["ntt_x7_16"]
        mul w19, w19, w16                     // ..........*...................
        ldr q1, [x5, #32]                     // ..........*................... // @slothy:reads=["ntt_x5_32"]
        asr x21, x21, #31                     // ..........*...................
        ldr q2, [x8, #32]                     // ...........*.................. // @slothy:reads=["ntt_x8_32"]
        msub w19, w21, w14, w19               // ...........*..................
        add v3.4S, v1.4S, v2.4S               // ...........*..................
        add w21, w20, w22                     // ...........*..................
        sub w20, w20, w22                     // ............*.................
        sub v1.4S, v1.4S, v2.4S               // ............*.................
        smaddl x17, w20, w17, x13             // ............*.................
        mul v2.4S, v1.4S, v0.S[0]             // ............*.................
        mul w16, w20, w16                     // .............*................
        sqrdmulh v0.4S, v1.4S, v0.S[1]        // .............*................
        asr x17, x17, #31                     // .............*................
        mls v2.4S, v0.4S, v28.4S              // .............*................
        msub w16, w17, w14, w16               // ..............*...............
        str q3, [x5, #32]                     // ..............*............... // @slothy:writes=["ntt_x5_32"]
        stp w23, w21, [x5, #56]               // ..............*............... // @slothy:writes=["ntt_x5_56", "ntt_x5_60"]
        str q2, [x8, #32]                     // ..............*............... // @slothy:writes=["ntt_x8_32"]
        stp w19, w16, [x8, #56]               // ...............*.............. // @slothy:writes=["ntt_x8_56", "ntt_x8_60"]

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ldp w16, w17, [x7, #24]             // .*.............................
        // ldr q0, [x7]                        // .*.............................
        // ldp w19, w20, [x5, #48]             // *..............................
        // ldr q1, [x5]                        // *..............................
        // ldp w21, w22, [x8, #48]             // *..............................
        // ldr q2, [x8]                        // *..............................
        // add w23, w19, w21                   // .*.............................
        // add v3.4S, v1.4S, v2.4S             // .*.............................
        // sub w19, w19, w21                   // ..*............................
        // sub v1.4S, v1.4S, v2.4S             // ..*............................
        // smaddl x21, w19, w17, x13           // ..*............................
        // mul w19, w19, w16                   // ..*............................
        // srshr v2.4S, v1.4S, #25             // ...*...........................
        // asr x21, x21, #31                   // ...*...........................
        // mls v1.4S, v2.4S, v28.4S            // ...*...........................
        // msub w19, w21, w14, w19             // ...*...........................
        // str q3, [x5]                        // ....*..........................
        // add w21, w20, w22                   // ....*..........................
        // str q1, [x8]                        // ....*..........................
        // sub w20, w20, w22                   // ....*..........................
        // ldr q1, [x5, #16]                   // .....*.........................
        // smaddl x22, w20, w17, x13           // .....*.........................
        // ldr q2, [x8, #16]                   // .....*.........................
        // mul w20, w20, w16                   // .....*.........................
        // asr x22, x22, #31                   // ......*........................
        // add v3.4S, v1.4S, v2.4S             // ......*........................
        // msub w20, w22, w14, w20             // ......*........................
        // sub v1.4S, v1.4S, v2.4S             // ......*........................
        // stp w23, w21, [x5, #48]             // .......*.......................
        // mul v2.4S, v1.4S, v0.S[2]           // .......*.......................
        // stp w19, w20, [x8, #48]             // .......*.......................
        // sqrdmulh v0.4S, v1.4S, v0.S[3]      // .......*.......................
        // ldp w19, w20, [x5, #56]             // ........*......................
        // mls v2.4S, v0.4S, v28.4S            // ........*......................
        // ldp w21, w22, [x8, #56]             // ........*......................
        // add w23, w19, w21                   // .........*.....................
        // str q3, [x5, #16]                   // ........*......................
        // sub w19, w19, w21                   // .........*.....................
        // str q2, [x8, #16]                   // .........*.....................
        // smaddl x21, w19, w17, x13           // .........*.....................
        // ldr q0, [x7, #16]                   // ..........*....................
        // mul w19, w19, w16                   // ..........*....................
        // ldr q1, [x5, #32]                   // ..........*....................
        // asr x21, x21, #31                   // ..........*....................
        // ldr q2, [x8, #32]                   // ...........*...................
        // msub w19, w21, w14, w19             // ...........*...................
        // add v3.4S, v1.4S, v2.4S             // ...........*...................
        // add w21, w20, w22                   // ...........*...................
        // sub w20, w20, w22                   // ............*..................
        // sub v1.4S, v1.4S, v2.4S             // ............*..................
        // smaddl x17, w20, w17, x13           // ............*..................
        // mul v2.4S, v1.4S, v0.S[0]           // ............*..................
        // mul w16, w20, w16                   // .............*.................
        // sqrdmulh v0.4S, v1.4S, v0.S[1]      // .............*.................
        // asr x17, x17, #31                   // .............*.................
        // mls v2.4S, v0.4S, v28.4S            // .............*.................
        // msub w16, w17, w14, w16             // ..............*................
        // str q3, [x5, #32]                   // ..............*................
        // stp w23, w21, [x5, #56]             // ..............*................
        // str q2, [x8, #32]                   // ..............*................
        // stp w19, w16, [x8, #56]             // ...............*...............

        slothy_zone2_end:
    add x5, x5, #64
    add x8, x8, #64
    add x7, x7, #32
    subs x10, x10, #64
    cbz x10, .Lwntt_forward_next
.Lwntt_forward_loop:

    // Reuse one twiddle across the four parallel quadrants.
        slothy_zone3_begin:
                                              // Instructions:    62
                                              // Expected cycles: 15
                                              // Expected IPC:    4.13
                                              //
                                              // ----- cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|----
        ldr q1, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldp w21, w22, [x8, #48]               // *............................. // @slothy:reads=["ntt_x8_48", "ntt_x8_52"]
        ldr q2, [x8]                          // *............................. // @slothy:reads=["ntt_x8_0"]
        ldp w19, w20, [x5, #48]               // *............................. // @slothy:reads=["ntt_x5_48", "ntt_x5_52"]
        ldp w16, w17, [x7, #24]               // .*............................ // @slothy:reads=["ntt_x7_24", "ntt_x7_28"]
        ldr q0, [x7]                          // .*............................ // @slothy:reads=["ntt_x7_0"]
        add w23, w19, w21                     // .*............................
        add v3.4S, v1.4S, v2.4S               // .*............................
        sub w19, w19, w21                     // ..*...........................
        sub v1.4S, v1.4S, v2.4S               // ..*...........................
        smaddl x21, w19, w17, x13             // ..*...........................
        mul v2.4S, v1.4S, v0.S[0]             // ..*...........................
        mul w19, w19, w16                     // ...*..........................
        sqrdmulh v1.4S, v1.4S, v0.S[1]        // ...*..........................
        asr x21, x21, #31                     // ...*..........................
        msub w19, w21, w14, w19               // ...*..........................
        mls v2.4S, v1.4S, v28.4S              // ....*.........................
        add w21, w20, w22                     // ....*.........................
        str q3, [x5]                          // ....*......................... // @slothy:writes=["ntt_x5_0"]
        sub w20, w20, w22                     // ....*.........................
        str q2, [x8]                          // .....*........................ // @slothy:writes=["ntt_x8_0"]
        smaddl x22, w20, w17, x13             // .....*........................
        ldr q1, [x5, #16]                     // .....*........................ // @slothy:reads=["ntt_x5_16"]
        mul w20, w20, w16                     // .....*........................
        ldr q2, [x8, #16]                     // ......*....................... // @slothy:reads=["ntt_x8_16"]
        asr x22, x22, #31                     // ......*.......................
        add v3.4S, v1.4S, v2.4S               // ......*.......................
        msub w20, w22, w14, w20               // ......*.......................
        sub v1.4S, v1.4S, v2.4S               // .......*......................
        stp w23, w21, [x5, #48]               // .......*...................... // @slothy:writes=["ntt_x5_48", "ntt_x5_52"]
        stp w19, w20, [x8, #48]               // .......*...................... // @slothy:writes=["ntt_x8_48", "ntt_x8_52"]
        mul v2.4S, v1.4S, v0.S[2]             // .......*......................
        ldp w19, w20, [x5, #56]               // ........*..................... // @slothy:reads=["ntt_x5_56", "ntt_x5_60"]
        ldp w21, w22, [x8, #56]               // ........*..................... // @slothy:reads=["ntt_x8_56", "ntt_x8_60"]
        str q3, [x5, #16]                     // ........*..................... // @slothy:writes=["ntt_x5_16"]
        sqrdmulh v0.4S, v1.4S, v0.S[3]        // ........*.....................
        add w23, w19, w21                     // .........*....................
        sub w19, w19, w21                     // .........*....................
        mls v2.4S, v0.4S, v28.4S              // .........*....................
        str q2, [x8, #16]                     // .........*.................... // @slothy:writes=["ntt_x8_16"]
        smaddl x21, w19, w17, x13             // ..........*...................
        ldr q0, [x7, #16]                     // ..........*................... // @slothy:reads=["ntt_x7_16"]
        mul w19, w19, w16                     // ..........*...................
        ldr q1, [x5, #32]                     // ..........*................... // @slothy:reads=["ntt_x5_32"]
        asr x21, x21, #31                     // ...........*..................
        msub w19, w21, w14, w19               // ...........*..................
        ldr q2, [x8, #32]                     // ...........*.................. // @slothy:reads=["ntt_x8_32"]
        add w21, w20, w22                     // ...........*..................
        add v3.4S, v1.4S, v2.4S               // ............*.................
        sub w20, w20, w22                     // ............*.................
        sub v1.4S, v1.4S, v2.4S               // ............*.................
        smaddl x17, w20, w17, x13             // ............*.................
        mul v2.4S, v1.4S, v0.S[0]             // .............*................
        mul w16, w20, w16                     // .............*................
        sqrdmulh v0.4S, v1.4S, v0.S[1]        // .............*................
        asr x17, x17, #31                     // .............*................
        mls v2.4S, v0.4S, v28.4S              // ..............*...............
        msub w16, w17, w14, w16               // ..............*...............
        str q3, [x5, #32]                     // ..............*............... // @slothy:writes=["ntt_x5_32"]
        stp w23, w21, [x5, #56]               // ..............*............... // @slothy:writes=["ntt_x5_56", "ntt_x5_60"]
        str q2, [x8, #32]                     // ...............*.............. // @slothy:writes=["ntt_x8_32"]
        stp w19, w16, [x8, #56]               // ...............*.............. // @slothy:writes=["ntt_x8_56", "ntt_x8_60"]

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ldp w16, w17, [x7, #24]             // .*.............................
        // ldr q0, [x7]                        // .*.............................
        // ldp w19, w20, [x5, #48]             // *..............................
        // ldr q1, [x5]                        // *..............................
        // ldp w21, w22, [x8, #48]             // *..............................
        // ldr q2, [x8]                        // *..............................
        // add w23, w19, w21                   // .*.............................
        // add v3.4S, v1.4S, v2.4S             // .*.............................
        // sub w19, w19, w21                   // ..*............................
        // sub v1.4S, v1.4S, v2.4S             // ..*............................
        // smaddl x21, w19, w17, x13           // ..*............................
        // mul v2.4S, v1.4S, v0.S[0]           // ..*............................
        // mul w19, w19, w16                   // ...*...........................
        // sqrdmulh v1.4S, v1.4S, v0.S[1]      // ...*...........................
        // asr x21, x21, #31                   // ...*...........................
        // msub w19, w21, w14, w19             // ...*...........................
        // mls v2.4S, v1.4S, v28.4S            // ....*..........................
        // add w21, w20, w22                   // ....*..........................
        // str q3, [x5]                        // ....*..........................
        // sub w20, w20, w22                   // ....*..........................
        // str q2, [x8]                        // .....*.........................
        // smaddl x22, w20, w17, x13           // .....*.........................
        // ldr q1, [x5, #16]                   // .....*.........................
        // mul w20, w20, w16                   // .....*.........................
        // ldr q2, [x8, #16]                   // ......*........................
        // asr x22, x22, #31                   // ......*........................
        // add v3.4S, v1.4S, v2.4S             // ......*........................
        // msub w20, w22, w14, w20             // ......*........................
        // sub v1.4S, v1.4S, v2.4S             // .......*.......................
        // stp w23, w21, [x5, #48]             // .......*.......................
        // stp w19, w20, [x8, #48]             // .......*.......................
        // mul v2.4S, v1.4S, v0.S[2]           // .......*.......................
        // ldp w19, w20, [x5, #56]             // ........*......................
        // sqrdmulh v0.4S, v1.4S, v0.S[3]      // ........*......................
        // ldp w21, w22, [x8, #56]             // ........*......................
        // mls v2.4S, v0.4S, v28.4S            // .........*.....................
        // add w23, w19, w21                   // .........*.....................
        // str q3, [x5, #16]                   // ........*......................
        // sub w19, w19, w21                   // .........*.....................
        // str q2, [x8, #16]                   // .........*.....................
        // smaddl x21, w19, w17, x13           // ..........*....................
        // ldr q0, [x7, #16]                   // ..........*....................
        // mul w19, w19, w16                   // ..........*....................
        // ldr q1, [x5, #32]                   // ..........*....................
        // asr x21, x21, #31                   // ...........*...................
        // msub w19, w21, w14, w19             // ...........*...................
        // ldr q2, [x8, #32]                   // ...........*...................
        // add w21, w20, w22                   // ...........*...................
        // add v3.4S, v1.4S, v2.4S             // ............*..................
        // sub w20, w20, w22                   // ............*..................
        // sub v1.4S, v1.4S, v2.4S             // ............*..................
        // smaddl x17, w20, w17, x13           // ............*..................
        // mul v2.4S, v1.4S, v0.S[0]           // .............*.................
        // mul w16, w20, w16                   // .............*.................
        // sqrdmulh v0.4S, v1.4S, v0.S[1]      // .............*.................
        // asr x17, x17, #31                   // .............*.................
        // mls v2.4S, v0.4S, v28.4S            // ..............*................
        // msub w16, w17, w14, w16             // ..............*................
        // str q3, [x5, #32]                   // ..............*................
        // stp w23, w21, [x5, #56]             // ..............*................
        // str q2, [x8, #32]                   // ...............*...............
        // stp w19, w16, [x8, #56]             // ...............*...............

        slothy_zone3_end:
    add x5, x5, #64
    add x8, x8, #64
    add x7, x7, #32
    subs x10, x10, #64
    b.ne .Lwntt_forward_loop
.Lwntt_forward_next:
    mov x5, x8
    subs x9, x9, #1
    b.ne .Lwntt_forward_group
    ret
.Lwntt_forward_reduced:
    mov x12, x7
.Lwntt_forward_reduced_group:
    add x8, x5, x6
    mov x10, x6
    mov x7, x12

    // Use the same rounded residue for the unit twiddle without a low multiply.
        slothy_zone4_begin:
                                              // Instructions:    79
                                              // Expected cycles: 19
                                              // Expected IPC:    4.16
                                              //
                                              // ----- cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|----
        ldr q0, [x7]                          // *............................. // @slothy:reads=["ntt_x7_0"]
        ldp w19, w20, [x5, #48]               // *............................. // @slothy:reads=["ntt_x5_48", "ntt_x5_52"]
        ldr q1, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldp w21, w22, [x8, #48]               // *............................. // @slothy:reads=["ntt_x8_48", "ntt_x8_52"]
        ldp w16, w17, [x7, #24]               // .*............................ // @slothy:reads=["ntt_x7_24", "ntt_x7_28"]
        ldr q2, [x8]                          // .*............................ // @slothy:reads=["ntt_x8_0"]
        add w23, w19, w21                     // .*............................
        sub w19, w19, w21                     // .*............................
        add v3.4S, v1.4S, v2.4S               // ..*...........................
        sub v1.4S, v1.4S, v2.4S               // ..*...........................
        smaddl x21, w19, w17, x13             // ..*...........................
        mul w19, w19, w16                     // ..*...........................
        srshr v2.4S, v1.4S, #25               // ...*..........................
        asr x21, x21, #31                     // ...*..........................
        msub w19, w21, w14, w19               // ...*..........................
        mls v1.4S, v2.4S, v28.4S              // ...*..........................
        add w21, w23, w15                     // ....*.........................
        srshr v2.4S, v3.4S, #25               // ....*.........................
        asr w21, w21, #25                     // ....*.........................
        mls v3.4S, v2.4S, v28.4S              // ....*.........................
        msub w21, w21, w14, w23               // .....*........................
        add w23, w20, w22                     // .....*........................
        str q3, [x5]                          // .....*........................ // @slothy:writes=["ntt_x5_0"]
        sub w20, w20, w22                     // .....*........................
        str q1, [x8]                          // ......*....................... // @slothy:writes=["ntt_x8_0"]
        smaddl x22, w20, w17, x13             // ......*.......................
        ldr q1, [x5, #16]                     // ......*....................... // @slothy:reads=["ntt_x5_16"]
        mul w20, w20, w16                     // ......*.......................
        asr x22, x22, #31                     // .......*......................
        ldr q2, [x8, #16]                     // .......*...................... // @slothy:reads=["ntt_x8_16"]
        msub w20, w22, w14, w20               // .......*......................
        add v3.4S, v1.4S, v2.4S               // .......*......................
        add w22, w23, w15                     // ........*.....................
        sub v1.4S, v1.4S, v2.4S               // ........*.....................
        asr w22, w22, #25                     // ........*.....................
        msub w22, w22, w14, w23               // ........*.....................
        mul v2.4S, v1.4S, v0.S[2]             // .........*....................
        stp w21, w22, [x5, #48]               // .........*.................... // @slothy:writes=["ntt_x5_48", "ntt_x5_52"]
        sqrdmulh v0.4S, v1.4S, v0.S[3]        // .........*....................
        stp w19, w20, [x8, #48]               // .........*.................... // @slothy:writes=["ntt_x8_48", "ntt_x8_52"]
        mls v2.4S, v0.4S, v28.4S              // ..........*...................
        ldp w19, w20, [x5, #56]               // ..........*................... // @slothy:reads=["ntt_x5_56", "ntt_x5_60"]
        ldp w21, w22, [x8, #56]               // ..........*................... // @slothy:reads=["ntt_x8_56", "ntt_x8_60"]
        srshr v0.4S, v3.4S, #25               // ..........*...................
        mls v3.4S, v0.4S, v28.4S              // ...........*..................
        add w23, w19, w21                     // ...........*..................
        sub w19, w19, w21                     // ...........*..................
        smaddl x21, w19, w17, x13             // ...........*..................
        mul w19, w19, w16                     // ............*.................
        str q3, [x5, #16]                     // ............*................. // @slothy:writes=["ntt_x5_16"]
        str q2, [x8, #16]                     // ............*................. // @slothy:writes=["ntt_x8_16"]
        asr x21, x21, #31                     // ............*.................
        ldr q0, [x7, #16]                     // .............*................ // @slothy:reads=["ntt_x7_16"]
        msub w19, w21, w14, w19               // .............*................
        ldr q1, [x5, #32]                     // .............*................ // @slothy:reads=["ntt_x5_32"]
        add w21, w23, w15                     // .............*................
        asr w21, w21, #25                     // ..............*...............
        ldr q2, [x8, #32]                     // ..............*............... // @slothy:reads=["ntt_x8_32"]
        msub w21, w21, w14, w23               // ..............*...............
        add v3.4S, v1.4S, v2.4S               // ..............*...............
        add w23, w20, w22                     // ...............*..............
        sub v1.4S, v1.4S, v2.4S               // ...............*..............
        sub w20, w20, w22                     // ...............*..............
        smaddl x17, w20, w17, x13             // ...............*..............
        mul v2.4S, v1.4S, v0.S[0]             // ................*.............
        mul w16, w20, w16                     // ................*.............
        sqrdmulh v0.4S, v1.4S, v0.S[1]        // ................*.............
        asr x17, x17, #31                     // ................*.............
        mls v2.4S, v0.4S, v28.4S              // .................*............
        msub w16, w17, w14, w16               // .................*............
        add w17, w23, w15                     // .................*............
        srshr v0.4S, v3.4S, #25               // .................*............
        asr w17, w17, #25                     // ..................*...........
        mls v3.4S, v0.4S, v28.4S              // ..................*...........
        msub w17, w17, w14, w23               // ..................*...........
        str q3, [x5, #32]                     // ..................*........... // @slothy:writes=["ntt_x5_32"]
        stp w21, w17, [x5, #56]               // ...................*.......... // @slothy:writes=["ntt_x5_56", "ntt_x5_60"]
        str q2, [x8, #32]                     // ...................*.......... // @slothy:writes=["ntt_x8_32"]
        stp w19, w16, [x8, #56]               // ...................*.......... // @slothy:writes=["ntt_x8_56", "ntt_x8_60"]

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ldp w16, w17, [x7, #24]             // .*.............................
        // ldr q0, [x7]                        // *..............................
        // ldp w19, w20, [x5, #48]             // *..............................
        // ldr q1, [x5]                        // *..............................
        // ldp w21, w22, [x8, #48]             // *..............................
        // ldr q2, [x8]                        // .*.............................
        // add w23, w19, w21                   // .*.............................
        // sub w19, w19, w21                   // .*.............................
        // add v3.4S, v1.4S, v2.4S             // ..*............................
        // smaddl x21, w19, w17, x13           // ..*............................
        // sub v1.4S, v1.4S, v2.4S             // ..*............................
        // mul w19, w19, w16                   // ..*............................
        // srshr v2.4S, v1.4S, #25             // ...*...........................
        // asr x21, x21, #31                   // ...*...........................
        // msub w19, w21, w14, w19             // ...*...........................
        // mls v1.4S, v2.4S, v28.4S            // ...*...........................
        // add w21, w23, w15                   // ....*..........................
        // srshr v2.4S, v3.4S, #25             // ....*..........................
        // asr w21, w21, #25                   // ....*..........................
        // mls v3.4S, v2.4S, v28.4S            // ....*..........................
        // msub w21, w21, w14, w23             // .....*.........................
        // add w23, w20, w22                   // .....*.........................
        // str q3, [x5]                        // .....*.........................
        // sub w20, w20, w22                   // .....*.........................
        // str q1, [x8]                        // ......*........................
        // smaddl x22, w20, w17, x13           // ......*........................
        // ldr q1, [x5, #16]                   // ......*........................
        // mul w20, w20, w16                   // ......*........................
        // asr x22, x22, #31                   // .......*.......................
        // ldr q2, [x8, #16]                   // .......*.......................
        // msub w20, w22, w14, w20             // .......*.......................
        // add v3.4S, v1.4S, v2.4S             // .......*.......................
        // add w22, w23, w15                   // ........*......................
        // sub v1.4S, v1.4S, v2.4S             // ........*......................
        // asr w22, w22, #25                   // ........*......................
        // msub w22, w22, w14, w23             // ........*......................
        // mul v2.4S, v1.4S, v0.S[2]           // .........*.....................
        // stp w21, w22, [x5, #48]             // .........*.....................
        // sqrdmulh v0.4S, v1.4S, v0.S[3]      // .........*.....................
        // stp w19, w20, [x8, #48]             // .........*.....................
        // mls v2.4S, v0.4S, v28.4S            // ..........*....................
        // ldp w19, w20, [x5, #56]             // ..........*....................
        // ldp w21, w22, [x8, #56]             // ..........*....................
        // srshr v0.4S, v3.4S, #25             // ..........*....................
        // add w23, w19, w21                   // ...........*...................
        // mls v3.4S, v0.4S, v28.4S            // ...........*...................
        // sub w19, w19, w21                   // ...........*...................
        // str q3, [x5, #16]                   // ............*..................
        // smaddl x21, w19, w17, x13           // ...........*...................
        // mul w19, w19, w16                   // ............*..................
        // str q2, [x8, #16]                   // ............*..................
        // asr x21, x21, #31                   // ............*..................
        // ldr q0, [x7, #16]                   // .............*.................
        // msub w19, w21, w14, w19             // .............*.................
        // ldr q1, [x5, #32]                   // .............*.................
        // add w21, w23, w15                   // .............*.................
        // asr w21, w21, #25                   // ..............*................
        // ldr q2, [x8, #32]                   // ..............*................
        // msub w21, w21, w14, w23             // ..............*................
        // add v3.4S, v1.4S, v2.4S             // ..............*................
        // add w23, w20, w22                   // ...............*...............
        // sub v1.4S, v1.4S, v2.4S             // ...............*...............
        // sub w20, w20, w22                   // ...............*...............
        // smaddl x17, w20, w17, x13           // ...............*...............
        // mul v2.4S, v1.4S, v0.S[0]           // ................*..............
        // mul w16, w20, w16                   // ................*..............
        // sqrdmulh v0.4S, v1.4S, v0.S[1]      // ................*..............
        // asr x17, x17, #31                   // ................*..............
        // mls v2.4S, v0.4S, v28.4S            // .................*.............
        // msub w16, w17, w14, w16             // .................*.............
        // add w17, w23, w15                   // .................*.............
        // srshr v0.4S, v3.4S, #25             // .................*.............
        // asr w17, w17, #25                   // ..................*............
        // mls v3.4S, v0.4S, v28.4S            // ..................*............
        // msub w17, w17, w14, w23             // ..................*............
        // str q3, [x5, #32]                   // ..................*............
        // stp w21, w17, [x5, #56]             // ...................*...........
        // str q2, [x8, #32]                   // ...................*...........
        // stp w19, w16, [x8, #56]             // ...................*...........

        slothy_zone4_end:
    add x5, x5, #64
    add x8, x8, #64
    add x7, x7, #32
    subs x10, x10, #64
    cbz x10, .Lwntt_forward_reduced_next
.Lwntt_forward_reduced_loop:

    // Reuse one twiddle across the four parallel quadrants.
        slothy_zone5_begin:
                                              // Instructions:    80
                                              // Expected cycles: 20
                                              // Expected IPC:    4.00
                                              //
                                              // ----- cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|----
        ldr q0, [x7]                          // *............................. // @slothy:reads=["ntt_x7_0"]
        ldp w19, w20, [x5, #48]               // *............................. // @slothy:reads=["ntt_x5_48", "ntt_x5_52"]
        ldr q1, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldp w21, w22, [x8, #48]               // *............................. // @slothy:reads=["ntt_x8_48", "ntt_x8_52"]
        ldp w16, w17, [x7, #24]               // .*............................ // @slothy:reads=["ntt_x7_24", "ntt_x7_28"]
        ldr q2, [x8]                          // .*............................ // @slothy:reads=["ntt_x8_0"]
        add w23, w19, w21                     // .*............................
        sub w19, w19, w21                     // .*............................
        add v3.4S, v1.4S, v2.4S               // ..*...........................
        sub v1.4S, v1.4S, v2.4S               // ..*...........................
        smaddl x21, w19, w17, x13             // ..*...........................
        mul w19, w19, w16                     // ..*...........................
        mul v2.4S, v1.4S, v0.S[0]             // ...*..........................
        asr x21, x21, #31                     // ...*..........................
        sqrdmulh v1.4S, v1.4S, v0.S[1]        // ...*..........................
        msub w19, w21, w14, w19               // ...*..........................
        add w21, w23, w15                     // ....*.........................
        mls v2.4S, v1.4S, v28.4S              // ....*.........................
        asr w21, w21, #25                     // ....*.........................
        srshr v1.4S, v3.4S, #25               // ....*.........................
        msub w21, w21, w14, w23               // .....*........................
        mls v3.4S, v1.4S, v28.4S              // .....*........................
        add w23, w20, w22                     // .....*........................
        sub w20, w20, w22                     // .....*........................
        str q3, [x5]                          // ......*....................... // @slothy:writes=["ntt_x5_0"]
        smaddl x22, w20, w17, x13             // ......*.......................
        str q2, [x8]                          // ......*....................... // @slothy:writes=["ntt_x8_0"]
        mul w20, w20, w16                     // ......*.......................
        ldr q1, [x5, #16]                     // .......*...................... // @slothy:reads=["ntt_x5_16"]
        asr x22, x22, #31                     // .......*......................
        ldr q2, [x8, #16]                     // .......*...................... // @slothy:reads=["ntt_x8_16"]
        msub w20, w22, w14, w20               // .......*......................
        add w22, w23, w15                     // ........*.....................
        add v3.4S, v1.4S, v2.4S               // ........*.....................
        asr w22, w22, #25                     // ........*.....................
        sub v1.4S, v1.4S, v2.4S               // ........*.....................
        msub w22, w22, w14, w23               // .........*....................
        mul v2.4S, v1.4S, v0.S[2]             // .........*....................
        stp w21, w22, [x5, #48]               // .........*.................... // @slothy:writes=["ntt_x5_48", "ntt_x5_52"]
        stp w19, w20, [x8, #48]               // .........*.................... // @slothy:writes=["ntt_x8_48", "ntt_x8_52"]
        sqrdmulh v0.4S, v1.4S, v0.S[3]        // ..........*...................
        ldp w19, w20, [x5, #56]               // ..........*................... // @slothy:reads=["ntt_x5_56", "ntt_x5_60"]
        ldp w21, w22, [x8, #56]               // ..........*................... // @slothy:reads=["ntt_x8_56", "ntt_x8_60"]
        add w23, w19, w21                     // ..........*...................
        sub w19, w19, w21                     // ...........*..................
        mls v2.4S, v0.4S, v28.4S              // ...........*..................
        srshr v0.4S, v3.4S, #25               // ...........*..................
        smaddl x21, w19, w17, x13             // ...........*..................
        mul w19, w19, w16                     // ............*.................
        mls v3.4S, v0.4S, v28.4S              // ............*.................
        str q3, [x5, #16]                     // ............*................. // @slothy:writes=["ntt_x5_16"]
        str q2, [x8, #16]                     // ............*................. // @slothy:writes=["ntt_x8_16"]
        asr x21, x21, #31                     // .............*................
        ldr q0, [x7, #16]                     // .............*................ // @slothy:reads=["ntt_x7_16"]
        msub w19, w21, w14, w19               // .............*................
        add w21, w23, w15                     // .............*................
        ldr q1, [x5, #32]                     // ..............*............... // @slothy:reads=["ntt_x5_32"]
        asr w21, w21, #25                     // ..............*...............
        ldr q2, [x8, #32]                     // ..............*............... // @slothy:reads=["ntt_x8_32"]
        msub w21, w21, w14, w23               // ..............*...............
        add v3.4S, v1.4S, v2.4S               // ...............*..............
        add w23, w20, w22                     // ...............*..............
        sub v1.4S, v1.4S, v2.4S               // ...............*..............
        sub w20, w20, w22                     // ...............*..............
        smaddl x17, w20, w17, x13             // ................*.............
        mul v2.4S, v1.4S, v0.S[0]             // ................*.............
        mul w16, w20, w16                     // ................*.............
        sqrdmulh v0.4S, v1.4S, v0.S[1]        // ................*.............
        asr x17, x17, #31                     // .................*............
        mls v2.4S, v0.4S, v28.4S              // .................*............
        msub w16, w17, w14, w16               // .................*............
        add w17, w23, w15                     // .................*............
        srshr v0.4S, v3.4S, #25               // ..................*...........
        asr w17, w17, #25                     // ..................*...........
        mls v3.4S, v0.4S, v28.4S              // ..................*...........
        msub w17, w17, w14, w23               // ..................*...........
        str q3, [x5, #32]                     // ...................*.......... // @slothy:writes=["ntt_x5_32"]
        stp w21, w17, [x5, #56]               // ...................*.......... // @slothy:writes=["ntt_x5_56", "ntt_x5_60"]
        str q2, [x8, #32]                     // ...................*.......... // @slothy:writes=["ntt_x8_32"]
        stp w19, w16, [x8, #56]               // ...................*.......... // @slothy:writes=["ntt_x8_56", "ntt_x8_60"]

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ldp w16, w17, [x7, #24]             // .*.............................
        // ldr q0, [x7]                        // *..............................
        // ldp w19, w20, [x5, #48]             // *..............................
        // ldr q1, [x5]                        // *..............................
        // ldp w21, w22, [x8, #48]             // *..............................
        // ldr q2, [x8]                        // .*.............................
        // add w23, w19, w21                   // .*.............................
        // sub w19, w19, w21                   // .*.............................
        // add v3.4S, v1.4S, v2.4S             // ..*............................
        // smaddl x21, w19, w17, x13           // ..*............................
        // sub v1.4S, v1.4S, v2.4S             // ..*............................
        // mul w19, w19, w16                   // ..*............................
        // mul v2.4S, v1.4S, v0.S[0]           // ...*...........................
        // asr x21, x21, #31                   // ...*...........................
        // sqrdmulh v1.4S, v1.4S, v0.S[1]      // ...*...........................
        // msub w19, w21, w14, w19             // ...*...........................
        // add w21, w23, w15                   // ....*..........................
        // mls v2.4S, v1.4S, v28.4S            // ....*..........................
        // asr w21, w21, #25                   // ....*..........................
        // srshr v1.4S, v3.4S, #25             // ....*..........................
        // msub w21, w21, w14, w23             // .....*.........................
        // mls v3.4S, v1.4S, v28.4S            // .....*.........................
        // add w23, w20, w22                   // .....*.........................
        // sub w20, w20, w22                   // .....*.........................
        // str q3, [x5]                        // ......*........................
        // smaddl x22, w20, w17, x13           // ......*........................
        // str q2, [x8]                        // ......*........................
        // mul w20, w20, w16                   // ......*........................
        // ldr q1, [x5, #16]                   // .......*.......................
        // asr x22, x22, #31                   // .......*.......................
        // ldr q2, [x8, #16]                   // .......*.......................
        // msub w20, w22, w14, w20             // .......*.......................
        // add w22, w23, w15                   // ........*......................
        // add v3.4S, v1.4S, v2.4S             // ........*......................
        // asr w22, w22, #25                   // ........*......................
        // sub v1.4S, v1.4S, v2.4S             // ........*......................
        // msub w22, w22, w14, w23             // .........*.....................
        // mul v2.4S, v1.4S, v0.S[2]           // .........*.....................
        // stp w21, w22, [x5, #48]             // .........*.....................
        // stp w19, w20, [x8, #48]             // .........*.....................
        // sqrdmulh v0.4S, v1.4S, v0.S[3]      // ..........*....................
        // ldp w19, w20, [x5, #56]             // ..........*....................
        // mls v2.4S, v0.4S, v28.4S            // ...........*...................
        // ldp w21, w22, [x8, #56]             // ..........*....................
        // srshr v0.4S, v3.4S, #25             // ...........*...................
        // add w23, w19, w21                   // ..........*....................
        // mls v3.4S, v0.4S, v28.4S            // ............*..................
        // sub w19, w19, w21                   // ...........*...................
        // smaddl x21, w19, w17, x13           // ...........*...................
        // str q3, [x5, #16]                   // ............*..................
        // mul w19, w19, w16                   // ............*..................
        // str q2, [x8, #16]                   // ............*..................
        // asr x21, x21, #31                   // .............*.................
        // ldr q0, [x7, #16]                   // .............*.................
        // msub w19, w21, w14, w19             // .............*.................
        // add w21, w23, w15                   // .............*.................
        // ldr q1, [x5, #32]                   // ..............*................
        // asr w21, w21, #25                   // ..............*................
        // ldr q2, [x8, #32]                   // ..............*................
        // msub w21, w21, w14, w23             // ..............*................
        // add v3.4S, v1.4S, v2.4S             // ...............*...............
        // add w23, w20, w22                   // ...............*...............
        // sub v1.4S, v1.4S, v2.4S             // ...............*...............
        // sub w20, w20, w22                   // ...............*...............
        // smaddl x17, w20, w17, x13           // ................*..............
        // mul v2.4S, v1.4S, v0.S[0]           // ................*..............
        // mul w16, w20, w16                   // ................*..............
        // sqrdmulh v0.4S, v1.4S, v0.S[1]      // ................*..............
        // asr x17, x17, #31                   // .................*.............
        // mls v2.4S, v0.4S, v28.4S            // .................*.............
        // msub w16, w17, w14, w16             // .................*.............
        // add w17, w23, w15                   // .................*.............
        // srshr v0.4S, v3.4S, #25             // ..................*............
        // asr w17, w17, #25                   // ..................*............
        // mls v3.4S, v0.4S, v28.4S            // ..................*............
        // msub w17, w17, w14, w23             // ..................*............
        // str q3, [x5, #32]                   // ...................*...........
        // stp w21, w17, [x5, #56]             // ...................*...........
        // str q2, [x8, #32]                   // ...................*...........
        // stp w19, w16, [x8, #56]             // ...................*...........

        slothy_zone5_end:
    add x5, x5, #64
    add x8, x8, #64
    add x7, x7, #32
    subs x10, x10, #64
    b.ne .Lwntt_forward_reduced_loop
.Lwntt_forward_reduced_next:
    mov x5, x8
    subs x9, x9, #1
    b.ne .Lwntt_forward_reduced_group
    ret
.Lwntt_inverse:
    mov x12, x7
.Lwntt_inverse_group:
    add x8, x5, x6
    mov x10, x6
    mov x7, x12

    // Use the same rounded residue for the unit twiddle without a low multiply.
        slothy_zone6_begin:
                                              // Instructions:    61
                                              // Expected cycles: 15
                                              // Expected IPC:    4.07
                                              //
                                              // ----- cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|----
        ldp w16, w17, [x7, #24]               // *............................. // @slothy:reads=["ntt_x7_24", "ntt_x7_28"]
        ldr q0, [x7]                          // *............................. // @slothy:reads=["ntt_x7_0"]
        ldp w21, w22, [x8, #48]               // *............................. // @slothy:reads=["ntt_x8_48", "ntt_x8_52"]
        ldr q2, [x8]                          // *............................. // @slothy:reads=["ntt_x8_0"]
        ldp w19, w20, [x5, #48]               // .*............................ // @slothy:reads=["ntt_x5_48", "ntt_x5_52"]
        ldr q1, [x5]                          // .*............................ // @slothy:reads=["ntt_x5_0"]
        smaddl x23, w21, w17, x13             // .*............................
        srshr v3.4S, v2.4S, #25               // .*............................
        mul w21, w21, w16                     // ..*...........................
        mls v2.4S, v3.4S, v28.4S              // ..*...........................
        asr x23, x23, #31                     // ..*...........................
        msub w21, w23, w14, w21               // ..*...........................
        add v3.4S, v1.4S, v2.4S               // ...*..........................
        add w23, w19, w21                     // ...*..........................
        sub v1.4S, v1.4S, v2.4S               // ...*..........................
        sub w19, w19, w21                     // ...*..........................
        str q3, [x5]                          // ....*......................... // @slothy:writes=["ntt_x5_0"]
        smaddl x21, w22, w17, x13             // ....*.........................
        str q1, [x8]                          // ....*......................... // @slothy:writes=["ntt_x8_0"]
        mul w22, w22, w16                     // ....*.........................
        ldr q1, [x5, #16]                     // .....*........................ // @slothy:reads=["ntt_x5_16"]
        asr x21, x21, #31                     // .....*........................
        ldr q2, [x8, #16]                     // .....*........................ // @slothy:reads=["ntt_x8_16"]
        msub w21, w21, w14, w22               // .....*........................
        add w22, w20, w21                     // ......*.......................
        mul v3.4S, v2.4S, v0.S[2]             // ......*.......................
        sub w20, w20, w21                     // ......*.......................
        sqrdmulh v0.4S, v2.4S, v0.S[3]        // ......*.......................
        stp w23, w22, [x5, #48]               // .......*...................... // @slothy:writes=["ntt_x5_48", "ntt_x5_52"]
        mls v3.4S, v0.4S, v28.4S              // .......*......................
        add v0.4S, v1.4S, v3.4S               // .......*......................
        stp w19, w20, [x8, #48]               // .......*...................... // @slothy:writes=["ntt_x8_48", "ntt_x8_52"]
        sub v1.4S, v1.4S, v3.4S               // ........*.....................
        ldp w21, w22, [x8, #56]               // ........*..................... // @slothy:reads=["ntt_x8_56", "ntt_x8_60"]
        ldp w19, w20, [x5, #56]               // ........*..................... // @slothy:reads=["ntt_x5_56", "ntt_x5_60"]
        str q1, [x8, #16]                     // ........*..................... // @slothy:writes=["ntt_x8_16"]
        str q0, [x5, #16]                     // .........*.................... // @slothy:writes=["ntt_x5_16"]
        smaddl x23, w21, w17, x13             // .........*....................
        mul w21, w21, w16                     // .........*....................
        asr x23, x23, #31                     // .........*....................
        ldr q0, [x7, #16]                     // ..........*................... // @slothy:reads=["ntt_x7_16"]
        msub w21, w23, w14, w21               // ..........*...................
        ldr q1, [x5, #32]                     // ..........*................... // @slothy:reads=["ntt_x5_32"]
        add w23, w19, w21                     // ..........*...................
        ldr q2, [x8, #32]                     // ...........*.................. // @slothy:reads=["ntt_x8_32"]
        sub w19, w19, w21                     // ...........*..................
        mul v3.4S, v2.4S, v0.S[0]             // ...........*..................
        smaddl x17, w22, w17, x13             // ...........*..................
        mul w16, w22, w16                     // ............*.................
        sqrdmulh v0.4S, v2.4S, v0.S[1]        // ............*.................
        asr x17, x17, #31                     // ............*.................
        mls v3.4S, v0.4S, v28.4S              // ............*.................
        msub w16, w17, w14, w16               // .............*................
        add v0.4S, v1.4S, v3.4S               // .............*................
        add w17, w20, w16                     // .............*................
        sub v1.4S, v1.4S, v3.4S               // .............*................
        sub w16, w20, w16                     // ..............*...............
        str q0, [x5, #32]                     // ..............*............... // @slothy:writes=["ntt_x5_32"]
        stp w23, w17, [x5, #56]               // ..............*............... // @slothy:writes=["ntt_x5_56", "ntt_x5_60"]
        str q1, [x8, #32]                     // ..............*............... // @slothy:writes=["ntt_x8_32"]
        stp w19, w16, [x8, #56]               // ...............*.............. // @slothy:writes=["ntt_x8_56", "ntt_x8_60"]

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ldp w16, w17, [x7, #24]             // *..............................
        // ldr q0, [x7]                        // *..............................
        // ldp w19, w20, [x5, #48]             // .*.............................
        // ldr q1, [x5]                        // .*.............................
        // ldp w21, w22, [x8, #48]             // *..............................
        // ldr q2, [x8]                        // *..............................
        // smaddl x23, w21, w17, x13           // .*.............................
        // srshr v3.4S, v2.4S, #25             // .*.............................
        // mul w21, w21, w16                   // ..*............................
        // mls v2.4S, v3.4S, v28.4S            // ..*............................
        // asr x23, x23, #31                   // ..*............................
        // msub w21, w23, w14, w21             // ..*............................
        // add v3.4S, v1.4S, v2.4S             // ...*...........................
        // add w23, w19, w21                   // ...*...........................
        // sub v1.4S, v1.4S, v2.4S             // ...*...........................
        // sub w19, w19, w21                   // ...*...........................
        // str q3, [x5]                        // ....*..........................
        // smaddl x21, w22, w17, x13           // ....*..........................
        // str q1, [x8]                        // ....*..........................
        // mul w22, w22, w16                   // ....*..........................
        // ldr q1, [x5, #16]                   // .....*.........................
        // asr x21, x21, #31                   // .....*.........................
        // ldr q2, [x8, #16]                   // .....*.........................
        // msub w21, w21, w14, w22             // .....*.........................
        // add w22, w20, w21                   // ......*........................
        // mul v3.4S, v2.4S, v0.S[2]           // ......*........................
        // sub w20, w20, w21                   // ......*........................
        // sqrdmulh v0.4S, v2.4S, v0.S[3]      // ......*........................
        // stp w23, w22, [x5, #48]             // .......*.......................
        // mls v3.4S, v0.4S, v28.4S            // .......*.......................
        // stp w19, w20, [x8, #48]             // .......*.......................
        // add v0.4S, v1.4S, v3.4S             // .......*.......................
        // ldp w19, w20, [x5, #56]             // ........*......................
        // sub v1.4S, v1.4S, v3.4S             // ........*......................
        // ldp w21, w22, [x8, #56]             // ........*......................
        // smaddl x23, w21, w17, x13           // .........*.....................
        // str q0, [x5, #16]                   // .........*.....................
        // mul w21, w21, w16                   // .........*.....................
        // str q1, [x8, #16]                   // ........*......................
        // asr x23, x23, #31                   // .........*.....................
        // ldr q0, [x7, #16]                   // ..........*....................
        // msub w21, w23, w14, w21             // ..........*....................
        // ldr q1, [x5, #32]                   // ..........*....................
        // add w23, w19, w21                   // ..........*....................
        // ldr q2, [x8, #32]                   // ...........*...................
        // sub w19, w19, w21                   // ...........*...................
        // mul v3.4S, v2.4S, v0.S[0]           // ...........*...................
        // smaddl x17, w22, w17, x13           // ...........*...................
        // mul w16, w22, w16                   // ............*..................
        // sqrdmulh v0.4S, v2.4S, v0.S[1]      // ............*..................
        // asr x17, x17, #31                   // ............*..................
        // mls v3.4S, v0.4S, v28.4S            // ............*..................
        // msub w16, w17, w14, w16             // .............*.................
        // add v0.4S, v1.4S, v3.4S             // .............*.................
        // add w17, w20, w16                   // .............*.................
        // sub v1.4S, v1.4S, v3.4S             // .............*.................
        // sub w16, w20, w16                   // ..............*................
        // str q0, [x5, #32]                   // ..............*................
        // stp w23, w17, [x5, #56]             // ..............*................
        // str q1, [x8, #32]                   // ..............*................
        // stp w19, w16, [x8, #56]             // ...............*...............

        slothy_zone6_end:
    add x5, x5, #64
    add x8, x8, #64
    add x7, x7, #32
    subs x10, x10, #64
    cbz x10, .Lwntt_inverse_next
.Lwntt_inverse_loop:

    // Reuse one twiddle across the four parallel quadrants.
        slothy_zone7_begin:
                                              // Instructions:    62
                                              // Expected cycles: 15
                                              // Expected IPC:    4.13
                                              //
                                              // ----- cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|----
        ldp w16, w17, [x7, #24]               // *............................. // @slothy:reads=["ntt_x7_24", "ntt_x7_28"]
        ldr q0, [x7]                          // *............................. // @slothy:reads=["ntt_x7_0"]
        ldp w21, w22, [x8, #48]               // *............................. // @slothy:reads=["ntt_x8_48", "ntt_x8_52"]
        ldr q2, [x8]                          // *............................. // @slothy:reads=["ntt_x8_0"]
        ldp w19, w20, [x5, #48]               // .*............................ // @slothy:reads=["ntt_x5_48", "ntt_x5_52"]
        ldr q1, [x5]                          // .*............................ // @slothy:reads=["ntt_x5_0"]
        smaddl x23, w21, w17, x13             // .*............................
        mul v3.4S, v2.4S, v0.S[0]             // .*............................
        mul w21, w21, w16                     // ..*...........................
        sqrdmulh v2.4S, v2.4S, v0.S[1]        // ..*...........................
        asr x23, x23, #31                     // ..*...........................
        mls v3.4S, v2.4S, v28.4S              // ..*...........................
        msub w21, w23, w14, w21               // ...*..........................
        add v2.4S, v1.4S, v3.4S               // ...*..........................
        add w23, w19, w21                     // ...*..........................
        sub w19, w19, w21                     // ...*..........................
        sub v1.4S, v1.4S, v3.4S               // ....*.........................
        smaddl x21, w22, w17, x13             // ....*.........................
        str q2, [x5]                          // ....*......................... // @slothy:writes=["ntt_x5_0"]
        mul w22, w22, w16                     // ....*.........................
        str q1, [x8]                          // .....*........................ // @slothy:writes=["ntt_x8_0"]
        asr x21, x21, #31                     // .....*........................
        ldr q1, [x5, #16]                     // .....*........................ // @slothy:reads=["ntt_x5_16"]
        msub w21, w21, w14, w22               // .....*........................
        ldr q2, [x8, #16]                     // ......*....................... // @slothy:reads=["ntt_x8_16"]
        add w22, w20, w21                     // ......*.......................
        mul v3.4S, v2.4S, v0.S[2]             // ......*.......................
        sub w20, w20, w21                     // ......*.......................
        sqrdmulh v0.4S, v2.4S, v0.S[3]        // .......*......................
        stp w23, w22, [x5, #48]               // .......*...................... // @slothy:writes=["ntt_x5_48", "ntt_x5_52"]
        stp w19, w20, [x8, #48]               // .......*...................... // @slothy:writes=["ntt_x8_48", "ntt_x8_52"]
        mls v3.4S, v0.4S, v28.4S              // .......*......................
        ldp w19, w20, [x5, #56]               // ........*..................... // @slothy:reads=["ntt_x5_56", "ntt_x5_60"]
        ldp w21, w22, [x8, #56]               // ........*..................... // @slothy:reads=["ntt_x8_56", "ntt_x8_60"]
        smaddl x23, w21, w17, x13             // ........*.....................
        add v0.4S, v1.4S, v3.4S               // ........*.....................
        mul w21, w21, w16                     // .........*....................
        sub v1.4S, v1.4S, v3.4S               // .........*....................
        str q0, [x5, #16]                     // .........*.................... // @slothy:writes=["ntt_x5_16"]
        str q1, [x8, #16]                     // .........*.................... // @slothy:writes=["ntt_x8_16"]
        asr x23, x23, #31                     // ..........*...................
        ldr q0, [x7, #16]                     // ..........*................... // @slothy:reads=["ntt_x7_16"]
        msub w21, w23, w14, w21               // ..........*...................
        ldr q1, [x5, #32]                     // ..........*................... // @slothy:reads=["ntt_x5_32"]
        add w23, w19, w21                     // ...........*..................
        sub w19, w19, w21                     // ...........*..................
        ldr q2, [x8, #32]                     // ...........*.................. // @slothy:reads=["ntt_x8_32"]
        smaddl x17, w22, w17, x13             // ...........*..................
        mul v3.4S, v2.4S, v0.S[0]             // ............*.................
        mul w16, w22, w16                     // ............*.................
        sqrdmulh v0.4S, v2.4S, v0.S[1]        // ............*.................
        asr x17, x17, #31                     // ............*.................
        mls v3.4S, v0.4S, v28.4S              // .............*................
        msub w16, w17, w14, w16               // .............*................
        add v0.4S, v1.4S, v3.4S               // .............*................
        add w17, w20, w16                     // .............*................
        sub v1.4S, v1.4S, v3.4S               // ..............*...............
        sub w16, w20, w16                     // ..............*...............
        str q0, [x5, #32]                     // ..............*............... // @slothy:writes=["ntt_x5_32"]
        stp w23, w17, [x5, #56]               // ..............*............... // @slothy:writes=["ntt_x5_56", "ntt_x5_60"]
        str q1, [x8, #32]                     // ...............*.............. // @slothy:writes=["ntt_x8_32"]
        stp w19, w16, [x8, #56]               // ...............*.............. // @slothy:writes=["ntt_x8_56", "ntt_x8_60"]

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ldp w16, w17, [x7, #24]             // *..............................
        // ldr q0, [x7]                        // *..............................
        // ldp w19, w20, [x5, #48]             // .*.............................
        // ldr q1, [x5]                        // .*.............................
        // ldp w21, w22, [x8, #48]             // *..............................
        // ldr q2, [x8]                        // *..............................
        // smaddl x23, w21, w17, x13           // .*.............................
        // mul v3.4S, v2.4S, v0.S[0]           // .*.............................
        // mul w21, w21, w16                   // ..*............................
        // sqrdmulh v2.4S, v2.4S, v0.S[1]      // ..*............................
        // asr x23, x23, #31                   // ..*............................
        // mls v3.4S, v2.4S, v28.4S            // ..*............................
        // msub w21, w23, w14, w21             // ...*...........................
        // add v2.4S, v1.4S, v3.4S             // ...*...........................
        // add w23, w19, w21                   // ...*...........................
        // sub w19, w19, w21                   // ...*...........................
        // sub v1.4S, v1.4S, v3.4S             // ....*..........................
        // smaddl x21, w22, w17, x13           // ....*..........................
        // str q2, [x5]                        // ....*..........................
        // mul w22, w22, w16                   // ....*..........................
        // str q1, [x8]                        // .....*.........................
        // asr x21, x21, #31                   // .....*.........................
        // ldr q1, [x5, #16]                   // .....*.........................
        // msub w21, w21, w14, w22             // .....*.........................
        // ldr q2, [x8, #16]                   // ......*........................
        // add w22, w20, w21                   // ......*........................
        // mul v3.4S, v2.4S, v0.S[2]           // ......*........................
        // sub w20, w20, w21                   // ......*........................
        // sqrdmulh v0.4S, v2.4S, v0.S[3]      // .......*.......................
        // stp w23, w22, [x5, #48]             // .......*.......................
        // stp w19, w20, [x8, #48]             // .......*.......................
        // mls v3.4S, v0.4S, v28.4S            // .......*.......................
        // ldp w19, w20, [x5, #56]             // ........*......................
        // add v0.4S, v1.4S, v3.4S             // ........*......................
        // ldp w21, w22, [x8, #56]             // ........*......................
        // sub v1.4S, v1.4S, v3.4S             // .........*.....................
        // smaddl x23, w21, w17, x13           // ........*......................
        // str q0, [x5, #16]                   // .........*.....................
        // mul w21, w21, w16                   // .........*.....................
        // str q1, [x8, #16]                   // .........*.....................
        // asr x23, x23, #31                   // ..........*....................
        // ldr q0, [x7, #16]                   // ..........*....................
        // msub w21, w23, w14, w21             // ..........*....................
        // ldr q1, [x5, #32]                   // ..........*....................
        // add w23, w19, w21                   // ...........*...................
        // sub w19, w19, w21                   // ...........*...................
        // ldr q2, [x8, #32]                   // ...........*...................
        // smaddl x17, w22, w17, x13           // ...........*...................
        // mul v3.4S, v2.4S, v0.S[0]           // ............*..................
        // mul w16, w22, w16                   // ............*..................
        // sqrdmulh v0.4S, v2.4S, v0.S[1]      // ............*..................
        // asr x17, x17, #31                   // ............*..................
        // mls v3.4S, v0.4S, v28.4S            // .............*.................
        // msub w16, w17, w14, w16             // .............*.................
        // add v0.4S, v1.4S, v3.4S             // .............*.................
        // add w17, w20, w16                   // .............*.................
        // sub v1.4S, v1.4S, v3.4S             // ..............*................
        // sub w16, w20, w16                   // ..............*................
        // str q0, [x5, #32]                   // ..............*................
        // stp w23, w17, [x5, #56]             // ..............*................
        // str q1, [x8, #32]                   // ...............*...............
        // stp w19, w16, [x8, #56]             // ...............*...............

        slothy_zone7_end:
    add x5, x5, #64
    add x8, x8, #64
    add x7, x7, #32
    subs x10, x10, #64
    b.ne .Lwntt_inverse_loop
.Lwntt_inverse_next:
    mov x5, x8
    subs x9, x9, #1
    b.ne .Lwntt_inverse_group
    ret
.Lwntt_spectral_00000000:

    // Keep the smallest transforms and the point products in quadrant lanes.
        slothy_zone8_begin:
                                                // Instructions:    205
                                                // Expected cycles: 51
                                                // Expected IPC:    4.02
                                                //
                                                // ---------------- cycle (expected) ---------------->
                                                // 0                        25                       50
                                                // |------------------------|------------------------|
        ldr q8, [x5]                            // *.................................................. // @slothy:reads=["ntt_x5_0"]
        ldr q12, [x5, #64]                      // *.................................................. // @slothy:reads=["ntt_x5_64"]
        ldr q13, [x5, #80]                      // *.................................................. // @slothy:reads=["ntt_x5_80"]
        ldr q9, [x5, #16]                       // *.................................................. // @slothy:reads=["ntt_x5_16"]
        ldr d4, [x7, #32]                       // .*................................................. // @slothy:reads=["ntt_x7_32"]
        ldr q14, [x5, #96]                      // .*................................................. // @slothy:reads=["ntt_x5_96"]
        ldr d3, [x7, #24]                       // .*................................................. // @slothy:reads=["ntt_x7_24"]
        ldr d0, [x7]                            // .*................................................. // @slothy:reads=["ntt_x7_0"]
        add v16.4S, v8.4S, v12.4S               // ..*................................................
        sub v8.4S, v8.4S, v12.4S                // ..*................................................
        ldr d5, [x7, #40]                       // ..*................................................ // @slothy:reads=["ntt_x7_40"]
        ldr d1, [x7, #8]                        // ..*................................................ // @slothy:reads=["ntt_x7_8"]
        ldr q15, [x5, #112]                     // ...*............................................... // @slothy:reads=["ntt_x5_112"]
        add v12.4S, v9.4S, v13.4S               // ...*...............................................
        sub v9.4S, v9.4S, v13.4S                // ...*...............................................
        ldr d2, [x7, #16]                       // ...*............................................... // @slothy:reads=["ntt_x7_16"]
        mul v13.4S, v9.4S, v0.S[0]              // ....*..............................................
        ldr d6, [x7, #48]                       // ....*.............................................. // @slothy:reads=["ntt_x7_48"]
        ldr d7, [x7, #56]                       // ....*.............................................. // @slothy:reads=["ntt_x7_56"]
        ldr q10, [x5, #32]                      // ....*.............................................. // @slothy:reads=["ntt_x5_32"]
        sqrdmulh v9.4S, v9.4S, v0.S[1]          // .....*.............................................
        ldr q11, [x5, #48]                      // .....*............................................. // @slothy:reads=["ntt_x5_48"]
        mls v13.4S, v9.4S, v28.4S               // .....*.............................................
        add v9.4S, v10.4S, v14.4S               // .....*.............................................
        sub v10.4S, v10.4S, v14.4S              // ......*............................................
        mul v14.4S, v10.4S, v1.S[0]             // ......*............................................
        sqrdmulh v10.4S, v10.4S, v1.S[1]        // ......*............................................
        mls v14.4S, v10.4S, v28.4S              // ......*............................................
        add v10.4S, v11.4S, v15.4S              // .......*...........................................
        sub v11.4S, v11.4S, v15.4S              // .......*...........................................
        mul v15.4S, v11.4S, v2.S[0]             // .......*...........................................
        sqrdmulh v11.4S, v11.4S, v2.S[1]        // .......*...........................................
        mls v15.4S, v11.4S, v28.4S              // ........*..........................................
        add v11.4S, v16.4S, v9.4S               // ........*..........................................
        sub v9.4S, v16.4S, v9.4S                // ........*..........................................
        add v16.4S, v12.4S, v10.4S              // ........*..........................................
        sub v10.4S, v12.4S, v10.4S              // .........*.........................................
        mul v12.4S, v10.4S, v3.S[0]             // .........*.........................................
        sqrdmulh v10.4S, v10.4S, v3.S[1]        // .........*.........................................
        mls v12.4S, v10.4S, v28.4S              // .........*.........................................
        add v10.4S, v8.4S, v14.4S               // ..........*........................................
        sub v8.4S, v8.4S, v14.4S                // ..........*........................................
        add v14.4S, v13.4S, v15.4S              // ..........*........................................
        sub v13.4S, v13.4S, v15.4S              // ..........*........................................
        mul v15.4S, v13.4S, v3.S[0]             // ...........*.......................................
        sqrdmulh v13.4S, v13.4S, v3.S[1]        // ...........*.......................................
        mls v15.4S, v13.4S, v28.4S              // ...........*.......................................
        add v13.4S, v11.4S, v16.4S              // ...........*.......................................
        sub v11.4S, v11.4S, v16.4S              // ............*......................................
        add v16.4S, v9.4S, v12.4S               // ............*......................................
        sub v9.4S, v9.4S, v12.4S                // ............*......................................
        add v12.4S, v10.4S, v14.4S              // ............*......................................
        sub v10.4S, v10.4S, v14.4S              // .............*.....................................
        add v14.4S, v8.4S, v15.4S               // .............*.....................................
        sub v8.4S, v8.4S, v15.4S                // .............*.....................................
        ldr q15, [x8]                           // .............*..................................... // @slothy:reads=["ntt_x8_0"]
        ldr q17, [x8, #16]                      // ..............*.................................... // @slothy:reads=["ntt_x8_16"]
        ldr q18, [x8, #32]                      // ..............*.................................... // @slothy:reads=["ntt_x8_32"]
        ldr q19, [x8, #48]                      // ..............*.................................... // @slothy:reads=["ntt_x8_48"]
        ldr q20, [x8, #64]                      // ..............*.................................... // @slothy:reads=["ntt_x8_64"]
        ldr q21, [x8, #80]                      // ...............*................................... // @slothy:reads=["ntt_x8_80"]
        ldr q22, [x8, #96]                      // ...............*................................... // @slothy:reads=["ntt_x8_96"]
        ldr q23, [x8, #112]                     // ...............*................................... // @slothy:reads=["ntt_x8_112"]
        add v24.4S, v15.4S, v20.4S              // ...............*...................................
        sub v15.4S, v15.4S, v20.4S              // ................*..................................
        add v20.4S, v17.4S, v21.4S              // ................*..................................
        sub v17.4S, v17.4S, v21.4S              // ................*..................................
        mul v21.4S, v17.4S, v0.S[0]             // ................*..................................
        sqrdmulh v0.4S, v17.4S, v0.S[1]         // .................*.................................
        mls v21.4S, v0.4S, v28.4S               // .................*.................................
        add v0.4S, v18.4S, v22.4S               // .................*.................................
        sub v17.4S, v18.4S, v22.4S              // .................*.................................
        mul v18.4S, v17.4S, v1.S[0]             // ..................*................................
        sqrdmulh v1.4S, v17.4S, v1.S[1]         // ..................*................................
        mls v18.4S, v1.4S, v28.4S               // ..................*................................
        add v1.4S, v19.4S, v23.4S               // ..................*................................
        sub v17.4S, v19.4S, v23.4S              // ...................*...............................
        mul v19.4S, v17.4S, v2.S[0]             // ...................*...............................
        sqrdmulh v2.4S, v17.4S, v2.S[1]         // ...................*...............................
        mls v19.4S, v2.4S, v28.4S               // ...................*...............................
        add v2.4S, v24.4S, v0.4S                // ....................*..............................
        sub v0.4S, v24.4S, v0.4S                // ....................*..............................
        add v17.4S, v20.4S, v1.4S               // ....................*..............................
        sub v1.4S, v20.4S, v1.4S                // ....................*..............................
        mul v20.4S, v1.4S, v3.S[0]              // .....................*.............................
        sqrdmulh v1.4S, v1.4S, v3.S[1]          // .....................*.............................
        mls v20.4S, v1.4S, v28.4S               // .....................*.............................
        add v1.4S, v15.4S, v18.4S               // .....................*.............................
        sub v15.4S, v15.4S, v18.4S              // ......................*............................
        add v18.4S, v21.4S, v19.4S              // ......................*............................
        sub v19.4S, v21.4S, v19.4S              // ......................*............................
        mul v21.4S, v19.4S, v3.S[0]             // ......................*............................
        sqrdmulh v3.4S, v19.4S, v3.S[1]         // .......................*...........................
        mls v21.4S, v3.4S, v28.4S               // .......................*...........................
        add v3.4S, v2.4S, v17.4S                // .......................*...........................
        sub v2.4S, v2.4S, v17.4S                // .......................*...........................
        add v17.4S, v0.4S, v20.4S               // ........................*..........................
        sub v0.4S, v0.4S, v20.4S                // ........................*..........................
        add v19.4S, v1.4S, v18.4S               // ........................*..........................
        sub v1.4S, v1.4S, v18.4S                // ........................*..........................
        add v18.4S, v15.4S, v21.4S              // .........................*.........................
        sub v15.4S, v15.4S, v21.4S              // .........................*.........................
        smull v20.2D, v13.2S, v3.2S             // .........................*.........................
        smull2 v3.2D, v13.4S, v3.4S             // .........................*.........................
        smull v13.2D, v11.2S, v2.2S             // ..........................*........................
        smull2 v2.2D, v11.4S, v2.4S             // ..........................*........................
        uzp1 v11.4S, v13.4S, v2.4S              // ..........................*........................
        mul v11.4S, v11.4S, v29.4S              // ..........................*........................
        smlsl2 v2.2D, v11.4S, v28.4S            // ...........................*.......................
        smlsl v13.2D, v11.2S, v28.2S            // ...........................*.......................
        smull v11.2D, v16.2S, v17.2S            // ...........................*.......................
        uzp2 v2.4S, v13.4S, v2.4S               // ...........................*.......................
        smull2 v13.2D, v16.4S, v17.4S           // ............................*......................
        uzp1 v16.4S, v11.4S, v13.4S             // ............................*......................
        mul v16.4S, v16.4S, v29.4S              // ............................*......................
        smlsl v11.2D, v16.2S, v28.2S            // ............................*......................
        smlsl2 v13.2D, v16.4S, v28.4S           // .............................*.....................
        uzp2 v11.4S, v11.4S, v13.4S             // .............................*.....................
        uzp1 v13.4S, v20.4S, v3.4S              // .............................*.....................
        mul v13.4S, v13.4S, v29.4S              // .............................*.....................
        smlsl v20.2D, v13.2S, v28.2S            // ..............................*....................
        smlsl2 v3.2D, v13.4S, v28.4S            // ..............................*....................
        smull v13.2D, v9.2S, v0.2S              // ..............................*....................
        smull2 v0.2D, v9.4S, v0.4S              // ..............................*....................
        uzp2 v3.4S, v20.4S, v3.4S               // ...............................*...................
        uzp1 v9.4S, v13.4S, v0.4S               // ...............................*...................
        mul v9.4S, v9.4S, v29.4S                // ...............................*...................
        smlsl v13.2D, v9.2S, v28.2S             // ...............................*...................
        smlsl2 v0.2D, v9.4S, v28.4S             // ................................*..................
        uzp2 v0.4S, v13.4S, v0.4S               // ................................*..................
        smull v9.2D, v12.2S, v19.2S             // ................................*..................
        smull2 v12.2D, v12.4S, v19.4S           // ................................*..................
        uzp1 v13.4S, v9.4S, v12.4S              // .................................*.................
        mul v13.4S, v13.4S, v29.4S              // .................................*.................
        smlsl v9.2D, v13.2S, v28.2S             // .................................*.................
        smlsl2 v12.2D, v13.4S, v28.4S           // .................................*.................
        uzp2 v9.4S, v9.4S, v12.4S               // ..................................*................
        smull v12.2D, v10.2S, v1.2S             // ..................................*................
        smull2 v1.2D, v10.4S, v1.4S             // ..................................*................
        uzp1 v10.4S, v12.4S, v1.4S              // ..................................*................
        mul v10.4S, v10.4S, v29.4S              // ...................................*...............
        smlsl v12.2D, v10.2S, v28.2S            // ...................................*...............
        smlsl2 v1.2D, v10.4S, v28.4S            // ...................................*...............
        uzp2 v1.4S, v12.4S, v1.4S               // ...................................*...............
        smull v10.2D, v14.2S, v18.2S            // ....................................*..............
        smull2 v12.2D, v14.4S, v18.4S           // ....................................*..............
        uzp1 v13.4S, v10.4S, v12.4S             // ....................................*..............
        mul v13.4S, v13.4S, v29.4S              // ....................................*..............
        smlsl v10.2D, v13.2S, v28.2S            // .....................................*.............
        smlsl2 v12.2D, v13.4S, v28.4S           // .....................................*.............
        uzp2 v10.4S, v10.4S, v12.4S             // .....................................*.............
        smull v12.2D, v8.2S, v15.2S             // .....................................*.............
        smull2 v8.2D, v8.4S, v15.4S             // ......................................*............
        uzp1 v13.4S, v12.4S, v8.4S              // ......................................*............
        mul v13.4S, v13.4S, v29.4S              // ......................................*............
        smlsl v12.2D, v13.2S, v28.2S            // ......................................*............
        smlsl2 v8.2D, v13.4S, v28.4S            // .......................................*...........
        uzp2 v8.4S, v12.4S, v8.4S               // .......................................*...........
        add v12.4S, v3.4S, v2.4S                // .......................................*...........
        sub v2.4S, v3.4S, v2.4S                 // .......................................*...........
        add v3.4S, v11.4S, v0.4S                // ........................................*..........
        sub v0.4S, v11.4S, v0.4S                // ........................................*..........
        add v11.4S, v9.4S, v1.4S                // ........................................*..........
        sub v1.4S, v9.4S, v1.4S                 // ........................................*..........
        add v9.4S, v10.4S, v8.4S                // .........................................*.........
        sub v8.4S, v10.4S, v8.4S                // .........................................*.........
        add v10.4S, v12.4S, v3.4S               // .........................................*.........
        sub v3.4S, v12.4S, v3.4S                // .........................................*.........
        mul v12.4S, v0.4S, v7.S[0]              // ..........................................*........
        sqrdmulh v0.4S, v0.4S, v7.S[1]          // ..........................................*........
        mls v12.4S, v0.4S, v28.4S               // ..........................................*........
        add v0.4S, v2.4S, v12.4S                // ..........................................*........
        sub v2.4S, v2.4S, v12.4S                // ...........................................*.......
        add v12.4S, v11.4S, v9.4S               // ...........................................*.......
        sub v9.4S, v11.4S, v9.4S                // ...........................................*.......
        mul v11.4S, v8.4S, v7.S[0]              // ...........................................*.......
        sqrdmulh v7.4S, v8.4S, v7.S[1]          // ............................................*......
        mls v11.4S, v7.4S, v28.4S               // ............................................*......
        add v7.4S, v1.4S, v11.4S                // ............................................*......
        sub v1.4S, v1.4S, v11.4S                // ............................................*......
        add v8.4S, v10.4S, v12.4S               // .............................................*.....
        sub v10.4S, v10.4S, v12.4S              // .............................................*.....
        mul v11.4S, v7.4S, v4.S[0]              // .............................................*.....
        sqrdmulh v4.4S, v7.4S, v4.S[1]          // .............................................*.....
        mls v11.4S, v4.4S, v28.4S               // ..............................................*....
        add v4.4S, v0.4S, v11.4S                // ..............................................*....
        sub v0.4S, v0.4S, v11.4S                // ..............................................*....
        mul v7.4S, v9.4S, v5.S[0]               // ..............................................*....
        sqrdmulh v5.4S, v9.4S, v5.S[1]          // ...............................................*...
        mls v7.4S, v5.4S, v28.4S                // ...............................................*...
        add v5.4S, v3.4S, v7.4S                 // ...............................................*...
        sub v3.4S, v3.4S, v7.4S                 // ...............................................*...
        mul v7.4S, v1.4S, v6.S[0]               // ................................................*..
        sqrdmulh v1.4S, v1.4S, v6.S[1]          // ................................................*..
        mls v7.4S, v1.4S, v28.4S                // ................................................*..
        add v1.4S, v2.4S, v7.4S                 // ................................................*..
        sub v2.4S, v2.4S, v7.4S                 // .................................................*.
        str q8, [x5]                            // .................................................*. // @slothy:writes=["ntt_x5_0"]
        str q4, [x5, #16]                       // .................................................*. // @slothy:writes=["ntt_x5_16"]
        str q5, [x5, #32]                       // .................................................*. // @slothy:writes=["ntt_x5_32"]
        str q1, [x5, #48]                       // ..................................................* // @slothy:writes=["ntt_x5_48"]
        str q10, [x5, #64]                      // ..................................................* // @slothy:writes=["ntt_x5_64"]
        str q0, [x5, #80]                       // ..................................................* // @slothy:writes=["ntt_x5_80"]
        str q3, [x5, #96]                       // ..................................................* // @slothy:writes=["ntt_x5_96"]
        str q2, [x5, #112]                      // ...................................................* // @slothy:writes=["ntt_x5_112"]

                                                 // ---------------- cycle (expected) ----------------->
                                                 // 0                        25                       50
                                                 // |------------------------|------------------------|-
        // ldr d0, [x7]                          // .*..................................................
        // ldr d1, [x7, #8]                      // ..*.................................................
        // ldr d2, [x7, #16]                     // ...*................................................
        // ldr d3, [x7, #24]                     // .*..................................................
        // ldr d4, [x7, #32]                     // .*..................................................
        // ldr d5, [x7, #40]                     // ..*.................................................
        // ldr d6, [x7, #48]                     // ....*...............................................
        // ldr d7, [x7, #56]                     // ....*...............................................
        // ldr q8, [x5]                          // *...................................................
        // ldr q9, [x5, #16]                     // *...................................................
        // ldr q10, [x5, #32]                    // ....*...............................................
        // ldr q11, [x5, #48]                    // .....*..............................................
        // ldr q12, [x5, #64]                    // *...................................................
        // ldr q13, [x5, #80]                    // *...................................................
        // ldr q14, [x5, #96]                    // .*..................................................
        // ldr q15, [x5, #112]                   // ...*................................................
        // add v16.4S, v8.4S, v12.4S             // ..*.................................................
        // sub v8.4S, v8.4S, v12.4S              // ..*.................................................
        // add v12.4S, v9.4S, v13.4S             // ...*................................................
        // sub v9.4S, v9.4S, v13.4S              // ...*................................................
        // mul v13.4S, v9.4S, v0.S[0]            // ....*...............................................
        // sqrdmulh v9.4S, v9.4S, v0.S[1]        // .....*..............................................
        // mls v13.4S, v9.4S, v28.4S             // .....*..............................................
        // add v9.4S, v10.4S, v14.4S             // .....*..............................................
        // sub v10.4S, v10.4S, v14.4S            // ......*.............................................
        // mul v14.4S, v10.4S, v1.S[0]           // ......*.............................................
        // sqrdmulh v10.4S, v10.4S, v1.S[1]      // ......*.............................................
        // mls v14.4S, v10.4S, v28.4S            // ......*.............................................
        // add v10.4S, v11.4S, v15.4S            // .......*............................................
        // sub v11.4S, v11.4S, v15.4S            // .......*............................................
        // mul v15.4S, v11.4S, v2.S[0]           // .......*............................................
        // sqrdmulh v11.4S, v11.4S, v2.S[1]      // .......*............................................
        // mls v15.4S, v11.4S, v28.4S            // ........*...........................................
        // add v11.4S, v16.4S, v9.4S             // ........*...........................................
        // sub v9.4S, v16.4S, v9.4S              // ........*...........................................
        // add v16.4S, v12.4S, v10.4S            // ........*...........................................
        // sub v10.4S, v12.4S, v10.4S            // .........*..........................................
        // mul v12.4S, v10.4S, v3.S[0]           // .........*..........................................
        // sqrdmulh v10.4S, v10.4S, v3.S[1]      // .........*..........................................
        // mls v12.4S, v10.4S, v28.4S            // .........*..........................................
        // add v10.4S, v8.4S, v14.4S             // ..........*.........................................
        // sub v8.4S, v8.4S, v14.4S              // ..........*.........................................
        // add v14.4S, v13.4S, v15.4S            // ..........*.........................................
        // sub v13.4S, v13.4S, v15.4S            // ..........*.........................................
        // mul v15.4S, v13.4S, v3.S[0]           // ...........*........................................
        // sqrdmulh v13.4S, v13.4S, v3.S[1]      // ...........*........................................
        // mls v15.4S, v13.4S, v28.4S            // ...........*........................................
        // add v13.4S, v11.4S, v16.4S            // ...........*........................................
        // sub v11.4S, v11.4S, v16.4S            // ............*.......................................
        // add v16.4S, v9.4S, v12.4S             // ............*.......................................
        // sub v9.4S, v9.4S, v12.4S              // ............*.......................................
        // add v12.4S, v10.4S, v14.4S            // ............*.......................................
        // sub v10.4S, v10.4S, v14.4S            // .............*......................................
        // add v14.4S, v8.4S, v15.4S             // .............*......................................
        // sub v8.4S, v8.4S, v15.4S              // .............*......................................
        // ldr q15, [x8]                         // .............*......................................
        // ldr q17, [x8, #16]                    // ..............*.....................................
        // ldr q18, [x8, #32]                    // ..............*.....................................
        // ldr q19, [x8, #48]                    // ..............*.....................................
        // ldr q20, [x8, #64]                    // ..............*.....................................
        // ldr q21, [x8, #80]                    // ...............*....................................
        // ldr q22, [x8, #96]                    // ...............*....................................
        // ldr q23, [x8, #112]                   // ...............*....................................
        // add v24.4S, v15.4S, v20.4S            // ...............*....................................
        // sub v15.4S, v15.4S, v20.4S            // ................*...................................
        // add v20.4S, v17.4S, v21.4S            // ................*...................................
        // sub v17.4S, v17.4S, v21.4S            // ................*...................................
        // mul v21.4S, v17.4S, v0.S[0]           // ................*...................................
        // sqrdmulh v0.4S, v17.4S, v0.S[1]       // .................*..................................
        // mls v21.4S, v0.4S, v28.4S             // .................*..................................
        // add v0.4S, v18.4S, v22.4S             // .................*..................................
        // sub v17.4S, v18.4S, v22.4S            // .................*..................................
        // mul v18.4S, v17.4S, v1.S[0]           // ..................*.................................
        // sqrdmulh v1.4S, v17.4S, v1.S[1]       // ..................*.................................
        // mls v18.4S, v1.4S, v28.4S             // ..................*.................................
        // add v1.4S, v19.4S, v23.4S             // ..................*.................................
        // sub v17.4S, v19.4S, v23.4S            // ...................*................................
        // mul v19.4S, v17.4S, v2.S[0]           // ...................*................................
        // sqrdmulh v2.4S, v17.4S, v2.S[1]       // ...................*................................
        // mls v19.4S, v2.4S, v28.4S             // ...................*................................
        // add v2.4S, v24.4S, v0.4S              // ....................*...............................
        // sub v0.4S, v24.4S, v0.4S              // ....................*...............................
        // add v17.4S, v20.4S, v1.4S             // ....................*...............................
        // sub v1.4S, v20.4S, v1.4S              // ....................*...............................
        // mul v20.4S, v1.4S, v3.S[0]            // .....................*..............................
        // sqrdmulh v1.4S, v1.4S, v3.S[1]        // .....................*..............................
        // mls v20.4S, v1.4S, v28.4S             // .....................*..............................
        // add v1.4S, v15.4S, v18.4S             // .....................*..............................
        // sub v15.4S, v15.4S, v18.4S            // ......................*.............................
        // add v18.4S, v21.4S, v19.4S            // ......................*.............................
        // sub v19.4S, v21.4S, v19.4S            // ......................*.............................
        // mul v21.4S, v19.4S, v3.S[0]           // ......................*.............................
        // sqrdmulh v3.4S, v19.4S, v3.S[1]       // .......................*............................
        // mls v21.4S, v3.4S, v28.4S             // .......................*............................
        // add v3.4S, v2.4S, v17.4S              // .......................*............................
        // sub v2.4S, v2.4S, v17.4S              // .......................*............................
        // add v17.4S, v0.4S, v20.4S             // ........................*...........................
        // sub v0.4S, v0.4S, v20.4S              // ........................*...........................
        // add v19.4S, v1.4S, v18.4S             // ........................*...........................
        // sub v1.4S, v1.4S, v18.4S              // ........................*...........................
        // add v18.4S, v15.4S, v21.4S            // .........................*..........................
        // sub v15.4S, v15.4S, v21.4S            // .........................*..........................
        // smull v20.2D, v13.2S, v3.2S           // .........................*..........................
        // smull2 v3.2D, v13.4S, v3.4S           // .........................*..........................
        // uzp1 v13.4S, v20.4S, v3.4S            // .............................*......................
        // mul v13.4S, v13.4S, v29.4S            // .............................*......................
        // smlsl v20.2D, v13.2S, v28.2S          // ..............................*.....................
        // smlsl2 v3.2D, v13.4S, v28.4S          // ..............................*.....................
        // uzp2 v3.4S, v20.4S, v3.4S             // ...............................*....................
        // smull v13.2D, v11.2S, v2.2S           // ..........................*.........................
        // smull2 v2.2D, v11.4S, v2.4S           // ..........................*.........................
        // uzp1 v11.4S, v13.4S, v2.4S            // ..........................*.........................
        // mul v11.4S, v11.4S, v29.4S            // ..........................*.........................
        // smlsl v13.2D, v11.2S, v28.2S          // ...........................*........................
        // smlsl2 v2.2D, v11.4S, v28.4S          // ...........................*........................
        // uzp2 v2.4S, v13.4S, v2.4S             // ...........................*........................
        // smull v11.2D, v16.2S, v17.2S          // ...........................*........................
        // smull2 v13.2D, v16.4S, v17.4S         // ............................*.......................
        // uzp1 v16.4S, v11.4S, v13.4S           // ............................*.......................
        // mul v16.4S, v16.4S, v29.4S            // ............................*.......................
        // smlsl v11.2D, v16.2S, v28.2S          // ............................*.......................
        // smlsl2 v13.2D, v16.4S, v28.4S         // .............................*......................
        // uzp2 v11.4S, v11.4S, v13.4S           // .............................*......................
        // smull v13.2D, v9.2S, v0.2S            // ..............................*.....................
        // smull2 v0.2D, v9.4S, v0.4S            // ..............................*.....................
        // uzp1 v9.4S, v13.4S, v0.4S             // ...............................*....................
        // mul v9.4S, v9.4S, v29.4S              // ...............................*....................
        // smlsl v13.2D, v9.2S, v28.2S           // ...............................*....................
        // smlsl2 v0.2D, v9.4S, v28.4S           // ................................*...................
        // uzp2 v0.4S, v13.4S, v0.4S             // ................................*...................
        // smull v9.2D, v12.2S, v19.2S           // ................................*...................
        // smull2 v12.2D, v12.4S, v19.4S         // ................................*...................
        // uzp1 v13.4S, v9.4S, v12.4S            // .................................*..................
        // mul v13.4S, v13.4S, v29.4S            // .................................*..................
        // smlsl v9.2D, v13.2S, v28.2S           // .................................*..................
        // smlsl2 v12.2D, v13.4S, v28.4S         // .................................*..................
        // uzp2 v9.4S, v9.4S, v12.4S             // ..................................*.................
        // smull v12.2D, v10.2S, v1.2S           // ..................................*.................
        // smull2 v1.2D, v10.4S, v1.4S           // ..................................*.................
        // uzp1 v10.4S, v12.4S, v1.4S            // ..................................*.................
        // mul v10.4S, v10.4S, v29.4S            // ...................................*................
        // smlsl v12.2D, v10.2S, v28.2S          // ...................................*................
        // smlsl2 v1.2D, v10.4S, v28.4S          // ...................................*................
        // uzp2 v1.4S, v12.4S, v1.4S             // ...................................*................
        // smull v10.2D, v14.2S, v18.2S          // ....................................*...............
        // smull2 v12.2D, v14.4S, v18.4S         // ....................................*...............
        // uzp1 v13.4S, v10.4S, v12.4S           // ....................................*...............
        // mul v13.4S, v13.4S, v29.4S            // ....................................*...............
        // smlsl v10.2D, v13.2S, v28.2S          // .....................................*..............
        // smlsl2 v12.2D, v13.4S, v28.4S         // .....................................*..............
        // uzp2 v10.4S, v10.4S, v12.4S           // .....................................*..............
        // smull v12.2D, v8.2S, v15.2S           // .....................................*..............
        // smull2 v8.2D, v8.4S, v15.4S           // ......................................*.............
        // uzp1 v13.4S, v12.4S, v8.4S            // ......................................*.............
        // mul v13.4S, v13.4S, v29.4S            // ......................................*.............
        // smlsl v12.2D, v13.2S, v28.2S          // ......................................*.............
        // smlsl2 v8.2D, v13.4S, v28.4S          // .......................................*............
        // uzp2 v8.4S, v12.4S, v8.4S             // .......................................*............
        // add v12.4S, v3.4S, v2.4S              // .......................................*............
        // sub v2.4S, v3.4S, v2.4S               // .......................................*............
        // add v3.4S, v11.4S, v0.4S              // ........................................*...........
        // sub v0.4S, v11.4S, v0.4S              // ........................................*...........
        // add v11.4S, v9.4S, v1.4S              // ........................................*...........
        // sub v1.4S, v9.4S, v1.4S               // ........................................*...........
        // add v9.4S, v10.4S, v8.4S              // .........................................*..........
        // sub v8.4S, v10.4S, v8.4S              // .........................................*..........
        // add v10.4S, v12.4S, v3.4S             // .........................................*..........
        // sub v3.4S, v12.4S, v3.4S              // .........................................*..........
        // mul v12.4S, v0.4S, v7.S[0]            // ..........................................*.........
        // sqrdmulh v0.4S, v0.4S, v7.S[1]        // ..........................................*.........
        // mls v12.4S, v0.4S, v28.4S             // ..........................................*.........
        // add v0.4S, v2.4S, v12.4S              // ..........................................*.........
        // sub v2.4S, v2.4S, v12.4S              // ...........................................*........
        // add v12.4S, v11.4S, v9.4S             // ...........................................*........
        // sub v9.4S, v11.4S, v9.4S              // ...........................................*........
        // mul v11.4S, v8.4S, v7.S[0]            // ...........................................*........
        // sqrdmulh v7.4S, v8.4S, v7.S[1]        // ............................................*.......
        // mls v11.4S, v7.4S, v28.4S             // ............................................*.......
        // add v7.4S, v1.4S, v11.4S              // ............................................*.......
        // sub v1.4S, v1.4S, v11.4S              // ............................................*.......
        // add v8.4S, v10.4S, v12.4S             // .............................................*......
        // sub v10.4S, v10.4S, v12.4S            // .............................................*......
        // mul v11.4S, v7.4S, v4.S[0]            // .............................................*......
        // sqrdmulh v4.4S, v7.4S, v4.S[1]        // .............................................*......
        // mls v11.4S, v4.4S, v28.4S             // ..............................................*.....
        // add v4.4S, v0.4S, v11.4S              // ..............................................*.....
        // sub v0.4S, v0.4S, v11.4S              // ..............................................*.....
        // mul v7.4S, v9.4S, v5.S[0]             // ..............................................*.....
        // sqrdmulh v5.4S, v9.4S, v5.S[1]        // ...............................................*....
        // mls v7.4S, v5.4S, v28.4S              // ...............................................*....
        // add v5.4S, v3.4S, v7.4S               // ...............................................*....
        // sub v3.4S, v3.4S, v7.4S               // ...............................................*....
        // mul v7.4S, v1.4S, v6.S[0]             // ................................................*...
        // sqrdmulh v1.4S, v1.4S, v6.S[1]        // ................................................*...
        // mls v7.4S, v1.4S, v28.4S              // ................................................*...
        // add v1.4S, v2.4S, v7.4S               // ................................................*...
        // sub v2.4S, v2.4S, v7.4S               // .................................................*..
        // str q8, [x5]                          // .................................................*..
        // str q4, [x5, #16]                     // .................................................*..
        // str q5, [x5, #32]                     // .................................................*..
        // str q1, [x5, #48]                     // ..................................................*.
        // str q10, [x5, #64]                    // ..................................................*.
        // str q0, [x5, #80]                     // ..................................................*.
        // str q3, [x5, #96]                     // ..................................................*.
        // str q2, [x5, #112]                    // ...................................................*

        slothy_zone8_end:
    add x5, x5, #128
    add x8, x8, #128
    subs x9, x9, #128
    b.ne .Lwntt_spectral_00000000
    ret
.Lwntt_spectral_11000000:

    // Keep the smallest transforms and the point products in quadrant lanes.
        slothy_zone9_begin:
                                                // Instructions:    209
                                                // Expected cycles: 52
                                                // Expected IPC:    4.02
                                                //
                                                // ---------------- cycle (expected) ----------------->
                                                // 0                        25                       50
                                                // |------------------------|------------------------|-
        ldr q8, [x5]                            // *................................................... // @slothy:reads=["ntt_x5_0"]
        ldr q12, [x5, #64]                      // *................................................... // @slothy:reads=["ntt_x5_64"]
        ldr q13, [x5, #80]                      // *................................................... // @slothy:reads=["ntt_x5_80"]
        ldr q9, [x5, #16]                       // *................................................... // @slothy:reads=["ntt_x5_16"]
        ldr d4, [x7, #32]                       // .*.................................................. // @slothy:reads=["ntt_x7_32"]
        ldr d0, [x7]                            // .*.................................................. // @slothy:reads=["ntt_x7_0"]
        ldr d5, [x7, #40]                       // .*.................................................. // @slothy:reads=["ntt_x7_40"]
        ldr d1, [x7, #8]                        // .*.................................................. // @slothy:reads=["ntt_x7_8"]
        add v16.4S, v8.4S, v12.4S               // ..*.................................................
        sub v8.4S, v8.4S, v12.4S                // ..*.................................................
        ldr d3, [x7, #24]                       // ..*................................................. // @slothy:reads=["ntt_x7_24"]
        ldr q14, [x5, #96]                      // ..*................................................. // @slothy:reads=["ntt_x5_96"]
        add v12.4S, v9.4S, v13.4S               // ...*................................................
        sub v9.4S, v9.4S, v13.4S                // ...*................................................
        ldr d7, [x7, #56]                       // ...*................................................ // @slothy:reads=["ntt_x7_56"]
        ldr d6, [x7, #48]                       // ...*................................................ // @slothy:reads=["ntt_x7_48"]
        mul v13.4S, v9.4S, v0.S[0]              // ....*...............................................
        ldr q15, [x5, #112]                     // ....*............................................... // @slothy:reads=["ntt_x5_112"]
        ldr d2, [x7, #16]                       // ....*............................................... // @slothy:reads=["ntt_x7_16"]
        sqrdmulh v9.4S, v9.4S, v0.S[1]          // ....*...............................................
        ldr q10, [x5, #32]                      // .....*.............................................. // @slothy:reads=["ntt_x5_32"]
        ldr q11, [x5, #48]                      // .....*.............................................. // @slothy:reads=["ntt_x5_48"]
        mls v13.4S, v9.4S, v28.4S               // .....*..............................................
        add v9.4S, v10.4S, v14.4S               // .....*..............................................
        sub v10.4S, v10.4S, v14.4S              // ......*.............................................
        mul v14.4S, v10.4S, v1.S[0]             // ......*.............................................
        sqrdmulh v10.4S, v10.4S, v1.S[1]        // ......*.............................................
        mls v14.4S, v10.4S, v28.4S              // ......*.............................................
        add v10.4S, v11.4S, v15.4S              // .......*............................................
        sub v11.4S, v11.4S, v15.4S              // .......*............................................
        mul v15.4S, v11.4S, v2.S[0]             // .......*............................................
        sqrdmulh v11.4S, v11.4S, v2.S[1]        // .......*............................................
        mls v15.4S, v11.4S, v28.4S              // ........*...........................................
        add v11.4S, v16.4S, v9.4S               // ........*...........................................
        sub v9.4S, v16.4S, v9.4S                // ........*...........................................
        add v16.4S, v12.4S, v10.4S              // ........*...........................................
        sub v10.4S, v12.4S, v10.4S              // .........*..........................................
        mul v12.4S, v10.4S, v3.S[0]             // .........*..........................................
        sqrdmulh v10.4S, v10.4S, v3.S[1]        // .........*..........................................
        mls v12.4S, v10.4S, v28.4S              // .........*..........................................
        add v10.4S, v8.4S, v14.4S               // ..........*.........................................
        sub v8.4S, v8.4S, v14.4S                // ..........*.........................................
        add v14.4S, v13.4S, v15.4S              // ..........*.........................................
        sub v13.4S, v13.4S, v15.4S              // ..........*.........................................
        mul v15.4S, v13.4S, v3.S[0]             // ...........*........................................
        sqrdmulh v13.4S, v13.4S, v3.S[1]        // ...........*........................................
        mls v15.4S, v13.4S, v28.4S              // ...........*........................................
        add v13.4S, v11.4S, v16.4S              // ...........*........................................
        sub v11.4S, v11.4S, v16.4S              // ............*.......................................
        add v16.4S, v9.4S, v12.4S               // ............*.......................................
        sub v9.4S, v9.4S, v12.4S                // ............*.......................................
        add v12.4S, v10.4S, v14.4S              // ............*.......................................
        sub v10.4S, v10.4S, v14.4S              // .............*......................................
        add v14.4S, v8.4S, v15.4S               // .............*......................................
        sub v8.4S, v8.4S, v15.4S                // .............*......................................
        ldr q15, [x8]                           // .............*...................................... // @slothy:reads=["ntt_x8_0"]
        ldr q17, [x8, #16]                      // ..............*..................................... // @slothy:reads=["ntt_x8_16"]
        ldr q18, [x8, #32]                      // ..............*..................................... // @slothy:reads=["ntt_x8_32"]
        ldr q19, [x8, #48]                      // ..............*..................................... // @slothy:reads=["ntt_x8_48"]
        ldr q20, [x8, #64]                      // ..............*..................................... // @slothy:reads=["ntt_x8_64"]
        ldr q21, [x8, #80]                      // ...............*.................................... // @slothy:reads=["ntt_x8_80"]
        ldr q22, [x8, #96]                      // ...............*.................................... // @slothy:reads=["ntt_x8_96"]
        ldr q23, [x8, #112]                     // ...............*.................................... // @slothy:reads=["ntt_x8_112"]
        add v24.4S, v15.4S, v20.4S              // ...............*....................................
        sub v15.4S, v15.4S, v20.4S              // ................*...................................
        add v20.4S, v17.4S, v21.4S              // ................*...................................
        sub v17.4S, v17.4S, v21.4S              // ................*...................................
        mul v21.4S, v17.4S, v0.S[0]             // ................*...................................
        sqrdmulh v0.4S, v17.4S, v0.S[1]         // .................*..................................
        mls v21.4S, v0.4S, v28.4S               // .................*..................................
        add v0.4S, v18.4S, v22.4S               // .................*..................................
        sub v17.4S, v18.4S, v22.4S              // .................*..................................
        mul v18.4S, v17.4S, v1.S[0]             // ..................*.................................
        sqrdmulh v1.4S, v17.4S, v1.S[1]         // ..................*.................................
        mls v18.4S, v1.4S, v28.4S               // ..................*.................................
        add v1.4S, v19.4S, v23.4S               // ..................*.................................
        sub v17.4S, v19.4S, v23.4S              // ...................*................................
        mul v19.4S, v17.4S, v2.S[0]             // ...................*................................
        sqrdmulh v2.4S, v17.4S, v2.S[1]         // ...................*................................
        mls v19.4S, v2.4S, v28.4S               // ...................*................................
        add v2.4S, v24.4S, v0.4S                // ....................*...............................
        sub v0.4S, v24.4S, v0.4S                // ....................*...............................
        add v17.4S, v20.4S, v1.4S               // ....................*...............................
        sub v1.4S, v20.4S, v1.4S                // ....................*...............................
        mul v20.4S, v1.4S, v3.S[0]              // .....................*..............................
        sqrdmulh v1.4S, v1.4S, v3.S[1]          // .....................*..............................
        mls v20.4S, v1.4S, v28.4S               // .....................*..............................
        add v1.4S, v15.4S, v18.4S               // .....................*..............................
        sub v15.4S, v15.4S, v18.4S              // ......................*.............................
        add v18.4S, v21.4S, v19.4S              // ......................*.............................
        sub v19.4S, v21.4S, v19.4S              // ......................*.............................
        mul v21.4S, v19.4S, v3.S[0]             // ......................*.............................
        sqrdmulh v3.4S, v19.4S, v3.S[1]         // .......................*............................
        mls v21.4S, v3.4S, v28.4S               // .......................*............................
        add v3.4S, v2.4S, v17.4S                // .......................*............................
        sub v2.4S, v2.4S, v17.4S                // .......................*............................
        add v17.4S, v0.4S, v20.4S               // ........................*...........................
        sub v0.4S, v0.4S, v20.4S                // ........................*...........................
        add v19.4S, v1.4S, v18.4S               // ........................*...........................
        sub v1.4S, v1.4S, v18.4S                // ........................*...........................
        add v18.4S, v15.4S, v21.4S              // .........................*..........................
        sub v15.4S, v15.4S, v21.4S              // .........................*..........................
        srshr v20.4S, v3.4S, #25                // .........................*..........................
        mls v3.4S, v20.4S, v28.4S               // .........................*..........................
        srshr v20.4S, v2.4S, #25                // ..........................*.........................
        mls v2.4S, v20.4S, v28.4S               // ..........................*.........................
        smull v20.2D, v13.2S, v3.2S             // ..........................*.........................
        smull2 v3.2D, v13.4S, v3.4S             // ..........................*.........................
        smull v13.2D, v11.2S, v2.2S             // ...........................*........................
        smull2 v2.2D, v11.4S, v2.4S             // ...........................*........................
        uzp1 v11.4S, v13.4S, v2.4S              // ...........................*........................
        mul v11.4S, v11.4S, v29.4S              // ...........................*........................
        smlsl v13.2D, v11.2S, v28.2S            // ............................*.......................
        smlsl2 v2.2D, v11.4S, v28.4S            // ............................*.......................
        smull v11.2D, v16.2S, v17.2S            // ............................*.......................
        uzp2 v2.4S, v13.4S, v2.4S               // ............................*.......................
        smull2 v13.2D, v16.4S, v17.4S           // .............................*......................
        uzp1 v16.4S, v11.4S, v13.4S             // .............................*......................
        mul v16.4S, v16.4S, v29.4S              // .............................*......................
        smlsl v11.2D, v16.2S, v28.2S            // .............................*......................
        smlsl2 v13.2D, v16.4S, v28.4S           // ..............................*.....................
        uzp2 v11.4S, v11.4S, v13.4S             // ..............................*.....................
        uzp1 v13.4S, v20.4S, v3.4S              // ..............................*.....................
        mul v13.4S, v13.4S, v29.4S              // ..............................*.....................
        smlsl2 v3.2D, v13.4S, v28.4S            // ...............................*....................
        smlsl v20.2D, v13.2S, v28.2S            // ...............................*....................
        smull v13.2D, v9.2S, v0.2S              // ...............................*....................
        smull2 v0.2D, v9.4S, v0.4S              // ...............................*....................
        uzp2 v3.4S, v20.4S, v3.4S               // ................................*...................
        uzp1 v9.4S, v13.4S, v0.4S               // ................................*...................
        mul v9.4S, v9.4S, v29.4S                // ................................*...................
        smlsl v13.2D, v9.2S, v28.2S             // ................................*...................
        smlsl2 v0.2D, v9.4S, v28.4S             // .................................*..................
        uzp2 v0.4S, v13.4S, v0.4S               // .................................*..................
        smull v9.2D, v12.2S, v19.2S             // .................................*..................
        smull2 v12.2D, v12.4S, v19.4S           // .................................*..................
        uzp1 v13.4S, v9.4S, v12.4S              // ..................................*.................
        mul v13.4S, v13.4S, v29.4S              // ..................................*.................
        smlsl v9.2D, v13.2S, v28.2S             // ..................................*.................
        smlsl2 v12.2D, v13.4S, v28.4S           // ..................................*.................
        uzp2 v9.4S, v9.4S, v12.4S               // ...................................*................
        smull v12.2D, v10.2S, v1.2S             // ...................................*................
        smull2 v1.2D, v10.4S, v1.4S             // ...................................*................
        uzp1 v10.4S, v12.4S, v1.4S              // ...................................*................
        mul v10.4S, v10.4S, v29.4S              // ....................................*...............
        smlsl v12.2D, v10.2S, v28.2S            // ....................................*...............
        smlsl2 v1.2D, v10.4S, v28.4S            // ....................................*...............
        uzp2 v1.4S, v12.4S, v1.4S               // ....................................*...............
        smull v10.2D, v14.2S, v18.2S            // .....................................*..............
        smull2 v12.2D, v14.4S, v18.4S           // .....................................*..............
        uzp1 v13.4S, v10.4S, v12.4S             // .....................................*..............
        mul v13.4S, v13.4S, v29.4S              // .....................................*..............
        smlsl v10.2D, v13.2S, v28.2S            // ......................................*.............
        smlsl2 v12.2D, v13.4S, v28.4S           // ......................................*.............
        uzp2 v10.4S, v10.4S, v12.4S             // ......................................*.............
        smull v12.2D, v8.2S, v15.2S             // ......................................*.............
        smull2 v8.2D, v8.4S, v15.4S             // .......................................*............
        uzp1 v13.4S, v12.4S, v8.4S              // .......................................*............
        mul v13.4S, v13.4S, v29.4S              // .......................................*............
        smlsl v12.2D, v13.2S, v28.2S            // .......................................*............
        smlsl2 v8.2D, v13.4S, v28.4S            // ........................................*...........
        uzp2 v8.4S, v12.4S, v8.4S               // ........................................*...........
        add v12.4S, v3.4S, v2.4S                // ........................................*...........
        sub v2.4S, v3.4S, v2.4S                 // ........................................*...........
        add v3.4S, v11.4S, v0.4S                // .........................................*..........
        sub v0.4S, v11.4S, v0.4S                // .........................................*..........
        add v11.4S, v9.4S, v1.4S                // .........................................*..........
        sub v1.4S, v9.4S, v1.4S                 // .........................................*..........
        add v9.4S, v10.4S, v8.4S                // ..........................................*.........
        sub v8.4S, v10.4S, v8.4S                // ..........................................*.........
        add v10.4S, v12.4S, v3.4S               // ..........................................*.........
        sub v3.4S, v12.4S, v3.4S                // ..........................................*.........
        mul v12.4S, v0.4S, v7.S[0]              // ...........................................*........
        sqrdmulh v0.4S, v0.4S, v7.S[1]          // ...........................................*........
        mls v12.4S, v0.4S, v28.4S               // ...........................................*........
        add v0.4S, v2.4S, v12.4S                // ...........................................*........
        sub v2.4S, v2.4S, v12.4S                // ............................................*.......
        add v12.4S, v11.4S, v9.4S               // ............................................*.......
        sub v9.4S, v11.4S, v9.4S                // ............................................*.......
        mul v11.4S, v8.4S, v7.S[0]              // ............................................*.......
        sqrdmulh v7.4S, v8.4S, v7.S[1]          // .............................................*......
        mls v11.4S, v7.4S, v28.4S               // .............................................*......
        add v7.4S, v1.4S, v11.4S                // .............................................*......
        sub v1.4S, v1.4S, v11.4S                // .............................................*......
        add v8.4S, v10.4S, v12.4S               // ..............................................*.....
        sub v10.4S, v10.4S, v12.4S              // ..............................................*.....
        mul v11.4S, v7.4S, v4.S[0]              // ..............................................*.....
        sqrdmulh v4.4S, v7.4S, v4.S[1]          // ..............................................*.....
        mls v11.4S, v4.4S, v28.4S               // ...............................................*....
        add v4.4S, v0.4S, v11.4S                // ...............................................*....
        sub v0.4S, v0.4S, v11.4S                // ...............................................*....
        mul v7.4S, v9.4S, v5.S[0]               // ...............................................*....
        sqrdmulh v5.4S, v9.4S, v5.S[1]          // ................................................*...
        mls v7.4S, v5.4S, v28.4S                // ................................................*...
        add v5.4S, v3.4S, v7.4S                 // ................................................*...
        sub v3.4S, v3.4S, v7.4S                 // ................................................*...
        mul v7.4S, v1.4S, v6.S[0]               // .................................................*..
        sqrdmulh v1.4S, v1.4S, v6.S[1]          // .................................................*..
        mls v7.4S, v1.4S, v28.4S                // .................................................*..
        add v1.4S, v2.4S, v7.4S                 // .................................................*..
        sub v2.4S, v2.4S, v7.4S                 // ..................................................*.
        str q8, [x5]                            // ..................................................*. // @slothy:writes=["ntt_x5_0"]
        str q4, [x5, #16]                       // ..................................................*. // @slothy:writes=["ntt_x5_16"]
        str q5, [x5, #32]                       // ..................................................*. // @slothy:writes=["ntt_x5_32"]
        str q1, [x5, #48]                       // ...................................................* // @slothy:writes=["ntt_x5_48"]
        str q10, [x5, #64]                      // ...................................................* // @slothy:writes=["ntt_x5_64"]
        str q0, [x5, #80]                       // ...................................................* // @slothy:writes=["ntt_x5_80"]
        str q3, [x5, #96]                       // ...................................................* // @slothy:writes=["ntt_x5_96"]
        str q2, [x5, #112]                      // ....................................................* // @slothy:writes=["ntt_x5_112"]

                                                 // ----------------- cycle (expected) ----------------->
                                                 // 0                        25                       50
                                                 // |------------------------|------------------------|--
        // ldr d0, [x7]                          // .*...................................................
        // ldr d1, [x7, #8]                      // .*...................................................
        // ldr d2, [x7, #16]                     // ....*................................................
        // ldr d3, [x7, #24]                     // ..*..................................................
        // ldr d4, [x7, #32]                     // .*...................................................
        // ldr d5, [x7, #40]                     // .*...................................................
        // ldr d6, [x7, #48]                     // ...*.................................................
        // ldr d7, [x7, #56]                     // ...*.................................................
        // ldr q8, [x5]                          // *....................................................
        // ldr q9, [x5, #16]                     // *....................................................
        // ldr q10, [x5, #32]                    // .....*...............................................
        // ldr q11, [x5, #48]                    // .....*...............................................
        // ldr q12, [x5, #64]                    // *....................................................
        // ldr q13, [x5, #80]                    // *....................................................
        // ldr q14, [x5, #96]                    // ..*..................................................
        // ldr q15, [x5, #112]                   // ....*................................................
        // add v16.4S, v8.4S, v12.4S             // ..*..................................................
        // sub v8.4S, v8.4S, v12.4S              // ..*..................................................
        // add v12.4S, v9.4S, v13.4S             // ...*.................................................
        // sub v9.4S, v9.4S, v13.4S              // ...*.................................................
        // mul v13.4S, v9.4S, v0.S[0]            // ....*................................................
        // sqrdmulh v9.4S, v9.4S, v0.S[1]        // ....*................................................
        // mls v13.4S, v9.4S, v28.4S             // .....*...............................................
        // add v9.4S, v10.4S, v14.4S             // .....*...............................................
        // sub v10.4S, v10.4S, v14.4S            // ......*..............................................
        // mul v14.4S, v10.4S, v1.S[0]           // ......*..............................................
        // sqrdmulh v10.4S, v10.4S, v1.S[1]      // ......*..............................................
        // mls v14.4S, v10.4S, v28.4S            // ......*..............................................
        // add v10.4S, v11.4S, v15.4S            // .......*.............................................
        // sub v11.4S, v11.4S, v15.4S            // .......*.............................................
        // mul v15.4S, v11.4S, v2.S[0]           // .......*.............................................
        // sqrdmulh v11.4S, v11.4S, v2.S[1]      // .......*.............................................
        // mls v15.4S, v11.4S, v28.4S            // ........*............................................
        // add v11.4S, v16.4S, v9.4S             // ........*............................................
        // sub v9.4S, v16.4S, v9.4S              // ........*............................................
        // add v16.4S, v12.4S, v10.4S            // ........*............................................
        // sub v10.4S, v12.4S, v10.4S            // .........*...........................................
        // mul v12.4S, v10.4S, v3.S[0]           // .........*...........................................
        // sqrdmulh v10.4S, v10.4S, v3.S[1]      // .........*...........................................
        // mls v12.4S, v10.4S, v28.4S            // .........*...........................................
        // add v10.4S, v8.4S, v14.4S             // ..........*..........................................
        // sub v8.4S, v8.4S, v14.4S              // ..........*..........................................
        // add v14.4S, v13.4S, v15.4S            // ..........*..........................................
        // sub v13.4S, v13.4S, v15.4S            // ..........*..........................................
        // mul v15.4S, v13.4S, v3.S[0]           // ...........*.........................................
        // sqrdmulh v13.4S, v13.4S, v3.S[1]      // ...........*.........................................
        // mls v15.4S, v13.4S, v28.4S            // ...........*.........................................
        // add v13.4S, v11.4S, v16.4S            // ...........*.........................................
        // sub v11.4S, v11.4S, v16.4S            // ............*........................................
        // add v16.4S, v9.4S, v12.4S             // ............*........................................
        // sub v9.4S, v9.4S, v12.4S              // ............*........................................
        // add v12.4S, v10.4S, v14.4S            // ............*........................................
        // sub v10.4S, v10.4S, v14.4S            // .............*.......................................
        // add v14.4S, v8.4S, v15.4S             // .............*.......................................
        // sub v8.4S, v8.4S, v15.4S              // .............*.......................................
        // ldr q15, [x8]                         // .............*.......................................
        // ldr q17, [x8, #16]                    // ..............*......................................
        // ldr q18, [x8, #32]                    // ..............*......................................
        // ldr q19, [x8, #48]                    // ..............*......................................
        // ldr q20, [x8, #64]                    // ..............*......................................
        // ldr q21, [x8, #80]                    // ...............*.....................................
        // ldr q22, [x8, #96]                    // ...............*.....................................
        // ldr q23, [x8, #112]                   // ...............*.....................................
        // add v24.4S, v15.4S, v20.4S            // ...............*.....................................
        // sub v15.4S, v15.4S, v20.4S            // ................*....................................
        // add v20.4S, v17.4S, v21.4S            // ................*....................................
        // sub v17.4S, v17.4S, v21.4S            // ................*....................................
        // mul v21.4S, v17.4S, v0.S[0]           // ................*....................................
        // sqrdmulh v0.4S, v17.4S, v0.S[1]       // .................*...................................
        // mls v21.4S, v0.4S, v28.4S             // .................*...................................
        // add v0.4S, v18.4S, v22.4S             // .................*...................................
        // sub v17.4S, v18.4S, v22.4S            // .................*...................................
        // mul v18.4S, v17.4S, v1.S[0]           // ..................*..................................
        // sqrdmulh v1.4S, v17.4S, v1.S[1]       // ..................*..................................
        // mls v18.4S, v1.4S, v28.4S             // ..................*..................................
        // add v1.4S, v19.4S, v23.4S             // ..................*..................................
        // sub v17.4S, v19.4S, v23.4S            // ...................*.................................
        // mul v19.4S, v17.4S, v2.S[0]           // ...................*.................................
        // sqrdmulh v2.4S, v17.4S, v2.S[1]       // ...................*.................................
        // mls v19.4S, v2.4S, v28.4S             // ...................*.................................
        // add v2.4S, v24.4S, v0.4S              // ....................*................................
        // sub v0.4S, v24.4S, v0.4S              // ....................*................................
        // add v17.4S, v20.4S, v1.4S             // ....................*................................
        // sub v1.4S, v20.4S, v1.4S              // ....................*................................
        // mul v20.4S, v1.4S, v3.S[0]            // .....................*...............................
        // sqrdmulh v1.4S, v1.4S, v3.S[1]        // .....................*...............................
        // mls v20.4S, v1.4S, v28.4S             // .....................*...............................
        // add v1.4S, v15.4S, v18.4S             // .....................*...............................
        // sub v15.4S, v15.4S, v18.4S            // ......................*..............................
        // add v18.4S, v21.4S, v19.4S            // ......................*..............................
        // sub v19.4S, v21.4S, v19.4S            // ......................*..............................
        // mul v21.4S, v19.4S, v3.S[0]           // ......................*..............................
        // sqrdmulh v3.4S, v19.4S, v3.S[1]       // .......................*.............................
        // mls v21.4S, v3.4S, v28.4S             // .......................*.............................
        // add v3.4S, v2.4S, v17.4S              // .......................*.............................
        // sub v2.4S, v2.4S, v17.4S              // .......................*.............................
        // add v17.4S, v0.4S, v20.4S             // ........................*............................
        // sub v0.4S, v0.4S, v20.4S              // ........................*............................
        // add v19.4S, v1.4S, v18.4S             // ........................*............................
        // sub v1.4S, v1.4S, v18.4S              // ........................*............................
        // add v18.4S, v15.4S, v21.4S            // .........................*...........................
        // sub v15.4S, v15.4S, v21.4S            // .........................*...........................
        // srshr v20.4S, v3.4S, #25              // .........................*...........................
        // mls v3.4S, v20.4S, v28.4S             // .........................*...........................
        // srshr v20.4S, v2.4S, #25              // ..........................*..........................
        // mls v2.4S, v20.4S, v28.4S             // ..........................*..........................
        // smull v20.2D, v13.2S, v3.2S           // ..........................*..........................
        // smull2 v3.2D, v13.4S, v3.4S           // ..........................*..........................
        // uzp1 v13.4S, v20.4S, v3.4S            // ..............................*......................
        // mul v13.4S, v13.4S, v29.4S            // ..............................*......................
        // smlsl v20.2D, v13.2S, v28.2S          // ...............................*.....................
        // smlsl2 v3.2D, v13.4S, v28.4S          // ...............................*.....................
        // uzp2 v3.4S, v20.4S, v3.4S             // ................................*....................
        // smull v13.2D, v11.2S, v2.2S           // ...........................*.........................
        // smull2 v2.2D, v11.4S, v2.4S           // ...........................*.........................
        // uzp1 v11.4S, v13.4S, v2.4S            // ...........................*.........................
        // mul v11.4S, v11.4S, v29.4S            // ...........................*.........................
        // smlsl v13.2D, v11.2S, v28.2S          // ............................*........................
        // smlsl2 v2.2D, v11.4S, v28.4S          // ............................*........................
        // uzp2 v2.4S, v13.4S, v2.4S             // ............................*........................
        // smull v11.2D, v16.2S, v17.2S          // ............................*........................
        // smull2 v13.2D, v16.4S, v17.4S         // .............................*.......................
        // uzp1 v16.4S, v11.4S, v13.4S           // .............................*.......................
        // mul v16.4S, v16.4S, v29.4S            // .............................*.......................
        // smlsl v11.2D, v16.2S, v28.2S          // .............................*.......................
        // smlsl2 v13.2D, v16.4S, v28.4S         // ..............................*......................
        // uzp2 v11.4S, v11.4S, v13.4S           // ..............................*......................
        // smull v13.2D, v9.2S, v0.2S            // ...............................*.....................
        // smull2 v0.2D, v9.4S, v0.4S            // ...............................*.....................
        // uzp1 v9.4S, v13.4S, v0.4S             // ................................*....................
        // mul v9.4S, v9.4S, v29.4S              // ................................*....................
        // smlsl v13.2D, v9.2S, v28.2S           // ................................*....................
        // smlsl2 v0.2D, v9.4S, v28.4S           // .................................*...................
        // uzp2 v0.4S, v13.4S, v0.4S             // .................................*...................
        // smull v9.2D, v12.2S, v19.2S           // .................................*...................
        // smull2 v12.2D, v12.4S, v19.4S         // .................................*...................
        // uzp1 v13.4S, v9.4S, v12.4S            // ..................................*..................
        // mul v13.4S, v13.4S, v29.4S            // ..................................*..................
        // smlsl v9.2D, v13.2S, v28.2S           // ..................................*..................
        // smlsl2 v12.2D, v13.4S, v28.4S         // ..................................*..................
        // uzp2 v9.4S, v9.4S, v12.4S             // ...................................*.................
        // smull v12.2D, v10.2S, v1.2S           // ...................................*.................
        // smull2 v1.2D, v10.4S, v1.4S           // ...................................*.................
        // uzp1 v10.4S, v12.4S, v1.4S            // ...................................*.................
        // mul v10.4S, v10.4S, v29.4S            // ....................................*................
        // smlsl v12.2D, v10.2S, v28.2S          // ....................................*................
        // smlsl2 v1.2D, v10.4S, v28.4S          // ....................................*................
        // uzp2 v1.4S, v12.4S, v1.4S             // ....................................*................
        // smull v10.2D, v14.2S, v18.2S          // .....................................*...............
        // smull2 v12.2D, v14.4S, v18.4S         // .....................................*...............
        // uzp1 v13.4S, v10.4S, v12.4S           // .....................................*...............
        // mul v13.4S, v13.4S, v29.4S            // .....................................*...............
        // smlsl v10.2D, v13.2S, v28.2S          // ......................................*..............
        // smlsl2 v12.2D, v13.4S, v28.4S         // ......................................*..............
        // uzp2 v10.4S, v10.4S, v12.4S           // ......................................*..............
        // smull v12.2D, v8.2S, v15.2S           // ......................................*..............
        // smull2 v8.2D, v8.4S, v15.4S           // .......................................*.............
        // uzp1 v13.4S, v12.4S, v8.4S            // .......................................*.............
        // mul v13.4S, v13.4S, v29.4S            // .......................................*.............
        // smlsl v12.2D, v13.2S, v28.2S          // .......................................*.............
        // smlsl2 v8.2D, v13.4S, v28.4S          // ........................................*............
        // uzp2 v8.4S, v12.4S, v8.4S             // ........................................*............
        // add v12.4S, v3.4S, v2.4S              // ........................................*............
        // sub v2.4S, v3.4S, v2.4S               // ........................................*............
        // add v3.4S, v11.4S, v0.4S              // .........................................*...........
        // sub v0.4S, v11.4S, v0.4S              // .........................................*...........
        // add v11.4S, v9.4S, v1.4S              // .........................................*...........
        // sub v1.4S, v9.4S, v1.4S               // .........................................*...........
        // add v9.4S, v10.4S, v8.4S              // ..........................................*..........
        // sub v8.4S, v10.4S, v8.4S              // ..........................................*..........
        // add v10.4S, v12.4S, v3.4S             // ..........................................*..........
        // sub v3.4S, v12.4S, v3.4S              // ..........................................*..........
        // mul v12.4S, v0.4S, v7.S[0]            // ...........................................*.........
        // sqrdmulh v0.4S, v0.4S, v7.S[1]        // ...........................................*.........
        // mls v12.4S, v0.4S, v28.4S             // ...........................................*.........
        // add v0.4S, v2.4S, v12.4S              // ...........................................*.........
        // sub v2.4S, v2.4S, v12.4S              // ............................................*........
        // add v12.4S, v11.4S, v9.4S             // ............................................*........
        // sub v9.4S, v11.4S, v9.4S              // ............................................*........
        // mul v11.4S, v8.4S, v7.S[0]            // ............................................*........
        // sqrdmulh v7.4S, v8.4S, v7.S[1]        // .............................................*.......
        // mls v11.4S, v7.4S, v28.4S             // .............................................*.......
        // add v7.4S, v1.4S, v11.4S              // .............................................*.......
        // sub v1.4S, v1.4S, v11.4S              // .............................................*.......
        // add v8.4S, v10.4S, v12.4S             // ..............................................*......
        // sub v10.4S, v10.4S, v12.4S            // ..............................................*......
        // mul v11.4S, v7.4S, v4.S[0]            // ..............................................*......
        // sqrdmulh v4.4S, v7.4S, v4.S[1]        // ..............................................*......
        // mls v11.4S, v4.4S, v28.4S             // ...............................................*.....
        // add v4.4S, v0.4S, v11.4S              // ...............................................*.....
        // sub v0.4S, v0.4S, v11.4S              // ...............................................*.....
        // mul v7.4S, v9.4S, v5.S[0]             // ...............................................*.....
        // sqrdmulh v5.4S, v9.4S, v5.S[1]        // ................................................*....
        // mls v7.4S, v5.4S, v28.4S              // ................................................*....
        // add v5.4S, v3.4S, v7.4S               // ................................................*....
        // sub v3.4S, v3.4S, v7.4S               // ................................................*....
        // mul v7.4S, v1.4S, v6.S[0]             // .................................................*...
        // sqrdmulh v1.4S, v1.4S, v6.S[1]        // .................................................*...
        // mls v7.4S, v1.4S, v28.4S              // .................................................*...
        // add v1.4S, v2.4S, v7.4S               // .................................................*...
        // sub v2.4S, v2.4S, v7.4S               // ..................................................*..
        // str q8, [x5]                          // ..................................................*..
        // str q4, [x5, #16]                     // ..................................................*..
        // str q5, [x5, #32]                     // ..................................................*..
        // str q1, [x5, #48]                     // ...................................................*.
        // str q10, [x5, #64]                    // ...................................................*.
        // str q0, [x5, #80]                     // ...................................................*.
        // str q3, [x5, #96]                     // ...................................................*.
        // str q2, [x5, #112]                    // ....................................................*

        slothy_zone9_end:
    add x5, x5, #128
    add x8, x8, #128
    subs x9, x9, #128
    b.ne .Lwntt_spectral_11000000
    ret
.Lwntt_spectral_11110000:

    // Keep the smallest transforms and the point products in quadrant lanes.
        slothy_zone10_begin:
                                                // Instructions:    213
                                                // Expected cycles: 53
                                                // Expected IPC:    4.02
                                                //
                                                // ----------------- cycle (expected) ----------------->
                                                // 0                        25                       50
                                                // |------------------------|------------------------|--
        ldr q8, [x5]                            // *.................................................... // @slothy:reads=["ntt_x5_0"]
        ldr q12, [x5, #64]                      // *.................................................... // @slothy:reads=["ntt_x5_64"]
        ldr q13, [x5, #80]                      // *.................................................... // @slothy:reads=["ntt_x5_80"]
        ldr q9, [x5, #16]                       // *.................................................... // @slothy:reads=["ntt_x5_16"]
        ldr d4, [x7, #32]                       // .*................................................... // @slothy:reads=["ntt_x7_32"]
        ldr d0, [x7]                            // .*................................................... // @slothy:reads=["ntt_x7_0"]
        ldr d5, [x7, #40]                       // .*................................................... // @slothy:reads=["ntt_x7_40"]
        ldr d1, [x7, #8]                        // .*................................................... // @slothy:reads=["ntt_x7_8"]
        add v16.4S, v8.4S, v12.4S               // ..*..................................................
        sub v8.4S, v8.4S, v12.4S                // ..*..................................................
        ldr d3, [x7, #24]                       // ..*.................................................. // @slothy:reads=["ntt_x7_24"]
        ldr q14, [x5, #96]                      // ..*.................................................. // @slothy:reads=["ntt_x5_96"]
        add v12.4S, v9.4S, v13.4S               // ...*.................................................
        sub v9.4S, v9.4S, v13.4S                // ...*.................................................
        ldr d7, [x7, #56]                       // ...*................................................. // @slothy:reads=["ntt_x7_56"]
        ldr d6, [x7, #48]                       // ...*................................................. // @slothy:reads=["ntt_x7_48"]
        mul v13.4S, v9.4S, v0.S[0]              // ....*................................................
        ldr q15, [x5, #112]                     // ....*................................................ // @slothy:reads=["ntt_x5_112"]
        ldr d2, [x7, #16]                       // ....*................................................ // @slothy:reads=["ntt_x7_16"]
        sqrdmulh v9.4S, v9.4S, v0.S[1]          // ....*................................................
        ldr q10, [x5, #32]                      // .....*............................................... // @slothy:reads=["ntt_x5_32"]
        ldr q11, [x5, #48]                      // .....*............................................... // @slothy:reads=["ntt_x5_48"]
        mls v13.4S, v9.4S, v28.4S               // .....*...............................................
        add v9.4S, v10.4S, v14.4S               // .....*...............................................
        sub v10.4S, v10.4S, v14.4S              // ......*..............................................
        mul v14.4S, v10.4S, v1.S[0]             // ......*..............................................
        sqrdmulh v10.4S, v10.4S, v1.S[1]        // ......*..............................................
        mls v14.4S, v10.4S, v28.4S              // ......*..............................................
        add v10.4S, v11.4S, v15.4S              // .......*.............................................
        sub v11.4S, v11.4S, v15.4S              // .......*.............................................
        mul v15.4S, v11.4S, v2.S[0]             // .......*.............................................
        sqrdmulh v11.4S, v11.4S, v2.S[1]        // .......*.............................................
        mls v15.4S, v11.4S, v28.4S              // ........*............................................
        add v11.4S, v16.4S, v9.4S               // ........*............................................
        sub v9.4S, v16.4S, v9.4S                // ........*............................................
        add v16.4S, v12.4S, v10.4S              // ........*............................................
        sub v10.4S, v12.4S, v10.4S              // .........*...........................................
        mul v12.4S, v10.4S, v3.S[0]             // .........*...........................................
        sqrdmulh v10.4S, v10.4S, v3.S[1]        // .........*...........................................
        mls v12.4S, v10.4S, v28.4S              // .........*...........................................
        add v10.4S, v8.4S, v14.4S               // ..........*..........................................
        sub v8.4S, v8.4S, v14.4S                // ..........*..........................................
        add v14.4S, v13.4S, v15.4S              // ..........*..........................................
        sub v13.4S, v13.4S, v15.4S              // ..........*..........................................
        mul v15.4S, v13.4S, v3.S[0]             // ...........*.........................................
        sqrdmulh v13.4S, v13.4S, v3.S[1]        // ...........*.........................................
        mls v15.4S, v13.4S, v28.4S              // ...........*.........................................
        add v13.4S, v11.4S, v16.4S              // ...........*.........................................
        sub v11.4S, v11.4S, v16.4S              // ............*........................................
        add v16.4S, v9.4S, v12.4S               // ............*........................................
        sub v9.4S, v9.4S, v12.4S                // ............*........................................
        add v12.4S, v10.4S, v14.4S              // ............*........................................
        sub v10.4S, v10.4S, v14.4S              // .............*.......................................
        add v14.4S, v8.4S, v15.4S               // .............*.......................................
        sub v8.4S, v8.4S, v15.4S                // .............*.......................................
        ldr q15, [x8]                           // .............*....................................... // @slothy:reads=["ntt_x8_0"]
        ldr q17, [x8, #16]                      // ..............*...................................... // @slothy:reads=["ntt_x8_16"]
        ldr q18, [x8, #32]                      // ..............*...................................... // @slothy:reads=["ntt_x8_32"]
        ldr q19, [x8, #48]                      // ..............*...................................... // @slothy:reads=["ntt_x8_48"]
        ldr q20, [x8, #64]                      // ..............*...................................... // @slothy:reads=["ntt_x8_64"]
        ldr q21, [x8, #80]                      // ...............*..................................... // @slothy:reads=["ntt_x8_80"]
        ldr q22, [x8, #96]                      // ...............*..................................... // @slothy:reads=["ntt_x8_96"]
        ldr q23, [x8, #112]                     // ...............*..................................... // @slothy:reads=["ntt_x8_112"]
        add v24.4S, v15.4S, v20.4S              // ...............*.....................................
        sub v15.4S, v15.4S, v20.4S              // ................*....................................
        add v20.4S, v17.4S, v21.4S              // ................*....................................
        sub v17.4S, v17.4S, v21.4S              // ................*....................................
        mul v21.4S, v17.4S, v0.S[0]             // ................*....................................
        sqrdmulh v0.4S, v17.4S, v0.S[1]         // .................*...................................
        mls v21.4S, v0.4S, v28.4S               // .................*...................................
        add v0.4S, v18.4S, v22.4S               // .................*...................................
        sub v17.4S, v18.4S, v22.4S              // .................*...................................
        mul v18.4S, v17.4S, v1.S[0]             // ..................*..................................
        sqrdmulh v1.4S, v17.4S, v1.S[1]         // ..................*..................................
        mls v18.4S, v1.4S, v28.4S               // ..................*..................................
        add v1.4S, v19.4S, v23.4S               // ..................*..................................
        sub v17.4S, v19.4S, v23.4S              // ...................*.................................
        mul v19.4S, v17.4S, v2.S[0]             // ...................*.................................
        sqrdmulh v2.4S, v17.4S, v2.S[1]         // ...................*.................................
        mls v19.4S, v2.4S, v28.4S               // ...................*.................................
        add v2.4S, v24.4S, v0.4S                // ....................*................................
        sub v0.4S, v24.4S, v0.4S                // ....................*................................
        add v17.4S, v20.4S, v1.4S               // ....................*................................
        sub v1.4S, v20.4S, v1.4S                // ....................*................................
        mul v20.4S, v1.4S, v3.S[0]              // .....................*...............................
        sqrdmulh v1.4S, v1.4S, v3.S[1]          // .....................*...............................
        mls v20.4S, v1.4S, v28.4S               // .....................*...............................
        add v1.4S, v15.4S, v18.4S               // .....................*...............................
        sub v15.4S, v15.4S, v18.4S              // ......................*..............................
        add v18.4S, v21.4S, v19.4S              // ......................*..............................
        sub v19.4S, v21.4S, v19.4S              // ......................*..............................
        mul v21.4S, v19.4S, v3.S[0]             // ......................*..............................
        sqrdmulh v3.4S, v19.4S, v3.S[1]         // .......................*.............................
        mls v21.4S, v3.4S, v28.4S               // .......................*.............................
        add v3.4S, v2.4S, v17.4S                // .......................*.............................
        sub v2.4S, v2.4S, v17.4S                // .......................*.............................
        add v17.4S, v0.4S, v20.4S               // ........................*............................
        sub v0.4S, v0.4S, v20.4S                // ........................*............................
        add v19.4S, v1.4S, v18.4S               // ........................*............................
        sub v1.4S, v1.4S, v18.4S                // ........................*............................
        add v18.4S, v15.4S, v21.4S              // .........................*...........................
        sub v15.4S, v15.4S, v21.4S              // .........................*...........................
        srshr v20.4S, v3.4S, #25                // .........................*...........................
        mls v3.4S, v20.4S, v28.4S               // .........................*...........................
        srshr v20.4S, v2.4S, #25                // ..........................*..........................
        mls v2.4S, v20.4S, v28.4S               // ..........................*..........................
        smull v20.2D, v13.2S, v3.2S             // ..........................*..........................
        smull2 v3.2D, v13.4S, v3.4S             // ..........................*..........................
        uzp1 v13.4S, v20.4S, v3.4S              // ...........................*.........................
        mul v13.4S, v13.4S, v29.4S              // ...........................*.........................
        smlsl v20.2D, v13.2S, v28.2S            // ...........................*.........................
        smlsl2 v3.2D, v13.4S, v28.4S            // ...........................*.........................
        smull v13.2D, v11.2S, v2.2S             // ............................*........................
        smull2 v2.2D, v11.4S, v2.4S             // ............................*........................
        uzp2 v3.4S, v20.4S, v3.4S               // ............................*........................
        srshr v20.4S, v17.4S, #25               // ............................*........................
        mls v17.4S, v20.4S, v28.4S              // .............................*.......................
        uzp1 v11.4S, v13.4S, v2.4S              // .............................*.......................
        srshr v20.4S, v0.4S, #25                // .............................*.......................
        mul v11.4S, v11.4S, v29.4S              // .............................*.......................
        mls v0.4S, v20.4S, v28.4S               // ..............................*......................
        smlsl v13.2D, v11.2S, v28.2S            // ..............................*......................
        smlsl2 v2.2D, v11.4S, v28.4S            // ..............................*......................
        smull v11.2D, v16.2S, v17.2S            // ..............................*......................
        uzp2 v2.4S, v13.4S, v2.4S               // ...............................*.....................
        smull2 v13.2D, v16.4S, v17.4S           // ...............................*.....................
        uzp1 v16.4S, v11.4S, v13.4S             // ...............................*.....................
        mul v16.4S, v16.4S, v29.4S              // ...............................*.....................
        smlsl v11.2D, v16.2S, v28.2S            // ................................*....................
        smlsl2 v13.2D, v16.4S, v28.4S           // ................................*....................
        uzp2 v11.4S, v11.4S, v13.4S             // ................................*....................
        smull v13.2D, v9.2S, v0.2S              // ................................*....................
        smull2 v0.2D, v9.4S, v0.4S              // .................................*...................
        uzp1 v9.4S, v13.4S, v0.4S               // .................................*...................
        mul v9.4S, v9.4S, v29.4S                // .................................*...................
        smlsl v13.2D, v9.2S, v28.2S             // .................................*...................
        smlsl2 v0.2D, v9.4S, v28.4S             // ..................................*..................
        uzp2 v0.4S, v13.4S, v0.4S               // ..................................*..................
        smull v9.2D, v12.2S, v19.2S             // ..................................*..................
        smull2 v12.2D, v12.4S, v19.4S           // ..................................*..................
        uzp1 v13.4S, v9.4S, v12.4S              // ...................................*.................
        mul v13.4S, v13.4S, v29.4S              // ...................................*.................
        smlsl v9.2D, v13.2S, v28.2S             // ...................................*.................
        smlsl2 v12.2D, v13.4S, v28.4S           // ...................................*.................
        uzp2 v9.4S, v9.4S, v12.4S               // ....................................*................
        smull v12.2D, v10.2S, v1.2S             // ....................................*................
        smull2 v1.2D, v10.4S, v1.4S             // ....................................*................
        uzp1 v10.4S, v12.4S, v1.4S              // ....................................*................
        mul v10.4S, v10.4S, v29.4S              // .....................................*...............
        smlsl v12.2D, v10.2S, v28.2S            // .....................................*...............
        smlsl2 v1.2D, v10.4S, v28.4S            // .....................................*...............
        uzp2 v1.4S, v12.4S, v1.4S               // .....................................*...............
        smull v10.2D, v14.2S, v18.2S            // ......................................*..............
        smull2 v12.2D, v14.4S, v18.4S           // ......................................*..............
        uzp1 v13.4S, v10.4S, v12.4S             // ......................................*..............
        mul v13.4S, v13.4S, v29.4S              // ......................................*..............
        smlsl v10.2D, v13.2S, v28.2S            // .......................................*.............
        smlsl2 v12.2D, v13.4S, v28.4S           // .......................................*.............
        uzp2 v10.4S, v10.4S, v12.4S             // .......................................*.............
        smull v12.2D, v8.2S, v15.2S             // .......................................*.............
        smull2 v8.2D, v8.4S, v15.4S             // ........................................*............
        uzp1 v13.4S, v12.4S, v8.4S              // ........................................*............
        mul v13.4S, v13.4S, v29.4S              // ........................................*............
        smlsl v12.2D, v13.2S, v28.2S            // ........................................*............
        smlsl2 v8.2D, v13.4S, v28.4S            // .........................................*...........
        uzp2 v8.4S, v12.4S, v8.4S               // .........................................*...........
        add v12.4S, v3.4S, v2.4S                // .........................................*...........
        sub v2.4S, v3.4S, v2.4S                 // .........................................*...........
        add v3.4S, v11.4S, v0.4S                // ..........................................*..........
        sub v0.4S, v11.4S, v0.4S                // ..........................................*..........
        add v11.4S, v9.4S, v1.4S                // ..........................................*..........
        sub v1.4S, v9.4S, v1.4S                 // ..........................................*..........
        add v9.4S, v10.4S, v8.4S                // ...........................................*.........
        sub v8.4S, v10.4S, v8.4S                // ...........................................*.........
        add v10.4S, v12.4S, v3.4S               // ...........................................*.........
        sub v3.4S, v12.4S, v3.4S                // ...........................................*.........
        mul v12.4S, v0.4S, v7.S[0]              // ............................................*........
        sqrdmulh v0.4S, v0.4S, v7.S[1]          // ............................................*........
        mls v12.4S, v0.4S, v28.4S               // ............................................*........
        add v0.4S, v2.4S, v12.4S                // ............................................*........
        sub v2.4S, v2.4S, v12.4S                // .............................................*.......
        add v12.4S, v11.4S, v9.4S               // .............................................*.......
        sub v9.4S, v11.4S, v9.4S                // .............................................*.......
        mul v11.4S, v8.4S, v7.S[0]              // .............................................*.......
        sqrdmulh v7.4S, v8.4S, v7.S[1]          // ..............................................*......
        mls v11.4S, v7.4S, v28.4S               // ..............................................*......
        add v7.4S, v1.4S, v11.4S                // ..............................................*......
        sub v1.4S, v1.4S, v11.4S                // ..............................................*......
        add v8.4S, v10.4S, v12.4S               // ...............................................*.....
        sub v10.4S, v10.4S, v12.4S              // ...............................................*.....
        mul v11.4S, v7.4S, v4.S[0]              // ...............................................*.....
        sqrdmulh v4.4S, v7.4S, v4.S[1]          // ...............................................*.....
        mls v11.4S, v4.4S, v28.4S               // ................................................*....
        add v4.4S, v0.4S, v11.4S                // ................................................*....
        sub v0.4S, v0.4S, v11.4S                // ................................................*....
        mul v7.4S, v9.4S, v5.S[0]               // ................................................*....
        sqrdmulh v5.4S, v9.4S, v5.S[1]          // .................................................*...
        mls v7.4S, v5.4S, v28.4S                // .................................................*...
        add v5.4S, v3.4S, v7.4S                 // .................................................*...
        sub v3.4S, v3.4S, v7.4S                 // .................................................*...
        mul v7.4S, v1.4S, v6.S[0]               // ..................................................*..
        sqrdmulh v1.4S, v1.4S, v6.S[1]          // ..................................................*..
        mls v7.4S, v1.4S, v28.4S                // ..................................................*..
        add v1.4S, v2.4S, v7.4S                 // ..................................................*..
        sub v2.4S, v2.4S, v7.4S                 // ...................................................*.
        str q8, [x5]                            // ...................................................*. // @slothy:writes=["ntt_x5_0"]
        str q4, [x5, #16]                       // ...................................................*. // @slothy:writes=["ntt_x5_16"]
        str q5, [x5, #32]                       // ...................................................*. // @slothy:writes=["ntt_x5_32"]
        str q1, [x5, #48]                       // ....................................................* // @slothy:writes=["ntt_x5_48"]
        str q10, [x5, #64]                      // ....................................................* // @slothy:writes=["ntt_x5_64"]
        str q0, [x5, #80]                       // ....................................................* // @slothy:writes=["ntt_x5_80"]
        str q3, [x5, #96]                       // ....................................................* // @slothy:writes=["ntt_x5_96"]
        str q2, [x5, #112]                      // .....................................................* // @slothy:writes=["ntt_x5_112"]

                                                 // ----------------- cycle (expected) ------------------>
                                                 // 0                        25                       50
                                                 // |------------------------|------------------------|---
        // ldr d0, [x7]                          // .*....................................................
        // ldr d1, [x7, #8]                      // .*....................................................
        // ldr d2, [x7, #16]                     // ....*.................................................
        // ldr d3, [x7, #24]                     // ..*...................................................
        // ldr d4, [x7, #32]                     // .*....................................................
        // ldr d5, [x7, #40]                     // .*....................................................
        // ldr d6, [x7, #48]                     // ...*..................................................
        // ldr d7, [x7, #56]                     // ...*..................................................
        // ldr q8, [x5]                          // *.....................................................
        // ldr q9, [x5, #16]                     // *.....................................................
        // ldr q10, [x5, #32]                    // .....*................................................
        // ldr q11, [x5, #48]                    // .....*................................................
        // ldr q12, [x5, #64]                    // *.....................................................
        // ldr q13, [x5, #80]                    // *.....................................................
        // ldr q14, [x5, #96]                    // ..*...................................................
        // ldr q15, [x5, #112]                   // ....*.................................................
        // add v16.4S, v8.4S, v12.4S             // ..*...................................................
        // sub v8.4S, v8.4S, v12.4S              // ..*...................................................
        // add v12.4S, v9.4S, v13.4S             // ...*..................................................
        // sub v9.4S, v9.4S, v13.4S              // ...*..................................................
        // mul v13.4S, v9.4S, v0.S[0]            // ....*.................................................
        // sqrdmulh v9.4S, v9.4S, v0.S[1]        // ....*.................................................
        // mls v13.4S, v9.4S, v28.4S             // .....*................................................
        // add v9.4S, v10.4S, v14.4S             // .....*................................................
        // sub v10.4S, v10.4S, v14.4S            // ......*...............................................
        // mul v14.4S, v10.4S, v1.S[0]           // ......*...............................................
        // sqrdmulh v10.4S, v10.4S, v1.S[1]      // ......*...............................................
        // mls v14.4S, v10.4S, v28.4S            // ......*...............................................
        // add v10.4S, v11.4S, v15.4S            // .......*..............................................
        // sub v11.4S, v11.4S, v15.4S            // .......*..............................................
        // mul v15.4S, v11.4S, v2.S[0]           // .......*..............................................
        // sqrdmulh v11.4S, v11.4S, v2.S[1]      // .......*..............................................
        // mls v15.4S, v11.4S, v28.4S            // ........*.............................................
        // add v11.4S, v16.4S, v9.4S             // ........*.............................................
        // sub v9.4S, v16.4S, v9.4S              // ........*.............................................
        // add v16.4S, v12.4S, v10.4S            // ........*.............................................
        // sub v10.4S, v12.4S, v10.4S            // .........*............................................
        // mul v12.4S, v10.4S, v3.S[0]           // .........*............................................
        // sqrdmulh v10.4S, v10.4S, v3.S[1]      // .........*............................................
        // mls v12.4S, v10.4S, v28.4S            // .........*............................................
        // add v10.4S, v8.4S, v14.4S             // ..........*...........................................
        // sub v8.4S, v8.4S, v14.4S              // ..........*...........................................
        // add v14.4S, v13.4S, v15.4S            // ..........*...........................................
        // sub v13.4S, v13.4S, v15.4S            // ..........*...........................................
        // mul v15.4S, v13.4S, v3.S[0]           // ...........*..........................................
        // sqrdmulh v13.4S, v13.4S, v3.S[1]      // ...........*..........................................
        // mls v15.4S, v13.4S, v28.4S            // ...........*..........................................
        // add v13.4S, v11.4S, v16.4S            // ...........*..........................................
        // sub v11.4S, v11.4S, v16.4S            // ............*.........................................
        // add v16.4S, v9.4S, v12.4S             // ............*.........................................
        // sub v9.4S, v9.4S, v12.4S              // ............*.........................................
        // add v12.4S, v10.4S, v14.4S            // ............*.........................................
        // sub v10.4S, v10.4S, v14.4S            // .............*........................................
        // add v14.4S, v8.4S, v15.4S             // .............*........................................
        // sub v8.4S, v8.4S, v15.4S              // .............*........................................
        // ldr q15, [x8]                         // .............*........................................
        // ldr q17, [x8, #16]                    // ..............*.......................................
        // ldr q18, [x8, #32]                    // ..............*.......................................
        // ldr q19, [x8, #48]                    // ..............*.......................................
        // ldr q20, [x8, #64]                    // ..............*.......................................
        // ldr q21, [x8, #80]                    // ...............*......................................
        // ldr q22, [x8, #96]                    // ...............*......................................
        // ldr q23, [x8, #112]                   // ...............*......................................
        // add v24.4S, v15.4S, v20.4S            // ...............*......................................
        // sub v15.4S, v15.4S, v20.4S            // ................*.....................................
        // add v20.4S, v17.4S, v21.4S            // ................*.....................................
        // sub v17.4S, v17.4S, v21.4S            // ................*.....................................
        // mul v21.4S, v17.4S, v0.S[0]           // ................*.....................................
        // sqrdmulh v0.4S, v17.4S, v0.S[1]       // .................*....................................
        // mls v21.4S, v0.4S, v28.4S             // .................*....................................
        // add v0.4S, v18.4S, v22.4S             // .................*....................................
        // sub v17.4S, v18.4S, v22.4S            // .................*....................................
        // mul v18.4S, v17.4S, v1.S[0]           // ..................*...................................
        // sqrdmulh v1.4S, v17.4S, v1.S[1]       // ..................*...................................
        // mls v18.4S, v1.4S, v28.4S             // ..................*...................................
        // add v1.4S, v19.4S, v23.4S             // ..................*...................................
        // sub v17.4S, v19.4S, v23.4S            // ...................*..................................
        // mul v19.4S, v17.4S, v2.S[0]           // ...................*..................................
        // sqrdmulh v2.4S, v17.4S, v2.S[1]       // ...................*..................................
        // mls v19.4S, v2.4S, v28.4S             // ...................*..................................
        // add v2.4S, v24.4S, v0.4S              // ....................*.................................
        // sub v0.4S, v24.4S, v0.4S              // ....................*.................................
        // add v17.4S, v20.4S, v1.4S             // ....................*.................................
        // sub v1.4S, v20.4S, v1.4S              // ....................*.................................
        // mul v20.4S, v1.4S, v3.S[0]            // .....................*................................
        // sqrdmulh v1.4S, v1.4S, v3.S[1]        // .....................*................................
        // mls v20.4S, v1.4S, v28.4S             // .....................*................................
        // add v1.4S, v15.4S, v18.4S             // .....................*................................
        // sub v15.4S, v15.4S, v18.4S            // ......................*...............................
        // add v18.4S, v21.4S, v19.4S            // ......................*...............................
        // sub v19.4S, v21.4S, v19.4S            // ......................*...............................
        // mul v21.4S, v19.4S, v3.S[0]           // ......................*...............................
        // sqrdmulh v3.4S, v19.4S, v3.S[1]       // .......................*..............................
        // mls v21.4S, v3.4S, v28.4S             // .......................*..............................
        // add v3.4S, v2.4S, v17.4S              // .......................*..............................
        // sub v2.4S, v2.4S, v17.4S              // .......................*..............................
        // add v17.4S, v0.4S, v20.4S             // ........................*.............................
        // sub v0.4S, v0.4S, v20.4S              // ........................*.............................
        // add v19.4S, v1.4S, v18.4S             // ........................*.............................
        // sub v1.4S, v1.4S, v18.4S              // ........................*.............................
        // add v18.4S, v15.4S, v21.4S            // .........................*............................
        // sub v15.4S, v15.4S, v21.4S            // .........................*............................
        // srshr v20.4S, v3.4S, #25              // .........................*............................
        // mls v3.4S, v20.4S, v28.4S             // .........................*............................
        // srshr v20.4S, v2.4S, #25              // ..........................*...........................
        // mls v2.4S, v20.4S, v28.4S             // ..........................*...........................
        // srshr v20.4S, v17.4S, #25             // ............................*.........................
        // mls v17.4S, v20.4S, v28.4S            // .............................*........................
        // srshr v20.4S, v0.4S, #25              // .............................*........................
        // mls v0.4S, v20.4S, v28.4S             // ..............................*.......................
        // smull v20.2D, v13.2S, v3.2S           // ..........................*...........................
        // smull2 v3.2D, v13.4S, v3.4S           // ..........................*...........................
        // uzp1 v13.4S, v20.4S, v3.4S            // ...........................*..........................
        // mul v13.4S, v13.4S, v29.4S            // ...........................*..........................
        // smlsl v20.2D, v13.2S, v28.2S          // ...........................*..........................
        // smlsl2 v3.2D, v13.4S, v28.4S          // ...........................*..........................
        // uzp2 v3.4S, v20.4S, v3.4S             // ............................*.........................
        // smull v13.2D, v11.2S, v2.2S           // ............................*.........................
        // smull2 v2.2D, v11.4S, v2.4S           // ............................*.........................
        // uzp1 v11.4S, v13.4S, v2.4S            // .............................*........................
        // mul v11.4S, v11.4S, v29.4S            // .............................*........................
        // smlsl v13.2D, v11.2S, v28.2S          // ..............................*.......................
        // smlsl2 v2.2D, v11.4S, v28.4S          // ..............................*.......................
        // uzp2 v2.4S, v13.4S, v2.4S             // ...............................*......................
        // smull v11.2D, v16.2S, v17.2S          // ..............................*.......................
        // smull2 v13.2D, v16.4S, v17.4S         // ...............................*......................
        // uzp1 v16.4S, v11.4S, v13.4S           // ...............................*......................
        // mul v16.4S, v16.4S, v29.4S            // ...............................*......................
        // smlsl v11.2D, v16.2S, v28.2S          // ................................*.....................
        // smlsl2 v13.2D, v16.4S, v28.4S         // ................................*.....................
        // uzp2 v11.4S, v11.4S, v13.4S           // ................................*.....................
        // smull v13.2D, v9.2S, v0.2S            // ................................*.....................
        // smull2 v0.2D, v9.4S, v0.4S            // .................................*....................
        // uzp1 v9.4S, v13.4S, v0.4S             // .................................*....................
        // mul v9.4S, v9.4S, v29.4S              // .................................*....................
        // smlsl v13.2D, v9.2S, v28.2S           // .................................*....................
        // smlsl2 v0.2D, v9.4S, v28.4S           // ..................................*...................
        // uzp2 v0.4S, v13.4S, v0.4S             // ..................................*...................
        // smull v9.2D, v12.2S, v19.2S           // ..................................*...................
        // smull2 v12.2D, v12.4S, v19.4S         // ..................................*...................
        // uzp1 v13.4S, v9.4S, v12.4S            // ...................................*..................
        // mul v13.4S, v13.4S, v29.4S            // ...................................*..................
        // smlsl v9.2D, v13.2S, v28.2S           // ...................................*..................
        // smlsl2 v12.2D, v13.4S, v28.4S         // ...................................*..................
        // uzp2 v9.4S, v9.4S, v12.4S             // ....................................*.................
        // smull v12.2D, v10.2S, v1.2S           // ....................................*.................
        // smull2 v1.2D, v10.4S, v1.4S           // ....................................*.................
        // uzp1 v10.4S, v12.4S, v1.4S            // ....................................*.................
        // mul v10.4S, v10.4S, v29.4S            // .....................................*................
        // smlsl v12.2D, v10.2S, v28.2S          // .....................................*................
        // smlsl2 v1.2D, v10.4S, v28.4S          // .....................................*................
        // uzp2 v1.4S, v12.4S, v1.4S             // .....................................*................
        // smull v10.2D, v14.2S, v18.2S          // ......................................*...............
        // smull2 v12.2D, v14.4S, v18.4S         // ......................................*...............
        // uzp1 v13.4S, v10.4S, v12.4S           // ......................................*...............
        // mul v13.4S, v13.4S, v29.4S            // ......................................*...............
        // smlsl v10.2D, v13.2S, v28.2S          // .......................................*..............
        // smlsl2 v12.2D, v13.4S, v28.4S         // .......................................*..............
        // uzp2 v10.4S, v10.4S, v12.4S           // .......................................*..............
        // smull v12.2D, v8.2S, v15.2S           // .......................................*..............
        // smull2 v8.2D, v8.4S, v15.4S           // ........................................*.............
        // uzp1 v13.4S, v12.4S, v8.4S            // ........................................*.............
        // mul v13.4S, v13.4S, v29.4S            // ........................................*.............
        // smlsl v12.2D, v13.2S, v28.2S          // ........................................*.............
        // smlsl2 v8.2D, v13.4S, v28.4S          // .........................................*............
        // uzp2 v8.4S, v12.4S, v8.4S             // .........................................*............
        // add v12.4S, v3.4S, v2.4S              // .........................................*............
        // sub v2.4S, v3.4S, v2.4S               // .........................................*............
        // add v3.4S, v11.4S, v0.4S              // ..........................................*...........
        // sub v0.4S, v11.4S, v0.4S              // ..........................................*...........
        // add v11.4S, v9.4S, v1.4S              // ..........................................*...........
        // sub v1.4S, v9.4S, v1.4S               // ..........................................*...........
        // add v9.4S, v10.4S, v8.4S              // ...........................................*..........
        // sub v8.4S, v10.4S, v8.4S              // ...........................................*..........
        // add v10.4S, v12.4S, v3.4S             // ...........................................*..........
        // sub v3.4S, v12.4S, v3.4S              // ...........................................*..........
        // mul v12.4S, v0.4S, v7.S[0]            // ............................................*.........
        // sqrdmulh v0.4S, v0.4S, v7.S[1]        // ............................................*.........
        // mls v12.4S, v0.4S, v28.4S             // ............................................*.........
        // add v0.4S, v2.4S, v12.4S              // ............................................*.........
        // sub v2.4S, v2.4S, v12.4S              // .............................................*........
        // add v12.4S, v11.4S, v9.4S             // .............................................*........
        // sub v9.4S, v11.4S, v9.4S              // .............................................*........
        // mul v11.4S, v8.4S, v7.S[0]            // .............................................*........
        // sqrdmulh v7.4S, v8.4S, v7.S[1]        // ..............................................*.......
        // mls v11.4S, v7.4S, v28.4S             // ..............................................*.......
        // add v7.4S, v1.4S, v11.4S              // ..............................................*.......
        // sub v1.4S, v1.4S, v11.4S              // ..............................................*.......
        // add v8.4S, v10.4S, v12.4S             // ...............................................*......
        // sub v10.4S, v10.4S, v12.4S            // ...............................................*......
        // mul v11.4S, v7.4S, v4.S[0]            // ...............................................*......
        // sqrdmulh v4.4S, v7.4S, v4.S[1]        // ...............................................*......
        // mls v11.4S, v4.4S, v28.4S             // ................................................*.....
        // add v4.4S, v0.4S, v11.4S              // ................................................*.....
        // sub v0.4S, v0.4S, v11.4S              // ................................................*.....
        // mul v7.4S, v9.4S, v5.S[0]             // ................................................*.....
        // sqrdmulh v5.4S, v9.4S, v5.S[1]        // .................................................*....
        // mls v7.4S, v5.4S, v28.4S              // .................................................*....
        // add v5.4S, v3.4S, v7.4S               // .................................................*....
        // sub v3.4S, v3.4S, v7.4S               // .................................................*....
        // mul v7.4S, v1.4S, v6.S[0]             // ..................................................*...
        // sqrdmulh v1.4S, v1.4S, v6.S[1]        // ..................................................*...
        // mls v7.4S, v1.4S, v28.4S              // ..................................................*...
        // add v1.4S, v2.4S, v7.4S               // ..................................................*...
        // sub v2.4S, v2.4S, v7.4S               // ...................................................*..
        // str q8, [x5]                          // ...................................................*..
        // str q4, [x5, #16]                     // ...................................................*..
        // str q5, [x5, #32]                     // ...................................................*..
        // str q1, [x5, #48]                     // ....................................................*.
        // str q10, [x5, #64]                    // ....................................................*.
        // str q0, [x5, #80]                     // ....................................................*.
        // str q3, [x5, #96]                     // ....................................................*.
        // str q2, [x5, #112]                    // .....................................................*

        slothy_zone10_end:
    add x5, x5, #128
    add x8, x8, #128
    subs x9, x9, #128
    b.ne .Lwntt_spectral_11110000
    ret
.Lwntt_spectral_11111111:

    // Keep the smallest transforms and the point products in quadrant lanes.
        slothy_zone11_begin:
                                                // Instructions:    221
                                                // Expected cycles: 55
                                                // Expected IPC:    4.02
                                                //
                                                // ------------------ cycle (expected) ------------------>
                                                // 0                        25                       50
                                                // |------------------------|------------------------|----
        ldr q8, [x5]                            // *...................................................... // @slothy:reads=["ntt_x5_0"]
        ldr q12, [x5, #64]                      // *...................................................... // @slothy:reads=["ntt_x5_64"]
        ldr q9, [x5, #16]                       // *...................................................... // @slothy:reads=["ntt_x5_16"]
        ldr q13, [x5, #80]                      // *...................................................... // @slothy:reads=["ntt_x5_80"]
        ldr q10, [x5, #32]                      // .*..................................................... // @slothy:reads=["ntt_x5_32"]
        ldr d0, [x7]                            // .*..................................................... // @slothy:reads=["ntt_x7_0"]
        ldr q15, [x5, #112]                     // .*..................................................... // @slothy:reads=["ntt_x5_112"]
        ldr d1, [x7, #8]                        // .*..................................................... // @slothy:reads=["ntt_x7_8"]
        ldr q11, [x5, #48]                      // ..*.................................................... // @slothy:reads=["ntt_x5_48"]
        add v16.4S, v8.4S, v12.4S               // ..*....................................................
        sub v8.4S, v8.4S, v12.4S                // ..*....................................................
        ldr d7, [x7, #56]                       // ..*.................................................... // @slothy:reads=["ntt_x7_56"]
        add v12.4S, v9.4S, v13.4S               // ...*...................................................
        sub v9.4S, v9.4S, v13.4S                // ...*...................................................
        ldr q14, [x5, #96]                      // ...*................................................... // @slothy:reads=["ntt_x5_96"]
        mul v13.4S, v9.4S, v0.S[0]              // ...*...................................................
        ldr d2, [x7, #16]                       // ....*.................................................. // @slothy:reads=["ntt_x7_16"]
        ldr d3, [x7, #24]                       // ....*.................................................. // @slothy:reads=["ntt_x7_24"]
        sqrdmulh v9.4S, v9.4S, v0.S[1]          // ....*..................................................
        ldr d4, [x7, #32]                       // ....*.................................................. // @slothy:reads=["ntt_x7_32"]
        ldr d5, [x7, #40]                       // .....*................................................. // @slothy:reads=["ntt_x7_40"]
        ldr d6, [x7, #48]                       // .....*................................................. // @slothy:reads=["ntt_x7_48"]
        mls v13.4S, v9.4S, v28.4S               // .....*.................................................
        add v9.4S, v10.4S, v14.4S               // .....*.................................................
        sub v10.4S, v10.4S, v14.4S              // ......*................................................
        mul v14.4S, v10.4S, v1.S[0]             // ......*................................................
        sqrdmulh v10.4S, v10.4S, v1.S[1]        // ......*................................................
        mls v14.4S, v10.4S, v28.4S              // ......*................................................
        add v10.4S, v11.4S, v15.4S              // .......*...............................................
        sub v11.4S, v11.4S, v15.4S              // .......*...............................................
        mul v15.4S, v11.4S, v2.S[0]             // .......*...............................................
        sqrdmulh v11.4S, v11.4S, v2.S[1]        // .......*...............................................
        mls v15.4S, v11.4S, v28.4S              // ........*..............................................
        add v11.4S, v16.4S, v9.4S               // ........*..............................................
        sub v9.4S, v16.4S, v9.4S                // ........*..............................................
        add v16.4S, v12.4S, v10.4S              // ........*..............................................
        sub v10.4S, v12.4S, v10.4S              // .........*.............................................
        mul v12.4S, v10.4S, v3.S[0]             // .........*.............................................
        sqrdmulh v10.4S, v10.4S, v3.S[1]        // .........*.............................................
        mls v12.4S, v10.4S, v28.4S              // .........*.............................................
        add v10.4S, v8.4S, v14.4S               // ..........*............................................
        sub v8.4S, v8.4S, v14.4S                // ..........*............................................
        add v14.4S, v13.4S, v15.4S              // ..........*............................................
        sub v13.4S, v13.4S, v15.4S              // ..........*............................................
        mul v15.4S, v13.4S, v3.S[0]             // ...........*...........................................
        sqrdmulh v13.4S, v13.4S, v3.S[1]        // ...........*...........................................
        mls v15.4S, v13.4S, v28.4S              // ...........*...........................................
        add v13.4S, v11.4S, v16.4S              // ...........*...........................................
        sub v11.4S, v11.4S, v16.4S              // ............*..........................................
        add v16.4S, v9.4S, v12.4S               // ............*..........................................
        sub v9.4S, v9.4S, v12.4S                // ............*..........................................
        add v12.4S, v10.4S, v14.4S              // ............*..........................................
        sub v10.4S, v10.4S, v14.4S              // .............*.........................................
        add v14.4S, v8.4S, v15.4S               // .............*.........................................
        sub v8.4S, v8.4S, v15.4S                // .............*.........................................
        ldr q15, [x8]                           // .............*......................................... // @slothy:reads=["ntt_x8_0"]
        ldr q17, [x8, #16]                      // ..............*........................................ // @slothy:reads=["ntt_x8_16"]
        ldr q18, [x8, #32]                      // ..............*........................................ // @slothy:reads=["ntt_x8_32"]
        ldr q19, [x8, #48]                      // ..............*........................................ // @slothy:reads=["ntt_x8_48"]
        ldr q20, [x8, #64]                      // ..............*........................................ // @slothy:reads=["ntt_x8_64"]
        ldr q21, [x8, #80]                      // ...............*....................................... // @slothy:reads=["ntt_x8_80"]
        ldr q22, [x8, #96]                      // ...............*....................................... // @slothy:reads=["ntt_x8_96"]
        ldr q23, [x8, #112]                     // ...............*....................................... // @slothy:reads=["ntt_x8_112"]
        add v24.4S, v15.4S, v20.4S              // ...............*.......................................
        sub v15.4S, v15.4S, v20.4S              // ................*......................................
        add v20.4S, v17.4S, v21.4S              // ................*......................................
        sub v17.4S, v17.4S, v21.4S              // ................*......................................
        mul v21.4S, v17.4S, v0.S[0]             // ................*......................................
        sqrdmulh v0.4S, v17.4S, v0.S[1]         // .................*.....................................
        mls v21.4S, v0.4S, v28.4S               // .................*.....................................
        add v0.4S, v18.4S, v22.4S               // .................*.....................................
        sub v17.4S, v18.4S, v22.4S              // .................*.....................................
        mul v18.4S, v17.4S, v1.S[0]             // ..................*....................................
        sqrdmulh v1.4S, v17.4S, v1.S[1]         // ..................*....................................
        mls v18.4S, v1.4S, v28.4S               // ..................*....................................
        add v1.4S, v19.4S, v23.4S               // ..................*....................................
        sub v17.4S, v19.4S, v23.4S              // ...................*...................................
        mul v19.4S, v17.4S, v2.S[0]             // ...................*...................................
        sqrdmulh v2.4S, v17.4S, v2.S[1]         // ...................*...................................
        mls v19.4S, v2.4S, v28.4S               // ...................*...................................
        add v2.4S, v24.4S, v0.4S                // ....................*..................................
        sub v0.4S, v24.4S, v0.4S                // ....................*..................................
        add v17.4S, v20.4S, v1.4S               // ....................*..................................
        sub v1.4S, v20.4S, v1.4S                // ....................*..................................
        mul v20.4S, v1.4S, v3.S[0]              // .....................*.................................
        sqrdmulh v1.4S, v1.4S, v3.S[1]          // .....................*.................................
        mls v20.4S, v1.4S, v28.4S               // .....................*.................................
        add v1.4S, v15.4S, v18.4S               // .....................*.................................
        sub v15.4S, v15.4S, v18.4S              // ......................*................................
        add v18.4S, v21.4S, v19.4S              // ......................*................................
        sub v19.4S, v21.4S, v19.4S              // ......................*................................
        mul v21.4S, v19.4S, v3.S[0]             // ......................*................................
        sqrdmulh v3.4S, v19.4S, v3.S[1]         // .......................*...............................
        mls v21.4S, v3.4S, v28.4S               // .......................*...............................
        add v3.4S, v2.4S, v17.4S                // .......................*...............................
        sub v2.4S, v2.4S, v17.4S                // .......................*...............................
        add v17.4S, v0.4S, v20.4S               // ........................*..............................
        sub v0.4S, v0.4S, v20.4S                // ........................*..............................
        add v19.4S, v1.4S, v18.4S               // ........................*..............................
        sub v1.4S, v1.4S, v18.4S                // ........................*..............................
        add v18.4S, v15.4S, v21.4S              // .........................*.............................
        sub v15.4S, v15.4S, v21.4S              // .........................*.............................
        srshr v20.4S, v3.4S, #25                // .........................*.............................
        mls v3.4S, v20.4S, v28.4S               // .........................*.............................
        srshr v20.4S, v2.4S, #25                // ..........................*............................
        mls v2.4S, v20.4S, v28.4S               // ..........................*............................
        srshr v20.4S, v17.4S, #25               // ..........................*............................
        mls v17.4S, v20.4S, v28.4S              // ..........................*............................
        srshr v20.4S, v0.4S, #25                // ...........................*...........................
        mls v0.4S, v20.4S, v28.4S               // ...........................*...........................
        smull v20.2D, v13.2S, v3.2S             // ...........................*...........................
        smull2 v3.2D, v13.4S, v3.4S             // ...........................*...........................
        smull v13.2D, v11.2S, v2.2S             // ............................*..........................
        smull2 v2.2D, v11.4S, v2.4S             // ............................*..........................
        uzp1 v11.4S, v13.4S, v2.4S              // ............................*..........................
        mul v11.4S, v11.4S, v29.4S              // ............................*..........................
        smlsl v13.2D, v11.2S, v28.2S            // .............................*.........................
        smlsl2 v2.2D, v11.4S, v28.4S            // .............................*.........................
        smull v11.2D, v16.2S, v17.2S            // .............................*.........................
        uzp2 v2.4S, v13.4S, v2.4S               // .............................*.........................
        uzp1 v13.4S, v20.4S, v3.4S              // ..............................*........................
        mul v13.4S, v13.4S, v29.4S              // ..............................*........................
        smlsl v20.2D, v13.2S, v28.2S            // ..............................*........................
        smlsl2 v3.2D, v13.4S, v28.4S            // ..............................*........................
        smull2 v13.2D, v16.4S, v17.4S           // ...............................*.......................
        uzp2 v3.4S, v20.4S, v3.4S               // ...............................*.......................
        srshr v20.4S, v18.4S, #25               // ...............................*.......................
        uzp1 v16.4S, v11.4S, v13.4S             // ...............................*.......................
        mls v18.4S, v20.4S, v28.4S              // ................................*......................
        srshr v20.4S, v1.4S, #25                // ................................*......................
        mul v16.4S, v16.4S, v29.4S              // ................................*......................
        mls v1.4S, v20.4S, v28.4S               // ................................*......................
        srshr v20.4S, v19.4S, #25               // .................................*.....................
        smlsl v11.2D, v16.2S, v28.2S            // .................................*.....................
        smlsl2 v13.2D, v16.4S, v28.4S           // .................................*.....................
        mls v19.4S, v20.4S, v28.4S              // .................................*.....................
        srshr v20.4S, v15.4S, #25               // ..................................*....................
        mls v15.4S, v20.4S, v28.4S              // ..................................*....................
        uzp2 v11.4S, v11.4S, v13.4S             // ..................................*....................
        smull v13.2D, v9.2S, v0.2S              // ..................................*....................
        smull2 v0.2D, v9.4S, v0.4S              // ...................................*...................
        uzp1 v9.4S, v13.4S, v0.4S               // ...................................*...................
        mul v9.4S, v9.4S, v29.4S                // ...................................*...................
        smlsl v13.2D, v9.2S, v28.2S             // ...................................*...................
        smlsl2 v0.2D, v9.4S, v28.4S             // ....................................*..................
        uzp2 v0.4S, v13.4S, v0.4S               // ....................................*..................
        smull v9.2D, v12.2S, v19.2S             // ....................................*..................
        smull2 v12.2D, v12.4S, v19.4S           // ....................................*..................
        uzp1 v13.4S, v9.4S, v12.4S              // .....................................*.................
        mul v13.4S, v13.4S, v29.4S              // .....................................*.................
        smlsl v9.2D, v13.2S, v28.2S             // .....................................*.................
        smlsl2 v12.2D, v13.4S, v28.4S           // .....................................*.................
        uzp2 v9.4S, v9.4S, v12.4S               // ......................................*................
        smull v12.2D, v10.2S, v1.2S             // ......................................*................
        smull2 v1.2D, v10.4S, v1.4S             // ......................................*................
        uzp1 v10.4S, v12.4S, v1.4S              // ......................................*................
        mul v10.4S, v10.4S, v29.4S              // .......................................*...............
        smlsl v12.2D, v10.2S, v28.2S            // .......................................*...............
        smlsl2 v1.2D, v10.4S, v28.4S            // .......................................*...............
        uzp2 v1.4S, v12.4S, v1.4S               // .......................................*...............
        smull v10.2D, v14.2S, v18.2S            // ........................................*..............
        smull2 v12.2D, v14.4S, v18.4S           // ........................................*..............
        uzp1 v13.4S, v10.4S, v12.4S             // ........................................*..............
        mul v13.4S, v13.4S, v29.4S              // ........................................*..............
        smlsl v10.2D, v13.2S, v28.2S            // .........................................*.............
        smlsl2 v12.2D, v13.4S, v28.4S           // .........................................*.............
        uzp2 v10.4S, v10.4S, v12.4S             // .........................................*.............
        smull v12.2D, v8.2S, v15.2S             // .........................................*.............
        smull2 v8.2D, v8.4S, v15.4S             // ..........................................*............
        uzp1 v13.4S, v12.4S, v8.4S              // ..........................................*............
        mul v13.4S, v13.4S, v29.4S              // ..........................................*............
        smlsl v12.2D, v13.2S, v28.2S            // ..........................................*............
        smlsl2 v8.2D, v13.4S, v28.4S            // ...........................................*...........
        uzp2 v8.4S, v12.4S, v8.4S               // ...........................................*...........
        add v12.4S, v3.4S, v2.4S                // ...........................................*...........
        sub v2.4S, v3.4S, v2.4S                 // ...........................................*...........
        add v3.4S, v11.4S, v0.4S                // ............................................*..........
        sub v0.4S, v11.4S, v0.4S                // ............................................*..........
        add v11.4S, v9.4S, v1.4S                // ............................................*..........
        sub v1.4S, v9.4S, v1.4S                 // ............................................*..........
        add v9.4S, v10.4S, v8.4S                // .............................................*.........
        sub v8.4S, v10.4S, v8.4S                // .............................................*.........
        add v10.4S, v12.4S, v3.4S               // .............................................*.........
        sub v3.4S, v12.4S, v3.4S                // .............................................*.........
        mul v12.4S, v0.4S, v7.S[0]              // ..............................................*........
        sqrdmulh v0.4S, v0.4S, v7.S[1]          // ..............................................*........
        mls v12.4S, v0.4S, v28.4S               // ..............................................*........
        add v0.4S, v2.4S, v12.4S                // ..............................................*........
        sub v2.4S, v2.4S, v12.4S                // ...............................................*.......
        add v12.4S, v11.4S, v9.4S               // ...............................................*.......
        sub v9.4S, v11.4S, v9.4S                // ...............................................*.......
        mul v11.4S, v8.4S, v7.S[0]              // ...............................................*.......
        sqrdmulh v7.4S, v8.4S, v7.S[1]          // ................................................*......
        mls v11.4S, v7.4S, v28.4S               // ................................................*......
        add v7.4S, v1.4S, v11.4S                // ................................................*......
        sub v1.4S, v1.4S, v11.4S                // ................................................*......
        add v8.4S, v10.4S, v12.4S               // .................................................*.....
        sub v10.4S, v10.4S, v12.4S              // .................................................*.....
        mul v11.4S, v7.4S, v4.S[0]              // .................................................*.....
        sqrdmulh v4.4S, v7.4S, v4.S[1]          // .................................................*.....
        mls v11.4S, v4.4S, v28.4S               // ..................................................*....
        add v4.4S, v0.4S, v11.4S                // ..................................................*....
        sub v0.4S, v0.4S, v11.4S                // ..................................................*....
        mul v7.4S, v9.4S, v5.S[0]               // ..................................................*....
        sqrdmulh v5.4S, v9.4S, v5.S[1]          // ...................................................*...
        mls v7.4S, v5.4S, v28.4S                // ...................................................*...
        add v5.4S, v3.4S, v7.4S                 // ...................................................*...
        sub v3.4S, v3.4S, v7.4S                 // ...................................................*...
        mul v7.4S, v1.4S, v6.S[0]               // ....................................................*..
        sqrdmulh v1.4S, v1.4S, v6.S[1]          // ....................................................*..
        mls v7.4S, v1.4S, v28.4S                // ....................................................*..
        add v1.4S, v2.4S, v7.4S                 // ....................................................*..
        sub v2.4S, v2.4S, v7.4S                 // .....................................................*.
        str q8, [x5]                            // .....................................................*. // @slothy:writes=["ntt_x5_0"]
        str q4, [x5, #16]                       // .....................................................*. // @slothy:writes=["ntt_x5_16"]
        str q5, [x5, #32]                       // .....................................................*. // @slothy:writes=["ntt_x5_32"]
        str q1, [x5, #48]                       // ......................................................* // @slothy:writes=["ntt_x5_48"]
        str q10, [x5, #64]                      // ......................................................* // @slothy:writes=["ntt_x5_64"]
        str q0, [x5, #80]                       // ......................................................* // @slothy:writes=["ntt_x5_80"]
        str q3, [x5, #96]                       // ......................................................* // @slothy:writes=["ntt_x5_96"]
        str q2, [x5, #112]                      // .......................................................* // @slothy:writes=["ntt_x5_112"]

                                                 // ------------------ cycle (expected) ------------------->
                                                 // 0                        25                       50
                                                 // |------------------------|------------------------|-----
        // ldr d0, [x7]                          // .*......................................................
        // ldr d1, [x7, #8]                      // .*......................................................
        // ldr d2, [x7, #16]                     // ....*...................................................
        // ldr d3, [x7, #24]                     // ....*...................................................
        // ldr d4, [x7, #32]                     // ....*...................................................
        // ldr d5, [x7, #40]                     // .....*..................................................
        // ldr d6, [x7, #48]                     // .....*..................................................
        // ldr d7, [x7, #56]                     // ..*.....................................................
        // ldr q8, [x5]                          // *.......................................................
        // ldr q9, [x5, #16]                     // *.......................................................
        // ldr q10, [x5, #32]                    // .*......................................................
        // ldr q11, [x5, #48]                    // ..*.....................................................
        // ldr q12, [x5, #64]                    // *.......................................................
        // ldr q13, [x5, #80]                    // *.......................................................
        // ldr q14, [x5, #96]                    // ...*....................................................
        // ldr q15, [x5, #112]                   // .*......................................................
        // add v16.4S, v8.4S, v12.4S             // ..*.....................................................
        // sub v8.4S, v8.4S, v12.4S              // ..*.....................................................
        // add v12.4S, v9.4S, v13.4S             // ...*....................................................
        // sub v9.4S, v9.4S, v13.4S              // ...*....................................................
        // mul v13.4S, v9.4S, v0.S[0]            // ...*....................................................
        // sqrdmulh v9.4S, v9.4S, v0.S[1]        // ....*...................................................
        // mls v13.4S, v9.4S, v28.4S             // .....*..................................................
        // add v9.4S, v10.4S, v14.4S             // .....*..................................................
        // sub v10.4S, v10.4S, v14.4S            // ......*.................................................
        // mul v14.4S, v10.4S, v1.S[0]           // ......*.................................................
        // sqrdmulh v10.4S, v10.4S, v1.S[1]      // ......*.................................................
        // mls v14.4S, v10.4S, v28.4S            // ......*.................................................
        // add v10.4S, v11.4S, v15.4S            // .......*................................................
        // sub v11.4S, v11.4S, v15.4S            // .......*................................................
        // mul v15.4S, v11.4S, v2.S[0]           // .......*................................................
        // sqrdmulh v11.4S, v11.4S, v2.S[1]      // .......*................................................
        // mls v15.4S, v11.4S, v28.4S            // ........*...............................................
        // add v11.4S, v16.4S, v9.4S             // ........*...............................................
        // sub v9.4S, v16.4S, v9.4S              // ........*...............................................
        // add v16.4S, v12.4S, v10.4S            // ........*...............................................
        // sub v10.4S, v12.4S, v10.4S            // .........*..............................................
        // mul v12.4S, v10.4S, v3.S[0]           // .........*..............................................
        // sqrdmulh v10.4S, v10.4S, v3.S[1]      // .........*..............................................
        // mls v12.4S, v10.4S, v28.4S            // .........*..............................................
        // add v10.4S, v8.4S, v14.4S             // ..........*.............................................
        // sub v8.4S, v8.4S, v14.4S              // ..........*.............................................
        // add v14.4S, v13.4S, v15.4S            // ..........*.............................................
        // sub v13.4S, v13.4S, v15.4S            // ..........*.............................................
        // mul v15.4S, v13.4S, v3.S[0]           // ...........*............................................
        // sqrdmulh v13.4S, v13.4S, v3.S[1]      // ...........*............................................
        // mls v15.4S, v13.4S, v28.4S            // ...........*............................................
        // add v13.4S, v11.4S, v16.4S            // ...........*............................................
        // sub v11.4S, v11.4S, v16.4S            // ............*...........................................
        // add v16.4S, v9.4S, v12.4S             // ............*...........................................
        // sub v9.4S, v9.4S, v12.4S              // ............*...........................................
        // add v12.4S, v10.4S, v14.4S            // ............*...........................................
        // sub v10.4S, v10.4S, v14.4S            // .............*..........................................
        // add v14.4S, v8.4S, v15.4S             // .............*..........................................
        // sub v8.4S, v8.4S, v15.4S              // .............*..........................................
        // ldr q15, [x8]                         // .............*..........................................
        // ldr q17, [x8, #16]                    // ..............*.........................................
        // ldr q18, [x8, #32]                    // ..............*.........................................
        // ldr q19, [x8, #48]                    // ..............*.........................................
        // ldr q20, [x8, #64]                    // ..............*.........................................
        // ldr q21, [x8, #80]                    // ...............*........................................
        // ldr q22, [x8, #96]                    // ...............*........................................
        // ldr q23, [x8, #112]                   // ...............*........................................
        // add v24.4S, v15.4S, v20.4S            // ...............*........................................
        // sub v15.4S, v15.4S, v20.4S            // ................*.......................................
        // add v20.4S, v17.4S, v21.4S            // ................*.......................................
        // sub v17.4S, v17.4S, v21.4S            // ................*.......................................
        // mul v21.4S, v17.4S, v0.S[0]           // ................*.......................................
        // sqrdmulh v0.4S, v17.4S, v0.S[1]       // .................*......................................
        // mls v21.4S, v0.4S, v28.4S             // .................*......................................
        // add v0.4S, v18.4S, v22.4S             // .................*......................................
        // sub v17.4S, v18.4S, v22.4S            // .................*......................................
        // mul v18.4S, v17.4S, v1.S[0]           // ..................*.....................................
        // sqrdmulh v1.4S, v17.4S, v1.S[1]       // ..................*.....................................
        // mls v18.4S, v1.4S, v28.4S             // ..................*.....................................
        // add v1.4S, v19.4S, v23.4S             // ..................*.....................................
        // sub v17.4S, v19.4S, v23.4S            // ...................*....................................
        // mul v19.4S, v17.4S, v2.S[0]           // ...................*....................................
        // sqrdmulh v2.4S, v17.4S, v2.S[1]       // ...................*....................................
        // mls v19.4S, v2.4S, v28.4S             // ...................*....................................
        // add v2.4S, v24.4S, v0.4S              // ....................*...................................
        // sub v0.4S, v24.4S, v0.4S              // ....................*...................................
        // add v17.4S, v20.4S, v1.4S             // ....................*...................................
        // sub v1.4S, v20.4S, v1.4S              // ....................*...................................
        // mul v20.4S, v1.4S, v3.S[0]            // .....................*..................................
        // sqrdmulh v1.4S, v1.4S, v3.S[1]        // .....................*..................................
        // mls v20.4S, v1.4S, v28.4S             // .....................*..................................
        // add v1.4S, v15.4S, v18.4S             // .....................*..................................
        // sub v15.4S, v15.4S, v18.4S            // ......................*.................................
        // add v18.4S, v21.4S, v19.4S            // ......................*.................................
        // sub v19.4S, v21.4S, v19.4S            // ......................*.................................
        // mul v21.4S, v19.4S, v3.S[0]           // ......................*.................................
        // sqrdmulh v3.4S, v19.4S, v3.S[1]       // .......................*................................
        // mls v21.4S, v3.4S, v28.4S             // .......................*................................
        // add v3.4S, v2.4S, v17.4S              // .......................*................................
        // sub v2.4S, v2.4S, v17.4S              // .......................*................................
        // add v17.4S, v0.4S, v20.4S             // ........................*...............................
        // sub v0.4S, v0.4S, v20.4S              // ........................*...............................
        // add v19.4S, v1.4S, v18.4S             // ........................*...............................
        // sub v1.4S, v1.4S, v18.4S              // ........................*...............................
        // add v18.4S, v15.4S, v21.4S            // .........................*..............................
        // sub v15.4S, v15.4S, v21.4S            // .........................*..............................
        // srshr v20.4S, v3.4S, #25              // .........................*..............................
        // mls v3.4S, v20.4S, v28.4S             // .........................*..............................
        // srshr v20.4S, v2.4S, #25              // ..........................*.............................
        // mls v2.4S, v20.4S, v28.4S             // ..........................*.............................
        // srshr v20.4S, v17.4S, #25             // ..........................*.............................
        // mls v17.4S, v20.4S, v28.4S            // ..........................*.............................
        // srshr v20.4S, v0.4S, #25              // ...........................*............................
        // mls v0.4S, v20.4S, v28.4S             // ...........................*............................
        // srshr v20.4S, v19.4S, #25             // .................................*......................
        // mls v19.4S, v20.4S, v28.4S            // .................................*......................
        // srshr v20.4S, v1.4S, #25              // ................................*.......................
        // mls v1.4S, v20.4S, v28.4S             // ................................*.......................
        // srshr v20.4S, v18.4S, #25             // ...............................*........................
        // mls v18.4S, v20.4S, v28.4S            // ................................*.......................
        // srshr v20.4S, v15.4S, #25             // ..................................*.....................
        // mls v15.4S, v20.4S, v28.4S            // ..................................*.....................
        // smull v20.2D, v13.2S, v3.2S           // ...........................*............................
        // smull2 v3.2D, v13.4S, v3.4S           // ...........................*............................
        // uzp1 v13.4S, v20.4S, v3.4S            // ..............................*.........................
        // mul v13.4S, v13.4S, v29.4S            // ..............................*.........................
        // smlsl v20.2D, v13.2S, v28.2S          // ..............................*.........................
        // smlsl2 v3.2D, v13.4S, v28.4S          // ..............................*.........................
        // uzp2 v3.4S, v20.4S, v3.4S             // ...............................*........................
        // smull v13.2D, v11.2S, v2.2S           // ............................*...........................
        // smull2 v2.2D, v11.4S, v2.4S           // ............................*...........................
        // uzp1 v11.4S, v13.4S, v2.4S            // ............................*...........................
        // mul v11.4S, v11.4S, v29.4S            // ............................*...........................
        // smlsl v13.2D, v11.2S, v28.2S          // .............................*..........................
        // smlsl2 v2.2D, v11.4S, v28.4S          // .............................*..........................
        // uzp2 v2.4S, v13.4S, v2.4S             // .............................*..........................
        // smull v11.2D, v16.2S, v17.2S          // .............................*..........................
        // smull2 v13.2D, v16.4S, v17.4S         // ...............................*........................
        // uzp1 v16.4S, v11.4S, v13.4S           // ...............................*........................
        // mul v16.4S, v16.4S, v29.4S            // ................................*.......................
        // smlsl v11.2D, v16.2S, v28.2S          // .................................*......................
        // smlsl2 v13.2D, v16.4S, v28.4S         // .................................*......................
        // uzp2 v11.4S, v11.4S, v13.4S           // ..................................*.....................
        // smull v13.2D, v9.2S, v0.2S            // ..................................*.....................
        // smull2 v0.2D, v9.4S, v0.4S            // ...................................*....................
        // uzp1 v9.4S, v13.4S, v0.4S             // ...................................*....................
        // mul v9.4S, v9.4S, v29.4S              // ...................................*....................
        // smlsl v13.2D, v9.2S, v28.2S           // ...................................*....................
        // smlsl2 v0.2D, v9.4S, v28.4S           // ....................................*...................
        // uzp2 v0.4S, v13.4S, v0.4S             // ....................................*...................
        // smull v9.2D, v12.2S, v19.2S           // ....................................*...................
        // smull2 v12.2D, v12.4S, v19.4S         // ....................................*...................
        // uzp1 v13.4S, v9.4S, v12.4S            // .....................................*..................
        // mul v13.4S, v13.4S, v29.4S            // .....................................*..................
        // smlsl v9.2D, v13.2S, v28.2S           // .....................................*..................
        // smlsl2 v12.2D, v13.4S, v28.4S         // .....................................*..................
        // uzp2 v9.4S, v9.4S, v12.4S             // ......................................*.................
        // smull v12.2D, v10.2S, v1.2S           // ......................................*.................
        // smull2 v1.2D, v10.4S, v1.4S           // ......................................*.................
        // uzp1 v10.4S, v12.4S, v1.4S            // ......................................*.................
        // mul v10.4S, v10.4S, v29.4S            // .......................................*................
        // smlsl v12.2D, v10.2S, v28.2S          // .......................................*................
        // smlsl2 v1.2D, v10.4S, v28.4S          // .......................................*................
        // uzp2 v1.4S, v12.4S, v1.4S             // .......................................*................
        // smull v10.2D, v14.2S, v18.2S          // ........................................*...............
        // smull2 v12.2D, v14.4S, v18.4S         // ........................................*...............
        // uzp1 v13.4S, v10.4S, v12.4S           // ........................................*...............
        // mul v13.4S, v13.4S, v29.4S            // ........................................*...............
        // smlsl v10.2D, v13.2S, v28.2S          // .........................................*..............
        // smlsl2 v12.2D, v13.4S, v28.4S         // .........................................*..............
        // uzp2 v10.4S, v10.4S, v12.4S           // .........................................*..............
        // smull v12.2D, v8.2S, v15.2S           // .........................................*..............
        // smull2 v8.2D, v8.4S, v15.4S           // ..........................................*.............
        // uzp1 v13.4S, v12.4S, v8.4S            // ..........................................*.............
        // mul v13.4S, v13.4S, v29.4S            // ..........................................*.............
        // smlsl v12.2D, v13.2S, v28.2S          // ..........................................*.............
        // smlsl2 v8.2D, v13.4S, v28.4S          // ...........................................*............
        // uzp2 v8.4S, v12.4S, v8.4S             // ...........................................*............
        // add v12.4S, v3.4S, v2.4S              // ...........................................*............
        // sub v2.4S, v3.4S, v2.4S               // ...........................................*............
        // add v3.4S, v11.4S, v0.4S              // ............................................*...........
        // sub v0.4S, v11.4S, v0.4S              // ............................................*...........
        // add v11.4S, v9.4S, v1.4S              // ............................................*...........
        // sub v1.4S, v9.4S, v1.4S               // ............................................*...........
        // add v9.4S, v10.4S, v8.4S              // .............................................*..........
        // sub v8.4S, v10.4S, v8.4S              // .............................................*..........
        // add v10.4S, v12.4S, v3.4S             // .............................................*..........
        // sub v3.4S, v12.4S, v3.4S              // .............................................*..........
        // mul v12.4S, v0.4S, v7.S[0]            // ..............................................*.........
        // sqrdmulh v0.4S, v0.4S, v7.S[1]        // ..............................................*.........
        // mls v12.4S, v0.4S, v28.4S             // ..............................................*.........
        // add v0.4S, v2.4S, v12.4S              // ..............................................*.........
        // sub v2.4S, v2.4S, v12.4S              // ...............................................*........
        // add v12.4S, v11.4S, v9.4S             // ...............................................*........
        // sub v9.4S, v11.4S, v9.4S              // ...............................................*........
        // mul v11.4S, v8.4S, v7.S[0]            // ...............................................*........
        // sqrdmulh v7.4S, v8.4S, v7.S[1]        // ................................................*.......
        // mls v11.4S, v7.4S, v28.4S             // ................................................*.......
        // add v7.4S, v1.4S, v11.4S              // ................................................*.......
        // sub v1.4S, v1.4S, v11.4S              // ................................................*.......
        // add v8.4S, v10.4S, v12.4S             // .................................................*......
        // sub v10.4S, v10.4S, v12.4S            // .................................................*......
        // mul v11.4S, v7.4S, v4.S[0]            // .................................................*......
        // sqrdmulh v4.4S, v7.4S, v4.S[1]        // .................................................*......
        // mls v11.4S, v4.4S, v28.4S             // ..................................................*.....
        // add v4.4S, v0.4S, v11.4S              // ..................................................*.....
        // sub v0.4S, v0.4S, v11.4S              // ..................................................*.....
        // mul v7.4S, v9.4S, v5.S[0]             // ..................................................*.....
        // sqrdmulh v5.4S, v9.4S, v5.S[1]        // ...................................................*....
        // mls v7.4S, v5.4S, v28.4S              // ...................................................*....
        // add v5.4S, v3.4S, v7.4S               // ...................................................*....
        // sub v3.4S, v3.4S, v7.4S               // ...................................................*....
        // mul v7.4S, v1.4S, v6.S[0]             // ....................................................*...
        // sqrdmulh v1.4S, v1.4S, v6.S[1]        // ....................................................*...
        // mls v7.4S, v1.4S, v28.4S              // ....................................................*...
        // add v1.4S, v2.4S, v7.4S               // ....................................................*...
        // sub v2.4S, v2.4S, v7.4S               // .....................................................*..
        // str q8, [x5]                          // .....................................................*..
        // str q4, [x5, #16]                     // .....................................................*..
        // str q5, [x5, #32]                     // .....................................................*..
        // str q1, [x5, #48]                     // ......................................................*.
        // str q10, [x5, #64]                    // ......................................................*.
        // str q0, [x5, #80]                     // ......................................................*.
        // str q3, [x5, #96]                     // ......................................................*.
        // str q2, [x5, #112]                    // .......................................................*

        slothy_zone11_end:
    add x5, x5, #128
    add x8, x8, #128
    subs x9, x9, #128
    b.ne .Lwntt_spectral_11111111
    ret
.Lwntt_pack:
.Lwntt_pack_loop:

    // Reconstruct signed CRT representatives with a shared rounded quotient.
        slothy_zone12_begin:
                                            // Instructions:    42
                                            // Expected cycles: 10
                                            // Expected IPC:    4.20
                                            //
                                            // ----- cycle (expected) ------>
                                            // 0                        25
                                            // |------------------------|----
        ldr q0, [x8]                        // *............................. // @slothy:reads=["ntt_x8_0"]
        ldr q1, [x6]                        // *............................. // @slothy:reads=["ntt_x6_0"]
        ldr q2, [x5]                        // *............................. // @slothy:reads=["ntt_x5_0"]
        add v3.4S, v0.4S, v1.4S             // *.............................
        add v2.4S, v3.4S, v2.4S             // .*............................
        add v3.4S, v2.4S, v27.4S            // .*............................
        sshr v3.4S, v3.4S, #25              // .*............................
        ldr q4, [x7]                        // .*............................ // @slothy:reads=["ntt_x7_0"]
        ldr q5, [x7, #16]                   // ..*........................... // @slothy:reads=["ntt_x7_16"]
        mls v2.4S, v3.4S, v28.4S            // ..*...........................
        smull v3.2D, v2.2S, v4.S[0]         // ..*...........................
        smlal v3.2D, v0.2S, v4.S[1]         // ..*...........................
        smlal v3.2D, v1.2S, v4.S[2]         // ...*..........................
        smull v6.2D, v2.2S, v5.S[0]         // ...*..........................
        smlal v6.2D, v0.2S, v5.S[1]         // ...*..........................
        smlal v6.2D, v1.2S, v5.S[2]         // ...*..........................
        smull2 v7.2D, v2.4S, v4.S[0]        // ....*.........................
        smlal2 v7.2D, v0.4S, v4.S[1]        // ....*.........................
        smlal2 v7.2D, v1.4S, v4.S[2]        // ....*.........................
        smull2 v2.2D, v2.4S, v5.S[0]        // ....*.........................
        smlal2 v2.2D, v0.4S, v5.S[1]        // .....*........................
        smlal2 v2.2D, v1.4S, v5.S[2]        // .....*........................
        uzp1 v0.2D, v3.2D, v7.2D            // .....*........................
        uzp2 v1.2D, v3.2D, v7.2D            // .....*........................
        uzp1 v3.2D, v6.2D, v2.2D            // ......*.......................
        uzp2 v2.2D, v6.2D, v2.2D            // ......*.......................
        add v1.2D, v3.2D, v1.2D             // ......*.......................
        sshr v3.2D, v0.2D, #32              // ......*.......................
        add v1.2D, v1.2D, v3.2D             // .......*......................
        sshr v3.2D, v1.2D, #32              // .......*......................
        add v2.2D, v2.2D, v3.2D             // .......*......................
        sli v0.2D, v1.2D, #32               // .......*......................
        umov x16, v0.d[0]                   // ........*.....................
        umov x17, v2.d[0]                   // ........*.....................
        adds x16, x16, x11                  // ........*.....................
        adc x11, x17, xzr                   // ........*.....................
        str x16, [x0, #0]                   // .........*.................... // @slothy:writes=["ntt_x0_0"]
        umov x16, v0.d[1]                   // .........*....................
        umov x17, v2.d[1]                   // .........*....................
        adds x16, x16, x11                  // .........*....................
        adc x11, x17, xzr                   // ..........*...................
        str x16, [x0, #8]                   // ..........*................... // @slothy:writes=["ntt_x0_8"]

                                             // ------ cycle (expected) ------>
                                             // 0                        25
                                             // |------------------------|-----
        // ldr q0, [x8]                      // *..............................
        // ldr q1, [x6]                      // *..............................
        // ldr q2, [x5]                      // *..............................
        // add v3.4S, v0.4S, v1.4S           // *..............................
        // add v2.4S, v3.4S, v2.4S           // .*.............................
        // add v3.4S, v2.4S, v27.4S          // .*.............................
        // sshr v3.4S, v3.4S, #25            // .*.............................
        // ldr q4, [x7]                      // .*.............................
        // ldr q5, [x7, #16]                 // ..*............................
        // mls v2.4S, v3.4S, v28.4S          // ..*............................
        // smull v3.2D, v2.2S, v4.S[0]       // ..*............................
        // smlal v3.2D, v0.2S, v4.S[1]       // ..*............................
        // smlal v3.2D, v1.2S, v4.S[2]       // ...*...........................
        // smull v6.2D, v2.2S, v5.S[0]       // ...*...........................
        // smlal v6.2D, v0.2S, v5.S[1]       // ...*...........................
        // smlal v6.2D, v1.2S, v5.S[2]       // ...*...........................
        // smull2 v7.2D, v2.4S, v4.S[0]      // ....*..........................
        // smlal2 v7.2D, v0.4S, v4.S[1]      // ....*..........................
        // smlal2 v7.2D, v1.4S, v4.S[2]      // ....*..........................
        // smull2 v2.2D, v2.4S, v5.S[0]      // ....*..........................
        // smlal2 v2.2D, v0.4S, v5.S[1]      // .....*.........................
        // smlal2 v2.2D, v1.4S, v5.S[2]      // .....*.........................
        // uzp1 v0.2D, v3.2D, v7.2D          // .....*.........................
        // uzp2 v1.2D, v3.2D, v7.2D          // .....*.........................
        // uzp1 v3.2D, v6.2D, v2.2D          // ......*........................
        // uzp2 v2.2D, v6.2D, v2.2D          // ......*........................
        // add v1.2D, v3.2D, v1.2D           // ......*........................
        // sshr v3.2D, v0.2D, #32            // ......*........................
        // add v1.2D, v1.2D, v3.2D           // .......*.......................
        // sshr v3.2D, v1.2D, #32            // .......*.......................
        // add v2.2D, v2.2D, v3.2D           // .......*.......................
        // sli v0.2D, v1.2D, #32             // .......*.......................
        // umov x16, v0.d[0]                 // ........*......................
        // umov x17, v2.d[0]                 // ........*......................
        // adds x16, x16, x11                // ........*......................
        // adc x11, x17, xzr                 // ........*......................
        // str x16, [x0, #0]                 // .........*.....................
        // umov x16, v0.d[1]                 // .........*.....................
        // umov x17, v2.d[1]                 // .........*.....................
        // adds x16, x16, x11                // .........*.....................
        // adc x11, x17, xzr                 // ..........*....................
        // str x16, [x0, #8]                 // ..........*....................

        slothy_zone12_end:
    add x5, x5, #16
    add x6, x6, #16
    add x8, x8, #16
    add x0, x0, #16
    subs x9, x9, #16
    b.ne .Lwntt_pack_loop
    ret
.Lwntt_restore:
    add sp, sp, #8, lsl #12
    ldp d14, d15, [sp, #48]
    ldp d12, d13, [sp, #32]
    ldp d10, d11, [sp, #16]
    ldp d8, d9, [sp], #64
    ldr x30, [sp], #16
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #80
    ret
.size mul32768, .-mul32768

.section .rodata
.p2align 4
.Lwntt_constants0:
    .word 33538049, 33538049, 33538049, 33538049
    .word 234897409, 234897409, 234897409, 234897409
    .word -13974187, -13974187, -13974187, -13974187
    .word -894784848, -894784848, -894784848, -894784848
    .word 64, 64, 64, 64
    .word 33554431, 33554431, 33554431, 33554431
    .word 16383, 16383, 16383, 16383
.Lwntt_f0_512:
    .word 1, 64
    .word 16712099, 1070096812
    .word 12475334, 798811397
    .word 3561958, 228076671
    .word 4804125, 307614193
    .word 8802883, 563659720
    .word 242917, 15554282
    .word 6273529, 401701988
    .word 6139687, 393131915
    .word 12025335, 769997392
    .word 13679621, 875923415
    .word -16074529, -1029272400
    .word 15240698, 975881147
    .word 11435582, 732234763
    .word -2692051, -172375427
    .word -5765705, -369185375
    .word -4476561, -286639856
    .word -8392121, -537358110
    .word -7054995, -451740243
    .word 7750122, 496250103
    .word 13464684, 862160727
    .word -5297196, -339186152
    .word 4932339, 315823897
    .word -12086541, -773916490
    .word 16083485, 1029845864
    .word 11543308, 739132595
    .word 2414503, 154603677
    .word 8903300, 570089547
    .word 2192338, 140378172
    .word -4856490, -310967190
    .word 3983588, 255074172
    .word 16548644, 1059630582
    .word 10424339, 667483596
    .word -5239763, -335508645
    .word 5489875, 351523632
    .word 10430294, 667864902
    .word 7918399, 507025092
    .word 9325310, 597111380
    .word -7694833, -492709878
    .word 8526977, 545993110
    .word 10522988, 673800216
    .word -3260205, -208755045
    .word 6005586, 384545259
    .word 15885663, 1017179071
    .word 3875105, 248127869
    .word 4227620, 270699850
    .word 9657314, 618370016
    .word 8271101, 529609046
    .word -12659089, -810577462
    .word 9681031, 619888646
    .word 16460002, 1053954723
    .word -7830889, -501421716
    .word 6293486, 402979859
    .word -6397875, -409664019
    .word -4209803, -269559005
    .word -988453, -63291894
    .word 8104054, 518912816
    .word -11461982, -733925188
    .word -3686954, -236080323
    .word 589285, 37732663
    .word 9474757, 606680661
    .word -13144610, -841665985
    .word -3914684, -250662162
    .word -14991563, -959928719
    .word 9793727, 627104713
    .word 6951213, 445094950
    .word -2604505, -166769746
    .word 7803773, 499685444
    .word -5451882, -349090892
    .word -9996655, -640098449
    .word 7737795, 495460789
    .word -5882731, -376678698
    .word 16753300, 1072734964
    .word -2017786, -129201387
    .word -4340882, -277952159
    .word -1466741, -93917279
    .word 1991810, 127538111
    .word 7363514, 471495104
    .word -13179805, -843919565
    .word 4064373, 260246938
    .word -4234185, -271120215
    .word 11909079, 762553374
    .word -8923153, -571360760
    .word 4424972, 283336547
    .word 10542453, 675046584
    .word 12209579, 781794768
    .word -10630913, -680710790
    .word -7287199, -466608558
    .word 12087618, 773985452
    .word 6452874, 413185675
    .word 9171810, 587282582
    .word 10476677, 670834864
    .word 279779, 17914603
    .word -12755214, -816732467
    .word -1826293, -116939848
    .word 11459296, 733753200
    .word -11101398, -710836539
    .word -4825458, -308980172
    .word 14988069, 959704993
    .word -12124324, -776335783
    .word 3695491, 236626957
    .word -260568, -16684498
    .word 9146026, 585631599
    .word 2569613, 164535567
    .word -304118, -19473060
    .word 6435925, 412100409
    .word -15370336, -984182032
    .word -10098393, -646612862
    .word -2858163, -183011788
    .word -7486867, -479393553
    .word 8889741, 569221347
    .word -14098959, -902774157
    .word 8008960, 512823827
    .word 2185626, 139948394
    .word 8308927, 532031093
    .word 14050133, 899647766
    .word -12222564, -782626214
    .word -4797572, -307194596
    .word 3851879, 246640679
    .word -15142677, -969604739
    .word -7244859, -463897475
    .word 16601476, 1063013482
    .word -12177316, -779728928
    .word 1867177, 119557702
    .word 8861992, 567444544
    .word 6007462, 384665381
    .word 9707572, 621588099
    .word -1956513, -125277999
    .word 12389077, 793288252
    .word 460633, 29494913
    .word -11778548, -754195309
    .word 7058566, 451968898
    .word 6966236, 446056892
    .word -2576042, -164947224
    .word 14128643, 904674861
    .word 12654997, 810315446
    .word -11508228, -736886378
    .word 12921897, 827405390
    .word -12187981, -780411821
    .word -11476272, -734840195
    .word 4865265, 311529065
    .word 16334909, 1045944860
    .word -13684730, -876250551
    .word -11704557, -749457572
    .word 4109045, 263107343
    .word 1681603, 107675165
    .word 8269294, 529493342
    .word 6360167, 407249528
    .word 4321421, 276706046
    .word -14230745, -911212581
    .word -2530073, -162003771
    .word -3480869, -222884440
    .word -9354257, -598964893
    .word -4616144, -295577532
    .word 5691357, 364424779
    .word 10979461, 703028759
    .word -12995016, -832087292
    .word -963485, -61693162
    .word -4613772, -295425650
    .word 4816267, 308391661
    .word -11625558, -744399166
    .word -15618988, -1000103534
    .word -8515645, -545267508
    .word 15158226, 970600361
    .word 10868558, 695927500
    .word 11829523, 757459303
    .word -7794690, -499103848
    .word 8237325, 527446326
    .word -1612194, -103230819
    .word 14847483, 950703094
    .word 8748357, 560168351
    .word -14875827, -952517996
    .word -5078337, -325172334
    .word 5659538, 362387368
    .word -5531725, -354203340
    .word -9299598, -595465009
    .word -13837516, -886033631
    .word -639805, -40967522
    .word 15667338, 1003199446
    .word 6287738, 402611808
    .word -14570591, -932973350
    .word -8080873, -517428507
    .word 16624902, 1064513478
    .word -4192119, -268426676
    .word -1517525, -97169043
    .word 8624188, 552217653
    .word -6252732, -400370329
    .word 581429, 37229633
    .word -12851201, -822878636
    .word 12348713, 790703694
    .word -15923866, -1019625258
    .word 7645611, 489558131
    .word 9801917, 627629129
    .word 10264054, 657220345
    .word 13483701, 863378410
    .word 2137163, 136845247
    .word 200391, 12831289
    .word 12347814, 790646130
    .word -15054915, -963985227
    .word -5971289, -382349179
    .word -6283670, -402351329
    .word -15774049, -1010032286
    .word 14671448, 939431351
    .word -15016926, -961552744
    .word -5309948, -340002679
    .word -6990763, -447627387
    .word 6958747, 445577362
    .word 4513415, 288999665
    .word -10181218, -651916251
    .word -99510, -6371751
    .word -3273776, -209624013
    .word -9602605, -614866930
    .word 13199301, 845167918
    .word -7128304, -456434311
    .word 5414501, 346697339
    .word 8262659, 529068494
    .word -1626704, -104159912
    .word 2385263, 152731403
    .word -3497530, -223951265
    .word -16752898, -1072709224
    .word 12671784, 811390339
    .word -11282200, -722413519
    .word -8762250, -561057937
    .word -15940402, -1020684078
    .word 9900307, 633929165
    .word 10218292, 654290146
    .word 2540610, 162678468
    .word -9427267, -603639816
    .word -7203465, -461246964
    .word 7890759, 505255268
    .word 6457827, 413502821
    .word 12293225, 787150727
    .word -9818328, -628679946
    .word 1643979, 105266052
    .word 3599170, 230459402
    .word -610494, -39090702
    .word 7257433, 464702604
    .word 5454365, 349249882
    .word -13966190, -894272790
    .word 12897300, 825830413
    .word -3820491, -244630865
    .word 5881680, 376611401
    .word -7231673, -463053158
    .word 3818911, 244529696
    .word -16553537, -1059943887
    .word 16576765, 1061431205
    .word 2679681, 171583360
    .word 5635111, 360823276
    .word -6841570, -438074370
    .word 15968047, 1022454223
    .word 9451573, 605196160
    .word -1367729, -87577416
    .word 76436, 4894294
    .word 8788852, 562761297
    .word 10820456, 692847468
    .word -60094, -3847895
.Lwntt_f0_256:
    .word 1, 64
    .word 12475334, 798811397
    .word 4804125, 307614193
    .word 242917, 15554282
    .word 6139687, 393131915
    .word 13679621, 875923415
    .word 15240698, 975881147
    .word -2692051, -172375427
    .word -4476561, -286639856
    .word -7054995, -451740243
    .word 13464684, 862160727
    .word 4932339, 315823897
    .word 16083485, 1029845864
    .word 2414503, 154603677
    .word 2192338, 140378172
    .word 3983588, 255074172
    .word 10424339, 667483596
    .word 5489875, 351523632
    .word 7918399, 507025092
    .word -7694833, -492709878
    .word 10522988, 673800216
    .word 6005586, 384545259
    .word 3875105, 248127869
    .word 9657314, 618370016
    .word -12659089, -810577462
    .word 16460002, 1053954723
    .word 6293486, 402979859
    .word -4209803, -269559005
    .word 8104054, 518912816
    .word -3686954, -236080323
    .word 9474757, 606680661
    .word -3914684, -250662162
    .word 9793727, 627104713
    .word -2604505, -166769746
    .word -5451882, -349090892
    .word 7737795, 495460789
    .word 16753300, 1072734964
    .word -4340882, -277952159
    .word 1991810, 127538111
    .word -13179805, -843919565
    .word -4234185, -271120215
    .word -8923153, -571360760
    .word 10542453, 675046584
    .word -10630913, -680710790
    .word 12087618, 773985452
    .word 9171810, 587282582
    .word 279779, 17914603
    .word -1826293, -116939848
    .word -11101398, -710836539
    .word 14988069, 959704993
    .word 3695491, 236626957
    .word 9146026, 585631599
    .word -304118, -19473060
    .word -15370336, -984182032
    .word -2858163, -183011788
    .word 8889741, 569221347
    .word 8008960, 512823827
    .word 8308927, 532031093
    .word -12222564, -782626214
    .word 3851879, 246640679
    .word -7244859, -463897475
    .word -12177316, -779728928
    .word 8861992, 567444544
    .word 9707572, 621588099
    .word 12389077, 793288252
    .word -11778548, -754195309
    .word 6966236, 446056892
    .word 14128643, 904674861
    .word -11508228, -736886378
    .word -12187981, -780411821
    .word 4865265, 311529065
    .word -13684730, -876250551
    .word 4109045, 263107343
    .word 8269294, 529493342
    .word 4321421, 276706046
    .word -2530073, -162003771
    .word -9354257, -598964893
    .word 5691357, 364424779
    .word -12995016, -832087292
    .word -4613772, -295425650
    .word -11625558, -744399166
    .word -8515645, -545267508
    .word 10868558, 695927500
    .word -7794690, -499103848
    .word -1612194, -103230819
    .word 8748357, 560168351
    .word -5078337, -325172334
    .word -5531725, -354203340
    .word -13837516, -886033631
    .word 15667338, 1003199446
    .word -14570591, -932973350
    .word 16624902, 1064513478
    .word -1517525, -97169043
    .word -6252732, -400370329
    .word -12851201, -822878636
    .word -15923866, -1019625258
    .word 9801917, 627629129
    .word 13483701, 863378410
    .word 200391, 12831289
    .word -15054915, -963985227
    .word -6283670, -402351329
    .word 14671448, 939431351
    .word -5309948, -340002679
    .word 6958747, 445577362
    .word -10181218, -651916251
    .word -3273776, -209624013
    .word 13199301, 845167918
    .word 5414501, 346697339
    .word -1626704, -104159912
    .word -3497530, -223951265
    .word 12671784, 811390339
    .word -8762250, -561057937
    .word 9900307, 633929165
    .word 2540610, 162678468
    .word -7203465, -461246964
    .word 6457827, 413502821
    .word -9818328, -628679946
    .word 3599170, 230459402
    .word 7257433, 464702604
    .word -13966190, -894272790
    .word -3820491, -244630865
    .word -7231673, -463053158
    .word -16553537, -1059943887
    .word 2679681, 171583360
    .word -6841570, -438074370
    .word 9451573, 605196160
    .word 76436, 4894294
    .word 10820456, 692847468
.Lwntt_f0_128:
    .word 1, 64
    .word 4804125, 307614193
    .word 6139687, 393131915
    .word 15240698, 975881147
    .word -4476561, -286639856
    .word 13464684, 862160727
    .word 16083485, 1029845864
    .word 2192338, 140378172
    .word 10424339, 667483596
    .word 7918399, 507025092
    .word 10522988, 673800216
    .word 3875105, 248127869
    .word -12659089, -810577462
    .word 6293486, 402979859
    .word 8104054, 518912816
    .word 9474757, 606680661
    .word 9793727, 627104713
    .word -5451882, -349090892
    .word 16753300, 1072734964
    .word 1991810, 127538111
    .word -4234185, -271120215
    .word 10542453, 675046584
    .word 12087618, 773985452
    .word 279779, 17914603
    .word -11101398, -710836539
    .word 3695491, 236626957
    .word -304118, -19473060
    .word -2858163, -183011788
    .word 8008960, 512823827
    .word -12222564, -782626214
    .word -7244859, -463897475
    .word 8861992, 567444544
    .word 12389077, 793288252
    .word 6966236, 446056892
    .word -11508228, -736886378
    .word 4865265, 311529065
    .word 4109045, 263107343
    .word 4321421, 276706046
    .word -9354257, -598964893
    .word -12995016, -832087292
    .word -11625558, -744399166
    .word 10868558, 695927500
    .word -1612194, -103230819
    .word -5078337, -325172334
    .word -13837516, -886033631
    .word -14570591, -932973350
    .word -1517525, -97169043
    .word -12851201, -822878636
    .word 9801917, 627629129
    .word 200391, 12831289
    .word -6283670, -402351329
    .word -5309948, -340002679
    .word -10181218, -651916251
    .word 13199301, 845167918
    .word -1626704, -104159912
    .word 12671784, 811390339
    .word 9900307, 633929165
    .word -7203465, -461246964
    .word -9818328, -628679946
    .word 7257433, 464702604
    .word -3820491, -244630865
    .word -16553537, -1059943887
    .word -6841570, -438074370
    .word 76436, 4894294
.Lwntt_f0_64:
    .word 1, 64
    .word 6139687, 393131915
    .word -4476561, -286639856
    .word 16083485, 1029845864
    .word 10424339, 667483596
    .word 10522988, 673800216
    .word -12659089, -810577462
    .word 8104054, 518912816
    .word 9793727, 627104713
    .word 16753300, 1072734964
    .word -4234185, -271120215
    .word 12087618, 773985452
    .word -11101398, -710836539
    .word -304118, -19473060
    .word 8008960, 512823827
    .word -7244859, -463897475
    .word 12389077, 793288252
    .word -11508228, -736886378
    .word 4109045, 263107343
    .word -9354257, -598964893
    .word -11625558, -744399166
    .word -1612194, -103230819
    .word -13837516, -886033631
    .word -1517525, -97169043
    .word 9801917, 627629129
    .word -6283670, -402351329
    .word -10181218, -651916251
    .word -1626704, -104159912
    .word 9900307, 633929165
    .word -9818328, -628679946
    .word -3820491, -244630865
    .word -6841570, -438074370
.Lwntt_f0_32:
    .word 1, 64
    .word -4476561, -286639856
    .word 10424339, 667483596
    .word -12659089, -810577462
    .word 9793727, 627104713
    .word -4234185, -271120215
    .word -11101398, -710836539
    .word 8008960, 512823827
    .word 12389077, 793288252
    .word 4109045, 263107343
    .word -11625558, -744399166
    .word -13837516, -886033631
    .word 9801917, 627629129
    .word -10181218, -651916251
    .word 9900307, 633929165
    .word -3820491, -244630865
.Lwntt_f0_16:
    .word 1, 64
    .word 10424339, 667483596
    .word 9793727, 627104713
    .word -11101398, -710836539
    .word 12389077, 793288252
    .word -11625558, -744399166
    .word 9801917, 627629129
    .word 9900307, 633929165
.Lwntt_f0_pair2048:
    .word 1, 15173085, 909892, -2137932
    .word 64, 971551802, 58261534, -136894487
    .word 12389077, -11486112, 13633951, 5409476
    .word 793288252, -735470262, 872999107, 346375582
    .word 1, 909892, 16712099, -13309390
    .word 64, 58261534, 1070096812, -852217056
    .word 16712099, -13305246, -13309390, -6731755
    .word 1070096812, -851951711, -852217056, -431042777
    .word 460633, -5134648, 1283283, 9239880
    .word 29494913, -328777998, 82170232, 591641190
    .word 12475334, -14384514, 3561958, 14185372
    .word 798811397, -921058604, 228076671, 908307290
    .word 12475334, -15517443, -14384514, -13997646
    .word 798811397, -993601479, -921058604, -896286957
    .word -11778548, 8307689, 11113330, -7566473
    .word -754195309, 531951822, 711600560, -484490825
    .word 4804125, -13788013, 8802883, 15342309
    .word 307614193, -882863892, 563659720, 982387428
    .word 3561958, -3702090, 14185372, -7508818
    .word 228076671, -237049500, 908307290, -480799103
    .word 7058566, -16090245, -3648628, 12864479
    .word 451968898, -1030278715, -233626260, 823728843
    .word 242917, 12492054, 6273529, -9167030
    .word 15554282, 799882000, 401701988, -586976512
    .word 4804125, -9775621, -13788013, 784554
    .word 307614193, -625945363, -882863892, 50235984
    .word 6966236, 4354533, -1164243, 3169625
    .word 446056892, 278826249, -74547950, 202955093
    .word 6139687, -14276175, 12025335, 1165619
    .word 393131915, -914121521, 769997392, 74636057
    .word 8802883, 2035203, 15342309, 11552541
    .word 563659720, 130316619, 982387428, 739723795
    .word -2576042, 12520892, -12838952, -14553342
    .word -164947224, 801728533, -822094317, -931868874
    .word 13679621, 1585562, -16074529, -8019772
    .word 875923415, 101525538, -1029272400, -513516133
    .word 242917, 2241894, 12492054, -3338879
    .word 15554282, 143551305, 799882000, -213792641
    .word 14128643, -7420198, 2598268, -616377
    .word 904674861, -475124652, 166370383, -39467398
    .word 15240698, 9607998, 11435582, -1587057
    .word 975881147, 615212250, 732234763, -101621265
    .word 6273529, -8660452, -9167030, -9536193
    .word 401701988, -554539683, -586976512, -610614485
    .word 12654997, -13245906, -4908944, -9999365
    .word 810315446, -848152095, -314325886, -640271974
    .word -2692051, 9278272, -5765705, -13077084
    .word -172375427, 594099478, -369185375, -837342210
    .word 6139687, -8759974, -14276175, -11075517
    .word 393131915, -560912202, -914121521, -709179346
    .word -11508228, -6133664, 5067404, -5684345
    .word -736886378, -392746255, 324472280, -363975792
    .word -4476561, 9009638, -8392121, -14302661
    .word -286639856, 576898504, -537358110, -915817453
    .word 12025335, -11350644, 1165619, 14328857
    .word 769997392, -726796075, 74636057, 917494816
    .word 12921897, -2738107, -3746953, -7684479
    .word 827405390, -175324450, -239922134, -492046899
    .word -7054995, -317793, 7750122, -3252014
    .word -451740243, -20348687, 496250103, -208230565
    .word 13679621, -2967012, 1585562, -15228449
    .word 875923415, -189981527, 101525538, -975096828
    .word -12187981, 27301, 11950386, -10732817
    .word -780411821, 1748118, 765198313, -687235832
    .word 13464684, -7507523, -5297196, 10911154
    .word 862160727, -480716182, -339186152, 698654975
    .word -16074529, 1026842, -8019772, 12352022
    .word -1029272400, 65749991, -513516133, 790915574
    .word -11476272, 5396203, 4087673, -8433524
    .word -734840195, 345525695, 261738866, -540009196
    .word 4932339, 1770453, -12086541, 14684018
    .word 315823897, 113364342, -773916490, 940236224
    .word 15240698, 3325136, 9607998, 13706973
    .word 975881147, 212912659, 615212250, 877674798
    .word 4865265, 10205939, 10923625, -14600973
    .word 311529065, 653499168, 699453509, -934918747
    .word 16083485, 7266617, 11543308, -14278692
    .word 1029845864, 465290667, 739132595, -914282688
    .word 11435582, 3719188, -1587057, 3187498
    .word 732234763, 238144306, -101621265, 204099524
    .word 16334909, -15326742, 12920596, 10989169
    .word 1045944860, -981390653, 827322085, 703650374
    .word 2414503, -6474118, 8903300, -7216252
    .word 154603677, -414545955, 570089547, -462065732
    .word -2692051, 9066843, 9278272, -9072309
    .word -172375427, 580561412, 594099478, -580911407
    .word -13684730, -9893014, 11565021, 4519063
    .word -876250551, -633462185, 740522905, 289361313
    .word 2192338, 14729074, -4856490, -8676987
    .word 140378172, 943121216, -310967190, -555598440
    .word -5765705, -766111, -13077084, 10078453
    .word -369185375, -49055055, -837342210, 645336078
    .word -11704557, -6150351, -9470090, 3684048
    .word -749457572, -393814745, -606381827, 235894248
    .word 3983588, 10206821, 16548644, 1541065
    .word 255074172, 653555643, 1059630582, 98676339
    .word -4476561, -4980994, 9009638, -2341033
    .word -286639856, -318939339, 576898504, -149899301
    .word 4109045, -8656685, -991331, -2854027
    .word 263107343, -554298477, -63476176, -182746954
    .word 10424339, -7128498, -5239763, 16458048
    .word 667483596, -456446733, -335508645, 1053829606
    .word -8392121, 14907701, -14302661, 1036340
    .word -537358110, 954558929, -915817453, 66358159
    .word 1681603, -5201014, 4245398, -8164392
    .word 107675165, -333027497, 271838197, -522776334
    .word 5489875, 2787391, 10430294, 11652473
    .word 351523632, 178480167, 667864902, 746122567
    .word -7054995, 1689596, -317793, -744479
    .word -451740243, 108186966, -20348687, -47669931
    .word 8269294, -3574115, 3777245, -8186246
    .word 529493342, -228855099, 241861769, -524175674
    .word 7918399, 9450385, 9325310, -816333
    .word 507025092, 605120091, 597111380, -52270833
    .word 7750122, 6027434, -3252014, 4514403
    .word 496250103, 385944214, -208230565, 289062927
    .word 6360167, -290826, 7640916, -5044182
    .word 407249528, -18621956, 489257505, -322985346
    .word -7694833, 3197302, 8526977, 2976922
    .word -492709878, 204727286, 545993110, 190616077
    .word 13464684, 13085152, -7507523, 652486
    .word 862160727, 837858814, -480716182, 41779503
    .word 4321421, -12380743, -8006277, -10193097
    .word 276706046, -792754616, -512652031, -652676878
    .word 10522988, 4988286, -3260205, 5986190
    .word 673800216, 319406255, -208755045, 383303308
    .word -5297196, 1248114, 10911154, -16471550
    .word -339186152, 79918316, 698654975, -1054694156
    .word -14230745, -5345064, -3995522, -11411500
    .word -911212581, -342251201, -255838321, -730692762
    .word 6005586, 13257044, 15885663, 9320376
    .word 384545259, 848865276, 1017179071, 596795450
    .word 4932339, -15925725, 1770453, -5554417
    .word 315823897, -1019744292, 113364342, -355656338
    .word -2530073, 13260204, -7960707, 6872169
    .word -162003771, 849067614, -509734126, 440033663
    .word 3875105, 4871192, 4227620, -2451064
    .word 248127869, 311908578, 270699850, -156944724
    .word -12086541, -3913056, 14684018, 8007986
    .word -773916490, -250557919, 940236224, 512761461
    .word -3480869, -2873959, -15660784, 2916151
    .word -222884440, -184023226, -1002779785, 186724833
    .word 9657314, 9759892, 8271101, 4587688
    .word 618370016, 624938215, 529609046, 293755459
    .word 16083485, -7052130, 7266617, -9445035
    .word 1029845864, -451556793, 465290667, -604777524
    .word -9354257, -13818992, -10458926, -6780225
    .word -598964893, -884847516, -669698245, -434146373
    .word -12659089, 4354319, 9681031, -8835100
    .word -810577462, 278812547, 619888646, -565722615
    .word 11543308, -4420215, -14278692, -1892651
    .word 739132595, -283031951, -914282688, -121188835
    .word -4616144, -15448248, 12146165, -4938679
    .word -295577532, -989170836, 777734290, -316229856
    .word 16460002, 5902246, -7830889, -4129791
    .word 1053954723, 377928268, -501421716, -264435735
    .word 2414503, 3736360, -6474118, -877912
    .word 154603677, 239243851, -414545955, -56213814
    .word 5691357, -1941305, 10671501, 4075672
    .word 364424779, -124304212, 683309691, 260970427
    .word 6293486, 5463105, -6397875, -8424325
    .word 402979859, 349809515, -409664019, -539420173
    .word 8903300, 4145578, -7216252, 3886546
    .word 570089547, 265446597, -462065732, 248860450
    .word 10979461, -14882702, 10920386, 6556546
    .word 703028759, -952958211, 699246112, 419823924
    .word -4209803, 15119161, -988453, 4382957
    .word -269559005, 968098980, -63291894, 280646274
    .word 2192338, -15387675, 14729074, 6934930
    .word 140378172, -985292270, 943121216, 444052329
    .word -12995016, 596912, 12843021, 10287998
    .word -832087292, 38221029, 822354860, 658753509
    .word 8104054, 4296832, -11461982, -6318659
    .word 518912816, 275131581, -733925188, -404591718
    .word -4856490, -12439594, -8676987, 2017064
    .word -310967190, -796522919, -555598440, 129155156
    .word -963485, -5470419, -16230809, -8018511
    .word -61693162, -350277840, -1039279206, -513435390
    .word -3686954, 14016404, 589285, 12917857
    .word -236080323, 897488056, 37732663, 827146704
    .word 3983588, 7741661, 10206821, 11903044
    .word 255074172, 495708334, 653555643, 762166945
    .word -4613772, -11217205, -9563196, -11867984
    .word -295425650, -718251807, -612343522, -759922009
    .word 9474757, 16562745, -13144610, -4137985
    .word 606680661, 1060533487, -841665985, -264960407
    .word 16548644, 8809629, 1541065, 16010774
    .word 1059630582, 564091675, 98676339, 1025190087
    .word 4816267, -2680708, 102530, 464136
    .word 308391661, -171649120, 6565125, 29719214
    .word -3914684, 2377966, -14991563, -7337769
    .word -250662162, 152264167, -959928719, -469846619
    .word 10424339, -14857967, -7128498, 8704287
    .word 667483596, -951374398, -456446733, 557346493
    .word -11625558, 2520304, -950989, 6808744
    .word -744399166, 161378249, -60893027, 435972480
    .word 9793727, 6537939, 6951213, 13052233
    .word 627104713, 418632494, 445094950, 835750969
    .word -5239763, -15626297, 16458048, 12015332
    .word -335508645, -1000571539, 1053829606, 769356888
    .word -15618988, 6208270, -11655791, 8075721
    .word -1000103534, 397523371, -746335023, 517098618
    .word -2604505, 13816929, 7803773, 15502383
    .word -166769746, 884715420, 499685444, 992637169
    .word 5489875, -11672778, 2787391, -3810460
    .word 351523632, -747422722, 178480167, -243988568
    .word -8515645, 15086477, 11738179, 8350882
    .word -545267508, 966006182, 751610431, 534717525
    .word -5451882, -10989154, -9996655, 11396079
    .word -349090892, -703649414, -640098449, 729705336
    .word 10430294, -10640798, 11652473, -11760202
    .word 667864902, -681343739, 746122567, -753020591
    .word 15158226, -13194745, -6389413, -9826765
    .word 970600361, -844876192, -409122186, -629220178
    .word 7737795, 15755717, -5882731, -10792701
    .word 495460789, 1008858465, -376678698, -691070280
    .word 7918399, 2043560, 9450385, 2382862
    .word 507025092, 130851729, 605120091, 152577664
    .word 10868558, 16080118, -16380698, -4377288
    .word 695927500, 1029630270, -1048876788, -280283281
    .word 16753300, 13150169, -2017786, 6077295
    .word 1072734964, 842021934, -129201387, 389136877
    .word 9325310, 12817201, -816333, 15797424
    .word 597111380, 820701573, -52270833, 1011529017
    .word 11829523, -14785852, -12490397, -8396026
    .word 757459303, -946756783, -799775900, -537608152
    .word -4340882, 8687937, -1466741, 3681885
    .word -277952159, 556299582, -93917279, 235755748
    .word -7694833, 11449494, 3197302, 12985974
    .word -492709878, 733125566, 204727286, 831508321
    .word -7794690, -12397727, -1313401, -2758236
    .word -499103848, -793842123, -84098725, -176613336
    .word 1991810, 2892658, 7363514, 5817611
    .word 127538111, 185220546, 471495104, 372508982
    .word 8526977, 10273569, 2976922, 12613121
    .word 545993110, 657829602, 190616077, 807634073
    .word 8237325, -11125793, -7071620, -11182000
    .word 527446326, -712398582, -452804763, -715997587
    .word -13179805, 1049870, 4064373, 428633
    .word -843919565, 67224502, 260246938, 27445913
    .word 10522988, -8322672, 4988286, -8897469
    .word 673800216, -532911203, 319406255, -569716181
    .word -1612194, -7956919, -1697837, -11229020
    .word -103230819, -509491576, -108714648, -719008337
    .word -4234185, -1217194, 11909079, -232187
    .word -271120215, -77938470, 762553374, -14867227
    .word -3260205, 13784762, 5986190, -15513463
    .word -208755045, 882655726, 383303308, -993346635
    .word 14847483, 3471765, 10331950, 15902119
    .word 950703094, 222301499, 661567811, 1018232770
    .word -8923153, -13399262, 4424972, 3840574
    .word -571360760, -857971674, 283336547, 245916805
    .word 6005586, -14736778, 13257044, 4500763
    .word 384545259, -943614513, 848865276, 288189541
    .word 8748357, -9004775, 5345588, 6174449
    .word 560168351, -576587119, 342284753, 395357770
    .word 10542453, 7946194, 12209579, -13399684
    .word 675046584, 508804841, 781794768, -857998695
    .word 15885663, 11236402, 9320376, 5741179
    .word 1017179071, 719481016, 596795450, 367614945
    .word -14875827, -10990678, -9551117, 11925995
    .word -952517996, -703746997, -611570088, 763636527
    .word -10630913, -5674914, -7287199, 8828939
    .word -680710790, -363371913, -466608558, 565328118
    .word 3875105, -131523, 4871192, -7966684
    .word 248127869, -8421584, 311908578, -510116841
    .word -5078337, -2463606, 29420, 728510
    .word -325172334, -157747805, 1883800, 46647416
    .word 12087618, -7333755, 6452874, 12805325
    .word 773985452, -469589598, 413185675, 819941137
    .word 4227620, -8741415, -2451064, 5971464
    .word 270699850, -559723846, -156944724, 382360384
    .word 5659538, -14117565, 2154240, 15770608
    .word 362387368, -903965522, 137938709, 1009811954
    .word 9171810, 16735752, 10476677, -9230582
    .word 587282582, 1071611344, 670834864, -591045827
    .word 9657314, -11382455, 9759892, 13090732
    .word 618370016, -728832974, 624938215, 838216108
    .word -5531725, -6052755, -16081976, -3250072
    .word -354203340, -387565549, -1029749241, -208106216
    .word 279779, 14881958, -12755214, 8217611
    .word 17914603, 952910572, -816732467, 526184014
    .word 8271101, 13604447, 4587688, -14553735
    .word 529609046, 871109929, 293755459, -931894039
    .word -9299598, 2958351, -13598765, 16095352
    .word -595465009, 189426952, -870746103, 1030605723
    .word -1826293, 13861496, 11459296, 10626324
    .word -116939848, 887569101, 733753200, 680416951
    .word -12659089, 3910785, 4354319, 4986320
    .word -810577462, 250412504, 278812547, 319280369
    .word -13837516, 5703203, 8019014, -9999645
    .word -886033631, 365183293, 513467597, -640289902
    .word -11101398, -16555098, -4825458, -11945701
    .word -710836539, -1060043840, -308980172, -764898327
    .word 9681031, -14591280, -8835100, -16250473
    .word 619888646, -934298092, -565722615, -1040538316
    .word -639805, 7400968, 3482, 10254795
    .word -40967522, 473893331, 222957, 656627479
    .word 14988069, 14289776, -12124324, 12734807
    .word 959704993, 914992410, -776335783, 815425781
    .word 16460002, 12588106, 5902246, 3064219
    .word 1053954723, 806032330, 377928268, 196205814
    .word 15667338, 1167654, 3013703, -12820903
    .word 1003199446, 74766361, 192971210, -820938616
    .word 3695491, 6442281, -260568, -8270275
    .word 236626957, 412507391, -16684498, -529556157
    .word -7830889, -10273169, -4129791, 15963189
    .word -501421716, -657803990, -264435735, 1022143159
    .word 6287738, 3125341, 7339533, -1939587
    .word 402611808, 200119533, 469959570, -124194206
    .word 9146026, -823325, 2569613, -1236190
    .word 585631599, -52718540, 164535567, -79154807
    .word 6293486, -14447528, 5463105, -15846789
    .word 402979859, -925093470, 349809515, -1014689920
    .word -14570591, -9018175, -6340374, -12066564
    .word -932973350, -577445138, -405982157, -772637337
    .word -304118, 7907043, 6435925, -14989692
    .word -19473060, 506297953, 412100409, -959808916
    .word -6397875, 12717586, -8424325, -3285758
    .word -409664019, 814323098, -539420173, -210391236
    .word -8080873, 13973944, -7523201, 2407413
    .word -517428507, 894769288, -481720065, 154149696
    .word -15370336, -12868761, -10098393, 5819023
    .word -984182032, -824003025, -646612862, 372599394
    .word -4209803, -2616129, 15119161, 1717756
    .word -269559005, -167514045, 968098980, 109990087
    .word 16624902, 15235059, -2138180, 10048507
    .word 1064513478, 975520075, -136910367, 643418598
    .word -2858163, -12252838, -7486867, 8124516
    .word -183011788, -784564697, -479393553, 520223024
    .word -988453, -1255195, 4382957, 12831706
    .word -63291894, -80371722, 280646274, 821630346
    .word -4192119, 13827011, 7385769, -8090509
    .word -268426676, 885360983, 472920120, -518045512
    .word 8889741, -2439848, -14098959, 8506415
    .word 569221347, -156226550, -902774157, 544676499
    .word 8104054, -210422, 4296832, 7427317
    .word 518912816, -13473586, 275131581, 475580491
    .word -1517525, 11726325, 11158079, -4987813
    .word -97169043, 750851404, 714465895, -319375968
    .word 8008960, 7193404, 2185626, 11458888
    .word 512823827, 460602746, 139948394, 733727075
    .word -11461982, 5294068, -6318659, -6319165
    .word -733925188, 338985862, -404591718, -404624118
    .word 8624188, -2355516, 14652921, -16142927
    .word 552217653, -150826665, 938245044, -1033652010
    .word 8308927, 12124206, 14050133, 3021718
    .word 532031093, 776328227, 899647766, 193484421
    .word -3686954, 5440380, 14016404, 9282658
    .word -236080323, 348354405, 897488056, 594380319
    .word -6252732, 3806156, 16731318, -15120686
    .word -400370329, 243712977, 1071327429, -968196627
    .word -12222564, 3845312, -4797572, 6537567
    .word -782626214, 246220185, -307194596, 418608674
    .word 589285, -6007224, 12917857, 5552065
    .word 37732663, -384650142, 827146704, 355505736
    .word 581429, -11536838, 8410742, -1416692
    .word 37229633, -738718312, 538550436, -90712579
    .word 3851879, 690470, -15142677, 1243443
    .word 246640679, 44211666, -969604739, 79619226
    .word 9474757, 10282208, 16562745, -8271406
    .word 606680661, 658382768, 1060533487, -529628576
    .word -12851201, -1803949, 3493803, -13107399
    .word -822878636, -115509134, 223712620, -839283317
    .word -7244859, -1562082, 16601476, 12930992
    .word -463897475, -100022084, 1063013482, 827987754
    .word -13144610, -13800356, -4137985, 13252342
    .word -841665985, -883654229, -264960407, 848564201
    .word 12348713, 13961786, 10916918, 7496647
    .word 790703694, 893990796, 699024052, 480019778
    .word -12177316, -10085644, 1867177, -7533309
    .word -779728928, -645796527, 119557702, -482367293
    .word -3914684, -3094298, 2377966, 8679685
    .word -250662162, -198131810, 152264167, 555771196
    .word -15923866, 3036259, 9032361, 4525702
    .word -1019625258, 194415500, 578353486, 289786417
    .word 8861992, 3117941, 6007462, 9773937
    .word 567444544, 199645701, 384665381, 625837534
    .word -14991563, 2627451, -7337769, 3898425
    .word -959928719, 168239007, -469846619, 249621078
    .word 7645611, -2226183, -16605911, 11443217
    .word 489558131, -142545310, -1063297461, 732723641
    .word 9707572, -6786808, -1956513, -15885676
    .word 621588099, -434567890, -125277999, -1017179904
    .word 9793727, -6032385, 6537939, -15291129
    .word 627104713, -386261233, 418632494, -979110308
    .word 9801917, 3062220, 13106541, 15445418
    .word 627629129, 196077815, 839228378, 988989628
    .word 12389077, 13633951, 460633, 1283283
    .word 793288252, 872999107, 29494913, 82170232
    .word 6951213, -16320418, 13052233, -8128881
    .word 445094950, -1045016983, 835750969, -520502520
    .word 10264054, 12374092, 7807383, -4649775
    .word 657220345, 792328744, 499916597, -297730968
    .word -11778548, 11113330, 7058566, -3648628
    .word -754195309, 711600560, 451968898, -233626260
    .word -2604505, 10459510, 13816929, -615712
    .word -166769746, 669735639, 884715420, -39424817
    .word 13483701, -1730999, -9724643, -8284970
    .word 863378410, -110838053, -622681177, -530497096
    .word 6966236, -1164243, -2576042, -12838952
    .word 446056892, -74547950, -164947224, -822094317
    .word 7803773, -11852608, 15502383, 2452251
    .word 499685444, -758937464, 992637169, 157020730
    .word 2137163, -13573412, -15640722, 14014697
    .word 136845247, -869122718, -1001495189, 897378754
    .word 14128643, 2598268, 12654997, -4908944
    .word 904674861, 166370383, 810315446, -314325886
    .word -5451882, -2833078, -10989154, 6514662
    .word -349090892, -181405564, -703649414, 417142038
    .word 200391, -9846105, -12204641, -7293486
    .word 12831289, -630458542, -781478582, -467011123
    .word -11508228, 5067404, 12921897, -3746953
    .word -736886378, 324472280, 827405390, -239922134
    .word -9996655, -10095952, 11396079, 13354161
    .word -640098449, -646456561, 729705336, 855083800
    .word 12347814, -10193735, -2162814, -15709327
    .word 790646130, -652717730, -138487713, -1005888054
    .word -12187981, 11950386, -11476272, 4087673
    .word -780411821, 765198313, -734840195, 261738866
    .word 7737795, 9107912, 15755717, -2104347
    .word 495460789, 583191112, 1008858465, -134743997
    .word -15054915, -8631080, 1090478, -14013422
    .word -963985227, -552658957, 69824684, -897297115
    .word 4865265, 10923625, 16334909, 12920596
    .word 311529065, 699453509, 1045944860, 827322085
    .word -5882731, -7745065, -10792701, 9863145
    .word -376678698, -495926297, -691070280, 631549635
    .word -5971289, -3873310, 2923310, -14979453
    .word -382349179, -248012933, 187183232, -959153300
    .word -13684730, 11565021, -11704557, -9470090
    .word -876250551, 740522905, -749457572, -606381827
    .word 16753300, -16263521, 13150169, 12786636
    .word 1072734964, -1041373796, 842021934, 818744457
    .word -6283670, 10974279, 4915733, -8813098
    .word -402351329, 702696949, 314760594, -564313799
    .word 4109045, -991331, 1681603, 4245398
    .word 263107343, -63476176, 107675165, 271838197
    .word -2017786, 7991065, 6077295, -9370171
    .word -129201387, 511677988, 389136877, -599983887
    .word -15774049, 13688533, -5847060, -5664792
    .word -1010032286, 876494061, -374394639, -362723788
    .word 8269294, 3777245, 6360167, 7640916
    .word 529493342, 241861769, 407249528, 489257505
    .word -4340882, -2043046, 8687937, -4231060
    .word -277952159, -130818816, 556299582, -270920117
    .word 14671448, 13214199, 15215754, 2775861
    .word 939431351, 846121856, 974283952, 177741887
    .word 4321421, -8006277, -14230745, -3995522
    .word 276706046, -512652031, -911212581, -255838321
    .word -1466741, -8538859, 3681885, -15061888
    .word -93917279, -546753929, 235755748, -964431717
    .word -15016926, -16753178, -10750853, -2757492
    .word -961552744, -1072727153, -688390700, -176565696
    .word -2530073, -7960707, -3480869, -15660784
    .word -162003771, -509734126, -222884440, -1002779785
    .word 1991810, -4895177, 2892658, 5282659
    .word 127538111, -313444368, 185220546, 338255330
    .word -5309948, -4927125, 12133324, 13541526
    .word -340002679, -315490038, 776912064, 867081018
    .word -9354257, -10458926, -4616144, 12146165
    .word -598964893, -669698245, -295577532, 777734290
    .word 7363514, 9518197, 5817611, 911454
    .word 471495104, 609462179, 372508982, 58361551
    .word -6990763, -16418624, -12954256, 13917952
    .word -447627387, -1051305237, -829477378, 891184050
    .word 5691357, 10671501, 10979461, 10920386
    .word 364424779, 683309691, 703028759, 699246112
    .word -13179805, -4172704, 1049870, -1612874
    .word -843919565, -267183509, 67224502, -103274360
    .word 6958747, 30980, -7121484, 16493000
    .word 445577362, 1983689, -455997617, 1056067627
    .word -12995016, 12843021, -963485, -16230809
    .word -832087292, 822354860, -61693162, -1039279206
    .word 4064373, -16739515, 428633, -13519275
    .word 260246938, -1071852293, 27445913, -865656258
    .word 4513415, 13964607, -13898870, -8127794
    .word 288999665, 894171428, -889962205, -520432918
    .word -4613772, -9563196, 4816267, 102530
    .word -295425650, -612343522, 308391661, 6565125
    .word -4234185, 5443920, -1217194, 10647634
    .word -271120215, 348581075, -77938470, 681781457
    .word -10181218, -6629356, 4010226, -12186657
    .word -651916251, -424486040, 256779837, -780327044
    .word -11625558, -950989, -15618988, -11655791
    .word -744399166, -60893027, -1000103534, -746335023
    .word 11909079, -6295200, -232187, 11270310
    .word 762553374, -403089609, -14867227, 721652188
    .word -99510, 9277630, 9379380, 13768513
    .word -6371751, 594058370, 600573551, 881615282
    .word -8515645, 11738179, 15158226, -6389413
    .word -545267508, 751610431, 970600361, -409122186
    .word -8923153, 3354035, -13399262, 14845465
    .word -571360760, 214763098, -857971674, 950573879
    .word -3273776, -10068962, -156110, -12050676
    .word -209624013, -644728358, -9995921, -771620009
    .word 10868558, -16380698, 11829523, -12490397
    .word 695927500, -1048876788, 757459303, -799775900
    .word 4424972, -14775460, 3840574, -10528180
    .word 283336547, -946091370, 245916805, -674132666
    .word -9602605, 15438921, -943180, 3502392
    .word -614866930, 988573616, -60393007, 224262585
    .word -7794690, -1313401, 8237325, -7071620
    .word -499103848, -84098725, 527446326, -452804763
    .word 10542453, -282641, 7946194, -3025040
    .word 675046584, -18097860, 508804841, -193697133
    .word 13199301, 13045684, -3423359, 8285509
    .word 845167918, 835331628, -219202002, 530531609
    .word -1612194, -1697837, 14847483, 10331950
    .word -103230819, -108714648, 950703094, 661567811
    .word 12209579, 7985750, -13399684, -15967095
    .word 781794768, 511337661, -857998695, -1022393265
    .word -7128304, 934465, 3589040, 5609532
    .word -456434311, 59834975, 229810765, 359185421
    .word 8748357, 5345588, -14875827, -9551117
    .word 560168351, 342284753, -952517996, -611570088
    .word -10630913, 15442570, -5674914, 3431449
    .word -680710790, 988807267, -363371913, 219720015
    .word 5414501, 13227381, 5897988, -9649337
    .word 346697339, 846965916, 377655623, -617859239
    .word -5078337, 29420, 5659538, 2154240
    .word -325172334, 1883800, 362387368, 137938709
    .word -7287199, -10216196, 8828939, 5416351
    .word -466608558, -654155937, 565328118, 346815797
    .word 8262659, 4230008, 3492645, -9602153
    .word 529068494, 270852756, 223638472, -614837988
    .word -5531725, -16081976, -9299598, -13598765
    .word -354203340, -1029749241, -595465009, -870746103
    .word 12087618, 12295738, -7333755, 3564631
    .word 773985452, 787311638, -469589598, 228247826
    .word -1626704, 7871416, 9760549, -12531025
    .word -104159912, 504016711, 624980284, -802377362
    .word -13837516, 8019014, -639805, 3482
    .word -886033631, 513467597, -40967522, 222957
    .word 6452874, -1950889, 12805325, 3563484
    .word 413185675, -124917887, 819941137, 228174382
    .word 2385263, -15956868, -16043341, -2669568
    .word 152731403, -1021738417, -1027275393, -170935812
    .word 15667338, 3013703, 6287738, 7339533
    .word 1003199446, 192971210, 402611808, 469959570
    .word 9171810, -5917494, 16735752, -14988090
    .word 587282582, -378904617, 1071611344, -959706338
    .word -3497530, 8170218, -16173248, 5593165
    .word -223951265, 523149380, -1035593502, 358137421
    .word -14570591, -6340374, -8080873, -7523201
    .word -932973350, -405982157, -517428507, -481720065
    .word 10476677, 140541, -9230582, -3449265
    .word 670834864, 8999018, -591045827, -220860796
    .word -16752898, 11918773, -16292124, -246026
    .word -1072709224, 763174093, -1043205282, -15753356
    .word 16624902, -2138180, -4192119, 7385769
    .word 1064513478, -136910367, -268426676, 472920120
    .word 279779, -1542009, 14881958, 2626887
    .word 17914603, -98736784, 952910572, 168202893
    .word 12671784, 9387883, 9635765, -13751419
    .word 811390339, 601118009, 616990206, -880520732
    .word -1517525, 11158079, 8624188, 14652921
    .word -97169043, 714465895, 552217653, 938245044
    .word -12755214, -6209928, 8217611, -7464452
    .word -816732467, -397629535, 526184014, -477958292
    .word -11282200, 2108074, 10819912, 11569600
    .word -722413519, 134982641, 692812635, 740816105
    .word -6252732, 16731318, 581429, 8410742
    .word -400370329, 1071327429, 37229633, 538550436
    .word -1826293, 12219904, 13861496, -9418504
    .word -116939848, 782455891, 887569101, -603078710
    .word -8762250, -4027165, -2630671, 14941462
    .word -561057937, -257864463, -168445188, 956720688
    .word -12851201, 3493803, 12348713, 10916918
    .word -822878636, 223712620, 790703694, 699024052
    .word 11459296, -11470843, 10626324, 13798138
    .word 733753200, -734492569, 680416951, 883512208
    .word -15940402, -952732, -11895799, 8265608
    .word -1020684078, -61004634, -761703039, 529257323
    .word -15923866, 9032361, 7645611, -16605911
    .word -1019625258, 578353486, 489558131, -1063297461
    .word -11101398, 14428191, -16555098, -4797139
    .word -710836539, 923855298, -1060043840, -307166871
    .word 9900307, 3720233, -9210409, 14959266
    .word 633929165, 238211219, -589754124, 957860701
    .word 9801917, 13106541, 10264054, 7807383
    .word 627629129, 839228378, 657220345, 499916597
    .word -4825458, -1935785, -11945701, -4027838
    .word -308980172, -123950759, -764898327, -257907556
    .word 10218292, -113231, -9951512, 905476
    .word 654290146, -7250324, -637207886, 57978772
    .word 13483701, -9724643, 2137163, -15640722
    .word 863378410, -622681177, 136845247, -1001495189
    .word 14988069, 6269028, 14289776, -12948944
    .word 959704993, 401413783, 914992410, -829137243
    .word 2540610, -10343142, 3610697, 3307275
    .word 162678468, -662284449, 231197491, 211768997
    .word 200391, -12204641, 12347814, -2162814
    .word 12831289, -781478582, 790646130, -138487713
    .word -12124324, 10825995, 12734807, -7667299
    .word -776335783, 693202137, 815425781, -490946842
    .word -9427267, -5458323, -2798777, -2444951
    .word -603639816, -349503318, -179209227, -156553301
    .word -15054915, 1090478, -5971289, 2923310
    .word -963985227, 69824684, -382349179, 187183232
    .word 3695491, 3241027, 6442281, -16109486
    .word 236626957, 207527053, 412507391, -1031510741
    .word -7203465, 4510976, -721661, 13923825
    .word -461246964, 288843492, -46208866, 891560106
    .word -6283670, 4915733, -15774049, -5847060
    .word -402351329, 314760594, -1010032286, -374394639
    .word -260568, 12494085, -8270275, 9671486
    .word -16684498, 800012047, -529556157, 619277467
    .word 7890759, 11276905, 13572255, 781004
    .word 505255268, 722074474, 869048634, 50008673
    .word 14671448, 15215754, -15016926, -10750853
    .word 939431351, 974283952, -961552744, -688390700
    .word 9146026, -7399549, -823325, 6436091
    .word 585631599, -473802471, -52718540, 412111038
    .word 6457827, -8428693, -8136214, 12409772
    .word 413502821, -539699861, -520972061, 794613379
    .word -5309948, 12133324, -6990763, -12954256
    .word -340002679, 776912064, -447627387, -829477378
    .word 2569613, 1900184, -1236190, 8718080
    .word 164535567, 121671182, -79154807, 558229676
    .word 12293225, -4534647, -2406633, 12988150
    .word 787150727, -290359176, -154099751, 831647653
    .word 6958747, -7121484, 4513415, -13898870
    .word 445577362, -455997617, 288999665, -889962205
    .word -304118, -8716267, 7907043, 14986062
    .word -19473060, -558113588, 506297953, 959576483
    .word -9818328, 11453670, 12625701, -10642620
    .word -628679946, 733392960, 808439586, -681460404
    .word -10181218, 4010226, -99510, 9379380
    .word -651916251, 256779837, -6371751, 600573551
    .word 6435925, -808822, -14989692, -15258017
    .word 412100409, -51789894, -959808916, -976990105
    .word 1643979, 7319024, 12816819, 5147674
    .word 105266052, 468646353, 820677113, 329612070
    .word -3273776, -156110, -9602605, -943180
    .word -209624013, -9995921, -614866930, -60393007
    .word -15370336, -5144516, -12868761, -14915293
    .word -984182032, -329409859, -824003025, -955045054
    .word 3599170, 4082015, -343014, -11982174
    .word 230459402, 261376577, -21963620, -767233739
    .word 13199301, -3423359, -7128304, 3589040
    .word 845167918, -219202002, -456434311, 229810765
    .word -10098393, -98310, 5819023, -5505837
    .word -646612862, -6294914, 372599394, -352545699
    .word -610494, -2372386, 7098939, -5594525
    .word -39090702, -151906873, 454554033, -358224504
    .word 5414501, 5897988, 8262659, 3492645
    .word 346697339, 377655623, 529068494, 223638472
    .word -2858163, -4508278, -12252838, -7312786
    .word -183011788, -288670736, -784564697, -468246926
    .word 7257433, -8464080, 6069381, 10588608
    .word 464702604, -541965736, 388630133, 678001947
    .word -1626704, 9760549, 2385263, -16043341
    .word -104159912, 624980284, 152731403, -1027275393
    .word -7486867, 2828341, 8124516, 9735255
    .word -479393553, 181102247, 520223024, 623360677
    .word 5454365, 14374106, -10336342, -15988076
    .word 349249882, 920392167, -661849037, -1023736705
    .word -3497530, -16173248, -16752898, -16292124
    .word -223951265, -1035593502, -1072709224, -1043205282
    .word 8889741, -5321371, -2439848, 15232198
    .word 569221347, -340734108, -156226550, 975336882
    .word -13966190, 8148399, 9904865, 7184625
    .word -894272790, 521752282, 634221019, 460040615
    .word 12671784, 9635765, -11282200, 10819912
    .word 811390339, 616990206, -722413519, 692812635
    .word -14098959, -10722732, 8506415, -7768403
    .word -902774157, -686590077, 544676499, -497420658
    .word 12897300, -3700580, -14481794, -8631907
    .word 825830413, -236952813, -927287565, -552711910
    .word -8762250, -2630671, -15940402, -11895799
    .word -561057937, -168445188, -1020684078, -761703039
    .word 8008960, 4388666, 7193404, 4279887
    .word 512823827, 281011828, 460602746, 274046572
    .word -3820491, 4881021, -15418122, -7102995
    .word -244630865, 312537941, -987241830, -454813743
    .word 9900307, -9210409, 10218292, -9951512
    .word 633929165, -589754124, 654290146, -637207886
    .word 2185626, -2079382, 11458888, 2449542
    .word 139948394, -133145456, 733727075, 156847269
    .word 5881680, -8593995, -6438419, -9945896
    .word 376611401, -550284357, -412260103, -636848286
    .word 2540610, 3610697, -9427267, -2798777
    .word 162678468, 231197491, -603639816, -179209227
    .word 8308927, 14085120, 12124206, 9804621
    .word 532031093, 901888028, 776328227, 627802269
    .word -7231673, 14710634, -10347712, -14240470
    .word -463053158, 941940480, -662577072, -911835285
    .word -7203465, -721661, 7890759, 13572255
    .word -461246964, -46208866, 505255268, 869048634
    .word 14050133, -8361117, 3021718, -9510302
    .word 899647766, -535372885, 193484421, -608956652
    .word 3818911, 1349714, -13613180, -2307394
    .word 244529696, 86423893, -871669114, -147745353
    .word 6457827, -8136214, 12293225, -2406633
    .word 413502821, -520972061, 787150727, -154099751
    .word -12222564, 5543400, 3845312, 7509543
    .word -782626214, 354950905, 246220185, 480845526
    .word -16553537, 2525952, 6917896, 14557263
    .word -1059943887, 161739898, 442961621, 932119941
    .word -9818328, 12625701, 1643979, 12816819
    .word -628679946, 808439586, 105266052, 820677113
    .word -4797572, -1313659, 6537567, 8251532
    .word -307194596, -84115245, 418608674, 528356019
    .word 16576765, -13464513, -917390, -4591190
    .word 1061431205, -862149778, -58741641, -293979696
    .word 3599170, -343014, -610494, 7098939
    .word 230459402, -21963620, -39090702, 454554033
    .word 3851879, 7615159, 690470, 11329428
    .word 246640679, 487608251, 44211666, 725437588
    .word 2679681, 12331960, 4142152, -6229512
    .word 171583360, 789630978, 265227226, -398883523
    .word 7257433, 6069381, 5454365, -10336342
    .word 464702604, 388630133, 349249882, -661849037
    .word -15142677, -681305, 1243443, 3328656
    .word -969604739, -43624820, 79619226, 213138049
    .word 5635111, 15452688, 11948843, -13244770
    .word 360823276, 989455135, 765099513, -848079356
    .word -13966190, 9904865, 12897300, -14481794
    .word -894272790, 634221019, 825830413, -927287565
    .word -7244859, -3125891, -1562082, 4569722
    .word -463897475, -200154750, -100022084, 292605073
    .word -6841570, -16041572, 8078597, -3724934
    .word -438074370, -1027162121, 517282772, -238512230
    .word -3820491, -15418122, 5881680, -6438419
    .word -244630865, -987241830, 376611401, -412260103
    .word 16601476, 6789151, 12930992, -12601667
    .word 1063013482, 434717916, 827987754, -806900658
    .word 15968047, 508714, 12323389, 16184639
    .word 1022454223, 32573600, 789082167, 1036322882
    .word -7231673, -10347712, 3818911, -13613180
    .word -463053158, -662577072, 244529696, -871669114
    .word -12177316, -107599, -10085644, -5904277
    .word -779728928, -6889700, -645796527, -378058316
    .word 9451573, -15462520, -16478611, -11692340
    .word 605196160, -990084690, -1055146281, -748675302
    .word -16553537, 6917896, 16576765, -917390
    .word -1059943887, 442961621, 1061431205, -58741641
    .word 1867177, 4432932, -7533309, 2362310
    .word 119557702, 283846236, -482367293, 151261694
    .word -1367729, 5586255, 10708975, -3819784
    .word -87577416, 357694965, 685709199, -244585595
    .word 2679681, 4142152, 5635111, 11948843
    .word 171583360, 265227226, 360823276, 765099513
    .word 8861992, -6589890, 3117941, 11898585
    .word 567444544, -421958982, 199645701, 761881430
    .word 76436, -9347409, -9408714, 15942425
    .word 4894294, -598526407, -602451844, 1020813614
    .word -6841570, 8078597, 15968047, 12323389
    .word -438074370, 517282772, 1022454223, 789082167
    .word 6007462, 9705130, 9773937, -15231838
    .word 384665381, 621431735, 625837534, -975313830
    .word 8788852, 8014620, -6893723, -7677422
    .word 562761297, 513186244, -441413793, -491595030
    .word 9451573, -16478611, -1367729, 10708975
    .word 605196160, -1055146281, -87577416, 685709199
    .word 9707572, 2903362, -6786808, -12724777
    .word 621588099, 185905937, -434567890, -814783547
    .word 10820456, 15367786, 16686312, 6769542
    .word 692847468, 984018753, 1068445638, 433462327
    .word 76436, -9408714, 8788852, -6893723
    .word 4894294, -602451844, 562761297, -441413793
    .word -1956513, 171941, -15885676, -7258213
    .word -125277999, 11009599, -1017179904, -464752548
    .word -60094, -12431827, -12029978, -7380111
    .word -3847895, -796025589, -770294689, -472557831
    .word 10820456, 16686312, -60094, -12029978
    .word 692847468, 1068445638, -3847895, -770294689
.Lwntt_i0_512:
    .word 1, 64
    .word 60094, 3847895
    .word -10820456, -692847468
    .word -8788852, -562761297
    .word -76436, -4894294
    .word 1367729, 87577416
    .word -9451573, -605196160
    .word -15968047, -1022454223
    .word 6841570, 438074370
    .word -5635111, -360823276
    .word -2679681, -171583360
    .word -16576765, -1061431205
    .word 16553537, 1059943887
    .word -3818911, -244529696
    .word 7231673, 463053158
    .word -5881680, -376611401
    .word 3820491, 244630865
    .word -12897300, -825830413
    .word 13966190, 894272790
    .word -5454365, -349249882
    .word -7257433, -464702604
    .word 610494, 39090702
    .word -3599170, -230459402
    .word -1643979, -105266052
    .word 9818328, 628679946
    .word -12293225, -787150727
    .word -6457827, -413502821
    .word -7890759, -505255268
    .word 7203465, 461246964
    .word 9427267, 603639816
    .word -2540610, -162678468
    .word -10218292, -654290146
    .word -9900307, -633929165
    .word 15940402, 1020684078
    .word 8762250, 561057937
    .word 11282200, 722413519
    .word -12671784, -811390339
    .word 16752898, 1072709224
    .word 3497530, 223951265
    .word -2385263, -152731403
    .word 1626704, 104159912
    .word -8262659, -529068494
    .word -5414501, -346697339
    .word 7128304, 456434311
    .word -13199301, -845167918
    .word 9602605, 614866930
    .word 3273776, 209624013
    .word 99510, 6371751
    .word 10181218, 651916251
    .word -4513415, -288999665
    .word -6958747, -445577362
    .word 6990763, 447627387
    .word 5309948, 340002679
    .word 15016926, 961552744
    .word -14671448, -939431351
    .word 15774049, 1010032286
    .word 6283670, 402351329
    .word 5971289, 382349179
    .word 15054915, 963985227
    .word -12347814, -790646130
    .word -200391, -12831289
    .word -2137163, -136845247
    .word -13483701, -863378410
    .word -10264054, -657220345
    .word -9801917, -627629129
    .word -7645611, -489558131
    .word 15923866, 1019625258
    .word -12348713, -790703694
    .word 12851201, 822878636
    .word -581429, -37229633
    .word 6252732, 400370329
    .word -8624188, -552217653
    .word 1517525, 97169043
    .word 4192119, 268426676
    .word -16624902, -1064513478
    .word 8080873, 517428507
    .word 14570591, 932973350
    .word -6287738, -402611808
    .word -15667338, -1003199446
    .word 639805, 40967522
    .word 13837516, 886033631
    .word 9299598, 595465009
    .word 5531725, 354203340
    .word -5659538, -362387368
    .word 5078337, 325172334
    .word 14875827, 952517996
    .word -8748357, -560168351
    .word -14847483, -950703094
    .word 1612194, 103230819
    .word -8237325, -527446326
    .word 7794690, 499103848
    .word -11829523, -757459303
    .word -10868558, -695927500
    .word -15158226, -970600361
    .word 8515645, 545267508
    .word 15618988, 1000103534
    .word 11625558, 744399166
    .word -4816267, -308391661
    .word 4613772, 295425650
    .word 963485, 61693162
    .word 12995016, 832087292
    .word -10979461, -703028759
    .word -5691357, -364424779
    .word 4616144, 295577532
    .word 9354257, 598964893
    .word 3480869, 222884440
    .word 2530073, 162003771
    .word 14230745, 911212581
    .word -4321421, -276706046
    .word -6360167, -407249528
    .word -8269294, -529493342
    .word -1681603, -107675165
    .word -4109045, -263107343
    .word 11704557, 749457572
    .word 13684730, 876250551
    .word -16334909, -1045944860
    .word -4865265, -311529065
    .word 11476272, 734840195
    .word 12187981, 780411821
    .word -12921897, -827405390
    .word 11508228, 736886378
    .word -12654997, -810315446
    .word -14128643, -904674861
    .word 2576042, 164947224
    .word -6966236, -446056892
    .word -7058566, -451968898
    .word 11778548, 754195309
    .word -460633, -29494913
    .word -12389077, -793288252
    .word 1956513, 125277999
    .word -9707572, -621588099
    .word -6007462, -384665381
    .word -8861992, -567444544
    .word -1867177, -119557702
    .word 12177316, 779728928
    .word -16601476, -1063013482
    .word 7244859, 463897475
    .word 15142677, 969604739
    .word -3851879, -246640679
    .word 4797572, 307194596
    .word 12222564, 782626214
    .word -14050133, -899647766
    .word -8308927, -532031093
    .word -2185626, -139948394
    .word -8008960, -512823827
    .word 14098959, 902774157
    .word -8889741, -569221347
    .word 7486867, 479393553
    .word 2858163, 183011788
    .word 10098393, 646612862
    .word 15370336, 984182032
    .word -6435925, -412100409
    .word 304118, 19473060
    .word -2569613, -164535567
    .word -9146026, -585631599
    .word 260568, 16684498
    .word -3695491, -236626957
    .word 12124324, 776335783
    .word -14988069, -959704993
    .word 4825458, 308980172
    .word 11101398, 710836539
    .word -11459296, -733753200
    .word 1826293, 116939848
    .word 12755214, 816732467
    .word -279779, -17914603
    .word -10476677, -670834864
    .word -9171810, -587282582
    .word -6452874, -413185675
    .word -12087618, -773985452
    .word 7287199, 466608558
    .word 10630913, 680710790
    .word -12209579, -781794768
    .word -10542453, -675046584
    .word -4424972, -283336547
    .word 8923153, 571360760
    .word -11909079, -762553374
    .word 4234185, 271120215
    .word -4064373, -260246938
    .word 13179805, 843919565
    .word -7363514, -471495104
    .word -1991810, -127538111
    .word 1466741, 93917279
    .word 4340882, 277952159
    .word 2017786, 129201387
    .word -16753300, -1072734964
    .word 5882731, 376678698
    .word -7737795, -495460789
    .word 9996655, 640098449
    .word 5451882, 349090892
    .word -7803773, -499685444
    .word 2604505, 166769746
    .word -6951213, -445094950
    .word -9793727, -627104713
    .word 14991563, 959928719
    .word 3914684, 250662162
    .word 13144610, 841665985
    .word -9474757, -606680661
    .word -589285, -37732663
    .word 3686954, 236080323
    .word 11461982, 733925188
    .word -8104054, -518912816
    .word 988453, 63291894
    .word 4209803, 269559005
    .word 6397875, 409664019
    .word -6293486, -402979859
    .word 7830889, 501421716
    .word -16460002, -1053954723
    .word -9681031, -619888646
    .word 12659089, 810577462
    .word -8271101, -529609046
    .word -9657314, -618370016
    .word -4227620, -270699850
    .word -3875105, -248127869
    .word -15885663, -1017179071
    .word -6005586, -384545259
    .word 3260205, 208755045
    .word -10522988, -673800216
    .word -8526977, -545993110
    .word 7694833, 492709878
    .word -9325310, -597111380
    .word -7918399, -507025092
    .word -10430294, -667864902
    .word -5489875, -351523632
    .word 5239763, 335508645
    .word -10424339, -667483596
    .word -16548644, -1059630582
    .word -3983588, -255074172
    .word 4856490, 310967190
    .word -2192338, -140378172
    .word -8903300, -570089547
    .word -2414503, -154603677
    .word -11543308, -739132595
    .word -16083485, -1029845864
    .word 12086541, 773916490
    .word -4932339, -315823897
    .word 5297196, 339186152
    .word -13464684, -862160727
    .word -7750122, -496250103
    .word 7054995, 451740243
    .word 8392121, 537358110
    .word 4476561, 286639856
    .word 5765705, 369185375
    .word 2692051, 172375427
    .word -11435582, -732234763
    .word -15240698, -975881147
    .word 16074529, 1029272400
    .word -13679621, -875923415
    .word -12025335, -769997392
    .word -6139687, -393131915
    .word -6273529, -401701988
    .word -242917, -15554282
    .word -8802883, -563659720
    .word -4804125, -307614193
    .word -3561958, -228076671
    .word -12475334, -798811397
    .word -16712099, -1070096812
.Lwntt_i0_256:
    .word 1, 64
    .word -10820456, -692847468
    .word -76436, -4894294
    .word -9451573, -605196160
    .word 6841570, 438074370
    .word -2679681, -171583360
    .word 16553537, 1059943887
    .word 7231673, 463053158
    .word 3820491, 244630865
    .word 13966190, 894272790
    .word -7257433, -464702604
    .word -3599170, -230459402
    .word 9818328, 628679946
    .word -6457827, -413502821
    .word 7203465, 461246964
    .word -2540610, -162678468
    .word -9900307, -633929165
    .word 8762250, 561057937
    .word -12671784, -811390339
    .word 3497530, 223951265
    .word 1626704, 104159912
    .word -5414501, -346697339
    .word -13199301, -845167918
    .word 3273776, 209624013
    .word 10181218, 651916251
    .word -6958747, -445577362
    .word 5309948, 340002679
    .word -14671448, -939431351
    .word 6283670, 402351329
    .word 15054915, 963985227
    .word -200391, -12831289
    .word -13483701, -863378410
    .word -9801917, -627629129
    .word 15923866, 1019625258
    .word 12851201, 822878636
    .word 6252732, 400370329
    .word 1517525, 97169043
    .word -16624902, -1064513478
    .word 14570591, 932973350
    .word -15667338, -1003199446
    .word 13837516, 886033631
    .word 5531725, 354203340
    .word 5078337, 325172334
    .word -8748357, -560168351
    .word 1612194, 103230819
    .word 7794690, 499103848
    .word -10868558, -695927500
    .word 8515645, 545267508
    .word 11625558, 744399166
    .word 4613772, 295425650
    .word 12995016, 832087292
    .word -5691357, -364424779
    .word 9354257, 598964893
    .word 2530073, 162003771
    .word -4321421, -276706046
    .word -8269294, -529493342
    .word -4109045, -263107343
    .word 13684730, 876250551
    .word -4865265, -311529065
    .word 12187981, 780411821
    .word 11508228, 736886378
    .word -14128643, -904674861
    .word -6966236, -446056892
    .word 11778548, 754195309
    .word -12389077, -793288252
    .word -9707572, -621588099
    .word -8861992, -567444544
    .word 12177316, 779728928
    .word 7244859, 463897475
    .word -3851879, -246640679
    .word 12222564, 782626214
    .word -8308927, -532031093
    .word -8008960, -512823827
    .word -8889741, -569221347
    .word 2858163, 183011788
    .word 15370336, 984182032
    .word 304118, 19473060
    .word -9146026, -585631599
    .word -3695491, -236626957
    .word -14988069, -959704993
    .word 11101398, 710836539
    .word 1826293, 116939848
    .word -279779, -17914603
    .word -9171810, -587282582
    .word -12087618, -773985452
    .word 10630913, 680710790
    .word -10542453, -675046584
    .word 8923153, 571360760
    .word 4234185, 271120215
    .word 13179805, 843919565
    .word -1991810, -127538111
    .word 4340882, 277952159
    .word -16753300, -1072734964
    .word -7737795, -495460789
    .word 5451882, 349090892
    .word 2604505, 166769746
    .word -9793727, -627104713
    .word 3914684, 250662162
    .word -9474757, -606680661
    .word 3686954, 236080323
    .word -8104054, -518912816
    .word 4209803, 269559005
    .word -6293486, -402979859
    .word -16460002, -1053954723
    .word 12659089, 810577462
    .word -9657314, -618370016
    .word -3875105, -248127869
    .word -6005586, -384545259
    .word -10522988, -673800216
    .word 7694833, 492709878
    .word -7918399, -507025092
    .word -5489875, -351523632
    .word -10424339, -667483596
    .word -3983588, -255074172
    .word -2192338, -140378172
    .word -2414503, -154603677
    .word -16083485, -1029845864
    .word -4932339, -315823897
    .word -13464684, -862160727
    .word 7054995, 451740243
    .word 4476561, 286639856
    .word 2692051, 172375427
    .word -15240698, -975881147
    .word -13679621, -875923415
    .word -6139687, -393131915
    .word -242917, -15554282
    .word -4804125, -307614193
    .word -12475334, -798811397
.Lwntt_i0_128:
    .word 1, 64
    .word -76436, -4894294
    .word 6841570, 438074370
    .word 16553537, 1059943887
    .word 3820491, 244630865
    .word -7257433, -464702604
    .word 9818328, 628679946
    .word 7203465, 461246964
    .word -9900307, -633929165
    .word -12671784, -811390339
    .word 1626704, 104159912
    .word -13199301, -845167918
    .word 10181218, 651916251
    .word 5309948, 340002679
    .word 6283670, 402351329
    .word -200391, -12831289
    .word -9801917, -627629129
    .word 12851201, 822878636
    .word 1517525, 97169043
    .word 14570591, 932973350
    .word 13837516, 886033631
    .word 5078337, 325172334
    .word 1612194, 103230819
    .word -10868558, -695927500
    .word 11625558, 744399166
    .word 12995016, 832087292
    .word 9354257, 598964893
    .word -4321421, -276706046
    .word -4109045, -263107343
    .word -4865265, -311529065
    .word 11508228, 736886378
    .word -6966236, -446056892
    .word -12389077, -793288252
    .word -8861992, -567444544
    .word 7244859, 463897475
    .word 12222564, 782626214
    .word -8008960, -512823827
    .word 2858163, 183011788
    .word 304118, 19473060
    .word -3695491, -236626957
    .word 11101398, 710836539
    .word -279779, -17914603
    .word -12087618, -773985452
    .word -10542453, -675046584
    .word 4234185, 271120215
    .word -1991810, -127538111
    .word -16753300, -1072734964
    .word 5451882, 349090892
    .word -9793727, -627104713
    .word -9474757, -606680661
    .word -8104054, -518912816
    .word -6293486, -402979859
    .word 12659089, 810577462
    .word -3875105, -248127869
    .word -10522988, -673800216
    .word -7918399, -507025092
    .word -10424339, -667483596
    .word -2192338, -140378172
    .word -16083485, -1029845864
    .word -13464684, -862160727
    .word 4476561, 286639856
    .word -15240698, -975881147
    .word -6139687, -393131915
    .word -4804125, -307614193
.Lwntt_i0_64:
    .word 1, 64
    .word 6841570, 438074370
    .word 3820491, 244630865
    .word 9818328, 628679946
    .word -9900307, -633929165
    .word 1626704, 104159912
    .word 10181218, 651916251
    .word 6283670, 402351329
    .word -9801917, -627629129
    .word 1517525, 97169043
    .word 13837516, 886033631
    .word 1612194, 103230819
    .word 11625558, 744399166
    .word 9354257, 598964893
    .word -4109045, -263107343
    .word 11508228, 736886378
    .word -12389077, -793288252
    .word 7244859, 463897475
    .word -8008960, -512823827
    .word 304118, 19473060
    .word 11101398, 710836539
    .word -12087618, -773985452
    .word 4234185, 271120215
    .word -16753300, -1072734964
    .word -9793727, -627104713
    .word -8104054, -518912816
    .word 12659089, 810577462
    .word -10522988, -673800216
    .word -10424339, -667483596
    .word -16083485, -1029845864
    .word 4476561, 286639856
    .word -6139687, -393131915
.Lwntt_i0_32:
    .word 1, 64
    .word 3820491, 244630865
    .word -9900307, -633929165
    .word 10181218, 651916251
    .word -9801917, -627629129
    .word 13837516, 886033631
    .word 11625558, 744399166
    .word -4109045, -263107343
    .word -12389077, -793288252
    .word -8008960, -512823827
    .word 11101398, 710836539
    .word 4234185, 271120215
    .word -9793727, -627104713
    .word 12659089, 810577462
    .word -10424339, -667483596
    .word 4476561, 286639856
.Lwntt_i0_16:
    .word 1, 64
    .word -9900307, -633929165
    .word -9801917, -627629129
    .word 11625558, 744399166
    .word -12389077, -793288252
    .word 11101398, 710836539
    .word -9793727, -627104713
    .word -10424339, -667483596
.Lwntt_i0_pair2048:
    .word -13974187, -7769503, 6592173, 3830823
    .word -894784848, -497491093, 422105165, 245292436
    .word 12941764, -13369336, 12503156, 2780509
    .word 828677499, -856055474, 800592875, 178039504
    .word 1, 12029978, 60094, -16686312
    .word 64, 770294689, 3847895, -1068445638
    .word -5584667, 16204896, -1390526, 4309026
    .word -357593283, 1037619963, -89037137, 275912379
    .word 8547555, -12913789, 11744917, 5347728
    .word 547310745, -826886224, 752041874, 342421780
    .word -10820456, 6893723, -8788852, 9408714
    .word -692847468, 441413793, -562761297, 602451844
    .word 10277645, 6229460, 14548664, -667885
    .word 658090594, 398880194, 931569336, -42765520
    .word -11988314, -4320355, -9199007, 4780914
    .word -767626891, -276637789, -589024040, 306127963
    .word -76436, -10708975, 1367729, 16478611
    .word -4894294, -685709199, 87577416, 1055146281
    .word -11911754, 1466302, -15984965, 9163463
    .word -762724657, 93889170, -1023537504, 586748113
    .word 5089053, -9376061, 2535009, -16219867
    .word 325858493, -600361031, 162319829, -1038578575
    .word -9451573, -12323389, -15968047, -8078597
    .word -605196160, -789082167, -1022454223, -517282772
    .word 11172980, 11497665, -3687252, 7918991
    .word 715420025, 736210016, -236099404, 507062998
    .word -11917849, -5786534, 9012288, -369411
    .word -763114928, -370519082, 577068186, -23653853
    .word 6841570, -11948843, -5635111, -4142152
    .word 438074370, -765099513, -360823276, -265227226
    .word -2680860, -10204988, 4168055, 12467893
    .word -171658853, -653438274, 266885827, 798334940
    .word 13818589, -13482164, 12019820, 2803804
    .word 884821711, -863279994, 769644260, 179531112
    .word -2679681, 917390, -16576765, -6917896
    .word -171583360, 58741641, -1061431205, -442961621
    .word 13186556, -15322907, 12947238, 5547282
    .word 844351840, -981145094, 829028006, 355199475
    .word 12194126, 15024326, 10101767, -3360600
    .word 780805293, 962026575, 646828903, -215183464
    .word 16553537, 13613180, -3818911, 10347712
    .word 1059943887, 871669114, -244529696, 662577072
    .word -4125508, 5900086, 2121621, -9842552
    .word -264161489, 377789960, 135850073, -630231039
    .word -12562806, -5970485, -16638851, 14234678
    .word -804412339, -382297697, -1065406650, 911464416
    .word 7231673, 6438419, -5881680, 15418122
    .word 463053158, 412260103, -376611401, 987241830
    .word -5019544, -4485944, -14969924, -1287724
    .word -321407744, -287240662, -958543146, -82454595
    .word -7780774, -277388, 8280892, -2738062
    .word -498212789, -17761504, 530235976, -175321569
    .word 3820491, 14481794, -12897300, -9904865
    .word 244630865, 927287565, -825830413, -634221019
    .word -3264430, 519126, -11524529, -12207013
    .word -209025577, 33240294, -737930151, -781630464
    .word 9646402, -944119, -5647214, -3429434
    .word 617671307, -60453132, -361598247, -219590992
    .word 13966190, 10336342, -5454365, -6069381
    .word 894272790, 661849037, -349249882, -388630133
    .word -8607819, 5972274, 5666124, 9506555
    .word -551169525, 382412249, 362809078, 608716727
    .word -14295177, 10491722, 7839715, 2904309
    .word -915338243, 671798214, 501986856, 185966574
    .word -7257433, -7098939, 610494, 343014
    .word -464702604, -454554033, 39090702, 21963620
    .word 12592790, 7171407, -11755841, -210496
    .word 806332253, 459194250, -752741351, -13478325
    .word -10779552, 7758717, 10858907, -461950
    .word -690228333, 496800452, 695309534, -29579242
    .word -3599170, -12816819, -1643979, -12625701
    .word -230459402, -820677113, -105266052, -808439586
    .word -1415376, -5397392, -10044918, -5702151
    .word -90628313, -345601829, -643188790, -365115932
    .word 1018547, 6382200, 5337865, 9081272
    .word 65218851, 408660329, 341790240, 581485319
    .word 9818328, 2406633, -12293225, 8136214
    .word 628679946, 154099751, -787150727, 520972061
    .word -3113080, -4402969, 12041659, -6815561
    .word -199334445, -281927668, 771042639, -436408981
    .word 1623993, -9201564, 15758674, -1173760
    .word 103986323, -589187768, 1009047805, -75157336
    .word -6457827, -13572255, -7890759, 721661
    .word -413502821, -869048634, -505255268, 46208866
    .word -2192198, -10350525, 14510722, -7668346
    .word -140369207, -662757192, 929139862, -491013882
    .word -3487248, 16564896, -12134257, -5416393
    .word -223292895, 1060671218, -776971806, -346818487
    .word 7203465, 2798777, 9427267, -3610697
    .word 461246964, 179209227, 603639816, -231197491
    .word -490140, -7792596, -15484181, -8791264
    .word -31384283, -498969767, -991471671, -562915740
    .word 16586889, 8027855, -11778800, -5955397
    .word 1062079458, 514033698, -754211445, -381331594
    .word -2540610, 9951512, -10218292, 9210409
    .word -162678468, 637207886, -654290146, 589754124
    .word -8066138, 3514163, 6796491, -10870968
    .word -516485007, 225016297, 435187905, -696081815
    .word -11846763, 14621554, -14683055, 893561
    .word -758563202, 936236575, -940174562, 57215840
    .word -9900307, 11895799, 15940402, 2630671
    .word -633929165, 761703039, 1020684078, 168445188
    .word -1074775, -8983231, 1969432, 7705479
    .word -68819201, -575207630, 126105219, 493391555
    .word -7209599, 4320325, -10976029, 3238285
    .word -461639732, 276635868, -702809004, 207351480
    .word 8762250, -10819912, 11282200, -9635765
    .word 561057937, -692812635, 722413519, -616990206
    .word 6753524, -9847010, -4728313, -6787517
    .word 432436674, -630516491, -302759855, -434613289
    .word -9125324, 7573241, -677043, 13738492
    .word -584306024, 484924189, -43351919, 879692999
    .word -12671784, 16292124, 16752898, 16173248
    .word -811390339, 1043205282, 1072709224, 1035593502
    .word 2340307, -882384, -8890294, 705340
    .word 149852814, -56500162, -569256756, 45163811
    .word 3418743, -4980276, -4568605, -5213985
    .word 218906433, -318893364, -292533550, -333858047
    .word 3497530, 16043341, -2385263, -9760549
    .word 223951265, 1027275393, -152731403, -624980284
    .word 13369401, -2328627, 7792934, -5391976
    .word 856059636, -149104929, 498991409, -345255035
    .word -8146332, 8843332, -3279756, -16760832
    .word -521619930, 566249720, -210006920, -1073217248
    .word 1626704, -3492645, -8262659, -5897988
    .word 104159912, -223638472, -529068494, -377655623
    .word -16718150, -15770510, -16740440, -14314355
    .word -1070484265, -1009805679, -1071911522, -916566235
    .word 9226045, -12731246, 9456909, -10750640
    .word 590755317, -815197765, 605537831, -688377061
    .word -5414501, -3589040, 7128304, 3423359
    .word -346697339, -229810765, 456434311, 219202002
    .word 5289744, 5160702, 7316444, 10569431
    .word 338708991, 330446269, 468481153, 676774020
    .word 12460211, -1523336, 1249141, -5522273
    .word 797843052, -97541129, 79984076, -353598117
    .word -13199301, 943180, 9602605, 156110
    .word -845167918, 60393007, 614866930, 9995921
    .word 8247514, 886885, -9436654, 15814552
    .word 528098741, 56788367, -604240877, 1012625744
    .word 13437860, 15520186, 7725592, 3521193
    .word 860443153, 993777117, 494679416, 225466436
    .word 3273776, -9379380, 99510, -4010226
    .word 209624013, -600573551, 6371751, -256779837
    .word 818194, 4507329, 8585065, -8006625
    .word 52389995, 288609970, 549712558, -512674314
    .word 5615018, 10452843, -5486659, 11021001
    .word 359536696, 669308743, -351317707, 705688617
    .word 10181218, 13898870, -4513415, 7121484
    .word 651916251, 889962205, -288999665, 455997617
    .word 1770402, 10145202, -4911657, -13271796
    .word 113361077, 649610101, -314499603, -849809865
    .word 2580703, -14510528, -2726227, -13357558
    .word 165245673, -929127440, -174563759, -855301314
    .word -6958747, 12954256, 6990763, -12133324
    .word -445577362, 829477378, 447627387, -776912064
    .word 7846360, 11114266, 7253491, 13034445
    .word 502412344, 711660493, 464450192, 834611981
    .word 4827506, -6395632, 3484027, -9425686
    .word 309111308, -409520397, 223086650, -603538583
    .word 5309948, 10750853, 15016926, -15215754
    .word 340002679, 688390700, 961552744, -974283952
    .word 7726949, -9544831, -2734699, 10803435
    .word 494766306, -611167587, -175106232, 691757592
    .word 21714, 6932132, -8921369, -3064923
    .word 1390375, 443873170, -571246528, -196250892
    .word -14671448, 5847060, 15774049, -4915733
    .word -939431351, 374394639, 1010032286, -314760594
    .word 8984801, 14177933, -2561606, -7929652
    .word 575308159, 907830962, -164022868, -507745636
    .word -3102795, 3433779, -15035421, 7482346
    .word -198675884, 219869207, -962737002, 479104067
    .word 6283670, -2923310, 5971289, -1090478
    .word 402351329, -187183232, 382349179, -69824684
    .word 3580443, 8108906, 2493946, -15907096
    .word 229260289, 519223496, 159690513, -1018551453
    .word 12189710, -10100271, 9988535, -522419
    .word 780522531, -646733112, 639578515, -33451149
    .word 15054915, 2162814, -12347814, 12204641
    .word 963985227, 138487713, -790646130, 781478582
    .word 16557307, -11254806, -10350057, 13983623
    .word 1060185285, -720659447, -662727226, 895389047
    .word -9633518, 5925328, -12978712, -2633522
    .word -616846328, 379406238, -831043326, -168627741
    .word -200391, 15640722, -2137163, 9724643
    .word -12831289, 1001495189, -136845247, 622681177
    .word -12030874, 15522419, -13206653, 2484818
    .word -770352062, 993920099, -845638676, 159106036
    .word -16366903, 3194599, -15389433, 7182163
    .word -1047993476, 204554210, -985404837, 459882971
    .word -13483701, -7807383, -10264054, -13106541
    .word -863378410, -499916597, -657220345, -839228378
    .word -3619863, 10490549, 3786154, 11258744
    .word -231784401, 671723106, 242432224, 720911602
    .word -15843908, 4439830, -885527, 3750741
    .word -1014505446, 284287924, -56701413, 240164685
    .word -9801917, 16605911, -7645611, -9032361
    .word -627629129, 1063297461, -489558131, -578353486
    .word -4261308, 4344553, 3014060, -13638590
    .word -272856935, 278187217, 192994070, -873296148
    .word -12134291, 11964225, 10024225, -12197675
    .word -776973983, 766084442, 641863791, -781032540
    .word 15923866, -10916918, -12348713, -3493803
    .word 1019625258, -699024052, -790703694, -223712620
    .word -16038837, -12143483, -12081009, 5414002
    .word -1026986996, -777562558, -773562269, 346665388
    .word -13821996, -10557312, -14658988, 517494
    .word -885039866, -675998025, -938633521, 33135795
    .word 12851201, -8410742, -581429, -16731318
    .word 822878636, -538550436, -37229633, -1071327429
    .word 12119533, 3940789, 1991857, -3577161
    .word 776029009, 252333698, 127541120, -229050138
    .word -15706090, 8165605, -6829838, 8513013
    .word -1005680785, 522854004, -437323156, 545098977
    .word 6252732, -14652921, -8624188, -11158079
    .word 400370329, -938245044, -552217653, -714465895
    .word -1055982, 5610177, 1357677, 12980956
    .word -67615862, 359226721, 86933774, 831187012
    .word -13997502, 8671951, 6358890, -8396224
    .word -896277737, 555275978, 407167760, -537620830
    .word 1517525, -7385769, 4192119, 2138180
    .word 97169043, -472920120, 268426676, 136910367
    .word -4193600, 13508090, -9831579, 16088173
    .word -268521506, 864940068, -629528424, 1030146042
    .word 1921781, -15520017, -1394646, -16275900
    .word 123054065, -993766296, -89300945, -1042166439
    .word -16624902, 7523201, 8080873, 6340374
    .word -1064513478, 481720065, 517428507, 405982157
    .word -5298214, 222464, -12637242, 1329739
    .word -339251336, 14244651, -809178571, 85144868
    .word 16004707, -296957, 1727727, -13811613
    .word 1024801609, -19014532, 110628543, -884375029
    .word 14570591, -7339533, -6287738, -3013703
    .word 932973350, -469959570, -402611808, -192971210
    .word -14172959, -12929935, 13160808, -11835301
    .word -907512470, -827920073, 842703163, -757829275
    .word 16231285, -3091890, -7773366, 4565030
    .word 1039309684, -197977623, -497738446, 292304638
    .word -15667338, -3482, 639805, -8019014
    .word -1003199446, -222957, 40967522, -513467597
    .word -11043791, -1994658, -8675566, 10826849
    .word -707147890, -127720472, -555507451, 693256820
    .word 15761723, -3246200, -14709932, -10328000
    .word 1009243036, -207858287, -941895530, -661314888
    .word 13837516, 13598765, 9299598, 16081976
    .word 886033631, 870746103, 595465009, 1029749241
    .word -14662742, -1990726, -491499, -9486794
    .word -938873895, -127468701, -31471302, -607451405
    .word 3402104, 13688233, -16296115, 4302794
    .word 217841017, 876474852, -1043460831, 275513336
    .word 5531725, -2154240, -5659538, -29420
    .word 354203340, -137938709, -362387368, -1883800
    .word 2343629, -467461, 10880263, 13896315
    .word 150065526, -29932118, 696676986, 889798605
    .word -1908928, -7053921, 12295990, -6255154
    .word -122231071, -451671473, 787327774, -400525413
    .word 5078337, 9551117, 14875827, -5345588
    .word 325172334, 611570088, 952517996, -342284753
    .word 11773375, 13283728, 14259467, -12266490
    .word 753864075, 850573886, 913051687, -785438852
    .word -14991652, -10927263, 4927492, -2771284
    .word -959934417, -699686455, 315513538, -177448816
    .word -8748357, -10331950, -14847483, 1697837
    .word -560168351, -661567811, -950703094, 108714648
    .word -9484454, -291866, 11257948, -9671089
    .word -607301572, -18688549, 720860633, -619252047
    .word -9263050, 12056698, 5269627, 12410638
    .word -593124794, 772005605, 337420874, 794668830
    .word 1612194, 7071620, -8237325, 1313401
    .word 103230819, 452804763, -527446326, 84098725
    .word -13173970, 1004223, 5602684, 6428755
    .word -843545943, 64301667, 358746935, 411641304
    .word 10810602, 12737065, 6706280, -14253690
    .word 692216504, 815570363, 429411581, -912681778
    .word 7794690, 12490397, -11829523, 16380698
    .word 499103848, 799775900, -757459303, 1048876788
    .word -10906535, 12826811, -781615, 4816539
    .word -698359215, 821316913, -50047796, 308409077
    .word -13230591, 15829832, 13993536, 524600
    .word -847171457, 1013604142, 896023789, 33590801
    .word -10868558, 6389413, -15158226, -11738179
    .word -695927500, 409122186, -970600361, -751610431
    .word -16760732, 9400067, 16434839, 11731796
    .word -1073210845, 601898166, 1052343504, 751201719
    .word 7392089, 4702372, -5488242, -453660
    .word 473324798, 301098820, -351419069, -29048423
    .word 8515645, 11655791, 15618988, 950989
    .word 545267508, 746335023, 1000103534, 60893027
    .word -4741240, 6266991, 6747914, 7220795
    .word -303587587, 401283351, 432077458, 462356626
    .word 8737361, -7257906, 2759118, 4189797
    .word 559464263, -464732891, 176669811, 268277995
    .word 11625558, -102530, -4816267, 9563196
    .word 744399166, -6565125, -308391661, 612343522
    .word -14350305, 9804933, 593457, 11176768
    .word -918868159, 627822247, 37999801, 715662575
    .word -8723210, 5724081, -5677164, 11527075
    .word -558558157, 366520138, -363515983, 738093175
    .word 4613772, 16230809, 963485, -12843021
    .word 295425650, 1039279206, 61693162, -822354860
    .word -3374733, -12339179, 12258871, -9811131
    .word -216088417, -790093220, 784950997, -628219113
    .word -12875870, 16693070, -14458988, 13181004
    .word -824458223, 1068878361, -925827269, 843996338
    .word 12995016, -10920386, -10979461, -10671501
    .word 832087292, -699246112, -703028759, -683309691
    .word 3377401, 15640564, -12190460, 8795106
    .word 216259253, 1001485073, -780570555, 563161749
    .word -6203301, -3235059, 5348620, -2386906
    .word -397205200, -207144915, 342478896, -152836607
    .word -5691357, -12146165, 4616144, 10458926
    .word -364424779, -777734290, 295577532, 669698245
    .word -10736854, 229791, -1898933, 6985773
    .word -687494326, 14713808, -121591079, 447307871
    .word -5755659, 12434507, -8691336, 3506409
    .word -368542117, 796197192, -556517224, 224519798
    .word 9354257, 15660784, 3480869, 7960707
    .word 598964893, 1002779785, 222884440, 509734126
    .word -15517614, -8615834, 15501045, 7283329
    .word -993612429, -551682736, 992551495, 466360757
    .word -2672609, 11531938, -9108507, -5419421
    .word -171130531, 738404559, -583229211, -347012373
    .word 2530073, 3995522, 14230745, 8006277
    .word 162003771, 255838321, 911212581, 512652031
    .word 9956729, 472066, 487255, 12833476
    .word 637541937, 30226982, 31199553, 821743682
    .word 5951415, 3575685, 7878071, 13308265
    .word 381076621, 228955628, 504442839, 852145021
    .word -4321421, -7640916, -6360167, -3777245
    .word -276706046, -489257505, -407249528, -241861769
    .word -12659683, -4855250, 2385193, 7469989
    .word -810615496, -310887791, 152726921, 478312833
    .word -5421526, -1065553, 1698990, -1439544
    .word -347147159, -68228705, 108788476, -92175821
    .word -8269294, -4245398, -1681603, 991331
    .word -529493342, -271838197, -107675165, 63476176
    .word 6113314, 9632800, -5833284, -5266899
    .word 391443219, 616800354, -373512544, -337246197
    .word -12575458, -9206441, 9283904, -13328765
    .word -805222463, -589500048, 594460102, -853457662
    .word -4109045, 9470090, 11704557, -11565021
    .word -263107343, 606381827, 749457572, -740522905
    .word -2297230, 6757460, -5680548, -10460093
    .word -147094539, 432688701, -363732665, -669772970
    .word 3285065, -8209150, 1481861, 10420357
    .word 210346862, -525642246, 94885432, 667228623
    .word 13684730, -12920596, -16334909, -10923625
    .word 876250551, -827322085, -1045944860, -699453509
    .word -7129936, 4103948, -16588790, 14823665
    .word -456538810, 262780975, -1062201181, 949177998
    .word 7739696, -9497359, 7434839, 12020679
    .word 495582513, -608127895, 476062134, 769699263
    .word -4865265, -4087673, 11476272, -11950386
    .word -311529065, -261738866, 734840195, -765198313
    .word 15740040, -16161234, -1777784, 9205021
    .word 1007854646, -1034824230, -113833755, 589409124
    .word 3627892, 16226136, -4673912, -5353585
    .word 232298508, 1038979987, -299276490, -342796811
    .word 12187981, 3746953, -12921897, -5067404
    .word 780411821, 239922134, -827405390, -324472280
    .word 8367813, 1626946, -15465631, -10048232
    .word 535801638, 104175408, -990283892, -643400989
    .word -16314701, 8180158, 7092647, 12167067
    .word -1044650916, 523785851, 454151148, 779072671
    .word 11508228, 4908944, -12654997, -2598268
    .word 736886378, 314325886, -810315446, -166370383
    .word -14152284, 6280089, 14784574, 14118437
    .word -906188624, 402122033, 946674951, 904021358
    .word 2144523, 11230659, -9535923, 4718049
    .word 137316517, 719113284, -610597197, 302102638
    .word -14128643, 12838952, 2576042, 1164243
    .word -904674861, 822094317, 164947224, 74547950
    .word -9508154, -7997031, 7733897, -12210524
    .word -608819113, -512059998, 495211196, -781855278
    .word -13757145, 9061919, 12886501, -4229640
    .word -880887375, 580246122, 825138939, -270829193
    .word -6966236, 3648628, -7058566, -11113330
    .word -446056892, 233626260, -451968898, -711600560
    .word 4734337, -6876793, -9476724, -255185
    .word 303145579, -440329744, -606806610, -16339818
    .word -8963780, 9658773, 7839684, 8887211
    .word -573962158, 618463438, 501984871, 569059348
    .word 11778548, -1283283, -460633, -13633951
    .word 754195309, -82170232, -29494913, -872999107
    .word 1978011, 1841236, 15358013, -8198997
    .word 126654543, 117896667, 983392975, -524992136
    .word -14790331, -8709381, 8995993, 8165558
    .word -947043579, -557672668, 576024797, 522850995
    .word -12389077, 15885676, 1956513, 6786808
    .word -793288252, 1017179904, 125277999, 434567890
    .word 7747378, 5212533, -9137209, -3047859
    .word 496074401, 333765073, -585067036, -195158262
    .word 15223484, 13250880, 5391511, 5847533
    .word 974778913, 848470587, 345225261, 374424926
    .word -9707572, -9773937, -6007462, -3117941
    .word -621588099, -625837534, -384665381, -199645701
    .word -4262686, -3419558, -6499418, -6753157
    .word -272945170, -218958619, -416165946, -432413174
    .word -10853126, 4485313, -13629355, -10029320
    .word -694939369, 287200258, -872704819, -642190030
    .word -8861992, 7533309, -1867177, 10085644
    .word -567444544, 482367293, -119557702, 645796527
    .word 1765778, -7292229, 8093362, -13823858
    .word 113064996, -466930636, 518228194, -885159092
    .word 6685059, -4900391, -9764741, 10322499
    .word 428052773, -313778227, -625248703, 660962652
    .word 12177316, -12930992, -16601476, 1562082
    .word 779728928, -827987754, -1063013482, 100022084
    .word -1723904, -11061292, -6290570, 6551078
    .word -110383751, -708268501, -402793144, 419473801
    .word 13184624, 13511515, 12897699, 500602
    .word 844228132, 865159375, 825855961, 32054178
    .word 7244859, -1243443, 15142677, -690470
    .word 463897475, -79619226, 969604739, -44211666
    .word 2746385, 6849732, 15374748, 10862170
    .word 175854501, 438596994, 984464538, 695518468
    .word 13925080, 4816120, 10011316, -453365
    .word 891640465, 308382248, 641037211, -29029534
    .word -3851879, -6537567, 4797572, -3845312
    .word -246640679, -418608674, 307194596, -246220185
    .word 521061, 15319431, -9605589, 196293
    .word 33364194, 980922521, -615057999, 12568889
    .word 5896921, -13447590, 14500742, -11620522
    .word 377587302, -861066177, 928500830, -744076705
    .word 12222564, -3021718, -14050133, -12124206
    .word 782626214, -193484421, -899647766, -776328227
    .word -11898032, -13558536, -14904027, -9361706
    .word -761846020, -868170189, -954323678, -599441862
    .word 6544840, 13355244, -11537419, 5607210
    .word 419074374, 855153146, -738755514, 359036740
    .word -8308927, -11458888, -2185626, -7193404
    .word -532031093, -733727075, -139948394, -460602746
    .word -2668377, -13299978, -8999993, -15126438
    .word -170859550, -851614394, -576280922, -968564935
    .word 4914337, 4520366, 2429591, 2899437
    .word 314671207, 289444746, 155569781, 185654614
    .word -8008960, -8506415, 14098959, 2439848
    .word -512823827, -544676499, 902774157, 156226550
    .word -8035169, -3632213, -11001168, 7114924
    .word -514502022, -232575187, -704418685, 455577572
    .word -13891816, -11322496, 12714257, 8602523
    .word -889510529, -724993723, 814109938, 550830416
    .word -8889741, -8124516, 7486867, 12252838
    .word -569221347, -520223024, 479393553, 784564697
    .word 15383616, -8585130, -2167904, -12343845
    .word 985032367, -549716720, -138813632, -790391990
    .word 14325004, 5863488, -13272160, 4529876
    .word 917248104, 375446544, -849833172, 290053683
    .word 2858163, -5819023, 10098393, 12868761
    .word 183011788, -372599394, 646612862, 824003025
    .word -13300781, 1005547, -16240660, 3546352
    .word -851665811, 64386445, -1039909978, 227077399
    .word -7851356, 9705078, -8839771, -9975389
    .word -502732244, 621428405, -566021705, -638736760
    .word 15370336, 14989692, -6435925, -7907043
    .word 984182032, 959808916, -412100409, -506297953
    .word 15188403, -8222880, -8996140, 13713742
    .word 972532632, -526521395, -576034210, 878108226
    .word -6114132, -9714778, -8040363, -1938740
    .word -391495596, -622049509, -514834601, -124139972
    .word 304118, 1236190, -2569613, 823325
    .word 19473060, 79154807, -164535567, 52718540
    .word -6113653, 3863246, -14225329, 16671720
    .word -391464925, 247368522, -910865788, 1067511294
    .word -13321613, -3050189, 5097821, 4540666
    .word -852999710, -195307455, 326419919, 290744580
    .word -9146026, 8270275, 260568, -6442281
    .word -585631599, 529556157, 16684498, -412507391
    .word 15463413, 7529946, -5589965, -11796097
    .word 990141870, 482151955, -357932521, -755318994
    .word 4218008, -12619981, 11915608, 1215940
    .word 270084381, -808073327, 762971434, 77858174
    .word -3695491, -12734807, 12124324, -14289776
    .word -236626957, -815425781, 776335783, -914992410
    .word -13920870, 9217816, -6257926, -14449454
    .word -891370893, 590228404, -400702908, -925216794
    .word -3601590, 10763823, -14337047, -8710411
    .word -230614358, 689221185, -918019232, -557738621
    .word -14988069, 11945701, 4825458, 16555098
    .word -959704993, 764898327, 308980172, 1060043840
    .word 12332476, -12520629, -1661607, 8137983
    .word 789664019, -801711693, -106394795, 521085333
    .word -12919263, -7171701, -11561657, -15107891
    .word -827236732, -459213075, -740307504, -967377347
    .word 11101398, -10626324, -11459296, -13861496
    .word 710836539, -680416951, -733753200, -887569101
    .word -15994058, 11450189, -9839185, -7880116
    .word -1024119740, 733170067, -630015446, -504573783
    .word 2105579, -12270244, -11992674, 14922725
    .word 134822883, -785679225, -767906067, 955520934
    .word 1826293, -8217611, 12755214, -14881958
    .word 116939848, -526184014, 816732467, -952910572
    .word -13513210, -12493567, -179520, 9560976
    .word -865267908, -799978879, -11494892, 612201372
    .word -6394451, -497622, 11383605, -7656061
    .word -409444776, -31863365, 728906610, -490227258
    .word -279779, 9230582, -10476677, -16735752
    .word -17914603, 591045827, -670834864, -1071611344
    .word -6061303, -5650384, 11176898, -16563724
    .word -388112889, -361801226, 715670899, -1060596174
    .word 10827048, 11843240, 10773417, -8373552
    .word 693269562, 758337619, 689835501, -536169113
    .word -9171810, -12805325, -6452874, 7333755
    .word -587282582, -819941137, -413185675, 469589598
    .word 8807707, -14968020, -1998911, -4673785
    .word 563968606, -958421231, -127992797, -299268358
    .word 2471912, -3273269, -776698, 4653308
    .word 158279648, -209591549, -49732954, 297957190
    .word -12087618, -8828939, 7287199, 5674914
    .word -773985452, -565328118, 466608558, 363371913
    .word -7144860, 2280300, 10733884, 14724585
    .word -457494412, 146010490, 687304153, 942833780
    .word 7060707, -3169901, 10074596, -4361610
    .word 452105989, -202972766, 645089110, -279279399
    .word 10630913, 13399684, -12209579, -7946194
    .word 680710790, 857998695, -781794768, -508804841
    .word -9113542, -4120014, 4728679, -8673826
    .word -583551608, -263809701, 302783290, -555396037
    .word 16268559, 4087626, -6088524, -6738405
    .word 1041696386, 261735857, -389855884, -431468585
    .word -10542453, -3840574, -4424972, 13399262
    .word -675046584, -245916805, -283336547, 857971674
    .word 7147222, -10243598, -2653351, 3457914
    .word 457645654, -655910521, -169897417, 221414602
    .word 8656196, 9125968, 16353334, 693556
    .word 554267166, 584347260, 1047124636, 44409267
    .word 8923153, 232187, -11909079, 1217194
    .word 571360760, 14867227, -762553374, 77938470
    .word -16634675, 12111183, -10590048, -1867688
    .word -1065139256, 775494348, -678094152, -119590422
    .word 10302434, 1743744, 5341598, -9240643
    .word 659677865, 111654131, 342029268, -591690046
    .word 4234185, -428633, -4064373, -1049870
    .word 271120215, -27445913, -260246938, -67224502
    .word -9070956, 229853, -13864737, 15007331
    .word -580824773, 14717778, -887776626, 960938364
    .word 2084256, 15686860, 5323233, 15814900
    .word 133457545, 1004449464, 340853334, 1012648027
    .word 13179805, -5817611, -7363514, -2892658
    .word 843919565, -372508982, -471495104, -185220546
    .word -16119467, -4890006, -1753971, 12411504
    .word -1032149837, -313113262, -112308979, 794724281
    .word -13332951, -1316452, 8452540, 12906087
    .word -853725697, -84294085, 541226815, 826393056
    .word -1991810, -3681885, 1466741, -8687937
    .word -127538111, -235755748, 93917279, -556299582
    .word -3780631, 364774, 6954733, 4249665
    .word -242078579, 23356940, 445320340, 272111419
    .word -6366784, 5391103, 13186655, 11009053
    .word -407673223, 345199136, 844358179, 704923572
    .word 4340882, -6077295, 2017786, -13150169
    .word 277952159, -389136877, 129201387, -842021934
    .word -6495388, -13155290, -13441736, -12874625
    .word -415907900, -842349839, -860691338, -824378504
    .word -3454704, -4609658, 1823798, 6476408
    .word -221209062, -295162225, 116780090, 414692586
    .word -16753300, 10792701, 5882731, -15755717
    .word -1072734964, 691070280, 376678698, -1008858465
    .word 15505839, 4893768, -3773019, 1537631
    .word 992858461, 313354148, -241591173, 98456456
    .word -6458866, 11496888, -3027120, -15796293
    .word -413569350, 736160263, -193830318, -1011456597
    .word -7737795, -11396079, 9996655, 10989154
    .word -495460789, -729705336, 640098449, 703649414
    .word -13264550, -9057489, 14945503, 5072319
    .word -849345894, -579962464, 956979439, 324786994
    .word -3252327, 10178072, -1371504, -1492646
    .word -208250607, 651714809, -87819134, -95576009
    .word 5451882, -15502383, -7803773, -13816929
    .word 349090892, -992637169, -499685444, -884715420
    .word 12480932, -11746745, -13894938, -11389375
    .word 799169844, -752158923, -889710434, -729276070
    .word 14410834, 7659155, -16174983, 15212351
    .word 922743907, 490425371, -1035704596, 974066053
    .word 2604505, -13052233, -6951213, -6537939
    .word 166769746, -835750969, -445094950, -418632494
    .word -15800228, -38678, -5598219, 11402742
    .word -1011708560, -2476601, -358461035, 730131976
    .word -14842882, -6923906, 13845765, -9118648
    .word -950408486, -443346449, 886561825, -583878552
    .word -9793727, 7337769, 14991563, -2377966
    .word -627104713, 469846619, 959928719, -152264167
    .word -3196193, -10190351, 796933, -13039420
    .word -204656276, -652501049, 51028627, -834930536
    .word 9800296, -12171270, 1944269, 2149699
    .word 627525334, -779341795, 124494000, 137647943
    .word 3914684, 4137985, 13144610, -16562745
    .word 250662162, 264960407, 841665985, -1060533487
    .word 384481, -7716303, -1442270, -7928644
    .word 24618804, -494084630, -92350370, -507681092
    .word 10847384, 11011261, -7661430, -4553042
    .word 694571702, 705064953, -490571042, -291537031
    .word -9474757, -12917857, -589285, -14016404
    .word -606680661, -827146704, -37732663, -897488056
    .word -2714547, -6447008, -9454764, 11129607
    .word -173815874, -412810067, -605400484, 712642797
    .word -16364317, 5011764, 4362252, -7102206
    .word -1047827891, 320909581, 279320507, -454763223
    .word 3686954, 6318659, 11461982, -4296832
    .word 236080323, 404591718, 733925188, -275131581
    .word 1082918, 5043296, -6499707, 6829900
    .word 69340608, 322928614, -416184451, 437327126
    .word 5406980, 5265796, 11780704, 5244210
    .word 346215760, 337175570, 754333360, 335793392
    .word -8104054, -4382957, 988453, -15119161
    .word -518912816, -280646274, 63291894, -968098980
    .word 13059232, -11518989, -9273804, -2633062
    .word 836199123, -737575418, -593813386, -168598286
    .word 10437408, 11252509, -5050165, -11490713
    .word 668320420, 720512367, -323368445, -735764870
    .word 4209803, 8424325, 6397875, -5463105
    .word 269559005, 539420173, 409664019, -349809515
    .word -8858792, 3206394, 1782657, 1287354
    .word -567239644, 205309459, 114145780, 82430903
    .word -2996046, 14131908, 1189891, -8016161
    .word -191840610, 904883923, 76190224, -513284916
    .word -6293486, 4129791, 7830889, -5902246
    .word -402979859, 264435735, 501421716, -377928268
    .word -10794671, 8949531, 6461252, -10027767
    .word -691196422, 573049776, 413722128, -642090590
    .word -12141292, -7597426, 2189286, -16181347
    .word -777422266, -486472785, 140182748, -1036112091
    .word -16460002, 8835100, -9681031, -4354319
    .word -1053954723, 565722615, -619888646, -278812547
    .word -2015316, -3037850, 12484415, 3034334
    .word -129043230, -194517373, 799392865, 194292239
    .word 1454547, -6257007, -6813343, 326088
    .word 93136482, -400644063, -436266960, 20879827
    .word 12659089, -4587688, -8271101, -9759892
    .word 810577462, -293755459, -529609046, -624938215
    .word -2504765, -8957193, -7721120, -1105017
    .word -160383267, -573540384, -494393068, -70755635
    .word 9391724, -13511319, -8532050, 9711656
    .word 601363953, -865146825, -546317941, 621849603
    .word -9657314, 2451064, -4227620, -4871192
    .word -618370016, 156944724, -270699850, -311908578
    .word -2583998, 12130308, 5922635, 445422
    .word -165456656, 776718946, 379233801, 28520933
    .word 7973484, 6962304, 4680412, 16665015
    .word 510552254, 445805121, 299692693, 1067081964
    .word -3875105, -9320376, -15885663, -13257044
    .word -248127869, -596795450, -1017179071, -848865276
    .word -1608942, 9233937, 9051702, 3826566
    .word -103022589, 591260652, 579591915, 245019855
    .word 441433, 5535301, 14599814, -12269779
    .word 28265513, 354432316, 934844535, -785649450
    .word -6005586, -5986190, 3260205, -4988286
    .word -384545259, -383303308, 208755045, -319406255
    .word 2434719, -16348676, -636743, -16744789
    .word 155898133, -1046826378, -40771459, -1072189994
    .word -1122057, 8008312, 5860676, -6091961
    .word -71846727, 512782335, 375266488, -390075959
    .word -10522988, -2976922, -8526977, -3197302
    .word -673800216, -190616077, -545993110, -204727286
    .word -14504201, 6271862, 2480067, 14272030
    .word -928722314, 401595247, 158801823, 913856112
    .word 16123181, 14036227, 8410995, 11038550
    .word 1032387649, 898757348, 538566636, 706812302
    .word 7694833, 816333, -9325310, -9450385
    .word 492709878, 52270833, -597111380, -605120091
    .word 4900567, 680366, -5943458, -5156257
    .word 313789496, 43564695, -380567124, -330161650
    .word -7796596, 11092988, -1602949, 1552529
    .word -499225892, 710298036, -102638850, 99410393
    .word -7918399, -11652473, -10430294, -2787391
    .word -507025092, -746122567, -667864902, -178480167
    .word -2934971, 3032673, 14056798, -2073447
    .word -187929901, 194185884, 900074535, -132765431
    .word -2095494, -13779101, -6340478, -5174592
    .word -134177128, -882293245, -405988817, -331335663
    .word -5489875, -16458048, 5239763, 7128498
    .word -351523632, -1053829606, 335508645, 456446733
    .word 2452417, -307004, 6378849, -7871983
    .word 157031359, -19657854, 408445760, -504053017
    .word 8757559, 13134316, 1089757, 2858680
    .word 560757567, 841006847, 69778517, 183044892
    .word -10424339, -1541065, -16548644, -10206821
    .word -667483596, -98676339, -1059630582, -653555643
    .word 9359892, -3171426, -9348264, -4765257
    .word 599325710, -203070413, -598581154, -305125426
    .word -2314362, 9140538, -11952539, 7628942
    .word -148191523, 585280196, -765336172, 488490794
    .word -3983588, 8676987, 4856490, -14729074
    .word -255074172, 555598440, 310967190, -943121216
    .word 6730069, 13058423, -12256066, -15491796
    .word 430934821, 836147322, -784771390, -991959270
    .word 3019175, 5324050, 8516767, -11489282
    .word 193321590, 340905648, 545339351, -735673242
    .word -2192338, 7216252, -8903300, 6474118
    .word -140378172, 462065732, -570089547, 414545955
    .word 1433595, 9601260, 13063885, -14824682
    .word 91794899, 614780808, 836497061, -949243117
    .word -6542640, -9526760, 15968358, 10902255
    .word -418933505, -610010478, 1022474136, 698085161
    .word -2414503, 14278692, -11543308, -7266617
    .word -154603677, 914282688, -739132595, -465290667
    .word -8789951, -10476556, 2454198, -3244521
    .word -562831667, -670827116, 157145398, -207750779
    .word -6859733, -6619010, 11847664, -5675245
    .word -439237370, -423823572, 758620894, -363393107
    .word -16083485, -14684018, 12086541, -1770453
    .word -1029845864, -940236224, 773916490, -113364342
    .word 956356, -1900436, 15773159, 13971912
    .word 61236683, -121687318, 1009975298, 894639177
    .word -12634643, -1525800, -5721805, 247251
    .word -809012153, -97698902, -366374403, 15831794
    .word -4932339, -10911154, 5297196, 7507523
    .word -315823897, -698654975, 339186152, 480716182
    .word -12958522, -7744139, -13661941, 3023013
    .word -829750535, -495867004, -874791342, 193567342
    .word 1654869, 1600766, -14071322, 945887
    .word 105963353, 102499069, -901004525, 60566340
    .word -13464684, 3252014, -7750122, 317793
    .word -862160727, 208230565, -496250103, 20348687
    .word -9461337, -2321142, 10757066, -10668211
    .word -605821361, -148625655, 688788526, -683099028
    .word 7382401, 9307472, -7194831, -4859677
    .word 472704463, 595969191, -460694119, -311171258
    .word 7054995, 14302661, 8392121, -9009638
    .word 451740243, 915817453, 537358110, -576898504
    .word 959019, -1961557, -10770271, -15665199
    .word 61407198, -125600973, -689634059, -1003062483
    .word -3306478, 9179195, 6353594, 11901054
    .word -211717964, 587755452, 406828651, 762039523
    .word 4476561, 13077084, 5765705, -9278272
    .word 286639856, 837342210, 369185375, -594099478
    .word 12919604, 8435877, -11395872, -4971325
    .word 827258566, 540159862, -729692081, -318320220
    .word 13451393, 14252427, 15728020, 16582200
    .word 861309688, 912600907, 1007084991, 1061779215
    .word 2692051, 1587057, -11435582, -9607998
    .word 172375427, 101621265, -732234763, -615212250
    .word -15151574, -15556246, -10109437, 10135942
    .word -970174425, -996086084, -647320023, 649017172
    .word 13953944, -9347224, -9663038, 8214912
    .word 893488663, -598514562, -618736531, 526011194
    .word -15240698, 8019772, 16074529, -1585562
    .word -975881147, 513516133, 1029272400, -101525538
    .word 5804345, 2530702, -8287492, -8747390
    .word 371659543, 162044046, -530658583, -560106433
    .word -3528411, 16703645, -12825186, -13159552
    .word -225928614, 1069555492, -821212862, -842622740
    .word -13679621, -1165619, -12025335, 14276175
    .word -875923415, -74636057, -769997392, 914121521
    .word 10598830, -15046227, 11483402, 9725366
    .word 678656475, -963428924, 735296738, 622727472
    .word -8784856, -4963940, -12361464, -16460517
    .word -562505428, -317847349, -791520157, -1053987699
    .word -6139687, 9167030, -6273529, -12492054
    .word -393131915, 586976512, -401701988, -799882000
    .word 5001461, -2164298, 4663564, 2102530
    .word 320249866, -138582735, 298613895, 134627652
    .word 5292845, -15602554, -15570315, -7091392
    .word 338907552, -999051244, -996986940, -454070789
    .word -242917, -15342309, -8802883, 13788013
    .word -15554282, -982387428, -563659720, 882863892
    .word -10197804, -769990, 8277572, 11607237
    .word -652978274, -49303432, 530023393, 743226049
    .word -6629286, 3355817, -4480559, -15660254
    .word -424481558, 214877202, -286895853, -1002745848
    .word -4804125, -14185372, -3561958, 14384514
    .word -307614193, -908307290, -228076671, 921058604
    .word 13935801, 10728560, -3931000, 957176
    .word 892326944, 686963251, -251706896, 61289189
    .word -15366862, 178161, -11255174, -9648936
    .word -983959588, 11407874, -720683011, -617833562
    .word -12475334, 13309390, -16712099, -909892
    .word -798811397, 852217056, -1070096812, -58261534
.Lwntt_bottom0:
    .word 9793727, 627104713
    .word 12389077, 793288252
    .word 9801917, 627629129
    .word 12389077, 793288252
    .word -9801917, -627629129
    .word -12389077, -793288252
    .word -9793727, -627104713
    .word -12389077, -793288252
.Lwntt_constants1:
    .word 33540097, 33540097, 33540097, 33540097
    .word 171980801, 171980801, 171980801, 171980801
    .word 10062029, 10062029, 10062029, 10062029
    .word 644245088, 644245088, 644245088, 644245088
    .word 64, 64, 64, 64
    .word 33554431, 33554431, 33554431, 33554431
    .word 14335, 14335, 14335, 14335
.Lwntt_f1_512:
    .word 1, 64
    .word 6041499, 386821192
    .word 1467624, 93968081
    .word -11114544, -711634838
    .word 8716133, 558070929
    .word -13668282, -875143924
    .word 14222774, 910646579
    .word -2707529, -173355916
    .word 5101026, 326605195
    .word -5089118, -325842757
    .word 3751145, 240175887
    .word -1675090, -107251580
    .word -1092100, -69924273
    .word -13796351, -883343843
    .word -11555061, -739839976
    .word -1141997, -73119046
    .word -8080118, -517348572
    .word 9982059, 639124821
    .word -4243924, -271727222
    .word -2530620, -162028901
    .word 11916615, 762989321
    .word -3085779, -197574263
    .word -4466823, -285998855
    .word -11721671, -750507573
    .word -3439320, -220210558
    .word 11932469, 764004411
    .word -11677665, -747689985
    .word -13583245, -869699230
    .word -2032609, -130142575
    .word -3066378, -196332068
    .word -15983739, -1023396508
    .word -13890800, -889391162
    .word -7423851, -475329533
    .word 4459728, 285544581
    .word 11530232, 738250241
    .word -11922890, -763391093
    .word -7010836, -448885275
    .word -14887199, -953187953
    .word -7916489, -506871840
    .word 13602952, 870961017
    .word -5490948, -351570869
    .word 13968932, 894393748
    .word -1501459, -96134446
    .word -9653003, -618056236
    .word 7109484, 455201445
    .word -10843139, -694257494
    .word -6509908, -416812181
    .word -15368534, -984006560
    .word 652440, 41774007
    .word 16327926, 1045433890
    .word 373307, 23901859
    .word -2875378, -184102844
    .word -3171927, -203090091
    .word 7702571, 493175236
    .word 1571667, 100629679
    .word -10391964, -665369953
    .word -3341676, -213958671
    .word -8705308, -557377833
    .word 9705807, 621437136
    .word 8341145, 534061440
    .word -3903332, -249920018
    .word -1254162, -80300674
    .word -8695665, -556760417
    .word 8732175, 559098056
    .word 6718443, 430164125
    .word 12698888, 813076191
    .word -3066725, -196354286
    .word 642219, 41119583
    .word 13485224, 863423204
    .word -7788238, -498660268
    .word -1429693, -91539459
    .word -8269688, -529486237
    .word 16708888, 1069825879
    .word -6620989, -423924403
    .word -7318080, -468557295
    .word 13922413, 891415259
    .word -13520677, -865693166
    .word 5583633, 357505244
    .word -9553532, -611687371
    .word -10401533, -665982631
    .word 8681621, 555861217
    .word 901279, 57706509
    .word 9129756, 584554115
    .word -15654390, -1002309163
    .word 15048923, 963542713
    .word 6735058, 431227940
    .word 6694452, 428628045
    .word -2144484, -137305635
    .word 4267741, 273252162
    .word 5896173, 377516353
    .word -6296881, -403172626
    .word -13563145, -868412280
    .word -16593946, -1062466447
    .word 14430759, 923963308
    .word -7732022, -495060906
    .word 455869, 29188086
    .word -12957524, -829635970
    .word -13569700, -868831979
    .word -7765334, -497193785
    .word -13376819, -856482319
    .word -986786, -63181296
    .word -15010755, -961098917
    .word -2968101, -190039652
    .word -2383610, -152616240
    .word -2624052, -168011105
    .word -11125540, -712338883
    .word -14214811, -910136729
    .word 14664968, 938959091
    .word 9635130, 616911875
    .word 12291229, 786974864
    .word 8355241, 534963969
    .word -1239711, -79375414
    .word -7866107, -503646014
    .word -13514802, -865317006
    .word 13967632, 894310512
    .word -7067461, -452510824
    .word -5778674, -369993203
    .word 234877, 15038553
    .word -5263253, -336992161
    .word -13994718, -896044757
    .word 9158810, 586414366
    .word -1270045, -81317620
    .word -7606765, -487041032
    .word 8827598, 565207738
    .word -16049813, -1027627051
    .word -5661232, -362473703
    .word -14791600, -947067002
    .word -7123928, -456126257
    .word -14776120, -946075859
    .word 5490156, 351520159
    .word -2602269, -166616397
    .word 13046646, 835342216
    .word -8673660, -555351495
    .word -1026838, -65745720
    .word 2671152, 171026793
    .word 11545492, 739227298
    .word 13165294, 842938933
    .word -15853392, -1015050734
    .word -10558110, -676007842
    .word 13788486, 882840268
    .word -12057222, -771992016
    .word -3927395, -251460708
    .word -15064201, -964520923
    .word -6409836, -410404836
    .word 9270969, 593595610
    .word -3363395, -215349281
    .word -15162625, -970822751
    .word -2527699, -161841877
    .word -16495925, -1056190422
    .word -9288491, -594717497
    .word -3235951, -207189379
    .word -8830801, -565412818
    .word -15775612, -1010070687
    .word 475140, 30421957
    .word -4906982, -314181071
    .word -5289367, -338664171
    .word -9083316, -581580685
    .word -13583552, -869718886
    .word -12067467, -772647976
    .word 15934412, 1020238230
    .word 8631472, 552650309
    .word -6535871, -418474523
    .word -3773402, -241600944
    .word -1719280, -110080948
    .word 4239210, 271425397
    .word -1553313, -99454521
    .word 12503928, 800593419
    .word 7414681, 474742402
    .word 3234686, 207108384
    .word 13476682, 862876283
    .word 3936587, 252049248
    .word 6122377, 391999597
    .word 13690650, 876576088
    .word -11023955, -705834664
    .word -5233802, -335106491
    .word -16022254, -1025862521
    .word -1031799, -66063359
    .word 15641331, 1001473030
    .word 8863877, 567530586
    .word 12498610, 800252921
    .word 10135925, 648976453
    .word 13252855, 848545232
    .word -10569337, -676726677
    .word 3955347, 253250401
    .word 12655854, 810320838
    .word 9897253, 633694917
    .word -1086346, -69555859
    .word 1448403, 92737411
    .word 14589088, 934100695
    .word 6736806, 431339859
    .word 2104149, 134723092
    .word 14214896, 910142172
    .word -4239008, -271412464
    .word 14492619, 927924040
    .word 15635344, 1001089698
    .word -5366070, -343575261
    .word 13339136, 854069576
    .word 9358405, 599193905
    .word -15384581, -985034007
    .word -16401683, -1050156356
    .word 10513692, 673163875
    .word -10774971, -689892877
    .word -8457139, -541488229
    .word 13055044, 835879918
    .word 15208278, 973745792
    .word 14863915, 951697141
    .word 4820591, 308649684
    .word -8401325, -537914606
    .word 1144992, 73310808
    .word -9282757, -594350364
    .word -8200886, -525081027
    .word -12039132, -770833761
    .word 13153489, 842183090
    .word 4037232, 258493281
    .word 4370719, 279845571
    .word 12120942, 776071839
    .word -4989691, -319476710
    .word -11265052, -721271467
    .word -13185689, -844244771
    .word -7742432, -495727431
    .word -3866846, -247583916
    .word 3360868, 215187484
    .word 9038787, 578729611
    .word -16747479, -1072296759
    .word -3652673, -233870985
    .word -14075968, -901246979
    .word -3315345, -212272766
    .word -10675210, -683505445
    .word 15521607, 993807419
    .word -11370594, -728029042
    .word -14289080, -914891977
    .word -15546694, -995413673
    .word 15983524, 1023382742
    .word -10507799, -672786561
    .word -6254436, -400454985
    .word 3820345, 244606580
    .word -7253395, -464415686
    .word -925016, -59226326
    .word 1263253, 80882746
    .word -6715812, -429995669
    .word -15520997, -993768362
    .word 7274314, 465755074
    .word 3957101, 253362705
    .word 10774448, 689859391
    .word 1522280, 97467560
    .word -9200165, -589062217
    .word -4738547, -303396624
    .word -11948282, -765016876
    .word -349766, -22394591
    .word 15792057, 1011123616
    .word 6208601, 397520291
    .word -8886178, -568958460
    .word -13398160, -857848727
    .word -4484077, -287103583
    .word -9123941, -584181796
    .word -3050581, -195320628
.Lwntt_f1_256:
    .word 1, 64
    .word 1467624, 93968081
    .word 8716133, 558070929
    .word 14222774, 910646579
    .word 5101026, 326605195
    .word 3751145, 240175887
    .word -1092100, -69924273
    .word -11555061, -739839976
    .word -8080118, -517348572
    .word -4243924, -271727222
    .word 11916615, 762989321
    .word -4466823, -285998855
    .word -3439320, -220210558
    .word -11677665, -747689985
    .word -2032609, -130142575
    .word -15983739, -1023396508
    .word -7423851, -475329533
    .word 11530232, 738250241
    .word -7010836, -448885275
    .word -7916489, -506871840
    .word -5490948, -351570869
    .word -1501459, -96134446
    .word 7109484, 455201445
    .word -6509908, -416812181
    .word 652440, 41774007
    .word 373307, 23901859
    .word -3171927, -203090091
    .word 1571667, 100629679
    .word -3341676, -213958671
    .word 9705807, 621437136
    .word -3903332, -249920018
    .word -8695665, -556760417
    .word 6718443, 430164125
    .word -3066725, -196354286
    .word 13485224, 863423204
    .word -1429693, -91539459
    .word 16708888, 1069825879
    .word -7318080, -468557295
    .word -13520677, -865693166
    .word -9553532, -611687371
    .word 8681621, 555861217
    .word 9129756, 584554115
    .word 15048923, 963542713
    .word 6694452, 428628045
    .word 4267741, 273252162
    .word -6296881, -403172626
    .word -16593946, -1062466447
    .word -7732022, -495060906
    .word -12957524, -829635970
    .word -7765334, -497193785
    .word -986786, -63181296
    .word -2968101, -190039652
    .word -2624052, -168011105
    .word -14214811, -910136729
    .word 9635130, 616911875
    .word 8355241, 534963969
    .word -7866107, -503646014
    .word 13967632, 894310512
    .word -5778674, -369993203
    .word -5263253, -336992161
    .word 9158810, 586414366
    .word -7606765, -487041032
    .word -16049813, -1027627051
    .word -14791600, -947067002
    .word -14776120, -946075859
    .word -2602269, -166616397
    .word -8673660, -555351495
    .word 2671152, 171026793
    .word 13165294, 842938933
    .word -10558110, -676007842
    .word -12057222, -771992016
    .word -15064201, -964520923
    .word 9270969, 593595610
    .word -15162625, -970822751
    .word -16495925, -1056190422
    .word -3235951, -207189379
    .word -15775612, -1010070687
    .word -4906982, -314181071
    .word -9083316, -581580685
    .word -12067467, -772647976
    .word 8631472, 552650309
    .word -3773402, -241600944
    .word 4239210, 271425397
    .word 12503928, 800593419
    .word 3234686, 207108384
    .word 3936587, 252049248
    .word 13690650, 876576088
    .word -5233802, -335106491
    .word -1031799, -66063359
    .word 8863877, 567530586
    .word 10135925, 648976453
    .word -10569337, -676726677
    .word 12655854, 810320838
    .word -1086346, -69555859
    .word 14589088, 934100695
    .word 2104149, 134723092
    .word -4239008, -271412464
    .word 15635344, 1001089698
    .word 13339136, 854069576
    .word -15384581, -985034007
    .word 10513692, 673163875
    .word -8457139, -541488229
    .word 15208278, 973745792
    .word 4820591, 308649684
    .word 1144992, 73310808
    .word -8200886, -525081027
    .word 13153489, 842183090
    .word 4370719, 279845571
    .word -4989691, -319476710
    .word -13185689, -844244771
    .word -3866846, -247583916
    .word 9038787, 578729611
    .word -3652673, -233870985
    .word -3315345, -212272766
    .word 15521607, 993807419
    .word -14289080, -914891977
    .word 15983524, 1023382742
    .word -6254436, -400454985
    .word -7253395, -464415686
    .word 1263253, 80882746
    .word -15520997, -993768362
    .word 3957101, 253362705
    .word 1522280, 97467560
    .word -4738547, -303396624
    .word -349766, -22394591
    .word 6208601, 397520291
    .word -13398160, -857848727
    .word -9123941, -584181796
.Lwntt_f1_128:
    .word 1, 64
    .word 8716133, 558070929
    .word 5101026, 326605195
    .word -1092100, -69924273
    .word -8080118, -517348572
    .word 11916615, 762989321
    .word -3439320, -220210558
    .word -2032609, -130142575
    .word -7423851, -475329533
    .word -7010836, -448885275
    .word -5490948, -351570869
    .word 7109484, 455201445
    .word 652440, 41774007
    .word -3171927, -203090091
    .word -3341676, -213958671
    .word -3903332, -249920018
    .word 6718443, 430164125
    .word 13485224, 863423204
    .word 16708888, 1069825879
    .word -13520677, -865693166
    .word 8681621, 555861217
    .word 15048923, 963542713
    .word 4267741, 273252162
    .word -16593946, -1062466447
    .word -12957524, -829635970
    .word -986786, -63181296
    .word -2624052, -168011105
    .word 9635130, 616911875
    .word -7866107, -503646014
    .word -5778674, -369993203
    .word 9158810, 586414366
    .word -16049813, -1027627051
    .word -14776120, -946075859
    .word -8673660, -555351495
    .word 13165294, 842938933
    .word -12057222, -771992016
    .word 9270969, 593595610
    .word -16495925, -1056190422
    .word -15775612, -1010070687
    .word -9083316, -581580685
    .word 8631472, 552650309
    .word 4239210, 271425397
    .word 3234686, 207108384
    .word 13690650, 876576088
    .word -1031799, -66063359
    .word 10135925, 648976453
    .word 12655854, 810320838
    .word 14589088, 934100695
    .word -4239008, -271412464
    .word 13339136, 854069576
    .word 10513692, 673163875
    .word 15208278, 973745792
    .word 1144992, 73310808
    .word 13153489, 842183090
    .word -4989691, -319476710
    .word -3866846, -247583916
    .word -3652673, -233870985
    .word 15521607, 993807419
    .word 15983524, 1023382742
    .word -7253395, -464415686
    .word -15520997, -993768362
    .word 1522280, 97467560
    .word -349766, -22394591
    .word -13398160, -857848727
.Lwntt_f1_64:
    .word 1, 64
    .word 5101026, 326605195
    .word -8080118, -517348572
    .word -3439320, -220210558
    .word -7423851, -475329533
    .word -5490948, -351570869
    .word 652440, 41774007
    .word -3341676, -213958671
    .word 6718443, 430164125
    .word 16708888, 1069825879
    .word 8681621, 555861217
    .word 4267741, 273252162
    .word -12957524, -829635970
    .word -2624052, -168011105
    .word -7866107, -503646014
    .word 9158810, 586414366
    .word -14776120, -946075859
    .word 13165294, 842938933
    .word 9270969, 593595610
    .word -15775612, -1010070687
    .word 8631472, 552650309
    .word 3234686, 207108384
    .word -1031799, -66063359
    .word 12655854, 810320838
    .word -4239008, -271412464
    .word 10513692, 673163875
    .word 1144992, 73310808
    .word -4989691, -319476710
    .word -3652673, -233870985
    .word 15983524, 1023382742
    .word -15520997, -993768362
    .word -349766, -22394591
.Lwntt_f1_32:
    .word 1, 64
    .word -8080118, -517348572
    .word -7423851, -475329533
    .word 652440, 41774007
    .word 6718443, 430164125
    .word 8681621, 555861217
    .word -12957524, -829635970
    .word -7866107, -503646014
    .word -14776120, -946075859
    .word 9270969, 593595610
    .word 8631472, 552650309
    .word -1031799, -66063359
    .word -4239008, -271412464
    .word 1144992, 73310808
    .word -3652673, -233870985
    .word -15520997, -993768362
.Lwntt_f1_16:
    .word 1, 64
    .word -7423851, -475329533
    .word 6718443, 430164125
    .word -12957524, -829635970
    .word -14776120, -946075859
    .word 8631472, 552650309
    .word -4239008, -271412464
    .word -3652673, -233870985
.Lwntt_f1_pair2048:
    .word 1, 3232679, -8665637, 2904429
    .word 64, 206979881, -554837804, 185962902
    .word -14776120, 11718040, 6716002, 6140773
    .word -946075859, 750275090, 430007834, 393177444
    .word 1, -8665637, 6041499, 4479474
    .word 64, -554837804, 386821192, 286808865
    .word 6041499, -3836794, 4479474, -568225
    .word 386821192, -245659766, 286808865, -36381943
    .word 5490156, 1979889, -10497588, 1224796
    .word 351520159, 126767053, -672132778, 78420446
    .word 1467624, 4844457, -11114544, -10863194
    .word 93968081, 310177761, -711634838, -695541563
    .word 1467624, 9943755, 4844457, -1221034
    .word 93968081, 636672317, 310177761, -78179576
    .word -2602269, -7999790, 3253470, -12390936
    .word -166616397, -512205382, 208311074, -793358840
    .word 8716133, 11598108, -13668282, -362688
    .word 558070929, 742596161, -875143924, -23221953
    .word -11114544, 8847680, -10863194, 324408
    .word -711634838, 566493535, -695541563, 20770986
    .word 13046646, -13689859, -2694350, -7953914
    .word 835342216, -876525442, -172512100, -509268064
    .word 14222774, -4652302, -2707529, -8273922
    .word 910646579, -297874585, -173355916, -529757329
    .word 8716133, -5197744, 11598108, -4960603
    .word 558070929, -332797793, 742596161, -317614282
    .word -8673660, -6384207, 1826069, 4296754
    .word -555351495, -408763879, 116918365, 275109787
    .word 5101026, -5443964, -5089118, -15623060
    .word 326605195, -348562608, -325842757, -1000303186
    .word -13668282, -14581327, -362688, 7289677
    .word -875143924, -933603779, -23221953, 466738726
    .word -1026838, -7779009, -15908391, 7359738
    .word -65745720, -498069359, -1018572175, 471224547
    .word 3751145, -5094875, -1675090, 3921991
    .word 240175887, -326211363, -107251580, 251114704
    .word 14222774, -7718673, -4652302, 14057839
    .word 910646579, -494206205, -297874585, 900086228
    .word 2671152, 11923364, -5220632, 11495138
    .word 171026793, 763421442, -334263251, 736003265
    .word -1092100, 1317986, -13796351, -9167368
    .word -69924273, 84387156, -883343843, -586962312
    .word -2707529, -15507265, -8273922, -14603321
    .word -173355916, -992889138, -529757329, -935011996
    .word 11545492, -13766980, -6590508, 8204438
    .word 739227298, -881463295, -421972786, 525308452
    .word -11555061, -16588920, -1141997, -8323149
    .word -739839976, -1062144645, -73119046, -532909203
    .word 5101026, -9061396, -5443964, 1416635
    .word 326605195, -580177205, -348562608, 90703390
    .word 13165294, 6198938, 8480409, 5781500
    .word 842938933, 396901595, 542978145, 370174144
    .word -8080118, -10275138, 9982059, 16559327
    .word -517348572, -657889893, 639124821, 1060249884
    .word -5089118, -228428, -15623060, 4683890
    .word -325842757, -14625640, -1000303186, 299897081
    .word -15853392, 5417862, 6080159, 1131924
    .word -1015050734, 346891366, 389296490, 72474098
    .word -4243924, -9039748, -2530620, 13303721
    .word -271727222, -578791141, -162028901, 851802048
    .word 3751145, -6702410, -5094875, 3992404
    .word 240175887, -429137575, -326211363, 255623062
    .word -10558110, -7587841, -7416544, -6203351
    .word -676007842, -485829378, -474861685, -397184148
    .word 11916615, 1950083, -3085779, -4138191
    .word 762989321, 124858654, -197574263, -264957418
    .word -1675090, -13145557, 3921991, 12336822
    .word -107251580, -841675225, 251114704, 789894064
    .word 13788486, -35999, 10925269, -2175834
    .word 882840268, -2304921, 699516061, -139312893
    .word -4466823, 12135782, -11721671, -1823812
    .word -285998855, 777022004, -750507573, -116773856
    .word -1092100, -11665777, 1317986, -6397513
    .word -69924273, -746928828, 84387156, -409615827
    .word -12057222, -13933553, 2627760, 4201850
    .word -771992016, -892128524, 168248519, 269033335
    .word -3439320, 752155, 11932469, -2821603
    .word -220210558, 48158494, 764004411, -180659773
    .word -13796351, -1590810, -9167368, -352194
    .word -883343843, -101855354, -586962312, -22550050
    .word -3927395, -7343601, 8219036, 12896857
    .word -251460708, -470191337, 526243124, 825751623
    .word -11677665, 9057256, -13583245, 9334930
    .word -747689985, 579912132, -869699230, 597690863
    .word -11555061, 4231063, -16588920, 4054874
    .word -739839976, 270903767, -1062144645, 259622851
    .word -15064201, 12652343, -10871208, -13410214
    .word -964520923, 810096038, -696054678, -858620513
    .word -2032609, 1496607, -3066378, 10344633
    .word -130142575, 95823785, -196332068, 662339474
    .word -1141997, 15216730, -8323149, -1932189
    .word -73119046, 974286951, -532909203, -123712948
    .word -6409836, -4464432, -6614907, -13162436
    .word -410404836, -285845766, -423534989, -842755943
    .word -15983739, 16019529, -13890800, 6134651
    .word -1023396508, 1025688047, -889391162, 392785468
    .word -8080118, -3954268, -10275138, 10988666
    .word -517348572, -253181315, -657889893, 703575203
    .word 9270969, 11260728, 10672623, 9307579
    .word 593595610, 720994613, 683339806, 595939651
    .word -7423851, 9894909, 4459728, -8439068
    .word -475329533, 633544837, 285544581, -540331190
    .word 9982059, -657251, 16559327, -12367877
    .word 639124821, -42082042, 1060249884, -791882433
    .word -3363395, -16060521, -15194318, 12515377
    .word -215349281, -1028312656, -972851970, 801326468
    .word 11530232, 15967738, -11922890, 6424855
    .word 738250241, 1022372006, -763391093, 411366462
    .word -4243924, -2715516, -9039748, 10948686
    .word -271727222, -173867303, -578791141, 701015389
    .word -15162625, 814589, 4658267, -16683379
    .word -970822751, 52155978, 298256508, -1068192605
    .word -7010836, 2040127, -14887199, 9764522
    .word -448885275, 130623933, -953187953, 625196502
    .word -2530620, 15848096, 13303721, 4280697
    .word -162028901, 1014711645, 851802048, 274081700
    .word -2527699, 196101, -9788818, 2473265
    .word -161841877, 12555828, -626752111, 158356613
    .word -7916489, 14889058, 13602952, 3130635
    .word -506871840, 953306980, 870961017, 200446274
    .word 11916615, 12031944, 1950083, -3029181
    .word 762989321, 770373532, 124858654, -193950443
    .word -16495925, 7149068, 5855807, 14190444
    .word -1056190422, 457735904, 374931825, 908576575
    .word -5490948, -2037793, 13968932, 4253404
    .word -351570869, -130474493, 894393748, 272334202
    .word -3085779, -5022686, -4138191, -8995336
    .word -197574263, -321589292, -264957418, -575947558
    .word -9288491, -5038333, -7400228, 13154729
    .word -594717497, -322591128, -473817014, 842262484
    .word -1501459, -10544536, -9653003, 15558747
    .word -96134446, -675138734, -618056236, 996185395
    .word -4466823, 11812011, 12135782, 7581309
    .word -285998855, 756291804, 777022004, 485411152
    .word -3235951, -3529496, 9677870, 16054361
    .word -207189379, -225984288, 619648404, 1027918247
    .word 7109484, -13346664, -10843139, -9391345
    .word 455201445, -854551574, -694257494, -601302966
    .word -11721671, -5539501, -1823812, 13658700
    .word -750507573, -354679589, -116773856, 874530414
    .word -8830801, 5514216, 751686, 13059241
    .word -565412818, 353060657, 48128465, 836148640
    .word -6509908, 1803022, -15368534, 4146900
    .word -416812181, 115442727, -984006560, 265515032
    .word -3439320, -10783750, 752155, -13658770
    .word -220210558, -690454974, 48158494, -874534896
    .word -15775612, -6916727, 14623611, 15066249
    .word -1010070687, -442859725, 936311111, 964652051
    .word 652440, 12406913, 16327926, 4584271
    .word 41774007, 794381805, 1045433890, 293518740
    .word 11932469, 13656594, -2821603, -6764996
    .word 764004411, 874395572, -180659773, -433144791
    .word 475140, 6357945, -8456460, 3103995
    .word 30421957, 407082392, -541444754, 198740585
    .word 373307, -595909, -2875378, 10384389
    .word 23901859, -38154476, -184102844, 664884946
    .word -11677665, 8181196, 9057256, 4651607
    .word -747689985, 523820329, 579912132, 297830086
    .word -4906982, -9408919, -10199066, 11354350
    .word -314181071, -602428183, -653019204, 726988982
    .word -3171927, -12320941, 7702571, -6774385
    .word -203090091, -788877245, 493175236, -433745943
    .word -13583245, -11892216, 9334930, 1944242
    .word -869699230, -761427118, 597690863, 124484670
    .word -5289367, 16446698, 5522064, 14503146
    .word -338664171, 1053038547, 353563144, 928598056
    .word 1571667, -2678477, -10391964, 7402373
    .word 100629679, -171495794, -665369953, 473954353
    .word -2032609, 893565, 1496607, -8351806
    .word -130142575, 57212602, 95823785, -534744035
    .word -9083316, 4457317, 14610364, -11068692
    .word -581580685, 285390211, 935462941, -708699056
    .word -3341676, 2860043, -8705308, -5467324
    .word -213958671, 183120984, -557377833, -350058287
    .word -3066378, -7798797, 10344633, -7531267
    .word -196332068, -499336333, 662339474, -482207095
    .word -13583552, 1878241, -13522271, 15867158
    .word -869718886, 120258801, -865795226, 1015932135
    .word 9705807, -8311524, 8341145, -10812381
    .word 621437136, -532164886, 534061440, -692288141
    .word -15983739, -353140, 16019529, -15400100
    .word -1023396508, -22610620, 1025688047, -986027647
    .word -12067467, 4885928, 1442066, -1607216
    .word -772647976, 312833039, 92331670, -102905787
    .word -3903332, 5778954, -1254162, 14379993
    .word -249920018, 370011131, -80300674, 920712896
    .word -13890800, -9386690, 6134651, 3686548
    .word -889391162, -601004919, 392785468, 236039912
    .word 15934412, -8382755, -1139398, -1614896
    .word 1020238230, -536725618, -72952639, -103397517
    .word -8695665, 13716809, 8732175, -12388678
    .word -556760417, 878250979, 559098056, -793214266
    .word -7423851, -15160516, 9894909, 8182699
    .word -475329533, -970687718, 633544837, 523916562
    .word 8631472, 156957, -2989613, -14373065
    .word 552650309, 10049541, -191417008, -920269314
    .word 6718443, 16471446, 12698888, -2277857
    .word 430164125, 1054623096, 813076191, -145845155
    .word 4459728, -6243168, -8439068, 12654591
    .word 285544581, -399733525, -540331190, 810239972
    .word -6535871, 9936159, 765777, -16252793
    .word -418474523, 636185965, 49030675, -1040623323
    .word -3066725, -1288058, 642219, 4486513
    .word -196354286, -82470945, 41119583, 287259554
    .word 11530232, -6965833, 15967738, -6913965
    .word 738250241, -446003852, 1022372006, -442682881
    .word -3773402, 473972, -12920263, -16101738
    .word -241600944, 30347173, -827250247, -1030951671
    .word 13485224, 2112922, -7788238, -10607734
    .word 863423204, 135284804, -498660268, -679185135
    .word -11922890, -5333984, 6424855, -9990123
    .word -763391093, -341520879, 411366462, -639641137
    .word -1719280, 15582653, 11133572, -9969566
    .word -110080948, 997716033, 712853150, -638324927
    .word -1429693, -8170904, -8269688, 7660086
    .word -91539459, -523161359, -529486237, 490455034
    .word -7010836, -884610, 2040127, -14183168
    .word -448885275, -56639237, 130623933, -908110712
    .word 4239210, -8929252, 7014420, 15472681
    .word 271425397, -571716375, 449114749, 990674816
    .word 16708888, 10848993, -6620989, -11357281
    .word 1069825879, 694632310, -423924403, -727176646
    .word -14887199, 9245881, 9764522, 7264925
    .word -953187953, 591989291, 625196502, 465153921
    .word -1553313, -7313463, 716953, -8875807
    .word -99454521, -468261681, 45904603, -568294433
    .word -7318080, -12965499, 13922413, 2595164
    .word -468557295, -830146588, 891415259, 166161483
    .word -7916489, -4791964, 14889058, -3372983
    .word -506871840, -306816773, 953306980, -215963175
    .word 12503928, 2162592, 2085676, -9913227
    .word 800593419, 138465043, 133540315, -634717690
    .word -13520677, -6572881, 5583633, 12175307
    .word -865693166, -420844175, 357505244, 779552686
    .word 13602952, -7887031, 3130635, 16232579
    .word 870961017, -504985722, 200446274, 1039329074
    .word 7414681, -12600263, -2493412, -10959611
    .word 474742402, -806761494, -159646572, -701714888
    .word -9553532, 16473620, -10401533, -15777055
    .word -611687371, 1054762292, -665982631, -1010163078
    .word -5490948, -13214285, -2037793, 12734129
    .word -351570869, -846075697, -130474493, 815332579
    .word 3234686, 6082395, -15258784, -746376
    .word 207108384, 389439655, -976979558, -47788480
    .word 8681621, 3017303, 901279, -9662303
    .word 555861217, 193189926, 57706509, -618651690
    .word 13968932, -5408189, 4253404, -7136222
    .word 894393748, -346272029, 272334202, -456913409
    .word 13476682, -15283871, 990097, 1403347
    .word 862876283, -978585812, 63393291, 89852594
    .word 9129756, 831259, -15654390, -8926860
    .word 584554115, 53223314, -1002309163, -571563221
    .word -1501459, -13381403, -10544536, 2350029
    .word -96134446, -856775821, -675138734, 150466138
    .word 3936587, 5603027, -5023965, -13302701
    .word 252049248, 358746991, -321671183, -851736740
    .word 15048923, -11829662, 6735058, -8990985
    .word 963542713, -757421951, 431227940, -575668975
    .word -9653003, 8901920, 15558747, 7092886
    .word -618056236, 569966379, 996185395, 454138719
    .word 6122377, 3719253, -1042900, -10998951
    .word 391999597, 238133927, -66774127, -704233724
    .word 6694452, -1292590, -2144484, -6867803
    .word 428628045, -82761117, -137305635, -439727251
    .word 7109484, -1039674, -13346664, -2753511
    .word 455201445, -66567575, -854551574, -176300022
    .word 13690650, 10696067, -4385165, -8189694
    .word 876576088, 684840863, -280770510, -524364433
    .word 4267741, -8219840, 5896173, -16720020
    .word 273252162, -526294602, 377516353, -1070538632
    .word -10843139, -1305748, -9391345, -16022638
    .word -694257494, -83603589, -601302966, -1025887108
    .word -11023955, 15418704, -16283102, -12417876
    .word -705834664, 987218812, -1042563928, -795083737
    .word -6296881, 548606, -13563145, 3754951
    .word -403172626, 35125790, -868412280, 240419575
    .word -6509908, -10881755, 1803022, -6700722
    .word -416812181, -696729974, 115442727, -429029496
    .word -5233802, -504199, 1034691, 4153767
    .word -335106491, -32282528, 66248526, 265954708
    .word -16593946, -16236438, 14430759, -16511355
    .word -1062466447, -1039576156, 923963308, -1057178364
    .word -15368534, -120560, 4146900, -11284733
    .word -984006560, -7719138, 265515032, -722531589
    .word -16022254, -6144761, 15523337, 10280557
    .word -1025862521, -393432785, 993918186, 658236858
    .word -7732022, 11851599, 455869, -9108796
    .word -495060906, 758826519, 29188086, -583212102
    .word 652440, -6372988, 12406913, -16283643
    .word 41774007, -408045556, 794381805, -1042598567
    .word -1031799, -12933162, 9452509, -12810918
    .word -66063359, -828076136, 605219135, -820249176
    .word -12957524, -1932842, -13569700, -9918832
    .word -829635970, -123754758, -868831979, -635076563
    .word 16327926, -12737765, 4584271, -14026859
    .word 1045433890, -815565383, 293518740, -898102660
    .word 15641331, -4516698, 9193165, 13091215
    .word 1001473030, -289192220, 588614026, 838195851
    .word -7765334, 1936464, -13376819, -9455131
    .word -497193785, 123986665, -856482319, -605387015
    .word 373307, 9009393, -595909, -7039016
    .word 23901859, 576847591, -38154476, -450689566
    .word 8863877, -7252848, 8307864, -5003445
    .word 567530586, -464380663, 531930545, -320357342
    .word -986786, 14462338, -15010755, 693163
    .word -63181296, 925985228, -961098917, 44381392
    .word -2875378, -5755470, 10384389, -14796647
    .word -184102844, -368507512, 664884946, -947390149
    .word 12498610, -16694666, 1849964, 6318068
    .word 800252921, -1068915282, 118448299, 404529173
    .word -2968101, -5859889, -2383610, -2027395
    .word -190039652, -375193185, -152616240, -129808736
    .word -3171927, -10427787, -12320941, -10621208
    .word -203090091, -667663605, -788877245, -680047840
    .word 10135925, -908747, -10867274, -7747791
    .word 648976453, -58184665, -695802794, -496070553
    .word -2624052, 3158325, -11125540, -10934319
    .word -168011105, 202219191, -712338883, -700095508
    .word 7702571, 6285588, -6774385, -9513011
    .word 493175236, 402449565, -433745943, -609092918
    .word 13252855, -15613823, 14253483, -14066382
    .word 848545232, -999711765, 912612795, -900633213
    .word -14214811, -7835600, 14664968, -8337824
    .word -910136729, -501692731, 938959091, -533848805
    .word 1571667, 7472236, -2678477, -11988557
    .word 100629679, 478427496, -171495794, -767595577
    .word -10569337, -10490020, 15408755, -13253450
    .word -676726677, -671648219, 986581804, -848583329
    .word 9635130, 10743505, 12291229, 11919401
    .word 616911875, 687878193, 786974864, 763167702
    .word -10391964, 11524032, 7402373, 11681744
    .word -665369953, 737853271, 473954353, 747951153
    .word 3955347, 10165691, -3523926, 4667811
    .word 253250401, 650882292, -225627656, 298867585
    .word 8355241, -8598259, -1239711, -7558193
    .word 534963969, -550523769, -79375414, -483931095
    .word -3341676, -4928341, 2860043, 4886371
    .word -213958671, -315548632, 183120984, 312861403
    .word 12655854, 2511975, 15946355, -5149105
    .word 810320838, 160835111, 1021002909, -329683566
    .word -7866107, 14208373, -13514802, -3323010
    .word -503646014, 909724521, -865317006, -212763536
    .word -8705308, 16626748, -5467324, -15206458
    .word -557377833, 1064566672, -350058287, -973629262
    .word 9897253, 5520353, -16034715, -6901283
    .word 633694917, 353453593, -1026660366, -441870886
    .word 13967632, 108912, -7067461, 2116142
    .word 894310512, 6973347, -452510824, 135490972
    .word 9705807, 3926363, -8311524, 13052546
    .word 621437136, 251394632, -532164886, 835719977
    .word -1086346, 7955451, 13366927, 2718647
    .word -69555859, 509366474, 855848961, 174067773
    .word -5778674, -10237214, 234877, -11575301
    .word -369993203, -655461720, 15038553, -741135889
    .word 8341145, -14844822, -10812381, 16587426
    .word 534061440, -950474666, -692288141, 1062048989
    .word 1448403, -9119660, 6931532, -16529435
    .word 92737411, -583907695, 443807650, -1058335978
    .word -5263253, 6111905, -13994718, 3736064
    .word -336992161, 391329102, -896044757, 239210291
    .word -3903332, 1126233, 5778954, 4609736
    .word -249920018, 72109718, 370011131, 295149197
    .word 14589088, 1191851, -13403949, -11894489
    .word 934100695, 76311065, -858219381, -761572652
    .word 9158810, 14922040, -1270045, 2134376
    .word 586414366, 955418730, -81317620, 136658447
    .word -1254162, -9774735, 14379993, -2248813
    .word -80300674, -625850413, 920712896, -143985545
    .word 6736806, 10900204, 3599383, -13533989
    .word 431339859, 697911215, 230458968, -866545498
    .word -7606765, 4777004, 8827598, -15916691
    .word -487041032, 305858924, 565207738, -1019103602
    .word -8695665, -2939865, 13716809, -13778606
    .word -556760417, -188231776, 878250979, -882207677
    .word 2104149, 5993280, 13985361, 10301551
    .word 134723092, 383733857, 895445653, 659581048
    .word -16049813, -7217317, -5661232, -12814497
    .word -1027627051, -462105707, -362473703, -820478330
    .word 8732175, 448812, -12388678, 694682
    .word 559098056, 28736245, -793214266, 44478650
    .word 14214896, 15709885, 9138589, 7312331
    .word 910142172, 1005862361, 585119669, 468189202
    .word -14791600, -9611238, -7123928, 8165488
    .word -947067002, -615382133, -456126257, 522814587
    .word 6718443, 15187417, 16471446, 14730611
    .word 430164125, 972410117, 1054623096, 943162038
    .word -4239008, -8871530, -13388050, 1040328
    .word -271412464, -568020588, -857201410, 66609449
    .word -14776120, 6716002, 5490156, -10497588
    .word -946075859, 430007834, 351520159, -672132778
    .word 12698888, -6702295, -2277857, 13647059
    .word 813076191, -429130211, -145845155, 873785071
    .word 14492619, 3703306, -1445824, -5285352
    .word 927924040, 237112882, -92572284, -338407101
    .word -2602269, 3253470, 13046646, -2694350
    .word -166616397, 208311074, 835342216, -172512100
    .word -3066725, 10824888, -1288058, -9165220
    .word -196354286, 693088931, -82470945, -586824781
    .word 15635344, -5929902, 3831825, -1954962
    .word 1001089698, -379675932, 245341614, -125171043
    .word -8673660, 1826069, -1026838, -15908391
    .word -555351495, 116918365, -65745720, -1018572175
    .word 642219, -10589502, 4486513, 14073490
    .word 41119583, -678017788, 287259554, 901088320
    .word -5366070, -11333615, -11765471, 9409833
    .word -343575261, -725661374, -753311971, 602486704
    .word 2671152, -5220632, 11545492, -6590508
    .word 171026793, -334263251, 739227298, -421972786
    .word 13485224, -5239684, 2112922, -8635915
    .word 863423204, -335483100, 135284804, -552934783
    .word 13339136, -16283676, 10269810, 4907480
    .word 854069576, -1042600680, 657548756, 314212957
    .word 13165294, 8480409, -15853392, 6080159
    .word 842938933, 542978145, -1015050734, 389296490
    .word -7788238, 383448, -10607734, -3766586
    .word -498660268, 24551161, -679185135, -241164533
    .word 9358405, -12155744, -7172879, -4652861
    .word 599193905, -778300118, -459260460, -297910376
    .word -10558110, -7416544, 13788486, 10925269
    .word -676007842, -474861685, 882840268, 699516061
    .word -1429693, -13791238, -8170904, -10101212
    .word -91539459, -883016471, -523161359, -646753872
    .word -15384581, 11609586, 4381677, 2077934
    .word -985034007, 743331067, 280547182, 133044615
    .word -12057222, 2627760, -3927395, 8219036
    .word -771992016, 168248519, -251460708, 526243124
    .word -8269688, -11800011, 7660086, 12615488
    .word -529486237, -755523476, 490455034, 807736310
    .word -16401683, 16582335, 6715506, 12656645
    .word -1050156356, 1061723025, 429976077, 810371484
    .word -15064201, -10871208, -6409836, -6614907
    .word -964520923, -696054678, -410404836, -423534989
    .word 16708888, -10162213, 10848993, 8793906
    .word 1069825879, -650659604, 694632310, 563050528
    .word 10513692, 3607276, 11527638, -7510909
    .word 673163875, 230964336, 738084154, -480903626
    .word 9270969, 10672623, -3363395, -15194318
    .word 593595610, 683339806, -215349281, -972851970
    .word -6620989, 13720825, -11357281, -11385428
    .word -423924403, 878508113, -727176646, -728978824
    .word -10774971, 5519034, 13194100, -14099157
    .word -689892877, 353369141, 844783305, -902731710
    .word -15162625, 4658267, -2527699, -9788818
    .word -970822751, 298256508, -161841877, -626752111
    .word -7318080, 781175, -12965499, -14746062
    .word -468557295, 50016568, -830146588, -944151325
    .word -8457139, -11778741, 9543566, -2650487
    .word -541488229, -754161614, 611049274, -169703668
    .word -16495925, 5855807, -9288491, -7400228
    .word -1056190422, 374931825, -594717497, -473817014
    .word 13922413, 7392358, 2595164, 14781940
    .word 891415259, 473313119, 166161483, 946448498
    .word 13055044, 409910, 5296614, -209691
    .word 835879918, 26245452, 339128177, -13425960
    .word -3235951, 9677870, -8830801, 751686
    .word -207189379, 619648404, -565412818, 48128465
    .word -13520677, 3582546, -6572881, 6012368
    .word -865693166, 229380939, -420844175, 384956011
    .word 15208278, 4252998, -11540113, -4963022
    .word 973745792, 272308207, -738882895, -317769164
    .word -15775612, 14623611, 475140, -8456460
    .word -1010070687, 936311111, 30421957, -541444754
    .word 5583633, -13159198, 12175307, -8550786
    .word 357505244, -842548622, 779552686, -547484198
    .word 14863915, -14966049, -16296166, 16385888
    .word 951697141, -958236510, -1043400382, 1049145044
    .word -4906982, -10199066, -5289367, 5522064
    .word -314181071, -653019204, -338664171, 353563144
    .word -9553532, -15735307, 16473620, -845613
    .word -611687371, -1007490064, 1054762292, -54142362
    .word 4820591, -10114948, -5260004, -14414432
    .word 308649684, -647633352, -336784136, -922917934
    .word -9083316, 14610364, -13583552, -13522271
    .word -581580685, 935462941, -869718886, -865795226
    .word -10401533, 1988115, -15777055, -9599041
    .word -665982631, 127293742, -1010163078, -614601192
    .word -8401325, 4785202, -6121212, 5860918
    .word -537914606, 306383820, -391925005, 375259069
    .word -12067467, 1442066, 15934412, -1139398
    .word -772647976, 92331670, 1020238230, -72952639
    .word 8681621, 16487327, 3017303, 8735682
    .word 555861217, 1055639915, 193189926, 559322600
    .word 1144992, 7108939, 14775412, 13811921
    .word 73310808, 455166551, 946030528, 884340749
    .word 8631472, -2989613, -6535871, 765777
    .word 552650309, -191417008, -418474523, 49030675
    .word 901279, -15449755, -9662303, -3085868
    .word 57706509, -989206925, -618651690, -197579961
    .word -9282757, -16530588, 10260968, -2277594
    .word -594350364, -1058409802, 656982626, -145828316
    .word -3773402, -12920263, -1719280, 11133572
    .word -241600944, -827250247, -110080948, 712853150
    .word 9129756, -4318729, 831259, -5518682
    .word 584554115, -276516788, 53223314, -353346603
    .word -8200886, -1402660, 3267484, 11241620
    .word -525081027, -89808608, 209208353, 719771178
    .word 4239210, 7014420, -1553313, 716953
    .word 271425397, 449114749, -99454521, 45904603
    .word -15654390, 15943760, -8926860, -8179819
    .word -1002309163, 1020836758, -571563221, -523732163
    .word -12039132, 4840486, 7667808, -12009539
    .word -770833761, 309923508, 490949454, -768938999
    .word 12503928, 2085676, 7414681, -2493412
    .word 800593419, 133540315, 474742402, -159646572
    .word 15048923, 3040776, -11829662, 13092283
    .word 963542713, 194692840, -757421951, 838264232
    .word 13153489, 13053729, 9029344, -3023711
    .word 842183090, 835795722, 578125000, -193600213
    .word 3234686, -15258784, 13476682, 990097
    .word 207108384, -976979558, 862876283, 63393291
    .word 6735058, -5086392, -8990985, 7618863
    .word 431227940, -325668219, -575668975, 487815635
    .word 4037232, -13900015, -14917539, 1008649
    .word 258493281, -889981174, -955130543, 64581126
    .word 3936587, -5023965, 6122377, -1042900
    .word 252049248, -321671183, 391999597, -66774127
    .word 6694452, 4689792, -1292590, -2644059
    .word 428628045, 300274970, -82761117, -169292100
    .word 4370719, -3276116, -10366044, -14138691
    .word 279845571, -209761037, -663710364, -905262967
    .word 13690650, -4385165, -11023955, -16283102
    .word 876576088, -280770510, -705834664, -1042563928
    .word -2144484, 7796391, -6867803, -4886445
    .word -137305635, 499182283, -439727251, -312866142
    .word 12120942, -3036341, -6400489, -8241216
    .word 776071839, -194408879, -409806372, -527663250
    .word -5233802, 1034691, -16022254, 15523337
    .word -335106491, 66248526, -1025862521, 993918186
    .word 4267741, -12631453, -8219840, 4156793
    .word 273252162, -808758507, -526294602, 266148455
    .word -4989691, 596954, -2361226, 3110903
    .word -319476710, 38221385, -151183052, 199182886
    .word -1031799, 9452509, 15641331, 9193165
    .word -66063359, 605219135, 1001473030, 588614026
    .word 5896173, -6469, -16720020, 12503666
    .word 377516353, -414193, -1070538632, 800576643
    .word -11265052, -2556170, -3381540, -11391323
    .word -721271467, -163664800, -216511057, -729356265
    .word 8863877, 8307864, 12498610, 1849964
    .word 567530586, 531930545, 800252921, 118448299
    .word -6296881, -8244026, 548606, 926502
    .word -403172626, -527843167, 35125790, 59321471
    .word -13185689, 3143559, 4415113, -9799653
    .word -844244771, 201273763, 282688001, -627445847
    .word 10135925, -10867274, 13252855, 14253483
    .word 648976453, -695802794, 848545232, 912612795
    .word -13563145, -2212205, 3754951, -12341735
    .word -868412280, -141641632, 240419575, -790208630
    .word -7742432, -3050533, -1728161, 16483486
    .word -495727431, -195317555, -110649575, 1055393986
    .word -10569337, 15408755, 3955347, -3523926
    .word -676726677, 986581804, 253250401, -225627656
    .word -16593946, -9982832, -16236438, 7498771
    .word -1062466447, -639174314, -1039576156, 480126462
    .word -3866846, -11868922, 13841791, -11100290
    .word -247583916, -759935665, 886253246, -710722192
    .word 12655854, 15946355, 9897253, -16034715
    .word 810320838, 1021002909, 633694917, -1026660366
    .word 14430759, -3761320, -16511355, 1036337
    .word 923963308, -240827365, -1057178364, 66353915
    .word 3360868, -2675741, 11575676, -6726217
    .word 215187484, -171320615, 741159900, -430661874
    .word -1086346, 13366927, 1448403, 6931532
    .word -69555859, 855848961, 92737411, 443807650
    .word -7732022, 8420566, 11851599, -1578118
    .word -495060906, 539146556, 758826519, -101042719
    .word 9038787, 1675816, 12263721, 10363783
    .word 578729611, 107298063, 785213600, 663565598
    .word 14589088, -13403949, 6736806, 3599383
    .word 934100695, -858219381, 431339859, 230458968
    .word 455869, -6638935, -9108796, 10274629
    .word 29188086, -425073438, -583212102, 657857303
    .word -16747479, -6532333, 9981384, -2609271
    .word -1072296759, -418247994, 639081602, -167064717
    .word 2104149, 13985361, 14214896, 9138589
    .word 134723092, 895445653, 910142172, 585119669
    .word -12957524, 7074467, -1932842, -5993394
    .word -829635970, 452959400, -123754758, -383741156
    .word -3652673, 6008271, 9636085, 4532965
    .word -233870985, 384693691, 616973021, 290233753
    .word -4239008, -13388050, 14492619, -1445824
    .word -271412464, -857201410, 927924040, -92572284
    .word -13569700, 4918254, -9918832, -98734
    .word -868831979, 314902788, -635076563, -6321677
    .word -14075968, -7980603, 13026090, 11832871
    .word -901246979, -510976890, 834026070, 757627415
    .word 15635344, 3831825, -5366070, -11765471
    .word 1001089698, 245341614, -343575261, -753311971
    .word -7765334, -14870912, 1936464, 9262879
    .word -497193785, -952145140, 123986665, 593077628
    .word -3315345, -10023778, 1252087, 9985210
    .word -212272766, -641795978, 80167817, 639326571
    .word 13339136, 10269810, 9358405, -7172879
    .word 854069576, 657548756, 599193905, -459260460
    .word -13376819, -16666874, -9455131, -11168976
    .word -856482319, -1067135834, -605387015, -715119975
    .word -10675210, 12776098, 16581518, 15284426
    .word -683505445, 818019743, 1061670715, 978621347
    .word -15384581, 4381677, -16401683, 6715506
    .word -985034007, 280547182, -1050156356, 429976077
    .word -986786, 2705879, 14462338, -15046447
    .word -63181296, 173250271, 925985228, -963384181
    .word 15521607, -14598011, -1903148, -6580782
    .word 993807419, -934672011, -121853530, -421350056
    .word 10513692, 11527638, -10774971, 13194100
    .word 673163875, 738084154, -689892877, 844783305
    .word -15010755, -12165567, 693163, -6866796
    .word -961098917, -778929059, 44381392, -439662775
    .word -11370594, -16096504, 13913718, 5849739
    .word -728029042, -1030616552, 890858541, 374543307
    .word -8457139, 9543566, 13055044, 5296614
    .word -541488229, 611049274, 835879918, 339128177
    .word -2968101, -1603498, -5859889, 4812096
    .word -190039652, -102667733, -375193185, 308105772
    .word -14289080, 16464826, 12977517, -7890139
    .word -914891977, 1054199235, 830916069, -505184719
    .word 15208278, -11540113, 14863915, -16296166
    .word 973745792, -738882895, 951697141, -1043400382
    .word -2383610, -11186604, -2027395, -14586920
    .word -152616240, -716248649, -129808736, -933961884
    .word -15546694, 16334484, -10170187, -7738857
    .word -995413673, 1045853782, -651170159, -495498533
    .word 4820591, -5260004, -8401325, -6121212
    .word 308649684, -336784136, -537914606, -391925005
    .word -2624052, 8757253, 3158325, 10595196
    .word -168011105, 560703734, 202219191, 678382360
    .word 15983524, 9669192, 2387091, -5330389
    .word 1023382742, 619092775, 152839119, -341290701
    .word 1144992, 14775412, -9282757, 10260968
    .word 73310808, 946030528, -594350364, 656982626
    .word -11125540, 14812216, -10934319, -6604532
    .word -712338883, 948386990, -700095508, -422870705
    .word -10507799, -4205025, 3441252, -15678561
    .word -672786561, -269236622, 220334258, -1003856768
    .word -8200886, 3267484, -12039132, 7667808
    .word -525081027, 209208353, -770833761, 490949454
    .word -14214811, -9252946, -7835600, 4783455
    .word -910136729, -592441645, -501692731, 306271964
    .word -6254436, -9720698, -11710157, -13981165
    .word -400454985, -622390567, -749770362, -895176994
    .word 13153489, 9029344, 4037232, -14917539
    .word 842183090, 578125000, 258493281, -955130543
    .word 14664968, -15395087, -8337824, -15799356
    .word 938959091, -985706678, -533848805, -1011590952
    .word 3820345, 15777497, -3781012, -15322117
    .word 244606580, 1010191378, -242088192, -981034602
    .word 4370719, -10366044, 12120942, -6400489
    .word 279845571, -663710364, 776071839, -409806372
    .word 9635130, 3013444, 10743505, 2117753
    .word 616911875, 192942844, 687878193, 135594120
    .word -7253395, -15882505, 5946317, 160506
    .word -464415686, -1016914763, 380726941, 10276774
    .word -4989691, -2361226, -11265052, -3381540
    .word -319476710, -151183052, -721271467, -216511057
    .word 12291229, -13439529, 11919401, -4010455
    .word 786974864, -860497475, 763167702, -256778820
    .word -925016, -12449829, 4472871, -14445970
    .word -59226326, -797129603, 286386093, -924937228
    .word -13185689, 4415113, -7742432, -1728161
    .word -844244771, 282688001, -495727431, -110649575
    .word 8355241, 5546636, -8598259, 4960173
    .word 534963969, 355136424, -550523769, 317586750
    .word 1263253, -16605545, -7998107, 10356513
    .word 80882746, -1063209100, -512097624, 663100119
    .word -3866846, 13841791, 3360868, 11575676
    .word -247583916, 886253246, 215187484, 741159900
    .word -1239711, -15685627, -7558193, 10993319
    .word -79375414, -1004309185, -483931095, 703873122
    .word -6715812, 4346491, -8496433, 13220069
    .word -429995669, 278294316, -544004119, 846446032
    .word 9038787, 12263721, -16747479, 9981384
    .word 578729611, 785213600, -1072296759, 639081602
    .word -7866107, -6669618, 14208373, -7874316
    .word -503646014, -427037990, 909724521, -504171614
    .word -15520997, 7666478, 15199904, 657331
    .word -993768362, 490864297, 973209627, 42087164
    .word -3652673, 9636085, -14075968, 13026090
    .word -233870985, 616973021, -901246979, 834026070
    .word -13514802, 11876769, -3323010, -2376630
    .word -865317006, 760438088, -212763536, -152169329
    .word 7274314, -10081143, 1817565, 16474078
    .word 465755074, -645468907, 116373877, 1054791616
    .word -3315345, 1252087, -10675210, 16581518
    .word -212272766, 80167817, -683505445, 1061670715
    .word 13967632, -15378764, 108912, 7137039
    .word 894310512, -984661559, 6973347, 456965719
    .word 3957101, 12008264, -9387283, 941533
    .word 253362705, 768857364, -601042887, 60283866
    .word 15521607, -1903148, -11370594, 13913718
    .word 993807419, -121853530, -728029042, 890858541
    .word -7067461, 10516441, 2116142, 3160395
    .word -452510824, 673339886, 135490972, 202351728
    .word 10774448, 14334796, -8979044, 4387155
    .word 689859391, 917819051, -574904425, 280897924
    .word -14289080, 12977517, -15546694, -10170187
    .word -914891977, 830916069, -995413673, -651170159
    .word -5778674, -5042235, -10237214, -15487570
    .word -369993203, -322840963, -655461720, -991628120
    .word 1522280, 6016183, -4501678, -2028711
    .word 97467560, 385200276, -288230529, -129892996
    .word 15983524, 2387091, -10507799, 3441252
    .word 1023382742, 152839119, -672786561, 220334258
    .word 234877, 1229597, -11575301, 11537350
    .word 15038553, 78727842, -741135889, 738705987
    .word -9200165, -2278740, 10099747, 1548630
    .word -589062217, -145901692, 646660072, 99154680
    .word -6254436, -11710157, 3820345, -3781012
    .word -400454985, -749770362, 244606580, -242088192
    .word -5263253, 14201955, 6111905, -6937362
    .word -336992161, 909313594, 391329102, -444180929
    .word -4738547, -3056252, -8825915, 2998123
    .word -303396624, -195683727, -565099980, 191961881
    .word -7253395, 5946317, -925016, 4472871
    .word -464415686, 380726941, -59226326, 286386093
    .word -13994718, -5311460, 3736064, 8566629
    .word -896044757, -340078727, 239210291, 548498584
    .word -11948282, 16638304, -12296858, -4577988
    .word -765016876, 1065306572, -787335274, -293116456
    .word 1263253, -7998107, -6715812, -8496433
    .word 80882746, -512097624, -429995669, -544004119
    .word 9158810, 5665337, 14922040, -7122568
    .word 586414366, 362736535, 955418730, -456039179
    .word -349766, -10993147, -6294754, -8055678
    .word -22394591, -703862109, -403036440, -515783743
    .word -15520997, 15199904, 7274314, 1817565
    .word -993768362, 973209627, 465755074, 116373877
    .word -1270045, -4526785, 2134376, -15661245
    .word -81317620, -289838064, 136658447, -1002748070
    .word 15792057, 7269137, -9151923, -12829472
    .word 1011123616, 465423605, -585973409, -821437139
    .word 3957101, -9387283, 10774448, -8979044
    .word 253362705, -601042887, 689859391, -574904425
    .word -7606765, -5497012, 4777004, -10947024
    .word -487041032, -351959131, 305858924, -700908976
    .word 6208601, -13512818, -14186719, 10122943
    .word 397520291, -865189975, -908338073, 648145250
    .word 1522280, -4501678, -9200165, 10099747
    .word 97467560, -288230529, -589062217, 646660072
    .word 8827598, 4104920, -15916691, 8201638
    .word 565207738, 262827164, -1019103602, 525129176
    .word -8886178, -7053078, -13976041, -740377
    .word -568958460, -451589919, -894848918, -47404380
    .word -4738547, -8825915, -11948282, -12296858
    .word -303396624, -565099980, -765016876, -787335274
    .word -16049813, -13047690, -7217317, -6206812
    .word -1027627051, -835409060, -462105707, -397405746
    .word -13398160, -13289884, -16190772, -12489009
    .word -857848727, -850916101, -1036652283, -799638194
    .word -349766, -6294754, 15792057, -9151923
    .word -22394591, -403036440, 1011123616, -585973409
    .word -5661232, 6886940, -12814497, -16323442
    .word -362473703, 440952542, -820478330, -1045146792
    .word -4484077, 12349856, 7284154, 3468261
    .word -287103583, 790728596, 466385103, 222063573
    .word 6208601, -14186719, -8886178, -13976041
    .word 397520291, -908338073, -568958460, -894848918
    .word -14791600, 11671844, -9611238, -10690167
    .word -947067002, 747317282, -615382133, -684463102
    .word -9123941, -13647303, -14284720, -9435571
    .word -584181796, -873800694, -914612817, -604134640
    .word -13398160, -16190772, -4484077, 7284154
    .word -857848727, -1036652283, -287103583, 466385103
    .word -7123928, -3960778, 8165488, 9842382
    .word -456126257, -253598133, 522814587, 630181672
    .word -3050581, 10803732, -3587199, -9119050
    .word -195320628, 691734368, -229678859, -583868638
    .word -9123941, -14284720, -3050581, -3587199
    .word -584181796, -914612817, -195320628, -229678859
.Lwntt_i1_512:
    .word 1, 64
    .word 3050581, 195320628
    .word 9123941, 584181796
    .word 4484077, 287103583
    .word 13398160, 857848727
    .word 8886178, 568958460
    .word -6208601, -397520291
    .word -15792057, -1011123616
    .word 349766, 22394591
    .word 11948282, 765016876
    .word 4738547, 303396624
    .word 9200165, 589062217
    .word -1522280, -97467560
    .word -10774448, -689859391
    .word -3957101, -253362705
    .word -7274314, -465755074
    .word 15520997, 993768362
    .word 6715812, 429995669
    .word -1263253, -80882746
    .word 925016, 59226326
    .word 7253395, 464415686
    .word -3820345, -244606580
    .word 6254436, 400454985
    .word 10507799, 672786561
    .word -15983524, -1023382742
    .word 15546694, 995413673
    .word 14289080, 914891977
    .word 11370594, 728029042
    .word -15521607, -993807419
    .word 10675210, 683505445
    .word 3315345, 212272766
    .word 14075968, 901246979
    .word 3652673, 233870985
    .word 16747479, 1072296759
    .word -9038787, -578729611
    .word -3360868, -215187484
    .word 3866846, 247583916
    .word 7742432, 495727431
    .word 13185689, 844244771
    .word 11265052, 721271467
    .word 4989691, 319476710
    .word -12120942, -776071839
    .word -4370719, -279845571
    .word -4037232, -258493281
    .word -13153489, -842183090
    .word 12039132, 770833761
    .word 8200886, 525081027
    .word 9282757, 594350364
    .word -1144992, -73310808
    .word 8401325, 537914606
    .word -4820591, -308649684
    .word -14863915, -951697141
    .word -15208278, -973745792
    .word -13055044, -835879918
    .word 8457139, 541488229
    .word 10774971, 689892877
    .word -10513692, -673163875
    .word 16401683, 1050156356
    .word 15384581, 985034007
    .word -9358405, -599193905
    .word -13339136, -854069576
    .word 5366070, 343575261
    .word -15635344, -1001089698
    .word -14492619, -927924040
    .word 4239008, 271412464
    .word -14214896, -910142172
    .word -2104149, -134723092
    .word -6736806, -431339859
    .word -14589088, -934100695
    .word -1448403, -92737411
    .word 1086346, 69555859
    .word -9897253, -633694917
    .word -12655854, -810320838
    .word -3955347, -253250401
    .word 10569337, 676726677
    .word -13252855, -848545232
    .word -10135925, -648976453
    .word -12498610, -800252921
    .word -8863877, -567530586
    .word -15641331, -1001473030
    .word 1031799, 66063359
    .word 16022254, 1025862521
    .word 5233802, 335106491
    .word 11023955, 705834664
    .word -13690650, -876576088
    .word -6122377, -391999597
    .word -3936587, -252049248
    .word -13476682, -862876283
    .word -3234686, -207108384
    .word -7414681, -474742402
    .word -12503928, -800593419
    .word 1553313, 99454521
    .word -4239210, -271425397
    .word 1719280, 110080948
    .word 3773402, 241600944
    .word 6535871, 418474523
    .word -8631472, -552650309
    .word -15934412, -1020238230
    .word 12067467, 772647976
    .word 13583552, 869718886
    .word 9083316, 581580685
    .word 5289367, 338664171
    .word 4906982, 314181071
    .word -475140, -30421957
    .word 15775612, 1010070687
    .word 8830801, 565412818
    .word 3235951, 207189379
    .word 9288491, 594717497
    .word 16495925, 1056190422
    .word 2527699, 161841877
    .word 15162625, 970822751
    .word 3363395, 215349281
    .word -9270969, -593595610
    .word 6409836, 410404836
    .word 15064201, 964520923
    .word 3927395, 251460708
    .word 12057222, 771992016
    .word -13788486, -882840268
    .word 10558110, 676007842
    .word 15853392, 1015050734
    .word -13165294, -842938933
    .word -11545492, -739227298
    .word -2671152, -171026793
    .word 1026838, 65745720
    .word 8673660, 555351495
    .word -13046646, -835342216
    .word 2602269, 166616397
    .word -5490156, -351520159
    .word 14776120, 946075859
    .word 7123928, 456126257
    .word 14791600, 947067002
    .word 5661232, 362473703
    .word 16049813, 1027627051
    .word -8827598, -565207738
    .word 7606765, 487041032
    .word 1270045, 81317620
    .word -9158810, -586414366
    .word 13994718, 896044757
    .word 5263253, 336992161
    .word -234877, -15038553
    .word 5778674, 369993203
    .word 7067461, 452510824
    .word -13967632, -894310512
    .word 13514802, 865317006
    .word 7866107, 503646014
    .word 1239711, 79375414
    .word -8355241, -534963969
    .word -12291229, -786974864
    .word -9635130, -616911875
    .word -14664968, -938959091
    .word 14214811, 910136729
    .word 11125540, 712338883
    .word 2624052, 168011105
    .word 2383610, 152616240
    .word 2968101, 190039652
    .word 15010755, 961098917
    .word 986786, 63181296
    .word 13376819, 856482319
    .word 7765334, 497193785
    .word 13569700, 868831979
    .word 12957524, 829635970
    .word -455869, -29188086
    .word 7732022, 495060906
    .word -14430759, -923963308
    .word 16593946, 1062466447
    .word 13563145, 868412280
    .word 6296881, 403172626
    .word -5896173, -377516353
    .word -4267741, -273252162
    .word 2144484, 137305635
    .word -6694452, -428628045
    .word -6735058, -431227940
    .word -15048923, -963542713
    .word 15654390, 1002309163
    .word -9129756, -584554115
    .word -901279, -57706509
    .word -8681621, -555861217
    .word 10401533, 665982631
    .word 9553532, 611687371
    .word -5583633, -357505244
    .word 13520677, 865693166
    .word -13922413, -891415259
    .word 7318080, 468557295
    .word 6620989, 423924403
    .word -16708888, -1069825879
    .word 8269688, 529486237
    .word 1429693, 91539459
    .word 7788238, 498660268
    .word -13485224, -863423204
    .word -642219, -41119583
    .word 3066725, 196354286
    .word -12698888, -813076191
    .word -6718443, -430164125
    .word -8732175, -559098056
    .word 8695665, 556760417
    .word 1254162, 80300674
    .word 3903332, 249920018
    .word -8341145, -534061440
    .word -9705807, -621437136
    .word 8705308, 557377833
    .word 3341676, 213958671
    .word 10391964, 665369953
    .word -1571667, -100629679
    .word -7702571, -493175236
    .word 3171927, 203090091
    .word 2875378, 184102844
    .word -373307, -23901859
    .word -16327926, -1045433890
    .word -652440, -41774007
    .word 15368534, 984006560
    .word 6509908, 416812181
    .word 10843139, 694257494
    .word -7109484, -455201445
    .word 9653003, 618056236
    .word 1501459, 96134446
    .word -13968932, -894393748
    .word 5490948, 351570869
    .word -13602952, -870961017
    .word 7916489, 506871840
    .word 14887199, 953187953
    .word 7010836, 448885275
    .word 11922890, 763391093
    .word -11530232, -738250241
    .word -4459728, -285544581
    .word 7423851, 475329533
    .word 13890800, 889391162
    .word 15983739, 1023396508
    .word 3066378, 196332068
    .word 2032609, 130142575
    .word 13583245, 869699230
    .word 11677665, 747689985
    .word -11932469, -764004411
    .word 3439320, 220210558
    .word 11721671, 750507573
    .word 4466823, 285998855
    .word 3085779, 197574263
    .word -11916615, -762989321
    .word 2530620, 162028901
    .word 4243924, 271727222
    .word -9982059, -639124821
    .word 8080118, 517348572
    .word 1141997, 73119046
    .word 11555061, 739839976
    .word 13796351, 883343843
    .word 1092100, 69924273
    .word 1675090, 107251580
    .word -3751145, -240175887
    .word 5089118, 325842757
    .word -5101026, -326605195
    .word 2707529, 173355916
    .word -14222774, -910646579
    .word 13668282, 875143924
    .word -8716133, -558070929
    .word 11114544, 711634838
    .word -1467624, -93968081
    .word -6041499, -386821192
.Lwntt_i1_256:
    .word 1, 64
    .word 9123941, 584181796
    .word 13398160, 857848727
    .word -6208601, -397520291
    .word 349766, 22394591
    .word 4738547, 303396624
    .word -1522280, -97467560
    .word -3957101, -253362705
    .word 15520997, 993768362
    .word -1263253, -80882746
    .word 7253395, 464415686
    .word 6254436, 400454985
    .word -15983524, -1023382742
    .word 14289080, 914891977
    .word -15521607, -993807419
    .word 3315345, 212272766
    .word 3652673, 233870985
    .word -9038787, -578729611
    .word 3866846, 247583916
    .word 13185689, 844244771
    .word 4989691, 319476710
    .word -4370719, -279845571
    .word -13153489, -842183090
    .word 8200886, 525081027
    .word -1144992, -73310808
    .word -4820591, -308649684
    .word -15208278, -973745792
    .word 8457139, 541488229
    .word -10513692, -673163875
    .word 15384581, 985034007
    .word -13339136, -854069576
    .word -15635344, -1001089698
    .word 4239008, 271412464
    .word -2104149, -134723092
    .word -14589088, -934100695
    .word 1086346, 69555859
    .word -12655854, -810320838
    .word 10569337, 676726677
    .word -10135925, -648976453
    .word -8863877, -567530586
    .word 1031799, 66063359
    .word 5233802, 335106491
    .word -13690650, -876576088
    .word -3936587, -252049248
    .word -3234686, -207108384
    .word -12503928, -800593419
    .word -4239210, -271425397
    .word 3773402, 241600944
    .word -8631472, -552650309
    .word 12067467, 772647976
    .word 9083316, 581580685
    .word 4906982, 314181071
    .word 15775612, 1010070687
    .word 3235951, 207189379
    .word 16495925, 1056190422
    .word 15162625, 970822751
    .word -9270969, -593595610
    .word 15064201, 964520923
    .word 12057222, 771992016
    .word 10558110, 676007842
    .word -13165294, -842938933
    .word -2671152, -171026793
    .word 8673660, 555351495
    .word 2602269, 166616397
    .word 14776120, 946075859
    .word 14791600, 947067002
    .word 16049813, 1027627051
    .word 7606765, 487041032
    .word -9158810, -586414366
    .word 5263253, 336992161
    .word 5778674, 369993203
    .word -13967632, -894310512
    .word 7866107, 503646014
    .word -8355241, -534963969
    .word -9635130, -616911875
    .word 14214811, 910136729
    .word 2624052, 168011105
    .word 2968101, 190039652
    .word 986786, 63181296
    .word 7765334, 497193785
    .word 12957524, 829635970
    .word 7732022, 495060906
    .word 16593946, 1062466447
    .word 6296881, 403172626
    .word -4267741, -273252162
    .word -6694452, -428628045
    .word -15048923, -963542713
    .word -9129756, -584554115
    .word -8681621, -555861217
    .word 9553532, 611687371
    .word 13520677, 865693166
    .word 7318080, 468557295
    .word -16708888, -1069825879
    .word 1429693, 91539459
    .word -13485224, -863423204
    .word 3066725, 196354286
    .word -6718443, -430164125
    .word 8695665, 556760417
    .word 3903332, 249920018
    .word -9705807, -621437136
    .word 3341676, 213958671
    .word -1571667, -100629679
    .word 3171927, 203090091
    .word -373307, -23901859
    .word -652440, -41774007
    .word 6509908, 416812181
    .word -7109484, -455201445
    .word 1501459, 96134446
    .word 5490948, 351570869
    .word 7916489, 506871840
    .word 7010836, 448885275
    .word -11530232, -738250241
    .word 7423851, 475329533
    .word 15983739, 1023396508
    .word 2032609, 130142575
    .word 11677665, 747689985
    .word 3439320, 220210558
    .word 4466823, 285998855
    .word -11916615, -762989321
    .word 4243924, 271727222
    .word 8080118, 517348572
    .word 11555061, 739839976
    .word 1092100, 69924273
    .word -3751145, -240175887
    .word -5101026, -326605195
    .word -14222774, -910646579
    .word -8716133, -558070929
    .word -1467624, -93968081
.Lwntt_i1_128:
    .word 1, 64
    .word 13398160, 857848727
    .word 349766, 22394591
    .word -1522280, -97467560
    .word 15520997, 993768362
    .word 7253395, 464415686
    .word -15983524, -1023382742
    .word -15521607, -993807419
    .word 3652673, 233870985
    .word 3866846, 247583916
    .word 4989691, 319476710
    .word -13153489, -842183090
    .word -1144992, -73310808
    .word -15208278, -973745792
    .word -10513692, -673163875
    .word -13339136, -854069576
    .word 4239008, 271412464
    .word -14589088, -934100695
    .word -12655854, -810320838
    .word -10135925, -648976453
    .word 1031799, 66063359
    .word -13690650, -876576088
    .word -3234686, -207108384
    .word -4239210, -271425397
    .word -8631472, -552650309
    .word 9083316, 581580685
    .word 15775612, 1010070687
    .word 16495925, 1056190422
    .word -9270969, -593595610
    .word 12057222, 771992016
    .word -13165294, -842938933
    .word 8673660, 555351495
    .word 14776120, 946075859
    .word 16049813, 1027627051
    .word -9158810, -586414366
    .word 5778674, 369993203
    .word 7866107, 503646014
    .word -9635130, -616911875
    .word 2624052, 168011105
    .word 986786, 63181296
    .word 12957524, 829635970
    .word 16593946, 1062466447
    .word -4267741, -273252162
    .word -15048923, -963542713
    .word -8681621, -555861217
    .word 13520677, 865693166
    .word -16708888, -1069825879
    .word -13485224, -863423204
    .word -6718443, -430164125
    .word 3903332, 249920018
    .word 3341676, 213958671
    .word 3171927, 203090091
    .word -652440, -41774007
    .word -7109484, -455201445
    .word 5490948, 351570869
    .word 7010836, 448885275
    .word 7423851, 475329533
    .word 2032609, 130142575
    .word 3439320, 220210558
    .word -11916615, -762989321
    .word 8080118, 517348572
    .word 1092100, 69924273
    .word -5101026, -326605195
    .word -8716133, -558070929
.Lwntt_i1_64:
    .word 1, 64
    .word 349766, 22394591
    .word 15520997, 993768362
    .word -15983524, -1023382742
    .word 3652673, 233870985
    .word 4989691, 319476710
    .word -1144992, -73310808
    .word -10513692, -673163875
    .word 4239008, 271412464
    .word -12655854, -810320838
    .word 1031799, 66063359
    .word -3234686, -207108384
    .word -8631472, -552650309
    .word 15775612, 1010070687
    .word -9270969, -593595610
    .word -13165294, -842938933
    .word 14776120, 946075859
    .word -9158810, -586414366
    .word 7866107, 503646014
    .word 2624052, 168011105
    .word 12957524, 829635970
    .word -4267741, -273252162
    .word -8681621, -555861217
    .word -16708888, -1069825879
    .word -6718443, -430164125
    .word 3341676, 213958671
    .word -652440, -41774007
    .word 5490948, 351570869
    .word 7423851, 475329533
    .word 3439320, 220210558
    .word 8080118, 517348572
    .word -5101026, -326605195
.Lwntt_i1_32:
    .word 1, 64
    .word 15520997, 993768362
    .word 3652673, 233870985
    .word -1144992, -73310808
    .word 4239008, 271412464
    .word 1031799, 66063359
    .word -8631472, -552650309
    .word -9270969, -593595610
    .word 14776120, 946075859
    .word 7866107, 503646014
    .word 12957524, 829635970
    .word -8681621, -555861217
    .word -6718443, -430164125
    .word -652440, -41774007
    .word 7423851, 475329533
    .word 8080118, 517348572
.Lwntt_i1_16:
    .word 1, 64
    .word 3652673, 233870985
    .word 4239008, 271412464
    .word -8631472, -552650309
    .word 14776120, 946075859
    .word 12957524, 829635970
    .word -6718443, -430164125
    .word 7423851, 475329533
.Lwntt_i1_pair2048:
    .word 10062029, -911905, -10420749, 14496412
    .word 644245088, -58386864, -667212980, 928166896
    .word -1477612, 14400277, -12599490, 13019961
    .word -94607586, 922011626, -806712001, 833633646
    .word 1, 3587199, 3050581, 14284720
    .word 64, 229678859, 195320628, 914612817
    .word 9756971, 9118472, -1428472, -4718740
    .word 624713032, 583831630, -91461282, -302128434
    .word 12703646, 2284993, 12454915, -5540835
    .word 813380834, 146302055, 797455246, -354765001
    .word 9123941, -7284154, 4484077, 16190772
    .word 584181796, -466385103, 287103583, 1036652283
    .word 9149635, -9715203, -5979604, 7943005
    .word 585826915, -622038737, -382858219, 508569589
    .word -1479160, -15048383, 2072560, 688694
    .word -94706700, -963508138, 132700532, 44095254
    .word 13398160, 13976041, 8886178, 14186719
    .word 857848727, 894848918, 568958460, 908338073
    .word 2905602, -11310930, -15035116, 5379031
    .word 186038006, -724208914, -962658687, 344405119
    .word -13982162, -14036720, 2632278, -1304769
    .word -895240829, -898734034, 168537794, -83540906
    .word -6208601, 9151923, -15792057, 6294754
    .word -397520291, 585973409, -1011123616, 403036440
    .word -1339816, 3279972, 8664425, 12710731
    .word -85784873, 210007927, 554760203, 813834467
    .word -4958991, -12595875, 8470360, 410492
    .word -317511070, -806480542, 542334734, 26282716
    .word 349766, 12296858, 11948282, 8825915
    .word 22394591, 787335274, 765016876, 565099980
    .word 12527421, 4366304, -11480701, 12064757
    .word 802097613, 279562890, -735078902, 772474462
    .word -12533279, 5613317, -6230319, -13965740
    .word -802472685, 359405832, -398910837, -894189372
    .word 4738547, -10099747, 9200165, 4501678
    .word 303396624, -646660072, 589062217, 288230529
    .word -9441169, -14698986, -4269202, -2627096
    .word -604493065, -941137173, -273345706, -168206004
    .word 16009372, 15203924, 6921457, 16317370
    .word 1025037721, 973467017, 443162574, 1044758018
    .word -1522280, 8979044, -10774448, 9387283
    .word -97467560, 574904425, -689859391, 601042887
    .word -1774804, 12610471, 6078544, 2254695
    .word -113636003, 807415085, 389193086, 144362154
    .word 16643044, 12703782, 1492204, -2787476
    .word 1065610062, 813389541, 95541873, -178474711
    .word -3957101, -1817565, -7274314, -15199904
    .word -253362705, -116373877, -465755074, -973209627
    .word -6742996, 12958240, 12186353, -5044189
    .word -431736189, 829681814, 780259932, -322966072
    .word 915881, 10918692, -6334413, -531146
    .word 58641437, 699094953, -405575701, -34007873
    .word 15520997, 8496433, 6715812, 7998107
    .word 993768362, 544004119, 429995669, 512097624
    .word -14610867, 3653822, 15887457, -13721664
    .word -935495147, 233944553, 1017231826, -878561832
    .word 12016567, -14109775, -16158858, -15349853
    .word 769388984, -903411552, -1034608914, -982810465
    .word -1263253, -4472871, 925016, -5946317
    .word -80882746, -286386093, 59226326, -380726941
    .word 2880155, 154863, -2344035, -227874
    .word 184408702, 9915468, -150082358, -14590169
    .word -3880335, 1153735, 8904499, -3231050
    .word -248447581, 73870599, 570131505, -206875581
    .word 7253395, 3781012, -3820345, 11710157
    .word 464415686, 242088192, -244606580, 749770362
    .word 15850032, 9859158, 12965871, 3955628
    .word 1014835602, 631255795, 830170406, 253268392
    .word -3330522, -1548757, 5684298, 16265825
    .word -213244510, -99162812, 363950558, 1041457728
    .word 6254436, -3441252, 10507799, -2387091
    .word 400454985, -220334258, 672786561, -152839119
    .word 152228, -16331333, 5810115, 8141499
    .word 9746756, -1045652032, 372006287, 521278635
    .word 6130152, -16454009, 13627653, -9010385
    .word 392497409, -1053506651, 872542556, -576911106
    .word -15983524, 10170187, 15546694, -12977517
    .word -1023382742, 651170159, 995413673, -830916069
    .word -12338594, 3448163, -4292738, -5507193
    .word -790007520, 220776751, -274852654, -352610993
    .word 9355283, 10775733, 13426930, 5170143
    .word 598994012, 689941666, 859690794, 331030574
    .word 14289080, -13913718, 11370594, 1903148
    .word 914891977, -890858541, 728029042, 121853530
    .word -9666319, -11768631, -16588292, -4362124
    .word -618908824, -753514298, -1062104436, -279295255
    .word 14812802, -237663, -332301, 11249706
    .word 948424510, -15216933, -21276354, 720288903
    .word -15521607, -16581518, 10675210, -1252087
    .word -993807419, -1061670715, 683505445, -80167817
    .word -5980588, -9996296, -5188029, -12649391
    .word -382921222, -640036378, -332175767, -809907029
    .word -14767519, -7495451, 4774847, 12749077
    .word -945525160, -479913891, 305720817, 816289660
    .word 3315345, -13026090, 14075968, -9636085
    .word 212272766, -834026070, 901246979, -616973021
    .word 1801910, 11384036, -4203653, -9627380
    .word 115371529, 728889698, -269148777, -616415663
    .word 2567399, 11161361, -4109829, 1785447
    .word 164383763, 714632407, -263141474, 114317446
    .word 3652673, -9981384, 16747479, -12263721
    .word 233870985, -639081602, 1072296759, -785213600
    .word -14087620, 4389661, 2554199, 15109494
    .word -901993026, 281058377, 163538602, 967420914
    .word 9938058, 3850027, -10921855, 7262683
    .word 636307553, 246507040, -699297471, 465010372
    .word -9038787, -11575676, -3360868, -13841791
    .word -578729611, -741159900, -215187484, -886253246
    .word 3480335, -1444597, -9614742, -11307012
    .word 222836639, -92493723, -615606485, -723958055
    .word -9226505, 16369003, -8870089, -11405982
    .word -590748697, 1048063942, -567928324, -730294842
    .word 3866846, 1728161, 7742432, -4415113
    .word 247583916, 110649575, 495727431, -282688001
    .word -6800521, 6724070, -2759378, 15181798
    .word -435419362, 430524407, -176675671, 972050348
    .word 11291152, 3565785, -15695698, -6406675
    .word 722942581, 228307777, -1004954005, -410202445
    .word 13185689, 3381540, 11265052, 2361226
    .word 844244771, 216511057, 721271467, 151183052
    .word 16044709, 1821798, -13794140, -1776260
    .word 1027300255, 116644905, -883202278, -113729227
    .word 963513, -8287955, 5874237, 1814501
    .word 61691187, -530655825, 376111849, 116177697
    .word 4989691, 6400489, -12120942, 10366044
    .word 319476710, 409806372, -776071839, 663710364
    .word -16388014, 15371932, 2182994, 12443969
    .word -1049281166, 984224125, 139771329, 796754402
    .word -11949542, -16291703, -783560, -7633314
    .word -765097550, -1043114628, -50169273, -488740894
    .word -4370719, 14917539, -4037232, -9029344
    .word -279845571, 955130543, -258493281, -578125000
    .word -7333463, 8494173, 13760164, 16349546
    .word -469542228, 543859418, 881026885, 1046818162
    .word 8640548, -14076492, -11155461, 8189241
    .word 553231421, -901280530, -714254645, 524335429
    .word -13153489, -7667808, 12039132, -3267484
    .word -842183090, -490949454, 770833761, -209208353
    .word -11112809, -10595068, -9823320, 14382958
    .word -711523751, -678374164, -628961182, 920902737
    .word -1112554, 7767539, -16454216, 4229735
    .word -71233888, 497334966, -1053519905, 270818738
    .word 8200886, -10260968, 9282757, -14775412
    .word 525081027, -656982626, 594350364, -946030528
    .word -5109667, 2580124, 2336991, -5074571
    .word -327158455, 165198511, 149631349, -324911351
    .word -13678444, -1458692, 16567309, 5589359
    .word -875794570, -93396188, 1060760950, 357871865
    .word -1144992, 6121212, 8401325, 5260004
    .word -73310808, 391925005, 537914606, 336784136
    .word 5153350, -10851043, -2056258, 8354502
    .word 329955362, -694763566, -131656758, 534916653
    .word -238361, 7189229, -10648018, 13255689
    .word -15261624, 460307307, -681764413, 848726686
    .word -4820591, 16296166, -14863915, 11540113
    .word -308649684, 1043400382, -951697141, 738882895
    .word -1428908, 10647003, -12024667, 5098369
    .word -91489198, 681699425, -769907605, 326435074
    .word 9765219, -7394699, 3423326, 2137453
    .word 625241129, -473463007, 219186504, 136855459
    .word -15208278, -5296614, -13055044, -9543566
    .word -973745792, -339128177, -835879918, -611049274
    .word 5570960, -14074117, 13225724, 8602228
    .word 356693825, -901128465, 846808106, 550777893
    .word 15268973, 1849365, -11969805, 10332617
    .word 977631932, 118409947, -766394936, 661570122
    .word 8457139, -13194100, 10774971, -11527638
    .word 541488229, -844783305, 689892877, -738084154
    .word -1801849, 8236462, -11757887, -12138429
    .word -115367623, 527358864, -752826388, -777191485
    .word -6806698, -7824917, 9116516, 5041332
    .word -435814859, -501008727, 583706393, 322783146
    .word -10513692, -6715506, 16401683, -4381677
    .word -673163875, -429976077, 1050156356, -280547182
    .word -1067521, 998521, -3228801, 12413661
    .word -68350544, 63932657, -206731583, 794813861
    .word -11399711, 10988317, -6514373, -14903130
    .word -729893326, 703552857, -417098063, -954207973
    .word 15384581, 7172879, -9358405, -10269810
    .word 985034007, 459260460, -599193905, -657548756
    .word 16438514, -8878742, 1302609, -4152070
    .word 1052514547, -568482353, 83402607, -265846054
    .word 5931486, 6698146, -14407922, -6216194
    .word 379777351, 428864562, -922501116, -398006451
    .word -13339136, 11765471, 5366070, -3831825
    .word -854069576, 753311971, 343575261, -245341614
    .word 12008442, -16316752, -15806440, -9461202
    .word 768868761, -1044718449, -1012044522, -605775725
    .word -1356970, 6108680, -13609323, -2646563
    .word -86883198, 391122614, -871368935, -169452425
    .word -15635344, 1445824, -14492619, 13388050
    .word -1001089698, 92572284, -927924040, 857201410
    .word -3719277, 9801102, -5709881, -4007243
    .word -238135463, 627538623, -365588569, -256573164
    .word 5412267, 11089492, -7618899, 16106155
    .word 346533133, 710030825, -487817940, 1031234480
    .word 4239008, -9138589, -14214896, -13985361
    .word 271412464, -585119669, -910142172, -895445653
    .word -11736777, 4390388, -8835657, 6875601
    .word -751474770, 281104925, -565723734, 440226536
    .word 10107616, 13258227, 11247189, 7550076
    .word 647163903, 848889187, 720127746, 483411385
    .word -2104149, -3599383, -6736806, 13403949
    .word -134723092, -230458968, -431339859, 858219381
    .word -2450131, 2681388, 7865587, 9794455
    .word -156875404, 171682177, 503612720, 627113033
    .word -14189241, -3250376, 15118913, -376132
    .word -908499550, -208112973, 968023988, -24082737
    .word -14589088, -6931532, -1448403, -13366927
    .word -934100695, -443807650, -92737411, -855848961
    .word -13079952, -1110029, -8677850, -14602931
    .word -837474711, -71072219, -555619770, -934987026
    .word 11505105, -9312152, 11792395, -14414322
    .word 736641425, -596232448, 755035844, -922910891
    .word 1086346, 16034715, -9897253, -15946355
    .word 69555859, 1026660366, -633694917, -1021002909
    .word -7094704, 8356368, 9889213, -3659063
    .word -454255121, 535036128, 633180137, -234280120
    .word -8367414, 15535875, -9686534, 16548828
    .word -535743374, 994720961, -620203137, 1059577661
    .word -12655854, 3523926, -3955347, -15408755
    .word -810320838, 225627656, -253250401, -986581804
    .word -14190282, -4333975, 3795521, 10376385
    .word -908566202, -277492950, 243017165, 664372471
    .word 15413734, 13508689, 6762880, -7532422
    .word 986900596, 864925606, 433009309, -482281046
    .word 10569337, -14253483, -13252855, 10867274
    .word 676726677, -912612795, -848545232, 695802794
    .word -11380598, -4493142, -338154, -255617
    .word -728669572, -287683991, -21651106, -16366480
    .word 9432341, 7958386, -1672002, -10062676
    .word 603927832, 509554394, -107053863, -644286514
    .word -10135925, -1849964, -12498610, -8307864
    .word -648976453, -118448299, -800252921, -531930545
    .word -14542544, 3665100, -6944142, -6648324
    .word -931120606, 234666653, -444615035, -425674591
    .word 3943627, 3769689, -821984, -4617155
    .word 252500000, 241363210, -52629460, -295624215
    .word -8863877, -9193165, -15641331, -9452509
    .word -567530586, -588614026, -1001473030, -605219135
    .word 9563060, -7532141, -10702078, 9758395
    .word 612297423, -482263055, -685225732, 624804207
    .word -9635255, 16281404, -4040790, -9282390
    .word -616919878, 1042455210, -258721090, -594326866
    .word 1031799, -15523337, 16022254, -1034691
    .word 66063359, -993918186, 1025862521, -66248526
    .word 14628133, 8648160, 5671415, -7035631
    .word 936600643, 553718798, 363125693, -450472833
    .word 6493571, -10326435, -129259, 13885018
    .word 415766166, -661174304, -8276112, 889020956
    .word 5233802, 16283102, 11023955, 4385165
    .word 335106491, 1042563928, 705834664, 280770510
    .word 10499101, 10162894, -11553783, 15380047
    .word 672229651, 650703207, -739758149, 984743707
    .word 14085484, 4115896, 15870950, -13924678
    .word 901856264, 263529928, 1016174926, -891560281
    .word -13690650, 1042900, -6122377, 5023965
    .word -876576088, 66774127, -391999597, 321671183
    .word 13819762, 9759658, -5805085, 11367402
    .word 884842787, 624885073, -371684230, 727824667
    .word -12742533, 4663238, -14599005, 7012097
    .word -815870665, 298574788, -934735654, 448966014
    .word -3936587, -990097, -13476682, 15258784
    .word -252049248, -63393291, -862876283, 976979558
    .word 11377378, -11262983, -12649258, 7192068
    .word 728463403, -721138994, -809898514, 460489080
    .word 4858902, -10880011, -892686, 1594376
    .word 311102636, -696618311, -57156322, 102083676
    .word -3234686, 2493412, -7414681, -2085676
    .word -207108384, 159646572, -474742402, -133540315
    .word -14619952, 1124162, -6381271, -140266
    .word -936076835, 71977118, -408575894, -8980861
    .word -1565439, -13967907, 10145155, -10493902
    .word -100230916, -894328120, 649567426, -671896773
    .word -12503928, -716953, 1553313, -7014420
    .word -800593419, -45904603, 99454521, -449114749
    .word -7528108, 6480260, -12389942, 11762980
    .word -482004832, 414913898, -793295197, 753152479
    .word 7620995, 13107452, -4320240, 15225073
    .word 487952141, 839235463, -276613534, 974821131
    .word -4239210, -11133572, 1719280, 12920263
    .word -271425397, -712853150, 110080948, 827250247
    .word 2425734, -8680837, 14893580, 10772923
    .word 155313328, -555811020, 953596512, 689761749
    .word 10152157, 14289607, 3655740, -1705277
    .word 650015745, 914925719, 234067357, -109184373
    .word 3773402, -765777, 6535871, 2989613
    .word 241600944, -49030675, 418474523, 191417008
    .word 13530538, -12829947, -14028160, 13894559
    .word 866324540, -821467552, -898185960, 889631841
    .word -9193867, 9102125, 15192343, -16571237
    .word -588658973, 582784975, 972725516, -1061012450
    .word -8631472, 1139398, -15934412, -1442066
    .word -552650309, 72952639, -1020238230, -92331670
    .word 15929916, -14857482, 6182019, 12404544
    .word 1019950363, -951285253, 395818316, 794230124
    .word -4394163, -3438571, 1647362, 1780479
    .word -281346628, -220162601, 105476229, 113999358
    .word 12067467, 13522271, 13583552, -14610364
    .word 772647976, 865795226, 869718886, -935462941
    .word -9579970, -11777450, -8337636, -11558634
    .word -613380126, -754078955, -533836768, -740068745
    .word -14371392, -7563098, -2136479, 12100119
    .word -920162196, -484245149, -136793096, 774738597
    .word 9083316, -5522064, 5289367, 10199066
    .word 581580685, -353563144, 338664171, 653019204
    .word -15283657, -13912341, -4508021, -12990739
    .word -978572110, -890770376, -288636654, -831762639
    .word 3912373, -12814802, 9404741, 7066274
    .word 250498889, -820497858, 602160677, 452434824
    .word 4906982, 8456460, -475140, -14623611
    .word 314181071, 541444754, -30421957, -936311111
    .word -11895211, 10041060, -6178358, 40991
    .word -761618880, 642902498, -395583912, 2624545
    .word 2001942, 1478194, -6448503, -12676803
    .word 128179048, 94644850, -412880581, -811662147
    .word 15775612, -751686, 8830801, -9677870
    .word 1010070687, -48128465, 565412818, -619648404
    .word -5402515, 3088961, 7662376, 8884155
    .word -345908738, 197777998, 490601657, 568828933
    .word 4746251, -14890645, -11358579, -16691931
    .word 303889891, -953408592, -727259753, -1068740167
    .word 3235951, 7400228, 9288491, -5855807
    .word 207189379, 473817014, 594717497, -374931825
    .word -10907743, 1944094, 1319410, -6156116
    .word -698393917, 124475194, 84478331, -394159815
    .word -731808, 12277496, 8926301, -15397966
    .word -46855730, 786095577, 571527430, -985891013
    .word 16495925, 9788818, 2527699, -4658267
    .word 1056190422, 626752111, 161841877, -298256508
    .word 8984532, -10813120, -12263275, 7068747
    .word 575255807, -692335457, -785185044, 452593163
    .word -10724128, 7587410, 4438909, -4370231
    .word -686637535, 485801782, 284211596, -279814325
    .word 15162625, 15194318, 3363395, -10672623
    .word 970822751, 972851970, 215349281, -683339806
    .word 14467408, -15504384, 7379570, -15111815
    .word 926309847, -992704676, 472494337, -967569521
    .word -11745150, -12154490, 7474028, 8882028
    .word -752010871, -778219828, 478542233, 568692747
    .word -9270969, 6614907, 6409836, 10871208
    .word -593595610, 423534989, 410404836, 696054678
    .word -4994178, -6500226, -2915842, 7868978
    .word -319764000, -416192268, -186693647, 503829836
    .word 12589070, -14426160, 5890929, 12036915
    .word 806044835, -923668846, 377180594, 770691812
    .word 15064201, -8219036, 3927395, -2627760
    .word 964520923, -526243124, 251460708, -168248519
    .word 8523571, 9596743, -10779317, 5492445
    .word 545741694, 614454057, -690171140, 351666718
    .word -3496979, -7084678, 5647246, -13377694
    .word -223902311, -453613183, 361578216, -856538343
    .word 12057222, -10925269, -13788486, 7416544
    .word 771992016, -699516061, -882840268, 474861685
    .word -15834208, 490748, 1026981, -8336387
    .word -1013822433, 31421296, 65754876, -533756798
    .word 12637215, 15906457, 13627331, 6184051
    .word 809127432, 1018448346, 872521940, 395948420
    .word 10558110, -6080159, 15853392, -8480409
    .word 676007842, -389296490, 1015050734, -542978145
    .word 8041933, 4294993, 8885482, 15636687
    .word 514903687, 274997035, 568913897, 1001175687
    .word -5359497, 1407349, 3802661, -14474989
    .word -343154409, 90108832, 243474320, -926795238
    .word -13165294, 6590508, -11545492, 5220632
    .word -842938933, 421972786, -739227298, 334263251
    .word -536607, -13611535, -16386866, -14009029
    .word -34357526, -871510564, -1049207663, -896961052
    .word 10126251, -916522, 13287233, -12333550
    .word 648357053, -58682478, 850746365, -789684566
    .word -2671152, 15908391, 1026838, -1826069
    .word -171026793, 1018572175, 65745720, -116918365
    .word -5144485, -13944574, 6563437, 7078350
    .word -329387760, -892834169, 420239501, 453208018
    .word 16463376, 11426735, 3126224, 16099819
    .word 1054106395, 731623602, 200163849, 1030828803
    .word 8673660, 2694350, -13046646, -3253470
    .word 555351495, 172512100, -835342216, -208311074
    .word 11511291, -13312006, -1338805, -887153
    .word 737037498, -852332514, -85720141, -56802059
    .word -12146150, -8588968, 8355164, -1835268
    .word -777685840, -549928891, 534959039, -117507353
    .word 2602269, 10497588, -5490156, -6716002
    .word 166616397, 672132778, -351520159, -430007834
    .word 12992138, -9330796, 10975888, -15199060
    .word 831852213, -597426174, 702757061, -973155588
    .word 4025854, 13485507, 12177171, 13460920
    .word 257764777, 863441324, 779672033, 861867084
    .word 14776120, -8165488, 7123928, 9611238
    .word 946075859, -522814587, 456126257, 615382133
    .word 8129509, -9031874, -8663493, 599328
    .word 520510947, -578286990, -554700529, 38373386
    .word -15896831, -8085880, 11433710, 16476062
    .word -1017832018, -517717497, 732070192, 1054918646
    .word 14791600, 12814497, 5661232, 7217317
    .word 947067002, 820478330, 362473703, 462105707
    .word 10272444, -11415428, 3713948, -5617999
    .word 657717404, -730899644, 237794262, -359705608
    .word 15900482, -3578891, 4792009, 15792575
    .word 1018065782, -229146919, 306819654, 1011156783
    .word 16049813, 15916691, -8827598, -4777004
    .word 1027627051, 1019103602, -565207738, -305858924
    .word 7381700, -11251478, -11402424, -9942844
    .word 472630716, -720402360, -730067033, -636613988
    .word -13541455, 7168993, -6130124, 3466633
    .word -867023527, 459011649, -392495617, 221959337
    .word 7606765, -2134376, 1270045, -14922040
    .word 487041032, -136658447, 81317620, -955418730
    .word -11957130, 15117105, 14109192, -911966
    .word -765583390, 967908226, 903374224, -58390769
    .word -13806372, 8366762, 8980791, -14900521
    .word -883985461, 535701628, 575016280, -954040926
    .word -9158810, -3736064, 13994718, -6111905
    .word -586414366, -239210291, 896044757, -391329102
    .word 3498850, -3082145, -2017317, -9266484
    .word 224022106, -197341588, -129163469, -593308447
    .word -15935934, 8013274, 5876867, 3746646
    .word -1020335680, 513068727, 376280241, 239887828
    .word 5263253, 11575301, -234877, 10237214
    .word 336992161, 741135889, -15038553, 655461720
    .word -6816654, -4044138, 15166577, 3906045
    .word -436452316, -258935453, 971075787, 250093724
    .word -2383429, 11895393, 6161287, -11753364
    .word -152604651, 761630533, 394490901, -752536792
    .word 5778674, -2116142, 7067461, -108912
    .word 369993203, -135490972, 452510824, -6973347
    .word 4343735, 16255138, -15175413, -16518851
    .word 278117856, 1040773467, -971641533, -1057658313
    .word 12545508, -9573392, 3640014, 9569195
    .word 803255676, -612958954, 233060463, 612690231
    .word -13967632, 3323010, 13514802, -14208373
    .word -894310512, 212763536, 865317006, -909724521
    .word -5442434, -9595248, -7060412, -9045460
    .word -348464646, -614358336, -452059495, -579156865
    .word -7042187, -5539845, 4094247, 14568442
    .word -450892597, -354701614, 262143800, 932778786
    .word 7866107, 7558193, 1239711, 8598259
    .word 503646014, 483931095, 79375414, 550523769
    .word -2958475, -1325345, -15229173, -1049002
    .word -189423325, -84858333, -975083644, -67164822
    .word 5668823, 2155154, 3086162, 7455243
    .word 362959734, 137988807, 197598785, 477339479
    .word -8355241, -11919401, -12291229, -10743505
    .word -534963969, -763167702, -786974864, -687878193
    .word 2297076, -14822677, 4779358, -4915392
    .word 147075697, -949056781, 306009644, -314719541
    .word -3196843, 9110728, 16092610, -12787480
    .word -204685397, 583335803, 1030367230, -818748503
    .word -9635130, 8337824, -14664968, 7835600
    .word -616911875, 533848805, -938959091, 501692731
    .word -15444763, 9287250, 5621292, 3263135
    .word -988887301, 594638039, 359916450, 208929898
    .word -9291772, 12353918, 8829935, 2311231
    .word -594927571, 790988675, 565357370, 147982004
    .word 14214811, 10934319, 11125540, -3158325
    .word 910136729, 700095508, 712338883, -202219191
    .word -15756456, -12784232, -6523023, -8377486
    .word -1008844179, -818540542, -417651900, -536388258
    .word 3036817, 1874345, 11100468, -575547
    .word 194439356, 120009350, 710733589, -36850751
    .word 2624052, 2027395, 2383610, 5859889
    .word 168011105, 129808736, 152616240, 375193185
    .word 1249861, 16269704, -5877233, 12690754
    .word 80025292, 1041706090, -376303675, 812555393
    .word 13128501, -7411921, -10121620, 4254949
    .word 840583175, -474565686, -648060542, 272433124
    .word 2968101, -693163, 15010755, -14462338
    .word 190039652, -44381392, 961098917, -925985228
    .word -2467622, -15460927, -15850732, 12964369
    .word -157995306, -989922239, -1014880421, 830074237
    .word -3316679, -11464715, -9603602, 15496272
    .word -212358179, -734055360, -614893220, 992185286
    .word 986786, 9455131, 13376819, -1936464
    .word 63181296, 605387015, 856482319, -123986665
    .word -8497896, 12134947, 11007280, -14709355
    .word -544097791, 776968542, 704767008, -941801073
    .word 8340812, -4982374, 4594701, 12778740
    .word 534040119, -319008222, 294186545, 818188904
    .word 7765334, 9918832, 13569700, 1932842
    .word 497193785, 635076563, 868831979, 123754758
    .word -10165209, -2325954, -1801676, 9447553
    .word -650851430, -148924679, -115356546, 604901816
    .word 65244, -4482483, 414690, -12056
    .word 4177401, -287001524, 26551503, -771914
    .word 12957524, 9108796, -455869, -11851599
    .word 829635970, 583212102, -29188086, -758826519
    .word 5105794, -2938633, -9958560, -10112449
    .word 326910477, -188152894, -637620242, -647473347
    .word 5171166, -14086111, 13596341, 15681873
    .word 331096074, -901896409, 870537732, 1004068827
    .word 7732022, 16511355, -14430759, 16236438
    .word 495060906, 1057178364, -923963308, 1039576156
    .word -13939419, -7949807, -15044349, -5166149
    .word -892504108, -509005103, -963249852, -330774848
    .word 12765048, 11813775, 15830914, 13285464
    .word 817312241, 756404748, 1013611527, 850633100
    .word 16593946, -3754951, 13563145, -548606
    .word 1062466447, -240419575, 868412280, -35125790
    .word 15667653, 5889050, 16331532, -2284403
    .word 1003158358, 377060286, 1045664773, -146264278
    .word -11146343, 9786678, 5373353, 6604052
    .word -713670844, 626615092, 344041572, 422839972
    .word 6296881, 16720020, -5896173, 8219840
    .word 403172626, 1070538632, -377516353, 526294602
    .word 1369065, 8962134, -104290, 3725935
    .word 87657609, 573821722, -6677413, 238561757
    .word -5997071, 7417308, -1798135, 890192
    .word -383976585, 474910602, -115129825, 56996638
    .word -4267741, 6867803, 2144484, 1292590
    .word -273252162, 439727251, 137305635, 82761117
    .word -2741772, 8731759, 16267652, -2793707
    .word -175548405, 559071420, 1041574706, -178873666
    .word -4319310, 10297032, -7762473, -4692150
    .word -276553988, 659291708, -497010603, -300425947
    .word -6694452, 8990985, -6735058, 11829662
    .word -428628045, 575668975, -431227940, 757421951
    .word -2960351, -3213675, -3255000, 8533642
    .word -189543440, -205763105, -208409036, 546386513
    .word -10212175, -14129661, -6282679, -10602848
    .word -653858539, -904684800, -402263309, -678872297
    .word -15048923, 8926860, 15654390, -831259
    .word -963542713, 571563221, 1002309163, -53223314
    .word 14763707, -6782657, 5182141, -16161809
    .word 945281087, -434275578, 331798774, -1034797859
    .word 14812932, 11335442, -3557789, 15448620
    .word 948432834, 725778352, -227795814, 989134254
    .word -9129756, 9662303, -901279, -3017303
    .word -584554115, 618651690, -57706509, -193189926
    .word 7031488, 8966068, -13665380, -4614036
    .word 450207568, 574073606, -874958116, -295424514
    .word 12866944, 11685287, -16456985, 9273326
    .word 823836372, 748178002, -1053697197, 593746522
    .word -8681621, 15777055, 10401533, -16473620
    .word -555861217, 1010163078, 665982631, -1054762292
    .word -9320561, 2362687, 6916587, 13632298
    .word -596770854, 151276596, 442850761, 872839963
    .word 14776334, -3691308, -11927133, 6228823
    .word 946089561, -236344682, -763662761, 398815052
    .word 9553532, -12175307, -5583633, 6572881
    .word 611687371, -779552686, -357505244, 420844175
    .word -12165646, 2466429, 3425705, -4085356
    .word -778934117, 157918922, 219338825, -261574533
    .word -10853678, -16043556, 14392491, -9137441
    .word -694932278, -1027226432, 921513109, -585046165
    .word 13520677, -2595164, -13922413, 12965499
    .word 865693166, -166161483, -891415259, 830146588
    .word -3509341, -8514761, 701442, -14308964
    .word -224693817, -545177613, 44911475, -916165097
    .word -11550749, 11997722, -3149997, -88461
    .word -739563890, 768182388, -201685972, -5663924
    .word 7318080, 11357281, 6620989, -10848993
    .word 468557295, 727176646, 423924403, -694632310
    .word 423921, -7704976, 14529396, 4912275
    .word 27142540, -493329222, 930278774, 314519968
    .word -7409103, -4353022, -16127563, 6174621
    .word -474385257, -278712479, -1032605178, 395344642
    .word -16708888, -7660086, 8269688, 8170904
    .word -1069825879, -490455034, 529486237, 523161359
    .word -171928, 11805865, -4646036, 13463436
    .word -11008095, 755898292, -297473389, 862028176
    .word -1192289, 16078652, -11819265, -4050593
    .word -76339109, 1029473536, -756756259, -259348750
    .word 1429693, 10607734, 7788238, -2112922
    .word 91539459, 679185135, 498660268, -135284804
    .word -13793379, -4979289, -3277432, 11055645
    .word -883153554, -318810697, -209845297, 707863691
    .word 14569062, -8796570, 12572132, 12791722
    .word 932818483, -563221097, 804960340, 819020107
    .word -13485224, -4486513, -642219, 1288058
    .word -863423204, -287259554, -41119583, 82470945
    .word 9408442, 15332742, -3652971, -3338314
    .word 602397642, 981714893, -233890066, -213743411
    .word -12970066, 10880299, 11051520, -8224071
    .word -830439001, 696636751, 707599578, -526565501
    .word 3066725, 2277857, -12698888, -16471446
    .word 196354286, 145845155, -813076191, -1054623096
    .word 14279186, -6869509, 13302099, 15931773
    .word 914258490, -439836481, 851698195, 1020069262
    .word 9319644, -13047384, -9448564, -938669
    .word 596712141, -835389468, -604966548, -60100492
    .word -6718443, 12388678, -8732175, -13716809
    .word -430164125, 793214266, -559098056, -878250979
    .word 15009480, -6868741, 6852226, -12927446
    .word 961017282, -439787308, 438729897, -827710155
    .word -1389080, -1540010, 11663982, -35314
    .word -88939116, -98602765, 746813899, -2261062
    .word 8695665, -14379993, 1254162, -5778954
    .word 556760417, -920712896, 80300674, -370011131
    .word 2147263, -11829323, 8709802, -9874205
    .word 137483567, -757400246, 557665572, -632219214
    .word -11660403, 2600883, 4388473, 2574130
    .word -746584745, 166527655, 280982312, 164814732
    .word 3903332, 10812381, -8341145, 8311524
    .word 249920018, 692288141, -534061440, 532164886
    .word -14774394, -14522908, -5246983, -2908278
    .word -945965348, -929863365, -335950435, -186209344
    .word 13109401, -7543200, -3204349, -16680692
    .word 839360252, -482971133, -205165986, -1068020564
    .word -9705807, 5467324, 8705308, -2860043
    .word -621437136, 350058287, 557377833, -183120984
    .word -7616351, 8158334, -6155813, -11771369
    .word -487654798, 522356535, -394140415, -753689604
    .word -10265290, 13610463, 933493, -7897241
    .word -657259352, 871441926, 59769086, -505639441
    .word 3341676, -7402373, 10391964, 2678477
    .word 213958671, -473954353, 665369953, 171495794
    .word 2825073, 1135435, -7727926, -11002921
    .word 180881948, 72698898, -494798650, -704487913
    .word 15411724, -2888849, 7613745, 7526139
    .word 986771901, -184965356, 487487943, 481878762
    .word -1571667, 6774385, -7702571, 12320941
    .word -100629679, 433745943, -493175236, 788877245
    .word -13906737, -16459649, -845646, -16134254
    .word -890411566, -1053867765, -54144475, -1033033585
    .word 15602282, -7384519, -3636170, -5342360
    .word 998972825, -472811209, -232814342, -342057172
    .word 3171927, -10384389, 2875378, 595909
    .word 203090091, -664884946, 184102844, 38154476
    .word 47514, 11568654, -8599668, 2662337
    .word 3042196, 740710300, -550613983, 170462392
    .word 11255276, -1365877, -16694833, -1078375
    .word 720645536, -87453490, -1068925975, -69045497
    .word -373307, -4584271, -16327926, -12406913
    .word -23901859, -293518740, -1045433890, -794381805
    .word -14993600, -8756105, 6783188, 7259441
    .word -960000528, -560630230, 434309576, 464802795
    .word -343932, 1365870, -13598420, 9508079
    .word -22021056, 87453041, -870670845, 608777136
    .word -652440, -4146900, 15368534, -1803022
    .word -41774007, -265515032, 984006560, -115442727
    .word 9178949, -8456593, 967787, -7060969
    .word 587703813, -541453270, 61964840, -452095158
    .word 8889862, 10820160, 14629617, -8880828
    .word 569194337, 692786210, 936695660, -568615914
    .word 6509908, 9391345, 10843139, 13346664
    .word 416812181, 601302966, 694257494, 854551574
    .word 9738434, 11377502, 12676016, -3857843
    .word 623526157, 728471343, 811611758, -247007478
    .word -3800692, -7607553, 9648210, -7210288
    .word -243348250, -487091485, 617749353, -461655659
    .word -7109484, -15558747, 9653003, 10544536
    .word -455201445, -996185395, 618056236, 675138734
    .word 9133180, -5288975, -2768429, -12701132
    .word 584773345, -338639072, -177255182, -813219869
    .word -10370607, 9759111, 3549018, -5504825
    .word -664002521, 624850050, 227234230, -352459376
    .word 1501459, -4253404, -13968932, 2037793
    .word 96134446, -272334202, -894393748, 130474493
    .word 15120456, -16522722, 12437157, -10042419
    .word 968122782, -1057906163, 796318248, -642989512
    .word -15578387, -2925940, -8731657, 8292829
    .word -997442892, -187340195, -559064890, 530967894
    .word 5490948, -3130635, -13602952, -14889058
    .word 351570869, -200446274, -870961017, -953306980
    .word -10314799, -11730367, -2888183, 10143488
    .word -660429282, -751064355, -184922714, 649460692
    .word -253062, 7802888, 12512064, -6979571
    .word -16202890, 499598269, 801114345, -446883460
    .word 7916489, -9764522, 14887199, -2040127
    .word 506871840, -625196502, 953187953, -130623933
    .word 15253786, -2102472, 11896607, 8455977
    .word 976659549, -134615718, 761708262, 541413829
    .word 6283627, 2117222, -1698077, 9996304
    .word 402324007, 135560121, -108723376, 640036890
    .word 7010836, -6424855, 11922890, -15967738
    .word 448885275, -411366462, 763391093, -1022372006
    .word 16433709, 10992787, 4421272, -12289966
    .word 1052206896, 703839060, 283082345, -786893998
    .word 11060235, 7806886, 12388525, 13020612
    .word 708157576, 499854250, 793204470, 833675328
    .word -11530232, 8439068, -4459728, -9894909
    .word -738250241, 540331190, -285544581, -633544837
    .word 10989126, -8024263, 2692519, -13862482
    .word 703604655, -513772324, 172394866, -887578036
    .word 12608027, -10255248, -10894344, 1521673
    .word 807258602, -656616389, -697536015, 97428695
    .word 7423851, -6134651, 13890800, -16019529
    .word 475329533, -392785468, 889391162, -1025688047
    .word -7349003, 5366998, 12328918, 4619244
    .word -470537213, 343634678, 789387991, 295757969
    .word 3239810, -6302532, -1658892, 3777116
    .word 207436460, -403534444, -106214465, 241838741
    .word 15983739, -10344633, 3066378, -1496607
    .word 1023396508, -662339474, 196332068, -95823785
    .word 8555609, -2064324, 7529923, 9327669
    .word 547793002, -132173203, 482121042, 597225961
    .word 8906523, 6672800, 12499302, -159081
    .word 570261097, 427241725, 800297228, -10185535
    .word 2032609, -9334930, 13583245, -9057256
    .word 130142575, -597690863, 869699230, -579912132
    .word 16377309, 420185, 262776, -4747365
    .word 1048595753, 26903334, 16824852, -303961217
    .word 8682394, -3993761, 6839818, 2187432
    .word 555910710, -255709947, 437935445, 140055482
    .word 11677665, 2821603, -11932469, -752155
    .word 747689985, 180659773, -764004411, -48158494
    .word -14621761, 6490436, 11154556, -10065629
    .word -936192661, 415565440, 714196700, -644475586
    .word -109210, 14649721, -9669830, 2039454
    .word -6992427, 937982866, -619133624, 130580842
    .word 3439320, 1823812, 11721671, -12135782
    .word 220210558, 116773856, 750507573, -777022004
    .word 8086868, 9441694, 5966365, 9303245
    .word 517780756, 604526680, 382010561, 595662157
    .word -167509, -6308779, 16260561, -670241
    .word -10725158, -403934423, 1041120688, -42913757
    .word 4466823, 4138191, 3085779, -1950083
    .word 285998855, 264957418, 197574263, -124858654
    .word -1055811, -6594827, 10670045, 13957825
    .word -67600784, -422249320, 683174743, 893682596
    .word -16394934, 468389, -1562306, 13393196
    .word -1049724235, 29989708, -100030319, 857530895
    .word -11916615, -13303721, 2530620, 9039748
    .word -762989321, -851802048, 162028901, 578791141
    .word -15001378, 578150, 10910070, -12796145
    .word -960498533, 37017414, 698542909, -819303300
    .word 12907127, -16628385, 6163623, -7614159
    .word 826409183, -1064671485, 394640469, -487514450
    .word 4243924, -16559327, -9982059, 10275138
    .word 271727222, -1060249884, -639124821, 657889893
    .word -5391490, -12595595, 12756988, -1376698
    .word -345202836, -806462614, 816796181, -88146330
    .word 7218122, 8601697, -14243431, 15219322
    .word 462157249, 550743895, -911969192, 974452910
    .word 8080118, 8323149, 1141997, 16588920
    .word 517348572, 532909203, 73119046, 1062144645
    .word 14570588, -12266525, -13938102, -5515683
    .word 932916189, -785393133, -892419784, -353154585
    .word -10332782, 11467813, -13881269, -4125877
    .word -661580686, 734253717, -888780918, -264168985
    .word 11555061, 9167368, 13796351, -1317986
    .word 739839976, 586962312, 883343843, -84387156
    .word 13683154, -12680065, 8471190, -10839930
    .word 876096139, -811871005, 542387877, -694052030
    .word -5285742, -2625042, 13379770, 1895877
    .word -338432072, -168074492, 856671264, 121387987
    .word 1092100, -3921991, 1675090, 5094875
    .word 69924273, -251114704, 107251580, 326211363
    .word 13313355, -6278344, 10244636, 2715589
    .word 852418887, -401985751, 655936931, 173871977
    .word -14782867, -3850070, -12256228, 6188245
    .word -946507852, -246509793, -784733843, 396216950
    .word -3751145, 15623060, 5089118, 5443964
    .word -240175887, 1000303186, 325842757, 348562608
    .word -867366, 5912628, -269435, -11431015
    .word -55535150, 378569923, -17251210, -731897639
    .word 4225623, -13383598, 5621700, 884768
    .word 270555458, -856916361, 359942573, 56649354
    .word -5101026, 8273922, 2707529, 4652302
    .word -326605195, 529757329, 173355916, 297874585
    .word 8012684, -7947113, 325347, -799979
    .word 513030951, -508832614, 20831107, -51220538
    .word 5596565, 6585916, -2869564, -15775673
    .word 358333246, 421678772, -183730589, -1010074592
    .word -14222774, 362688, 13668282, -11598108
    .word -910646579, 23221953, 875143924, -742596161
    .word -10322256, 6830499, 12366280, 10260018
    .word -660906734, 437338774, 791780181, 656921800
    .word -6561257, 16713226, -6260072, 6324340
    .word -420099922, 1070103630, -400815843, 404930753
    .word -8716133, 10863194, 11114544, -4844457
    .word -558070929, 695541563, 711634838, -310177761
    .word 7257035, 3968087, 14087639, 1171804
    .word 464648746, 254066109, 901994243, 75027509
    .word 10666179, 10352472, 2487446, 10385297
    .word 682927214, 662841385, 159264584, 664943083
    .word -1467624, -4479474, -6041499, 8665637
    .word -93968081, -286808865, -386821192, 554837804
.Lwntt_bottom1:
    .word 6718443, 430164125
    .word -14776120, -946075859
    .word -4239008, -271412464
    .word -14776120, -946075859
    .word 4239008, 271412464
    .word 14776120, 946075859
    .word -6718443, -430164125
    .word 14776120, 946075859
.Lwntt_constants2:
    .word 33550337, 33550337, 33550337, 33550337
    .word 4278194177, 4278194177, 4278194177, 4278194177
    .word 3914206, 3914206, 3914206, 3914206
    .word 250539760, 250539760, 250539760, 250539760
    .word 64, 64, 64, 64
    .word 33554431, 33554431, 33554431, 33554431
    .word 4095, 4095, 4095, 4095
.Lwntt_f2_512:
    .word 1, 64
    .word 8433925, 539837082
    .word 14921815, 955112722
    .word 7265307, 465036401
    .word -6244019, -399665991
    .word -6029602, -385941629
    .word 7702823, 493040843
    .word 4172010, 267041230
    .word 255445, 16350475
    .word 2631507, 168437004
    .word 15695768, 1004651760
    .word 15905123, 1018052116
    .word 13137862, 840925795
    .word -2811894, -179983181
    .word -12543141, -802859005
    .word -7360355, -471120216
    .word -3257440, -208501606
    .word -9246517, -591849318
    .word 5983912, 383017112
    .word 5434709, 347863829
    .word -5501183, -352118685
    .word -5097997, -326311631
    .word 8081092, 517253014
    .word -4997495, -319878718
    .word -14852863, -950699256
    .word 740072, 47370389
    .word 7047120, 451070729
    .word -10154218, -649949272
    .word 6173810, 395172067
    .word -1513010, -96844459
    .word -10588996, -677778460
    .word 5212575, 333645518
    .word -16179053, -1035585775
    .word -8456955, -541311182
    .word 8236665, 527210901
    .word -562866, -36027821
    .word 1754428, 112297097
    .word 9042790, 578809198
    .word -10813606, -692155255
    .word 13996356, 895876117
    .word 6519423, 417293999
    .word -14220882, -910247535
    .word 6156981, 394094880
    .word 15439012, 988217371
    .word -5541186, -354679189
    .word -5210900, -333538305
    .word -15238786, -975401342
    .word 7496015, 479803515
    .word 15930566, 1019680666
    .word 9536185, 610390332
    .word -2686341, -171946808
    .word 9856327, 630881921
    .word -13090077, -837867182
    .word 11269975, 721366436
    .word 6160655, 394330044
    .word 1168074, 74765860
    .word -4043534, -258817762
    .word 15009103, 960699836
    .word -7334084, -469438667
    .word -2039313, -130531962
    .word -382160, -24461225
    .word 4996916, 319841658
    .word -3590847, -229842258
    .word 15515989, 993144500
    .word 13682589, 875792578
    .word 2004823, 128324333
    .word -4269300, -273268550
    .word 3773314, 241521571
    .word 10619470, 679729034
    .word 14636455, 936847453
    .word 2301665, 147324540
    .word 12748610, 816010626
    .word 9039793, 578617367
    .word 9667267, 618780604
    .word 15916022, 1018749737
    .word 6563057, 420086916
    .word 11566352, 740336879
    .word -6757468, -432530738
    .word 12710337, 813560855
    .word 5220545, 334155661
    .word 878186, 56210764
    .word 16014267, 1025038184
    .word 4851793, 310552652
    .word -10244525, -655729626
    .word -10090928, -645898218
    .word 3425390, 219251718
    .word -8277873, -529848535
    .word 3322449, 212662689
    .word 10669588, 682936978
    .word 5393742, 345241621
    .word -16736232, -1071249584
    .word 13597375, 870338217
    .word -4711250, -301556802
    .word 5959590, 381460314
    .word 2271277, 145379470
    .word 13660053, 874350098
    .word -2269872, -145289539
    .word -7264389, -464977642
    .word -1540678, -98615427
    .word 15718276, 1006092448
    .word -14668060, -938870420
    .word 926175, 59282435
    .word 375524, 24036469
    .word -10561100, -675992899
    .word -10529006, -673938632
    .word -16258972, -1040701216
    .word -13038700, -834578652
    .word -15117992, -967669583
    .word -14500877, -928169402
    .word -10203649, -653113242
    .word 5314697, 340182124
    .word 2408670, 154173695
    .word 14378272, 920321725
    .word -9784636, -626293137
    .word 5433838, 347808079
    .word -3926055, -251298189
    .word 15531894, 994162544
    .word -12537949, -802526677
    .word -1611540, -103151149
    .word 3077907, 197010091
    .word 1648639, 105525774
    .word -3337194, -213606485
    .word 2205546, 141172173
    .word -4445871, -284570473
    .word 16010558, 1024800779
    .word -7661948, -490424524
    .word 2799690, 179202030
    .word -16193980, -1036541220
    .word 12759331, 816696854
    .word 10991503, 703542053
    .word -15111271, -967239386
    .word 3389855, 216977200
    .word -2642327, -169129569
    .word -13847628, -886356363
    .word 7828558, 501088865
    .word -15320011, -980600377
    .word -7281244, -466056494
    .word -2568684, -164415841
    .word 1852603, 118581064
    .word -12687495, -812098789
    .word -3540749, -226635595
    .word 5346461, 342215268
    .word -1838575, -117683162
    .word -8251204, -528141511
    .word 6209026, 397426166
    .word -13543671, -866900741
    .word 10669950, 682960149
    .word 5393925, 345253335
    .word -16643459, -1065311387
    .word -6838114, -437692712
    .word 16376788, 1048242360
    .word 4015571, 257027912
    .word 6015232, 385021836
    .word 14162508, 906511143
    .word -10449793, -668868381
    .word 5931709, 379675712
    .word 10320385, 660585258
    .word 2714838, 173770839
    .word 10640467, 681073006
    .word -10469343, -670119734
    .word -10946023, -700630977
    .word 9017350, 577180839
    .word -15460491, -989592194
    .word -8464426, -541789384
    .word 5915876, 378662276
    .word 6327120, 404985105
    .word 7091097, 453885600
    .word -10410028, -666323110
    .word 11790682, 754695751
    .word 5033678, 322194713
    .word 5695786, 364574797
    .word -10281268, -658081465
    .word 6665666, 426654693
    .word 10784099, 690266576
    .word 2578535, 165046382
    .word 10108160, 647001200
    .word -10089674, -645817952
    .word 11211185, 717603417
    .word 16140428, 1033113474
    .word -11674237, -747242362
    .word -2101717, -134526306
    .word -6901341, -441739734
    .word 13657091, 874160507
    .word 11445343, 732591358
    .word 13663747, 874586543
    .word -15613995, -999417649
    .word -9283470, -594214598
    .word -3766220, -241067500
    .word -606391, -38813761
    .word -10594080, -678103876
    .word 4468561, 286022810
    .word 12175781, 779345096
    .word -6356706, -406878840
    .word 14210459, 909580382
    .word -11074316, -708842732
    .word -6154425, -393931276
    .word 2356934, 150862187
    .word -1032843, -66110020
    .word -11551106, -739361016
    .word -8063703, -516139982
    .word 13996293, 895872085
    .word 11987540, 767296201
    .word -14885791, -952806905
    .word -15402979, -985910977
    .word 6208165, 397371055
    .word 5270033, 337323279
    .word 12766306, 817143309
    .word -9672720, -619129639
    .word -8597020, -550276436
    .word -15653027, -1001916002
    .word -6337426, -405644769
    .word 1801020, 115279349
    .word -12620891, -807835613
    .word -3692440, -236345004
    .word -3720230, -238123781
    .word 158302, 10132565
    .word 5084772, 325465128
    .word 8131308, 520467230
    .word 7076354, 452941933
    .word -14217381, -910023444
    .word 9031846, 578108697
    .word -14711719, -941664937
    .word -856825, -54843493
    .word 9298305, 595164154
    .word 11836922, 757655473
    .word 608390, 38941712
    .word -5809356, -371844164
    .word -2009969, -128653717
    .word -16123009, -1031998522
    .word 5288089, 338479004
    .word 10736463, 687217500
    .word 9412810, 602493369
    .word -8031498, -514078610
    .word 5022566, 321483458
    .word -5987573, -383251444
    .word -15724094, -1006464845
    .word -3314896, -212179238
    .word 12226311, 782579410
    .word 3492970, 223577365
    .word 3248671, 207940321
    .word -2899060, -185562486
    .word -9065347, -580253022
    .word -2821829, -180619099
    .word 5153810, 329884099
    .word 3346823, 214222816
    .word 16242739, 1039662177
    .word -9490865, -607489498
    .word -10822100, -692698937
    .word 6206901, 397290149
    .word 13795999, 883051704
    .word 6881540, 440472315
    .word -228430, -14621304
    .word -486199, -31120534
    .word -10162598, -650485658
    .word -13107968, -839012345
    .word -4216711, -269902443
.Lwntt_f2_256:
    .word 1, 64
    .word 14921815, 955112722
    .word -6244019, -399665991
    .word 7702823, 493040843
    .word 255445, 16350475
    .word 15695768, 1004651760
    .word 13137862, 840925795
    .word -12543141, -802859005
    .word -3257440, -208501606
    .word 5983912, 383017112
    .word -5501183, -352118685
    .word 8081092, 517253014
    .word -14852863, -950699256
    .word 7047120, 451070729
    .word 6173810, 395172067
    .word -10588996, -677778460
    .word -16179053, -1035585775
    .word 8236665, 527210901
    .word 1754428, 112297097
    .word -10813606, -692155255
    .word 6519423, 417293999
    .word 6156981, 394094880
    .word -5541186, -354679189
    .word -15238786, -975401342
    .word 15930566, 1019680666
    .word -2686341, -171946808
    .word -13090077, -837867182
    .word 6160655, 394330044
    .word -4043534, -258817762
    .word -7334084, -469438667
    .word -382160, -24461225
    .word -3590847, -229842258
    .word 13682589, 875792578
    .word -4269300, -273268550
    .word 10619470, 679729034
    .word 2301665, 147324540
    .word 9039793, 578617367
    .word 15916022, 1018749737
    .word 11566352, 740336879
    .word 12710337, 813560855
    .word 878186, 56210764
    .word 4851793, 310552652
    .word -10090928, -645898218
    .word -8277873, -529848535
    .word 10669588, 682936978
    .word -16736232, -1071249584
    .word -4711250, -301556802
    .word 2271277, 145379470
    .word -2269872, -145289539
    .word -1540678, -98615427
    .word -14668060, -938870420
    .word 375524, 24036469
    .word -10529006, -673938632
    .word -13038700, -834578652
    .word -14500877, -928169402
    .word 5314697, 340182124
    .word 14378272, 920321725
    .word 5433838, 347808079
    .word 15531894, 994162544
    .word -1611540, -103151149
    .word 1648639, 105525774
    .word 2205546, 141172173
    .word 16010558, 1024800779
    .word 2799690, 179202030
    .word 12759331, 816696854
    .word -15111271, -967239386
    .word -2642327, -169129569
    .word 7828558, 501088865
    .word -7281244, -466056494
    .word 1852603, 118581064
    .word -3540749, -226635595
    .word -1838575, -117683162
    .word 6209026, 397426166
    .word 10669950, 682960149
    .word -16643459, -1065311387
    .word 16376788, 1048242360
    .word 6015232, 385021836
    .word -10449793, -668868381
    .word 10320385, 660585258
    .word 10640467, 681073006
    .word -10946023, -700630977
    .word -15460491, -989592194
    .word 5915876, 378662276
    .word 7091097, 453885600
    .word 11790682, 754695751
    .word 5695786, 364574797
    .word 6665666, 426654693
    .word 2578535, 165046382
    .word -10089674, -645817952
    .word 16140428, 1033113474
    .word -2101717, -134526306
    .word 13657091, 874160507
    .word 13663747, 874586543
    .word -9283470, -594214598
    .word -606391, -38813761
    .word 4468561, 286022810
    .word -6356706, -406878840
    .word -11074316, -708842732
    .word 2356934, 150862187
    .word -11551106, -739361016
    .word 13996293, 895872085
    .word -14885791, -952806905
    .word 6208165, 397371055
    .word 12766306, 817143309
    .word -8597020, -550276436
    .word -6337426, -405644769
    .word -12620891, -807835613
    .word -3720230, -238123781
    .word 5084772, 325465128
    .word 7076354, 452941933
    .word 9031846, 578108697
    .word -856825, -54843493
    .word 11836922, 757655473
    .word -5809356, -371844164
    .word -16123009, -1031998522
    .word 10736463, 687217500
    .word -8031498, -514078610
    .word -5987573, -383251444
    .word -3314896, -212179238
    .word 3492970, 223577365
    .word -2899060, -185562486
    .word -2821829, -180619099
    .word 3346823, 214222816
    .word -9490865, -607489498
    .word 6206901, 397290149
    .word 6881540, 440472315
    .word -486199, -31120534
    .word -13107968, -839012345
.Lwntt_f2_128:
    .word 1, 64
    .word -6244019, -399665991
    .word 255445, 16350475
    .word 13137862, 840925795
    .word -3257440, -208501606
    .word -5501183, -352118685
    .word -14852863, -950699256
    .word 6173810, 395172067
    .word -16179053, -1035585775
    .word 1754428, 112297097
    .word 6519423, 417293999
    .word -5541186, -354679189
    .word 15930566, 1019680666
    .word -13090077, -837867182
    .word -4043534, -258817762
    .word -382160, -24461225
    .word 13682589, 875792578
    .word 10619470, 679729034
    .word 9039793, 578617367
    .word 11566352, 740336879
    .word 878186, 56210764
    .word -10090928, -645898218
    .word 10669588, 682936978
    .word -4711250, -301556802
    .word -2269872, -145289539
    .word -14668060, -938870420
    .word -10529006, -673938632
    .word -14500877, -928169402
    .word 14378272, 920321725
    .word 15531894, 994162544
    .word 1648639, 105525774
    .word 16010558, 1024800779
    .word 12759331, 816696854
    .word -2642327, -169129569
    .word -7281244, -466056494
    .word -3540749, -226635595
    .word 6209026, 397426166
    .word -16643459, -1065311387
    .word 6015232, 385021836
    .word 10320385, 660585258
    .word -10946023, -700630977
    .word 5915876, 378662276
    .word 11790682, 754695751
    .word 6665666, 426654693
    .word -10089674, -645817952
    .word -2101717, -134526306
    .word 13663747, 874586543
    .word -606391, -38813761
    .word -6356706, -406878840
    .word 2356934, 150862187
    .word 13996293, 895872085
    .word 6208165, 397371055
    .word -8597020, -550276436
    .word -12620891, -807835613
    .word 5084772, 325465128
    .word 9031846, 578108697
    .word 11836922, 757655473
    .word -16123009, -1031998522
    .word -8031498, -514078610
    .word -3314896, -212179238
    .word -2899060, -185562486
    .word 3346823, 214222816
    .word 6206901, 397290149
    .word -486199, -31120534
.Lwntt_f2_64:
    .word 1, 64
    .word 255445, 16350475
    .word -3257440, -208501606
    .word -14852863, -950699256
    .word -16179053, -1035585775
    .word 6519423, 417293999
    .word 15930566, 1019680666
    .word -4043534, -258817762
    .word 13682589, 875792578
    .word 9039793, 578617367
    .word 878186, 56210764
    .word 10669588, 682936978
    .word -2269872, -145289539
    .word -10529006, -673938632
    .word 14378272, 920321725
    .word 1648639, 105525774
    .word 12759331, 816696854
    .word -7281244, -466056494
    .word 6209026, 397426166
    .word 6015232, 385021836
    .word -10946023, -700630977
    .word 11790682, 754695751
    .word -10089674, -645817952
    .word 13663747, 874586543
    .word -6356706, -406878840
    .word 13996293, 895872085
    .word -8597020, -550276436
    .word 5084772, 325465128
    .word 11836922, 757655473
    .word -8031498, -514078610
    .word -2899060, -185562486
    .word 6206901, 397290149
.Lwntt_f2_32:
    .word 1, 64
    .word -3257440, -208501606
    .word -16179053, -1035585775
    .word 15930566, 1019680666
    .word 13682589, 875792578
    .word 878186, 56210764
    .word -2269872, -145289539
    .word 14378272, 920321725
    .word 12759331, 816696854
    .word 6209026, 397426166
    .word -10946023, -700630977
    .word -10089674, -645817952
    .word -6356706, -406878840
    .word -8597020, -550276436
    .word 11836922, 757655473
    .word -2899060, -185562486
.Lwntt_f2_16:
    .word 1, 64
    .word -16179053, -1035585775
    .word 13682589, 875792578
    .word -2269872, -145289539
    .word 12759331, 816696854
    .word -10946023, -700630977
    .word -6356706, -406878840
    .word 11836922, 757655473
.Lwntt_f2_pair2048:
    .word 1, -11615310, -6976608, -6301100
    .word 64, -743470574, -446557410, -403319621
    .word 12759331, -3810660, 10560273, -7299542
    .word 816696854, -243912007, 675939964, -467227709
    .word 1, -6976608, 8433925, -10199844
    .word 64, -446557410, 539837082, -652869693
    .word 8433925, 2654777, -10199844, -9116914
    .word 539837082, 169926466, -652869693, -583553713
    .word 10991503, -13418764, 14143127, 5021866
    .word 703542053, -858905717, 905270608, 321438653
    .word 14921815, -11273187, 7265307, 12744541
    .word 955112722, -721572029, 465036401, 815750179
    .word 14921815, 3659068, -11273187, -2013773
    .word 955112722, 234208935, -721572029, -128897203
    .word -15111271, -13641875, -11108354, -4875761
    .word -967239386, -873186564, -711021429, -312086791
    .word -6244019, 13393719, -6029602, -14638335
    .word -399665991, 857302642, -385941629, -936967788
    .word 7265307, 552223, 12744541, 8898800
    .word 465036401, 35346586, 815750179, 569592713
    .word 3389855, -10881568, 10140134, 6710550
    .word 216977200, -696505354, 649047786, 429527620
    .word 7702823, 11228736, 4172010, 15871259
    .word 493040843, 718726818, 267041230, 1015884555
    .word -6244019, 16683609, 13393719, 9874033
    .word -399665991, 1067881301, 857302642, 632015243
    .word -2642327, 1542814, 12169807, 10621428
    .word -169129569, 98752148, 778962713, 679854362
    .word 255445, -12829794, 2631507, -13529497
    .word 16350475, -821207037, 168437004, -865993494
    .word -6029602, 5375523, -14638335, -14564014
    .word -385941629, 344075463, -936967788, -932210663
    .word -13847628, 16164892, 1981518, -12054536
    .word -886356363, 1034679361, 126832631, -771584469
    .word 15695768, 13272169, 15905123, 5875287
    .word 1004651760, 849522492, 1018052116, 376064263
    .word 7702823, -13872347, 11228736, 8022490
    .word 493040843, -887938572, 718726818, 513502028
    .word 7828558, 14844750, 14533058, -3128092
    .word 501088865, 950179960, 930229238, -200222323
    .word 13137862, -4166294, -2811894, -3774414
    .word 840925795, -266675361, -179983181, -241591980
    .word 4172010, 11430601, 15871259, 13694339
    .word 267041230, 731647755, 1015884555, 876544670
    .word -15320011, -16036454, 117744, 12876828
    .word -980600377, -1026458325, 7536536, 824217580
    .word -12543141, 5506379, -7360355, 11032175
    .word -802859005, 352451269, -471120216, 706145378
    .word 255445, -15260018, -12829794, -7071925
    .word 16350475, -976760356, -821207037, -452658443
    .word -7281244, 15434018, -12359663, -4426741
    .word -466056494, 987897716, -791114980, -283346004
    .word -3257440, -9159159, -9246517, 11403542
    .word -208501606, -586257723, -591849318, 729915767
    .word 2631507, -3451016, -13529497, -7004212
    .word 168437004, -220891982, -865993494, -448324282
    .word -2568684, 14660636, -9862656, 13425175
    .word -164415841, 938395226, -631287027, 859316071
    .word 5983912, 14106018, 5434709, 5462694
    .word 383017112, 902895342, 347863829, 349655088
    .word 15695768, 11786777, 13272169, -14477101
    .word 1004651760, 754445801, 849522492, -926647553
    .word 1852603, -9456533, 13364919, 391806
    .word 118581064, -605291982, 855459217, 25078645
    .word -5501183, -8730853, -5097997, 14400476
    .word -352118685, -558842793, -326311631, 921742954
    .word 15905123, -16562850, 5875287, -15567098
    .word 1018052116, -1060151781, 376064263, -996415875
    .word -12687495, 3282690, -7238455, -10923591
    .word -812098789, 210117803, -463317664, -699195154
    .word 8081092, 12655267, -4997495, -13714114
    .word 517253014, 810035945, -319878718, -877810424
    .word 13137862, 12943580, -4166294, -8425638
    .word 840925795, 828490229, -266675361, -539306649
    .word -3540749, -11686509, 9223369, 8472607
    .word -226635595, -748027866, 590367665, 542313032
    .word -14852863, 4930277, 740072, 3326502
    .word -950699256, 315576241, 47370389, 212922113
    .word -2811894, 2279999, -3774414, -8337311
    .word -179983181, 145937746, -241591980, -533653031
    .word 5346461, -439672, -5068809, 12531677
    .word 342215268, -28142443, -324443371, 802125220
    .word 7047120, 5574210, -10154218, -7747674
    .word 451070729, 356792983, -649949272, -495911657
    .word -12543141, -1535138, 5506379, -16726584
    .word -802859005, -98260824, 352451269, -1070632036
    .word -1838575, -9675675, -14888914, 12915389
    .word -117683162, -619318782, -953006801, 826685785
    .word 6173810, 5907490, -1513010, 3542466
    .word 395172067, 378125507, -96844459, 226745496
    .word -7360355, 4043335, 11032175, -9011787
    .word -471120216, 258805025, 706145378, -576824764
    .word -8251204, -2945004, 16014128, 12738643
    .word -528141511, -188503261, 1025029287, 815372660
    .word -10588996, 15507517, 5212575, -9862538
    .word -677778460, 992602226, 333645518, -631279474
    .word -3257440, -15843328, -9159159, -3536197
    .word -208501606, -1014096753, -586257723, -226344231
    .word 6209026, 9076803, 6798013, -8296497
    .word 397426166, 580986296, 435125935, -531040616
    .word -16179053, 2057959, -8456955, 8918191
    .word -1035585775, 131725452, -541311182, 570833889
    .word -9246517, -9677445, 11403542, 14987533
    .word -591849318, -619432076, 729915767, 959319188
    .word -13543671, -3103931, -4255916, 12581083
    .word -866900741, -198675830, -272411869, 805287590
    .word 8236665, -5779167, -562866, -3755637
    .word 527210901, -369911832, -36027821, -240390105
    .word 5983912, -1092289, 14106018, 16381217
    .word 383017112, -69915028, 902895342, 1048525851
    .word 10669950, 191815, -13458491, 4228399
    .word 682960149, 12277658, -861448556, 270650566
    .word 1754428, 11725464, 9042790, -14462194
    .word 112297097, 750521290, 578809198, -925693388
    .word 5434709, 1579472, 5462694, 16344315
    .word 347863829, 101098546, 349655088, 1046163834
    .word 5393925, -10375928, -964731, 4825295
    .word 345253335, -664140444, -61750320, 308856573
    .word -10813606, -4159862, 13996356, -7663743
    .word -692155255, -266263663, 895876117, -490539418
    .word -5501183, -12918250, -8730853, 569977
    .word -352118685, -826868912, -558842793, 36482980
    .word -16643459, 15144418, -8921620, -13594418
    .word -1065311387, 969361053, -571053372, -870148945
    .word 6519423, -4893698, -14220882, 5867358
    .word 417293999, -313234899, -910247535, 375556745
    .word -5097997, 14044572, 14400476, -16116309
    .word -326311631, 898962318, 921742954, -1031569669
    .word -6838114, 14514236, 6240836, 15927084
    .word -437692712, 929024483, 399462255, 1019457791
    .word 6156981, -10935978, 15439012, 13193050
    .word 394094880, -699988019, 988217371, 844458258
    .word 8081092, -6987554, 12655267, 13818081
    .word 517253014, -447258040, 810035945, 884465125
    .word 16376788, -16574259, 1115927, -845790
    .word 1048242360, -1060882047, 71428045, -54137167
    .word -5541186, 4815805, -5210900, -438586
    .word -354679189, 308249139, -333538305, -28072930
    .word -4997495, 2584530, -13714114, 6892703
    .word -319878718, 165430109, -877810424, 441186835
    .word 4015571, 12659771, 3437224, 9025842
    .word 257027912, 810324236, 220009186, 577724394
    .word -15238786, -9675126, 7496015, -2666685
    .word -975401342, -619283642, 479803515, -170688671
    .word -14852863, 11130676, 4930277, 5430723
    .word -950699256, 712450212, 315576241, 347608694
    .word 6015232, -6297398, -13461998, 9011451
    .word 385021836, -403082664, -861673031, 576803257
    .word 15930566, 14871010, 9536185, -6940491
    .word 1019680666, 951860806, 610390332, -444245640
    .word 740072, 992809, 3326502, -5688559
    .word 47370389, 63547531, 212922113, -364112212
    .word 14162508, 11460026, 12657528, -12034295
    .word 906511143, 733531185, 810180667, -770288886
    .word -2686341, -5640242, 9856327, 855937
    .word -171946808, -361019547, 630881921, 54786654
    .word 7047120, -15161113, 5574210, 1294914
    .word 451070729, -970429664, 356792983, 82884611
    .word -10449793, 14690655, -1201105, 3833177
    .word -668868381, 940316677, -76880102, 245353271
    .word -13090077, 16651783, 11269975, -10025527
    .word -837867182, 1065844188, 721366436, -641712043
    .word -10154218, -8127722, -7747674, 2508221
    .word -649949272, -520237698, -495911657, 160545737
    .word 5931709, -2304960, -8485030, -8349768
    .word 379675712, -147535445, -543108201, -534450377
    .word 6160655, -10536302, 1168074, 14692623
    .word 394330044, -674405633, 74765860, 940442644
    .word 6173810, 8125059, 5907490, -10687815
    .word 395172067, 520067245, 378125507, -684103648
    .word 10320385, 10697888, -9479501, 1525175
    .word 660585258, 684748399, -606762114, 97623114
    .word -4043534, -11757375, 15009103, -13265404
    .word -258817762, -752563843, 960699836, -849089479
    .word -1513010, 11058456, 3542466, -2900583
    .word -96844459, 707827568, 226745496, -185659970
    .word 2714838, 8373824, 12539128, 12356075
    .word 173770839, 535990149, 802602142, 790885320
    .word -7334084, 14054438, -2039313, -2719264
    .word -469438667, 899593819, -130531962, -174054138
    .word -10588996, 9297544, 15507517, -4154051
    .word -677778460, 595115444, 992602226, -265891714
    .word 10640467, 6086786, 14309363, 11343730
    .word 681073006, 389601851, 915911010, 726087332
    .word -382160, 2332564, 4996916, -6420631
    .word -24461225, 149302317, 319841658, -410970539
    .word 5212575, 1734364, -9862538, -15167925
    .word 333645518, 111012844, -631279474, -970865685
    .word -10469343, -8229998, 9365390, -6499287
    .word -670119734, -526784161, 599458118, -416005137
    .word -3590847, -4079913, 15515989, 15083393
    .word -229842258, -261146302, 993144500, 965454977
    .word -16179053, -14878919, 2057959, 11702459
    .word -1035585775, -952367043, 131725452, 749048790
    .word -10946023, -823971, 8812379, 7928788
    .word -700630977, -52740580, 564061094, 507504368
    .word 13682589, -3589309, 2004823, 2912220
    .word 875792578, -229743814, 128324333, 186404829
    .word -8456955, 1097622, 8918191, -15307948
    .word -541311182, 70256382, 570833889, -979828251
    .word 9017350, 5236972, -10837404, 16242024
    .word 577180839, 335207117, -693678513, 1039616411
    .word -4269300, 15003551, 3773314, 3784768
    .word -273268550, 960344465, 241521571, 242254717
    .word 8236665, -14459364, -5779167, 6534247
    .word 527210901, -925512246, -369911832, 418242851
    .word -15460491, 15622688, 1565140, -686580
    .word -989592194, 999974069, 100181186, -43946483
    .word 10619470, -12174140, 14636455, -9861550
    .word 679729034, -779240059, 936847453, -631216234
    .word -562866, 9558281, -3755637, 1727656
    .word -36027821, 611804649, -240390105, 110583480
    .word -8464426, -15643187, -6067139, -10912659
    .word -541789384, -1001286165, -388344290, -698495421
    .word 2301665, 14292283, 12748610, -10476869
    .word 147324540, 914817757, 816010626, -670601457
    .word 1754428, 14748761, 11725464, 9770700
    .word 112297097, 944035915, 750521290, 625401124
    .word 5915876, 13501173, 4440030, 11814631
    .word 378662276, 864180537, 284196603, 756228675
    .word 9039793, -7427969, 9667267, 415599
    .word 578617367, -475448040, 618780604, 26601582
    .word 9042790, -10431469, -14462194, -13782127
    .word 578809198, -667695502, -925693388, -882163788
    .word 6327120, 16185908, 6878570, 16074763
    .word 404985105, 1036024549, 440282212, 1028910401
    .word 15916022, -7111663, 6563057, 13550768
    .word 1018749737, -455201985, 420086916, 867355004
    .word -10813606, 16321187, -4159862, -1499059
    .word -692155255, 1044683462, -266263663, -95951486
    .word 7091097, 15782179, 13116059, -9946503
    .word 453885600, 1010182739, 839530233, -636653890
    .word 11566352, -8905433, -6757468, 9863558
    .word 740336879, -570017277, -432530738, 631344762
    .word 13996356, 2411895, -7663743, -9933180
    .word 895876117, 154380121, -490539418, -635801113
    .word -10410028, -14172353, 1718428, -5491607
    .word -666323110, -907141300, 109992816, -351505746
    .word 12710337, 11659269, 5220545, 13030448
    .word 813560855, 746284293, 334155661, 834050460
    .word 6519423, 4463090, -4893698, -387445
    .word 417293999, 285672624, -313234899, -24799507
    .word 11790682, 15542243, -15257697, 2506644
    .word 754695751, 994824961, -976611794, 160444797
    .word 878186, 1767830, 16014267, 9420287
    .word 56210764, 113154929, 1025038184, 602971955
    .word -14220882, 1885481, 5867358, -13449173
    .word -910247535, 120685513, 375556745, -860852131
    .word 5033678, 5725339, 11842438, 8496249
    .word 322194713, 366466420, 758008540, 543826305
    .word 4851793, 11342504, -10244525, -12987541
    .word 310552652, 726008858, -655729626, -831304077
    .word 6156981, -15636650, -10935978, 11459165
    .word 394094880, -1000867746, -699988019, 733476074
    .word 5695786, -7949316, -12178729, -15816601
    .word 364574797, -508818320, -779533791, -1012386016
    .word -10090928, -1282737, 3425390, -185053
    .word -645898218, -82105188, 219251718, -11844838
    .word 15439012, -10685130, 13193050, -45978
    .word 988217371, -683931787, 844458258, -2942951
    .word -10281268, 5434833, 3945523, 12672064
    .word -658081465, 347871766, 252544293, 811111084
    .word -8277873, 5003878, 3322449, 305253
    .word -529848535, 320287280, 212662689, 19538576
    .word -5541186, -4289433, 4815805, -208604
    .word -354679189, -274557219, 308249139, -13352286
    .word 6665666, 245070, 14321065, 1401297
    .word 426654693, 15686394, 916660030, 89693954
    .word 10669588, -4201670, 5393742, 841727
    .word 682936978, -268939702, 345241621, 53877103
    .word -5210900, 1816846, -438586, -4368757
    .word -333538305, 116292336, -28072930, -279634575
    .word 10784099, -61472, -1935714, -7910895
    .word 690266576, -3934688, -123900817, -506359076
    .word -16736232, 12381297, 13597375, -10886837
    .word -1071249584, 792499725, 870338217, -696842611
    .word -15238786, -564427, -9675126, 16420263
    .word -975401342, -36127737, -619283642, 1051025100
    .word 2578535, 3120061, -5612576, 16112512
    .word 165046382, 199708276, -359248707, 1031326632
    .word -4711250, -16161823, 5959590, 1561248
    .word -301556802, -1034482921, 381460314, 99932068
    .word 7496015, -11870393, -2666685, -2728127
    .word 479803515, -759797878, -170688671, -174621439
    .word 10108160, -7598100, -8768848, 3140529
    .word 647001200, -486337753, -561274770, 201018388
    .word 2271277, 14876684, 13660053, 4369397
    .word 145379470, 952223986, 874350098, 279675540
    .word 15930566, 23453, 14871010, 2606125
    .word 1019680666, 1501175, 951860806, 166812358
    .word -10089674, 9134240, 6688788, 1494935
    .word -645817952, 584662713, 428134682, 95687518
    .word -2269872, 13237817, -7264389, -9156318
    .word -145289539, 847323696, -464977642, -586075877
    .word 9536185, -11943927, -6940491, -3038522
    .word 610390332, -764504629, -444245640, -194489144
    .word 11211185, 16480688, -8111032, -13424388
    .word 717603417, 1054892772, -519169408, -859265697
    .word -1540678, -16306488, 15718276, -643535
    .word -98615427, -1043742611, 1006092448, -41191267
    .word -2686341, -2238052, -5640242, -13399151
    .word -171946808, -143252811, -361019547, -857650332
    .word 16140428, -12429032, -6880743, -5859557
    .word 1033113474, -795555138, -440421301, -375057420
    .word -14668060, 12742626, 926175, 139441
    .word -938870420, 815627604, 59282435, 8925313
    .word 9856327, -8916552, 855937, -2232260
    .word 630881921, -570728980, 54786654, -142882077
    .word -11674237, -12029375, 11999255, 11774046
    .word -747242362, -769973968, 768046053, 753630918
    .word 375524, -5026936, -10561100, -11994651
    .word 24036469, -321763172, -675992899, -767751361
    .word -13090077, 6243398, 16651783, -8913624
    .word -837867182, 399626243, 1065844188, -570541565
    .word -2101717, -3022692, 16353456, 5766712
    .word -134526306, -193475900, 1046748930, 369114615
    .word -10529006, -4302665, -16258972, -7457892
    .word -673938632, -275404170, -1040701216, -477363346
    .word 11269975, 2414749, -10025527, 7727766
    .word 721366436, 154562799, -641712043, 494637390
    .word -6901341, -1157324, -3596024, 5324909
    .word -441739734, -74077776, -230173627, 340835772
    .word -13038700, -2287262, -15117992, 8853225
    .word -834578652, -146402635, -967669583, 566675557
    .word 6160655, -14256926, -10536302, 10950295
    .word 394330044, -912554633, -674405633, 700904419
    .word 13657091, 15726710, 2074701, 5935691
    .word 874160507, 1006632290, 132797071, 379930591
    .word -14500877, -13597170, -10203649, -10951649
    .word -928169402, -870325095, -653113242, -700991085
    .word 1168074, 13367838, 14692623, -12351688
    .word 74765860, 855646055, 940442644, -790604518
    .word 11445343, -9659050, -3677892, 10322398
    .word 732591358, -618254652, -235413818, 660714106
    .word 5314697, -68182, 2408670, 10901830
    .word 340182124, -4364181, 154173695, 697802280
    .word -4043534, -14558738, -11757375, 15813871
    .word -258817762, -931872958, -752563843, 1012211275
    .word 13663747, 4199798, -561739, 3735341
    .word 874586543, 268819879, -35955684, 239091003
    .word 14378272, 14779195, -9784636, 7563931
    .word 920321725, 945983928, -626293137, 484150670
    .word 15009103, -15886409, -13265404, 11794205
    .word 960699836, -1016854273, -849089479, 754921251
    .word -15613995, 13059400, 12042532, -12847890
    .word -999417649, 835903614, 770816119, -822365322
    .word 5433838, 9477265, -3926055, -15506034
    .word 347808079, 606618992, -251298189, -992507302
    .word -7334084, -1450660, 14054438, -7847129
    .word -469438667, -92853572, 899593819, -502277554
    .word -9283470, 1411744, -16340879, -13353284
    .word -594214598, 90362644, -1045943904, -854714486
    .word 15531894, 3097612, -12537949, -16228734
    .word 994162544, 198271365, -802526677, -1038765748
    .word -2039313, 10202953, -2719264, 1871952
    .word -130531962, 653068693, -174054138, 119819551
    .word -3766220, -1881382, -9094845, 1220105
    .word -241067500, -120423145, -582141125, 78096251
    .word -1611540, -4126087, 3077907, 5792002
    .word -103151149, -264101799, 197010091, 370733372
    .word -382160, -4017522, 2332564, -13511838
    .word -24461225, -257152791, 149302317, -864863180
    .word -606391, -4102222, -10992624, 16650518
    .word -38813761, -262574253, -703613805, 1065763218
    .word 1648639, -13754487, -3337194, 4446465
    .word 105525774, -880394612, -213606485, 284608494
    .word 4996916, 12612560, -6420631, -15542536
    .word 319841658, 807302364, -410970539, -994843715
    .word -10594080, 12940464, -11673957, -9933486
    .word -678103876, 828290781, -747224440, -635820700
    .word 2205546, -5259321, -4445871, 13931090
    .word 141172173, -336637627, -284570473, 891698583
    .word -3590847, -4931057, -4079913, 5859574
    .word -229842258, -315626167, -261146302, 375058508
    .word 4468561, -7916430, 10873693, 2207454
    .word 286022810, -506713360, 696001292, 141294300
    .word 16010558, -15200805, -7661948, -2216236
    .word 1024800779, -972970262, -490424524, -141856416
    .word 15515989, -5921950, 15083393, -2598669
    .word 993144500, -379051060, 965454977, -166335116
    .word 12175781, 2856404, 10965071, -16678731
    .word 779345096, 182832169, 701850198, -1067569071
    .word 2799690, -4456860, -16193980, 1639527
    .word 179202030, -285273855, -1036541220, 104942535
    .word 13682589, -2622971, -3589309, 13051784
    .word 875792578, -167890633, -229743814, 835416131
    .word -6356706, 11824198, 1372494, 2597465
    .word -406878840, 756841037, 87850337, 166258050
    .word 12759331, 10560273, 10991503, 14143127
    .word 816696854, 675939964, 703542053, 905270608
    .word 2004823, 10815167, 2912220, -16016038
    .word 128324333, 692255171, 186404829, -1025151542
    .word 14210459, 14874753, 7737547, -1745373
    .word 909580382, 952100387, 495263450, -111717506
    .word -15111271, -11108354, 3389855, 10140134
    .word -967239386, -711021429, 216977200, 649047786
    .word -4269300, -371535, 15003551, -11433003
    .word -273268550, -23781142, 960344465, -731801501
    .word -11074316, -9626333, 2892037, -418927
    .word -708842732, -616160509, 185112959, -26814600
    .word -2642327, 12169807, -13847628, 1981518
    .word -169129569, 778962713, -886356363, 126832631
    .word 3773314, 2499914, 3784768, -12174621
    .word 241521571, 160014024, 242254717, -779270847
    .word -6154425, -14597802, -6045123, -12909005
    .word -393931276, -934373359, -386935094, -826277159
    .word 7828558, 14533058, -15320011, 117744
    .word 501088865, 930229238, -980600377, 7536536
    .word 10619470, 15351203, -12174140, -6988698
    .word 679729034, 982596909, -779240059, -447331265
    .word 2356934, -14423269, -15382465, 14698009
    .word 150862187, -923201884, -984597921, 940787390
    .word -7281244, -12359663, -2568684, -9862656
    .word -466056494, -791114980, -164415841, -631287027
    .word 14636455, 10077427, -9861550, 16671386
    .word 936847453, 645034048, -631216234, 1067098933
    .word -1032843, -3676782, 657706, -13793623
    .word -66110020, -235342769, 42098322, -882899622
    .word 1852603, 13364919, -12687495, -7238455
    .word 118581064, 855459217, -812098789, -463317664
    .word 2301665, -3037, 14292283, -15854488
    .word 147324540, -194392, 914817757, -1014811080
    .word -11551106, 550988, -1891845, 2573071
    .word -739361016, 35267536, -121092858, 164696644
    .word -3540749, 9223369, 5346461, -5068809
    .word -226635595, 590367665, 342215268, -324443371
    .word 12748610, -14923094, -10476869, 9965177
    .word 816010626, -955194588, -670601457, 637849171
    .word -8063703, 1390704, -10873187, -8245339
    .word -516139982, 89015920, -695968904, -527766105
    .word -1838575, -14888914, -8251204, 16014128
    .word -117683162, -953006801, -528141511, 1025029287
    .word 9039793, 8953132, -7427969, 15325179
    .word 578617367, 573070386, -475448040, 980931169
    .word 13996293, -3930989, -4291820, -15567924
    .word 895872085, -251614003, -274710006, -996468746
    .word 6209026, 6798013, -13543671, -4255916
    .word 397426166, 435125935, -866900741, -272411869
    .word 9667267, 11384387, 415599, 11917881
    .word 618780604, 728689698, 26601582, 762837481
    .word 11987540, 4963824, 240071, 3622408
    .word 767296201, 317723511, 15366419, 231862409
    .word 10669950, -13458491, 5393925, -964731
    .word 682960149, -861448556, 345253335, -61750320
    .word 15916022, 7145298, -7111663, -13716159
    .word 1018749737, 457354888, -455201985, -877941320
    .word -14885791, 6216556, 11521062, 12767515
    .word -952806905, 397908145, 737437965, 817220694
    .word -16643459, -8921620, -6838114, 6240836
    .word -1065311387, -571053372, -437692712, 399462255
    .word 6563057, -6582728, 13550768, 2426870
    .word 420086916, -421346013, 867355004, 155338638
    .word -15402979, 16673975, -8633973, -12359843
    .word -985910977, 1067264650, -552641717, -791126501
    .word 16376788, 1115927, 4015571, 3437224
    .word 1048242360, 71428045, 257027912, 220009186
    .word 11566352, -8888562, -8905433, -14528840
    .word 740336879, -568937401, -570017277, -929959253
    .word 6208165, 11858287, 8147178, 15346346
    .word 397371055, 759023000, 521483034, 982286023
    .word 6015232, -13461998, 14162508, 12657528
    .word 385021836, -861673031, 906511143, 810180667
    .word -6757468, 11633016, 9863558, 10820686
    .word -432530738, 744603896, 631344762, 692608430
    .word 5270033, -7444012, -12378526, 11465179
    .word 337323279, -476474917, -792322359, 733861017
    .word -10449793, -1201105, 5931709, -8485030
    .word -668868381, -76880102, 379675712, -543108201
    .word 12710337, -4128714, 11659269, 12143121
    .word 813560855, -264269948, 746284293, 777254601
    .word 12766306, 3465945, -3291877, -6530572
    .word 817143309, 221847554, -210705843, -418007622
    .word 10320385, -9479501, 2714838, 12539128
    .word 660585258, -606762114, 173770839, 802602142
    .word 5220545, -6906553, 13030448, -10080436
    .word 334155661, -442073343, 834050460, -645226648
    .word -9672720, -16135213, -3054333, -7564669
    .word -619129639, -1032779673, -195501171, -484197908
    .word 10640467, 14309363, -10469343, 9365390
    .word 681073006, 915911010, -670119734, 599458118
    .word 878186, 6981461, 1767830, -13622516
    .word 56210764, 446868040, 113154929, -871947437
    .word -8597020, 10101305, 402249, 6648767
    .word -550276436, 646562427, 25747078, 425573025
    .word -10946023, 8812379, 9017350, -10837404
    .word -700630977, 564061094, 577180839, -693678513
    .word 16014267, 8626729, 9420287, 5532665
    .word 1025038184, 552178044, 602971955, 354133779
    .word -15653027, 16135439, -5079441, 7717100
    .word -1001916002, 1032794139, -325123902, 493954682
    .word -15460491, 1565140, -8464426, -6067139
    .word -989592194, 100181186, -541789384, -388344290
    .word 4851793, -8336201, 11342504, 4557829
    .word 310552652, -533581983, 726008858, 291736660
    .word -6337426, -16403464, -4328713, 3159742
    .word -405644769, -1049949832, -277071446, 202248170
    .word 5915876, 4440030, 6327120, 6878570
    .word 378662276, 284196603, 404985105, 440282212
    .word -10244525, -15613857, -12987541, -11319936
    .word -655729626, -999408816, -831304077, -724564330
    .word 1801020, 1161051, -6729616, -5631750
    .word 115279349, 74316334, -430747993, -360475993
    .word 7091097, 13116059, -10410028, 1718428
    .word 453885600, 839530233, -666323110, 109992816
    .word -10090928, 13886722, -1282737, -14805197
    .word -645898218, 888858685, -82105188, -947648259
    .word -12620891, 14396333, -5070237, -8222458
    .word -807835613, 921477770, -324534774, -526301542
    .word 11790682, -15257697, 5033678, 11842438
    .word 754695751, -976611794, 322194713, 758008540
    .word 3425390, 8873693, -185053, 12071188
    .word 219251718, 567985669, -11844838, 772650327
    .word -3692440, -3195191, -13962831, 13081914
    .word -236345004, -204517183, -893730255, 837344686
    .word 5695786, -12178729, -10281268, 3945523
    .word 364574797, -779533791, -658081465, 252544293
    .word -8277873, -4504135, 5003878, 3136510
    .word -529848535, -288299824, 320287280, 200761141
    .word -3720230, -1522568, 12126303, -12108226
    .word -238123781, -97456246, 776178117, -775021048
    .word 6665666, 14321065, 10784099, -1935714
    .word 426654693, 916660030, 690266576, -123900817
    .word 3322449, 40060, 305253, -8609270
    .word 212662689, 2564153, 19538576, -551060532
    .word 158302, -584335, -1006250, 8337147
    .word 10132565, -37402005, -64407860, 533642534
    .word 2578535, -5612576, 10108160, -8768848
    .word 165046382, -359248707, 647001200, -561274770
    .word 10669588, 11141910, -4201670, 3803683
    .word 682936978, 713169276, -268939702, 243465425
    .word 5084772, 4987392, -12186426, 9126701
    .word 325465128, 319232047, -780026459, 584180158
    .word -10089674, 6688788, 11211185, -8111032
    .word -645817952, 428134682, 717603417, -519169408
    .word 5393742, 1554571, 841727, -16335200
    .word 345241621, 99504688, 53877103, -1045580403
    .word 8131308, -8785769, 7926893, 11008728
    .word 520467230, -562357846, 507383073, 704644587
    .word 16140428, -6880743, -11674237, 11999255
    .word 1033113474, -440421301, -747242362, 768046053
    .word -16736232, -975055, 12381297, 10834331
    .word -1071249584, -62411137, 792499725, 693481817
    .word 7076354, -14172876, 3914561, -13712356
    .word 452941933, -907174776, 250562483, -877697899
    .word -2101717, 16353456, -6901341, -3596024
    .word -134526306, 1046748930, -441739734, -230173627
    .word 13597375, 15911532, -10886837, 15393836
    .word 870338217, 1018462342, -696842611, 985325754
    .word -14217381, -306385, 5408086, 2521473
    .word -910023444, -19611033, 346159750, 161393969
    .word 13657091, 2074701, 11445343, -3677892
    .word 874160507, 132797071, 732591358, -235413818
    .word -4711250, 16570280, -16161823, 14640323
    .word -301556802, 1060627360, -1034482921, 937095036
    .word 9031846, -14705722, 10519083, -486262
    .word 578108697, -941281082, 673303482, -31124566
    .word 13663747, -561739, -15613995, 12042532
    .word 874586543, -35955684, -999417649, 770816119
    .word 5959590, 12639991, 1561248, 13796001
    .word 381460314, 809058162, 99932068, 883051832
    .word -14711719, -16516796, 961675, -4694481
    .word -941664937, -1057203966, 61554712, -300483455
    .word -9283470, -16340879, -3766220, -9094845
    .word -594214598, -1045943904, -241067500, -582141125
    .word 2271277, 16492003, 14876684, -9800947
    .word 145379470, 1055617020, 952223986, -627337169
    .word -856825, 16674081, 1505636, -13772877
    .word -54843493, 1067271434, 96372465, -881571715
    .word -606391, -10992624, -10594080, -11673957
    .word -38813761, -703613805, -678103876, -747224440
    .word 13660053, 273915, 4369397, -3935137
    .word 874350098, 17532700, 279675540, -251879508
    .word 9298305, -4762, -12399493, 7773666
    .word 595164154, -304805, -793664411, 497575348
    .word 4468561, 10873693, 12175781, 10965071
    .word 286022810, 696001292, 779345096, 701850198
    .word -2269872, 3011566, 13237817, 14044415
    .word -145289539, 192763749, 847323696, 898952269
    .word 11836922, -2597461, 6428975, -9230848
    .word 757655473, -166257794, 411504620, -590846379
    .word -6356706, 1372494, 14210459, 7737547
    .word -406878840, 87850337, 909580382, 495263450
    .word -7264389, 5600363, -9156318, 10899701
    .word -464977642, 358466979, -586075877, 697666008
    .word 608390, 1930736, -11856913, 2377294
    .word 38941712, 123582186, -758935053, 152165386
    .word -11074316, 2892037, -6154425, -6045123
    .word -708842732, 185112959, -393931276, -386935094
    .word -1540678, 4777413, -16306488, 8383165
    .word -98615427, 305791751, -1043742611, 536588045
    .word -5809356, -6994487, -12759640, 3055391
    .word -371844164, -447701806, -816716633, 195568891
    .word 2356934, -15382465, -1032843, 657706
    .word 150862187, -984597921, -66110020, 42098322
    .word 15718276, -1384799, -643535, 11188935
    .word 1006092448, -88637953, -41191267, 716179243
    .word -2009969, 8419896, -148042, -1699241
    .word -128653717, 538939116, -9475844, -108764698
    .word -11551106, -1891845, -8063703, -10873187
    .word -739361016, -121092858, -516139982, -695968904
    .word -14668060, -15992331, 12742626, 8344019
    .word -938870420, -1023634109, 815627604, 534082396
    .word -16123009, -6123748, 666605, -9849016
    .word -1031998522, -391967708, 42667927, -630413960
    .word 13996293, -4291820, 11987540, 240071
    .word 895872085, -274710006, 767296201, 15366419
    .word 926175, 5168789, 139441, -7923035
    .word 59282435, 330842872, 8925313, -507136131
    .word 5288089, -10324785, -497139, 7996346
    .word 338479004, -660866893, -31820779, 511828608
    .word -14885791, 11521062, -15402979, -8633973
    .word -952806905, 737437965, -985910977, -552641717
    .word 375524, -15459744, -5026936, -9658801
    .word 24036469, -989544381, -321763172, -618238714
    .word 10736463, -5312116, -13875348, 9973903
    .word 687217500, -340016920, -888130660, 638407704
    .word 6208165, 8147178, 5270033, -12378526
    .word 397371055, 521483034, 337323279, -792322359
    .word -10561100, -15785807, -11994651, -9424108
    .word -675992899, -1010414960, -767751361, -603216529
    .word 9412810, -8616958, -1824226, 315351
    .word 602493369, -551552624, -116764714, 20184927
    .word 12766306, -3291877, -9672720, -3054333
    .word 817143309, -210705843, -619129639, -195501171
    .word -10529006, 13799797, -4302665, 4503928
    .word -673938632, 883294806, -275404170, 288286575
    .word -8031498, 16589704, -5926938, 10817674
    .word -514078610, 1061870647, -379370331, 692415639
    .word -8597020, 402249, -15653027, -5079441
    .word -550276436, 25747078, -1001916002, -325123902
    .word -16258972, -1643145, -7457892, -1245011
    .word -1040701216, -105174116, -477363346, -79690429
    .word 5022566, 6903620, 1081727, 6766130
    .word 321483458, 441885608, 69238978, 433085174
    .word -6337426, -4328713, 1801020, -6729616
    .word -405644769, -277071446, 115279349, -430747993
    .word -13038700, 6305747, -2287262, -13326611
    .word -834578652, 403617066, -146402635, -853007205
    .word -5987573, 16465220, -4550587, 2864364
    .word -383251444, 1053902699, -291273115, 183341671
    .word -12620891, -5070237, -3692440, -13962831
    .word -807835613, -324534774, -236345004, -893730255
    .word -15117992, 14772773, 8853225, 4292045
    .word -967669583, 945572870, 566675557, 274724408
    .word -15724094, 8879661, -5358891, 11642861
    .word -1006464845, 568367668, -343010885, 745234053
    .word -3720230, 12126303, 158302, -1006250
    .word -238123781, 776178117, 10132565, -64407860
    .word -14500877, -4858501, -13597170, -14976155
    .word -928169402, -310982016, -870325095, -958590907
    .word -3314896, 3654765, 12953950, -9221164
    .word -212179238, 233933509, 829153990, -590226528
    .word 5084772, -12186426, 8131308, 7926893
    .word 325465128, -780026459, 520467230, 507383073
    .word -10203649, 1343807, -10951649, -9146387
    .word -653113242, 86014145, -700991085, -585440215
    .word 12226311, 10837582, -3646310, 14986736
    .word 782579410, 693689906, -233392323, 959268174
    .word 7076354, 3914561, -14217381, 5408086
    .word 452941933, 250562483, -910023444, 346159750
    .word 5314697, -4788821, -68182, -638465
    .word 340182124, -306521952, -4364181, -40866747
    .word 3492970, -10091655, 3532168, 4610392
    .word 223577365, -645944751, 226086344, 295101102
    .word 9031846, 10519083, -14711719, 961675
    .word 578108697, 673303482, -941664937, 61554712
    .word 2408670, 9534915, 10901830, -3937299
    .word 154173695, 610309042, 697802280, -252017892
    .word 3248671, 11673586, -8779977, 477058
    .word 207940321, 747200693, -561987113, 30535439
    .word -856825, 1505636, 9298305, -12399493
    .word -54843493, 96372465, 595164154, -793664411
    .word 14378272, -11213588, 14779195, -2268444
    .word 920321725, -717757227, 945983928, -145198136
    .word -2899060, 13871810, -14169948, 14328599
    .word -185562486, 887904200, -906987361, 917142265
    .word 11836922, 6428975, 608390, -11856913
    .word 757655473, 411504620, 38941712, -758935053
    .word -9784636, 15091682, 7563931, -8190472
    .word -626293137, 965985537, 484150670, -524254188
    .word -9065347, -11152831, 1177983, -5083042
    .word -580253022, -713868305, 75400114, -325354394
    .word -5809356, -12759640, -2009969, -148042
    .word -371844164, -816716633, -128653717, -9475844
    .word 5433838, -13687292, 9477265, 2347147
    .word 347808079, -876093607, 606618992, 150235743
    .word -2821829, -12774431, -6170176, -11837653
    .word -180619099, -817663372, -394939463, -757702262
    .word -16123009, 666605, 5288089, -497139
    .word -1031998522, 42667927, 338479004, -31820779
    .word -3926055, -10255764, -15506034, -10027798
    .word -251298189, -656449009, -992507302, -641857405
    .word 5153810, -6179751, -14611558, 7454443
    .word 329884099, -395552337, -935253851, 477142583
    .word 10736463, -13875348, 9412810, -1824226
    .word 687217500, -888130660, 602493369, -116764714
    .word 15531894, 14278359, 3097612, -6737550
    .word 994162544, 913926512, 198271365, -431255831
    .word 3346823, -13782274, -14430223, 1822116
    .word 214222816, -882173197, -923646994, 116629658
    .word -8031498, -5926938, 5022566, 1081727
    .word -514078610, -379370331, 321483458, 69238978
    .word -12537949, 15281268, -16228734, 13091128
    .word -802526677, 978120522, -1038765748, 837934454
    .word 16242739, 76435, -7202156, -7976202
    .word 1039662177, 4892437, -460994244, -510539234
    .word -5987573, -4550587, -15724094, -5358891
    .word -383251444, -291273115, -1006464845, -343010885
    .word -1611540, -1542988, -4126087, -4503768
    .word -103151149, -98763285, -264101799, -288276333
    .word -9490865, 10882257, 5441819, -15895271
    .word -607489498, 696549455, 348318925, -1017421511
    .word -3314896, 12953950, 12226311, -3646310
    .word -212179238, 829153990, 782579410, -233392323
    .word 3077907, -7453014, 5792002, 8659531
    .word 197010091, -477051116, 370733372, 554277628
    .word -10822100, 5223210, 5253348, 7256826
    .word -692698937, 334326241, 336255309, 464493551
    .word 3492970, 3532168, 3248671, -8779977
    .word 223577365, 226086344, 207940321, -561987113
    .word 1648639, 5685726, -13754487, -14807253
    .word 105525774, 363930878, -880394612, -947779860
    .word 6206901, -1437479, 2841059, -5043460
    .word 397290149, -92009885, 181849969, -322820837
    .word -2899060, -14169948, -9065347, 1177983
    .word -185562486, -906987361, -580253022, 75400114
    .word -3337194, -6764495, 4446465, -16104720
    .word -213606485, -432980521, 284608494, -1030827883
    .word 13795999, -8048440, -3105118, -6071453
    .word 883051704, -515163031, -198751808, -388620419
    .word -2821829, -6170176, 5153810, -14611558
    .word -180619099, -394939463, 329884099, -935253851
    .word 2205546, -2585496, -5259321, -11107112
    .word 141172173, -165491941, -336637627, -710941932
    .word 6881540, 8350499, -12876734, -10947112
    .word 440472315, 534497166, -824211563, -700700682
    .word 3346823, -14430223, 16242739, -7202156
    .word 214222816, -923646994, 1039662177, -460994244
    .word -4445871, -5570335, 13931090, -16180497
    .word -284570473, -356544953, 891698583, -1035678203
    .word -228430, -9588008, -7992397, -16284974
    .word -14621304, -613707409, -511575841, -1042365547
    .word -9490865, 5441819, -10822100, 5253348
    .word -607489498, 348318925, -692698937, 336255309
    .word 16010558, 11178811, -15200805, -8272324
    .word 1024800779, 715531228, -972970262, -529493356
    .word -486199, -8368835, 13661618, 6596419
    .word -31120534, -535670814, 874450270, 422222344
    .word 6206901, 2841059, 13795999, -3105118
    .word 397290149, 181849969, 883051704, -198751808
    .word -7661948, 8894984, -2216236, 452159
    .word -490424524, 569348460, -141856416, 28941708
    .word -10162598, -1357559, 11540312, -2504217
    .word -650485658, -86894381, 738670116, -160289450
    .word 6881540, -12876734, -228430, -7992397
    .word 440472315, -824211563, -14621304, -511575841
    .word 2799690, 789416, -4456860, 9589307
    .word 179202030, 50528791, -285273855, 613790555
    .word -13107968, 4967230, -5658466, -5065844
    .word -839012345, 317941522, -362186025, -324253588
    .word -486199, 13661618, -10162598, 11540312
    .word -31120534, 874450270, -650485658, 738670116
    .word -16193980, 12262172, 1639527, -6922789
    .word -1036541220, 784874795, 104942535, -443112574
    .word -4216711, 13076634, -4899466, -3302354
    .word -269902443, 837006725, -313604096, -211376452
    .word -13107968, -5658466, -4216711, -4899466
    .word -839012345, -362186025, -269902443, -313604096
.Lwntt_i2_512:
    .word 1, 64
    .word 4216711, 269902443
    .word 13107968, 839012345
    .word 10162598, 650485658
    .word 486199, 31120534
    .word 228430, 14621304
    .word -6881540, -440472315
    .word -13795999, -883051704
    .word -6206901, -397290149
    .word 10822100, 692698937
    .word 9490865, 607489498
    .word -16242739, -1039662177
    .word -3346823, -214222816
    .word -5153810, -329884099
    .word 2821829, 180619099
    .word 9065347, 580253022
    .word 2899060, 185562486
    .word -3248671, -207940321
    .word -3492970, -223577365
    .word -12226311, -782579410
    .word 3314896, 212179238
    .word 15724094, 1006464845
    .word 5987573, 383251444
    .word -5022566, -321483458
    .word 8031498, 514078610
    .word -9412810, -602493369
    .word -10736463, -687217500
    .word -5288089, -338479004
    .word 16123009, 1031998522
    .word 2009969, 128653717
    .word 5809356, 371844164
    .word -608390, -38941712
    .word -11836922, -757655473
    .word -9298305, -595164154
    .word 856825, 54843493
    .word 14711719, 941664937
    .word -9031846, -578108697
    .word 14217381, 910023444
    .word -7076354, -452941933
    .word -8131308, -520467230
    .word -5084772, -325465128
    .word -158302, -10132565
    .word 3720230, 238123781
    .word 3692440, 236345004
    .word 12620891, 807835613
    .word -1801020, -115279349
    .word 6337426, 405644769
    .word 15653027, 1001916002
    .word 8597020, 550276436
    .word 9672720, 619129639
    .word -12766306, -817143309
    .word -5270033, -337323279
    .word -6208165, -397371055
    .word 15402979, 985910977
    .word 14885791, 952806905
    .word -11987540, -767296201
    .word -13996293, -895872085
    .word 8063703, 516139982
    .word 11551106, 739361016
    .word 1032843, 66110020
    .word -2356934, -150862187
    .word 6154425, 393931276
    .word 11074316, 708842732
    .word -14210459, -909580382
    .word 6356706, 406878840
    .word -12175781, -779345096
    .word -4468561, -286022810
    .word 10594080, 678103876
    .word 606391, 38813761
    .word 3766220, 241067500
    .word 9283470, 594214598
    .word 15613995, 999417649
    .word -13663747, -874586543
    .word -11445343, -732591358
    .word -13657091, -874160507
    .word 6901341, 441739734
    .word 2101717, 134526306
    .word 11674237, 747242362
    .word -16140428, -1033113474
    .word -11211185, -717603417
    .word 10089674, 645817952
    .word -10108160, -647001200
    .word -2578535, -165046382
    .word -10784099, -690266576
    .word -6665666, -426654693
    .word 10281268, 658081465
    .word -5695786, -364574797
    .word -5033678, -322194713
    .word -11790682, -754695751
    .word 10410028, 666323110
    .word -7091097, -453885600
    .word -6327120, -404985105
    .word -5915876, -378662276
    .word 8464426, 541789384
    .word 15460491, 989592194
    .word -9017350, -577180839
    .word 10946023, 700630977
    .word 10469343, 670119734
    .word -10640467, -681073006
    .word -2714838, -173770839
    .word -10320385, -660585258
    .word -5931709, -379675712
    .word 10449793, 668868381
    .word -14162508, -906511143
    .word -6015232, -385021836
    .word -4015571, -257027912
    .word -16376788, -1048242360
    .word 6838114, 437692712
    .word 16643459, 1065311387
    .word -5393925, -345253335
    .word -10669950, -682960149
    .word 13543671, 866900741
    .word -6209026, -397426166
    .word 8251204, 528141511
    .word 1838575, 117683162
    .word -5346461, -342215268
    .word 3540749, 226635595
    .word 12687495, 812098789
    .word -1852603, -118581064
    .word 2568684, 164415841
    .word 7281244, 466056494
    .word 15320011, 980600377
    .word -7828558, -501088865
    .word 13847628, 886356363
    .word 2642327, 169129569
    .word -3389855, -216977200
    .word 15111271, 967239386
    .word -10991503, -703542053
    .word -12759331, -816696854
    .word 16193980, 1036541220
    .word -2799690, -179202030
    .word 7661948, 490424524
    .word -16010558, -1024800779
    .word 4445871, 284570473
    .word -2205546, -141172173
    .word 3337194, 213606485
    .word -1648639, -105525774
    .word -3077907, -197010091
    .word 1611540, 103151149
    .word 12537949, 802526677
    .word -15531894, -994162544
    .word 3926055, 251298189
    .word -5433838, -347808079
    .word 9784636, 626293137
    .word -14378272, -920321725
    .word -2408670, -154173695
    .word -5314697, -340182124
    .word 10203649, 653113242
    .word 14500877, 928169402
    .word 15117992, 967669583
    .word 13038700, 834578652
    .word 16258972, 1040701216
    .word 10529006, 673938632
    .word 10561100, 675992899
    .word -375524, -24036469
    .word -926175, -59282435
    .word 14668060, 938870420
    .word -15718276, -1006092448
    .word 1540678, 98615427
    .word 7264389, 464977642
    .word 2269872, 145289539
    .word -13660053, -874350098
    .word -2271277, -145379470
    .word -5959590, -381460314
    .word 4711250, 301556802
    .word -13597375, -870338217
    .word 16736232, 1071249584
    .word -5393742, -345241621
    .word -10669588, -682936978
    .word -3322449, -212662689
    .word 8277873, 529848535
    .word -3425390, -219251718
    .word 10090928, 645898218
    .word 10244525, 655729626
    .word -4851793, -310552652
    .word -16014267, -1025038184
    .word -878186, -56210764
    .word -5220545, -334155661
    .word -12710337, -813560855
    .word 6757468, 432530738
    .word -11566352, -740336879
    .word -6563057, -420086916
    .word -15916022, -1018749737
    .word -9667267, -618780604
    .word -9039793, -578617367
    .word -12748610, -816010626
    .word -2301665, -147324540
    .word -14636455, -936847453
    .word -10619470, -679729034
    .word -3773314, -241521571
    .word 4269300, 273268550
    .word -2004823, -128324333
    .word -13682589, -875792578
    .word -15515989, -993144500
    .word 3590847, 229842258
    .word -4996916, -319841658
    .word 382160, 24461225
    .word 2039313, 130531962
    .word 7334084, 469438667
    .word -15009103, -960699836
    .word 4043534, 258817762
    .word -1168074, -74765860
    .word -6160655, -394330044
    .word -11269975, -721366436
    .word 13090077, 837867182
    .word -9856327, -630881921
    .word 2686341, 171946808
    .word -9536185, -610390332
    .word -15930566, -1019680666
    .word -7496015, -479803515
    .word 15238786, 975401342
    .word 5210900, 333538305
    .word 5541186, 354679189
    .word -15439012, -988217371
    .word -6156981, -394094880
    .word 14220882, 910247535
    .word -6519423, -417293999
    .word -13996356, -895876117
    .word 10813606, 692155255
    .word -9042790, -578809198
    .word -1754428, -112297097
    .word 562866, 36027821
    .word -8236665, -527210901
    .word 8456955, 541311182
    .word 16179053, 1035585775
    .word -5212575, -333645518
    .word 10588996, 677778460
    .word 1513010, 96844459
    .word -6173810, -395172067
    .word 10154218, 649949272
    .word -7047120, -451070729
    .word -740072, -47370389
    .word 14852863, 950699256
    .word 4997495, 319878718
    .word -8081092, -517253014
    .word 5097997, 326311631
    .word 5501183, 352118685
    .word -5434709, -347863829
    .word -5983912, -383017112
    .word 9246517, 591849318
    .word 3257440, 208501606
    .word 7360355, 471120216
    .word 12543141, 802859005
    .word 2811894, 179983181
    .word -13137862, -840925795
    .word -15905123, -1018052116
    .word -15695768, -1004651760
    .word -2631507, -168437004
    .word -255445, -16350475
    .word -4172010, -267041230
    .word -7702823, -493040843
    .word 6029602, 385941629
    .word 6244019, 399665991
    .word -7265307, -465036401
    .word -14921815, -955112722
    .word -8433925, -539837082
.Lwntt_i2_256:
    .word 1, 64
    .word 13107968, 839012345
    .word 486199, 31120534
    .word -6881540, -440472315
    .word -6206901, -397290149
    .word 9490865, 607489498
    .word -3346823, -214222816
    .word 2821829, 180619099
    .word 2899060, 185562486
    .word -3492970, -223577365
    .word 3314896, 212179238
    .word 5987573, 383251444
    .word 8031498, 514078610
    .word -10736463, -687217500
    .word 16123009, 1031998522
    .word 5809356, 371844164
    .word -11836922, -757655473
    .word 856825, 54843493
    .word -9031846, -578108697
    .word -7076354, -452941933
    .word -5084772, -325465128
    .word 3720230, 238123781
    .word 12620891, 807835613
    .word 6337426, 405644769
    .word 8597020, 550276436
    .word -12766306, -817143309
    .word -6208165, -397371055
    .word 14885791, 952806905
    .word -13996293, -895872085
    .word 11551106, 739361016
    .word -2356934, -150862187
    .word 11074316, 708842732
    .word 6356706, 406878840
    .word -4468561, -286022810
    .word 606391, 38813761
    .word 9283470, 594214598
    .word -13663747, -874586543
    .word -13657091, -874160507
    .word 2101717, 134526306
    .word -16140428, -1033113474
    .word 10089674, 645817952
    .word -2578535, -165046382
    .word -6665666, -426654693
    .word -5695786, -364574797
    .word -11790682, -754695751
    .word -7091097, -453885600
    .word -5915876, -378662276
    .word 15460491, 989592194
    .word 10946023, 700630977
    .word -10640467, -681073006
    .word -10320385, -660585258
    .word 10449793, 668868381
    .word -6015232, -385021836
    .word -16376788, -1048242360
    .word 16643459, 1065311387
    .word -10669950, -682960149
    .word -6209026, -397426166
    .word 1838575, 117683162
    .word 3540749, 226635595
    .word -1852603, -118581064
    .word 7281244, 466056494
    .word -7828558, -501088865
    .word 2642327, 169129569
    .word 15111271, 967239386
    .word -12759331, -816696854
    .word -2799690, -179202030
    .word -16010558, -1024800779
    .word -2205546, -141172173
    .word -1648639, -105525774
    .word 1611540, 103151149
    .word -15531894, -994162544
    .word -5433838, -347808079
    .word -14378272, -920321725
    .word -5314697, -340182124
    .word 14500877, 928169402
    .word 13038700, 834578652
    .word 10529006, 673938632
    .word -375524, -24036469
    .word 14668060, 938870420
    .word 1540678, 98615427
    .word 2269872, 145289539
    .word -2271277, -145379470
    .word 4711250, 301556802
    .word 16736232, 1071249584
    .word -10669588, -682936978
    .word 8277873, 529848535
    .word 10090928, 645898218
    .word -4851793, -310552652
    .word -878186, -56210764
    .word -12710337, -813560855
    .word -11566352, -740336879
    .word -15916022, -1018749737
    .word -9039793, -578617367
    .word -2301665, -147324540
    .word -10619470, -679729034
    .word 4269300, 273268550
    .word -13682589, -875792578
    .word 3590847, 229842258
    .word 382160, 24461225
    .word 7334084, 469438667
    .word 4043534, 258817762
    .word -6160655, -394330044
    .word 13090077, 837867182
    .word 2686341, 171946808
    .word -15930566, -1019680666
    .word 15238786, 975401342
    .word 5541186, 354679189
    .word -6156981, -394094880
    .word -6519423, -417293999
    .word 10813606, 692155255
    .word -1754428, -112297097
    .word -8236665, -527210901
    .word 16179053, 1035585775
    .word 10588996, 677778460
    .word -6173810, -395172067
    .word -7047120, -451070729
    .word 14852863, 950699256
    .word -8081092, -517253014
    .word 5501183, 352118685
    .word -5983912, -383017112
    .word 3257440, 208501606
    .word 12543141, 802859005
    .word -13137862, -840925795
    .word -15695768, -1004651760
    .word -255445, -16350475
    .word -7702823, -493040843
    .word 6244019, 399665991
    .word -14921815, -955112722
.Lwntt_i2_128:
    .word 1, 64
    .word 486199, 31120534
    .word -6206901, -397290149
    .word -3346823, -214222816
    .word 2899060, 185562486
    .word 3314896, 212179238
    .word 8031498, 514078610
    .word 16123009, 1031998522
    .word -11836922, -757655473
    .word -9031846, -578108697
    .word -5084772, -325465128
    .word 12620891, 807835613
    .word 8597020, 550276436
    .word -6208165, -397371055
    .word -13996293, -895872085
    .word -2356934, -150862187
    .word 6356706, 406878840
    .word 606391, 38813761
    .word -13663747, -874586543
    .word 2101717, 134526306
    .word 10089674, 645817952
    .word -6665666, -426654693
    .word -11790682, -754695751
    .word -5915876, -378662276
    .word 10946023, 700630977
    .word -10320385, -660585258
    .word -6015232, -385021836
    .word 16643459, 1065311387
    .word -6209026, -397426166
    .word 3540749, 226635595
    .word 7281244, 466056494
    .word 2642327, 169129569
    .word -12759331, -816696854
    .word -16010558, -1024800779
    .word -1648639, -105525774
    .word -15531894, -994162544
    .word -14378272, -920321725
    .word 14500877, 928169402
    .word 10529006, 673938632
    .word 14668060, 938870420
    .word 2269872, 145289539
    .word 4711250, 301556802
    .word -10669588, -682936978
    .word 10090928, 645898218
    .word -878186, -56210764
    .word -11566352, -740336879
    .word -9039793, -578617367
    .word -10619470, -679729034
    .word -13682589, -875792578
    .word 382160, 24461225
    .word 4043534, 258817762
    .word 13090077, 837867182
    .word -15930566, -1019680666
    .word 5541186, 354679189
    .word -6519423, -417293999
    .word -1754428, -112297097
    .word 16179053, 1035585775
    .word -6173810, -395172067
    .word 14852863, 950699256
    .word 5501183, 352118685
    .word 3257440, 208501606
    .word -13137862, -840925795
    .word -255445, -16350475
    .word 6244019, 399665991
.Lwntt_i2_64:
    .word 1, 64
    .word -6206901, -397290149
    .word 2899060, 185562486
    .word 8031498, 514078610
    .word -11836922, -757655473
    .word -5084772, -325465128
    .word 8597020, 550276436
    .word -13996293, -895872085
    .word 6356706, 406878840
    .word -13663747, -874586543
    .word 10089674, 645817952
    .word -11790682, -754695751
    .word 10946023, 700630977
    .word -6015232, -385021836
    .word -6209026, -397426166
    .word 7281244, 466056494
    .word -12759331, -816696854
    .word -1648639, -105525774
    .word -14378272, -920321725
    .word 10529006, 673938632
    .word 2269872, 145289539
    .word -10669588, -682936978
    .word -878186, -56210764
    .word -9039793, -578617367
    .word -13682589, -875792578
    .word 4043534, 258817762
    .word -15930566, -1019680666
    .word -6519423, -417293999
    .word 16179053, 1035585775
    .word 14852863, 950699256
    .word 3257440, 208501606
    .word -255445, -16350475
.Lwntt_i2_32:
    .word 1, 64
    .word 2899060, 185562486
    .word -11836922, -757655473
    .word 8597020, 550276436
    .word 6356706, 406878840
    .word 10089674, 645817952
    .word 10946023, 700630977
    .word -6209026, -397426166
    .word -12759331, -816696854
    .word -14378272, -920321725
    .word 2269872, 145289539
    .word -878186, -56210764
    .word -13682589, -875792578
    .word -15930566, -1019680666
    .word 16179053, 1035585775
    .word 3257440, 208501606
.Lwntt_i2_16:
    .word 1, 64
    .word -11836922, -757655473
    .word 6356706, 406878840
    .word 10946023, 700630977
    .word -12759331, -816696854
    .word 2269872, 145289539
    .word -13682589, -875792578
    .word 16179053, 1035585775
.Lwntt_i2_pair2048:
    .word 3914206, -12246751, 12383448, -10283045
    .word 250539760, -783887730, 792637406, -658195206
    .word 12648307, -9390549, -5059876, 8742387
    .word 809590451, -601068491, -323871589, 559581060
    .word 1, 4899466, 4216711, 5658466
    .word 64, 313604096, 269902443, 362186025
    .word -12790684, 4557809, 12396098, -5674510
    .word -818703691, 291735380, 793447105, -363212967
    .word -10913546, -16375818, 74281, 15643667
    .word -698552196, -1048180272, 4754564, 1001316889
    .word 13107968, -11540312, 10162598, -13661618
    .word 839012345, -738670116, 650485658, -874450270
    .word -2018223, -11700881, 8754418, -3891580
    .word -129182037, -748947786, 560351138, -249091519
    .word 16728507, 3906670, -4436441, -4621628
    .word 1070755124, 250057397, -283966879, -295820294
    .word 486199, 7992397, 228430, 12876734
    .word 31120534, 511575841, 14621304, 824211563
    .word 14707856, -7379180, -14766173, 2935342
    .word 941417675, -472325163, -945150419, 187884818
    .word -2108990, 15794696, 8640931, 12674649
    .word -134991834, 1010983925, 553087083, 811276545
    .word -6881540, 3105118, -13795999, -2841059
    .word -440472315, 198751808, -883051704, -181849969
    .word 7277343, -12030374, 10757480, -2076889
    .word 465806799, -770037912, 688562753, -132937120
    .word -14805322, -11472943, 5359538, 14072146
    .word -947656260, -734357973, 343052298, 900727269
    .word -6206901, -5253348, 10822100, -5441819
    .word -397290149, -336255309, 692698937, -348318925
    .word 5595530, 2419141, -12087178, 3775031
    .word 358157630, 154843921, -773673812, 241631473
    .word -1603419, -8761638, 15185307, 6753159
    .word -102631341, -560813274, 971978269, 432254929
    .word 9490865, 7202156, -16242739, 14430223
    .word 607489498, 460994244, -1039662177, 923646994
    .word -11298138, 6252086, -7776660, -11049305
    .word -723169088, 400182342, -497766988, -707241832
    .word 10028342, 268412, -8461692, 2908603
    .word 641892225, 17180465, -541614387, 186173313
    .word -3346823, 14611558, -5153810, 6170176
    .word -214222816, 935253851, -329884099, 394939463
    .word -7499173, -11099388, 3866855, -3890248
    .word -480005652, -710447535, 247508926, -249006261
    .word 10120721, -4785763, 5261792, 9970339
    .word 647805202, -306326216, 336795791, 638179580
    .word 2821829, -1177983, 9065347, 14169948
    .word 180619099, -75400114, 580253022, 906987361
    .word -15201100, 9944154, 13332579, 16688115
    .word -972989144, 636503535, 853389204, 1068169720
    .word -7296717, 12716637, 14441946, 10189318
    .word -467046887, 813964105, 924397358, 652195946
    .word 2899060, 8779977, -3248671, -3532168
    .word 185562486, 561987113, -207940321, -226086344
    .word 11363814, 9770850, 3823509, 11561247
    .word 727372865, 625410725, 244734444, 740010119
    .word -5083849, -13345072, -6082127, 8972473
    .word -325406049, -854188854, -389303639, 574308361
    .word -3492970, 3646310, -12226311, -12953950
    .word -223577365, 233392323, -782579410, -829153990
    .word -13821126, -3222097, -15536788, -13980581
    .word -884660028, -206239378, -994475798, -894866394
    .word 26859, -9164942, 10335580, 13165447
    .word 1719186, -586627880, 661557857, 842691450
    .word 3314896, 5358891, 15724094, 4550587
    .word 212179238, 343010885, 1006464845, 291273115
    .word -7539952, -6740436, 799676, -888640
    .word -482615827, -431440557, 51185511, -56879902
    .word -9296963, -16662876, -2288316, 14859679
    .word -595078256, -1066554227, -146470099, 951135533
    .word 5987573, -1081727, -5022566, 5926938
    .word 383251444, -69238978, -321483458, 379370331
    .word 10568493, -683413, -7584886, -1574521
    .word 676466108, -43743771, -485491954, -100781643
    .word -10323966, -7661282, 10323535, -6539138
    .word -660814470, -490381894, 660786883, -418555913
    .word 8031498, 1824226, -9412810, 13875348
    .word 514078610, 116764714, -602493369, 888130660
    .word 5505826, -16018702, -4370542, 9718836
    .word 352415873, -1025322059, -279748829, 622081423
    .word -8322150, 6111776, 2637907, -8718635
    .word -532682609, 391201406, 168846654, -558060746
    .word -10736463, 497139, -5288089, -666605
    .word -687217500, 31820779, -338479004, -42667927
    .word 12907993, -14453762, -11762251, -12675082
    .word 826212383, -925153674, -752875945, -811304260
    .word 7737848, 2373197, 12734897, -8079940
    .word 495282717, 151903146, 815132887, -517179277
    .word 16123009, 148042, 2009969, 12759640
    .word 1031998522, 9475844, 128653717, 816716633
    .word -5999806, 3675396, -13183969, 5360526
    .word -384034452, 235254055, -843877003, 343115538
    .word -4310301, -6672260, -14225627, -2049796
    .word -275892934, -427076761, -910551252, -131202956
    .word 5809356, 11856913, -608390, -6428975
    .word 371844164, 758935053, -38941712, -411504620
    .word -11135128, 7820461, -11596285, -12496350
    .word -712735175, 500570594, -742252825, -799864016
    .word -2476327, -15032030, -5773420, 8228669
    .word -158504272, -962167343, -369543979, 526699095
    .word -11836922, 12399493, -9298305, -1505636
    .word -757655473, 793664411, -595164154, -96372465
    .word 12806818, -2313529, -9005626, -8219390
    .word 819736393, -148083928, -576430412, -526105166
    .word 16735024, -13968666, -14537343, -7189426
    .word 1071172262, -894103741, -930503511, -460179425
    .word 856825, -961675, 14711719, -10519083
    .word 54843493, -61554712, 941664937, -673303482
    .word -5649939, 15407045, -5530951, 14357853
    .word -361640231, 986171233, -354024069, 919014749
    .word 470594, 16368436, 13043490, -16238393
    .word 30121692, 1047707767, 834885250, -1039383999
    .word -9031846, -5408086, 14217381, -3914561
    .word -578108697, -346159750, 910023444, -250562483
    .word 1473745, 15810510, -5807622, -8448497
    .word 94331192, 1011996145, -371733175, -540769804
    .word -9335868, 3045464, -16548549, 3995181
    .word -597568480, 194933486, -1059236406, 255722793
    .word -7076354, -7926893, -8131308, 12186426
    .word -452941933, -507383073, -520467230, 780026459
    .word -4418130, 7075192, -1588202, -15245646
    .word -282794832, 452867556, -101657334, -975840436
    .word -317491, 13907773, -8535138, -6397108
    .word -20321904, 890206113, -546315505, -409464883
    .word -5084772, 1006250, -158302, -12126303
    .word -325465128, 64407860, -10132565, -776178117
    .word -12039722, 6662328, -6075052, -11457866
    .word -770636257, 426441035, -388850784, -733392928
    .word -8694790, 9728039, 7866533, -16321092
    .word -556534480, 622670487, 503519562, -1044677381
    .word 3720230, 13962831, 3692440, 5070237
    .word 238123781, 893730255, 236345004, 324534774
    .word 6250688, 5478954, -16234025, -11298506
    .word 400092860, 350695855, -1039104413, -723192643
    .word -10966134, 9526679, 13544433, 8414970
    .word -701918238, 609781874, 866949515, 538623814
    .word 12620891, 6729616, -1801020, 4328713
    .word 807835613, 430747993, -115279349, 277071446
    .word -1202054, 938050, 3453816, -15933319
    .word -76940846, 60042528, 221071204, -1019856880
    .word 2507672, -9021822, -13907596, -10854270
    .word 160510597, -577467082, -890194784, -694758069
    .word 6337426, 5079441, 15653027, -402249
    .word 405644769, 325123902, 1001916002, -25747078
    .word 3488892, 1672261, 12332194, -7684796
    .word 223316342, 107037767, 789356750, -491886974
    .word 1293828, 9103825, -1477606, 16479093
    .word 82815099, 582715915, -94578326, 1054790679
    .word 8597020, 3054333, 9672720, 3291877
    .word 550276436, 195501171, 619129639, 210705843
    .word -5748603, -725404, -13188879, -4384843
    .word -367955497, -46431523, -844191282, -280664204
    .word 11359464, 4075186, -4389596, -6452405
    .word 727094431, 260843738, -280968434, -413004323
    .word -12766306, 12378526, -5270033, -8147178
    .word -817143309, 792322359, -337323279, -521483034
    .word -11921559, -1251617, -15089366, 8559664
    .word -763072902, -80113265, -965837295, 547885360
    .word -4479637, 2927912, -3916530, -12947109
    .word -286731761, 187409240, -250688514, -828716113
    .word -6208165, 8633973, 15402979, -11521062
    .word -397371055, 552641717, 985910977, -737437965
    .word 9417794, -4309228, 13968197, 9048819
    .word 602812384, -275824254, 894073721, 579195101
    .word 8372148, 3775139, 9852724, -1410978
    .word 535882871, 241638386, 630651301, -90313614
    .word 14885791, -240071, -11987540, 4291820
    .word 952806905, -15366419, -767296201, 274710006
    .word -9237212, -7240919, -14536012, -6850399
    .word -591253725, -463475379, -930418317, -438479048
    .word -10938978, 8201102, 2806587, -3891126
    .word -700180042, 524934591, 179643492, -249062460
    .word -13996293, 10873187, 8063703, 1891845
    .word -895872085, 695968904, 516139982, 121092858
    .word 12894462, -9556852, -10970785, 16332571
    .word 825346294, -611713182, -702215939, 1045412127
    .word 4211407, 2656142, -13148360, 4952927
    .word 269562946, 170013837, -841597749, 317026018
    .word 11551106, -657706, 1032843, 15382465
    .word 739361016, -42098322, 66110020, 984597921
    .word 6806890, 1078723, -16018381, 15624645
    .word 435694132, 69046698, -1025301512, 1000099333
    .word -7802734, 7087578, 3507639, 10530934
    .word -499435927, 453660357, 224516296, 674062039
    .word -2356934, 6045123, 6154425, -2892037
    .word -150862187, 386935094, 393931276, -185112959
    .word 5581583, 9100604, -2903011, 3957497
    .word 357264913, 582509746, -185815381, 253310722
    .word 1798590, -3029935, 338542, -12351983
    .word 115123810, -193939508, 21669333, -790623400
    .word 11074316, -7737547, -14210459, -1372494
    .word 708842732, -495263450, -909580382, -87850337
    .word -8025694, 9935540, -16009338, -14538400
    .word -513707109, 635952172, -1024722690, -930571167
    .word 13457966, 10689859, 486349, 8383019
    .word 861414952, 684234480, 31130135, 536578700
    .word 6356706, -10965071, -12175781, -10873693
    .word 406878840, -701850198, -779345096, -696001292
    .word -8542556, -11513070, 15631730, -15375553
    .word -546790315, -736926415, 1000552828, -984155499
    .word 4804883, -5987546, -4721323, -834039
    .word 307550046, -383249716, -302201553, -53385011
    .word -4468561, 11673957, 10594080, 10992624
    .word -286022810, 747224440, 678103876, 703613805
    .word -2781581, 15175893, -13995335, -15381544
    .word -178042912, 971375699, -895810765, -984538970
    .word -10662128, -15327585, 13394114, 12650296
    .word -682459480, -981085172, 857327925, 809717762
    .word 606391, 9094845, 3766220, 16340879
    .word 38813761, 582141125, 241067500, 1045943904
    .word 7514435, -14530375, -11917936, -14293384
    .word 480982539, -930057505, -762841002, -914888229
    .word 16675842, 10380268, 828536, -11459617
    .word 1067384152, 664418238, 53032776, -733505005
    .word 9283470, -12042532, 15613995, 561739
    .word 594214598, -770816119, 999417649, 35955684
    .word -12452321, 4990526, -12391925, -2790755
    .word -797045816, 319432648, -793180000, -178630120
    .word -5513202, 15400260, -377725, -13685327
    .word -352887995, 985736940, -24177351, -875967832
    .word -13663747, 3677892, -11445343, -2074701
    .word -874586543, 235413818, -732591358, -132797071
    .word 15334608, -4244839, 7203997, 6946282
    .word 981534699, -271702855, 461112082, 444616309
    .word -14205930, -9686501, 11536263, 13995558
    .word -909290490, -620011731, 738410948, 895825039
    .word -13657091, 3596024, 6901341, -16353456
    .word -874160507, 230173627, 441739734, -1046748930
    .word 12183851, 13236656, -6283010, 13007392
    .word 779861639, 847249383, -402161720, 832574696
    .word 13699072, 11455699, -16230025, 12835053
    .word 876847619, 733254223, -1038848382, 821543654
    .word 2101717, -11999255, 11674237, 6880743
    .word 134526306, -768046053, 747242362, 440421301
    .word 13284613, 7117128, -9861994, -13503258
    .word 850319005, 455551788, -631244653, -864313993
    .word 3265138, -622567, -5521695, 16589470
    .word 208994338, -39849151, -353431613, 1061855669
    .word -16140428, 8111032, -11211185, -6688788
    .word -1033113474, 519169408, -717603417, -428134682
    .word -13504881, -5171503, -5574952, 13989046
    .word -864417878, -331016589, -356840477, 895408220
    .word -9124583, -5448235, 5027463, 11182778
    .word -584044589, -348729599, 321796904, 715785147
    .word 10089674, 8768848, -10108160, 5612576
    .word 645817952, 561274770, -647001200, 359248707
    .word 14535841, 12503594, -11944723, -2211313
    .word 930407371, 800327688, -764555579, -141541306
    .word -1732891, -5643998, 7745014, 14054376
    .word -110918561, -361259960, 495741397, 899589850
    .word -2578535, 1935714, -10784099, -14321065
    .word -165046382, 123900817, -690266576, -916660030
    .word -5529719, -10283133, -1444803, 9559182
    .word -353945212, -658200839, -92478678, 611862320
    .word -4894586, -9147943, -16212912, -6298790
    .word -313291738, -585539812, -1037753016, -403171763
    .word -6665666, -3945523, 10281268, 12178729
    .word -426654693, -252544293, 658081465, 779533791
    .word -11121905, -7691371, -11658114, -6390834
    .word -711888799, -492307825, -746210364, -409063298
    .word 5534633, -312419, -11721239, 14307034
    .word 354259746, -19997256, -750250857, 915761936
    .word -5695786, -11842438, -5033678, 15257697
    .word -364574797, -758008540, -322194713, 976611794
    .word 9716277, -16681306, -4361218, 1658166
    .word 621917627, -1067733891, -279152020, 106135577
    .word -2068507, 6898733, 4130665, -11482387
    .word -132400606, 441572802, 264394827, -734962463
    .word -11790682, -1718428, 10410028, -13116059
    .word -754695751, -109992816, 666323110, -839530233
    .word -30017, 14485817, -16143851, 15930215
    .word -1921322, 927205445, -1033332572, 1019658200
    .word -13808565, 9429965, -4662420, -7130303
    .word -883856026, 603591423, -298431301, -456395091
    .word -7091097, -6878570, -6327120, -4440030
    .word -453885600, -440282212, -404985105, -284196603
    .word 12407414, -11312064, 15182309, 3645282
    .word 794171417, -724060461, 971786373, 233326523
    .word 16135133, 13887096, -16373001, 9362150
    .word 1032774552, 888882624, -1047999962, 599250733
    .word -5915876, 6067139, 8464426, -1565140
    .word -378662276, 388344290, 541789384, -100181186
    .word 16476880, -16326809, -1684221, 13810952
    .word 1054649030, -1045043314, -107803300, 884008813
    .word -5299455, -15429782, 5562259, 7152882
    .word -339206517, -987626578, 356028026, 457840323
    .word 15460491, 10837404, -9017350, -8812379
    .word 989592194, 693678513, -577180839, -564061094
    .word -11040162, -9379851, -4981645, -15947076
    .word -706656609, -600383735, -318864194, -1020737435
    .word -1132981, -4305371, 2019515, -16100887
    .word -72519634, -275577376, 129264736, -1030582541
    .word 10946023, -9365390, 10469343, -14309363
    .word 700630977, -599458118, 670119734, -915911010
    .word 161212, 2345532, 10679138, -8445350
    .word 10318827, 150132370, 683548253, -540568371
    .word 13892298, -15300037, -1871838, 10133913
    .word 889215592, -979321885, -119812254, 648649594
    .word -10640467, -12539128, -2714838, 9479501
    .word -681073006, -802602142, -173770839, 606762114
    .word -12514562, -7460326, 12508099, 2360756
    .word -801029726, -477519141, 800616044, 151106825
    .word 11530779, -12482135, -14702872, -6903951
    .word 738059929, -798954145, -941098660, -441906795
    .word -10320385, 8485030, -5931709, 1201105
    .word -660585258, 543108201, -379675712, 76880102
    .word -6238729, -1374117, -3490820, 5953257
    .word -399327390, -87954222, -223439749, 381054952
    .word 9059381, 11425593, 6299319, -3206891
    .word 579871152, 731327204, 403205623, -205266075
    .word 10449793, -12657528, -14162508, 13461998
    .word 668868381, -810180667, -906511143, 861673031
    .word 2692392, -10418276, -4888651, -3073761
    .word 172334120, -666851047, -312911852, -196744715
    .word 8753984, 5551275, 2010843, -2126977
    .word 560323358, 355324964, 128709660, -136143143
    .word -6015232, -3437224, -4015571, -1115927
    .word -385021836, -220009186, -257027912, -71428045
    .word 7525956, -14192099, 3163016, 4369769
    .word 481719973, -908405198, 202457732, 279699351
    .word 449788, -14869049, 677700, -3474122
    .word 28789946, -951735286, 43378094, -222370946
    .word -16376788, -6240836, 6838114, 8921620
    .word -1048242360, -399462255, 437692712, 571053372
    .word -12612866, -9007130, -9509930, 6627337
    .word -807321950, -576526680, -608709807, 424201338
    .word -8093679, -15296283, 15090725, -16405736
    .word -518058680, -979081600, 965924282, -1050095258
    .word 16643459, 964731, -5393925, 13458491
    .word 1065311387, 61750320, -345253335, 861448556
    .word -11383238, -6450602, 11254976, 12926479
    .word -728616153, -412888917, 720406383, 827395632
    .word 5989774, 14842232, 12984762, -2385908
    .word 383392325, 950018789, 831126199, -152716750
    .word -10669950, 4255916, 13543671, -6798013
    .word -682960149, 272411869, 866900741, -435125935
    .word 4799279, 7406662, 16397216, 6686889
    .word 307191346, 474084225, 1049549912, 428013131
    .word 16065333, 393086, 13035577, -12053072
    .word 1028306807, 25160575, 834378756, -771490761
    .word -6209026, -16014128, 8251204, 14888914
    .word -397426166, -1025029287, 528141511, 953006801
    .word 11877013, 12818078, 8419115, 2227506
    .word 760221610, 820457121, 538889126, 142577784
    .word 5379246, 9210998, -797377, 10624324
    .word 344313764, 589575824, -51038357, 680039728
    .word 1838575, 5068809, -5346461, -9223369
    .word 117683162, 324443371, -342215268, -590367665
    .word 1310863, 789066, -12312752, -3293754
    .word 83905472, 50506388, -788112310, -210825985
    .word 13940946, -1396201, 5756082, 5982938
    .word 892329444, -89367770, 368434212, 382954768
    .word 3540749, 7238455, 12687495, -13364919
    .word 226635595, 463317664, 812098789, -855459217
    .word 11759832, 9260962, -2539487, -9265541
    .word 752721110, 592773910, -162547005, -593067002
    .word -14223248, 3471512, 11386348, 10368420
    .word -910398978, 222203886, 728815217, 663659873
    .word -1852603, 9862656, 2568684, 12359663
    .word -118581064, 631287027, 164415841, 791114980
    .word 12262508, -13764157, 11843370, -3111737
    .word 784896301, -881013567, 758068195, -199175475
    .word -5768714, 15300562, -9009836, 12260125
    .word -369242759, 979355489, -576699885, 784743771
    .word 7281244, -117744, 15320011, -14533058
    .word 466056494, -7536536, 980600377, -930229238
    .word 8490158, -6143913, -10672474, 6311334
    .word 543436433, -393258425, -683121705, 403974677
    .word 1055456, 11933168, -9755988, -8381392
    .word 67557429, 763815968, -624459441, -536474560
    .word -7828558, -1981518, 13847628, -12169807
    .word -501088865, -126832631, 886356363, -778962713
    .word -15472252, -5003461, 6021936, 4784638
    .word -990344990, -320260589, 385450945, 306254207
    .word 71155, -7561478, -48537, -16396249
    .word 4554476, -483993659, -3106747, -1049488016
    .word 2642327, -10140134, -3389855, 11108354
    .word 169129569, -649047786, -216977200, 711021429
    .word 3677365, 13936016, -10087976, 7631342
    .word 235380086, 892013886, -645709267, 488465501
    .word -592586, -4690908, -9446107, 9549645
    .word -37930133, -300254755, -604624637, 611251877
    .word 15111271, -14143127, -10991503, -10560273
    .word 967239386, -905270608, -703542053, -675939964
    .word -9959156, -1399538, -9688680, -4520985
    .word -637463780, -89581365, -620151204, -289378356
    .word -1905560, 1720828, -6402285, 5690422
    .word -121970725, 110146434, -409796252, 364231459
    .word -12759331, -1639527, 16193980, 4456860
    .word -816696854, -104942535, 1036541220, 285273855
    .word 7066310, -10101892, 16034768, -16643228
    .word 452299039, -646599999, 1026350408, -1065296601
    .word 9247329, 1020685, -4964552, -476988
    .word 591901292, 65331813, -317770109, -30530958
    .word -2799690, 2216236, 7661948, 15200805
    .word -179202030, 141856416, 490424524, 972970262
    .word -3988682, -9899543, -11548052, 6494393
    .word -255306806, -633648083, -739165536, 415691883
    .word 5092398, -4214336, -12753952, -11393655
    .word 325953252, -269750424, -816352556, -729282922
    .word -16010558, -13931090, 4445871, 5259321
    .word -1024800779, -891698583, 284570473, 336637627
    .word 176568, -14815988, -6526857, -14470109
    .word 11301731, -948338968, -417769833, -926200010
    .word 15573542, 3580231, -15695700, -3288075
    .word 996828341, 229162751, -1004647408, -210462485
    .word -2205546, -4446465, 3337194, 13754487
    .word -141172173, -284608494, 213606485, 880394612
    .word -12850856, 13958972, 8539165, -14507123
    .word -822555169, 893483249, 546573264, -928569195
    .word 11189815, -13451334, 15702145, 16045947
    .word 716235570, -860990452, 1005059938, 1027065952
    .word -1648639, -5792002, -3077907, 4126087
    .word -105525774, -370733372, -197010091, 264101799
    .word 11246216, 4695933, -3641858, -15680353
    .word 719845674, 300576394, -233107361, -1003665080
    .word -4998562, 12991748, -14772720, -11159268
    .word -319947014, 831573358, -945569478, -714280323
    .word 1611540, 16228734, 12537949, -3097612
    .word 103151149, 1038765748, 802526677, -198271365
    .word -16620444, -16561037, -2437398, 10965789
    .word -1063838247, -1060035735, -156012512, 701896156
    .word 4595613, 13782737, 15877914, 13125736
    .word 294155131, 882202832, 1016310527, 840149636
    .word -15531894, 15506034, 3926055, -9477265
    .word -994162544, 992507302, 251298189, -606618992
    .word -8127351, 7206984, 7278602, -14608476
    .word -520213951, 461303274, 465887385, -935056579
    .word -809324, 12597398, -8191628, 14781125
    .word -51803058, 806331877, -524328181, 946107463
    .word -5433838, -7563931, 9784636, -14779195
    .word -347808079, -484150670, 626293137, -945983928
    .word 5923166, 7656372, 13481433, 5752707
    .word 379128893, 490067616, 862917023, 368218186
    .word -12234398, 9152618, -11987495, -3577831
    .word -783097042, 585839048, -767293321, -229009132
    .word -14378272, -10901830, -2408670, 68182
    .word -920321725, -697802280, -154173695, 4364181
    .word -749928, -9604857, -15132230, 5329611
    .word -48001250, -614785877, -968580926, 341136737
    .word -10084569, -14161812, 8004017, 1355960
    .word -645491192, -906466594, 512319612, 86792032
    .word -5314697, 10951649, 10203649, 13597170
    .word -340182124, 700991085, 653113242, 870325095
    .word -9733547, -12949711, 4533312, 4492667
    .word -623023042, -828882661, 290167380, 287565783
    .word -2898539, 9936305, -5983803, 9465683
    .word -185529138, 636001138, -383010135, 605877654
    .word 14500877, -8853225, 15117992, 2287262
    .word 928169402, -566675557, 967669583, 146402635
    .word 15212674, -2332801, -6982625, 13470513
    .word 973729971, -149317487, -446942545, 862218058
    .word -14167140, -6561507, -836702, -14642536
    .word -906807627, -419987704, -53555464, -937236685
    .word 13038700, 7457892, 16258972, 4302665
    .word 834578652, 477363346, 1040701216, 275404170
    .word 10659302, 9868867, -2995849, 2996351
    .word 682278594, 631684579, -191757738, 191789870
    .word -11524450, 11220650, -10638539, 13568744
    .word -737654824, 718209251, -680949599, 868505609
    .word 10529006, 11994651, 10561100, 5026936
    .word 673938632, 767751361, 675992899, 321763172
    .word 10818844, -461513, 11857297, -8739606
    .word 692490528, -29540437, 758959632, -559403054
    .word 5986623, 9729248, 7922416, 2273990
    .word 383190637, 622747872, 507096510, 145553123
    .word -375524, -139441, -926175, -12742626
    .word -24036469, -8925313, -59282435, -815627604
    .word 1967682, -13196395, 2371873, 1962011
    .word 125947019, -844672364, 151818400, 125584030
    .word 15142424, 7879054, -1561842, 5231616
    .word 969233422, 504321004, -99970088, 334864291
    .word 14668060, 643535, -15718276, 16306488
    .word 938870420, 41191267, -1006092448, 1043742611
    .word 13792454, -2820777, 13308655, -11335683
    .word 882824796, -180551763, 851857881, -725572261
    .word 2636925, 2752426, -5839573, -6151286
    .word 168783798, 176176765, -373778288, -393730355
    .word 1540678, 9156318, 7264389, -13237817
    .word 98615427, 586075877, 464977642, -847323696
    .word -12133629, -1729859, 9092904, 126635
    .word -776647038, -110724489, 582016886, 8105629
    .word -1383854, 16261465, 8432029, 6348735
    .word -88577466, 1040860787, 539715723, 406368633
    .word 2269872, -4369397, -13660053, -14876684
    .word 145289539, -279675540, -874350098, -952223986
    .word -11351915, -2505231, -15563281, -3966207
    .word -726611236, -160354354, -996171557, -253868230
    .word -2920795, -12016289, -9903849, -6141488
    .word -186953696, -769136362, -633923700, -393103207
    .word -2271277, -1561248, -5959590, 16161823
    .word -145379470, -99932068, -381460314, 1034482921
    .word -2838837, -8255736, 10097363, -8945732
    .word -181707744, -528431594, 646310108, -572596728
    .word 12555770, 10697086, 12309100, -12332071
    .word 803667360, 684697065, 787878553, -789348877
    .word 4711250, 10886837, -13597375, -12381297
    .word 301556802, 696842611, -870338217, -792499725
    .word 3734471, 11719263, 2557177, 16771084
    .word 239035316, 750124378, 163679304, 1073480384
    .word 11270294, 4476855, 2715598, -4961060
    .word 721386854, 286553691, 173819485, -317546594
    .word 16736232, -841727, -5393742, 4201670
    .word 1071249584, -53877103, -345241621, 268939702
    .word -1229439, -15868025, -624931, 4941970
    .word -78693700, -1015677554, -40000466, 316324684
    .word -9972748, 3355800, -5811607, -16597083
    .word -638333775, 214797414, -371988246, -1062342961
    .word -10669588, -305253, -3322449, -5003878
    .word -682936978, -19538576, -212662689, -320287280
    .word 9118111, 4177816, -9302950, 6842556
    .word 583630331, 267412859, -595461470, 437977035
    .word -2494006, 13788321, 3537300, -5331112
    .word -159635866, 882560252, 226414832, -341232812
    .word 8277873, 185053, -3425390, 1282737
    .word 529848535, 11844838, -219251718, 82105188
    .word -12396720, -1819121, 7631038, -7364662
    .word -793486918, -116437954, 488446042, -471395897
    .word -15200268, 6375048, -3452823, 7237815
    .word -972935890, 408052871, -221007644, 463276699
    .word 10090928, 12987541, 10244525, -11342504
    .word 645898218, 831304077, 655729626, -726008858
    .word -14622374, 6668290, -11488323, 10365236
    .word -935946159, 426822650, -735342414, 663456073
    .word -3118019, -2789404, 14620041, 5517338
    .word -199577573, -178543646, 935796829, 353152731
    .word -4851793, -9420287, -16014267, -1767830
    .word -310552652, -602971955, -1025038184, -113154929
    .word 14341968, 16307523, -8975397, 6387101
    .word 917997985, 1043808859, -574495520, 408824357
    .word -11851275, 165553, 11870347, 8347386
    .word -758574177, 10596685, 759794934, 534297910
    .word -878186, -13030448, -5220545, -11659269
    .word -56210764, -834050460, -334155661, -746284293
    .word 9120257, 11908393, 3695605, -7532276
    .word 583767691, 762230175, 236547588, -482124503
    .word -6943340, 7294224, 7897743, -16488016
    .word -444427998, 466887315, 505517246, -1055361821
    .word -12710337, -9863558, 6757468, 8905433
    .word -813560855, -631344762, 432530738, 570017277
    .word 11624433, -827085, 5477080, 1966924
    .word 744054517, -52939901, 350575904, 125898501
    .word 12482017, -5921193, -877308, -9332071
    .word 798946592, -379002606, -56154565, -597325442
    .word -11566352, -13550768, -6563057, 7111663
    .word -740336879, -867355004, -420086916, 455201985
    .word -105452, 12664052, 16701168, 4807531
    .word -6749752, 810598254, 1069005214, 307719538
    .word -5742436, -162845, 6514643, 7023427
    .word -367560761, -10423352, 416988041, 449554192
    .word -15916022, -415599, -9667267, 7427969
    .word -1018749737, -26601582, -618780604, 475448040
    .word 15558226, -14915774, -3813087, 16476716
    .word 995847998, -954726051, -244067354, 1054638533
    .word -8975997, 4444584, -11680024, 7109935
    .word -574533924, 284488095, -747612775, 455091380
    .word -9039793, 10476869, -12748610, -14292283
    .word -578617367, 670601457, -816010626, -914817757
    .word 12442864, 11443, 11157360, 1976311
    .word 796440494, 732441, 714158196, 126499342
    .word -10055720, 6041991, 5128870, -6469078
    .word -643644631, 386734621, 328287744, -414071526
    .word -2301665, 9861550, -14636455, 12174140
    .word -147324540, 631216234, -936847453, 779240059
    .word -1419842, 6439367, -6529444, -2323972
    .word -90880979, 412169789, -417935421, -148752362
    .word -8524862, 9201889, 12712326, 3336740
    .word -545657760, 588992777, 813688167, 213577425
    .word -10619470, -3784768, -3773314, -15003551
    .word -679729034, -242254717, -241521571, -960344465
    .word -5742012, -9078903, 3767333, -1663784
    .word -367533622, -581120712, 241138741, -106495173
    .word -8246635, 3719165, -7303539, -3666224
    .word -527849059, 238055612, -467483548, -234666975
    .word 4269300, -2912220, -2004823, 3589309
    .word 273268550, -186404829, -128324333, 229743814
    .word 741606, 5140872, 5435633, 14675646
    .word 47468577, 329055966, 347922973, 939355983
    .word 6420546, 8640383, 14702855, -15685730
    .word 410965098, 553052007, 941097572, -1004009250
    .word -13682589, -15083393, -15515989, 4079913
    .word -875792578, -965454977, -993144500, 261146302
    .word 11917107, -5780785, 10385784, -1219791
    .word 762787939, -370015397, 664771305, -78076152
    .word 8300708, 9575163, -10882732, -15811783
    .word 531310153, 612885229, -696579859, -1012077626
    .word 3590847, 6420631, -4996916, -2332564
    .word 229842258, 410970539, -319841658, -149302317
    .word 5973554, -3001796, -9155742, -4612942
    .word 382354119, -192138393, -586039008, -295264322
    .word -4296895, 11790961, 10006060, -6894375
    .word -275034845, 754713610, 640466003, -441293856
    .word 382160, 2719264, 2039313, -14054438
    .word 24461225, 174054138, 130531962, -899593819
    .word -3400281, -2821281, -7111248, 2058391
    .word -217644545, -180584023, -455175422, 131753103
    .word -5566506, -8209454, -5690181, 14962234
    .word -356299867, -525469185, -364216033, 957699854
    .word 7334084, 13265404, -15009103, 11757375
    .word 469438667, 849089479, -960699836, 752563843
    .word 2623855, -13280972, 5733140, 38416
    .word 167947216, -850085953, 366965745, 2458924
    .word 5488826, 7227436, 10194229, 7963874
    .word 351327740, 462612361, 652510289, 509750146
    .word 4043534, -14692623, -1168074, 10536302
    .word 258817762, -940442644, -74765860, 674405633
    .word 9407067, 495286, -2775843, 8142740
    .word 602125772, 31702173, -177675636, 521198967
    .word -7659175, -10086683, 16682265, -15963311
    .word -490247030, -645626505, 1067795274, -1021776602
    .word -6160655, 10025527, -11269975, -16651783
    .word -394330044, 641712043, -721366436, -1065844188
    .word -16041833, 2996433, 13209176, -1309345
    .word -1026802624, 191795119, 845490448, -83808308
    .word -117452, 7364049, 3299592, 9489382
    .word -7517845, 471356661, 211199663, 607394575
    .word 13090077, -855937, -9856327, 5640242
    .word 837867182, -54786654, -630881921, 361019547
    .word 13184093, 1527326, 14762846, 14643436
    .word 843884940, 97760795, 944937465, 937294292
    .word 8934422, -11833130, 477001, 4287867
    .word 571872800, -757412755, 30531790, 274456983
    .word 2686341, 6940491, -9536185, -14871010
    .word 171946808, 444245640, -610390332, -951860806
    .word -2336943, 3204603, -15714111, -9716925
    .word -149582607, 205119625, -1005825856, -621959104
    .word 806720, 10509395, -889776, 16732093
    .word 51636382, 672683375, -56952615, 1070984656
    .word -15930566, 2666685, -7496015, 9675126
    .word -1019680666, 170688671, -479803515, 619283642
    .word -9572855, -16761072, -16234595, -14821414
    .word -612737499, -1072839538, -1039140897, -948686274
    .word 2879153, -15327953, 5939974, -12185331
    .word 184288283, -981108727, 380204736, -779956370
    .word 15238786, 438586, 5210900, -4815805
    .word 975401342, 28072930, 333538305, -308249139
    .word -9219703, 6444616, 15552810, 15414920
    .word -590133012, 412505766, 995501331, 986675294
    .word -2371374, 1946122, 15416816, -13654211
    .word -151786460, 124567010, 986796653, -873976164
    .word 5541186, -13193050, -15439012, 10935978
    .word 354679189, -844458258, -988217371, 699988019
    .word -1004376, 14765053, -11034752, 7576005
    .word -64287910, 945078730, -706310326, 484923500
    .word 10709240, -10633773, -16070482, 5807027
    .word 685475016, -680644538, -1028636383, 371695090
    .word -6156981, -5867358, 14220882, 4893698
    .word -394094880, -375556745, 910247535, 313234899
    .word -3636815, -2876283, -1661438, -2063757
    .word -232784569, -184104580, -106345010, -132096569
    .word -10532587, 8115179, -10156146, 8920432
    .word -674167844, 519434848, -650072679, 570977330
    .word -6519423, 7663743, -13996356, 4159862
    .word -417293999, 490539418, -895876117, 266263663
    .word -8477483, -7339713, 9730237, -13982504
    .word -542625134, -469798967, 622811176, -894989481
    .word -12951541, 286152, -3590134, -9487724
    .word -828999796, 18315963, -229796620, -607288450
    .word 10813606, 14462194, -9042790, -11725464
    .word 692155255, 925693388, -578809198, -750521290
    .word 16597336, -768857, -15585892, 9557661
    .word 1062359155, -49212854, -997618838, 611764964
    .word -2336421, 15966204, -8018471, 8548875
    .word -149549195, 1021961777, -513244781, 547194780
    .word -1754428, 3755637, 562866, 5779167
    .word -112297097, 240390105, 36027821, 369911832
    .word -1451789, -11604343, 16102696, -11893898
    .word -92925837, -742768600, 1030698331, -761302382
    .word 10778382, 10683210, -14944999, 9210812
    .word 689900644, 683808892, -956596680, 589563919
    .word -8236665, -8918191, 8456955, -2057959
    .word -527210901, -570833889, 541311182, -131725452
    .word -12405274, -771483, 1969787, -6660984
    .word -794034440, -49380938, 126081755, -426355009
    .word -11129155, 5182747, -2979731, -14046696
    .word -712352856, 331736293, -190726060, -899098270
    .word 16179053, 9862538, -5212575, -15507517
    .word 1035585775, 631279474, -333645518, -992602226
    .word 15794344, -13076219, -870196, -8226323
    .word 1010961394, -836980161, -55699342, -526548932
    .word 2918534, -6431291, 3822433, 14564065
    .word 186808974, -411652862, 244665571, 932213928
    .word 10588996, -3542466, 1513010, -5907490
    .word 677778460, -226745496, 96844459, -378125507
    .word 14009950, 350311, 1761997, 2244017
    .word 896746239, 22422640, 112781572, 143634617
    .word 15306704, 9644884, 10128008, 3876206
    .word 979748625, 617347917, 648271627, 248107463
    .word -6173810, 7747674, 10154218, -5574210
    .word -395172067, 495911657, 649949272, -356792983
    .word 7180132, 6009685, 9352206, 1872292
    .word 459584536, 384666785, 598614239, 119841313
    .word 10111966, 3495461, -12232352, -11399172
    .word 647244814, 223736809, -782966082, -729636053
    .word -7047120, -3326502, -740072, -4930277
    .word -451070729, -212922113, -47370389, -315576241
    .word 12919975, -1495457, 14099948, 16720457
    .word 826979325, -95720930, 902506814, 1070239861
    .word 14319515, 14797931, -5130472, -16499121
    .word 916560818, 947183179, -328390285, -1056072628
    .word 14852863, 13714114, 4997495, -12655267
    .word 950699256, 877810424, 319878718, -810035945
    .word -8176126, 10058571, 14874903, 6308504
    .word -523335932, 643827117, 952109988, 403793535
    .word 10359188, 4155491, 9284726, 362726
    .word 663068953, 265983885, 594294992, 23217297
    .word -8081092, -14400476, 5097997, 8730853
    .word -517253014, -921742954, 326311631, 558842793
    .word -590049, -14203060, 6874445, 15412480
    .word -37767745, -909106788, 440018180, 986519115
    .word 1975093, 2353426, 10849765, -15599307
    .word 126421381, 150637648, 694469713, -998477503
    .word 5501183, -5462694, -5434709, -14106018
    .word 352118685, -349655088, -347863829, -902895342
    .word -6667256, 3987985, -10418279, -14795713
    .word -426756466, 255262192, -666851239, -947041209
    .word -5076409, -2677996, 10278931, 14792813
    .word -324929831, -171412663, 657931878, 946855587
    .word -5983912, -11403542, 9246517, 9159159
    .word -383017112, -729915767, 591849318, 586257723
    .word 15778178, 13205521, 6708105, -12034516
    .word 1009926644, 845256500, 429371121, -770303032
    .word 2791604, 3685967, 3649685, -4104716
    .word 178684463, 235930681, 233608350, -262733888
    .word 3257440, -11032175, 7360355, -5506379
    .word 208501606, -706145378, 471120216, -352451269
    .word -12605629, 2288824, -14780697, 16527756
    .word -806858725, 146502615, -946080068, 1057905491
    .word 16705635, -5725431, -6897213, 16447202
    .word 1069291137, -366472308, -441475510, 1052749406
    .word 12543141, 3774414, 2811894, 4166294
    .word 802859005, 241591980, 179983181, 266675361
    .word 7697936, -15455915, -3388059, -2506104
    .word 492728037, -989299295, -216862242, -160410233
    .word 10495893, -875611, -8143612, -11832210
    .word 671819141, -56045944, -521254782, -757353868
    .word -13137862, -5875287, -15905123, -13272169
    .word -840925795, -376064263, -1018052116, -849522492
    .word -13189341, 13243111, 5948065, 1092631
    .word -844220853, 847662553, 380722624, 69936919
    .word -14437986, 16051429, 14874423, -1955577
    .word -924143887, 1027416842, 952079264, -125172204
    .word -15695768, 13529497, -2631507, 12829794
    .word -1004651760, 865993494, -168437004, 821207037
    .word 16260035, 16663326, 12132788, 9128116
    .word 1040769256, 1066583030, 776593208, 584270729
    .word -3810139, -11331759, -4126615, -568376
    .word -243878659, -725321095, -264135595, -36380504
    .word -255445, -15871259, -4172010, -11228736
    .word -16350475, -1015884555, -267041230, -718726818
    .word -2852359, -7187977, -12116651, 3023226
    .word -182573257, -460086677, -775560314, 193510080
    .word -5153639, 6184458, 5220437, -9007741
    .word -329873154, 395853622, 334148748, -576565788
    .word -7702823, 14638335, 6029602, -13393719
    .word -493040843, 936967788, 385941629, -857302642
    .word -12609108, -12385488, -16451715, 15880470
    .word -807081409, -792767982, -1053038273, 1016474131
    .word -14228004, -966396, -6540070, 514926
    .word -910703399, -61856893, -418615568, 32959286
    .word 6244019, -12744541, -7265307, 11273187
    .word 399665991, -815750179, -465036401, 721572029
    .word -742364, 7950071, 4856546, 63511
    .word -47517095, 508866646, 310856881, 4065200
    .word 2655296, 11288464, -13303858, -16581580
    .word 169959686, 722549876, -851550836, -1061350648
    .word -14921815, 10199844, -8433925, 6976608
    .word -955112722, 652869693, -539837082, 446557410
.Lwntt_bottom2:
    .word 13682589, 875792578
    .word 12759331, 816696854
    .word -6356706, -406878840
    .word 12759331, 816696854
    .word 6356706, 406878840
    .word -12759331, -816696854
    .word -13682589, -875792578
    .word -12759331, -816696854
.Lwntt_crt:
    .word 301959169, -176148480, -167761920, 0
    .word 261904, 96, 80, 0
.section .note.GNU-stack,"",%progbits
