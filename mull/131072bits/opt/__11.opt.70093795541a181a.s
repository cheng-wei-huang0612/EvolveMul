// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: tmp/mull-large-campaign/131072/trial-0058/__11.sym.s; SHA-256: bcf02ade5c083a736bd375b2fc8250ecf39361295eed1988fe74c9febb7412bb
// SLOTHY version: 0.1.12; revision unavailable for the runtime snapshot.
// SLOTHY Python source tree SHA-256: a30eb1429baf7b59b69f3ddfb1526c4d5fed01478e121f4a3dc5a7b7f5254b44
// CPU timing model: slothy-related/my_cortex_a76_frontend.py; SHA-256: 7b4ee9e926e9712e410138aee331e0f4e0de7780ffa3cfbc8e986593430857d7
// CPU model revision: repository-local file; version unavailable.
// Architecture model: slothy-related/my_aarch64_neon.py; SHA-256: d20e6ce9134322a433b535ea96321ca6d776953567b8e3942ba27d824872f8a7
// Architecture runtime path: /work/slothy-related/my_aarch64_neon.py; version unavailable.
// CPU timing extension: slothy-related/aarch64_asr.py; SHA-256: 77728e907f6bc8874b80a11a84da5d388d4daa7aabef247f7f21ec025398a325
// CPU timing extension: slothy-related/neon_shadd.py; SHA-256: 67cc517a0390668cfcb0b64bc63542a86ce0c41775dcdeb2b99b3b90c2242fd3
// CPU timing extension: slothy-related/ntt_scalar_words_a76.py; SHA-256: 8c54b882ec0f9813f0b8183193eff97ddebea8900f6b990833247c70ebbe58ae
// CPU timing extension: slothy-related/smaddl_a76.py; SHA-256: 8616de846c2fcbd482e0f0605f35506d37cd4c1ec07d6a4bf50cc2d73931d1d8
// Architecture extension: slothy-related/aarch64_asr.py; SHA-256: 77728e907f6bc8874b80a11a84da5d388d4daa7aabef247f7f21ec025398a325
// Architecture extension: slothy-related/neon_shadd.py; SHA-256: 67cc517a0390668cfcb0b64bc63542a86ce0c41775dcdeb2b99b3b90c2242fd3
// Architecture extension: slothy-related/ntt_scalar_words_a76.py; SHA-256: 8c54b882ec0f9813f0b8183193eff97ddebea8900f6b990833247c70ebbe58ae
// Architecture extension: slothy-related/smaddl_a76.py; SHA-256: 8616de846c2fcbd482e0f0605f35506d37cd4c1ec07d6a4bf50cc2d73931d1d8
// Solver: OR-Tools 9.14.6206; execution host: colossus0b.
// Effective configuration: {"allow_renaming": true, "allow_reordering": true, "allow_spills": false, "allow_useless_instructions": true, "architecture_input_binding": "static", "callee_saved_gpr_pool": ["x19", "x20", "x21", "x22", "x23", "x24", "x25", "x26", "x27", "x28"], "callee_saved_vector_pool": ["v10", "v11", "v12", "v13", "v14", "v15", "v8", "v9"], "combined_regions": ["slothy_zone0_begin", "slothy_zone14_begin", "slothy_zone1_begin", "slothy_zone6_begin", "slothy_zone7_begin", "slothy_zone8_begin", "slothy_zone9_begin"], "fixed_vector_regs": ["v23", "v24", "v25", "v26", "v28", "v29", "v30", "v31"], "functional_only": false, "hints": {"order_hint_orig_order": true, "rename_hint_orig_rename": true}, "inputs_are_outputs": false, "memory_output_contract": {"kind": "explicit per-word reads/writes annotations", "meaning": "Metadata-only memory state; no allocated CPU registers or spills", "outputs": ["hint_ntt_x0_0", "hint_ntt_x0_16", "hint_ntt_x0_24", "hint_ntt_x0_8", "hint_ntt_x11_0", "hint_ntt_x11_16", "hint_ntt_x11_32", "hint_ntt_x11_48", "hint_ntt_x11_52", "hint_ntt_x11_56", "hint_ntt_x11_60", "hint_ntt_x5_0", "hint_ntt_x5_16", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x5_52", "hint_ntt_x5_56", "hint_ntt_x5_60", "hint_ntt_x6_0", "hint_ntt_x6_16", "hint_ntt_x6_32", "hint_ntt_x6_48", "hint_ntt_x6_52", "hint_ntt_x6_56", "hint_ntt_x6_60", "hint_ntt_x8_0", "hint_ntt_x8_16", "hint_ntt_x8_32", "hint_ntt_x8_48", "hint_ntt_x8_52", "hint_ntt_x8_56", "hint_ntt_x8_60"]}, "mode": "window", "outputs": ["hint_ntt_x0_0", "hint_ntt_x0_16", "hint_ntt_x0_24", "hint_ntt_x0_8", "hint_ntt_x11_0", "hint_ntt_x11_16", "hint_ntt_x11_32", "hint_ntt_x11_48", "hint_ntt_x11_52", "hint_ntt_x11_56", "hint_ntt_x11_60", "hint_ntt_x5_0", "hint_ntt_x5_16", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x5_52", "hint_ntt_x5_56", "hint_ntt_x5_60", "hint_ntt_x6_0", "hint_ntt_x6_16", "hint_ntt_x6_32", "hint_ntt_x6_48", "hint_ntt_x6_52", "hint_ntt_x6_56", "hint_ntt_x6_60", "hint_ntt_x8_0", "hint_ntt_x8_16", "hint_ntt_x8_32", "hint_ntt_x8_48", "hint_ntt_x8_52", "hint_ntt_x8_56", "hint_ntt_x8_60", "v23", "v24", "v25", "v26", "v28", "v29", "v30", "v31", "x0", "x1", "x10", "x11", "x12", "x13", "x14", "x15", "x2", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "pass_scopes": {"scheduling": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}, {"begin": "slothy_zone2_begin", "end": "slothy_zone2_end"}, {"begin": "slothy_zone3_begin", "end": "slothy_zone3_end"}, {"begin": "slothy_zone4_begin", "end": "slothy_zone4_end"}, {"begin": "slothy_zone5_begin", "end": "slothy_zone5_end"}, {"begin": "slothy_zone6_begin", "end": "slothy_zone6_end"}, {"begin": "slothy_zone7_begin", "end": "slothy_zone7_end"}, {"begin": "slothy_zone8_begin", "end": "slothy_zone8_end"}, {"begin": "slothy_zone9_begin", "end": "slothy_zone9_end"}, {"begin": "slothy_zone10_begin", "end": "slothy_zone10_end"}, {"begin": "slothy_zone11_begin", "end": "slothy_zone11_end"}, {"begin": "slothy_zone12_begin", "end": "slothy_zone12_end"}, {"begin": "slothy_zone13_begin", "end": "slothy_zone13_end"}, {"begin": "slothy_zone14_begin", "end": "slothy_zone14_end"}]}}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "region_boundary_contract": "Explicit shared register state is reserved and declared live in every region", "region_jobs": 4, "region_live_gprs": ["x10", "x11", "x12", "x13", "x14", "x15", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "region_stages": [{"allocation": null, "mode": "combined", "region": ["slothy_zone0_begin", "slothy_zone0_end"], "window": null}, {"allocation": null, "mode": "combined", "region": ["slothy_zone1_begin", "slothy_zone1_end"], "window": null}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 120.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "9f61a586ec8de8a2aeb73425abf52885387c9173d6c436ba0988044e3d70b2a6", "definitions": 102}]}}, "mode": "window", "region": ["slothy_zone2_begin", "slothy_zone2_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.45, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 120.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "5506919758fb7875298983bbad763d211e0180bd2aea8935ccedc707fa25b120", "definitions": 104}]}}, "mode": "window", "region": ["slothy_zone3_begin", "slothy_zone3_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.45, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 120.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "1d73d5f1f082d6354dbd1540c2416628392c2d3ade91a543acec6c1ec60d114a", "definitions": 132}]}}, "mode": "window", "region": ["slothy_zone4_begin", "slothy_zone4_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.45, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 120.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "a0066778bf61bdd38bb1740d2839c2a609ca60249367dfd73e191f28ea0ec51f", "definitions": 134}]}}, "mode": "window", "region": ["slothy_zone5_begin", "slothy_zone5_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.45, "target_window_instructions": 28}}, {"allocation": null, "mode": "combined", "region": ["slothy_zone6_begin", "slothy_zone6_end"], "window": null}, {"allocation": null, "mode": "combined", "region": ["slothy_zone7_begin", "slothy_zone7_end"], "window": null}, {"allocation": null, "mode": "combined", "region": ["slothy_zone8_begin", "slothy_zone8_end"], "window": null}, {"allocation": null, "mode": "combined", "region": ["slothy_zone9_begin", "slothy_zone9_end"], "window": null}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 120.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "608788a32d40201a2e66d635adf6932126d2b65204fd0871f15eb85b445d99f5", "definitions": 129}]}}, "mode": "window", "region": ["slothy_zone10_begin", "slothy_zone10_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.45, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 120.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "402dbcb5522c6bc489eb9672965e3748dc36e5c678273909c1435d499ea0ad00", "definitions": 130}]}}, "mode": "window", "region": ["slothy_zone11_begin", "slothy_zone11_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.45, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 120.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "ab0ed71470f33371751f483a3f63273cb0d46f1e2df8aea2e7f6127fa9bfe20d", "definitions": 131}]}}, "mode": "window", "region": ["slothy_zone12_begin", "slothy_zone12_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.45, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 120.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "0995bbccb5be13b98285430645ab87eb109773a085f681974527e220e6744e1b", "definitions": 132}]}}, "mode": "window", "region": ["slothy_zone13_begin", "slothy_zone13_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.45, "target_window_instructions": 28}}, {"allocation": null, "mode": "combined", "region": ["slothy_zone14_begin", "slothy_zone14_end"], "window": null}], "region_vector_outputs": ["v23", "v24", "v25", "v26", "v28", "v29", "v30", "v31"], "regions": [["slothy_zone0_begin", "slothy_zone0_end"], ["slothy_zone1_begin", "slothy_zone1_end"], ["slothy_zone2_begin", "slothy_zone2_end"], ["slothy_zone3_begin", "slothy_zone3_end"], ["slothy_zone4_begin", "slothy_zone4_end"], ["slothy_zone5_begin", "slothy_zone5_end"], ["slothy_zone6_begin", "slothy_zone6_end"], ["slothy_zone7_begin", "slothy_zone7_end"], ["slothy_zone8_begin", "slothy_zone8_end"], ["slothy_zone9_begin", "slothy_zone9_end"], ["slothy_zone10_begin", "slothy_zone10_end"], ["slothy_zone11_begin", "slothy_zone11_end"], ["slothy_zone12_begin", "slothy_zone12_end"], ["slothy_zone13_begin", "slothy_zone13_end"], ["slothy_zone14_begin", "slothy_zone14_end"]], "reserved_regs": ["flags", "hint_ntt_x0_0", "hint_ntt_x0_16", "hint_ntt_x0_24", "hint_ntt_x0_8", "hint_ntt_x11_0", "hint_ntt_x11_16", "hint_ntt_x11_32", "hint_ntt_x11_48", "hint_ntt_x11_52", "hint_ntt_x11_56", "hint_ntt_x11_60", "hint_ntt_x5_0", "hint_ntt_x5_16", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x5_52", "hint_ntt_x5_56", "hint_ntt_x5_60", "hint_ntt_x6_0", "hint_ntt_x6_16", "hint_ntt_x6_32", "hint_ntt_x6_48", "hint_ntt_x6_52", "hint_ntt_x6_56", "hint_ntt_x6_60", "hint_ntt_x8_0", "hint_ntt_x8_16", "hint_ntt_x8_32", "hint_ntt_x8_48", "hint_ntt_x8_52", "hint_ntt_x8_56", "hint_ntt_x8_60", "sp", "t0", "t00", "t01", "t02", "t03", "t04", "t05", "t06", "t07", "t0_0", "t0_1", "t0_10", "t0_11", "t0_12", "t0_13", "t0_14", "t0_15", "t0_2", "t0_3", "t0_4", "t0_5", "t0_6", "t0_7", "t0_8", "t0_9", "t1", "t10", "t10_0", "t10_1", "t10_10", "t10_11", "t10_12", "t10_13", "t10_14", "t10_15", "t10_2", "t10_3", "t10_4", "t10_5", "t10_6", "t10_7", "t10_8", "t10_9", "t11", "t11_0", "t11_1", "t11_10", "t11_11", "t11_12", "t11_13", "t11_14", "t11_15", "t11_2", "t11_3", "t11_4", "t11_5", "t11_6", "t11_7", "t11_8", "t11_9", "t12", "t12_0", "t12_1", "t12_10", "t12_11", "t12_12", "t12_13", "t12_14", "t12_15", "t12_2", "t12_3", "t12_4", "t12_5", "t12_6", "t12_7", "t12_8", "t12_9", "t13", "t13_0", "t13_1", "t13_10", "t13_11", "t13_12", "t13_13", "t13_14", "t13_15", "t13_2", "t13_3", "t13_4", "t13_5", "t13_6", "t13_7", "t13_8", "t13_9", "t14", "t14_0", "t14_1", "t14_10", "t14_11", "t14_12", "t14_13", "t14_14", "t14_15", "t14_2", "t14_3", "t14_4", "t14_5", "t14_6", "t14_7", "t14_8", "t14_9", "t15", "t15_0", "t15_1", "t15_10", "t15_11", "t15_12", "t15_13", "t15_14", "t15_15", "t15_2", "t15_3", "t15_4", "t15_5", "t15_6", "t15_7", "t15_8", "t15_9", "t16", "t17", "t18", "t19", "t1_0", "t1_1", "t1_10", "t1_11", "t1_12", "t1_13", "t1_14", "t1_15", "t1_2", "t1_3", "t1_4", "t1_5", "t1_6", "t1_7", "t1_8", "t1_9", "t2", "t20", "t21", "t22", "t23", "t24", "t25", "t26", "t27", "t28", "t29", "t2_0", "t2_1", "t2_10", "t2_11", "t2_12", "t2_13", "t2_14", "t2_15", "t2_2", "t2_3", "t2_4", "t2_5", "t2_6", "t2_7", "t2_8", "t2_9", "t3", "t30", "t31", "t32", "t33", "t34", "t35", "t36", "t37", "t38", "t39", "t3_0", "t3_1", "t3_10", "t3_11", "t3_12", "t3_13", "t3_14", "t3_15", "t3_2", "t3_3", "t3_4", "t3_5", "t3_6", "t3_7", "t3_8", "t3_9", "t4", "t40", "t41", "t42", "t43", "t44", "t45", "t46", "t47", "t48", "t49", "t4_0", "t4_1", "t4_10", "t4_11", "t4_12", "t4_13", "t4_14", "t4_15", "t4_2", "t4_3", "t4_4", "t4_5", "t4_6", "t4_7", "t4_8", "t4_9", "t5", "t50", "t51", "t52", "t53", "t54", "t55", "t56", "t57", "t58", "t59", "t5_0", "t5_1", "t5_10", "t5_11", "t5_12", "t5_13", "t5_14", "t5_15", "t5_2", "t5_3", "t5_4", "t5_5", "t5_6", "t5_7", "t5_8", "t5_9", "t6", "t60", "t61", "t62", "t63", "t64", "t65", "t66", "t67", "t68", "t69", "t6_0", "t6_1", "t6_10", "t6_11", "t6_12", "t6_13", "t6_14", "t6_15", "t6_2", "t6_3", "t6_4", "t6_5", "t6_6", "t6_7", "t6_8", "t6_9", "t7", "t70", "t71", "t72", "t73", "t74", "t75", "t76", "t77", "t78", "t79", "t7_0", "t7_1", "t7_10", "t7_11", "t7_12", "t7_13", "t7_14", "t7_15", "t7_2", "t7_3", "t7_4", "t7_5", "t7_6", "t7_7", "t7_8", "t7_9", "t8", "t80", "t81", "t82", "t83", "t84", "t85", "t86", "t87", "t88", "t89", "t8_0", "t8_1", "t8_10", "t8_11", "t8_12", "t8_13", "t8_14", "t8_15", "t8_2", "t8_3", "t8_4", "t8_5", "t8_6", "t8_7", "t8_8", "t8_9", "t9", "t90", "t91", "t92", "t93", "t94", "t95", "t96", "t97", "t98", "t99", "t9_0", "t9_1", "t9_10", "t9_11", "t9_12", "t9_13", "t9_14", "t9_15", "t9_2", "t9_3", "t9_4", "t9_5", "t9_6", "t9_7", "t9_8", "t9_9", "v23", "v24", "v25", "v26", "v28", "v29", "v30", "v31", "x0", "x1", "x10", "x11", "x12", "x13", "x14", "x15", "x18", "x2", "x29", "x3", "x30", "x4", "x5", "x6", "x7", "x8", "x9"], "seed": 42, "selfcheck": true, "selftest": false, "software_pipelining": false, "source_metadata": {"id": "mull_131072bits__11", "note": "Full limb digits with half-length transforms and direct five-prime recovery.", "parent": "mull_131072bits__10", "tags": "ntt, neon, dif-dit, crt5"}, "stalls_first_attempt": 32, "timeout_seconds_per_solver_call": 35.0, "variable_size": true, "vector_abi_preservation": "D8-D15 low 64 bits saved outside computation; upper halves are caller-saved under AAPCS64", "workers": 5}
// Selfcheck passed. Callable correctness and speed are recorded in README.md.
// @id: mull_131072bits__11
// @tags: ntt, neon, dif-dit, crt5
// @parent: mull_131072bits__10
// @note: Full limb digits with half-length transforms and direct five-prime recovery.
// @wide-recipe: wide-ntt crt5 b4 u4 l29 columns select-outer select-inverse fused-input ld2-input join-scale scale-tail shift peel-units wide-points mixed-stage vec-crt signed-crt stream-crt factor-crt shifted-carry twin-forward quartic-axis quartic-scalar-point plane-padding vec-save
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15
// @region-live-vectors: v23, v24, v25, v26, v28, v29, v30, v31
// @wide-ntt-gpr-pool: x19-x28
// Digits: 2048 unsigned radix-2^64; transform length: 4096.
// @wide-ntt-neon-pool: d8-d15
// Modulus 268369921; root 228368554; maximum spectrum 1391885877; largest point accumulator 8314573498948784696; inverse residue magnitude 931944872.
// Modulus 268361729; root 139055444; maximum spectrum 1339109377; largest point accumulator 7746930655228993124; inverse residue magnitude 924401834.
// Modulus 268271617; root 127602392; maximum spectrum 1414890417; largest point accumulator 8576480944621954172; inverse residue magnitude 950705376.
// Modulus 268238849; root 119026628; maximum spectrum 1337260613; largest point accumulator 7723198132138460956; inverse residue magnitude 949703025.
// Modulus 268189697; root 203161208; maximum spectrum 1436404503; largest point accumulator 8828730801864228448; inverse residue magnitude 947460068.

.text
.p2align 6
.global mul131072
.type mul131072, %function
mul131072:
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
    stp x19, x20, [sp, #-96]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    str x30, [sp, #80]
    sub sp, sp, #25, lsl #12
    sub sp, sp, #1344
    add x3, sp, #0
    add x4, x3, #4, lsl #12
    mov x13, #0x40000000
    mov w15, #134217728
    add x4, sp, #21, lsl #12
    add x4, x4, #1344
    add x3, sp, #4, lsl #12
    add x3, x3, #1088
    adr x7, .Lwntt_constants0
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldr q26, [x7, #80]
    ldp q25, q24, [x7, #96]
    ldr q23, [x7, #128]
    ldr w14, [x7]
    adr x7, .Lwntt_constants0
    ldp q25, q24, [x7, #144]
    ldr q23, [x7, #176]
    mov x5, x1
    mov x6, x3
    adr x7, .Lwntt_f0_1024
    mov x9, #512
    bl .Lwntt_quartic_partition_a
    adr x7, .Lwntt_constants0
    ldp q25, q24, [x7, #96]
    ldr q23, [x7, #128]
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f0_1024
    mov x9, #512
    bl .Lwntt_quartic_partition_b
    mov x5, x3
    mov x11, x4
    mov x6, #4096
    adr x7, .Lwntt_f0_512
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #2048
    adr x7, .Lwntt_f0_256
    mov x9, #4
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #1024
    adr x7, .Lwntt_f0_128
    mov x9, #4
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #512
    adr x7, .Lwntt_f0_64
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #256
    adr x7, .Lwntt_f0_32
    mov x9, #4
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #128
    adr x7, .Lwntt_f0_16
    mov x9, #4
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #64
    adr x7, .Lwntt_f0_8
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    adr x12, .Lwntt_quartic_twists0
    mov x5, x3
    mov x8, x4
    mov x9, #128
    adr x7, .Lwntt_bottom0
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x5, x3
    mov x6, #64
    adr x7, .Lwntt_i0_8
    mov x9, #9
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #15
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #15
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #15
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #15
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #15
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #15
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #6
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #128
    adr x7, .Lwntt_i0_16
    mov x9, #2
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #256
    adr x7, .Lwntt_i0_32
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_i0_64
    mov x9, #16
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #1024
    adr x7, .Lwntt_i0_128
    mov x9, #8
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #2048
    adr x7, .Lwntt_i0_256
    mov x9, #4
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #4096
    adr x7, .Lwntt_i0_512
    mov x9, #2
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #8192
    adr x7, .Lwntt_i0_1024
    mov x9, #1
    bl .Lwntt_inverse
    add x3, sp, #8, lsl #12
    add x3, x3, #2176
    adr x7, .Lwntt_constants1
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldr q26, [x7, #80]
    ldp q25, q24, [x7, #96]
    ldr q23, [x7, #128]
    ldr w14, [x7]
    adr x7, .Lwntt_constants1
    ldp q25, q24, [x7, #144]
    ldr q23, [x7, #176]
    mov x5, x1
    mov x6, x3
    adr x7, .Lwntt_f1_1024
    mov x9, #512
    bl .Lwntt_quartic_partition_a
    adr x7, .Lwntt_constants1
    ldp q25, q24, [x7, #96]
    ldr q23, [x7, #128]
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f1_1024
    mov x9, #512
    bl .Lwntt_quartic_partition_b
    mov x5, x3
    mov x11, x4
    mov x6, #4096
    adr x7, .Lwntt_f1_512
    mov x9, #2
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #2048
    adr x7, .Lwntt_f1_256
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #1024
    adr x7, .Lwntt_f1_128
    mov x9, #4
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #512
    adr x7, .Lwntt_f1_64
    mov x9, #4
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #256
    adr x7, .Lwntt_f1_32
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #128
    adr x7, .Lwntt_f1_16
    mov x9, #4
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #64
    adr x7, .Lwntt_f1_8
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    adr x12, .Lwntt_quartic_twists1
    mov x5, x3
    mov x8, x4
    mov x9, #128
    adr x7, .Lwntt_bottom1
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x5, x3
    mov x6, #64
    adr x7, .Lwntt_i1_8
    mov x9, #128
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #128
    adr x7, .Lwntt_i1_16
    mov x9, #64
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #256
    adr x7, .Lwntt_i1_32
    mov x9, #32
    bl .Lwntt_inverse_reduced
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_i1_64
    mov x9, #16
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #1024
    adr x7, .Lwntt_i1_128
    mov x9, #8
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #2048
    adr x7, .Lwntt_i1_256
    mov x9, #4
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #4096
    adr x7, .Lwntt_i1_512
    mov x9, #2
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #8192
    adr x7, .Lwntt_i1_1024
    mov x9, #1
    bl .Lwntt_inverse
    add x3, sp, #12, lsl #12
    add x3, x3, #3264
    adr x7, .Lwntt_constants2
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldr q26, [x7, #80]
    ldp q25, q24, [x7, #96]
    ldr q23, [x7, #128]
    ldr w14, [x7]
    adr x7, .Lwntt_constants2
    ldp q25, q24, [x7, #144]
    ldr q23, [x7, #176]
    mov x5, x1
    mov x6, x3
    adr x7, .Lwntt_f2_1024
    mov x9, #512
    bl .Lwntt_quartic_partition_a
    adr x7, .Lwntt_constants2
    ldp q25, q24, [x7, #96]
    ldr q23, [x7, #128]
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f2_1024
    mov x9, #512
    bl .Lwntt_quartic_partition_b
    mov x5, x3
    mov x11, x4
    mov x6, #4096
    adr x7, .Lwntt_f2_512
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #2048
    adr x7, .Lwntt_f2_256
    mov x9, #4
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #1024
    adr x7, .Lwntt_f2_128
    mov x9, #4
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #512
    adr x7, .Lwntt_f2_64
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #256
    adr x7, .Lwntt_f2_32
    mov x9, #4
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #128
    adr x7, .Lwntt_f2_16
    mov x9, #4
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #64
    adr x7, .Lwntt_f2_8
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    adr x12, .Lwntt_quartic_twists2
    mov x5, x3
    mov x8, x4
    mov x9, #128
    adr x7, .Lwntt_bottom2
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #128
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2220
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #128
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2220
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #128
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2220
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #128
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2220
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2220
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2220
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #128
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2220
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #128
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2220
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #128
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2220
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x5, x3
    mov x6, #64
    adr x7, .Lwntt_i2_8
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #2
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #128
    adr x7, .Lwntt_i2_16
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x5, x3
    mov x6, #256
    adr x7, .Lwntt_i2_32
    mov x9, #2
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_i2_64
    mov x9, #16
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #1024
    adr x7, .Lwntt_i2_128
    mov x9, #8
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #2048
    adr x7, .Lwntt_i2_256
    mov x9, #4
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #4096
    adr x7, .Lwntt_i2_512
    mov x9, #2
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #8192
    adr x7, .Lwntt_i2_1024
    mov x9, #1
    bl .Lwntt_inverse
    add x3, sp, #17, lsl #12
    add x3, x3, #256
    adr x7, .Lwntt_constants3
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldr q26, [x7, #80]
    ldp q25, q24, [x7, #96]
    ldr q23, [x7, #128]
    ldr w14, [x7]
    adr x7, .Lwntt_constants3
    ldp q25, q24, [x7, #144]
    ldr q23, [x7, #176]
    mov x5, x1
    mov x6, x3
    adr x7, .Lwntt_f3_1024
    mov x9, #512
    bl .Lwntt_quartic_partition_a
    adr x7, .Lwntt_constants3
    ldp q25, q24, [x7, #96]
    ldr q23, [x7, #128]
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f3_1024
    mov x9, #512
    bl .Lwntt_quartic_partition_b
    mov x5, x3
    mov x11, x4
    mov x6, #4096
    adr x7, .Lwntt_f3_512
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #2048
    adr x7, .Lwntt_f3_256
    mov x9, #4
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #1024
    adr x7, .Lwntt_f3_128
    mov x9, #4
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #512
    adr x7, .Lwntt_f3_64
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #256
    adr x7, .Lwntt_f3_32
    mov x9, #4
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #128
    adr x7, .Lwntt_f3_16
    mov x9, #4
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #64
    adr x7, .Lwntt_f3_8
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    adr x12, .Lwntt_quartic_twists3
    mov x5, x3
    mov x8, x4
    mov x9, #64
    adr x7, .Lwntt_bottom3
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #128
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2220
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #128
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #128
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2220
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #128
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #128
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #128
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2220
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #128
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #128
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2220
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #128
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2220
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #128
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2220
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #128
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #128
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2220
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #128
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #128
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #128
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2220
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #128
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #128
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2220
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #128
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x5, x3
    mov x6, #64
    adr x7, .Lwntt_i3_8
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #5
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #5
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #5
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #5
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #2
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #128
    adr x7, .Lwntt_i3_16
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #5
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #5
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #5
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x5, x3
    mov x6, #256
    adr x7, .Lwntt_i3_32
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #2
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #2
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #2
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #2
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #2
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_i3_64
    mov x9, #16
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #1024
    adr x7, .Lwntt_i3_128
    mov x9, #8
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #2048
    adr x7, .Lwntt_i3_256
    mov x9, #4
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #4096
    adr x7, .Lwntt_i3_512
    mov x9, #2
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #8192
    adr x7, .Lwntt_i3_1024
    mov x9, #1
    bl .Lwntt_inverse
    add x3, sp, #0
    adr x7, .Lwntt_constants4
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldr q26, [x7, #80]
    ldp q25, q24, [x7, #96]
    ldr q23, [x7, #128]
    ldr w14, [x7]
    adr x7, .Lwntt_constants4
    ldp q25, q24, [x7, #144]
    ldr q23, [x7, #176]
    mov x5, x1
    mov x6, x3
    adr x7, .Lwntt_f4_1024
    mov x9, #512
    bl .Lwntt_quartic_partition_a
    adr x7, .Lwntt_constants4
    ldp q25, q24, [x7, #96]
    ldr q23, [x7, #128]
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f4_1024
    mov x9, #512
    bl .Lwntt_quartic_partition_b
    mov x5, x3
    mov x11, x4
    mov x6, #4096
    adr x7, .Lwntt_f4_512
    mov x9, #2
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #2048
    adr x7, .Lwntt_f4_256
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #1024
    adr x7, .Lwntt_f4_128
    mov x9, #4
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #512
    adr x7, .Lwntt_f4_64
    mov x9, #4
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #256
    adr x7, .Lwntt_f4_32
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #128
    adr x7, .Lwntt_f4_16
    mov x9, #4
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #64
    adr x7, .Lwntt_f4_8
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    adr x12, .Lwntt_quartic_twists4
    mov x5, x3
    mov x8, x4
    mov x9, #128
    adr x7, .Lwntt_bottom4
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x5, x3
    mov x6, #64
    adr x7, .Lwntt_i4_8
    mov x9, #9
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #15
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #15
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #15
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #15
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #15
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #15
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #6
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #128
    adr x7, .Lwntt_i4_16
    mov x9, #2
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #256
    adr x7, .Lwntt_i4_32
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_i4_64
    mov x9, #16
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #1024
    adr x7, .Lwntt_i4_128
    mov x9, #8
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #2048
    adr x7, .Lwntt_i4_256
    mov x9, #4
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #4096
    adr x7, .Lwntt_i4_512
    mov x9, #2
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #8192
    adr x7, .Lwntt_i4_1024
    mov x9, #1
    bl .Lwntt_inverse
    mov x4, x3
    mov x5, x4
    adr x7, .Lwntt_crt
    mov x11, #0
    mov x3, #0
    add x8, x4, #4, lsl #12
    add x8, x8, #1088
    add x6, x4, #8, lsl #12
    add x6, x6, #2176
    add x10, x4, #12, lsl #12
    add x10, x10, #3264
    add x12, x4, #17, lsl #12
    add x12, x12, #256
    mov x9, #16384
    bl .Lwntt_pack
    b .Lwntt_restore_gprs
.Lwntt_quartic_partition_a:
    add x8, x6, #2, lsl #12
.Lwntt_quartic_partition_a_loop:

    // Project four adjacent limbs and fuse the first zero-padded DIF layer.
        slothy_zone0_begin:
                                                // Instructions:    16
                                                // Expected cycles: 38
                                                // Expected IPC:    0.42
                                                //
                                                // Cycle bound:     38.0
                                                // IPC bound:       0.42
                                                //
                                                // Wall time:     0.06s
                                                // User time:     0.06s
                                                //
                                                // --------- cycle (expected) ---------->
                                                // 0                        25
                                                // |------------------------|------------
        ld2 {v0.4S, v1.4S}, [x5]                // *..................................... // @slothy:reads=["ntt_x5_0", "ntt_x5_16"]
        ldr d15, [x7]                           // ..*................................... // @slothy:reads=["ntt_x7_0"]
        eor v0.16B, v0.16B, v26.16B             // .........*............................
        eor v5.16B, v1.16B, v26.16B             // ..........*...........................
        sqrdmulh v2.4S, v0.4S, v31.4S           // ...........*..........................
        sqrdmulh v19.4S, v5.4S, v24.4S          // .............*........................
        mul v0.4S, v0.4S, v30.4S                // ...............*......................
        mla v0.4S, v5.4S, v25.4S                // .................*....................
        add v19.4S, v2.4S, v19.4S               // ..................*...................
        mls v0.4S, v19.4S, v28.4S               // ....................*.................
        add v19.4S, v0.4S, v23.4S               // .........................*............
        str q19, [x6]                           // ...........................*.......... // @slothy:writes=["ntt_x6_0"]
        sqrdmulh v0.4S, v19.4S, v15.S[1]        // ...........................*..........
        mul v15.4S, v19.4S, v15.S[0]            // .............................*........
        mls v15.4S, v0.4S, v28.4S               // ................................*.....
        str q15, [x8]                           // .....................................* // @slothy:writes=["ntt_x8_0"]

                                                                                 // --------- cycle (expected) ---------->
                                                                                 // 0                        25
                                                                                 // |------------------------|------------
        // ld2 {v<limbs_low_1>.4s, v<limbs_high_2>.4s}, [x5]                     // *.....................................
        // eor v<eor_3>.16b, v<limbs_low_1>.16b, v26.16b                         // .........*............................
        // eor v<eor_4>.16b, v<limbs_high_2>.16b, v26.16b                        // ..........*...........................
        // sqrdmulh v<sqrdmulh_5>.4s, v<eor_3>.4s, v31.4s                        // ...........*..........................
        // sqrdmulh v<sqrdmulh_6>.4s, v<eor_4>.4s, v24.4s                        // .............*........................
        // add v<add_7>.4s, v<sqrdmulh_5>.4s, v<sqrdmulh_6>.4s                   // ..................*...................
        // mul v<mul_8>.4s, v<eor_3>.4s, v30.4s                                  // ...............*......................
        // mla v<mul_8>.4s, v<eor_4>.4s, v25.4s                                  // .................*....................
        // mls v<mul_8>.4s, v<add_7>.4s, v28.4s                                  // ....................*.................
        // add v<add_9>.4s, v<mul_8>.4s, v23.4s                                  // .........................*............
        // ldr d<input_10>, [x7]                                                 // ..*...................................
        // str q<add_9>, [x6]                                                    // ...........................*..........
        // mul v<column_product_11>.4s, v<add_9>.4s, v<input_10>.s[0]            // .............................*........
        // sqrdmulh v<column_quotient_12>.4s, v<add_9>.4s, v<input_10>.s[1]      // ...........................*..........
        // mls v<column_product_11>.4s, v<column_quotient_12>.4s, v28.4s         // ................................*.....
        // str q<column_product_11>, [x8]                                        // .....................................*

        slothy_zone0_end:
    add x5, x5, #32
    add x6, x6, #16
    add x8, x8, #16
    add x7, x7, #8
    subs x9, x9, #1
    b.ne .Lwntt_quartic_partition_a_loop
    ret
.Lwntt_quartic_partition_b:
    add x8, x6, #2, lsl #12
.Lwntt_quartic_partition_b_loop:

    // Project four adjacent limbs and fuse the first zero-padded DIF layer.
        slothy_zone1_begin:
                                                // Instructions:    14
                                                // Expected cycles: 36
                                                // Expected IPC:    0.39
                                                //
                                                // Cycle bound:     36.0
                                                // IPC bound:       0.39
                                                //
                                                // Wall time:     0.07s
                                                // User time:     0.07s
                                                //
                                                // -------- cycle (expected) --------->
                                                // 0                        25
                                                // |------------------------|----------
        ld2 {v0.4S, v1.4S}, [x5]                // *................................... // @slothy:reads=["ntt_x5_0", "ntt_x5_16"]
        urshr v21.4S, v0.4S, #28                // .........*..........................
        eor v15.16B, v1.16B, v26.16B            // .........*..........................
        sqrdmulh v19.4S, v15.4S, v24.4S         // ...........*........................
        mla v0.4S, v15.4S, v25.4S               // .............*......................
        ldr d15, [x7]                           // .............*...................... // @slothy:reads=["ntt_x7_0"]
        add v19.4S, v21.4S, v19.4S              // ................*...................
        mls v0.4S, v19.4S, v28.4S               // ..................*.................
        add v0.4S, v0.4S, v23.4S                // .......................*............
        str q0, [x6]                            // .........................*.......... // @slothy:writes=["ntt_x6_0"]
        sqrdmulh v19.4S, v0.4S, v15.S[1]        // .........................*..........
        mul v0.4S, v0.4S, v15.S[0]              // ...........................*........
        mls v0.4S, v19.4S, v28.4S               // ..............................*.....
        str q0, [x8]                            // ...................................* // @slothy:writes=["ntt_x8_0"]

                                                                                // -------- cycle (expected) --------->
                                                                                // 0                        25
                                                                                // |------------------------|----------
        // ld2 {v<limbs_low_1>.4s, v<limbs_high_2>.4s}, [x5]                    // *...................................
        // eor v<eor_3>.16b, v<limbs_high_2>.16b, v26.16b                       // .........*..........................
        // urshr v<low_quotient_4>.4s, v<limbs_low_1>.4s, #28                   // .........*..........................
        // sqrdmulh v<sqrdmulh_5>.4s, v<eor_3>.4s, v24.4s                       // ...........*........................
        // add v<add_6>.4s, v<low_quotient_4>.4s, v<sqrdmulh_5>.4s              // ................*...................
        // mla v<limbs_low_1>.4s, v<eor_3>.4s, v25.4s                           // .............*......................
        // mls v<limbs_low_1>.4s, v<add_6>.4s, v28.4s                           // ..................*.................
        // add v<add_7>.4s, v<limbs_low_1>.4s, v23.4s                           // .......................*............
        // ldr d<input_8>, [x7]                                                 // .............*......................
        // str q<add_7>, [x6]                                                   // .........................*..........
        // mul v<column_product_9>.4s, v<add_7>.4s, v<input_8>.s[0]             // ...........................*........
        // sqrdmulh v<column_quotient_10>.4s, v<add_7>.4s, v<input_8>.s[1]      // .........................*..........
        // mls v<column_product_9>.4s, v<column_quotient_10>.4s, v28.4s         // ..............................*.....
        // str q<column_product_9>, [x8]                                        // ...................................*

        slothy_zone1_end:
    add x5, x5, #32
    add x6, x6, #16
    add x8, x8, #16
    add x7, x7, #8
    subs x9, x9, #1
    b.ne .Lwntt_quartic_partition_b_loop
    ret
.Lwntt_forward_twin:
    mov x12, x7
.Lwntt_forward_twin_group:
    add x8, x5, x6
    mov x10, x6
    add x6, x11, x6
    mov x7, x12

    // Share the twiddles across A and B and reduce each leading unit product.
        slothy_zone2_begin:
                                              // Instructions:    119
                                              // Expected cycles: 29
                                              // Expected IPC:    4.10
                                              //
                                              // ----- cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|----
        ldr q1, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldp w19, w20, [x5, #48]               // *............................. // @slothy:reads=["ntt_x5_48", "ntt_x5_52"]
        ldp w21, w22, [x8, #48]               // *............................. // @slothy:reads=["ntt_x8_48", "ntt_x8_52"]
        ldr q2, [x8]                          // *............................. // @slothy:reads=["ntt_x8_0"]
        ldp w16, w17, [x7, #24]               // .*............................ // @slothy:reads=["ntt_x7_24", "ntt_x7_28"]
        ldr q0, [x7]                          // .*............................ // @slothy:reads=["ntt_x7_0"]
        add v3.4S, v1.4S, v2.4S               // .*............................
        sub v1.4S, v1.4S, v2.4S               // .*............................
        add w23, w19, w21                     // ..*...........................
        sub w19, w19, w21                     // ..*...........................
        smaddl x21, w19, w17, x13             // ..*...........................
        mul w19, w19, w16                     // ..*...........................
        srshr v2.4S, v1.4S, #28               // ...*..........................
        asr x21, x21, #31                     // ...*..........................
        mls v1.4S, v2.4S, v28.4S              // ...*..........................
        msub w19, w21, w14, w19               // ...*..........................
        str q3, [x5]                          // ....*......................... // @slothy:writes=["ntt_x5_0"]
        add w21, w20, w22                     // ....*.........................
        str q1, [x8]                          // ....*......................... // @slothy:writes=["ntt_x8_0"]
        sub w20, w20, w22                     // ....*.........................
        smaddl x22, w20, w17, x13             // .....*........................
        ldr q1, [x11]                         // .....*........................ // @slothy:reads=["ntt_x11_0"]
        mul w20, w20, w16                     // .....*........................
        ldr q2, [x6]                          // .....*........................ // @slothy:reads=["ntt_x6_0"]
        asr x22, x22, #31                     // ......*.......................
        add v3.4S, v1.4S, v2.4S               // ......*.......................
        msub w20, w22, w14, w20               // ......*.......................
        sub v1.4S, v1.4S, v2.4S               // ......*.......................
        stp w23, w21, [x5, #48]               // .......*...................... // @slothy:writes=["ntt_x5_48", "ntt_x5_52"]
        srshr v2.4S, v1.4S, #28               // .......*......................
        stp w19, w20, [x8, #48]               // .......*...................... // @slothy:writes=["ntt_x8_48", "ntt_x8_52"]
        ldp w19, w20, [x5, #56]               // .......*...................... // @slothy:reads=["ntt_x5_56", "ntt_x5_60"]
        mls v1.4S, v2.4S, v28.4S              // ........*.....................
        ldp w21, w22, [x8, #56]               // ........*..................... // @slothy:reads=["ntt_x8_56", "ntt_x8_60"]
        str q3, [x11]                         // ........*..................... // @slothy:writes=["ntt_x11_0"]
        add w23, w19, w21                     // ........*.....................
        str q1, [x6]                          // .........*.................... // @slothy:writes=["ntt_x6_0"]
        sub w19, w19, w21                     // .........*....................
        ldr q1, [x5, #16]                     // .........*.................... // @slothy:reads=["ntt_x5_16"]
        smaddl x21, w19, w17, x13             // .........*....................
        ldr q2, [x8, #16]                     // ..........*................... // @slothy:reads=["ntt_x8_16"]
        mul w19, w19, w16                     // ..........*...................
        asr x21, x21, #31                     // ..........*...................
        add v3.4S, v1.4S, v2.4S               // ..........*...................
        msub w19, w21, w14, w19               // ...........*..................
        sub v1.4S, v1.4S, v2.4S               // ...........*..................
        add w21, w20, w22                     // ...........*..................
        mul v2.4S, v1.4S, v0.S[2]             // ...........*..................
        sub w20, w20, w22                     // ............*.................
        sqrdmulh v1.4S, v1.4S, v0.S[3]        // ............*.................
        smaddl x22, w20, w17, x13             // ............*.................
        mls v2.4S, v1.4S, v28.4S              // ............*.................
        mul w20, w20, w16                     // .............*................
        asr x22, x22, #31                     // .............*................
        str q3, [x5, #16]                     // .............*................ // @slothy:writes=["ntt_x5_16"]
        msub w20, w22, w14, w20               // .............*................
        str q2, [x8, #16]                     // ..............*............... // @slothy:writes=["ntt_x8_16"]
        ldr q1, [x11, #16]                    // ..............*............... // @slothy:reads=["ntt_x11_16"]
        stp w23, w21, [x5, #56]               // ..............*............... // @slothy:writes=["ntt_x5_56", "ntt_x5_60"]
        ldr q2, [x6, #16]                     // ..............*............... // @slothy:reads=["ntt_x6_16"]
        ldp w21, w22, [x6, #48]               // ...............*.............. // @slothy:reads=["ntt_x6_48", "ntt_x6_52"]
        stp w19, w20, [x8, #56]               // ...............*.............. // @slothy:writes=["ntt_x8_56", "ntt_x8_60"]
        ldp w19, w20, [x11, #48]              // ...............*.............. // @slothy:reads=["ntt_x11_48", "ntt_x11_52"]
        add v3.4S, v1.4S, v2.4S               // ...............*..............
        sub v1.4S, v1.4S, v2.4S               // ................*.............
        add w23, w19, w21                     // ................*.............
        sub w19, w19, w21                     // ................*.............
        mul v2.4S, v1.4S, v0.S[2]             // ................*.............
        smaddl x21, w19, w17, x13             // .................*............
        sqrdmulh v0.4S, v1.4S, v0.S[3]        // .................*............
        mul w19, w19, w16                     // .................*............
        mls v2.4S, v0.4S, v28.4S              // .................*............
        asr x21, x21, #31                     // ..................*...........
        str q3, [x11, #16]                    // ..................*........... // @slothy:writes=["ntt_x11_16"]
        msub w19, w21, w14, w19               // ..................*...........
        add w21, w20, w22                     // ..................*...........
        str q2, [x6, #16]                     // ...................*.......... // @slothy:writes=["ntt_x6_16"]
        sub w20, w20, w22                     // ...................*..........
        ldr q0, [x7, #16]                     // ...................*.......... // @slothy:reads=["ntt_x7_16"]
        smaddl x22, w20, w17, x13             // ...................*..........
        ldr q1, [x5, #32]                     // ....................*......... // @slothy:reads=["ntt_x5_32"]
        mul w20, w20, w16                     // ....................*.........
        ldr q2, [x8, #32]                     // ....................*......... // @slothy:reads=["ntt_x8_32"]
        asr x22, x22, #31                     // ....................*.........
        add v3.4S, v1.4S, v2.4S               // .....................*........
        msub w20, w22, w14, w20               // .....................*........
        stp w23, w21, [x11, #48]              // .....................*........ // @slothy:writes=["ntt_x11_48", "ntt_x11_52"]
        sub v1.4S, v1.4S, v2.4S               // .....................*........
        stp w19, w20, [x6, #48]               // ......................*....... // @slothy:writes=["ntt_x6_48", "ntt_x6_52"]
        mul v2.4S, v1.4S, v0.S[0]             // ......................*.......
        ldp w19, w20, [x11, #56]              // ......................*....... // @slothy:reads=["ntt_x11_56", "ntt_x11_60"]
        sqrdmulh v1.4S, v1.4S, v0.S[1]        // ......................*.......
        ldp w21, w22, [x6, #56]               // .......................*...... // @slothy:reads=["ntt_x6_56", "ntt_x6_60"]
        mls v2.4S, v1.4S, v28.4S              // .......................*......
        add w23, w19, w21                     // .......................*......
        str q3, [x5, #32]                     // .......................*...... // @slothy:writes=["ntt_x5_32"]
        sub w19, w19, w21                     // ........................*.....
        smaddl x21, w19, w17, x13             // ........................*.....
        str q2, [x8, #32]                     // ........................*..... // @slothy:writes=["ntt_x8_32"]
        mul w19, w19, w16                     // ........................*.....
        ldr q1, [x11, #32]                    // .........................*.... // @slothy:reads=["ntt_x11_32"]
        asr x21, x21, #31                     // .........................*....
        ldr q2, [x6, #32]                     // .........................*.... // @slothy:reads=["ntt_x6_32"]
        msub w19, w21, w14, w19               // .........................*....
        add v3.4S, v1.4S, v2.4S               // ..........................*...
        add w21, w20, w22                     // ..........................*...
        sub v1.4S, v1.4S, v2.4S               // ..........................*...
        sub w20, w20, w22                     // ..........................*...
        mul v2.4S, v1.4S, v0.S[0]             // ...........................*..
        smaddl x17, w20, w17, x13             // ...........................*..
        str q3, [x11, #32]                    // ...........................*.. // @slothy:writes=["ntt_x11_32"]
        stp w23, w21, [x11, #56]              // ...........................*.. // @slothy:writes=["ntt_x11_56", "ntt_x11_60"]
        mul w16, w20, w16                     // ............................*.
        sqrdmulh v0.4S, v1.4S, v0.S[1]        // ............................*.
        asr x17, x17, #31                     // ............................*.
        msub w16, w17, w14, w16               // ............................*.
        stp w19, w16, [x6, #56]               // .............................* // @slothy:writes=["ntt_x6_56", "ntt_x6_60"]
        mls v2.4S, v0.4S, v28.4S              // .............................*
        str q2, [x6, #32]                     // .............................* // @slothy:writes=["ntt_x6_32"]

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ldp w16, w17, [x7, #24]             // .*.............................
        // ldr q0, [x7]                        // .*.............................
        // ldp w19, w20, [x5, #48]             // *..............................
        // ldr q1, [x5]                        // *..............................
        // ldp w21, w22, [x8, #48]             // *..............................
        // ldr q2, [x8]                        // *..............................
        // add w23, w19, w21                   // ..*............................
        // add v3.4S, v1.4S, v2.4S             // .*.............................
        // sub w19, w19, w21                   // ..*............................
        // smaddl x21, w19, w17, x13           // ..*............................
        // sub v1.4S, v1.4S, v2.4S             // .*.............................
        // mul w19, w19, w16                   // ..*............................
        // srshr v2.4S, v1.4S, #28             // ...*...........................
        // asr x21, x21, #31                   // ...*...........................
        // mls v1.4S, v2.4S, v28.4S            // ...*...........................
        // msub w19, w21, w14, w19             // ...*...........................
        // str q3, [x5]                        // ....*..........................
        // add w21, w20, w22                   // ....*..........................
        // str q1, [x8]                        // ....*..........................
        // sub w20, w20, w22                   // ....*..........................
        // smaddl x22, w20, w17, x13           // .....*.........................
        // ldr q1, [x11]                       // .....*.........................
        // mul w20, w20, w16                   // .....*.........................
        // ldr q2, [x6]                        // .....*.........................
        // asr x22, x22, #31                   // ......*........................
        // add v3.4S, v1.4S, v2.4S             // ......*........................
        // msub w20, w22, w14, w20             // ......*........................
        // sub v1.4S, v1.4S, v2.4S             // ......*........................
        // stp w23, w21, [x5, #48]             // .......*.......................
        // srshr v2.4S, v1.4S, #28             // .......*.......................
        // stp w19, w20, [x8, #48]             // .......*.......................
        // ldp w19, w20, [x5, #56]             // .......*.......................
        // mls v1.4S, v2.4S, v28.4S            // ........*......................
        // ldp w21, w22, [x8, #56]             // ........*......................
        // str q3, [x11]                       // ........*......................
        // add w23, w19, w21                   // ........*......................
        // str q1, [x6]                        // .........*.....................
        // sub w19, w19, w21                   // .........*.....................
        // ldr q1, [x5, #16]                   // .........*.....................
        // smaddl x21, w19, w17, x13           // .........*.....................
        // ldr q2, [x8, #16]                   // ..........*....................
        // mul w19, w19, w16                   // ..........*....................
        // asr x21, x21, #31                   // ..........*....................
        // add v3.4S, v1.4S, v2.4S             // ..........*....................
        // msub w19, w21, w14, w19             // ...........*...................
        // sub v1.4S, v1.4S, v2.4S             // ...........*...................
        // add w21, w20, w22                   // ...........*...................
        // mul v2.4S, v1.4S, v0.S[2]           // ...........*...................
        // sub w20, w20, w22                   // ............*..................
        // sqrdmulh v1.4S, v1.4S, v0.S[3]      // ............*..................
        // smaddl x22, w20, w17, x13           // ............*..................
        // mls v2.4S, v1.4S, v28.4S            // ............*..................
        // mul w20, w20, w16                   // .............*.................
        // asr x22, x22, #31                   // .............*.................
        // str q3, [x5, #16]                   // .............*.................
        // msub w20, w22, w14, w20             // .............*.................
        // str q2, [x8, #16]                   // ..............*................
        // stp w23, w21, [x5, #56]             // ..............*................
        // ldr q1, [x11, #16]                  // ..............*................
        // stp w19, w20, [x8, #56]             // ...............*...............
        // ldr q2, [x6, #16]                   // ..............*................
        // ldp w19, w20, [x11, #48]            // ...............*...............
        // add v3.4S, v1.4S, v2.4S             // ...............*...............
        // ldp w21, w22, [x6, #48]             // ...............*...............
        // add w23, w19, w21                   // ................*..............
        // sub v1.4S, v1.4S, v2.4S             // ................*..............
        // sub w19, w19, w21                   // ................*..............
        // mul v2.4S, v1.4S, v0.S[2]           // ................*..............
        // smaddl x21, w19, w17, x13           // .................*.............
        // sqrdmulh v0.4S, v1.4S, v0.S[3]      // .................*.............
        // mul w19, w19, w16                   // .................*.............
        // mls v2.4S, v0.4S, v28.4S            // .................*.............
        // asr x21, x21, #31                   // ..................*............
        // str q3, [x11, #16]                  // ..................*............
        // msub w19, w21, w14, w19             // ..................*............
        // add w21, w20, w22                   // ..................*............
        // str q2, [x6, #16]                   // ...................*...........
        // sub w20, w20, w22                   // ...................*...........
        // ldr q0, [x7, #16]                   // ...................*...........
        // smaddl x22, w20, w17, x13           // ...................*...........
        // ldr q1, [x5, #32]                   // ....................*..........
        // mul w20, w20, w16                   // ....................*..........
        // ldr q2, [x8, #32]                   // ....................*..........
        // asr x22, x22, #31                   // ....................*..........
        // add v3.4S, v1.4S, v2.4S             // .....................*.........
        // msub w20, w22, w14, w20             // .....................*.........
        // stp w23, w21, [x11, #48]            // .....................*.........
        // sub v1.4S, v1.4S, v2.4S             // .....................*.........
        // stp w19, w20, [x6, #48]             // ......................*........
        // mul v2.4S, v1.4S, v0.S[0]           // ......................*........
        // ldp w19, w20, [x11, #56]            // ......................*........
        // sqrdmulh v1.4S, v1.4S, v0.S[1]      // ......................*........
        // ldp w21, w22, [x6, #56]             // .......................*.......
        // mls v2.4S, v1.4S, v28.4S            // .......................*.......
        // add w23, w19, w21                   // .......................*.......
        // str q3, [x5, #32]                   // .......................*.......
        // sub w19, w19, w21                   // ........................*......
        // smaddl x21, w19, w17, x13           // ........................*......
        // str q2, [x8, #32]                   // ........................*......
        // mul w19, w19, w16                   // ........................*......
        // ldr q1, [x11, #32]                  // .........................*.....
        // asr x21, x21, #31                   // .........................*.....
        // ldr q2, [x6, #32]                   // .........................*.....
        // msub w19, w21, w14, w19             // .........................*.....
        // add v3.4S, v1.4S, v2.4S             // ..........................*....
        // add w21, w20, w22                   // ..........................*....
        // sub v1.4S, v1.4S, v2.4S             // ..........................*....
        // sub w20, w20, w22                   // ..........................*....
        // smaddl x17, w20, w17, x13           // ...........................*...
        // mul v2.4S, v1.4S, v0.S[0]           // ...........................*...
        // mul w16, w20, w16                   // ............................*..
        // sqrdmulh v0.4S, v1.4S, v0.S[1]      // ............................*..
        // asr x17, x17, #31                   // ............................*..
        // mls v2.4S, v0.4S, v28.4S            // .............................*.
        // msub w16, w17, w14, w16             // ............................*..
        // str q3, [x11, #32]                  // ...........................*...
        // stp w23, w21, [x11, #56]            // ...........................*...
        // str q2, [x6, #32]                   // .............................*.
        // stp w19, w16, [x6, #56]             // .............................*.

        slothy_zone2_end:
    add x5, x5, #64
    add x8, x8, #64
    add x11, x11, #64
    add x6, x6, #64
    add x7, x7, #32
    subs x10, x10, #64
    cbz x10, .Lwntt_forward_twin_next
.Lwntt_forward_twin_loop:

    // Advance the two mixed forward tiles through the same public group.
        slothy_zone3_begin:
                                              // Instructions:    121
                                              // Expected cycles: 30
                                              // Expected IPC:    4.03
                                              //
                                              // ----- cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|----
        ldp w21, w22, [x8, #48]               // *............................. // @slothy:reads=["ntt_x8_48", "ntt_x8_52"]
        ldp w19, w20, [x5, #48]               // *............................. // @slothy:reads=["ntt_x5_48", "ntt_x5_52"]
        ldr q1, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q2, [x8]                          // *............................. // @slothy:reads=["ntt_x8_0"]
        ldp w16, w17, [x7, #24]               // .*............................ // @slothy:reads=["ntt_x7_24", "ntt_x7_28"]
        ldr q0, [x7]                          // .*............................ // @slothy:reads=["ntt_x7_0"]
        add w23, w19, w21                     // .*............................
        sub w19, w19, w21                     // .*............................
        add v3.4S, v1.4S, v2.4S               // ..*...........................
        sub v1.4S, v1.4S, v2.4S               // ..*...........................
        smaddl x21, w19, w17, x13             // ..*...........................
        mul v2.4S, v1.4S, v0.S[0]             // ..*...........................
        mul w19, w19, w16                     // ...*..........................
        asr x21, x21, #31                     // ...*..........................
        sqrdmulh v1.4S, v1.4S, v0.S[1]        // ...*..........................
        msub w19, w21, w14, w19               // ...*..........................
        mls v2.4S, v1.4S, v28.4S              // ....*.........................
        add w21, w20, w22                     // ....*.........................
        str q3, [x5]                          // ....*......................... // @slothy:writes=["ntt_x5_0"]
        sub w20, w20, w22                     // ....*.........................
        str q2, [x8]                          // .....*........................ // @slothy:writes=["ntt_x8_0"]
        smaddl x22, w20, w17, x13             // .....*........................
        ldr q1, [x11]                         // .....*........................ // @slothy:reads=["ntt_x11_0"]
        mul w20, w20, w16                     // .....*........................
        ldr q2, [x6]                          // ......*....................... // @slothy:reads=["ntt_x6_0"]
        asr x22, x22, #31                     // ......*.......................
        msub w20, w22, w14, w20               // ......*.......................
        add v3.4S, v1.4S, v2.4S               // ......*.......................
        stp w23, w21, [x5, #48]               // .......*...................... // @slothy:writes=["ntt_x5_48", "ntt_x5_52"]
        sub v1.4S, v1.4S, v2.4S               // .......*......................
        stp w19, w20, [x8, #48]               // .......*...................... // @slothy:writes=["ntt_x8_48", "ntt_x8_52"]
        mul v2.4S, v1.4S, v0.S[0]             // .......*......................
        ldp w19, w20, [x5, #56]               // ........*..................... // @slothy:reads=["ntt_x5_56", "ntt_x5_60"]
        sqrdmulh v1.4S, v1.4S, v0.S[1]        // ........*.....................
        ldp w21, w22, [x8, #56]               // ........*..................... // @slothy:reads=["ntt_x8_56", "ntt_x8_60"]
        mls v2.4S, v1.4S, v28.4S              // ........*.....................
        add w23, w19, w21                     // .........*....................
        str q3, [x11]                         // .........*.................... // @slothy:writes=["ntt_x11_0"]
        sub w19, w19, w21                     // .........*....................
        smaddl x21, w19, w17, x13             // .........*....................
        str q2, [x6]                          // ..........*................... // @slothy:writes=["ntt_x6_0"]
        mul w19, w19, w16                     // ..........*...................
        ldr q1, [x5, #16]                     // ..........*................... // @slothy:reads=["ntt_x5_16"]
        asr x21, x21, #31                     // ..........*...................
        ldr q2, [x8, #16]                     // ...........*.................. // @slothy:reads=["ntt_x8_16"]
        msub w19, w21, w14, w19               // ...........*..................
        add v3.4S, v1.4S, v2.4S               // ...........*..................
        add w21, w20, w22                     // ...........*..................
        sub v1.4S, v1.4S, v2.4S               // ............*.................
        sub w20, w20, w22                     // ............*.................
        mul v2.4S, v1.4S, v0.S[2]             // ............*.................
        smaddl x22, w20, w17, x13             // ............*.................
        mul w20, w20, w16                     // .............*................
        sqrdmulh v1.4S, v1.4S, v0.S[3]        // .............*................
        asr x22, x22, #31                     // .............*................
        mls v2.4S, v1.4S, v28.4S              // .............*................
        stp w23, w21, [x5, #56]               // ..............*............... // @slothy:writes=["ntt_x5_56", "ntt_x5_60"]
        str q3, [x5, #16]                     // ..............*............... // @slothy:writes=["ntt_x5_16"]
        msub w20, w22, w14, w20               // ..............*...............
        ldr q1, [x11, #16]                    // ..............*............... // @slothy:reads=["ntt_x11_16"]
        ldp w21, w22, [x6, #48]               // ...............*.............. // @slothy:reads=["ntt_x6_48", "ntt_x6_52"]
        stp w19, w20, [x8, #56]               // ...............*.............. // @slothy:writes=["ntt_x8_56", "ntt_x8_60"]
        ldp w19, w20, [x11, #48]              // ...............*.............. // @slothy:reads=["ntt_x11_48", "ntt_x11_52"]
        str q2, [x8, #16]                     // ...............*.............. // @slothy:writes=["ntt_x8_16"]
        ldr q2, [x6, #16]                     // ................*............. // @slothy:reads=["ntt_x6_16"]
        add w23, w19, w21                     // ................*.............
        sub w19, w19, w21                     // ................*.............
        smaddl x21, w19, w17, x13             // ................*.............
        add v3.4S, v1.4S, v2.4S               // .................*............
        sub v1.4S, v1.4S, v2.4S               // .................*............
        mul v2.4S, v1.4S, v0.S[2]             // .................*............
        mul w19, w19, w16                     // .................*............
        sqrdmulh v0.4S, v1.4S, v0.S[3]        // ..................*...........
        asr x21, x21, #31                     // ..................*...........
        mls v2.4S, v0.4S, v28.4S              // ..................*...........
        msub w19, w21, w14, w19               // ..................*...........
        str q3, [x11, #16]                    // ...................*.......... // @slothy:writes=["ntt_x11_16"]
        add w21, w20, w22                     // ...................*..........
        str q2, [x6, #16]                     // ...................*.......... // @slothy:writes=["ntt_x6_16"]
        sub w20, w20, w22                     // ...................*..........
        smaddl x22, w20, w17, x13             // ....................*.........
        ldr q0, [x7, #16]                     // ....................*......... // @slothy:reads=["ntt_x7_16"]
        mul w20, w20, w16                     // ....................*.........
        ldr q1, [x5, #32]                     // ....................*......... // @slothy:reads=["ntt_x5_32"]
        asr x22, x22, #31                     // .....................*........
        ldr q2, [x8, #32]                     // .....................*........ // @slothy:reads=["ntt_x8_32"]
        msub w20, w22, w14, w20               // .....................*........
        add v3.4S, v1.4S, v2.4S               // .....................*........
        stp w23, w21, [x11, #48]              // ......................*....... // @slothy:writes=["ntt_x11_48", "ntt_x11_52"]
        sub v1.4S, v1.4S, v2.4S               // ......................*.......
        stp w19, w20, [x6, #48]               // ......................*....... // @slothy:writes=["ntt_x6_48", "ntt_x6_52"]
        mul v2.4S, v1.4S, v0.S[0]             // ......................*.......
        ldp w19, w20, [x11, #56]              // .......................*...... // @slothy:reads=["ntt_x11_56", "ntt_x11_60"]
        ldp w21, w22, [x6, #56]               // .......................*...... // @slothy:reads=["ntt_x6_56", "ntt_x6_60"]
        sqrdmulh v1.4S, v1.4S, v0.S[1]        // .......................*......
        add w23, w19, w21                     // .......................*......
        mls v2.4S, v1.4S, v28.4S              // ........................*.....
        sub w19, w19, w21                     // ........................*.....
        str q3, [x5, #32]                     // ........................*..... // @slothy:writes=["ntt_x5_32"]
        smaddl x21, w19, w17, x13             // ........................*.....
        str q2, [x8, #32]                     // .........................*.... // @slothy:writes=["ntt_x8_32"]
        mul w19, w19, w16                     // .........................*....
        ldr q1, [x11, #32]                    // .........................*.... // @slothy:reads=["ntt_x11_32"]
        asr x21, x21, #31                     // .........................*....
        ldr q2, [x6, #32]                     // ..........................*... // @slothy:reads=["ntt_x6_32"]
        msub w19, w21, w14, w19               // ..........................*...
        add w21, w20, w22                     // ..........................*...
        add v3.4S, v1.4S, v2.4S               // ..........................*...
        sub w20, w20, w22                     // ...........................*..
        sub v1.4S, v1.4S, v2.4S               // ...........................*..
        smaddl x17, w20, w17, x13             // ...........................*..
        str q3, [x11, #32]                    // ...........................*.. // @slothy:writes=["ntt_x11_32"]
        mul w16, w20, w16                     // ............................*.
        mul v2.4S, v1.4S, v0.S[0]             // ............................*.
        stp w23, w21, [x11, #56]              // ............................*. // @slothy:writes=["ntt_x11_56", "ntt_x11_60"]
        asr x17, x17, #31                     // ............................*.
        msub w16, w17, w14, w16               // .............................*
        sqrdmulh v0.4S, v1.4S, v0.S[1]        // .............................*
        stp w19, w16, [x6, #56]               // .............................* // @slothy:writes=["ntt_x6_56", "ntt_x6_60"]
        mls v2.4S, v0.4S, v28.4S              // .............................*
        str q2, [x6, #32]                     // ..............................* // @slothy:writes=["ntt_x6_32"]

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
        // add v3.4S, v1.4S, v2.4S             // ..*............................
        // sub w19, w19, w21                   // .*.............................
        // sub v1.4S, v1.4S, v2.4S             // ..*............................
        // smaddl x21, w19, w17, x13           // ..*............................
        // mul v2.4S, v1.4S, v0.S[0]           // ..*............................
        // mul w19, w19, w16                   // ...*...........................
        // asr x21, x21, #31                   // ...*...........................
        // sqrdmulh v1.4S, v1.4S, v0.S[1]      // ...*...........................
        // msub w19, w21, w14, w19             // ...*...........................
        // mls v2.4S, v1.4S, v28.4S            // ....*..........................
        // add w21, w20, w22                   // ....*..........................
        // str q3, [x5]                        // ....*..........................
        // sub w20, w20, w22                   // ....*..........................
        // str q2, [x8]                        // .....*.........................
        // smaddl x22, w20, w17, x13           // .....*.........................
        // ldr q1, [x11]                       // .....*.........................
        // mul w20, w20, w16                   // .....*.........................
        // ldr q2, [x6]                        // ......*........................
        // asr x22, x22, #31                   // ......*........................
        // msub w20, w22, w14, w20             // ......*........................
        // add v3.4S, v1.4S, v2.4S             // ......*........................
        // stp w23, w21, [x5, #48]             // .......*.......................
        // sub v1.4S, v1.4S, v2.4S             // .......*.......................
        // stp w19, w20, [x8, #48]             // .......*.......................
        // mul v2.4S, v1.4S, v0.S[0]           // .......*.......................
        // ldp w19, w20, [x5, #56]             // ........*......................
        // sqrdmulh v1.4S, v1.4S, v0.S[1]      // ........*......................
        // ldp w21, w22, [x8, #56]             // ........*......................
        // mls v2.4S, v1.4S, v28.4S            // ........*......................
        // add w23, w19, w21                   // .........*.....................
        // str q3, [x11]                       // .........*.....................
        // sub w19, w19, w21                   // .........*.....................
        // smaddl x21, w19, w17, x13           // .........*.....................
        // str q2, [x6]                        // ..........*....................
        // mul w19, w19, w16                   // ..........*....................
        // ldr q1, [x5, #16]                   // ..........*....................
        // asr x21, x21, #31                   // ..........*....................
        // ldr q2, [x8, #16]                   // ...........*...................
        // msub w19, w21, w14, w19             // ...........*...................
        // add v3.4S, v1.4S, v2.4S             // ...........*...................
        // add w21, w20, w22                   // ...........*...................
        // sub v1.4S, v1.4S, v2.4S             // ............*..................
        // sub w20, w20, w22                   // ............*..................
        // mul v2.4S, v1.4S, v0.S[2]           // ............*..................
        // smaddl x22, w20, w17, x13           // ............*..................
        // mul w20, w20, w16                   // .............*.................
        // sqrdmulh v1.4S, v1.4S, v0.S[3]      // .............*.................
        // asr x22, x22, #31                   // .............*.................
        // mls v2.4S, v1.4S, v28.4S            // .............*.................
        // msub w20, w22, w14, w20             // ..............*................
        // str q3, [x5, #16]                   // ..............*................
        // stp w23, w21, [x5, #56]             // ..............*................
        // str q2, [x8, #16]                   // ...............*...............
        // stp w19, w20, [x8, #56]             // ...............*...............
        // ldr q1, [x11, #16]                  // ..............*................
        // ldp w19, w20, [x11, #48]            // ...............*...............
        // ldr q2, [x6, #16]                   // ................*..............
        // ldp w21, w22, [x6, #48]             // ...............*...............
        // add v3.4S, v1.4S, v2.4S             // .................*.............
        // add w23, w19, w21                   // ................*..............
        // sub w19, w19, w21                   // ................*..............
        // sub v1.4S, v1.4S, v2.4S             // .................*.............
        // smaddl x21, w19, w17, x13           // ................*..............
        // mul v2.4S, v1.4S, v0.S[2]           // .................*.............
        // mul w19, w19, w16                   // .................*.............
        // sqrdmulh v0.4S, v1.4S, v0.S[3]      // ..................*............
        // asr x21, x21, #31                   // ..................*............
        // mls v2.4S, v0.4S, v28.4S            // ..................*............
        // msub w19, w21, w14, w19             // ..................*............
        // str q3, [x11, #16]                  // ...................*...........
        // add w21, w20, w22                   // ...................*...........
        // str q2, [x6, #16]                   // ...................*...........
        // sub w20, w20, w22                   // ...................*...........
        // smaddl x22, w20, w17, x13           // ....................*..........
        // ldr q0, [x7, #16]                   // ....................*..........
        // mul w20, w20, w16                   // ....................*..........
        // ldr q1, [x5, #32]                   // ....................*..........
        // asr x22, x22, #31                   // .....................*.........
        // ldr q2, [x8, #32]                   // .....................*.........
        // msub w20, w22, w14, w20             // .....................*.........
        // add v3.4S, v1.4S, v2.4S             // .....................*.........
        // stp w23, w21, [x11, #48]            // ......................*........
        // sub v1.4S, v1.4S, v2.4S             // ......................*........
        // stp w19, w20, [x6, #48]             // ......................*........
        // mul v2.4S, v1.4S, v0.S[0]           // ......................*........
        // ldp w19, w20, [x11, #56]            // .......................*.......
        // ldp w21, w22, [x6, #56]             // .......................*.......
        // sqrdmulh v1.4S, v1.4S, v0.S[1]      // .......................*.......
        // add w23, w19, w21                   // .......................*.......
        // mls v2.4S, v1.4S, v28.4S            // ........................*......
        // sub w19, w19, w21                   // ........................*......
        // str q3, [x5, #32]                   // ........................*......
        // smaddl x21, w19, w17, x13           // ........................*......
        // str q2, [x8, #32]                   // .........................*.....
        // mul w19, w19, w16                   // .........................*.....
        // ldr q1, [x11, #32]                  // .........................*.....
        // asr x21, x21, #31                   // .........................*.....
        // ldr q2, [x6, #32]                   // ..........................*....
        // msub w19, w21, w14, w19             // ..........................*....
        // add w21, w20, w22                   // ..........................*....
        // add v3.4S, v1.4S, v2.4S             // ..........................*....
        // sub w20, w20, w22                   // ...........................*...
        // sub v1.4S, v1.4S, v2.4S             // ...........................*...
        // smaddl x17, w20, w17, x13           // ...........................*...
        // mul v2.4S, v1.4S, v0.S[0]           // ............................*..
        // mul w16, w20, w16                   // ............................*..
        // sqrdmulh v0.4S, v1.4S, v0.S[1]      // .............................*.
        // asr x17, x17, #31                   // ............................*..
        // mls v2.4S, v0.4S, v28.4S            // .............................*.
        // msub w16, w17, w14, w16             // .............................*.
        // str q3, [x11, #32]                  // ...........................*...
        // stp w23, w21, [x11, #56]            // ............................*..
        // str q2, [x6, #32]                   // ..............................*
        // stp w19, w16, [x6, #56]             // .............................*.

        slothy_zone3_end:
    add x5, x5, #64
    add x8, x8, #64
    add x11, x11, #64
    add x6, x6, #64
    add x7, x7, #32
    subs x10, x10, #64
    b.ne .Lwntt_forward_twin_loop
.Lwntt_forward_twin_next:
    mov x5, x8
    sub x10, x6, x11
    mov x11, x6
    mov x6, x10
    subs x9, x9, #1
    b.ne .Lwntt_forward_twin_group
    ret
.Lwntt_forward_twin_reduced:
    mov x12, x7
.Lwntt_forward_twin_reduced_group:
    add x8, x5, x6
    mov x10, x6
    add x6, x11, x6
    mov x7, x12

    // Share the twiddles across A and B and reduce each leading unit product.
        slothy_zone4_begin:
                                              // Instructions:    155
                                              // Expected cycles: 38
                                              // Expected IPC:    4.08
                                              //
                                              // --------- cycle (expected) ---------->
                                              // 0                        25
                                              // |------------------------|------------
        ldr q2, [x8]                          // *..................................... // @slothy:reads=["ntt_x8_0"]
        ldp w19, w20, [x5, #48]               // *..................................... // @slothy:reads=["ntt_x5_48", "ntt_x5_52"]
        ldp w21, w22, [x8, #48]               // *..................................... // @slothy:reads=["ntt_x8_48", "ntt_x8_52"]
        ldr q1, [x5]                          // *..................................... // @slothy:reads=["ntt_x5_0"]
        ldp w16, w17, [x7, #24]               // .*.................................... // @slothy:reads=["ntt_x7_24", "ntt_x7_28"]
        ldr q0, [x7]                          // .*.................................... // @slothy:reads=["ntt_x7_0"]
        add w23, w19, w21                     // .*....................................
        sub w19, w19, w21                     // .*....................................
        add v3.4S, v1.4S, v2.4S               // ..*...................................
        smaddl x21, w19, w17, x13             // ..*...................................
        sub v1.4S, v1.4S, v2.4S               // ..*...................................
        mul w19, w19, w16                     // ..*...................................
        srshr v2.4S, v3.4S, #28               // ...*..................................
        asr x21, x21, #31                     // ...*..................................
        msub w19, w21, w14, w19               // ...*..................................
        add w21, w23, w15                     // ...*..................................
        mls v3.4S, v2.4S, v28.4S              // ....*.................................
        srshr v2.4S, v1.4S, #28               // ....*.................................
        asr w21, w21, #28                     // ....*.................................
        mls v1.4S, v2.4S, v28.4S              // ....*.................................
        msub w21, w21, w14, w23               // .....*................................
        add w23, w20, w22                     // .....*................................
        str q3, [x5]                          // .....*................................ // @slothy:writes=["ntt_x5_0"]
        sub w20, w20, w22                     // .....*................................
        str q1, [x8]                          // ......*............................... // @slothy:writes=["ntt_x8_0"]
        smaddl x22, w20, w17, x13             // ......*...............................
        mul w20, w20, w16                     // ......*...............................
        ldr q1, [x11]                         // ......*............................... // @slothy:reads=["ntt_x11_0"]
        asr x22, x22, #31                     // .......*..............................
        ldr q2, [x6]                          // .......*.............................. // @slothy:reads=["ntt_x6_0"]
        msub w20, w22, w14, w20               // .......*..............................
        add v3.4S, v1.4S, v2.4S               // .......*..............................
        add w22, w23, w15                     // ........*.............................
        asr w22, w22, #28                     // ........*.............................
        sub v1.4S, v1.4S, v2.4S               // ........*.............................
        msub w22, w22, w14, w23               // ........*.............................
        srshr v2.4S, v1.4S, #28               // .........*............................
        stp w21, w22, [x5, #48]               // .........*............................ // @slothy:writes=["ntt_x5_48", "ntt_x5_52"]
        mls v1.4S, v2.4S, v28.4S              // .........*............................
        stp w19, w20, [x8, #48]               // .........*............................ // @slothy:writes=["ntt_x8_48", "ntt_x8_52"]
        ldp w19, w20, [x5, #56]               // ..........*........................... // @slothy:reads=["ntt_x5_56", "ntt_x5_60"]
        srshr v2.4S, v3.4S, #28               // ..........*...........................
        ldp w21, w22, [x8, #56]               // ..........*........................... // @slothy:reads=["ntt_x8_56", "ntt_x8_60"]
        mls v3.4S, v2.4S, v28.4S              // ..........*...........................
        add w23, w19, w21                     // ...........*..........................
        str q3, [x11]                         // ...........*.......................... // @slothy:writes=["ntt_x11_0"]
        sub w19, w19, w21                     // ...........*..........................
        smaddl x21, w19, w17, x13             // ...........*..........................
        str q1, [x6]                          // ............*......................... // @slothy:writes=["ntt_x6_0"]
        mul w19, w19, w16                     // ............*.........................
        ldr q1, [x5, #16]                     // ............*......................... // @slothy:reads=["ntt_x5_16"]
        asr x21, x21, #31                     // ............*.........................
        msub w19, w21, w14, w19               // .............*........................
        ldr q2, [x8, #16]                     // .............*........................ // @slothy:reads=["ntt_x8_16"]
        add w21, w23, w15                     // .............*........................
        add v3.4S, v1.4S, v2.4S               // .............*........................
        asr w21, w21, #28                     // ..............*.......................
        sub v1.4S, v1.4S, v2.4S               // ..............*.......................
        msub w21, w21, w14, w23               // ..............*.......................
        add w23, w20, w22                     // ..............*.......................
        mul v2.4S, v1.4S, v0.S[2]             // ...............*......................
        sub w20, w20, w22                     // ...............*......................
        sqrdmulh v1.4S, v1.4S, v0.S[3]        // ...............*......................
        smaddl x22, w20, w17, x13             // ...............*......................
        mls v2.4S, v1.4S, v28.4S              // ................*.....................
        mul w20, w20, w16                     // ................*.....................
        asr x22, x22, #31                     // ................*.....................
        srshr v1.4S, v3.4S, #28               // ................*.....................
        msub w20, w22, w14, w20               // .................*....................
        mls v3.4S, v1.4S, v28.4S              // .................*....................
        add w22, w23, w15                     // .................*....................
        str q3, [x5, #16]                     // .................*.................... // @slothy:writes=["ntt_x5_16"]
        str q2, [x8, #16]                     // ..................*................... // @slothy:writes=["ntt_x8_16"]
        ldr q2, [x6, #16]                     // ..................*................... // @slothy:reads=["ntt_x6_16"]
        asr w22, w22, #28                     // ..................*...................
        ldr q1, [x11, #16]                    // ..................*................... // @slothy:reads=["ntt_x11_16"]
        stp w19, w20, [x8, #56]               // ...................*.................. // @slothy:writes=["ntt_x8_56", "ntt_x8_60"]
        msub w22, w22, w14, w23               // ...................*..................
        ldp w19, w20, [x11, #48]              // ...................*.................. // @slothy:reads=["ntt_x11_48", "ntt_x11_52"]
        stp w21, w22, [x5, #56]               // ...................*.................. // @slothy:writes=["ntt_x5_56", "ntt_x5_60"]
        ldp w21, w22, [x6, #48]               // ....................*................. // @slothy:reads=["ntt_x6_48", "ntt_x6_52"]
        add v3.4S, v1.4S, v2.4S               // ....................*.................
        sub v1.4S, v1.4S, v2.4S               // ....................*.................
        add w23, w19, w21                     // ....................*.................
        sub w19, w19, w21                     // .....................*................
        mul v2.4S, v1.4S, v0.S[2]             // .....................*................
        smaddl x21, w19, w17, x13             // .....................*................
        mul w19, w19, w16                     // .....................*................
        sqrdmulh v0.4S, v1.4S, v0.S[3]        // ......................*...............
        asr x21, x21, #31                     // ......................*...............
        mls v2.4S, v0.4S, v28.4S              // ......................*...............
        msub w19, w21, w14, w19               // ......................*...............
        srshr v0.4S, v3.4S, #28               // .......................*..............
        add w21, w23, w15                     // .......................*..............
        asr w21, w21, #28                     // .......................*..............
        mls v3.4S, v0.4S, v28.4S              // .......................*..............
        msub w21, w21, w14, w23               // ........................*.............
        str q3, [x11, #16]                    // ........................*............. // @slothy:writes=["ntt_x11_16"]
        add w23, w20, w22                     // ........................*.............
        str q2, [x6, #16]                     // ........................*............. // @slothy:writes=["ntt_x6_16"]
        sub w20, w20, w22                     // .........................*............
        smaddl x22, w20, w17, x13             // .........................*............
        ldr q0, [x7, #16]                     // .........................*............ // @slothy:reads=["ntt_x7_16"]
        mul w20, w20, w16                     // .........................*............
        ldr q1, [x5, #32]                     // ..........................*........... // @slothy:reads=["ntt_x5_32"]
        asr x22, x22, #31                     // ..........................*...........
        msub w20, w22, w14, w20               // ..........................*...........
        ldr q2, [x8, #32]                     // ..........................*........... // @slothy:reads=["ntt_x8_32"]
        add w22, w23, w15                     // ...........................*..........
        add v3.4S, v1.4S, v2.4S               // ...........................*..........
        asr w22, w22, #28                     // ...........................*..........
        sub v1.4S, v1.4S, v2.4S               // ...........................*..........
        msub w22, w22, w14, w23               // ............................*.........
        stp w21, w22, [x11, #48]              // ............................*......... // @slothy:writes=["ntt_x11_48", "ntt_x11_52"]
        mul v2.4S, v1.4S, v0.S[0]             // ............................*.........
        stp w19, w20, [x6, #48]               // ............................*......... // @slothy:writes=["ntt_x6_48", "ntt_x6_52"]
        sqrdmulh v1.4S, v1.4S, v0.S[1]        // .............................*........
        ldp w19, w20, [x11, #56]              // .............................*........ // @slothy:reads=["ntt_x11_56", "ntt_x11_60"]
        mls v2.4S, v1.4S, v28.4S              // .............................*........
        ldp w21, w22, [x6, #56]               // .............................*........ // @slothy:reads=["ntt_x6_56", "ntt_x6_60"]
        add w23, w19, w21                     // ..............................*.......
        srshr v1.4S, v3.4S, #28               // ..............................*.......
        sub w19, w19, w21                     // ..............................*.......
        mls v3.4S, v1.4S, v28.4S              // ..............................*.......
        smaddl x21, w19, w17, x13             // ...............................*......
        str q3, [x5, #32]                     // ...............................*...... // @slothy:writes=["ntt_x5_32"]
        mul w19, w19, w16                     // ...............................*......
        asr x21, x21, #31                     // ...............................*......
        str q2, [x8, #32]                     // ................................*..... // @slothy:writes=["ntt_x8_32"]
        msub w19, w21, w14, w19               // ................................*.....
        ldr q1, [x11, #32]                    // ................................*..... // @slothy:reads=["ntt_x11_32"]
        add w21, w23, w15                     // ................................*.....
        ldr q2, [x6, #32]                     // .................................*.... // @slothy:reads=["ntt_x6_32"]
        asr w21, w21, #28                     // .................................*....
        msub w21, w21, w14, w23               // .................................*....
        add v3.4S, v1.4S, v2.4S               // .................................*....
        add w23, w20, w22                     // ..................................*...
        sub v1.4S, v1.4S, v2.4S               // ..................................*...
        sub w20, w20, w22                     // ..................................*...
        mul v2.4S, v1.4S, v0.S[0]             // ..................................*...
        smaddl x17, w20, w17, x13             // ...................................*..
        sqrdmulh v0.4S, v1.4S, v0.S[1]        // ...................................*..
        mul w16, w20, w16                     // ...................................*..
        asr x17, x17, #31                     // ...................................*..
        msub w16, w17, w14, w16               // ....................................*.
        add w17, w23, w15                     // ....................................*.
        asr w17, w17, #28                     // ....................................*.
        mls v2.4S, v0.4S, v28.4S              // ....................................*.
        srshr v0.4S, v3.4S, #28               // .....................................*
        msub w17, w17, w14, w23               // .....................................*
        stp w19, w16, [x6, #56]               // .....................................* // @slothy:writes=["ntt_x6_56", "ntt_x6_60"]
        mls v3.4S, v0.4S, v28.4S              // .....................................*
        stp w21, w17, [x11, #56]              // ......................................* // @slothy:writes=["ntt_x11_56", "ntt_x11_60"]
        str q2, [x6, #32]                     // ......................................* // @slothy:writes=["ntt_x6_32"]
        str q3, [x11, #32]                    // ......................................* // @slothy:writes=["ntt_x11_32"]

                                               // ---------- cycle (expected) ---------->
                                               // 0                        25
                                               // |------------------------|-------------
        // ldp w16, w17, [x7, #24]             // .*.....................................
        // ldr q0, [x7]                        // .*.....................................
        // ldp w19, w20, [x5, #48]             // *......................................
        // ldr q1, [x5]                        // *......................................
        // ldp w21, w22, [x8, #48]             // *......................................
        // add w23, w19, w21                   // .*.....................................
        // ldr q2, [x8]                        // *......................................
        // sub w19, w19, w21                   // .*.....................................
        // add v3.4S, v1.4S, v2.4S             // ..*....................................
        // smaddl x21, w19, w17, x13           // ..*....................................
        // sub v1.4S, v1.4S, v2.4S             // ..*....................................
        // mul w19, w19, w16                   // ..*....................................
        // asr x21, x21, #31                   // ...*...................................
        // srshr v2.4S, v1.4S, #28             // ....*..................................
        // msub w19, w21, w14, w19             // ...*...................................
        // mls v1.4S, v2.4S, v28.4S            // ....*..................................
        // add w21, w23, w15                   // ...*...................................
        // srshr v2.4S, v3.4S, #28             // ...*...................................
        // asr w21, w21, #28                   // ....*..................................
        // msub w21, w21, w14, w23             // .....*.................................
        // mls v3.4S, v2.4S, v28.4S            // ....*..................................
        // add w23, w20, w22                   // .....*.................................
        // str q3, [x5]                        // .....*.................................
        // sub w20, w20, w22                   // .....*.................................
        // str q1, [x8]                        // ......*................................
        // smaddl x22, w20, w17, x13           // ......*................................
        // mul w20, w20, w16                   // ......*................................
        // ldr q1, [x11]                       // ......*................................
        // asr x22, x22, #31                   // .......*...............................
        // ldr q2, [x6]                        // .......*...............................
        // msub w20, w22, w14, w20             // .......*...............................
        // add v3.4S, v1.4S, v2.4S             // .......*...............................
        // add w22, w23, w15                   // ........*..............................
        // asr w22, w22, #28                   // ........*..............................
        // sub v1.4S, v1.4S, v2.4S             // ........*..............................
        // msub w22, w22, w14, w23             // ........*..............................
        // srshr v2.4S, v1.4S, #28             // .........*.............................
        // stp w21, w22, [x5, #48]             // .........*.............................
        // mls v1.4S, v2.4S, v28.4S            // .........*.............................
        // stp w19, w20, [x8, #48]             // .........*.............................
        // ldp w19, w20, [x5, #56]             // ..........*............................
        // srshr v2.4S, v3.4S, #28             // ..........*............................
        // ldp w21, w22, [x8, #56]             // ..........*............................
        // mls v3.4S, v2.4S, v28.4S            // ..........*............................
        // add w23, w19, w21                   // ...........*...........................
        // str q3, [x11]                       // ...........*...........................
        // sub w19, w19, w21                   // ...........*...........................
        // smaddl x21, w19, w17, x13           // ...........*...........................
        // str q1, [x6]                        // ............*..........................
        // mul w19, w19, w16                   // ............*..........................
        // ldr q1, [x5, #16]                   // ............*..........................
        // asr x21, x21, #31                   // ............*..........................
        // msub w19, w21, w14, w19             // .............*.........................
        // ldr q2, [x8, #16]                   // .............*.........................
        // add w21, w23, w15                   // .............*.........................
        // add v3.4S, v1.4S, v2.4S             // .............*.........................
        // asr w21, w21, #28                   // ..............*........................
        // sub v1.4S, v1.4S, v2.4S             // ..............*........................
        // msub w21, w21, w14, w23             // ..............*........................
        // add w23, w20, w22                   // ..............*........................
        // mul v2.4S, v1.4S, v0.S[2]           // ...............*.......................
        // sub w20, w20, w22                   // ...............*.......................
        // sqrdmulh v1.4S, v1.4S, v0.S[3]      // ...............*.......................
        // smaddl x22, w20, w17, x13           // ...............*.......................
        // mls v2.4S, v1.4S, v28.4S            // ................*......................
        // mul w20, w20, w16                   // ................*......................
        // asr x22, x22, #31                   // ................*......................
        // srshr v1.4S, v3.4S, #28             // ................*......................
        // msub w20, w22, w14, w20             // .................*.....................
        // mls v3.4S, v1.4S, v28.4S            // .................*.....................
        // add w22, w23, w15                   // .................*.....................
        // str q3, [x5, #16]                   // .................*.....................
        // asr w22, w22, #28                   // ..................*....................
        // msub w22, w22, w14, w23             // ...................*...................
        // str q2, [x8, #16]                   // ..................*....................
        // stp w21, w22, [x5, #56]             // ...................*...................
        // ldr q1, [x11, #16]                  // ..................*....................
        // stp w19, w20, [x8, #56]             // ...................*...................
        // ldr q2, [x6, #16]                   // ..................*....................
        // ldp w19, w20, [x11, #48]            // ...................*...................
        // ldp w21, w22, [x6, #48]             // ....................*..................
        // add v3.4S, v1.4S, v2.4S             // ....................*..................
        // add w23, w19, w21                   // ....................*..................
        // sub v1.4S, v1.4S, v2.4S             // ....................*..................
        // sub w19, w19, w21                   // .....................*.................
        // mul v2.4S, v1.4S, v0.S[2]           // .....................*.................
        // smaddl x21, w19, w17, x13           // .....................*.................
        // mul w19, w19, w16                   // .....................*.................
        // sqrdmulh v0.4S, v1.4S, v0.S[3]      // ......................*................
        // asr x21, x21, #31                   // ......................*................
        // mls v2.4S, v0.4S, v28.4S            // ......................*................
        // msub w19, w21, w14, w19             // ......................*................
        // srshr v0.4S, v3.4S, #28             // .......................*...............
        // add w21, w23, w15                   // .......................*...............
        // asr w21, w21, #28                   // .......................*...............
        // mls v3.4S, v0.4S, v28.4S            // .......................*...............
        // msub w21, w21, w14, w23             // ........................*..............
        // str q3, [x11, #16]                  // ........................*..............
        // add w23, w20, w22                   // ........................*..............
        // str q2, [x6, #16]                   // ........................*..............
        // sub w20, w20, w22                   // .........................*.............
        // smaddl x22, w20, w17, x13           // .........................*.............
        // ldr q0, [x7, #16]                   // .........................*.............
        // mul w20, w20, w16                   // .........................*.............
        // ldr q1, [x5, #32]                   // ..........................*............
        // asr x22, x22, #31                   // ..........................*............
        // msub w20, w22, w14, w20             // ..........................*............
        // ldr q2, [x8, #32]                   // ..........................*............
        // add w22, w23, w15                   // ...........................*...........
        // add v3.4S, v1.4S, v2.4S             // ...........................*...........
        // asr w22, w22, #28                   // ...........................*...........
        // sub v1.4S, v1.4S, v2.4S             // ...........................*...........
        // msub w22, w22, w14, w23             // ............................*..........
        // stp w21, w22, [x11, #48]            // ............................*..........
        // mul v2.4S, v1.4S, v0.S[0]           // ............................*..........
        // stp w19, w20, [x6, #48]             // ............................*..........
        // sqrdmulh v1.4S, v1.4S, v0.S[1]      // .............................*.........
        // ldp w19, w20, [x11, #56]            // .............................*.........
        // mls v2.4S, v1.4S, v28.4S            // .............................*.........
        // ldp w21, w22, [x6, #56]             // .............................*.........
        // add w23, w19, w21                   // ..............................*........
        // srshr v1.4S, v3.4S, #28             // ..............................*........
        // sub w19, w19, w21                   // ..............................*........
        // mls v3.4S, v1.4S, v28.4S            // ..............................*........
        // smaddl x21, w19, w17, x13           // ...............................*.......
        // str q3, [x5, #32]                   // ...............................*.......
        // mul w19, w19, w16                   // ...............................*.......
        // asr x21, x21, #31                   // ...............................*.......
        // str q2, [x8, #32]                   // ................................*......
        // msub w19, w21, w14, w19             // ................................*......
        // ldr q1, [x11, #32]                  // ................................*......
        // add w21, w23, w15                   // ................................*......
        // ldr q2, [x6, #32]                   // .................................*.....
        // asr w21, w21, #28                   // .................................*.....
        // msub w21, w21, w14, w23             // .................................*.....
        // add v3.4S, v1.4S, v2.4S             // .................................*.....
        // add w23, w20, w22                   // ..................................*....
        // sub v1.4S, v1.4S, v2.4S             // ..................................*....
        // sub w20, w20, w22                   // ..................................*....
        // mul v2.4S, v1.4S, v0.S[0]           // ..................................*....
        // smaddl x17, w20, w17, x13           // ...................................*...
        // mul w16, w20, w16                   // ...................................*...
        // sqrdmulh v0.4S, v1.4S, v0.S[1]      // ...................................*...
        // asr x17, x17, #31                   // ...................................*...
        // mls v2.4S, v0.4S, v28.4S            // ....................................*..
        // msub w16, w17, w14, w16             // ....................................*..
        // srshr v0.4S, v3.4S, #28             // .....................................*.
        // add w17, w23, w15                   // ....................................*..
        // asr w17, w17, #28                   // ....................................*..
        // mls v3.4S, v0.4S, v28.4S            // .....................................*.
        // msub w17, w17, w14, w23             // .....................................*.
        // str q3, [x11, #32]                  // ......................................*
        // stp w21, w17, [x11, #56]            // ......................................*
        // str q2, [x6, #32]                   // ......................................*
        // stp w19, w16, [x6, #56]             // .....................................*.

        slothy_zone4_end:
    add x5, x5, #64
    add x8, x8, #64
    add x11, x11, #64
    add x6, x6, #64
    add x7, x7, #32
    subs x10, x10, #64
    cbz x10, .Lwntt_forward_twin_reduced_next
.Lwntt_forward_twin_reduced_loop:

    // Advance the two mixed forward tiles through the same public group.
        slothy_zone5_begin:
                                              // Instructions:    157
                                              // Expected cycles: 39
                                              // Expected IPC:    4.03
                                              //
                                              // ---------- cycle (expected) ---------->
                                              // 0                        25
                                              // |------------------------|-------------
        ldr q2, [x8]                          // *...................................... // @slothy:reads=["ntt_x8_0"]
        ldr q1, [x5]                          // *...................................... // @slothy:reads=["ntt_x5_0"]
        ldp w16, w17, [x7, #24]               // *...................................... // @slothy:reads=["ntt_x7_24", "ntt_x7_28"]
        ldr q0, [x7]                          // *...................................... // @slothy:reads=["ntt_x7_0"]
        ldp w19, w20, [x5, #48]               // .*..................................... // @slothy:reads=["ntt_x5_48", "ntt_x5_52"]
        ldp w21, w22, [x8, #48]               // .*..................................... // @slothy:reads=["ntt_x8_48", "ntt_x8_52"]
        add v3.4S, v1.4S, v2.4S               // .*.....................................
        sub v1.4S, v1.4S, v2.4S               // .*.....................................
        mul v2.4S, v1.4S, v0.S[0]             // ..*....................................
        add w23, w19, w21                     // ..*....................................
        sub w19, w19, w21                     // ..*....................................
        smaddl x21, w19, w17, x13             // ..*....................................
        sqrdmulh v1.4S, v1.4S, v0.S[1]        // ...*...................................
        mul w19, w19, w16                     // ...*...................................
        asr x21, x21, #31                     // ...*...................................
        msub w19, w21, w14, w19               // ...*...................................
        add w21, w23, w15                     // ....*..................................
        asr w21, w21, #28                     // ....*..................................
        msub w21, w21, w14, w23               // ....*..................................
        mls v2.4S, v1.4S, v28.4S              // ....*..................................
        srshr v1.4S, v3.4S, #28               // .....*.................................
        add w23, w20, w22                     // .....*.................................
        mls v3.4S, v1.4S, v28.4S              // .....*.................................
        sub w20, w20, w22                     // .....*.................................
        str q3, [x5]                          // ......*................................ // @slothy:writes=["ntt_x5_0"]
        smaddl x22, w20, w17, x13             // ......*................................
        str q2, [x8]                          // ......*................................ // @slothy:writes=["ntt_x8_0"]
        mul w20, w20, w16                     // ......*................................
        asr x22, x22, #31                     // .......*...............................
        ldr q1, [x11]                         // .......*............................... // @slothy:reads=["ntt_x11_0"]
        msub w20, w22, w14, w20               // .......*...............................
        ldr q2, [x6]                          // .......*............................... // @slothy:reads=["ntt_x6_0"]
        add w22, w23, w15                     // ........*..............................
        add v3.4S, v1.4S, v2.4S               // ........*..............................
        asr w22, w22, #28                     // ........*..............................
        sub v1.4S, v1.4S, v2.4S               // ........*..............................
        msub w22, w22, w14, w23               // .........*.............................
        stp w21, w22, [x5, #48]               // .........*............................. // @slothy:writes=["ntt_x5_48", "ntt_x5_52"]
        mul v2.4S, v1.4S, v0.S[0]             // .........*.............................
        stp w19, w20, [x8, #48]               // .........*............................. // @slothy:writes=["ntt_x8_48", "ntt_x8_52"]
        sqrdmulh v1.4S, v1.4S, v0.S[1]        // ..........*............................
        ldp w19, w20, [x5, #56]               // ..........*............................ // @slothy:reads=["ntt_x5_56", "ntt_x5_60"]
        mls v2.4S, v1.4S, v28.4S              // ..........*............................
        ldp w21, w22, [x8, #56]               // ..........*............................ // @slothy:reads=["ntt_x8_56", "ntt_x8_60"]
        add w23, w19, w21                     // ...........*...........................
        srshr v1.4S, v3.4S, #28               // ...........*...........................
        sub w19, w19, w21                     // ...........*...........................
        mls v3.4S, v1.4S, v28.4S              // ...........*...........................
        smaddl x21, w19, w17, x13             // ............*..........................
        str q3, [x11]                         // ............*.......................... // @slothy:writes=["ntt_x11_0"]
        mul w19, w19, w16                     // ............*..........................
        asr x21, x21, #31                     // ............*..........................
        str q2, [x6]                          // .............*......................... // @slothy:writes=["ntt_x6_0"]
        msub w19, w21, w14, w19               // .............*.........................
        ldr q1, [x5, #16]                     // .............*......................... // @slothy:reads=["ntt_x5_16"]
        add w21, w23, w15                     // .............*.........................
        ldr q2, [x8, #16]                     // ..............*........................ // @slothy:reads=["ntt_x8_16"]
        asr w21, w21, #28                     // ..............*........................
        msub w21, w21, w14, w23               // ..............*........................
        add v3.4S, v1.4S, v2.4S               // ..............*........................
        add w23, w20, w22                     // ...............*.......................
        sub v1.4S, v1.4S, v2.4S               // ...............*.......................
        sub w20, w20, w22                     // ...............*.......................
        mul v2.4S, v1.4S, v0.S[2]             // ...............*.......................
        smaddl x22, w20, w17, x13             // ................*......................
        sqrdmulh v1.4S, v1.4S, v0.S[3]        // ................*......................
        mul w20, w20, w16                     // ................*......................
        asr x22, x22, #31                     // ................*......................
        mls v2.4S, v1.4S, v28.4S              // .................*.....................
        msub w20, w22, w14, w20               // .................*.....................
        srshr v1.4S, v3.4S, #28               // .................*.....................
        add w22, w23, w15                     // .................*.....................
        mls v3.4S, v1.4S, v28.4S              // ..................*....................
        ldr q1, [x11, #16]                    // ..................*.................... // @slothy:reads=["ntt_x11_16"]
        asr w22, w22, #28                     // ..................*....................
        str q2, [x8, #16]                     // ..................*.................... // @slothy:writes=["ntt_x8_16"]
        stp w19, w20, [x8, #56]               // ...................*................... // @slothy:writes=["ntt_x8_56", "ntt_x8_60"]
        msub w22, w22, w14, w23               // ...................*...................
        ldp w19, w20, [x11, #48]              // ...................*................... // @slothy:reads=["ntt_x11_48", "ntt_x11_52"]
        ldr q2, [x6, #16]                     // ...................*................... // @slothy:reads=["ntt_x6_16"]
        stp w21, w22, [x5, #56]               // ....................*.................. // @slothy:writes=["ntt_x5_56", "ntt_x5_60"]
        ldp w21, w22, [x6, #48]               // ....................*.................. // @slothy:reads=["ntt_x6_48", "ntt_x6_52"]
        str q3, [x5, #16]                     // ....................*.................. // @slothy:writes=["ntt_x5_16"]
        add v3.4S, v1.4S, v2.4S               // ....................*..................
        sub v1.4S, v1.4S, v2.4S               // .....................*.................
        add w23, w19, w21                     // .....................*.................
        sub w19, w19, w21                     // .....................*.................
        smaddl x21, w19, w17, x13             // .....................*.................
        mul v2.4S, v1.4S, v0.S[2]             // ......................*................
        mul w19, w19, w16                     // ......................*................
        asr x21, x21, #31                     // ......................*................
        sqrdmulh v0.4S, v1.4S, v0.S[3]        // ......................*................
        msub w19, w21, w14, w19               // .......................*...............
        mls v2.4S, v0.4S, v28.4S              // .......................*...............
        add w21, w23, w15                     // .......................*...............
        srshr v0.4S, v3.4S, #28               // .......................*...............
        asr w21, w21, #28                     // ........................*..............
        msub w21, w21, w14, w23               // ........................*..............
        mls v3.4S, v0.4S, v28.4S              // ........................*..............
        add w23, w20, w22                     // ........................*..............
        str q3, [x11, #16]                    // .........................*............. // @slothy:writes=["ntt_x11_16"]
        sub w20, w20, w22                     // .........................*.............
        str q2, [x6, #16]                     // .........................*............. // @slothy:writes=["ntt_x6_16"]
        smaddl x22, w20, w17, x13             // .........................*.............
        mul w20, w20, w16                     // ..........................*............
        ldr q0, [x7, #16]                     // ..........................*............ // @slothy:reads=["ntt_x7_16"]
        asr x22, x22, #31                     // ..........................*............
        ldr q1, [x5, #32]                     // ..........................*............ // @slothy:reads=["ntt_x5_32"]
        msub w20, w22, w14, w20               // ...........................*...........
        ldr q2, [x8, #32]                     // ...........................*........... // @slothy:reads=["ntt_x8_32"]
        add w22, w23, w15                     // ...........................*...........
        asr w22, w22, #28                     // ...........................*...........
        add v3.4S, v1.4S, v2.4S               // ............................*..........
        msub w22, w22, w14, w23               // ............................*..........
        sub v1.4S, v1.4S, v2.4S               // ............................*..........
        stp w21, w22, [x11, #48]              // ............................*.......... // @slothy:writes=["ntt_x11_48", "ntt_x11_52"]
        mul v2.4S, v1.4S, v0.S[0]             // .............................*.........
        stp w19, w20, [x6, #48]               // .............................*......... // @slothy:writes=["ntt_x6_48", "ntt_x6_52"]
        ldp w19, w20, [x11, #56]              // .............................*......... // @slothy:reads=["ntt_x11_56", "ntt_x11_60"]
        sqrdmulh v1.4S, v1.4S, v0.S[1]        // .............................*.........
        ldp w21, w22, [x6, #56]               // ..............................*........ // @slothy:reads=["ntt_x6_56", "ntt_x6_60"]
        mls v2.4S, v1.4S, v28.4S              // ..............................*........
        add w23, w19, w21                     // ..............................*........
        srshr v1.4S, v3.4S, #28               // ..............................*........
        sub w19, w19, w21                     // ...............................*.......
        mls v3.4S, v1.4S, v28.4S              // ...............................*.......
        smaddl x21, w19, w17, x13             // ...............................*.......
        mul w19, w19, w16                     // ...............................*.......
        str q3, [x5, #32]                     // ................................*...... // @slothy:writes=["ntt_x5_32"]
        asr x21, x21, #31                     // ................................*......
        str q2, [x8, #32]                     // ................................*...... // @slothy:writes=["ntt_x8_32"]
        msub w19, w21, w14, w19               // ................................*......
        ldr q1, [x11, #32]                    // .................................*..... // @slothy:reads=["ntt_x11_32"]
        add w21, w23, w15                     // .................................*.....
        asr w21, w21, #28                     // .................................*.....
        ldr q2, [x6, #32]                     // .................................*..... // @slothy:reads=["ntt_x6_32"]
        msub w21, w21, w14, w23               // ..................................*....
        add v3.4S, v1.4S, v2.4S               // ..................................*....
        add w23, w20, w22                     // ..................................*....
        sub v1.4S, v1.4S, v2.4S               // ..................................*....
        sub w20, w20, w22                     // ...................................*...
        smaddl x17, w20, w17, x13             // ...................................*...
        mul v2.4S, v1.4S, v0.S[0]             // ...................................*...
        mul w16, w20, w16                     // ...................................*...
        asr x17, x17, #31                     // ....................................*..
        sqrdmulh v0.4S, v1.4S, v0.S[1]        // ....................................*..
        msub w16, w17, w14, w16               // ....................................*..
        add w17, w23, w15                     // ....................................*..
        asr w17, w17, #28                     // .....................................*.
        stp w19, w16, [x6, #56]               // .....................................*. // @slothy:writes=["ntt_x6_56", "ntt_x6_60"]
        msub w17, w17, w14, w23               // .....................................*.
        mls v2.4S, v0.4S, v28.4S              // .....................................*.
        srshr v0.4S, v3.4S, #28               // ......................................*
        stp w21, w17, [x11, #56]              // ......................................* // @slothy:writes=["ntt_x11_56", "ntt_x11_60"]
        mls v3.4S, v0.4S, v28.4S              // ......................................*
        str q2, [x6, #32]                     // ......................................* // @slothy:writes=["ntt_x6_32"]
        str q3, [x11, #32]                    // .......................................* // @slothy:writes=["ntt_x11_32"]

                                               // ---------- cycle (expected) ----------->
                                               // 0                        25
                                               // |------------------------|--------------
        // ldp w16, w17, [x7, #24]             // *.......................................
        // ldr q0, [x7]                        // *.......................................
        // ldp w19, w20, [x5, #48]             // .*......................................
        // ldr q1, [x5]                        // *.......................................
        // ldp w21, w22, [x8, #48]             // .*......................................
        // ldr q2, [x8]                        // *.......................................
        // add w23, w19, w21                   // ..*.....................................
        // sub w19, w19, w21                   // ..*.....................................
        // add v3.4S, v1.4S, v2.4S             // .*......................................
        // smaddl x21, w19, w17, x13           // ..*.....................................
        // sub v1.4S, v1.4S, v2.4S             // .*......................................
        // mul w19, w19, w16                   // ...*....................................
        // mul v2.4S, v1.4S, v0.S[0]           // ..*.....................................
        // asr x21, x21, #31                   // ...*....................................
        // msub w19, w21, w14, w19             // ...*....................................
        // sqrdmulh v1.4S, v1.4S, v0.S[1]      // ...*....................................
        // add w21, w23, w15                   // ....*...................................
        // mls v2.4S, v1.4S, v28.4S            // ....*...................................
        // asr w21, w21, #28                   // ....*...................................
        // srshr v1.4S, v3.4S, #28             // .....*..................................
        // msub w21, w21, w14, w23             // ....*...................................
        // add w23, w20, w22                   // .....*..................................
        // mls v3.4S, v1.4S, v28.4S            // .....*..................................
        // sub w20, w20, w22                   // .....*..................................
        // str q3, [x5]                        // ......*.................................
        // smaddl x22, w20, w17, x13           // ......*.................................
        // str q2, [x8]                        // ......*.................................
        // mul w20, w20, w16                   // ......*.................................
        // asr x22, x22, #31                   // .......*................................
        // ldr q1, [x11]                       // .......*................................
        // msub w20, w22, w14, w20             // .......*................................
        // ldr q2, [x6]                        // .......*................................
        // add w22, w23, w15                   // ........*...............................
        // add v3.4S, v1.4S, v2.4S             // ........*...............................
        // asr w22, w22, #28                   // ........*...............................
        // sub v1.4S, v1.4S, v2.4S             // ........*...............................
        // msub w22, w22, w14, w23             // .........*..............................
        // stp w21, w22, [x5, #48]             // .........*..............................
        // mul v2.4S, v1.4S, v0.S[0]           // .........*..............................
        // stp w19, w20, [x8, #48]             // .........*..............................
        // sqrdmulh v1.4S, v1.4S, v0.S[1]      // ..........*.............................
        // ldp w19, w20, [x5, #56]             // ..........*.............................
        // mls v2.4S, v1.4S, v28.4S            // ..........*.............................
        // ldp w21, w22, [x8, #56]             // ..........*.............................
        // add w23, w19, w21                   // ...........*............................
        // srshr v1.4S, v3.4S, #28             // ...........*............................
        // sub w19, w19, w21                   // ...........*............................
        // mls v3.4S, v1.4S, v28.4S            // ...........*............................
        // smaddl x21, w19, w17, x13           // ............*...........................
        // str q3, [x11]                       // ............*...........................
        // mul w19, w19, w16                   // ............*...........................
        // asr x21, x21, #31                   // ............*...........................
        // str q2, [x6]                        // .............*..........................
        // msub w19, w21, w14, w19             // .............*..........................
        // ldr q1, [x5, #16]                   // .............*..........................
        // add w21, w23, w15                   // .............*..........................
        // ldr q2, [x8, #16]                   // ..............*.........................
        // asr w21, w21, #28                   // ..............*.........................
        // msub w21, w21, w14, w23             // ..............*.........................
        // add v3.4S, v1.4S, v2.4S             // ..............*.........................
        // add w23, w20, w22                   // ...............*........................
        // sub v1.4S, v1.4S, v2.4S             // ...............*........................
        // sub w20, w20, w22                   // ...............*........................
        // mul v2.4S, v1.4S, v0.S[2]           // ...............*........................
        // smaddl x22, w20, w17, x13           // ................*.......................
        // sqrdmulh v1.4S, v1.4S, v0.S[3]      // ................*.......................
        // mul w20, w20, w16                   // ................*.......................
        // asr x22, x22, #31                   // ................*.......................
        // mls v2.4S, v1.4S, v28.4S            // .................*......................
        // msub w20, w22, w14, w20             // .................*......................
        // srshr v1.4S, v3.4S, #28             // .................*......................
        // add w22, w23, w15                   // .................*......................
        // mls v3.4S, v1.4S, v28.4S            // ..................*.....................
        // asr w22, w22, #28                   // ..................*.....................
        // msub w22, w22, w14, w23             // ...................*....................
        // str q3, [x5, #16]                   // ....................*...................
        // stp w21, w22, [x5, #56]             // ....................*...................
        // str q2, [x8, #16]                   // ..................*.....................
        // stp w19, w20, [x8, #56]             // ...................*....................
        // ldr q1, [x11, #16]                  // ..................*.....................
        // ldp w19, w20, [x11, #48]            // ...................*....................
        // ldp w21, w22, [x6, #48]             // ....................*...................
        // ldr q2, [x6, #16]                   // ...................*....................
        // add w23, w19, w21                   // .....................*..................
        // add v3.4S, v1.4S, v2.4S             // ....................*...................
        // sub w19, w19, w21                   // .....................*..................
        // sub v1.4S, v1.4S, v2.4S             // .....................*..................
        // smaddl x21, w19, w17, x13           // .....................*..................
        // mul w19, w19, w16                   // ......................*.................
        // mul v2.4S, v1.4S, v0.S[2]           // ......................*.................
        // asr x21, x21, #31                   // ......................*.................
        // sqrdmulh v0.4S, v1.4S, v0.S[3]      // ......................*.................
        // msub w19, w21, w14, w19             // .......................*................
        // mls v2.4S, v0.4S, v28.4S            // .......................*................
        // add w21, w23, w15                   // .......................*................
        // srshr v0.4S, v3.4S, #28             // .......................*................
        // asr w21, w21, #28                   // ........................*...............
        // msub w21, w21, w14, w23             // ........................*...............
        // mls v3.4S, v0.4S, v28.4S            // ........................*...............
        // add w23, w20, w22                   // ........................*...............
        // str q3, [x11, #16]                  // .........................*..............
        // sub w20, w20, w22                   // .........................*..............
        // str q2, [x6, #16]                   // .........................*..............
        // smaddl x22, w20, w17, x13           // .........................*..............
        // mul w20, w20, w16                   // ..........................*.............
        // ldr q0, [x7, #16]                   // ..........................*.............
        // asr x22, x22, #31                   // ..........................*.............
        // ldr q1, [x5, #32]                   // ..........................*.............
        // msub w20, w22, w14, w20             // ...........................*............
        // ldr q2, [x8, #32]                   // ...........................*............
        // add w22, w23, w15                   // ...........................*............
        // asr w22, w22, #28                   // ...........................*............
        // add v3.4S, v1.4S, v2.4S             // ............................*...........
        // msub w22, w22, w14, w23             // ............................*...........
        // sub v1.4S, v1.4S, v2.4S             // ............................*...........
        // stp w21, w22, [x11, #48]            // ............................*...........
        // mul v2.4S, v1.4S, v0.S[0]           // .............................*..........
        // stp w19, w20, [x6, #48]             // .............................*..........
        // ldp w19, w20, [x11, #56]            // .............................*..........
        // sqrdmulh v1.4S, v1.4S, v0.S[1]      // .............................*..........
        // ldp w21, w22, [x6, #56]             // ..............................*.........
        // mls v2.4S, v1.4S, v28.4S            // ..............................*.........
        // add w23, w19, w21                   // ..............................*.........
        // srshr v1.4S, v3.4S, #28             // ..............................*.........
        // sub w19, w19, w21                   // ...............................*........
        // mls v3.4S, v1.4S, v28.4S            // ...............................*........
        // smaddl x21, w19, w17, x13           // ...............................*........
        // mul w19, w19, w16                   // ...............................*........
        // str q3, [x5, #32]                   // ................................*.......
        // asr x21, x21, #31                   // ................................*.......
        // str q2, [x8, #32]                   // ................................*.......
        // msub w19, w21, w14, w19             // ................................*.......
        // ldr q1, [x11, #32]                  // .................................*......
        // add w21, w23, w15                   // .................................*......
        // asr w21, w21, #28                   // .................................*......
        // ldr q2, [x6, #32]                   // .................................*......
        // msub w21, w21, w14, w23             // ..................................*.....
        // add v3.4S, v1.4S, v2.4S             // ..................................*.....
        // add w23, w20, w22                   // ..................................*.....
        // sub v1.4S, v1.4S, v2.4S             // ..................................*.....
        // sub w20, w20, w22                   // ...................................*....
        // smaddl x17, w20, w17, x13           // ...................................*....
        // mul v2.4S, v1.4S, v0.S[0]           // ...................................*....
        // mul w16, w20, w16                   // ...................................*....
        // sqrdmulh v0.4S, v1.4S, v0.S[1]      // ....................................*...
        // asr x17, x17, #31                   // ....................................*...
        // mls v2.4S, v0.4S, v28.4S            // .....................................*..
        // msub w16, w17, w14, w16             // ....................................*...
        // add w17, w23, w15                   // ....................................*...
        // srshr v0.4S, v3.4S, #28             // ......................................*.
        // asr w17, w17, #28                   // .....................................*..
        // mls v3.4S, v0.4S, v28.4S            // ......................................*.
        // msub w17, w17, w14, w23             // .....................................*..
        // str q3, [x11, #32]                  // .......................................*
        // stp w21, w17, [x11, #56]            // ......................................*.
        // str q2, [x6, #32]                   // ......................................*.
        // stp w19, w16, [x6, #56]             // .....................................*..

        slothy_zone5_end:
    add x5, x5, #64
    add x8, x8, #64
    add x11, x11, #64
    add x6, x6, #64
    add x7, x7, #32
    subs x10, x10, #64
    b.ne .Lwntt_forward_twin_reduced_loop
.Lwntt_forward_twin_reduced_next:
    mov x5, x8
    sub x10, x6, x11
    mov x11, x6
    mov x6, x10
    subs x9, x9, #1
    b.ne .Lwntt_forward_twin_reduced_group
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
                                                // Expected cycles: 24
                                                // Expected IPC:    2.54
                                                //
                                                // Cycle bound:     24.0
                                                // IPC bound:       2.54
                                                //
                                                // Wall time:     0.73s
                                                // User time:     0.73s
                                                //
                                                // ----- cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|----
        ldr q4, [x7, #16]                       // *............................. // @slothy:reads=["ntt_x7_16"]
        ldr q7, [x8, #32]                       // *............................. // @slothy:reads=["ntt_x8_32"]
        ldr q9, [x7]                            // .*............................ // @slothy:reads=["ntt_x7_0"]
        ldr q21, [x8]                           // .*............................ // @slothy:reads=["ntt_x8_0"]
        ldr q18, [x5]                           // ..*........................... // @slothy:reads=["ntt_x5_0"]
        ldr q11, [x8, #16]                      // ..*........................... // @slothy:reads=["ntt_x8_16"]
        ldp w23, w20, [x8, #48]                 // ...*.......................... // @slothy:reads=["ntt_x8_48", "ntt_x8_52"]
        ldp w26, w22, [x7, #24]                 // ...*.......................... // @slothy:reads=["ntt_x7_24", "ntt_x7_28"]
        ldp w28, w21, [x5, #48]                 // ....*......................... // @slothy:reads=["ntt_x5_48", "ntt_x5_52"]
        ldr q8, [x5, #32]                       // ....*......................... // @slothy:reads=["ntt_x5_32"]
        sqrdmulh v1.4S, v7.4S, v4.S[1]          // ....*.........................
        ldr q3, [x5, #16]                       // .....*........................ // @slothy:reads=["ntt_x5_16"]
        srshr v27.4S, v21.4S, #28               // ......*.......................
        sqrdmulh v12.4S, v11.4S, v9.S[3]        // ......*.......................
        ldp w24, w19, [x8, #56]                 // ......*....................... // @slothy:reads=["ntt_x8_56", "ntt_x8_60"]
        smaddl x17, w23, w22, x13               // .......*......................
        mul w27, w23, w26                       // ........*.....................
        mls v21.4S, v27.4S, v28.4S              // ........*.....................
        smaddl x16, w20, w22, x13               // .........*....................
        asr x25, x17, #31                       // .........*....................
        mul w20, w20, w26                       // ..........*...................
        mul v14.4S, v11.4S, v9.S[2]             // ..........*...................
        asr x17, x16, #31                       // ...........*..................
        msub w23, w25, w14, w27                 // ...........*..................
        msub w27, w17, w14, w20                 // ............*.................
        mls v14.4S, v12.4S, v28.4S              // ............*.................
        sub w17, w28, w23                       // .............*................
        add w25, w28, w23                       // .............*................
        add v6.4S, v18.4S, v21.4S               // .............*................
        smaddl x20, w24, w22, x13               // .............*................
        mul v9.4S, v7.4S, v4.S[0]               // ..............*...............
        mul w24, w24, w26                       // ..............*...............
        sub v16.4S, v18.4S, v21.4S              // ...............*..............
        str q6, [x5]                            // ...............*.............. // @slothy:writes=["ntt_x5_0"]
        smaddl x22, w19, w22, x13               // ...............*..............
        ldp w23, w28, [x5, #56]                 // ................*............. // @slothy:reads=["ntt_x5_56", "ntt_x5_60"]
        asr x20, x20, #31                       // ................*.............
        mls v9.4S, v1.4S, v28.4S                // ................*.............
        mul w16, w19, w26                       // ................*.............
        add v10.4S, v3.4S, v14.4S               // .................*............
        msub w20, w20, w14, w24                 // .................*............
        sub w24, w21, w27                       // .................*............
        asr x26, x22, #31                       // .................*............
        str q16, [x8]                           // ..................*........... // @slothy:writes=["ntt_x8_0"]
        stp w17, w24, [x8, #48]                 // ..................*........... // @slothy:writes=["ntt_x8_48", "ntt_x8_52"]
        sub v20.4S, v3.4S, v14.4S               // ..................*...........
        msub w19, w26, w14, w16                 // ..................*...........
        add w16, w21, w27                       // ...................*..........
        str q10, [x5, #16]                      // ...................*.......... // @slothy:writes=["ntt_x5_16"]
        str q20, [x8, #16]                      // ....................*......... // @slothy:writes=["ntt_x8_16"]
        add w17, w23, w20                       // ....................*.........
        sub w27, w23, w20                       // ....................*.........
        sub w20, w28, w19                       // ....................*.........
        stp w27, w20, [x8, #56]                 // .....................*........ // @slothy:writes=["ntt_x8_56", "ntt_x8_60"]
        add v16.4S, v8.4S, v9.4S                // .....................*........
        sub v3.4S, v8.4S, v9.4S                 // .....................*........
        add w23, w28, w19                       // .....................*........
        stp w25, w16, [x5, #48]                 // ......................*....... // @slothy:writes=["ntt_x5_48", "ntt_x5_52"]
        stp w17, w23, [x5, #56]                 // ......................*....... // @slothy:writes=["ntt_x5_56", "ntt_x5_60"]
        str q3, [x8, #32]                       // .......................*...... // @slothy:writes=["ntt_x8_32"]
        str q16, [x5, #32]                      // .......................*...... // @slothy:writes=["ntt_x5_32"]

                                                                                        // ------ cycle (expected) ------>
                                                                                        // 0                        25
                                                                                        // |------------------------|-----
        // ldp w<column_word_20>, w<column_word_21>, [x7, #24]                          // ...*...........................
        // ldr q<input_1>, [x7]                                                         // .*.............................
        // ldp w<column_word_22>, w<column_word_23>, [x5, #48]                          // ....*..........................
        // ldr q<input_2>, [x5]                                                         // ..*............................
        // ldp w<column_word_24>, w<column_word_25>, [x8, #48]                          // ...*...........................
        // ldr q<input_3>, [x8]                                                         // .*.............................
        // smaddl x<rounded_product_26>, w<column_word_24>, w<column_word_21>, x13      // .......*.......................
        // srshr v<reduce_quotient_4>.4s, v<input_3>.4s, #28                            // ......*........................
        // mul w<mul_28>, w<column_word_24>, w<column_word_20>                          // ........*......................
        // mls v<input_3>.4s, v<reduce_quotient_4>.4s, v28.4s                           // ........*......................
        // asr x<quotient_27>, x<rounded_product_26>, #31                               // .........*.....................
        // msub w<msub_29>, w<quotient_27>, w14, w<mul_28>                              // ...........*...................
        // add v<add_5>.4s, v<input_2>.4s, v<input_3>.4s                                // .............*.................
        // add w<add_30>, w<column_word_22>, w<msub_29>                                 // .............*.................
        // sub v<sub_6>.4s, v<input_2>.4s, v<input_3>.4s                                // ...............*...............
        // sub w<sub_31>, w<column_word_22>, w<msub_29>                                 // .............*.................
        // str q<add_5>, [x5]                                                           // ...............*...............
        // smaddl x<rounded_product_32>, w<column_word_25>, w<column_word_21>, x13      // .........*.....................
        // str q<sub_6>, [x8]                                                           // ..................*............
        // mul w<mul_34>, w<column_word_25>, w<column_word_20>                          // ..........*....................
        // ldr q<input_7>, [x5, #16]                                                    // .....*.........................
        // asr x<quotient_33>, x<rounded_product_32>, #31                               // ...........*...................
        // ldr q<input_8>, [x8, #16]                                                    // ..*............................
        // msub w<msub_35>, w<quotient_33>, w14, w<mul_34>                              // ............*..................
        // add w<add_36>, w<column_word_23>, w<msub_35>                                 // ...................*...........
        // mul v<column_product_9>.4s, v<input_8>.4s, v<input_1>.s[2]                   // ..........*....................
        // sub w<sub_37>, w<column_word_23>, w<msub_35>                                 // .................*.............
        // sqrdmulh v<column_quotient_10>.4s, v<input_8>.4s, v<input_1>.s[3]            // ......*........................
        // stp w<add_30>, w<add_36>, [x5, #48]                                          // ......................*........
        // mls v<column_product_9>.4s, v<column_quotient_10>.4s, v28.4s                 // ............*..................
        // stp w<sub_31>, w<sub_37>, [x8, #48]                                          // ..................*............
        // add v<add_11>.4s, v<input_7>.4s, v<column_product_9>.4s                      // .................*.............
        // ldp w<column_word_38>, w<column_word_39>, [x5, #56]                          // ................*..............
        // sub v<sub_12>.4s, v<input_7>.4s, v<column_product_9>.4s                      // ..................*............
        // ldp w<column_word_40>, w<column_word_41>, [x8, #56]                          // ......*........................
        // smaddl x<rounded_product_42>, w<column_word_40>, w<column_word_21>, x13      // .............*.................
        // str q<add_11>, [x5, #16]                                                     // ...................*...........
        // mul w<mul_44>, w<column_word_40>, w<column_word_20>                          // ..............*................
        // str q<sub_12>, [x8, #16]                                                     // ....................*..........
        // asr x<quotient_43>, x<rounded_product_42>, #31                               // ................*..............
        // ldr q<input_13>, [x7, #16]                                                   // *..............................
        // msub w<msub_45>, w<quotient_43>, w14, w<mul_44>                              // .................*.............
        // ldr q<input_14>, [x5, #32]                                                   // ....*..........................
        // add w<add_46>, w<column_word_38>, w<msub_45>                                 // ....................*..........
        // ldr q<input_15>, [x8, #32]                                                   // *..............................
        // sub w<sub_47>, w<column_word_38>, w<msub_45>                                 // ....................*..........
        // mul v<column_product_16>.4s, v<input_15>.4s, v<input_13>.s[0]                // ..............*................
        // smaddl x<rounded_product_48>, w<column_word_41>, w<column_word_21>, x13      // ...............*...............
        // mul w<mul_50>, w<column_word_41>, w<column_word_20>                          // ................*..............
        // sqrdmulh v<column_quotient_17>.4s, v<input_15>.4s, v<input_13>.s[1]          // ....*..........................
        // asr x<quotient_49>, x<rounded_product_48>, #31                               // .................*.............
        // mls v<column_product_16>.4s, v<column_quotient_17>.4s, v28.4s                // ................*..............
        // msub w<msub_51>, w<quotient_49>, w14, w<mul_50>                              // ..................*............
        // add v<add_18>.4s, v<input_14>.4s, v<column_product_16>.4s                    // .....................*.........
        // add w<add_52>, w<column_word_39>, w<msub_51>                                 // .....................*.........
        // sub v<sub_19>.4s, v<input_14>.4s, v<column_product_16>.4s                    // .....................*.........
        // sub w<sub_53>, w<column_word_39>, w<msub_51>                                 // ....................*..........
        // str q<add_18>, [x5, #32]                                                     // .......................*.......
        // stp w<add_46>, w<add_52>, [x5, #56]                                          // ......................*........
        // str q<sub_19>, [x8, #32]                                                     // .......................*.......
        // stp w<sub_47>, w<sub_53>, [x8, #56]                                          // .....................*.........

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
                                                // Expected cycles: 28
                                                // Expected IPC:    2.21
                                                //
                                                // Cycle bound:     28.0
                                                // IPC bound:       2.21
                                                //
                                                // Wall time:     0.72s
                                                // User time:     0.72s
                                                //
                                                // ----- cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|----
        ldr q16, [x8, #32]                      // *............................. // @slothy:reads=["ntt_x8_32"]
        ldr q6, [x7, #16]                       // *............................. // @slothy:reads=["ntt_x7_16"]
        ldp w28, w16, [x8, #48]                 // .*............................ // @slothy:reads=["ntt_x8_48", "ntt_x8_52"]
        ldp w26, w23, [x7, #24]                 // .*............................ // @slothy:reads=["ntt_x7_24", "ntt_x7_28"]
        ldr q22, [x8, #16]                      // ..*........................... // @slothy:reads=["ntt_x8_16"]
        ldp w27, w22, [x8, #56]                 // ..*........................... // @slothy:reads=["ntt_x8_56", "ntt_x8_60"]
        ldr q18, [x7]                           // ...*.......................... // @slothy:reads=["ntt_x7_0"]
        mul v21.4S, v16.4S, v6.S[0]             // ....*.........................
        ldr q5, [x8]                            // ....*......................... // @slothy:reads=["ntt_x8_0"]
        smaddl x24, w16, w23, x13               // .....*........................
        ldr q11, [x5]                           // .....*........................ // @slothy:reads=["ntt_x5_0"]
        smaddl x21, w27, w23, x13               // ......*.......................
        ldr q4, [x5, #32]                       // ......*....................... // @slothy:reads=["ntt_x5_32"]
        sqrdmulh v8.4S, v16.4S, v6.S[1]         // ......*.......................
        mul w25, w27, w26                       // .......*......................
        ldr q12, [x5, #16]                      // .......*...................... // @slothy:reads=["ntt_x5_16"]
        mul w16, w16, w26                       // ........*.....................
        sqrdmulh v17.4S, v5.4S, v18.S[1]        // ........*.....................
        smaddl x27, w28, w23, x13               // .........*....................
        mul v14.4S, v5.4S, v18.S[0]             // ..........*...................
        mul w20, w28, w26                       // ..........*...................
        asr x19, x27, #31                       // ...........*..................
        mul w17, w22, w26                       // ...........*..................
        asr x26, x24, #31                       // ...........*..................
        msub w20, w19, w14, w20                 // ............*.................
        mls v21.4S, v8.4S, v28.4S               // ............*.................
        asr x27, x21, #31                       // ............*.................
        msub w21, w27, w14, w25                 // .............*................
        ldp w25, w28, [x5, #48]                 // .............*................ // @slothy:reads=["ntt_x5_48", "ntt_x5_52"]
        sqrdmulh v1.4S, v22.4S, v18.S[3]        // ..............*...............
        smaddl x19, w22, w23, x13               // ..............*...............
        msub w22, w26, w14, w16                 // ...............*..............
        mul v9.4S, v22.4S, v18.S[2]             // ................*.............
        asr x19, x19, #31                       // ................*.............
        add w16, w25, w20                       // .................*............
        add v7.4S, v4.4S, v21.4S                // .................*............
        sub w20, w25, w20                       // .................*............
        sub w27, w28, w22                       // .................*............
        stp w20, w27, [x8, #48]                 // ..................*........... // @slothy:writes=["ntt_x8_48", "ntt_x8_52"]
        add w27, w28, w22                       // ..................*...........
        mls v14.4S, v17.4S, v28.4S              // ..................*...........
        ldp w25, w22, [x5, #56]                 // ..................*........... // @slothy:reads=["ntt_x5_56", "ntt_x5_60"]
        sub v27.4S, v4.4S, v21.4S               // ...................*..........
        stp w16, w27, [x5, #48]                 // ...................*.......... // @slothy:writes=["ntt_x5_48", "ntt_x5_52"]
        str q7, [x5, #32]                       // ....................*......... // @slothy:writes=["ntt_x5_32"]
        mls v9.4S, v1.4S, v28.4S                // ....................*.........
        str q27, [x8, #32]                      // .....................*........ // @slothy:writes=["ntt_x8_32"]
        add w28, w25, w21                       // ......................*.......
        sub w26, w25, w21                       // ......................*.......
        msub w21, w19, w14, w17                 // ......................*.......
        add v10.4S, v11.4S, v14.4S              // .......................*......
        sub v20.4S, v11.4S, v14.4S              // .......................*......
        add w20, w22, w21                       // ........................*.....
        sub w24, w22, w21                       // ........................*.....
        str q10, [x5]                           // .........................*.... // @slothy:writes=["ntt_x5_0"]
        add v3.4S, v12.4S, v9.4S                // .........................*....
        sub v13.4S, v12.4S, v9.4S               // .........................*....
        stp w28, w20, [x5, #56]                 // .........................*.... // @slothy:writes=["ntt_x5_56", "ntt_x5_60"]
        str q20, [x8]                           // ..........................*... // @slothy:writes=["ntt_x8_0"]
        stp w26, w24, [x8, #56]                 // ..........................*... // @slothy:writes=["ntt_x8_56", "ntt_x8_60"]
        str q3, [x5, #16]                       // ...........................*.. // @slothy:writes=["ntt_x5_16"]
        str q13, [x8, #16]                      // ...........................*.. // @slothy:writes=["ntt_x8_16"]

                                                                                        // ------ cycle (expected) ------>
                                                                                        // 0                        25
                                                                                        // |------------------------|-----
        // ldp w<column_word_21>, w<column_word_22>, [x7, #24]                          // .*.............................
        // ldr q<input_1>, [x7]                                                         // ...*...........................
        // ldp w<column_word_23>, w<column_word_24>, [x5, #48]                          // .............*.................
        // ldr q<input_2>, [x5]                                                         // .....*.........................
        // ldp w<column_word_25>, w<column_word_26>, [x8, #48]                          // .*.............................
        // ldr q<input_3>, [x8]                                                         // ....*..........................
        // smaddl x<rounded_product_27>, w<column_word_25>, w<column_word_22>, x13      // .........*.....................
        // mul v<column_product_4>.4s, v<input_3>.4s, v<input_1>.s[0]                   // ..........*....................
        // mul w<mul_29>, w<column_word_25>, w<column_word_21>                          // ..........*....................
        // sqrdmulh v<column_quotient_5>.4s, v<input_3>.4s, v<input_1>.s[1]             // ........*......................
        // asr x<quotient_28>, x<rounded_product_27>, #31                               // ...........*...................
        // mls v<column_product_4>.4s, v<column_quotient_5>.4s, v28.4s                  // ..................*............
        // msub w<msub_30>, w<quotient_28>, w14, w<mul_29>                              // ............*..................
        // add v<add_6>.4s, v<input_2>.4s, v<column_product_4>.4s                       // .......................*.......
        // add w<add_31>, w<column_word_23>, w<msub_30>                                 // .................*.............
        // sub w<sub_32>, w<column_word_23>, w<msub_30>                                 // .................*.............
        // sub v<sub_7>.4s, v<input_2>.4s, v<column_product_4>.4s                       // .......................*.......
        // smaddl x<rounded_product_33>, w<column_word_26>, w<column_word_22>, x13      // .....*.........................
        // str q<add_6>, [x5]                                                           // .........................*.....
        // mul w<mul_35>, w<column_word_26>, w<column_word_21>                          // ........*......................
        // str q<sub_7>, [x8]                                                           // ..........................*....
        // asr x<quotient_34>, x<rounded_product_33>, #31                               // ...........*...................
        // ldr q<input_8>, [x5, #16]                                                    // .......*.......................
        // msub w<msub_36>, w<quotient_34>, w14, w<mul_35>                              // ...............*...............
        // ldr q<input_9>, [x8, #16]                                                    // ..*............................
        // add w<add_37>, w<column_word_24>, w<msub_36>                                 // ..................*............
        // mul v<column_product_10>.4s, v<input_9>.4s, v<input_1>.s[2]                  // ................*..............
        // sub w<sub_38>, w<column_word_24>, w<msub_36>                                 // .................*.............
        // sqrdmulh v<column_quotient_11>.4s, v<input_9>.4s, v<input_1>.s[3]            // ..............*................
        // stp w<add_31>, w<add_37>, [x5, #48]                                          // ...................*...........
        // stp w<sub_32>, w<sub_38>, [x8, #48]                                          // ..................*............
        // mls v<column_product_10>.4s, v<column_quotient_11>.4s, v28.4s                // ....................*..........
        // ldp w<column_word_39>, w<column_word_40>, [x5, #56]                          // ..................*............
        // add v<add_12>.4s, v<input_8>.4s, v<column_product_10>.4s                     // .........................*.....
        // ldp w<column_word_41>, w<column_word_42>, [x8, #56]                          // ..*............................
        // sub v<sub_13>.4s, v<input_8>.4s, v<column_product_10>.4s                     // .........................*.....
        // smaddl x<rounded_product_43>, w<column_word_41>, w<column_word_22>, x13      // ......*........................
        // str q<add_12>, [x5, #16]                                                     // ...........................*...
        // mul w<mul_45>, w<column_word_41>, w<column_word_21>                          // .......*.......................
        // str q<sub_13>, [x8, #16]                                                     // ...........................*...
        // asr x<quotient_44>, x<rounded_product_43>, #31                               // ............*..................
        // ldr q<input_14>, [x7, #16]                                                   // *..............................
        // msub w<msub_46>, w<quotient_44>, w14, w<mul_45>                              // .............*.................
        // ldr q<input_15>, [x5, #32]                                                   // ......*........................
        // add w<add_47>, w<column_word_39>, w<msub_46>                                 // ......................*........
        // sub w<sub_48>, w<column_word_39>, w<msub_46>                                 // ......................*........
        // ldr q<input_16>, [x8, #32]                                                   // *..............................
        // smaddl x<rounded_product_49>, w<column_word_42>, w<column_word_22>, x13      // ..............*................
        // mul v<column_product_17>.4s, v<input_16>.4s, v<input_14>.s[0]                // ....*..........................
        // mul w<mul_51>, w<column_word_42>, w<column_word_21>                          // ...........*...................
        // sqrdmulh v<column_quotient_18>.4s, v<input_16>.4s, v<input_14>.s[1]          // ......*........................
        // asr x<quotient_50>, x<rounded_product_49>, #31                               // ................*..............
        // mls v<column_product_17>.4s, v<column_quotient_18>.4s, v28.4s                // ............*..................
        // msub w<msub_52>, w<quotient_50>, w14, w<mul_51>                              // ......................*........
        // add v<add_19>.4s, v<input_15>.4s, v<column_product_17>.4s                    // .................*.............
        // add w<add_53>, w<column_word_40>, w<msub_52>                                 // ........................*......
        // sub v<sub_20>.4s, v<input_15>.4s, v<column_product_17>.4s                    // ...................*...........
        // sub w<sub_54>, w<column_word_40>, w<msub_52>                                 // ........................*......
        // str q<add_19>, [x5, #32]                                                     // ....................*..........
        // stp w<add_47>, w<add_53>, [x5, #56]                                          // .........................*.....
        // str q<sub_20>, [x8, #32]                                                     // .....................*.........
        // stp w<sub_48>, w<sub_54>, [x8, #56]                                          // ..........................*....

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
.Lwntt_inverse_reduced:
    mov x12, x7
.Lwntt_inverse_reduced_group:
    add x8, x5, x6
    mov x10, x6
    mov x7, x12

    // Use the same rounded residue for the unit twiddle without a low multiply.
        slothy_zone8_begin:
                                                // Instructions:    97
                                                // Expected cycles: 34
                                                // Expected IPC:    2.85
                                                //
                                                // Cycle bound:     34.0
                                                // IPC bound:       2.85
                                                //
                                                // Wall time:     4.76s
                                                // User time:     4.76s
                                                //
                                                // ------- cycle (expected) -------->
                                                // 0                        25
                                                // |------------------------|--------
        ldr q27, [x7]                           // *................................. // @slothy:reads=["ntt_x7_0"]
        ldr q5, [x8, #16]                       // *................................. // @slothy:reads=["ntt_x8_16"]
        ldp w26, w20, [x7, #24]                 // .*................................ // @slothy:reads=["ntt_x7_24", "ntt_x7_28"]
        ldp w22, w17, [x8, #48]                 // .*................................ // @slothy:reads=["ntt_x8_48", "ntt_x8_52"]
        ldp w27, w28, [x8, #56]                 // ..*............................... // @slothy:reads=["ntt_x8_56", "ntt_x8_60"]
        ldr q21, [x8]                           // ..*............................... // @slothy:reads=["ntt_x8_0"]
        ldr q1, [x7, #16]                       // ...*.............................. // @slothy:reads=["ntt_x7_16"]
        ldr q20, [x8, #32]                      // ...*.............................. // @slothy:reads=["ntt_x8_32"]
        mul v8.4S, v5.4S, v27.S[2]              // ....*.............................
        ldr q19, [x5, #16]                      // ....*............................. // @slothy:reads=["ntt_x5_16"]
        smaddl x25, w17, w20, x13               // .....*............................
        ldp w21, w23, [x5, #48]                 // .....*............................ // @slothy:reads=["ntt_x5_48", "ntt_x5_52"]
        ldr q10, [x5]                           // .....*............................ // @slothy:reads=["ntt_x5_0"]
        sqrdmulh v2.4S, v5.4S, v27.S[3]         // ......*...........................
        srshr v13.4S, v21.4S, #28               // ......*...........................
        ldr q7, [x5, #32]                       // ......*........................... // @slothy:reads=["ntt_x5_32"]
        smaddl x19, w22, w20, x13               // ......*...........................
        asr x25, x25, #31                       // .......*..........................
        mul w22, w22, w26                       // .......*..........................
        mul w16, w17, w26                       // ........*.........................
        asr x24, x19, #31                       // ........*.........................
        mls v21.4S, v13.4S, v28.4S              // ........*.........................
        msub w24, w24, w14, w22                 // .........*........................
        msub w25, w25, w14, w16                 // ..........*.......................
        sqrdmulh v12.4S, v20.4S, v1.S[1]        // ..........*.......................
        sub w17, w21, w24                       // ...........*......................
        mul w19, w28, w26                       // ...........*......................
        add w21, w21, w24                       // ...........*......................
        sub w22, w23, w25                       // ............*.....................
        add w25, w23, w25                       // ............*.....................
        mls v8.4S, v2.4S, v28.4S                // ............*.....................
        add w16, w21, w15                       // ............*.....................
        mul w24, w27, w26                       // .............*....................
        asr w16, w16, #28                       // .............*....................
        add w26, w25, w15                       // .............*....................
        asr w26, w26, #28                       // ..............*...................
        mul v14.4S, v20.4S, v1.S[0]             // ..............*...................
        sub v9.4S, v10.4S, v21.4S               // ..............*...................
        msub w21, w16, w14, w21                 // ..............*...................
        msub w26, w26, w14, w25                 // ...............*..................
        add v21.4S, v10.4S, v21.4S              // ...............*..................
        add w23, w22, w15                       // ...............*..................
        add w16, w17, w15                       // ...............*..................
        asr w25, w23, #28                       // ................*.................
        srshr v17.4S, v9.4S, #28                // ................*.................
        smaddl x28, w28, w20, x13               // ................*.................
        mls v14.4S, v12.4S, v28.4S              // ................*.................
        srshr v18.4S, v21.4S, #28               // .................*................
        msub w25, w25, w14, w22                 // .................*................
        stp w21, w26, [x5, #48]                 // .................*................ // @slothy:writes=["ntt_x5_48", "ntt_x5_52"]
        ldp w23, w22, [x5, #56]                 // .................*................ // @slothy:reads=["ntt_x5_56", "ntt_x5_60"]
        smaddl x27, w27, w20, x13               // ..................*...............
        asr w16, w16, #28                       // ..................*...............
        sub v1.4S, v19.4S, v8.4S                // ..................*...............
        mls v9.4S, v17.4S, v28.4S               // ..................*...............
        add v6.4S, v19.4S, v8.4S                // ...................*..............
        msub w20, w16, w14, w17                 // ...................*..............
        mls v21.4S, v18.4S, v28.4S              // ....................*.............
        srshr v0.4S, v1.4S, #28                 // ....................*.............
        asr x27, x27, #31                       // ....................*.............
        sub v8.4S, v7.4S, v14.4S                // .....................*............
        msub w27, w27, w14, w24                 // .....................*............
        mls v1.4S, v0.4S, v28.4S                // ......................*...........
        srshr v15.4S, v6.4S, #28                // ......................*...........
        stp w20, w25, [x8, #48]                 // ......................*........... // @slothy:writes=["ntt_x8_48", "ntt_x8_52"]
        asr x17, x28, #31                       // ......................*...........
        sub w26, w23, w27                       // .......................*..........
        msub w17, w17, w14, w19                 // .......................*..........
        srshr v5.4S, v8.4S, #28                 // .......................*..........
        mls v6.4S, v15.4S, v28.4S               // ........................*.........
        add v18.4S, v7.4S, v14.4S               // ........................*.........
        add w24, w22, w17                       // .........................*........
        add w28, w26, w15                       // .........................*........
        add w21, w23, w27                       // ..........................*.......
        add w23, w24, w15                       // ..........................*.......
        srshr v11.4S, v18.4S, #28               // ..........................*.......
        mls v8.4S, v5.4S, v28.4S                // ..........................*.......
        asr w16, w23, #28                       // ...........................*......
        add w27, w21, w15                       // ...........................*......
        sub w25, w22, w17                       // ...........................*......
        asr w20, w27, #28                       // ............................*.....
        mls v18.4S, v11.4S, v28.4S              // ............................*.....
        add w27, w25, w15                       // ............................*.....
        msub w16, w16, w14, w24                 // ............................*.....
        str q9, [x8]                            // .............................*.... // @slothy:writes=["ntt_x8_0"]
        asr w17, w28, #28                       // .............................*....
        msub w21, w20, w14, w21                 // .............................*....
        asr w27, w27, #28                       // .............................*....
        str q6, [x5, #16]                       // ..............................*... // @slothy:writes=["ntt_x5_16"]
        msub w27, w27, w14, w25                 // ..............................*...
        str q21, [x5]                           // ...............................*.. // @slothy:writes=["ntt_x5_0"]
        msub w25, w17, w14, w26                 // ...............................*..
        stp w21, w16, [x5, #56]                 // ...............................*.. // @slothy:writes=["ntt_x5_56", "ntt_x5_60"]
        str q8, [x8, #32]                       // ................................*. // @slothy:writes=["ntt_x8_32"]
        str q1, [x8, #16]                       // ................................*. // @slothy:writes=["ntt_x8_16"]
        stp w25, w27, [x8, #56]                 // .................................* // @slothy:writes=["ntt_x8_56", "ntt_x8_60"]
        str q18, [x5, #32]                      // .................................* // @slothy:writes=["ntt_x5_32"]

                                                                                        // ------- cycle (expected) -------->
                                                                                        // 0                        25
                                                                                        // |------------------------|--------
        // ldp w<column_word_26>, w<column_word_27>, [x7, #24]                          // .*................................
        // ldr q<input_1>, [x7]                                                         // *.................................
        // ldp w<column_word_28>, w<column_word_29>, [x5, #48]                          // .....*............................
        // ldr q<input_2>, [x5]                                                         // .....*............................
        // ldp w<column_word_30>, w<column_word_31>, [x8, #48]                          // .*................................
        // smaddl x<rounded_product_32>, w<column_word_30>, w<column_word_27>, x13      // ......*...........................
        // ldr q<input_3>, [x8]                                                         // ..*...............................
        // mul w<mul_34>, w<column_word_30>, w<column_word_26>                          // .......*..........................
        // srshr v<reduce_quotient_4>.4s, v<input_3>.4s, #28                            // ......*...........................
        // asr x<quotient_33>, x<rounded_product_32>, #31                               // ........*.........................
        // msub w<msub_35>, w<quotient_33>, w14, w<mul_34>                              // .........*........................
        // mls v<input_3>.4s, v<reduce_quotient_4>.4s, v28.4s                           // ........*.........................
        // add w<add_36>, w<column_word_28>, w<msub_35>                                 // ...........*......................
        // add v<add_5>.4s, v<input_2>.4s, v<input_3>.4s                                // ...............*..................
        // sub w<sub_37>, w<column_word_28>, w<msub_35>                                 // ...........*......................
        // sub v<sub_6>.4s, v<input_2>.4s, v<input_3>.4s                                // ..............*...................
        // add w<add_38>, w<add_36>, w15                                                // ............*.....................
        // asr w<asr_39>, w<add_38>, #28                                                // .............*....................
        // srshr v<reduce_quotient_7>.4s, v<add_5>.4s, #28                              // .................*................
        // msub w<msub_40>, w<asr_39>, w14, w<add_36>                                   // ..............*...................
        // mls v<add_5>.4s, v<reduce_quotient_7>.4s, v28.4s                             // ....................*.............
        // add w<add_41>, w<sub_37>, w15                                                // ...............*..................
        // asr w<asr_42>, w<add_41>, #28                                                // ..................*...............
        // srshr v<reduce_quotient_8>.4s, v<sub_6>.4s, #28                              // ................*.................
        // msub w<msub_43>, w<asr_42>, w14, w<sub_37>                                   // ...................*..............
        // mls v<sub_6>.4s, v<reduce_quotient_8>.4s, v28.4s                             // ..................*...............
        // smaddl x<rounded_product_44>, w<column_word_31>, w<column_word_27>, x13      // .....*............................
        // mul w<mul_46>, w<column_word_31>, w<column_word_26>                          // ........*.........................
        // str q<add_5>, [x5]                                                           // ...............................*..
        // asr x<quotient_45>, x<rounded_product_44>, #31                               // .......*..........................
        // str q<sub_6>, [x8]                                                           // .............................*....
        // msub w<msub_47>, w<quotient_45>, w14, w<mul_46>                              // ..........*.......................
        // ldr q<input_9>, [x5, #16]                                                    // ....*.............................
        // add w<add_48>, w<column_word_29>, w<msub_47>                                 // ............*.....................
        // sub w<sub_49>, w<column_word_29>, w<msub_47>                                 // ............*.....................
        // ldr q<input_10>, [x8, #16]                                                   // *.................................
        // add w<add_50>, w<add_48>, w15                                                // .............*....................
        // mul v<column_product_11>.4s, v<input_10>.4s, v<input_1>.s[2]                 // ....*.............................
        // asr w<asr_51>, w<add_50>, #28                                                // ..............*...................
        // msub w<msub_52>, w<asr_51>, w14, w<add_48>                                   // ...............*..................
        // sqrdmulh v<column_quotient_12>.4s, v<input_10>.4s, v<input_1>.s[3]           // ......*...........................
        // add w<add_53>, w<sub_49>, w15                                                // ...............*..................
        // mls v<column_product_11>.4s, v<column_quotient_12>.4s, v28.4s                // ............*.....................
        // asr w<asr_54>, w<add_53>, #28                                                // ................*.................
        // msub w<msub_55>, w<asr_54>, w14, w<sub_49>                                   // .................*................
        // add v<add_13>.4s, v<input_9>.4s, v<column_product_11>.4s                     // ...................*..............
        // stp w<msub_40>, w<msub_52>, [x5, #48]                                        // .................*................
        // sub v<sub_14>.4s, v<input_9>.4s, v<column_product_11>.4s                     // ..................*...............
        // stp w<msub_43>, w<msub_55>, [x8, #48]                                        // ......................*...........
        // srshr v<reduce_quotient_15>.4s, v<add_13>.4s, #28                            // ......................*...........
        // ldp w<column_word_56>, w<column_word_57>, [x5, #56]                          // .................*................
        // ldp w<column_word_58>, w<column_word_59>, [x8, #56]                          // ..*...............................
        // mls v<add_13>.4s, v<reduce_quotient_15>.4s, v28.4s                           // ........................*.........
        // smaddl x<rounded_product_60>, w<column_word_58>, w<column_word_27>, x13      // ..................*...............
        // srshr v<reduce_quotient_16>.4s, v<sub_14>.4s, #28                            // ....................*.............
        // mul w<mul_62>, w<column_word_58>, w<column_word_26>                          // .............*....................
        // asr x<quotient_61>, x<rounded_product_60>, #31                               // ....................*.............
        // mls v<sub_14>.4s, v<reduce_quotient_16>.4s, v28.4s                           // ......................*...........
        // msub w<msub_63>, w<quotient_61>, w14, w<mul_62>                              // .....................*............
        // str q<add_13>, [x5, #16]                                                     // ..............................*...
        // add w<add_64>, w<column_word_56>, w<msub_63>                                 // ..........................*.......
        // sub w<sub_65>, w<column_word_56>, w<msub_63>                                 // .......................*..........
        // str q<sub_14>, [x8, #16]                                                     // ................................*.
        // add w<add_66>, w<add_64>, w15                                                // ...........................*......
        // ldr q<input_17>, [x7, #16]                                                   // ...*..............................
        // asr w<asr_67>, w<add_66>, #28                                                // ............................*.....
        // ldr q<input_18>, [x5, #32]                                                   // ......*...........................
        // msub w<msub_68>, w<asr_67>, w14, w<add_64>                                   // .............................*....
        // add w<add_69>, w<sub_65>, w15                                                // .........................*........
        // ldr q<input_19>, [x8, #32]                                                   // ...*..............................
        // asr w<asr_70>, w<add_69>, #28                                                // .............................*....
        // mul v<column_product_20>.4s, v<input_19>.4s, v<input_17>.s[0]                // ..............*...................
        // msub w<msub_71>, w<asr_70>, w14, w<sub_65>                                   // ...............................*..
        // smaddl x<rounded_product_72>, w<column_word_59>, w<column_word_27>, x13      // ................*.................
        // sqrdmulh v<column_quotient_21>.4s, v<input_19>.4s, v<input_17>.s[1]          // ..........*.......................
        // mul w<mul_74>, w<column_word_59>, w<column_word_26>                          // ...........*......................
        // mls v<column_product_20>.4s, v<column_quotient_21>.4s, v28.4s                // ................*.................
        // asr x<quotient_73>, x<rounded_product_72>, #31                               // ......................*...........
        // msub w<msub_75>, w<quotient_73>, w14, w<mul_74>                              // .......................*..........
        // add v<add_22>.4s, v<input_18>.4s, v<column_product_20>.4s                    // ........................*.........
        // add w<add_76>, w<column_word_57>, w<msub_75>                                 // .........................*........
        // sub v<sub_23>.4s, v<input_18>.4s, v<column_product_20>.4s                    // .....................*............
        // sub w<sub_77>, w<column_word_57>, w<msub_75>                                 // ...........................*......
        // srshr v<reduce_quotient_24>.4s, v<add_22>.4s, #28                            // ..........................*.......
        // add w<add_78>, w<add_76>, w15                                                // ..........................*.......
        // asr w<asr_79>, w<add_78>, #28                                                // ...........................*......
        // mls v<add_22>.4s, v<reduce_quotient_24>.4s, v28.4s                           // ............................*.....
        // msub w<msub_80>, w<asr_79>, w14, w<add_76>                                   // ............................*.....
        // srshr v<reduce_quotient_25>.4s, v<sub_23>.4s, #28                            // .......................*..........
        // add w<add_81>, w<sub_77>, w15                                                // ............................*.....
        // asr w<asr_82>, w<add_81>, #28                                                // .............................*....
        // mls v<sub_23>.4s, v<reduce_quotient_25>.4s, v28.4s                           // ..........................*.......
        // msub w<msub_83>, w<asr_82>, w14, w<sub_77>                                   // ..............................*...
        // str q<add_22>, [x5, #32]                                                     // .................................*
        // stp w<msub_68>, w<msub_80>, [x5, #56]                                        // ...............................*..
        // str q<sub_23>, [x8, #32]                                                     // ................................*.
        // stp w<msub_71>, w<msub_83>, [x8, #56]                                        // .................................*

        slothy_zone8_end:
    add x5, x5, #64
    add x8, x8, #64
    add x7, x7, #32
    subs x10, x10, #64
    cbz x10, .Lwntt_inverse_reduced_next
.Lwntt_inverse_reduced_loop:

    // Reuse one twiddle across the four parallel quadrants.
        slothy_zone9_begin:
                                                // Instructions:    98
                                                // Expected cycles: 38
                                                // Expected IPC:    2.58
                                                //
                                                // Cycle bound:     38.0
                                                // IPC bound:       2.58
                                                //
                                                // Wall time:     12.29s
                                                // User time:     12.29s
                                                //
                                                // --------- cycle (expected) ---------->
                                                // 0                        25
                                                // |------------------------|------------
        ldr q3, [x8, #16]                       // *..................................... // @slothy:reads=["ntt_x8_16"]
        ldr q4, [x7]                            // *..................................... // @slothy:reads=["ntt_x7_0"]
        ldp w17, w19, [x8, #56]                 // .*.................................... // @slothy:reads=["ntt_x8_56", "ntt_x8_60"]
        ldp w26, w22, [x7, #24]                 // .*.................................... // @slothy:reads=["ntt_x7_24", "ntt_x7_28"]
        ldr q14, [x8, #32]                      // ..*................................... // @slothy:reads=["ntt_x8_32"]
        ldp w21, w25, [x8, #48]                 // ..*................................... // @slothy:reads=["ntt_x8_48", "ntt_x8_52"]
        ldr q20, [x8]                           // ...*.................................. // @slothy:reads=["ntt_x8_0"]
        ldr q16, [x7, #16]                      // ...*.................................. // @slothy:reads=["ntt_x7_16"]
        ldr q10, [x5]                           // ....*................................. // @slothy:reads=["ntt_x5_0"]
        sqrdmulh v6.4S, v3.4S, v4.S[3]          // ....*.................................
        ldr q27, [x5, #32]                      // .....*................................ // @slothy:reads=["ntt_x5_32"]
        smaddl x24, w17, w22, x13               // .....*................................
        ldr q22, [x5, #16]                      // ......*............................... // @slothy:reads=["ntt_x5_16"]
        mul v9.4S, v3.4S, v4.S[2]               // ......*...............................
        smaddl x28, w21, w22, x13               // ......*...............................
        mul w21, w21, w26                       // .......*..............................
        ldp w27, w20, [x5, #48]                 // .......*.............................. // @slothy:reads=["ntt_x5_48", "ntt_x5_52"]
        sqrdmulh v7.4S, v14.4S, v16.S[1]        // ........*.............................
        mul w23, w17, w26                       // ........*.............................
        asr x17, x28, #31                       // ........*.............................
        msub w17, w17, w14, w21                 // .........*............................
        mul w21, w25, w26                       // ..........*...........................
        mls v9.4S, v6.4S, v28.4S                // ..........*...........................
        smaddl x28, w25, w22, x13               // ...........*..........................
        sub w25, w27, w17                       // ...........*..........................
        add w27, w27, w17                       // ............*.........................
        mul v21.4S, v14.4S, v16.S[0]            // ............*.........................
        asr x24, x24, #31                       // ............*.........................
        smaddl x17, w19, w22, x13               // .............*........................
        asr x28, x28, #31                       // .............*........................
        add w22, w25, w15                       // ..............*.......................
        msub w21, w28, w14, w21                 // ..............*.......................
        sqrdmulh v8.4S, v20.4S, v4.S[1]         // ..............*.......................
        mul w16, w19, w26                       // ...............*......................
        asr w19, w22, #28                       // ...............*......................
        sub v18.4S, v22.4S, v9.4S               // ...............*......................
        msub w28, w19, w14, w25                 // ................*.....................
        ldp w25, w26, [x5, #56]                 // ................*..................... // @slothy:reads=["ntt_x5_56", "ntt_x5_60"]
        mls v21.4S, v7.4S, v28.4S               // ................*.....................
        add w19, w20, w21                       // ................*.....................
        sub w20, w20, w21                       // .................*....................
        add w21, w19, w15                       // .................*....................
        msub w22, w24, w14, w23                 // .................*....................
        add w23, w27, w15                       // ..................*...................
        mul v6.4S, v20.4S, v4.S[0]              // ..................*...................
        asr w24, w21, #28                       // ..................*...................
        add v14.4S, v22.4S, v9.4S               // ..................*...................
        srshr v2.4S, v18.4S, #28                // ...................*..................
        msub w24, w24, w14, w19                 // ...................*..................
        asr w21, w23, #28                       // ...................*..................
        add w19, w20, w15                       // ....................*.................
        mls v6.4S, v8.4S, v28.4S                // ....................*.................
        srshr v5.4S, v14.4S, #28                // ....................*.................
        asr w19, w19, #28                       // .....................*................
        sub w23, w25, w22                       // .....................*................
        add w25, w25, w22                       // .....................*................
        sub v9.4S, v27.4S, v21.4S               // .....................*................
        msub w22, w19, w14, w20                 // ......................*...............
        add v4.4S, v27.4S, v21.4S               // ......................*...............
        mls v14.4S, v5.4S, v28.4S               // ......................*...............
        srshr v13.4S, v9.4S, #28                // .......................*..............
        add w20, w25, w15                       // .......................*..............
        asr x19, x17, #31                       // .......................*..............
        asr w17, w20, #28                       // ........................*.............
        add w20, w23, w15                       // ........................*.............
        msub w19, w19, w14, w16                 // ........................*.............
        mls v18.4S, v2.4S, v28.4S               // ........................*.............
        msub w17, w17, w14, w25                 // .........................*............
        srshr v20.4S, v4.4S, #28                // .........................*............
        stp w28, w22, [x8, #48]                 // .........................*............ // @slothy:writes=["ntt_x8_48", "ntt_x8_52"]
        asr w25, w20, #28                       // .........................*............
        mls v9.4S, v13.4S, v28.4S               // ..........................*...........
        msub w28, w25, w14, w23                 // ..........................*...........
        sub w16, w26, w19                       // ..........................*...........
        add v27.4S, v10.4S, v6.4S               // ..........................*...........
        add w22, w16, w15                       // ...........................*..........
        sub v8.4S, v10.4S, v6.4S                // ...........................*..........
        mls v4.4S, v20.4S, v28.4S               // ............................*.........
        srshr v11.4S, v27.4S, #28               // ............................*.........
        str q14, [x5, #16]                      // ............................*......... // @slothy:writes=["ntt_x5_16"]
        asr w25, w22, #28                       // ............................*.........
        msub w25, w25, w14, w16                 // .............................*........
        add w23, w26, w19                       // .............................*........
        srshr v6.4S, v8.4S, #28                 // ..............................*.......
        mls v27.4S, v11.4S, v28.4S              // ..............................*.......
        add w19, w23, w15                       // ..............................*.......
        stp w28, w25, [x8, #56]                 // ...............................*...... // @slothy:writes=["ntt_x8_56", "ntt_x8_60"]
        asr w20, w19, #28                       // ...............................*......
        msub w27, w21, w14, w27                 // ...............................*......
        str q9, [x8, #32]                       // ................................*..... // @slothy:writes=["ntt_x8_32"]
        mls v8.4S, v6.4S, v28.4S                // ................................*.....
        msub w20, w20, w14, w23                 // ................................*.....
        stp w27, w24, [x5, #48]                 // .................................*.... // @slothy:writes=["ntt_x5_48", "ntt_x5_52"]
        stp w17, w20, [x5, #56]                 // ..................................*... // @slothy:writes=["ntt_x5_56", "ntt_x5_60"]
        str q18, [x8, #16]                      // ..................................*... // @slothy:writes=["ntt_x8_16"]
        str q4, [x5, #32]                       // ....................................*. // @slothy:writes=["ntt_x5_32"]
        str q27, [x5]                           // ....................................*. // @slothy:writes=["ntt_x5_0"]
        str q8, [x8]                            // .....................................* // @slothy:writes=["ntt_x8_0"]

                                                                                        // --------- cycle (expected) ---------->
                                                                                        // 0                        25
                                                                                        // |------------------------|------------
        // ldp w<column_word_27>, w<column_word_28>, [x7, #24]                          // .*....................................
        // ldr q<input_1>, [x7]                                                         // *.....................................
        // ldp w<column_word_29>, w<column_word_30>, [x5, #48]                          // .......*..............................
        // ldr q<input_2>, [x5]                                                         // ....*.................................
        // ldp w<column_word_31>, w<column_word_32>, [x8, #48]                          // ..*...................................
        // smaddl x<rounded_product_33>, w<column_word_31>, w<column_word_28>, x13      // ......*...............................
        // ldr q<input_3>, [x8]                                                         // ...*..................................
        // mul w<mul_35>, w<column_word_31>, w<column_word_27>                          // .......*..............................
        // mul v<column_product_4>.4s, v<input_3>.4s, v<input_1>.s[0]                   // ..................*...................
        // asr x<quotient_34>, x<rounded_product_33>, #31                               // ........*.............................
        // sqrdmulh v<column_quotient_5>.4s, v<input_3>.4s, v<input_1>.s[1]             // ..............*.......................
        // msub w<msub_36>, w<quotient_34>, w14, w<mul_35>                              // .........*............................
        // add w<add_37>, w<column_word_29>, w<msub_36>                                 // ............*.........................
        // mls v<column_product_4>.4s, v<column_quotient_5>.4s, v28.4s                  // ....................*.................
        // sub w<sub_38>, w<column_word_29>, w<msub_36>                                 // ...........*..........................
        // add v<add_6>.4s, v<input_2>.4s, v<column_product_4>.4s                       // ..........................*...........
        // add w<add_39>, w<add_37>, w15                                                // ..................*...................
        // asr w<asr_40>, w<add_39>, #28                                                // ...................*..................
        // sub v<sub_7>.4s, v<input_2>.4s, v<column_product_4>.4s                       // ...........................*..........
        // msub w<msub_41>, w<asr_40>, w14, w<add_37>                                   // ...............................*......
        // srshr v<reduce_quotient_8>.4s, v<add_6>.4s, #28                              // ............................*.........
        // add w<add_42>, w<sub_38>, w15                                                // ..............*.......................
        // mls v<add_6>.4s, v<reduce_quotient_8>.4s, v28.4s                             // ..............................*.......
        // asr w<asr_43>, w<add_42>, #28                                                // ...............*......................
        // msub w<msub_44>, w<asr_43>, w14, w<sub_38>                                   // ................*.....................
        // srshr v<reduce_quotient_9>.4s, v<sub_7>.4s, #28                              // ..............................*.......
        // smaddl x<rounded_product_45>, w<column_word_32>, w<column_word_28>, x13      // ...........*..........................
        // mls v<sub_7>.4s, v<reduce_quotient_9>.4s, v28.4s                             // ................................*.....
        // mul w<mul_47>, w<column_word_32>, w<column_word_27>                          // ..........*...........................
        // asr x<quotient_46>, x<rounded_product_45>, #31                               // .............*........................
        // str q<add_6>, [x5]                                                           // ....................................*.
        // msub w<msub_48>, w<quotient_46>, w14, w<mul_47>                              // ..............*.......................
        // str q<sub_7>, [x8]                                                           // .....................................*
        // add w<add_49>, w<column_word_30>, w<msub_48>                                 // ................*.....................
        // ldr q<input_10>, [x5, #16]                                                   // ......*...............................
        // sub w<sub_50>, w<column_word_30>, w<msub_48>                                 // .................*....................
        // add w<add_51>, w<add_49>, w15                                                // .................*....................
        // ldr q<input_11>, [x8, #16]                                                   // *.....................................
        // asr w<asr_52>, w<add_51>, #28                                                // ..................*...................
        // mul v<column_product_12>.4s, v<input_11>.4s, v<input_1>.s[2]                 // ......*...............................
        // msub w<msub_53>, w<asr_52>, w14, w<add_49>                                   // ...................*..................
        // add w<add_54>, w<sub_50>, w15                                                // ....................*.................
        // sqrdmulh v<column_quotient_13>.4s, v<input_11>.4s, v<input_1>.s[3]           // ....*.................................
        // asr w<asr_55>, w<add_54>, #28                                                // .....................*................
        // mls v<column_product_12>.4s, v<column_quotient_13>.4s, v28.4s                // ..........*...........................
        // msub w<msub_56>, w<asr_55>, w14, w<sub_50>                                   // ......................*...............
        // add v<add_14>.4s, v<input_10>.4s, v<column_product_12>.4s                    // ..................*...................
        // stp w<msub_41>, w<msub_53>, [x5, #48]                                        // .................................*....
        // stp w<msub_44>, w<msub_56>, [x8, #48]                                        // .........................*............
        // sub v<sub_15>.4s, v<input_10>.4s, v<column_product_12>.4s                    // ...............*......................
        // ldp w<column_word_57>, w<column_word_58>, [x5, #56]                          // ................*.....................
        // srshr v<reduce_quotient_16>.4s, v<add_14>.4s, #28                            // ....................*.................
        // ldp w<column_word_59>, w<column_word_60>, [x8, #56]                          // .*....................................
        // mls v<add_14>.4s, v<reduce_quotient_16>.4s, v28.4s                           // ......................*...............
        // smaddl x<rounded_product_61>, w<column_word_59>, w<column_word_28>, x13      // .....*................................
        // mul w<mul_63>, w<column_word_59>, w<column_word_27>                          // ........*.............................
        // srshr v<reduce_quotient_17>.4s, v<sub_15>.4s, #28                            // ...................*..................
        // asr x<quotient_62>, x<rounded_product_61>, #31                               // ............*.........................
        // mls v<sub_15>.4s, v<reduce_quotient_17>.4s, v28.4s                           // ........................*.............
        // msub w<msub_64>, w<quotient_62>, w14, w<mul_63>                              // .................*....................
        // add w<add_65>, w<column_word_57>, w<msub_64>                                 // .....................*................
        // str q<add_14>, [x5, #16]                                                     // ............................*.........
        // sub w<sub_66>, w<column_word_57>, w<msub_64>                                 // .....................*................
        // str q<sub_15>, [x8, #16]                                                     // ..................................*...
        // add w<add_67>, w<add_65>, w15                                                // .......................*..............
        // ldr q<input_18>, [x7, #16]                                                   // ...*..................................
        // asr w<asr_68>, w<add_67>, #28                                                // ........................*.............
        // msub w<msub_69>, w<asr_68>, w14, w<add_65>                                   // .........................*............
        // ldr q<input_19>, [x5, #32]                                                   // .....*................................
        // add w<add_70>, w<sub_66>, w15                                                // ........................*.............
        // ldr q<input_20>, [x8, #32]                                                   // ..*...................................
        // asr w<asr_71>, w<add_70>, #28                                                // .........................*............
        // msub w<msub_72>, w<asr_71>, w14, w<sub_66>                                   // ..........................*...........
        // mul v<column_product_21>.4s, v<input_20>.4s, v<input_18>.s[0]                // ............*.........................
        // smaddl x<rounded_product_73>, w<column_word_60>, w<column_word_28>, x13      // .............*........................
        // sqrdmulh v<column_quotient_22>.4s, v<input_20>.4s, v<input_18>.s[1]          // ........*.............................
        // mul w<mul_75>, w<column_word_60>, w<column_word_27>                          // ...............*......................
        // mls v<column_product_21>.4s, v<column_quotient_22>.4s, v28.4s                // ................*.....................
        // asr x<quotient_74>, x<rounded_product_73>, #31                               // .......................*..............
        // msub w<msub_76>, w<quotient_74>, w14, w<mul_75>                              // ........................*.............
        // add v<add_23>.4s, v<input_19>.4s, v<column_product_21>.4s                    // ......................*...............
        // add w<add_77>, w<column_word_58>, w<msub_76>                                 // .............................*........
        // sub v<sub_24>.4s, v<input_19>.4s, v<column_product_21>.4s                    // .....................*................
        // sub w<sub_78>, w<column_word_58>, w<msub_76>                                 // ..........................*...........
        // add w<add_79>, w<add_77>, w15                                                // ..............................*.......
        // srshr v<reduce_quotient_25>.4s, v<add_23>.4s, #28                            // .........................*............
        // asr w<asr_80>, w<add_79>, #28                                                // ...............................*......
        // mls v<add_23>.4s, v<reduce_quotient_25>.4s, v28.4s                           // ............................*.........
        // msub w<msub_81>, w<asr_80>, w14, w<add_77>                                   // ................................*.....
        // srshr v<reduce_quotient_26>.4s, v<sub_24>.4s, #28                            // .......................*..............
        // add w<add_82>, w<sub_78>, w15                                                // ...........................*..........
        // asr w<asr_83>, w<add_82>, #28                                                // ............................*.........
        // mls v<sub_24>.4s, v<reduce_quotient_26>.4s, v28.4s                           // ..........................*...........
        // msub w<msub_84>, w<asr_83>, w14, w<sub_78>                                   // .............................*........
        // str q<add_23>, [x5, #32]                                                     // ....................................*.
        // stp w<msub_69>, w<msub_81>, [x5, #56]                                        // ..................................*...
        // str q<sub_24>, [x8, #32]                                                     // ................................*.....
        // stp w<msub_72>, w<msub_84>, [x8, #56]                                        // ...............................*......

        slothy_zone9_end:
    add x5, x5, #64
    add x8, x8, #64
    add x7, x7, #32
    subs x10, x10, #64
    b.ne .Lwntt_inverse_reduced_loop
.Lwntt_inverse_reduced_next:
    mov x5, x8
    subs x9, x9, #1
    b.ne .Lwntt_inverse_reduced_group
    ret
.Lwntt_spectral_quartic_0000:

    // Use one twist for four quartic terms before a single signed REDC.
        slothy_zone10_begin:
                                                 // Instructions:    163
                                                 // Expected cycles: 40
                                                 // Expected IPC:    4.08
                                                 //
                                                 // ---------- cycle (expected) ----------->
                                                 // 0                        25
                                                 // |------------------------|--------------
        ldr q1, [x5]                             // *....................................... // @slothy:reads=["ntt_x5_0"]
        ldr q3, [x5, #32]                        // *....................................... // @slothy:reads=["ntt_x5_32"]
        ldr q4, [x5, #48]                        // *....................................... // @slothy:reads=["ntt_x5_48"]
        ldr q2, [x5, #16]                        // *....................................... // @slothy:reads=["ntt_x5_16"]
        ldr q8, [x8, #48]                        // .*...................................... // @slothy:reads=["ntt_x8_48"]
        ldr d0, [x7]                             // .*...................................... // @slothy:reads=["ntt_x7_0"]
        add v5.4S, v1.4S, v3.4S                  // .*......................................
        ldr q6, [x8, #16]                        // .*...................................... // @slothy:reads=["ntt_x8_16"]
        ldr q7, [x8, #32]                        // ..*..................................... // @slothy:reads=["ntt_x8_32"]
        sub v1.4S, v1.4S, v3.4S                  // ..*.....................................
        add v3.4S, v2.4S, v4.4S                  // ..*.....................................
        sub v2.4S, v2.4S, v4.4S                  // ..*.....................................
        mul v4.4S, v2.4S, v0.S[0]                // ...*....................................
        sqrdmulh v2.4S, v2.4S, v0.S[1]           // ...*....................................
        mls v4.4S, v2.4S, v28.4S                 // ...*....................................
        add v2.4S, v5.4S, v3.4S                  // ...*....................................
        sub v3.4S, v5.4S, v3.4S                  // ....*...................................
        add v5.4S, v1.4S, v4.4S                  // ....*...................................
        sub v1.4S, v1.4S, v4.4S                  // ....*...................................
        ldr q4, [x8]                             // ....*................................... // @slothy:reads=["ntt_x8_0"]
        add v9.4S, v4.4S, v7.4S                  // .....*..................................
        sub v4.4S, v4.4S, v7.4S                  // .....*..................................
        add v7.4S, v6.4S, v8.4S                  // .....*..................................
        sub v6.4S, v6.4S, v8.4S                  // .....*..................................
        mul v8.4S, v6.4S, v0.S[0]                // ......*.................................
        sqrdmulh v0.4S, v6.4S, v0.S[1]           // ......*.................................
        mls v8.4S, v0.4S, v28.4S                 // ......*.................................
        add v0.4S, v9.4S, v7.4S                  // ......*.................................
        sub v6.4S, v9.4S, v7.4S                  // .......*................................
        add v7.4S, v4.4S, v8.4S                  // .......*................................
        sub v4.4S, v4.4S, v8.4S                  // .......*................................
        ldr q8, [x12]                            // .......*................................ // @slothy:reads=["ntt_x12_0"]
        ldr q9, [x12, #16]                       // ........*............................... // @slothy:reads=["ntt_x12_16"]
        mul v10.4S, v0.4S, v8.S[0]               // ........*...............................
        umov w16, v1.s[0]                        // ........*...............................
        sqrdmulh v11.4S, v0.4S, v8.S[1]          // ........*...............................
        umov w17, v1.s[1]                        // .........*..............................
        mls v10.4S, v11.4S, v28.4S               // .........*..............................
        umov w19, v1.s[2]                        // .........*..............................
        smull v11.2D, v0.2S, v2.S[0]             // .........*..............................
        umov w20, v1.s[3]                        // ..........*.............................
        smull2 v1.2D, v0.4S, v2.S[0]             // ..........*.............................
        umov w21, v4.s[0]                        // ..........*.............................
        ext v12.16B, v10.16B, v0.16B, #12        // ..........*.............................
        umov w22, v4.s[1]                        // ...........*............................
        smlal v11.2D, v12.2S, v2.S[1]            // ...........*............................
        umov w23, v4.s[2]                        // ...........*............................
        smlal2 v1.2D, v12.4S, v2.S[1]            // ...........*............................
        umov w24, v4.s[3]                        // ............*...........................
        ext v4.16B, v10.16B, v0.16B, #8          // ............*...........................
        umov w25, v29.s[0]                       // ............*...........................
        smlal v11.2D, v4.2S, v2.S[2]             // ............*...........................
        neg x26, x14                             // .............*..........................
        smlal2 v1.2D, v4.4S, v2.S[2]             // .............*..........................
        smull x27, w16, w24                      // .............*..........................
        ext v0.16B, v10.16B, v0.16B, #4          // .............*..........................
        smaddl x27, w17, w23, x27                // ..............*.........................
        smlal v11.2D, v0.2S, v2.S[3]             // ..............*.........................
        smaddl x27, w19, w22, x27                // ..............*.........................
        smlal2 v1.2D, v0.4S, v2.S[3]             // ..............*.........................
        smaddl x27, w20, w21, x27                // ...............*........................
        uzp1 v0.4S, v11.4S, v1.4S                // ...............*........................
        mul w28, w27, w25                        // ...............*........................
        mul v0.4S, v0.4S, v29.4S                 // ...............*........................
        smaddl x27, w28, w26, x27                // ................*.......................
        smlsl v11.2D, v0.2S, v28.2S              // ................*.......................
        asr x27, x27, #32                        // ................*.......................
        smlsl2 v1.2D, v0.4S, v28.4S              // ................*.......................
        dup v0.4S, w27                           // .................*......................
        uzp2 v1.4S, v11.4S, v1.4S                // .................*......................
        ldp w27, w28, [x12, #24]                 // .................*...................... // @slothy:reads=["ntt_x12_24", "ntt_x12_28"]
        mul v2.4S, v6.4S, v8.S[2]                // .................*......................
        smaddl x28, w24, w28, x13                // ..................*.....................
        sqrdmulh v4.4S, v6.4S, v8.S[3]           // ..................*.....................
        asr x28, x28, #31                        // ..................*.....................
        mul w24, w24, w27                        // ..................*.....................
        smull x27, w16, w23                      // ...................*....................
        msub w24, w28, w14, w24                  // ...................*....................
        smull2 v8.2D, v6.4S, v3.S[0]             // ...................*....................
        smaddl x27, w17, w22, x27                // ...................*....................
        smaddl x27, w19, w21, x27                // ....................*...................
        mls v2.4S, v4.4S, v28.4S                 // ....................*...................
        smaddl x27, w20, w24, x27                // ....................*...................
        smull v4.2D, v6.2S, v3.S[0]              // ....................*...................
        mul w28, w27, w25                        // .....................*..................
        smaddl x27, w28, w26, x27                // .....................*..................
        ext v10.16B, v2.16B, v6.16B, #12         // .....................*..................
        asr x27, x27, #32                        // .....................*..................
        smlal v4.2D, v10.2S, v3.S[1]             // ......................*.................
        smlal2 v8.2D, v10.4S, v3.S[1]            // ......................*.................
        ext v10.16B, v2.16B, v6.16B, #8          // ......................*.................
        ext v2.16B, v2.16B, v6.16B, #4           // ......................*.................
        smlal v4.2D, v10.2S, v3.S[2]             // .......................*................
        ins v0.s[2], w27                         // .......................*................
        smlal2 v8.2D, v10.4S, v3.S[2]            // .......................*................
        smlal v4.2D, v2.2S, v3.S[3]              // .......................*................
        ldp w27, w28, [x12, #24]                 // ........................*............... // @slothy:reads=["ntt_x12_24", "ntt_x12_28"]
        smlal2 v8.2D, v2.4S, v3.S[3]             // ........................*...............
        smaddl x28, w23, w28, x13                // ........................*...............
        uzp1 v2.4S, v4.4S, v8.4S                 // ........................*...............
        asr x28, x28, #31                        // .........................*..............
        mul v2.4S, v2.4S, v29.4S                 // .........................*..............
        mul w23, w23, w27                        // .........................*..............
        smlsl v4.2D, v2.2S, v28.2S               // .........................*..............
        msub w23, w28, w14, w23                  // ..........................*.............
        smlsl2 v8.2D, v2.4S, v28.4S              // ..........................*.............
        smull x27, w16, w22                      // ..........................*.............
        uzp2 v2.4S, v4.4S, v8.4S                 // ..........................*.............
        smaddl x27, w17, w21, x27                // ...........................*............
        mul v3.4S, v7.4S, v9.S[0]                // ...........................*............
        smaddl x27, w19, w24, x27                // ...........................*............
        sqrdmulh v4.4S, v7.4S, v9.S[1]           // ...........................*............
        smaddl x27, w20, w23, x27                // ............................*...........
        mls v3.4S, v4.4S, v28.4S                 // ............................*...........
        mul w28, w27, w25                        // ............................*...........
        smull v4.2D, v7.2S, v5.S[0]              // ............................*...........
        smaddl x27, w28, w26, x27                // .............................*..........
        smull2 v6.2D, v7.4S, v5.S[0]             // .............................*..........
        asr x27, x27, #32                        // .............................*..........
        ext v8.16B, v3.16B, v7.16B, #12          // .............................*..........
        ins v0.s[1], w27                         // ..............................*.........
        smlal v4.2D, v8.2S, v5.S[1]              // ..............................*.........
        ldp w27, w28, [x12, #24]                 // ..............................*......... // @slothy:reads=["ntt_x12_24", "ntt_x12_28"]
        smlal2 v6.2D, v8.4S, v5.S[1]             // ..............................*.........
        smaddl x28, w22, w28, x13                // ...............................*........
        ext v8.16B, v3.16B, v7.16B, #8           // ...............................*........
        asr x28, x28, #31                        // ...............................*........
        smlal v4.2D, v8.2S, v5.S[2]              // ...............................*........
        mul w22, w22, w27                        // ................................*.......
        smlal2 v6.2D, v8.4S, v5.S[2]             // ................................*.......
        msub w22, w28, w14, w22                  // ................................*.......
        ext v3.16B, v3.16B, v7.16B, #4           // ................................*.......
        smull x16, w16, w21                      // .................................*......
        smlal v4.2D, v3.2S, v5.S[3]              // .................................*......
        smaddl x16, w17, w24, x16                // .................................*......
        smlal2 v6.2D, v3.4S, v5.S[3]             // .................................*......
        smaddl x16, w19, w23, x16                // ..................................*.....
        uzp1 v3.4S, v4.4S, v6.4S                 // ..................................*.....
        smaddl x16, w20, w22, x16                // ..................................*.....
        mul v3.4S, v3.4S, v29.4S                 // ..................................*.....
        mul w17, w16, w25                        // ...................................*....
        smlsl v4.2D, v3.2S, v28.2S               // ...................................*....
        smaddl x16, w17, w26, x16                // ...................................*....
        smlsl2 v6.2D, v3.4S, v28.4S              // ...................................*....
        asr x16, x16, #32                        // ....................................*...
        uzp2 v3.4S, v4.4S, v6.4S                 // ....................................*...
        ins v0.s[0], w16                         // ....................................*...
        ldr d4, [x7, #8]                         // ....................................*... // @slothy:reads=["ntt_x7_8"]
        add v5.4S, v1.4S, v2.4S                  // .....................................*..
        sub v1.4S, v1.4S, v2.4S                  // .....................................*..
        add v2.4S, v3.4S, v0.4S                  // .....................................*..
        sub v0.4S, v3.4S, v0.4S                  // .....................................*..
        add v3.4S, v5.4S, v2.4S                  // ......................................*.
        sub v2.4S, v5.4S, v2.4S                  // ......................................*.
        mul v5.4S, v0.4S, v4.S[0]                // ......................................*.
        str q3, [x5]                             // ......................................*. // @slothy:writes=["ntt_x5_0"]
        sqrdmulh v0.4S, v0.4S, v4.S[1]           // .......................................*
        str q2, [x5, #32]                        // .......................................* // @slothy:writes=["ntt_x5_32"]
        mls v5.4S, v0.4S, v28.4S                 // .......................................*
        add v0.4S, v1.4S, v5.4S                  // .......................................*
        sub v1.4S, v1.4S, v5.4S                  // ........................................*
        str q0, [x5, #16]                        // ........................................* // @slothy:writes=["ntt_x5_16"]
        str q1, [x5, #48]                        // ........................................* // @slothy:writes=["ntt_x5_48"]

                                                  // ----------- cycle (expected) ----------->
                                                  // 0                        25
                                                  // |------------------------|---------------
        // ldr d0, [x7]                           // .*.......................................
        // ldr q1, [x5]                           // *........................................
        // ldr q2, [x5, #16]                      // *........................................
        // ldr q3, [x5, #32]                      // *........................................
        // ldr q4, [x5, #48]                      // *........................................
        // add v5.4S, v1.4S, v3.4S                // .*.......................................
        // sub v1.4S, v1.4S, v3.4S                // ..*......................................
        // add v3.4S, v2.4S, v4.4S                // ..*......................................
        // sub v2.4S, v2.4S, v4.4S                // ..*......................................
        // mul v4.4S, v2.4S, v0.S[0]              // ...*.....................................
        // sqrdmulh v2.4S, v2.4S, v0.S[1]         // ...*.....................................
        // mls v4.4S, v2.4S, v28.4S               // ...*.....................................
        // add v2.4S, v5.4S, v3.4S                // ...*.....................................
        // sub v3.4S, v5.4S, v3.4S                // ....*....................................
        // add v5.4S, v1.4S, v4.4S                // ....*....................................
        // sub v1.4S, v1.4S, v4.4S                // ....*....................................
        // ldr q4, [x8]                           // ....*....................................
        // ldr q6, [x8, #16]                      // .*.......................................
        // ldr q7, [x8, #32]                      // ..*......................................
        // ldr q8, [x8, #48]                      // .*.......................................
        // add v9.4S, v4.4S, v7.4S                // .....*...................................
        // sub v4.4S, v4.4S, v7.4S                // .....*...................................
        // add v7.4S, v6.4S, v8.4S                // .....*...................................
        // sub v6.4S, v6.4S, v8.4S                // .....*...................................
        // mul v8.4S, v6.4S, v0.S[0]              // ......*..................................
        // sqrdmulh v0.4S, v6.4S, v0.S[1]         // ......*..................................
        // mls v8.4S, v0.4S, v28.4S               // ......*..................................
        // add v0.4S, v9.4S, v7.4S                // ......*..................................
        // sub v6.4S, v9.4S, v7.4S                // .......*.................................
        // add v7.4S, v4.4S, v8.4S                // .......*.................................
        // sub v4.4S, v4.4S, v8.4S                // .......*.................................
        // ldr q8, [x12]                          // .......*.................................
        // ldr q9, [x12, #16]                     // ........*................................
        // mul v10.4S, v0.4S, v8.S[0]             // ........*................................
        // umov w16, v1.s[0]                      // ........*................................
        // sqrdmulh v11.4S, v0.4S, v8.S[1]        // ........*................................
        // umov w17, v1.s[1]                      // .........*...............................
        // mls v10.4S, v11.4S, v28.4S             // .........*...............................
        // umov w19, v1.s[2]                      // .........*...............................
        // smull v11.2D, v0.2S, v2.S[0]           // .........*...............................
        // umov w20, v1.s[3]                      // ..........*..............................
        // smull2 v1.2D, v0.4S, v2.S[0]           // ..........*..............................
        // umov w21, v4.s[0]                      // ..........*..............................
        // ext v12.16B, v10.16B, v0.16B, #12      // ..........*..............................
        // umov w22, v4.s[1]                      // ...........*.............................
        // smlal v11.2D, v12.2S, v2.S[1]          // ...........*.............................
        // umov w23, v4.s[2]                      // ...........*.............................
        // smlal2 v1.2D, v12.4S, v2.S[1]          // ...........*.............................
        // umov w24, v4.s[3]                      // ............*............................
        // ext v4.16B, v10.16B, v0.16B, #8        // ............*............................
        // umov w25, v29.s[0]                     // ............*............................
        // smlal v11.2D, v4.2S, v2.S[2]           // ............*............................
        // neg x26, x14                           // .............*...........................
        // smlal2 v1.2D, v4.4S, v2.S[2]           // .............*...........................
        // smull x27, w16, w24                    // .............*...........................
        // ext v0.16B, v10.16B, v0.16B, #4        // .............*...........................
        // smaddl x27, w17, w23, x27              // ..............*..........................
        // smlal v11.2D, v0.2S, v2.S[3]           // ..............*..........................
        // smaddl x27, w19, w22, x27              // ..............*..........................
        // smlal2 v1.2D, v0.4S, v2.S[3]           // ..............*..........................
        // smaddl x27, w20, w21, x27              // ...............*.........................
        // uzp1 v0.4S, v11.4S, v1.4S              // ...............*.........................
        // mul w28, w27, w25                      // ...............*.........................
        // mul v0.4S, v0.4S, v29.4S               // ...............*.........................
        // smaddl x27, w28, w26, x27              // ................*........................
        // smlsl v11.2D, v0.2S, v28.2S            // ................*........................
        // asr x27, x27, #32                      // ................*........................
        // smlsl2 v1.2D, v0.4S, v28.4S            // ................*........................
        // dup v0.4S, w27                         // .................*.......................
        // uzp2 v1.4S, v11.4S, v1.4S              // .................*.......................
        // ldp w27, w28, [x12, #24]               // .................*.......................
        // mul v2.4S, v6.4S, v8.S[2]              // .................*.......................
        // smaddl x28, w24, w28, x13              // ..................*......................
        // sqrdmulh v4.4S, v6.4S, v8.S[3]         // ..................*......................
        // asr x28, x28, #31                      // ..................*......................
        // mls v2.4S, v4.4S, v28.4S               // ....................*....................
        // mul w24, w24, w27                      // ..................*......................
        // smull v4.2D, v6.2S, v3.S[0]            // ....................*....................
        // msub w24, w28, w14, w24                // ...................*.....................
        // smull2 v8.2D, v6.4S, v3.S[0]           // ...................*.....................
        // smull x27, w16, w23                    // ...................*.....................
        // ext v10.16B, v2.16B, v6.16B, #12       // .....................*...................
        // smaddl x27, w17, w22, x27              // ...................*.....................
        // smlal v4.2D, v10.2S, v3.S[1]           // ......................*..................
        // smaddl x27, w19, w21, x27              // ....................*....................
        // smlal2 v8.2D, v10.4S, v3.S[1]          // ......................*..................
        // smaddl x27, w20, w24, x27              // ....................*....................
        // ext v10.16B, v2.16B, v6.16B, #8        // ......................*..................
        // mul w28, w27, w25                      // .....................*...................
        // smlal v4.2D, v10.2S, v3.S[2]           // .......................*.................
        // smaddl x27, w28, w26, x27              // .....................*...................
        // smlal2 v8.2D, v10.4S, v3.S[2]          // .......................*.................
        // asr x27, x27, #32                      // .....................*...................
        // ext v2.16B, v2.16B, v6.16B, #4         // ......................*..................
        // ins v0.s[2], w27                       // .......................*.................
        // smlal v4.2D, v2.2S, v3.S[3]            // .......................*.................
        // ldp w27, w28, [x12, #24]               // ........................*................
        // smlal2 v8.2D, v2.4S, v3.S[3]           // ........................*................
        // smaddl x28, w23, w28, x13              // ........................*................
        // uzp1 v2.4S, v4.4S, v8.4S               // ........................*................
        // asr x28, x28, #31                      // .........................*...............
        // mul v2.4S, v2.4S, v29.4S               // .........................*...............
        // mul w23, w23, w27                      // .........................*...............
        // smlsl v4.2D, v2.2S, v28.2S             // .........................*...............
        // msub w23, w28, w14, w23                // ..........................*..............
        // smlsl2 v8.2D, v2.4S, v28.4S            // ..........................*..............
        // smull x27, w16, w22                    // ..........................*..............
        // uzp2 v2.4S, v4.4S, v8.4S               // ..........................*..............
        // smaddl x27, w17, w21, x27              // ...........................*.............
        // mul v3.4S, v7.4S, v9.S[0]              // ...........................*.............
        // smaddl x27, w19, w24, x27              // ...........................*.............
        // sqrdmulh v4.4S, v7.4S, v9.S[1]         // ...........................*.............
        // smaddl x27, w20, w23, x27              // ............................*............
        // mls v3.4S, v4.4S, v28.4S               // ............................*............
        // mul w28, w27, w25                      // ............................*............
        // smull v4.2D, v7.2S, v5.S[0]            // ............................*............
        // smaddl x27, w28, w26, x27              // .............................*...........
        // smull2 v6.2D, v7.4S, v5.S[0]           // .............................*...........
        // asr x27, x27, #32                      // .............................*...........
        // ext v8.16B, v3.16B, v7.16B, #12        // .............................*...........
        // ins v0.s[1], w27                       // ..............................*..........
        // smlal v4.2D, v8.2S, v5.S[1]            // ..............................*..........
        // ldp w27, w28, [x12, #24]               // ..............................*..........
        // smlal2 v6.2D, v8.4S, v5.S[1]           // ..............................*..........
        // smaddl x28, w22, w28, x13              // ...............................*.........
        // ext v8.16B, v3.16B, v7.16B, #8         // ...............................*.........
        // asr x28, x28, #31                      // ...............................*.........
        // smlal v4.2D, v8.2S, v5.S[2]            // ...............................*.........
        // mul w22, w22, w27                      // ................................*........
        // smlal2 v6.2D, v8.4S, v5.S[2]           // ................................*........
        // msub w22, w28, w14, w22                // ................................*........
        // ext v3.16B, v3.16B, v7.16B, #4         // ................................*........
        // smull x16, w16, w21                    // .................................*.......
        // smlal v4.2D, v3.2S, v5.S[3]            // .................................*.......
        // smaddl x16, w17, w24, x16              // .................................*.......
        // smlal2 v6.2D, v3.4S, v5.S[3]           // .................................*.......
        // smaddl x16, w19, w23, x16              // ..................................*......
        // uzp1 v3.4S, v4.4S, v6.4S               // ..................................*......
        // smaddl x16, w20, w22, x16              // ..................................*......
        // mul v3.4S, v3.4S, v29.4S               // ..................................*......
        // mul w17, w16, w25                      // ...................................*.....
        // smlsl v4.2D, v3.2S, v28.2S             // ...................................*.....
        // smaddl x16, w17, w26, x16              // ...................................*.....
        // smlsl2 v6.2D, v3.4S, v28.4S            // ...................................*.....
        // asr x16, x16, #32                      // ....................................*....
        // uzp2 v3.4S, v4.4S, v6.4S               // ....................................*....
        // ins v0.s[0], w16                       // ....................................*....
        // ldr d4, [x7, #8]                       // ....................................*....
        // add v5.4S, v1.4S, v2.4S                // .....................................*...
        // sub v1.4S, v1.4S, v2.4S                // .....................................*...
        // add v2.4S, v3.4S, v0.4S                // .....................................*...
        // sub v0.4S, v3.4S, v0.4S                // .....................................*...
        // add v3.4S, v5.4S, v2.4S                // ......................................*..
        // sub v2.4S, v5.4S, v2.4S                // ......................................*..
        // mul v5.4S, v0.4S, v4.S[0]              // ......................................*..
        // sqrdmulh v0.4S, v0.4S, v4.S[1]         // .......................................*.
        // mls v5.4S, v0.4S, v28.4S               // .......................................*.
        // add v0.4S, v1.4S, v5.4S                // .......................................*.
        // sub v1.4S, v1.4S, v5.4S                // ........................................*
        // str q3, [x5]                           // ......................................*..
        // str q0, [x5, #16]                      // ........................................*
        // str q2, [x5, #32]                      // .......................................*.
        // str q1, [x5, #48]                      // ........................................*

        slothy_zone10_end:
    add x5, x5, #64
    add x8, x8, #64
    add x12, x12, #32
    subs x9, x9, #64
    b.ne .Lwntt_spectral_quartic_0000
    ret
.Lwntt_spectral_quartic_2000:

    // Use one twist for four quartic terms before a single signed REDC.
        slothy_zone11_begin:
                                                 // Instructions:    165
                                                 // Expected cycles: 41
                                                 // Expected IPC:    4.02
                                                 //
                                                 // ----------- cycle (expected) ----------->
                                                 // 0                        25
                                                 // |------------------------|---------------
        ldr q3, [x5, #32]                        // *........................................ // @slothy:reads=["ntt_x5_32"]
        ldr q1, [x5]                             // *........................................ // @slothy:reads=["ntt_x5_0"]
        ldr q2, [x5, #16]                        // *........................................ // @slothy:reads=["ntt_x5_16"]
        ldr q4, [x5, #48]                        // *........................................ // @slothy:reads=["ntt_x5_48"]
        ldr q6, [x8, #16]                        // .*....................................... // @slothy:reads=["ntt_x8_16"]
        ldr d0, [x7]                             // .*....................................... // @slothy:reads=["ntt_x7_0"]
        ldr q7, [x8, #32]                        // .*....................................... // @slothy:reads=["ntt_x8_32"]
        add v5.4S, v1.4S, v3.4S                  // .*.......................................
        ldr q8, [x8, #48]                        // ..*...................................... // @slothy:reads=["ntt_x8_48"]
        sub v1.4S, v1.4S, v3.4S                  // ..*......................................
        add v3.4S, v2.4S, v4.4S                  // ..*......................................
        sub v2.4S, v2.4S, v4.4S                  // ..*......................................
        mul v4.4S, v2.4S, v0.S[0]                // ...*.....................................
        sqrdmulh v2.4S, v2.4S, v0.S[1]           // ...*.....................................
        mls v4.4S, v2.4S, v28.4S                 // ...*.....................................
        add v2.4S, v5.4S, v3.4S                  // ...*.....................................
        sub v3.4S, v5.4S, v3.4S                  // ....*....................................
        add v5.4S, v1.4S, v4.4S                  // ....*....................................
        sub v1.4S, v1.4S, v4.4S                  // ....*....................................
        ldr q4, [x8]                             // ....*.................................... // @slothy:reads=["ntt_x8_0"]
        add v9.4S, v4.4S, v7.4S                  // .....*...................................
        sub v4.4S, v4.4S, v7.4S                  // .....*...................................
        add v7.4S, v6.4S, v8.4S                  // .....*...................................
        sub v6.4S, v6.4S, v8.4S                  // .....*...................................
        mul v8.4S, v6.4S, v0.S[0]                // ......*..................................
        sqrdmulh v0.4S, v6.4S, v0.S[1]           // ......*..................................
        mls v8.4S, v0.4S, v28.4S                 // ......*..................................
        add v0.4S, v9.4S, v7.4S                  // ......*..................................
        sub v6.4S, v9.4S, v7.4S                  // .......*.................................
        add v7.4S, v4.4S, v8.4S                  // .......*.................................
        sub v4.4S, v4.4S, v8.4S                  // .......*.................................
        ldr q8, [x12]                            // .......*................................. // @slothy:reads=["ntt_x12_0"]
        ldr q9, [x12, #16]                       // ........*................................ // @slothy:reads=["ntt_x12_16"]
        mul v10.4S, v0.4S, v8.S[0]               // ........*................................
        umov w16, v1.s[0]                        // ........*................................
        sqrdmulh v11.4S, v0.4S, v8.S[1]          // ........*................................
        umov w17, v1.s[1]                        // .........*...............................
        mls v10.4S, v11.4S, v28.4S               // .........*...............................
        umov w19, v1.s[2]                        // .........*...............................
        smull v11.2D, v0.2S, v2.S[0]             // .........*...............................
        umov w20, v1.s[3]                        // ..........*..............................
        smull2 v1.2D, v0.4S, v2.S[0]             // ..........*..............................
        umov w21, v4.s[0]                        // ..........*..............................
        ext v12.16B, v10.16B, v0.16B, #12        // ..........*..............................
        umov w22, v4.s[1]                        // ...........*.............................
        smlal v11.2D, v12.2S, v2.S[1]            // ...........*.............................
        umov w23, v4.s[2]                        // ...........*.............................
        smlal2 v1.2D, v12.4S, v2.S[1]            // ...........*.............................
        umov w24, v4.s[3]                        // ............*............................
        ext v4.16B, v10.16B, v0.16B, #8          // ............*............................
        umov w25, v29.s[0]                       // ............*............................
        smlal v11.2D, v4.2S, v2.S[2]             // ............*............................
        neg x26, x14                             // .............*...........................
        smlal2 v1.2D, v4.4S, v2.S[2]             // .............*...........................
        smull x27, w16, w24                      // .............*...........................
        ext v0.16B, v10.16B, v0.16B, #4          // .............*...........................
        smaddl x27, w17, w23, x27                // ..............*..........................
        smlal v11.2D, v0.2S, v2.S[3]             // ..............*..........................
        smaddl x27, w19, w22, x27                // ..............*..........................
        smlal2 v1.2D, v0.4S, v2.S[3]             // ..............*..........................
        smaddl x27, w20, w21, x27                // ...............*.........................
        uzp1 v0.4S, v11.4S, v1.4S                // ...............*.........................
        mul w28, w27, w25                        // ...............*.........................
        mul v0.4S, v0.4S, v29.4S                 // ...............*.........................
        smaddl x27, w28, w26, x27                // ................*........................
        smlsl v11.2D, v0.2S, v28.2S              // ................*........................
        asr x27, x27, #32                        // ................*........................
        smlsl2 v1.2D, v0.4S, v28.4S              // ................*........................
        dup v0.4S, w27                           // .................*.......................
        uzp2 v1.4S, v11.4S, v1.4S                // .................*.......................
        ldp w27, w28, [x12, #24]                 // .................*....................... // @slothy:reads=["ntt_x12_24", "ntt_x12_28"]
        srshr v2.4S, v1.4S, #28                  // .................*.......................
        smaddl x28, w24, w28, x13                // ..................*......................
        mls v1.4S, v2.4S, v28.4S                 // ..................*......................
        asr x28, x28, #31                        // ..................*......................
        mul w24, w24, w27                        // ..................*......................
        sqrdmulh v4.4S, v6.4S, v8.S[3]           // ...................*.....................
        smull x27, w16, w23                      // ...................*.....................
        msub w24, w28, w14, w24                  // ...................*.....................
        mul v2.4S, v6.4S, v8.S[2]                // ...................*.....................
        smaddl x27, w17, w22, x27                // ....................*....................
        smull2 v8.2D, v6.4S, v3.S[0]             // ....................*....................
        smaddl x27, w19, w21, x27                // ....................*....................
        smaddl x27, w20, w24, x27                // ....................*....................
        mls v2.4S, v4.4S, v28.4S                 // .....................*...................
        smull v4.2D, v6.2S, v3.S[0]              // .....................*...................
        mul w28, w27, w25                        // .....................*...................
        smaddl x27, w28, w26, x27                // .....................*...................
        ext v10.16B, v2.16B, v6.16B, #12         // ......................*..................
        asr x27, x27, #32                        // ......................*..................
        smlal v4.2D, v10.2S, v3.S[1]             // ......................*..................
        smlal2 v8.2D, v10.4S, v3.S[1]            // ......................*..................
        ext v10.16B, v2.16B, v6.16B, #8          // .......................*.................
        smlal v4.2D, v10.2S, v3.S[2]             // .......................*.................
        ins v0.s[2], w27                         // .......................*.................
        smlal2 v8.2D, v10.4S, v3.S[2]            // .......................*.................
        ext v2.16B, v2.16B, v6.16B, #4           // ........................*................
        ldp w27, w28, [x12, #24]                 // ........................*................ // @slothy:reads=["ntt_x12_24", "ntt_x12_28"]
        smlal v4.2D, v2.2S, v3.S[3]              // ........................*................
        smaddl x28, w23, w28, x13                // ........................*................
        smlal2 v8.2D, v2.4S, v3.S[3]             // .........................*...............
        asr x28, x28, #31                        // .........................*...............
        uzp1 v2.4S, v4.4S, v8.4S                 // .........................*...............
        mul w23, w23, w27                        // .........................*...............
        mul v2.4S, v2.4S, v29.4S                 // ..........................*..............
        msub w23, w28, w14, w23                  // ..........................*..............
        smlsl v4.2D, v2.2S, v28.2S               // ..........................*..............
        smull x27, w16, w22                      // ..........................*..............
        smlsl2 v8.2D, v2.4S, v28.4S              // ...........................*.............
        smaddl x27, w17, w21, x27                // ...........................*.............
        uzp2 v2.4S, v4.4S, v8.4S                 // ...........................*.............
        smaddl x27, w19, w24, x27                // ...........................*.............
        mul v3.4S, v7.4S, v9.S[0]                // ............................*............
        smaddl x27, w20, w23, x27                // ............................*............
        sqrdmulh v4.4S, v7.4S, v9.S[1]           // ............................*............
        mul w28, w27, w25                        // ............................*............
        mls v3.4S, v4.4S, v28.4S                 // .............................*...........
        smaddl x27, w28, w26, x27                // .............................*...........
        smull v4.2D, v7.2S, v5.S[0]              // .............................*...........
        asr x27, x27, #32                        // .............................*...........
        smull2 v6.2D, v7.4S, v5.S[0]             // ..............................*..........
        ins v0.s[1], w27                         // ..............................*..........
        ext v8.16B, v3.16B, v7.16B, #12          // ..............................*..........
        ldp w27, w28, [x12, #24]                 // ..............................*.......... // @slothy:reads=["ntt_x12_24", "ntt_x12_28"]
        smlal v4.2D, v8.2S, v5.S[1]              // ...............................*.........
        smaddl x28, w22, w28, x13                // ...............................*.........
        smlal2 v6.2D, v8.4S, v5.S[1]             // ...............................*.........
        asr x28, x28, #31                        // ...............................*.........
        ext v8.16B, v3.16B, v7.16B, #8           // ................................*........
        mul w22, w22, w27                        // ................................*........
        smlal v4.2D, v8.2S, v5.S[2]              // ................................*........
        msub w22, w28, w14, w22                  // ................................*........
        smlal2 v6.2D, v8.4S, v5.S[2]             // .................................*.......
        smull x16, w16, w21                      // .................................*.......
        ext v3.16B, v3.16B, v7.16B, #4           // .................................*.......
        smaddl x16, w17, w24, x16                // .................................*.......
        smlal v4.2D, v3.2S, v5.S[3]              // ..................................*......
        smaddl x16, w19, w23, x16                // ..................................*......
        smlal2 v6.2D, v3.4S, v5.S[3]             // ..................................*......
        smaddl x16, w20, w22, x16                // ..................................*......
        uzp1 v3.4S, v4.4S, v6.4S                 // ...................................*.....
        mul w17, w16, w25                        // ...................................*.....
        mul v3.4S, v3.4S, v29.4S                 // ...................................*.....
        smaddl x16, w17, w26, x16                // ...................................*.....
        smlsl v4.2D, v3.2S, v28.2S               // ....................................*....
        asr x16, x16, #32                        // ....................................*....
        smlsl2 v6.2D, v3.4S, v28.4S              // ....................................*....
        uzp2 v3.4S, v4.4S, v6.4S                 // ....................................*....
        ldr d4, [x7, #8]                         // .....................................*... // @slothy:reads=["ntt_x7_8"]
        add v5.4S, v1.4S, v2.4S                  // .....................................*...
        sub v1.4S, v1.4S, v2.4S                  // .....................................*...
        ins v0.s[0], w16                         // .....................................*...
        add v2.4S, v3.4S, v0.4S                  // ......................................*..
        sub v0.4S, v3.4S, v0.4S                  // ......................................*..
        add v3.4S, v5.4S, v2.4S                  // ......................................*..
        sub v2.4S, v5.4S, v2.4S                  // ......................................*..
        mul v5.4S, v0.4S, v4.S[0]                // .......................................*.
        str q3, [x5]                             // .......................................*. // @slothy:writes=["ntt_x5_0"]
        sqrdmulh v0.4S, v0.4S, v4.S[1]           // .......................................*.
        str q2, [x5, #32]                        // .......................................*. // @slothy:writes=["ntt_x5_32"]
        mls v5.4S, v0.4S, v28.4S                 // ........................................*
        add v0.4S, v1.4S, v5.4S                  // ........................................*
        sub v1.4S, v1.4S, v5.4S                  // ........................................*
        str q0, [x5, #16]                        // ........................................* // @slothy:writes=["ntt_x5_16"]
        str q1, [x5, #48]                        // .........................................* // @slothy:writes=["ntt_x5_48"]

                                                  // ----------- cycle (expected) ------------>
                                                  // 0                        25
                                                  // |------------------------|----------------
        // ldr d0, [x7]                           // .*........................................
        // ldr q1, [x5]                           // *.........................................
        // ldr q2, [x5, #16]                      // *.........................................
        // ldr q3, [x5, #32]                      // *.........................................
        // ldr q4, [x5, #48]                      // *.........................................
        // add v5.4S, v1.4S, v3.4S                // .*........................................
        // sub v1.4S, v1.4S, v3.4S                // ..*.......................................
        // add v3.4S, v2.4S, v4.4S                // ..*.......................................
        // sub v2.4S, v2.4S, v4.4S                // ..*.......................................
        // mul v4.4S, v2.4S, v0.S[0]              // ...*......................................
        // sqrdmulh v2.4S, v2.4S, v0.S[1]         // ...*......................................
        // mls v4.4S, v2.4S, v28.4S               // ...*......................................
        // add v2.4S, v5.4S, v3.4S                // ...*......................................
        // sub v3.4S, v5.4S, v3.4S                // ....*.....................................
        // add v5.4S, v1.4S, v4.4S                // ....*.....................................
        // sub v1.4S, v1.4S, v4.4S                // ....*.....................................
        // ldr q4, [x8]                           // ....*.....................................
        // ldr q6, [x8, #16]                      // .*........................................
        // ldr q7, [x8, #32]                      // .*........................................
        // ldr q8, [x8, #48]                      // ..*.......................................
        // add v9.4S, v4.4S, v7.4S                // .....*....................................
        // sub v4.4S, v4.4S, v7.4S                // .....*....................................
        // add v7.4S, v6.4S, v8.4S                // .....*....................................
        // sub v6.4S, v6.4S, v8.4S                // .....*....................................
        // mul v8.4S, v6.4S, v0.S[0]              // ......*...................................
        // sqrdmulh v0.4S, v6.4S, v0.S[1]         // ......*...................................
        // mls v8.4S, v0.4S, v28.4S               // ......*...................................
        // add v0.4S, v9.4S, v7.4S                // ......*...................................
        // sub v6.4S, v9.4S, v7.4S                // .......*..................................
        // add v7.4S, v4.4S, v8.4S                // .......*..................................
        // sub v4.4S, v4.4S, v8.4S                // .......*..................................
        // ldr q8, [x12]                          // .......*..................................
        // ldr q9, [x12, #16]                     // ........*.................................
        // mul v10.4S, v0.4S, v8.S[0]             // ........*.................................
        // umov w16, v1.s[0]                      // ........*.................................
        // sqrdmulh v11.4S, v0.4S, v8.S[1]        // ........*.................................
        // umov w17, v1.s[1]                      // .........*................................
        // mls v10.4S, v11.4S, v28.4S             // .........*................................
        // umov w19, v1.s[2]                      // .........*................................
        // smull v11.2D, v0.2S, v2.S[0]           // .........*................................
        // umov w20, v1.s[3]                      // ..........*...............................
        // smull2 v1.2D, v0.4S, v2.S[0]           // ..........*...............................
        // umov w21, v4.s[0]                      // ..........*...............................
        // ext v12.16B, v10.16B, v0.16B, #12      // ..........*...............................
        // umov w22, v4.s[1]                      // ...........*..............................
        // smlal v11.2D, v12.2S, v2.S[1]          // ...........*..............................
        // umov w23, v4.s[2]                      // ...........*..............................
        // smlal2 v1.2D, v12.4S, v2.S[1]          // ...........*..............................
        // umov w24, v4.s[3]                      // ............*.............................
        // ext v4.16B, v10.16B, v0.16B, #8        // ............*.............................
        // umov w25, v29.s[0]                     // ............*.............................
        // smlal v11.2D, v4.2S, v2.S[2]           // ............*.............................
        // neg x26, x14                           // .............*............................
        // smlal2 v1.2D, v4.4S, v2.S[2]           // .............*............................
        // smull x27, w16, w24                    // .............*............................
        // ext v0.16B, v10.16B, v0.16B, #4        // .............*............................
        // smaddl x27, w17, w23, x27              // ..............*...........................
        // smlal v11.2D, v0.2S, v2.S[3]           // ..............*...........................
        // smaddl x27, w19, w22, x27              // ..............*...........................
        // smlal2 v1.2D, v0.4S, v2.S[3]           // ..............*...........................
        // smaddl x27, w20, w21, x27              // ...............*..........................
        // uzp1 v0.4S, v11.4S, v1.4S              // ...............*..........................
        // mul w28, w27, w25                      // ...............*..........................
        // mul v0.4S, v0.4S, v29.4S               // ...............*..........................
        // smaddl x27, w28, w26, x27              // ................*.........................
        // smlsl v11.2D, v0.2S, v28.2S            // ................*.........................
        // asr x27, x27, #32                      // ................*.........................
        // smlsl2 v1.2D, v0.4S, v28.4S            // ................*.........................
        // dup v0.4S, w27                         // .................*........................
        // uzp2 v1.4S, v11.4S, v1.4S              // .................*........................
        // ldp w27, w28, [x12, #24]               // .................*........................
        // srshr v2.4S, v1.4S, #28                // .................*........................
        // smaddl x28, w24, w28, x13              // ..................*.......................
        // mls v1.4S, v2.4S, v28.4S               // ..................*.......................
        // asr x28, x28, #31                      // ..................*.......................
        // mul v2.4S, v6.4S, v8.S[2]              // ...................*......................
        // mul w24, w24, w27                      // ..................*.......................
        // sqrdmulh v4.4S, v6.4S, v8.S[3]         // ...................*......................
        // msub w24, w28, w14, w24                // ...................*......................
        // mls v2.4S, v4.4S, v28.4S               // .....................*....................
        // smull x27, w16, w23                    // ...................*......................
        // smull v4.2D, v6.2S, v3.S[0]            // .....................*....................
        // smaddl x27, w17, w22, x27              // ....................*.....................
        // smull2 v8.2D, v6.4S, v3.S[0]           // ....................*.....................
        // smaddl x27, w19, w21, x27              // ....................*.....................
        // ext v10.16B, v2.16B, v6.16B, #12       // ......................*...................
        // smaddl x27, w20, w24, x27              // ....................*.....................
        // smlal v4.2D, v10.2S, v3.S[1]           // ......................*...................
        // mul w28, w27, w25                      // .....................*....................
        // smlal2 v8.2D, v10.4S, v3.S[1]          // ......................*...................
        // ext v10.16B, v2.16B, v6.16B, #8        // .......................*..................
        // smaddl x27, w28, w26, x27              // .....................*....................
        // smlal v4.2D, v10.2S, v3.S[2]           // .......................*..................
        // asr x27, x27, #32                      // ......................*...................
        // smlal2 v8.2D, v10.4S, v3.S[2]          // .......................*..................
        // ins v0.s[2], w27                       // .......................*..................
        // ext v2.16B, v2.16B, v6.16B, #4         // ........................*.................
        // ldp w27, w28, [x12, #24]               // ........................*.................
        // smlal v4.2D, v2.2S, v3.S[3]            // ........................*.................
        // smaddl x28, w23, w28, x13              // ........................*.................
        // smlal2 v8.2D, v2.4S, v3.S[3]           // .........................*................
        // asr x28, x28, #31                      // .........................*................
        // uzp1 v2.4S, v4.4S, v8.4S               // .........................*................
        // mul w23, w23, w27                      // .........................*................
        // mul v2.4S, v2.4S, v29.4S               // ..........................*...............
        // msub w23, w28, w14, w23                // ..........................*...............
        // smlsl v4.2D, v2.2S, v28.2S             // ..........................*...............
        // smull x27, w16, w22                    // ..........................*...............
        // smlsl2 v8.2D, v2.4S, v28.4S            // ...........................*..............
        // smaddl x27, w17, w21, x27              // ...........................*..............
        // uzp2 v2.4S, v4.4S, v8.4S               // ...........................*..............
        // smaddl x27, w19, w24, x27              // ...........................*..............
        // mul v3.4S, v7.4S, v9.S[0]              // ............................*.............
        // smaddl x27, w20, w23, x27              // ............................*.............
        // sqrdmulh v4.4S, v7.4S, v9.S[1]         // ............................*.............
        // mul w28, w27, w25                      // ............................*.............
        // mls v3.4S, v4.4S, v28.4S               // .............................*............
        // smaddl x27, w28, w26, x27              // .............................*............
        // smull v4.2D, v7.2S, v5.S[0]            // .............................*............
        // asr x27, x27, #32                      // .............................*............
        // smull2 v6.2D, v7.4S, v5.S[0]           // ..............................*...........
        // ins v0.s[1], w27                       // ..............................*...........
        // ext v8.16B, v3.16B, v7.16B, #12        // ..............................*...........
        // ldp w27, w28, [x12, #24]               // ..............................*...........
        // smlal v4.2D, v8.2S, v5.S[1]            // ...............................*..........
        // smaddl x28, w22, w28, x13              // ...............................*..........
        // smlal2 v6.2D, v8.4S, v5.S[1]           // ...............................*..........
        // asr x28, x28, #31                      // ...............................*..........
        // ext v8.16B, v3.16B, v7.16B, #8         // ................................*.........
        // mul w22, w22, w27                      // ................................*.........
        // smlal v4.2D, v8.2S, v5.S[2]            // ................................*.........
        // msub w22, w28, w14, w22                // ................................*.........
        // smlal2 v6.2D, v8.4S, v5.S[2]           // .................................*........
        // smull x16, w16, w21                    // .................................*........
        // ext v3.16B, v3.16B, v7.16B, #4         // .................................*........
        // smaddl x16, w17, w24, x16              // .................................*........
        // smlal v4.2D, v3.2S, v5.S[3]            // ..................................*.......
        // smaddl x16, w19, w23, x16              // ..................................*.......
        // smlal2 v6.2D, v3.4S, v5.S[3]           // ..................................*.......
        // smaddl x16, w20, w22, x16              // ..................................*.......
        // uzp1 v3.4S, v4.4S, v6.4S               // ...................................*......
        // mul w17, w16, w25                      // ...................................*......
        // mul v3.4S, v3.4S, v29.4S               // ...................................*......
        // smaddl x16, w17, w26, x16              // ...................................*......
        // smlsl v4.2D, v3.2S, v28.2S             // ....................................*.....
        // asr x16, x16, #32                      // ....................................*.....
        // smlsl2 v6.2D, v3.4S, v28.4S            // ....................................*.....
        // uzp2 v3.4S, v4.4S, v6.4S               // ....................................*.....
        // ins v0.s[0], w16                       // .....................................*....
        // ldr d4, [x7, #8]                       // .....................................*....
        // add v5.4S, v1.4S, v2.4S                // .....................................*....
        // sub v1.4S, v1.4S, v2.4S                // .....................................*....
        // add v2.4S, v3.4S, v0.4S                // ......................................*...
        // sub v0.4S, v3.4S, v0.4S                // ......................................*...
        // add v3.4S, v5.4S, v2.4S                // ......................................*...
        // sub v2.4S, v5.4S, v2.4S                // ......................................*...
        // mul v5.4S, v0.4S, v4.S[0]              // .......................................*..
        // sqrdmulh v0.4S, v0.4S, v4.S[1]         // .......................................*..
        // mls v5.4S, v0.4S, v28.4S               // ........................................*.
        // add v0.4S, v1.4S, v5.4S                // ........................................*.
        // sub v1.4S, v1.4S, v5.4S                // ........................................*.
        // str q3, [x5]                           // .......................................*..
        // str q0, [x5, #16]                      // ........................................*.
        // str q2, [x5, #32]                      // .......................................*..
        // str q1, [x5, #48]                      // .........................................*

        slothy_zone11_end:
    add x5, x5, #64
    add x8, x8, #64
    add x12, x12, #32
    subs x9, x9, #64
    b.ne .Lwntt_spectral_quartic_2000
    ret
.Lwntt_spectral_quartic_2200:

    // Use one twist for four quartic terms before a single signed REDC.
        slothy_zone12_begin:
                                                 // Instructions:    167
                                                 // Expected cycles: 41
                                                 // Expected IPC:    4.07
                                                 //
                                                 // ----------- cycle (expected) ----------->
                                                 // 0                        25
                                                 // |------------------------|---------------
        ldr q1, [x5]                             // *........................................ // @slothy:reads=["ntt_x5_0"]
        ldr q3, [x5, #32]                        // *........................................ // @slothy:reads=["ntt_x5_32"]
        ldr q4, [x5, #48]                        // *........................................ // @slothy:reads=["ntt_x5_48"]
        ldr q2, [x5, #16]                        // *........................................ // @slothy:reads=["ntt_x5_16"]
        ldr q8, [x8, #48]                        // .*....................................... // @slothy:reads=["ntt_x8_48"]
        ldr d0, [x7]                             // .*....................................... // @slothy:reads=["ntt_x7_0"]
        add v5.4S, v1.4S, v3.4S                  // .*.......................................
        ldr q6, [x8, #16]                        // .*....................................... // @slothy:reads=["ntt_x8_16"]
        ldr q7, [x8, #32]                        // ..*...................................... // @slothy:reads=["ntt_x8_32"]
        sub v1.4S, v1.4S, v3.4S                  // ..*......................................
        add v3.4S, v2.4S, v4.4S                  // ..*......................................
        sub v2.4S, v2.4S, v4.4S                  // ..*......................................
        mul v4.4S, v2.4S, v0.S[0]                // ...*.....................................
        sqrdmulh v2.4S, v2.4S, v0.S[1]           // ...*.....................................
        mls v4.4S, v2.4S, v28.4S                 // ...*.....................................
        add v2.4S, v5.4S, v3.4S                  // ...*.....................................
        sub v3.4S, v5.4S, v3.4S                  // ....*....................................
        add v5.4S, v1.4S, v4.4S                  // ....*....................................
        sub v1.4S, v1.4S, v4.4S                  // ....*....................................
        ldr q4, [x8]                             // ....*.................................... // @slothy:reads=["ntt_x8_0"]
        add v9.4S, v4.4S, v7.4S                  // .....*...................................
        sub v4.4S, v4.4S, v7.4S                  // .....*...................................
        add v7.4S, v6.4S, v8.4S                  // .....*...................................
        sub v6.4S, v6.4S, v8.4S                  // .....*...................................
        mul v8.4S, v6.4S, v0.S[0]                // ......*..................................
        sqrdmulh v0.4S, v6.4S, v0.S[1]           // ......*..................................
        mls v8.4S, v0.4S, v28.4S                 // ......*..................................
        add v0.4S, v9.4S, v7.4S                  // ......*..................................
        sub v6.4S, v9.4S, v7.4S                  // .......*.................................
        add v7.4S, v4.4S, v8.4S                  // .......*.................................
        sub v4.4S, v4.4S, v8.4S                  // .......*.................................
        ldr q8, [x12]                            // .......*................................. // @slothy:reads=["ntt_x12_0"]
        ldr q9, [x12, #16]                       // ........*................................ // @slothy:reads=["ntt_x12_16"]
        mul v10.4S, v0.4S, v8.S[0]               // ........*................................
        umov w16, v1.s[0]                        // ........*................................
        sqrdmulh v11.4S, v0.4S, v8.S[1]          // ........*................................
        umov w17, v1.s[1]                        // .........*...............................
        mls v10.4S, v11.4S, v28.4S               // .........*...............................
        umov w19, v1.s[2]                        // .........*...............................
        smull v11.2D, v0.2S, v2.S[0]             // .........*...............................
        umov w20, v1.s[3]                        // ..........*..............................
        smull2 v1.2D, v0.4S, v2.S[0]             // ..........*..............................
        umov w21, v4.s[0]                        // ..........*..............................
        ext v12.16B, v10.16B, v0.16B, #12        // ..........*..............................
        umov w22, v4.s[1]                        // ...........*.............................
        smlal v11.2D, v12.2S, v2.S[1]            // ...........*.............................
        umov w23, v4.s[2]                        // ...........*.............................
        smlal2 v1.2D, v12.4S, v2.S[1]            // ...........*.............................
        umov w24, v4.s[3]                        // ............*............................
        ext v4.16B, v10.16B, v0.16B, #8          // ............*............................
        umov w25, v29.s[0]                       // ............*............................
        smlal v11.2D, v4.2S, v2.S[2]             // ............*............................
        neg x26, x14                             // .............*...........................
        smlal2 v1.2D, v4.4S, v2.S[2]             // .............*...........................
        smull x27, w16, w24                      // .............*...........................
        ext v0.16B, v10.16B, v0.16B, #4          // .............*...........................
        smaddl x27, w17, w23, x27                // ..............*..........................
        smlal v11.2D, v0.2S, v2.S[3]             // ..............*..........................
        smaddl x27, w19, w22, x27                // ..............*..........................
        smlal2 v1.2D, v0.4S, v2.S[3]             // ..............*..........................
        smaddl x27, w20, w21, x27                // ...............*.........................
        uzp1 v0.4S, v11.4S, v1.4S                // ...............*.........................
        mul v0.4S, v0.4S, v29.4S                 // ...............*.........................
        mul w28, w27, w25                        // ...............*.........................
        smlsl v11.2D, v0.2S, v28.2S              // ................*........................
        smaddl x27, w28, w26, x27                // ................*........................
        smlsl2 v1.2D, v0.4S, v28.4S              // ................*........................
        asr x27, x27, #32                        // ................*........................
        uzp2 v0.4S, v11.4S, v1.4S                // .................*.......................
        dup v1.4S, w27                           // .................*.......................
        srshr v2.4S, v0.4S, #28                  // .................*.......................
        ldp w27, w28, [x12, #24]                 // .................*....................... // @slothy:reads=["ntt_x12_24", "ntt_x12_28"]
        mls v0.4S, v2.4S, v28.4S                 // ..................*......................
        smaddl x28, w24, w28, x13                // ..................*......................
        mul v2.4S, v6.4S, v8.S[2]                // ..................*......................
        asr x28, x28, #31                        // ..................*......................
        sqrdmulh v4.4S, v6.4S, v8.S[3]           // ...................*.....................
        mul w24, w24, w27                        // ...................*.....................
        smull x27, w16, w23                      // ...................*.....................
        msub w24, w28, w14, w24                  // ...................*.....................
        smull2 v8.2D, v6.4S, v3.S[0]             // ....................*....................
        smaddl x27, w17, w22, x27                // ....................*....................
        smaddl x27, w19, w21, x27                // ....................*....................
        mls v2.4S, v4.4S, v28.4S                 // ....................*....................
        smaddl x27, w20, w24, x27                // .....................*...................
        smull v4.2D, v6.2S, v3.S[0]              // .....................*...................
        mul w28, w27, w25                        // .....................*...................
        smaddl x27, w28, w26, x27                // .....................*...................
        ext v10.16B, v2.16B, v6.16B, #12         // ......................*..................
        asr x27, x27, #32                        // ......................*..................
        smlal v4.2D, v10.2S, v3.S[1]             // ......................*..................
        smlal2 v8.2D, v10.4S, v3.S[1]            // ......................*..................
        ext v10.16B, v2.16B, v6.16B, #8          // .......................*.................
        ext v2.16B, v2.16B, v6.16B, #4           // .......................*.................
        smlal v4.2D, v10.2S, v3.S[2]             // .......................*.................
        ins v1.s[2], w27                         // .......................*.................
        smlal2 v8.2D, v10.4S, v3.S[2]            // ........................*................
        smlal v4.2D, v2.2S, v3.S[3]              // ........................*................
        ldp w27, w28, [x12, #24]                 // ........................*................ // @slothy:reads=["ntt_x12_24", "ntt_x12_28"]
        smlal2 v8.2D, v2.4S, v3.S[3]             // ........................*................
        smaddl x28, w23, w28, x13                // .........................*...............
        uzp1 v2.4S, v4.4S, v8.4S                 // .........................*...............
        asr x28, x28, #31                        // .........................*...............
        mul v2.4S, v2.4S, v29.4S                 // .........................*...............
        mul w23, w23, w27                        // ..........................*..............
        smlsl v4.2D, v2.2S, v28.2S               // ..........................*..............
        msub w23, w28, w14, w23                  // ..........................*..............
        smlsl2 v8.2D, v2.4S, v28.4S              // ..........................*..............
        smull x27, w16, w22                      // ...........................*.............
        uzp2 v2.4S, v4.4S, v8.4S                 // ...........................*.............
        smaddl x27, w17, w21, x27                // ...........................*.............
        srshr v3.4S, v2.4S, #28                  // ...........................*.............
        smaddl x27, w19, w24, x27                // ............................*............
        mls v2.4S, v3.4S, v28.4S                 // ............................*............
        smaddl x27, w20, w23, x27                // ............................*............
        mul v3.4S, v7.4S, v9.S[0]                // ............................*............
        mul w28, w27, w25                        // .............................*...........
        sqrdmulh v4.4S, v7.4S, v9.S[1]           // .............................*...........
        smaddl x27, w28, w26, x27                // .............................*...........
        mls v3.4S, v4.4S, v28.4S                 // .............................*...........
        smull v4.2D, v7.2S, v5.S[0]              // ..............................*..........
        asr x27, x27, #32                        // ..............................*..........
        smull2 v6.2D, v7.4S, v5.S[0]             // ..............................*..........
        ins v1.s[1], w27                         // ..............................*..........
        ext v8.16B, v3.16B, v7.16B, #12          // ...............................*.........
        ldp w27, w28, [x12, #24]                 // ...............................*......... // @slothy:reads=["ntt_x12_24", "ntt_x12_28"]
        smlal v4.2D, v8.2S, v5.S[1]              // ...............................*.........
        smaddl x28, w22, w28, x13                // ...............................*.........
        smlal2 v6.2D, v8.4S, v5.S[1]             // ................................*........
        asr x28, x28, #31                        // ................................*........
        ext v8.16B, v3.16B, v7.16B, #8           // ................................*........
        mul w22, w22, w27                        // ................................*........
        smlal v4.2D, v8.2S, v5.S[2]              // .................................*.......
        msub w22, w28, w14, w22                  // .................................*.......
        smlal2 v6.2D, v8.4S, v5.S[2]             // .................................*.......
        smull x16, w16, w21                      // .................................*.......
        ext v3.16B, v3.16B, v7.16B, #4           // ..................................*......
        smaddl x16, w17, w24, x16                // ..................................*......
        smlal v4.2D, v3.2S, v5.S[3]              // ..................................*......
        smaddl x16, w19, w23, x16                // ..................................*......
        smlal2 v6.2D, v3.4S, v5.S[3]             // ...................................*.....
        smaddl x16, w20, w22, x16                // ...................................*.....
        uzp1 v3.4S, v4.4S, v6.4S                 // ...................................*.....
        mul w17, w16, w25                        // ...................................*.....
        mul v3.4S, v3.4S, v29.4S                 // ....................................*....
        smaddl x16, w17, w26, x16                // ....................................*....
        smlsl v4.2D, v3.2S, v28.2S               // ....................................*....
        asr x16, x16, #32                        // ....................................*....
        smlsl2 v6.2D, v3.4S, v28.4S              // .....................................*...
        uzp2 v3.4S, v4.4S, v6.4S                 // .....................................*...
        ldr d4, [x7, #8]                         // .....................................*... // @slothy:reads=["ntt_x7_8"]
        add v5.4S, v0.4S, v2.4S                  // .....................................*...
        sub v0.4S, v0.4S, v2.4S                  // ......................................*..
        ins v1.s[0], w16                         // ......................................*..
        add v2.4S, v3.4S, v1.4S                  // ......................................*..
        sub v1.4S, v3.4S, v1.4S                  // ......................................*..
        add v3.4S, v5.4S, v2.4S                  // .......................................*.
        sub v2.4S, v5.4S, v2.4S                  // .......................................*.
        mul v5.4S, v1.4S, v4.S[0]                // .......................................*.
        str q3, [x5]                             // .......................................*. // @slothy:writes=["ntt_x5_0"]
        sqrdmulh v1.4S, v1.4S, v4.S[1]           // ........................................*
        str q2, [x5, #32]                        // ........................................* // @slothy:writes=["ntt_x5_32"]
        mls v5.4S, v1.4S, v28.4S                 // ........................................*
        add v1.4S, v0.4S, v5.4S                  // ........................................*
        sub v0.4S, v0.4S, v5.4S                  // .........................................*
        str q1, [x5, #16]                        // .........................................* // @slothy:writes=["ntt_x5_16"]
        str q0, [x5, #48]                        // .........................................* // @slothy:writes=["ntt_x5_48"]

                                                  // ----------- cycle (expected) ------------>
                                                  // 0                        25
                                                  // |------------------------|----------------
        // ldr d0, [x7]                           // .*........................................
        // ldr q1, [x5]                           // *.........................................
        // ldr q2, [x5, #16]                      // *.........................................
        // ldr q3, [x5, #32]                      // *.........................................
        // ldr q4, [x5, #48]                      // *.........................................
        // add v5.4S, v1.4S, v3.4S                // .*........................................
        // sub v1.4S, v1.4S, v3.4S                // ..*.......................................
        // add v3.4S, v2.4S, v4.4S                // ..*.......................................
        // sub v2.4S, v2.4S, v4.4S                // ..*.......................................
        // mul v4.4S, v2.4S, v0.S[0]              // ...*......................................
        // sqrdmulh v2.4S, v2.4S, v0.S[1]         // ...*......................................
        // mls v4.4S, v2.4S, v28.4S               // ...*......................................
        // add v2.4S, v5.4S, v3.4S                // ...*......................................
        // sub v3.4S, v5.4S, v3.4S                // ....*.....................................
        // add v5.4S, v1.4S, v4.4S                // ....*.....................................
        // sub v1.4S, v1.4S, v4.4S                // ....*.....................................
        // ldr q4, [x8]                           // ....*.....................................
        // ldr q6, [x8, #16]                      // .*........................................
        // ldr q7, [x8, #32]                      // ..*.......................................
        // ldr q8, [x8, #48]                      // .*........................................
        // add v9.4S, v4.4S, v7.4S                // .....*....................................
        // sub v4.4S, v4.4S, v7.4S                // .....*....................................
        // add v7.4S, v6.4S, v8.4S                // .....*....................................
        // sub v6.4S, v6.4S, v8.4S                // .....*....................................
        // mul v8.4S, v6.4S, v0.S[0]              // ......*...................................
        // sqrdmulh v0.4S, v6.4S, v0.S[1]         // ......*...................................
        // mls v8.4S, v0.4S, v28.4S               // ......*...................................
        // add v0.4S, v9.4S, v7.4S                // ......*...................................
        // sub v6.4S, v9.4S, v7.4S                // .......*..................................
        // add v7.4S, v4.4S, v8.4S                // .......*..................................
        // sub v4.4S, v4.4S, v8.4S                // .......*..................................
        // ldr q8, [x12]                          // .......*..................................
        // ldr q9, [x12, #16]                     // ........*.................................
        // mul v10.4S, v0.4S, v8.S[0]             // ........*.................................
        // umov w16, v1.s[0]                      // ........*.................................
        // sqrdmulh v11.4S, v0.4S, v8.S[1]        // ........*.................................
        // umov w17, v1.s[1]                      // .........*................................
        // mls v10.4S, v11.4S, v28.4S             // .........*................................
        // umov w19, v1.s[2]                      // .........*................................
        // smull v11.2D, v0.2S, v2.S[0]           // .........*................................
        // umov w20, v1.s[3]                      // ..........*...............................
        // smull2 v1.2D, v0.4S, v2.S[0]           // ..........*...............................
        // umov w21, v4.s[0]                      // ..........*...............................
        // ext v12.16B, v10.16B, v0.16B, #12      // ..........*...............................
        // umov w22, v4.s[1]                      // ...........*..............................
        // smlal v11.2D, v12.2S, v2.S[1]          // ...........*..............................
        // umov w23, v4.s[2]                      // ...........*..............................
        // smlal2 v1.2D, v12.4S, v2.S[1]          // ...........*..............................
        // umov w24, v4.s[3]                      // ............*.............................
        // ext v4.16B, v10.16B, v0.16B, #8        // ............*.............................
        // umov w25, v29.s[0]                     // ............*.............................
        // smlal v11.2D, v4.2S, v2.S[2]           // ............*.............................
        // neg x26, x14                           // .............*............................
        // smlal2 v1.2D, v4.4S, v2.S[2]           // .............*............................
        // smull x27, w16, w24                    // .............*............................
        // ext v0.16B, v10.16B, v0.16B, #4        // .............*............................
        // smaddl x27, w17, w23, x27              // ..............*...........................
        // smlal v11.2D, v0.2S, v2.S[3]           // ..............*...........................
        // smaddl x27, w19, w22, x27              // ..............*...........................
        // smlal2 v1.2D, v0.4S, v2.S[3]           // ..............*...........................
        // smaddl x27, w20, w21, x27              // ...............*..........................
        // uzp1 v0.4S, v11.4S, v1.4S              // ...............*..........................
        // mul v0.4S, v0.4S, v29.4S               // ...............*..........................
        // mul w28, w27, w25                      // ...............*..........................
        // smlsl v11.2D, v0.2S, v28.2S            // ................*.........................
        // smaddl x27, w28, w26, x27              // ................*.........................
        // smlsl2 v1.2D, v0.4S, v28.4S            // ................*.........................
        // asr x27, x27, #32                      // ................*.........................
        // uzp2 v0.4S, v11.4S, v1.4S              // .................*........................
        // dup v1.4S, w27                         // .................*........................
        // srshr v2.4S, v0.4S, #28                // .................*........................
        // ldp w27, w28, [x12, #24]               // .................*........................
        // mls v0.4S, v2.4S, v28.4S               // ..................*.......................
        // smaddl x28, w24, w28, x13              // ..................*.......................
        // mul v2.4S, v6.4S, v8.S[2]              // ..................*.......................
        // asr x28, x28, #31                      // ..................*.......................
        // sqrdmulh v4.4S, v6.4S, v8.S[3]         // ...................*......................
        // mul w24, w24, w27                      // ...................*......................
        // mls v2.4S, v4.4S, v28.4S               // ....................*.....................
        // msub w24, w28, w14, w24                // ...................*......................
        // smull v4.2D, v6.2S, v3.S[0]            // .....................*....................
        // smull x27, w16, w23                    // ...................*......................
        // smull2 v8.2D, v6.4S, v3.S[0]           // ....................*.....................
        // smaddl x27, w17, w22, x27              // ....................*.....................
        // ext v10.16B, v2.16B, v6.16B, #12       // ......................*...................
        // smaddl x27, w19, w21, x27              // ....................*.....................
        // smlal v4.2D, v10.2S, v3.S[1]           // ......................*...................
        // smaddl x27, w20, w24, x27              // .....................*....................
        // smlal2 v8.2D, v10.4S, v3.S[1]          // ......................*...................
        // mul w28, w27, w25                      // .....................*....................
        // ext v10.16B, v2.16B, v6.16B, #8        // .......................*..................
        // smlal v4.2D, v10.2S, v3.S[2]           // .......................*..................
        // smaddl x27, w28, w26, x27              // .....................*....................
        // smlal2 v8.2D, v10.4S, v3.S[2]          // ........................*.................
        // asr x27, x27, #32                      // ......................*...................
        // ext v2.16B, v2.16B, v6.16B, #4         // .......................*..................
        // ins v1.s[2], w27                       // .......................*..................
        // smlal v4.2D, v2.2S, v3.S[3]            // ........................*.................
        // ldp w27, w28, [x12, #24]               // ........................*.................
        // smlal2 v8.2D, v2.4S, v3.S[3]           // ........................*.................
        // smaddl x28, w23, w28, x13              // .........................*................
        // uzp1 v2.4S, v4.4S, v8.4S               // .........................*................
        // asr x28, x28, #31                      // .........................*................
        // mul v2.4S, v2.4S, v29.4S               // .........................*................
        // mul w23, w23, w27                      // ..........................*...............
        // smlsl v4.2D, v2.2S, v28.2S             // ..........................*...............
        // msub w23, w28, w14, w23                // ..........................*...............
        // smlsl2 v8.2D, v2.4S, v28.4S            // ..........................*...............
        // smull x27, w16, w22                    // ...........................*..............
        // uzp2 v2.4S, v4.4S, v8.4S               // ...........................*..............
        // smaddl x27, w17, w21, x27              // ...........................*..............
        // srshr v3.4S, v2.4S, #28                // ...........................*..............
        // smaddl x27, w19, w24, x27              // ............................*.............
        // mls v2.4S, v3.4S, v28.4S               // ............................*.............
        // smaddl x27, w20, w23, x27              // ............................*.............
        // mul v3.4S, v7.4S, v9.S[0]              // ............................*.............
        // mul w28, w27, w25                      // .............................*............
        // sqrdmulh v4.4S, v7.4S, v9.S[1]         // .............................*............
        // smaddl x27, w28, w26, x27              // .............................*............
        // mls v3.4S, v4.4S, v28.4S               // .............................*............
        // smull v4.2D, v7.2S, v5.S[0]            // ..............................*...........
        // asr x27, x27, #32                      // ..............................*...........
        // smull2 v6.2D, v7.4S, v5.S[0]           // ..............................*...........
        // ins v1.s[1], w27                       // ..............................*...........
        // ext v8.16B, v3.16B, v7.16B, #12        // ...............................*..........
        // ldp w27, w28, [x12, #24]               // ...............................*..........
        // smlal v4.2D, v8.2S, v5.S[1]            // ...............................*..........
        // smaddl x28, w22, w28, x13              // ...............................*..........
        // smlal2 v6.2D, v8.4S, v5.S[1]           // ................................*.........
        // asr x28, x28, #31                      // ................................*.........
        // ext v8.16B, v3.16B, v7.16B, #8         // ................................*.........
        // mul w22, w22, w27                      // ................................*.........
        // smlal v4.2D, v8.2S, v5.S[2]            // .................................*........
        // msub w22, w28, w14, w22                // .................................*........
        // smlal2 v6.2D, v8.4S, v5.S[2]           // .................................*........
        // smull x16, w16, w21                    // .................................*........
        // ext v3.16B, v3.16B, v7.16B, #4         // ..................................*.......
        // smaddl x16, w17, w24, x16              // ..................................*.......
        // smlal v4.2D, v3.2S, v5.S[3]            // ..................................*.......
        // smaddl x16, w19, w23, x16              // ..................................*.......
        // smlal2 v6.2D, v3.4S, v5.S[3]           // ...................................*......
        // smaddl x16, w20, w22, x16              // ...................................*......
        // uzp1 v3.4S, v4.4S, v6.4S               // ...................................*......
        // mul w17, w16, w25                      // ...................................*......
        // mul v3.4S, v3.4S, v29.4S               // ....................................*.....
        // smaddl x16, w17, w26, x16              // ....................................*.....
        // smlsl v4.2D, v3.2S, v28.2S             // ....................................*.....
        // asr x16, x16, #32                      // ....................................*.....
        // smlsl2 v6.2D, v3.4S, v28.4S            // .....................................*....
        // uzp2 v3.4S, v4.4S, v6.4S               // .....................................*....
        // ins v1.s[0], w16                       // ......................................*...
        // ldr d4, [x7, #8]                       // .....................................*....
        // add v5.4S, v0.4S, v2.4S                // .....................................*....
        // sub v0.4S, v0.4S, v2.4S                // ......................................*...
        // add v2.4S, v3.4S, v1.4S                // ......................................*...
        // sub v1.4S, v3.4S, v1.4S                // ......................................*...
        // add v3.4S, v5.4S, v2.4S                // .......................................*..
        // sub v2.4S, v5.4S, v2.4S                // .......................................*..
        // mul v5.4S, v1.4S, v4.S[0]              // .......................................*..
        // sqrdmulh v1.4S, v1.4S, v4.S[1]         // ........................................*.
        // mls v5.4S, v1.4S, v28.4S               // ........................................*.
        // add v1.4S, v0.4S, v5.4S                // ........................................*.
        // sub v0.4S, v0.4S, v5.4S                // .........................................*
        // str q3, [x5]                           // .......................................*..
        // str q1, [x5, #16]                      // .........................................*
        // str q2, [x5, #32]                      // ........................................*.
        // str q0, [x5, #48]                      // .........................................*

        slothy_zone12_end:
    add x5, x5, #64
    add x8, x8, #64
    add x12, x12, #32
    subs x9, x9, #64
    b.ne .Lwntt_spectral_quartic_2200
    ret
.Lwntt_spectral_quartic_2220:

    // Use one twist for four quartic terms before a single signed REDC.
        slothy_zone13_begin:
                                                 // Instructions:    169
                                                 // Expected cycles: 42
                                                 // Expected IPC:    4.02
                                                 //
                                                 // ----------- cycle (expected) ------------>
                                                 // 0                        25
                                                 // |------------------------|----------------
        ldr q3, [x5, #32]                        // *......................................... // @slothy:reads=["ntt_x5_32"]
        ldr q1, [x5]                             // *......................................... // @slothy:reads=["ntt_x5_0"]
        ldr q4, [x5, #48]                        // *......................................... // @slothy:reads=["ntt_x5_48"]
        ldr q2, [x5, #16]                        // *......................................... // @slothy:reads=["ntt_x5_16"]
        ldr q6, [x8, #16]                        // .*........................................ // @slothy:reads=["ntt_x8_16"]
        ldr d0, [x7]                             // .*........................................ // @slothy:reads=["ntt_x7_0"]
        ldr q7, [x8, #32]                        // .*........................................ // @slothy:reads=["ntt_x8_32"]
        add v5.4S, v1.4S, v3.4S                  // .*........................................
        ldr q8, [x8, #48]                        // ..*....................................... // @slothy:reads=["ntt_x8_48"]
        sub v1.4S, v1.4S, v3.4S                  // ..*.......................................
        add v3.4S, v2.4S, v4.4S                  // ..*.......................................
        sub v2.4S, v2.4S, v4.4S                  // ..*.......................................
        mul v4.4S, v2.4S, v0.S[0]                // ...*......................................
        sqrdmulh v2.4S, v2.4S, v0.S[1]           // ...*......................................
        mls v4.4S, v2.4S, v28.4S                 // ...*......................................
        add v2.4S, v5.4S, v3.4S                  // ...*......................................
        sub v3.4S, v5.4S, v3.4S                  // ....*.....................................
        add v5.4S, v1.4S, v4.4S                  // ....*.....................................
        sub v1.4S, v1.4S, v4.4S                  // ....*.....................................
        ldr q4, [x8]                             // ....*..................................... // @slothy:reads=["ntt_x8_0"]
        add v9.4S, v4.4S, v7.4S                  // .....*....................................
        sub v4.4S, v4.4S, v7.4S                  // .....*....................................
        add v7.4S, v6.4S, v8.4S                  // .....*....................................
        sub v6.4S, v6.4S, v8.4S                  // .....*....................................
        mul v8.4S, v6.4S, v0.S[0]                // ......*...................................
        sqrdmulh v0.4S, v6.4S, v0.S[1]           // ......*...................................
        mls v8.4S, v0.4S, v28.4S                 // ......*...................................
        add v0.4S, v9.4S, v7.4S                  // ......*...................................
        sub v6.4S, v9.4S, v7.4S                  // .......*..................................
        add v7.4S, v4.4S, v8.4S                  // .......*..................................
        sub v4.4S, v4.4S, v8.4S                  // .......*..................................
        ldr q8, [x12]                            // .......*.................................. // @slothy:reads=["ntt_x12_0"]
        ldr q9, [x12, #16]                       // ........*................................. // @slothy:reads=["ntt_x12_16"]
        mul v10.4S, v0.4S, v8.S[0]               // ........*.................................
        umov w16, v1.s[0]                        // ........*.................................
        sqrdmulh v11.4S, v0.4S, v8.S[1]          // ........*.................................
        umov w17, v1.s[1]                        // .........*................................
        mls v10.4S, v11.4S, v28.4S               // .........*................................
        umov w19, v1.s[2]                        // .........*................................
        smull v11.2D, v0.2S, v2.S[0]             // .........*................................
        umov w20, v1.s[3]                        // ..........*...............................
        smull2 v1.2D, v0.4S, v2.S[0]             // ..........*...............................
        umov w21, v4.s[0]                        // ..........*...............................
        ext v12.16B, v10.16B, v0.16B, #12        // ..........*...............................
        umov w22, v4.s[1]                        // ...........*..............................
        smlal v11.2D, v12.2S, v2.S[1]            // ...........*..............................
        umov w23, v4.s[2]                        // ...........*..............................
        smlal2 v1.2D, v12.4S, v2.S[1]            // ...........*..............................
        umov w24, v4.s[3]                        // ............*.............................
        ext v4.16B, v10.16B, v0.16B, #8          // ............*.............................
        umov w25, v29.s[0]                       // ............*.............................
        smlal v11.2D, v4.2S, v2.S[2]             // ............*.............................
        smlal2 v1.2D, v4.4S, v2.S[2]             // .............*............................
        neg x26, x14                             // .............*............................
        ext v0.16B, v10.16B, v0.16B, #4          // .............*............................
        smull x27, w16, w24                      // .............*............................
        smlal v11.2D, v0.2S, v2.S[3]             // ..............*...........................
        smaddl x27, w17, w23, x27                // ..............*...........................
        smlal2 v1.2D, v0.4S, v2.S[3]             // ..............*...........................
        smaddl x27, w19, w22, x27                // ..............*...........................
        uzp1 v0.4S, v11.4S, v1.4S                // ...............*..........................
        smaddl x27, w20, w21, x27                // ...............*..........................
        mul v0.4S, v0.4S, v29.4S                 // ...............*..........................
        mul w28, w27, w25                        // ...............*..........................
        smlsl v11.2D, v0.2S, v28.2S              // ................*.........................
        smaddl x27, w28, w26, x27                // ................*.........................
        smlsl2 v1.2D, v0.4S, v28.4S              // ................*.........................
        asr x27, x27, #32                        // ................*.........................
        uzp2 v0.4S, v11.4S, v1.4S                // .................*........................
        dup v1.4S, w27                           // .................*........................
        srshr v2.4S, v0.4S, #28                  // .................*........................
        mls v0.4S, v2.4S, v28.4S                 // .................*........................
        ldp w27, w28, [x12, #24]                 // ..................*....................... // @slothy:reads=["ntt_x12_24", "ntt_x12_28"]
        mul v2.4S, v6.4S, v8.S[2]                // ..................*.......................
        smaddl x28, w24, w28, x13                // ..................*.......................
        sqrdmulh v4.4S, v6.4S, v8.S[3]           // ..................*.......................
        asr x28, x28, #31                        // ...................*......................
        mls v2.4S, v4.4S, v28.4S                 // ...................*......................
        mul w24, w24, w27                        // ...................*......................
        smull x27, w16, w23                      // ...................*......................
        msub w24, w28, w14, w24                  // ....................*.....................
        smull v4.2D, v6.2S, v3.S[0]              // ....................*.....................
        smull2 v8.2D, v6.4S, v3.S[0]             // ....................*.....................
        smaddl x27, w17, w22, x27                // ....................*.....................
        smaddl x27, w19, w21, x27                // .....................*....................
        ext v10.16B, v2.16B, v6.16B, #12         // .....................*....................
        smaddl x27, w20, w24, x27                // .....................*....................
        smlal v4.2D, v10.2S, v3.S[1]             // .....................*....................
        mul w28, w27, w25                        // ......................*...................
        smlal2 v8.2D, v10.4S, v3.S[1]            // ......................*...................
        ext v10.16B, v2.16B, v6.16B, #8          // ......................*...................
        smaddl x27, w28, w26, x27                // ......................*...................
        ext v2.16B, v2.16B, v6.16B, #4           // .......................*..................
        smlal v4.2D, v10.2S, v3.S[2]             // .......................*..................
        smlal2 v8.2D, v10.4S, v3.S[2]            // .......................*..................
        asr x27, x27, #32                        // .......................*..................
        smlal v4.2D, v2.2S, v3.S[3]              // ........................*.................
        smlal2 v8.2D, v2.4S, v3.S[3]             // ........................*.................
        ins v1.s[2], w27                         // ........................*.................
        ldp w27, w28, [x12, #24]                 // ........................*................. // @slothy:reads=["ntt_x12_24", "ntt_x12_28"]
        uzp1 v2.4S, v4.4S, v8.4S                 // .........................*................
        smaddl x28, w23, w28, x13                // .........................*................
        mul v2.4S, v2.4S, v29.4S                 // .........................*................
        asr x28, x28, #31                        // .........................*................
        smlsl v4.2D, v2.2S, v28.2S               // ..........................*...............
        mul w23, w23, w27                        // ..........................*...............
        smlsl2 v8.2D, v2.4S, v28.4S              // ..........................*...............
        msub w23, w28, w14, w23                  // ..........................*...............
        uzp2 v2.4S, v4.4S, v8.4S                 // ...........................*..............
        smull x27, w16, w22                      // ...........................*..............
        srshr v3.4S, v2.4S, #28                  // ...........................*..............
        mls v2.4S, v3.4S, v28.4S                 // ...........................*..............
        smaddl x27, w17, w21, x27                // ............................*.............
        mul v3.4S, v7.4S, v9.S[0]                // ............................*.............
        smaddl x27, w19, w24, x27                // ............................*.............
        sqrdmulh v4.4S, v7.4S, v9.S[1]           // ............................*.............
        smaddl x27, w20, w23, x27                // .............................*............
        mls v3.4S, v4.4S, v28.4S                 // .............................*............
        mul w28, w27, w25                        // .............................*............
        smull v4.2D, v7.2S, v5.S[0]              // .............................*............
        smaddl x27, w28, w26, x27                // ..............................*...........
        smull2 v6.2D, v7.4S, v5.S[0]             // ..............................*...........
        asr x27, x27, #32                        // ..............................*...........
        ext v8.16B, v3.16B, v7.16B, #12          // ..............................*...........
        ins v1.s[1], w27                         // ...............................*..........
        smlal v4.2D, v8.2S, v5.S[1]              // ...............................*..........
        ldp w27, w28, [x12, #24]                 // ...............................*.......... // @slothy:reads=["ntt_x12_24", "ntt_x12_28"]
        smlal2 v6.2D, v8.4S, v5.S[1]             // ...............................*..........
        smaddl x28, w22, w28, x13                // ................................*.........
        ext v8.16B, v3.16B, v7.16B, #8           // ................................*.........
        asr x28, x28, #31                        // ................................*.........
        smlal v4.2D, v8.2S, v5.S[2]              // ................................*.........
        smlal2 v6.2D, v8.4S, v5.S[2]             // .................................*........
        mul w22, w22, w27                        // .................................*........
        ext v3.16B, v3.16B, v7.16B, #4           // .................................*........
        msub w22, w28, w14, w22                  // .................................*........
        smlal v4.2D, v3.2S, v5.S[3]              // ..................................*.......
        smull x16, w16, w21                      // ..................................*.......
        smlal2 v6.2D, v3.4S, v5.S[3]             // ..................................*.......
        smaddl x16, w17, w24, x16                // ..................................*.......
        uzp1 v3.4S, v4.4S, v6.4S                 // ...................................*......
        smaddl x16, w19, w23, x16                // ...................................*......
        mul v3.4S, v3.4S, v29.4S                 // ...................................*......
        smaddl x16, w20, w22, x16                // ...................................*......
        smlsl v4.2D, v3.2S, v28.2S               // ....................................*.....
        mul w17, w16, w25                        // ....................................*.....
        smlsl2 v6.2D, v3.4S, v28.4S              // ....................................*.....
        smaddl x16, w17, w26, x16                // ....................................*.....
        uzp2 v3.4S, v4.4S, v6.4S                 // .....................................*....
        asr x16, x16, #32                        // .....................................*....
        srshr v4.4S, v3.4S, #28                  // .....................................*....
        mls v3.4S, v4.4S, v28.4S                 // .....................................*....
        ldr d4, [x7, #8]                         // ......................................*... // @slothy:reads=["ntt_x7_8"]
        add v5.4S, v0.4S, v2.4S                  // ......................................*...
        sub v0.4S, v0.4S, v2.4S                  // ......................................*...
        ins v1.s[0], w16                         // ......................................*...
        add v2.4S, v3.4S, v1.4S                  // .......................................*..
        sub v1.4S, v3.4S, v1.4S                  // .......................................*..
        add v3.4S, v5.4S, v2.4S                  // .......................................*..
        sub v2.4S, v5.4S, v2.4S                  // .......................................*..
        mul v5.4S, v1.4S, v4.S[0]                // ........................................*.
        str q3, [x5]                             // ........................................*. // @slothy:writes=["ntt_x5_0"]
        sqrdmulh v1.4S, v1.4S, v4.S[1]           // ........................................*.
        str q2, [x5, #32]                        // ........................................*. // @slothy:writes=["ntt_x5_32"]
        mls v5.4S, v1.4S, v28.4S                 // .........................................*
        add v1.4S, v0.4S, v5.4S                  // .........................................*
        sub v0.4S, v0.4S, v5.4S                  // .........................................*
        str q1, [x5, #16]                        // .........................................* // @slothy:writes=["ntt_x5_16"]
        str q0, [x5, #48]                        // ..........................................* // @slothy:writes=["ntt_x5_48"]

                                                  // ------------ cycle (expected) ------------>
                                                  // 0                        25
                                                  // |------------------------|-----------------
        // ldr d0, [x7]                           // .*.........................................
        // ldr q1, [x5]                           // *..........................................
        // ldr q2, [x5, #16]                      // *..........................................
        // ldr q3, [x5, #32]                      // *..........................................
        // ldr q4, [x5, #48]                      // *..........................................
        // add v5.4S, v1.4S, v3.4S                // .*.........................................
        // sub v1.4S, v1.4S, v3.4S                // ..*........................................
        // add v3.4S, v2.4S, v4.4S                // ..*........................................
        // sub v2.4S, v2.4S, v4.4S                // ..*........................................
        // mul v4.4S, v2.4S, v0.S[0]              // ...*.......................................
        // sqrdmulh v2.4S, v2.4S, v0.S[1]         // ...*.......................................
        // mls v4.4S, v2.4S, v28.4S               // ...*.......................................
        // add v2.4S, v5.4S, v3.4S                // ...*.......................................
        // sub v3.4S, v5.4S, v3.4S                // ....*......................................
        // add v5.4S, v1.4S, v4.4S                // ....*......................................
        // sub v1.4S, v1.4S, v4.4S                // ....*......................................
        // ldr q4, [x8]                           // ....*......................................
        // ldr q6, [x8, #16]                      // .*.........................................
        // ldr q7, [x8, #32]                      // .*.........................................
        // ldr q8, [x8, #48]                      // ..*........................................
        // add v9.4S, v4.4S, v7.4S                // .....*.....................................
        // sub v4.4S, v4.4S, v7.4S                // .....*.....................................
        // add v7.4S, v6.4S, v8.4S                // .....*.....................................
        // sub v6.4S, v6.4S, v8.4S                // .....*.....................................
        // mul v8.4S, v6.4S, v0.S[0]              // ......*....................................
        // sqrdmulh v0.4S, v6.4S, v0.S[1]         // ......*....................................
        // mls v8.4S, v0.4S, v28.4S               // ......*....................................
        // add v0.4S, v9.4S, v7.4S                // ......*....................................
        // sub v6.4S, v9.4S, v7.4S                // .......*...................................
        // add v7.4S, v4.4S, v8.4S                // .......*...................................
        // sub v4.4S, v4.4S, v8.4S                // .......*...................................
        // ldr q8, [x12]                          // .......*...................................
        // ldr q9, [x12, #16]                     // ........*..................................
        // mul v10.4S, v0.4S, v8.S[0]             // ........*..................................
        // umov w16, v1.s[0]                      // ........*..................................
        // sqrdmulh v11.4S, v0.4S, v8.S[1]        // ........*..................................
        // umov w17, v1.s[1]                      // .........*.................................
        // mls v10.4S, v11.4S, v28.4S             // .........*.................................
        // umov w19, v1.s[2]                      // .........*.................................
        // smull v11.2D, v0.2S, v2.S[0]           // .........*.................................
        // umov w20, v1.s[3]                      // ..........*................................
        // smull2 v1.2D, v0.4S, v2.S[0]           // ..........*................................
        // umov w21, v4.s[0]                      // ..........*................................
        // ext v12.16B, v10.16B, v0.16B, #12      // ..........*................................
        // umov w22, v4.s[1]                      // ...........*...............................
        // smlal v11.2D, v12.2S, v2.S[1]          // ...........*...............................
        // umov w23, v4.s[2]                      // ...........*...............................
        // smlal2 v1.2D, v12.4S, v2.S[1]          // ...........*...............................
        // umov w24, v4.s[3]                      // ............*..............................
        // ext v4.16B, v10.16B, v0.16B, #8        // ............*..............................
        // umov w25, v29.s[0]                     // ............*..............................
        // smlal v11.2D, v4.2S, v2.S[2]           // ............*..............................
        // smlal2 v1.2D, v4.4S, v2.S[2]           // .............*.............................
        // neg x26, x14                           // .............*.............................
        // ext v0.16B, v10.16B, v0.16B, #4        // .............*.............................
        // smull x27, w16, w24                    // .............*.............................
        // smlal v11.2D, v0.2S, v2.S[3]           // ..............*............................
        // smaddl x27, w17, w23, x27              // ..............*............................
        // smlal2 v1.2D, v0.4S, v2.S[3]           // ..............*............................
        // smaddl x27, w19, w22, x27              // ..............*............................
        // uzp1 v0.4S, v11.4S, v1.4S              // ...............*...........................
        // smaddl x27, w20, w21, x27              // ...............*...........................
        // mul v0.4S, v0.4S, v29.4S               // ...............*...........................
        // mul w28, w27, w25                      // ...............*...........................
        // smlsl v11.2D, v0.2S, v28.2S            // ................*..........................
        // smaddl x27, w28, w26, x27              // ................*..........................
        // smlsl2 v1.2D, v0.4S, v28.4S            // ................*..........................
        // asr x27, x27, #32                      // ................*..........................
        // uzp2 v0.4S, v11.4S, v1.4S              // .................*.........................
        // dup v1.4S, w27                         // .................*.........................
        // srshr v2.4S, v0.4S, #28                // .................*.........................
        // mls v0.4S, v2.4S, v28.4S               // .................*.........................
        // ldp w27, w28, [x12, #24]               // ..................*........................
        // mul v2.4S, v6.4S, v8.S[2]              // ..................*........................
        // smaddl x28, w24, w28, x13              // ..................*........................
        // sqrdmulh v4.4S, v6.4S, v8.S[3]         // ..................*........................
        // asr x28, x28, #31                      // ...................*.......................
        // mls v2.4S, v4.4S, v28.4S               // ...................*.......................
        // mul w24, w24, w27                      // ...................*.......................
        // smull v4.2D, v6.2S, v3.S[0]            // ....................*......................
        // msub w24, w28, w14, w24                // ....................*......................
        // smull2 v8.2D, v6.4S, v3.S[0]           // ....................*......................
        // smull x27, w16, w23                    // ...................*.......................
        // ext v10.16B, v2.16B, v6.16B, #12       // .....................*.....................
        // smaddl x27, w17, w22, x27              // ....................*......................
        // smlal v4.2D, v10.2S, v3.S[1]           // .....................*.....................
        // smaddl x27, w19, w21, x27              // .....................*.....................
        // smlal2 v8.2D, v10.4S, v3.S[1]          // ......................*....................
        // smaddl x27, w20, w24, x27              // .....................*.....................
        // ext v10.16B, v2.16B, v6.16B, #8        // ......................*....................
        // mul w28, w27, w25                      // ......................*....................
        // smlal v4.2D, v10.2S, v3.S[2]           // .......................*...................
        // smlal2 v8.2D, v10.4S, v3.S[2]          // .......................*...................
        // smaddl x27, w28, w26, x27              // ......................*....................
        // ext v2.16B, v2.16B, v6.16B, #4         // .......................*...................
        // asr x27, x27, #32                      // .......................*...................
        // smlal v4.2D, v2.2S, v3.S[3]            // ........................*..................
        // ins v1.s[2], w27                       // ........................*..................
        // smlal2 v8.2D, v2.4S, v3.S[3]           // ........................*..................
        // ldp w27, w28, [x12, #24]               // ........................*..................
        // uzp1 v2.4S, v4.4S, v8.4S               // .........................*.................
        // smaddl x28, w23, w28, x13              // .........................*.................
        // mul v2.4S, v2.4S, v29.4S               // .........................*.................
        // asr x28, x28, #31                      // .........................*.................
        // smlsl v4.2D, v2.2S, v28.2S             // ..........................*................
        // mul w23, w23, w27                      // ..........................*................
        // smlsl2 v8.2D, v2.4S, v28.4S            // ..........................*................
        // msub w23, w28, w14, w23                // ..........................*................
        // uzp2 v2.4S, v4.4S, v8.4S               // ...........................*...............
        // smull x27, w16, w22                    // ...........................*...............
        // srshr v3.4S, v2.4S, #28                // ...........................*...............
        // mls v2.4S, v3.4S, v28.4S               // ...........................*...............
        // smaddl x27, w17, w21, x27              // ............................*..............
        // mul v3.4S, v7.4S, v9.S[0]              // ............................*..............
        // smaddl x27, w19, w24, x27              // ............................*..............
        // sqrdmulh v4.4S, v7.4S, v9.S[1]         // ............................*..............
        // smaddl x27, w20, w23, x27              // .............................*.............
        // mls v3.4S, v4.4S, v28.4S               // .............................*.............
        // mul w28, w27, w25                      // .............................*.............
        // smull v4.2D, v7.2S, v5.S[0]            // .............................*.............
        // smaddl x27, w28, w26, x27              // ..............................*............
        // smull2 v6.2D, v7.4S, v5.S[0]           // ..............................*............
        // asr x27, x27, #32                      // ..............................*............
        // ext v8.16B, v3.16B, v7.16B, #12        // ..............................*............
        // ins v1.s[1], w27                       // ...............................*...........
        // smlal v4.2D, v8.2S, v5.S[1]            // ...............................*...........
        // ldp w27, w28, [x12, #24]               // ...............................*...........
        // smlal2 v6.2D, v8.4S, v5.S[1]           // ...............................*...........
        // smaddl x28, w22, w28, x13              // ................................*..........
        // ext v8.16B, v3.16B, v7.16B, #8         // ................................*..........
        // asr x28, x28, #31                      // ................................*..........
        // smlal v4.2D, v8.2S, v5.S[2]            // ................................*..........
        // smlal2 v6.2D, v8.4S, v5.S[2]           // .................................*.........
        // mul w22, w22, w27                      // .................................*.........
        // ext v3.16B, v3.16B, v7.16B, #4         // .................................*.........
        // msub w22, w28, w14, w22                // .................................*.........
        // smlal v4.2D, v3.2S, v5.S[3]            // ..................................*........
        // smull x16, w16, w21                    // ..................................*........
        // smlal2 v6.2D, v3.4S, v5.S[3]           // ..................................*........
        // smaddl x16, w17, w24, x16              // ..................................*........
        // uzp1 v3.4S, v4.4S, v6.4S               // ...................................*.......
        // smaddl x16, w19, w23, x16              // ...................................*.......
        // mul v3.4S, v3.4S, v29.4S               // ...................................*.......
        // smaddl x16, w20, w22, x16              // ...................................*.......
        // smlsl v4.2D, v3.2S, v28.2S             // ....................................*......
        // mul w17, w16, w25                      // ....................................*......
        // smlsl2 v6.2D, v3.4S, v28.4S            // ....................................*......
        // smaddl x16, w17, w26, x16              // ....................................*......
        // uzp2 v3.4S, v4.4S, v6.4S               // .....................................*.....
        // asr x16, x16, #32                      // .....................................*.....
        // srshr v4.4S, v3.4S, #28                // .....................................*.....
        // mls v3.4S, v4.4S, v28.4S               // .....................................*.....
        // ins v1.s[0], w16                       // ......................................*....
        // ldr d4, [x7, #8]                       // ......................................*....
        // add v5.4S, v0.4S, v2.4S                // ......................................*....
        // sub v0.4S, v0.4S, v2.4S                // ......................................*....
        // add v2.4S, v3.4S, v1.4S                // .......................................*...
        // sub v1.4S, v3.4S, v1.4S                // .......................................*...
        // add v3.4S, v5.4S, v2.4S                // .......................................*...
        // sub v2.4S, v5.4S, v2.4S                // .......................................*...
        // mul v5.4S, v1.4S, v4.S[0]              // ........................................*..
        // sqrdmulh v1.4S, v1.4S, v4.S[1]         // ........................................*..
        // mls v5.4S, v1.4S, v28.4S               // .........................................*.
        // add v1.4S, v0.4S, v5.4S                // .........................................*.
        // sub v0.4S, v0.4S, v5.4S                // .........................................*.
        // str q3, [x5]                           // ........................................*..
        // str q1, [x5, #16]                      // .........................................*.
        // str q2, [x5, #32]                      // ........................................*..
        // str q0, [x5, #48]                      // ..........................................*

        slothy_zone13_end:
    add x5, x5, #64
    add x8, x8, #64
    add x12, x12, #32
    subs x9, x9, #64
    b.ne .Lwntt_spectral_quartic_2220
    ret
.Lwntt_pack:
    movi v23.2d, #0
    movi v24.2d, #0
.Lwntt_pack_loop:

    // Reconstruct four exact radix-2^64 coefficients with a common CRT basis.
        slothy_zone14_begin:
                                                 // Instructions:    109
                                                 // Expected cycles: 69
                                                 // Expected IPC:    1.58
                                                 //
                                                 // Cycle bound:     69.0
                                                 // IPC bound:       1.58
                                                 //
                                                 // Wall time:     0.83s
                                                 // User time:     0.83s
                                                 //
                                                 // ------------------------- cycle (expected) ------------------------->
                                                 // 0                        25                       50
                                                 // |------------------------|------------------------|------------------
        ldr q6, [x8]                             // *.................................................................... // @slothy:reads=["ntt_x8_0"]
        ldr q22, [x6]                            // *.................................................................... // @slothy:reads=["ntt_x6_0"]
        ldr q11, [x10]                           // .*................................................................... // @slothy:reads=["ntt_x10_0"]
        ldr q1, [x12]                            // .*................................................................... // @slothy:reads=["ntt_x12_0"]
        ldr q3, [x7]                             // ..*.................................................................. // @slothy:reads=["ntt_x7_0"]
        ldr q16, [x5]                            // ...*................................................................. // @slothy:reads=["ntt_x5_0"]
        add v27.4S, v6.4S, v22.4S                // ....*................................................................
        shadd v12.4S, v6.4S, v22.4S              // ....*................................................................
        shadd v8.4S, v11.4S, v1.4S               // .....*...............................................................
        ldr q15, [x7, #80]                       // .....*............................................................... // @slothy:reads=["ntt_x7_80"]
        add v7.4S, v27.4S, v11.4S                // ......*..............................................................
        ldr q17, [x7, #96]                       // ......*.............................................................. // @slothy:reads=["ntt_x7_96"]
        sshr v0.4S, v16.4S, #2                   // .......*.............................................................
        shadd v18.4S, v12.4S, v8.4S              // .......*.............................................................
        add v13.4S, v7.4S, v1.4S                 // ........*............................................................
        add v10.4S, v18.4S, v0.4S                // .........*...........................................................
        ldr q0, [x7, #16]                        // .........*........................................................... // @slothy:reads=["ntt_x7_16"]
        add v27.4S, v13.4S, v16.4S               // ..........*..........................................................
        ldr q16, [x7, #48]                       // ..........*.......................................................... // @slothy:reads=["ntt_x7_48"]
        add v20.4S, v10.4S, v3.4S                // ...........*.........................................................
        ldr q13, [x7, #32]                       // ...........*......................................................... // @slothy:reads=["ntt_x7_32"]
        sshr v20.4S, v20.4S, #26                 // .............*.......................................................
        mls v27.4S, v20.4S, v28.4S               // ...............*.....................................................
        sshr v5.4S, v27.4S, #31                  // ....................*................................................
        smull v4.2D, v27.2S, v15.S[0]            // ....................*................................................
        smull2 v8.2D, v27.4S, v15.S[0]           // .....................*...............................................
        zip1 v2.4S, v27.4S, v5.4S                // ......................*..............................................
        zip2 v19.4S, v27.4S, v5.4S               // .......................*.............................................
        smlal v4.2D, v6.2S, v15.S[1]             // .......................*.............................................
        smlal v4.2D, v22.2S, v15.S[2]            // ........................*............................................
        shl v18.2D, v2.2D, #3                    // ........................*............................................
        smlal v4.2D, v11.2S, v15.S[3]            // .........................*...........................................
        umov x21, v2.d[0]                        // .........................*...........................................
        smlal v4.2D, v1.2S, v17.S[0]             // ..........................*..........................................
        ext v14.16B, v24.16B, v18.16B, #8        // ..........................*..........................................
        smlal2 v8.2D, v6.4S, v15.S[1]            // ...........................*.........................................
        add x24, x11, x21                        // ...........................*.........................................
        umov x27, v2.d[1]                        // ...........................*.........................................
        smlal2 v8.2D, v22.4S, v15.S[2]           // ............................*........................................
        and x20, x24, #8191                      // ............................*........................................
        smlal2 v8.2D, v11.4S, v15.S[3]           // .............................*.......................................
        ext v21.16B, v23.16B, v4.16B, #8         // ..............................*......................................
        smlal v14.2D, v27.2S, v16.S[0]           // ..............................*......................................
        smlal v14.2D, v6.2S, v16.S[1]            // ...............................*.....................................
        smlal v21.2D, v27.2S, v0.S[0]            // ................................*....................................
        smlal v14.2D, v22.2S, v16.S[2]           // .................................*...................................
        smlal v21.2D, v6.2S, v0.S[1]             // ..................................*..................................
        smlal v21.2D, v22.2S, v0.S[2]            // ...................................*.................................
        ldr q15, [x7, #64]                       // ...................................*................................. // @slothy:reads=["ntt_x7_64"]
        smlal v21.2D, v11.2S, v0.S[3]            // ....................................*................................
        shl v2.2D, v19.2D, #3                    // .....................................*...............................
        smlal v21.2D, v1.2S, v13.S[0]            // .....................................*...............................
        smlal v14.2D, v11.2S, v16.S[3]           // ......................................*..............................
        ext v18.16B, v18.16B, v2.16B, #8         // .......................................*.............................
        smlal v14.2D, v1.2S, v15.S[0]            // .......................................*.............................
        smlal2 v8.2D, v1.4S, v17.S[0]            // ........................................*............................
        mov v24.16B, v2.16B                      // ........................................*............................
        smlal2 v18.2D, v27.4S, v16.S[0]          // .........................................*...........................
        umov x17, v21.d[0]                       // .........................................*...........................
        smlal2 v18.2D, v6.4S, v16.S[1]           // ..........................................*..........................
        smlal2 v18.2D, v22.4S, v16.S[2]          // ...........................................*.........................
        umov x16, v14.d[0]                       // ...........................................*.........................
        add x26, x17, x24, asr   #13             // ...........................................*.........................
        ext v9.16B, v4.16B, v8.16B, #8           // ............................................*........................
        smlal2 v18.2D, v11.4S, v16.S[3]          // ............................................*........................
        mov v23.16B, v8.16B                      // .............................................*.......................
        smlal2 v18.2D, v1.4S, v15.S[0]           // .............................................*.......................
        add x23, x16, x26, asr   #32             // .............................................*.......................
        smlal2 v9.2D, v27.4S, v0.S[0]            // ..............................................*......................
        umov x22, v14.d[1]                       // ..............................................*......................
        smlal2 v9.2D, v6.4S, v0.S[1]             // ...............................................*.....................
        asr x11, x23, #19                        // ...............................................*.....................
        bfi x26, x23, #32, #32                   // ...............................................*.....................
        umov x24, v19.d[1]                       // ...............................................*.....................
        smlal2 v9.2D, v22.4S, v0.S[2]            // ................................................*....................
        orr x25, x20, x26, lsl   #13             // ................................................*....................
        add x26, x11, x27                        // ................................................*....................
        umov x27, v21.d[1]                       // ................................................*....................
        smlal2 v9.2D, v11.4S, v0.S[3]            // .................................................*...................
        str x25, [x0, #0]                        // .................................................*................... // @slothy:writes=["ntt_x0_0"]
        and x21, x26, #8191                      // .................................................*...................
        umov x28, v18.d[0]                       // .................................................*...................
        smlal2 v9.2D, v1.4S, v13.S[0]            // ..................................................*..................
        add x26, x27, x26, asr   #13             // ..................................................*..................
        umov x27, v19.d[0]                       // ..................................................*..................
        add x17, x22, x26, asr   #32             // ....................................................*................
        asr x11, x17, #19                        // ......................................................*..............
        umov x19, v9.d[0]                        // ......................................................*..............
        add x27, x11, x27                        // .......................................................*.............
        bfi x26, x17, #32, #32                   // ........................................................*............
        add x22, x19, x27, asr   #13             // ........................................................*............
        orr x19, x21, x26, lsl   #13             // .........................................................*...........
        and x27, x27, #8191                      // .........................................................*...........
        umov x26, v9.d[1]                        // .........................................................*...........
        str x19, [x0, #8]                        // ..........................................................*.......... // @slothy:writes=["ntt_x0_8"]
        add x20, x28, x22, asr   #32             // ..........................................................*..........
        asr x11, x20, #19                        // ............................................................*........
        bfi x22, x20, #32, #32                   // ............................................................*........
        orr x27, x27, x22, lsl   #13             // .............................................................*.......
        add x22, x11, x24                        // .............................................................*.......
        str x27, [x0, #16]                       // ..............................................................*...... // @slothy:writes=["ntt_x0_16"]
        umov x27, v18.d[1]                       // ..............................................................*......
        add x19, x26, x22, asr   #13             // ..............................................................*......
        add x27, x27, x19, asr   #32             // ................................................................*....
        asr x11, x27, #19                        // ..................................................................*..
        bfi x19, x27, #32, #32                   // ..................................................................*..
        and x27, x22, #8191                      // ..................................................................*..
        orr x27, x27, x19, lsl   #13             // ...................................................................*.
        str x27, [x0, #24]                       // ....................................................................* // @slothy:writes=["ntt_x0_24"]

                                                                                               // ------------------------- cycle (expected) ------------------------->
                                                                                               // 0                        25                       50
                                                                                               // |------------------------|------------------------|------------------
        // ldr q<input_1>, [x8]                                                                // *....................................................................
        // ldr q<input_2>, [x6]                                                                // *....................................................................
        // ldr q<input_3>, [x10]                                                               // .*...................................................................
        // ldr q<input_4>, [x12]                                                               // .*...................................................................
        // ldr q<input_5>, [x5]                                                                // ...*.................................................................
        // add v<add_6>.4s, v<input_1>.4s, v<input_2>.4s                                       // ....*................................................................
        // add v<add_7>.4s, v<add_6>.4s, v<input_3>.4s                                         // ......*..............................................................
        // add v<add_8>.4s, v<add_7>.4s, v<input_4>.4s                                         // ........*............................................................
        // add v<add_9>.4s, v<add_8>.4s, v<input_5>.4s                                         // ..........*..........................................................
        // ldr q<input_10>, [x7]                                                               // ..*..................................................................
        // shadd v<shadd_11>.4s, v<input_1>.4s, v<input_2>.4s                                  // ....*................................................................
        // shadd v<shadd_12>.4s, v<input_3>.4s, v<input_4>.4s                                  // .....*...............................................................
        // sshr v<half_residue_13>.4s, v<input_5>.4s, #2                                       // .......*.............................................................
        // shadd v<shadd_14>.4s, v<shadd_11>.4s, v<shadd_12>.4s                                // .......*.............................................................
        // add v<add_15>.4s, v<shadd_14>.4s, v<half_residue_13>.4s                             // .........*...........................................................
        // add v<add_16>.4s, v<add_15>.4s, v<input_10>.4s                                      // ...........*.........................................................
        // sshr v<crt_quotient_17>.4s, v<add_16>.4s, #26                                       // .............*.......................................................
        // mls v<add_9>.4s, v<crt_quotient_17>.4s, v28.4s                                      // ...............*.....................................................
        // sshr v<crt_sum_sign_18>.4s, v<add_9>.4s, #31                                        // ....................*................................................
        // zip1 v<zip1_19>.4s, v<add_9>.4s, v<crt_sum_sign_18>.4s                              // ......................*..............................................
        // zip2 v<zip2_20>.4s, v<add_9>.4s, v<crt_sum_sign_18>.4s                              // .......................*.............................................
        // ldr q<input_21>, [x7, #80]                                                          // .....*...............................................................
        // ldr q<input_22>, [x7, #96]                                                          // ......*..............................................................
        // smull v<crt_chunk_23>.2d, v<add_9>.2s, v<input_21>.s[0]                             // ....................*................................................
        // smlal v<crt_chunk_23>.2d, v<input_1>.2s, v<input_21>.s[1]                           // .......................*.............................................
        // smlal v<crt_chunk_23>.2d, v<input_2>.2s, v<input_21>.s[2]                           // ........................*............................................
        // smlal v<crt_chunk_23>.2d, v<input_3>.2s, v<input_21>.s[3]                           // .........................*...........................................
        // smlal v<crt_chunk_23>.2d, v<input_4>.2s, v<input_22>.s[0]                           // ..........................*..........................................
        // smull2 v<crt_chunk_24>.2d, v<add_9>.4s, v<input_21>.s[0]                            // .....................*...............................................
        // smlal2 v<crt_chunk_24>.2d, v<input_1>.4s, v<input_21>.s[1]                          // ...........................*.........................................
        // smlal2 v<crt_chunk_24>.2d, v<input_2>.4s, v<input_21>.s[2]                          // ............................*........................................
        // smlal2 v<crt_chunk_24>.2d, v<input_3>.4s, v<input_21>.s[3]                          // .............................*.......................................
        // smlal2 v<crt_chunk_24>.2d, v<input_4>.4s, v<input_22>.s[0]                          // ........................................*............................
        // shl v<crt_upper_25>.2d, v<zip1_19>.2d, #3                                           // ........................*............................................
        // shl v<crt_upper_26>.2d, v<zip2_20>.2d, #3                                           // .....................................*...............................
        // ext v<previous_crt_upper_27>.16b, v23.16b, v<crt_chunk_23>.16b, #8                  // ..............................*......................................
        // ext v<previous_crt_upper_28>.16b, v<crt_chunk_23>.16b, v<crt_chunk_24>.16b, #8      // ............................................*........................
        // mov v23.16b, v<crt_chunk_24>.16b                                                    // .............................................*.......................
        // ldr q<input_29>, [x7, #16]                                                          // .........*...........................................................
        // ldr q<input_30>, [x7, #32]                                                          // ...........*.........................................................
        // smlal v<previous_crt_upper_27>.2d, v<add_9>.2s, v<input_29>.s[0]                    // ................................*....................................
        // smlal v<previous_crt_upper_27>.2d, v<input_1>.2s, v<input_29>.s[1]                  // ..................................*..................................
        // smlal v<previous_crt_upper_27>.2d, v<input_2>.2s, v<input_29>.s[2]                  // ...................................*.................................
        // smlal v<previous_crt_upper_27>.2d, v<input_3>.2s, v<input_29>.s[3]                  // ....................................*................................
        // smlal v<previous_crt_upper_27>.2d, v<input_4>.2s, v<input_30>.s[0]                  // .....................................*...............................
        // smlal2 v<previous_crt_upper_28>.2d, v<add_9>.4s, v<input_29>.s[0]                   // ..............................................*......................
        // smlal2 v<previous_crt_upper_28>.2d, v<input_1>.4s, v<input_29>.s[1]                 // ...............................................*.....................
        // smlal2 v<previous_crt_upper_28>.2d, v<input_2>.4s, v<input_29>.s[2]                 // ................................................*....................
        // smlal2 v<previous_crt_upper_28>.2d, v<input_3>.4s, v<input_29>.s[3]                 // .................................................*...................
        // smlal2 v<previous_crt_upper_28>.2d, v<input_4>.4s, v<input_30>.s[0]                 // ..................................................*..................
        // ext v<previous_crt_upper_31>.16b, v24.16b, v<crt_upper_25>.16b, #8                  // ..........................*..........................................
        // ext v<previous_crt_upper_32>.16b, v<crt_upper_25>.16b, v<crt_upper_26>.16b, #8      // .......................................*.............................
        // mov v24.16b, v<crt_upper_26>.16b                                                    // ........................................*............................
        // ldr q<input_33>, [x7, #48]                                                          // ..........*..........................................................
        // ldr q<input_34>, [x7, #64]                                                          // ...................................*.................................
        // smlal v<previous_crt_upper_31>.2d, v<add_9>.2s, v<input_33>.s[0]                    // ..............................*......................................
        // smlal v<previous_crt_upper_31>.2d, v<input_1>.2s, v<input_33>.s[1]                  // ...............................*.....................................
        // smlal v<previous_crt_upper_31>.2d, v<input_2>.2s, v<input_33>.s[2]                  // .................................*...................................
        // smlal v<previous_crt_upper_31>.2d, v<input_3>.2s, v<input_33>.s[3]                  // ......................................*..............................
        // smlal v<previous_crt_upper_31>.2d, v<input_4>.2s, v<input_34>.s[0]                  // .......................................*.............................
        // smlal2 v<previous_crt_upper_32>.2d, v<add_9>.4s, v<input_33>.s[0]                   // .........................................*...........................
        // smlal2 v<previous_crt_upper_32>.2d, v<input_1>.4s, v<input_33>.s[1]                 // ..........................................*..........................
        // smlal2 v<previous_crt_upper_32>.2d, v<input_2>.4s, v<input_33>.s[2]                 // ...........................................*.........................
        // smlal2 v<previous_crt_upper_32>.2d, v<input_3>.4s, v<input_33>.s[3]                 // ............................................*........................
        // smlal2 v<previous_crt_upper_32>.2d, v<input_4>.4s, v<input_34>.s[0]                 // .............................................*.......................
        // umov x<umov_35>, v<previous_crt_upper_27>.d[0]                                      // .........................................*...........................
        // umov x<umov_36>, v<previous_crt_upper_31>.d[0]                                      // ...........................................*.........................
        // umov x<umov_37>, v<zip1_19>.d[0]                                                    // .........................*...........................................
        // add x<add_38>, x11, x<umov_37>                                                      // ...........................*.........................................
        // add x<umov_35>, x<umov_35>, x<add_38>, asr #13                                      // ...........................................*.........................
        // add x<umov_36>, x<umov_36>, x<umov_35>, asr #32                                     // .............................................*.......................
        // asr x11, x<umov_36>, #19                                                            // ...............................................*.....................
        // bfi x<umov_35>, x<umov_36>, #32, #32                                                // ...............................................*.....................
        // and x<and_39>, x<add_38>, #8191                                                     // ............................*........................................
        // orr x<orr_40>, x<and_39>, x<umov_35>, lsl #13                                       // ................................................*....................
        // str x<orr_40>, [x0, #0]                                                             // .................................................*...................
        // umov x<umov_41>, v<previous_crt_upper_27>.d[1]                                      // ................................................*....................
        // umov x<umov_42>, v<previous_crt_upper_31>.d[1]                                      // ..............................................*......................
        // umov x<umov_43>, v<zip1_19>.d[1]                                                    // ...........................*.........................................
        // add x<add_44>, x11, x<umov_43>                                                      // ................................................*....................
        // add x<umov_41>, x<umov_41>, x<add_44>, asr #13                                      // ..................................................*..................
        // add x<umov_42>, x<umov_42>, x<umov_41>, asr #32                                     // ....................................................*................
        // asr x11, x<umov_42>, #19                                                            // ......................................................*..............
        // bfi x<umov_41>, x<umov_42>, #32, #32                                                // ........................................................*............
        // and x<and_45>, x<add_44>, #8191                                                     // .................................................*...................
        // orr x<orr_46>, x<and_45>, x<umov_41>, lsl #13                                       // .........................................................*...........
        // str x<orr_46>, [x0, #8]                                                             // ..........................................................*..........
        // umov x<umov_47>, v<previous_crt_upper_28>.d[0]                                      // ......................................................*..............
        // umov x<umov_48>, v<previous_crt_upper_32>.d[0]                                      // .................................................*...................
        // umov x<umov_49>, v<zip2_20>.d[0]                                                    // ..................................................*..................
        // add x<add_50>, x11, x<umov_49>                                                      // .......................................................*.............
        // add x<umov_47>, x<umov_47>, x<add_50>, asr #13                                      // ........................................................*............
        // add x<umov_48>, x<umov_48>, x<umov_47>, asr #32                                     // ..........................................................*..........
        // asr x11, x<umov_48>, #19                                                            // ............................................................*........
        // bfi x<umov_47>, x<umov_48>, #32, #32                                                // ............................................................*........
        // and x<and_51>, x<add_50>, #8191                                                     // .........................................................*...........
        // orr x<orr_52>, x<and_51>, x<umov_47>, lsl #13                                       // .............................................................*.......
        // str x<orr_52>, [x0, #16]                                                            // ..............................................................*......
        // umov x<umov_53>, v<previous_crt_upper_28>.d[1]                                      // .........................................................*...........
        // umov x<umov_54>, v<previous_crt_upper_32>.d[1]                                      // ..............................................................*......
        // umov x<umov_55>, v<zip2_20>.d[1]                                                    // ...............................................*.....................
        // add x<add_56>, x11, x<umov_55>                                                      // .............................................................*.......
        // add x<umov_53>, x<umov_53>, x<add_56>, asr #13                                      // ..............................................................*......
        // add x<umov_54>, x<umov_54>, x<umov_53>, asr #32                                     // ................................................................*....
        // asr x11, x<umov_54>, #19                                                            // ..................................................................*..
        // bfi x<umov_53>, x<umov_54>, #32, #32                                                // ..................................................................*..
        // and x<and_57>, x<add_56>, #8191                                                     // ..................................................................*..
        // orr x<orr_58>, x<and_57>, x<umov_53>, lsl #13                                       // ...................................................................*.
        // str x<orr_58>, [x0, #24]                                                            // ....................................................................*

        slothy_zone14_end:
    add x5, x5, #16
    add x8, x8, #16
    add x6, x6, #16
    add x10, x10, #16
    add x12, x12, #16
    add x0, x0, #32
    subs x9, x9, #16
    b.ne .Lwntt_pack_loop
    ret
.Lwntt_restore_gprs:
    add sp, sp, #25, lsl #12
    add sp, sp, #1344
    ldr x30, [sp, #80]
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #96
    ldp d10, d11, [sp, #16]
    ldp d12, d13, [sp, #32]
    ldp d14, d15, [sp, #48]
    ldp d8, d9, [sp], #64
    ret
.size mul131072, .-mul131072

.section .rodata
.p2align 4
.Lwntt_constants0:
    .word 268369921, 268369921, 268369921, 268369921
    .word 4026597377, 4026597377, 4026597377, 4026597377
    .word -130357008, -130357008, -130357008, -130357008
    .word -1043110726, -1043110726, -1043110726, -1043110726
    .word 8, 8, 8, 8
    .word 2147483648, 2147483648, 2147483648, 2147483648
    .word 1048560, 1048560, 1048560, 1048560
    .word 8390528, 8390528, 8390528, 8390528
    .word 117438592, 117438592, 117438592, 117438592
    .word 97334924, 97334924, 97334924, 97334924
    .word 778869543, 778869543, 778869543, 778869543
    .word -6225889, -6225889, -6225889, -6225889
.Lwntt_f0_1024:
    .word 1, 8
    .word 28242170, 225992533
    .word 71064168, 568652173
    .word -19223387, -153824650
    .word 39593842, 316828085
    .word -128003797, -1024280441
    .word -64217206, -513863101
    .word -57455860, -459759124
    .word -102773617, -822389712
    .word 87088032, 696874389
    .word -37051834, -296487055
    .word 44144526, 353242448
    .word 49823188, 398682837
    .word -77389872, -619270163
    .word 120936039, 967724569
    .word -42156432, -337333812
    .word -47600907, -380900248
    .word 51974898, 415900721
    .word 2419351, 19359534
    .word -64764693, -518244066
    .word 122985686, 984125749
    .word 118377542, 947251595
    .word -21625356, -173045095
    .word -107197955, -857793059
    .word -51997749, -416083573
    .word 65413984, 523439663
    .word 83853696, 670993382
    .word 97439895, 779709516
    .word 66112528, 529029380
    .word 72621624, 581114864
    .word 87844233, 702925474
    .word 110201077, 881823902
    .word -90670588, -725541836
    .word 98861208, 791082797
    .word -133081916, -1064915313
    .word -10143115, -81164735
    .word 111284191, 890490930
    .word 58711370, 469805657
    .word 53818192, 430650674
    .word -40718170, -325824906
    .word -73825164, -590745535
    .word -8411857, -67311289
    .word 9757140, 78076181
    .word 34971158, 279837583
    .word -34809444, -278543555
    .word 69773246, 558322275
    .word 132703565, 1061887766
    .word -26344019, -210803617
    .word -133035932, -1064547351
    .word 35754446, 286105417
    .word -14542514, -116368522
    .word 101003336, 808224005
    .word 115504656, 924262895
    .word -9842125, -78756227
    .word 104784816, 838483233
    .word 43194148, 345637567
    .word 62061822, 496615818
    .word 75073484, 600734533
    .word 54284329, 434380680
    .word 61574386, 492715378
    .word 128164980, 1025570220
    .word 131304314, 1050691024
    .word 96648403, 773376034
    .word -49675259, -397499116
    .word -69574326, -556730526
    .word 12196542, 97596163
    .word -6576175, -52622247
    .word -48471700, -387868293
    .word 119224607, 954029770
    .word -99392088, -795330874
    .word -47751177, -382102701
    .word 103019692, 824358792
    .word -102579498, -820836380
    .word -100229847, -802034582
    .word 117496916, 940204867
    .word 103234978, 826081501
    .word 120670867, 965602675
    .word 56155754, 449355736
    .word 123954975, 991881955
    .word -130696933, -1045830790
    .word -7802111, -62432130
    .word 67225153, 537932553
    .word 119707826, 957896466
    .word -93469550, -747939000
    .word -33165861, -265391680
    .word 85252512, 682186643
    .word 34119889, 273025768
    .word -67620310, -541094581
    .word -47713731, -381803060
    .word 13458851, 107697101
    .word 78488715, 628063053
    .word 97318594, 778738871
    .word 4690923, 37536548
    .word -40158424, -321345844
    .word 37667151, 301410793
    .word 85678851, 685598188
    .word 87759933, 702250909
    .word 4839268, 38723598
    .word 21713495, 173750379
    .word -55567611, -444649443
    .word 91114882, 729097055
    .word 92160417, 737463378
    .word 63703579, 509753082
    .word 47375162, 379093847
    .word 83571649, 668736455
    .word -34256894, -274122075
    .word 106640438, 853331834
    .word 93740850, 750109930
    .word -95727610, -766007891
    .word -71598752, -572929889
    .word -106338196, -850913307
    .word 102496964, 820175947
    .word -46265048, -370210766
    .word -102915173, -823522436
    .word -123185272, -985722827
    .word -18298478, -146423571
    .word -41084242, -328754197
    .word -58644800, -469272967
    .word 96142103, 769324645
    .word -42585458, -340766858
    .word -39264098, -314189489
    .word 109479656, 876051124
    .word 59208162, 473780963
    .word -109902969, -879438455
    .word 6323336, 50599041
    .word 113309038, 906693661
    .word -9446767, -75592591
    .word 73698550, 589732375
    .word -84873119, -679150758
    .word -89982925, -720039188
    .word 68136911, 545228398
    .word 50222736, 401880002
    .word -124918999, -999596030
    .word 129490303, 1036175393
    .word 39153512, 313304585
    .word -8950678, -71622910
    .word -84893967, -679317582
    .word -79136411, -633245887
    .word -75673633, -605536898
    .word -125267062, -1002381214
    .word -71460019, -571819754
    .word 82155735, 657406377
    .word -58071669, -464686799
    .word 95861179, 767076704
    .word -125976015, -1008054223
    .word 100457939, 803859764
    .word 12328961, 98655774
    .word 58483920, 467985613
    .word 74680748, 597591878
    .word 66242139, 530066521
    .word 2795054, 22365892
    .word 61664240, 493434386
    .word 94135184, 753265372
    .word -62844488, -502878675
    .word 27244461, 218008912
    .word 103731033, 830050910
    .word 75324254, 602741183
    .word 61040039, 488439558
    .word -13250338, -106028589
    .word -60072008, -480693419
    .word -71274504, -570335272
    .word 42355602, 338927561
    .word 7055647, 56458960
    .word -31267878, -250204108
    .word 109254766, 874251565
    .word -79852752, -638978014
    .word -33479018, -267897548
    .word -17231623, -137886647
    .word 99790517, 798519084
    .word 64884498, 519202741
    .word 90597117, 724953924
    .word -43104106, -344917055
    .word 114407843, 915486248
    .word -59284831, -474394465
    .word 19493867, 155989019
    .word 21116414, 168972564
    .word 105312654, 842706968
    .word -78649100, -629346447
    .word 98142515, 785331848
    .word 39269267, 314230851
    .word -118939950, -951751958
    .word -126945619, -1015812949
    .word 41086336, 328770953
    .word -112003761, -896248895
    .word 35289455, 282384580
    .word 44301230, 354496386
    .word 22463657, 179753140
    .word -47879495, -383129496
    .word -76707105, -613806693
    .word 27056737, 216506753
    .word 18399308, 147230408
    .word 25853611, 206879395
    .word -18186460, -145527209
    .word 45686070, 365577811
    .word 18729522, 149872765
    .word 131023241, 1048441891
    .word 99093252, 792939602
    .word -32087335, -256761365
    .word 13860432, 110910533
    .word 16128104, 129056339
    .word -72061017, -576628912
    .word -81506359, -652210101
    .word -18203709, -145665234
    .word -12097645, -96804794
    .word -121675103, -973638525
    .word 10003248, 80045526
    .word -122008382, -976305408
    .word 26067051, 208587332
    .word 133782759, 1070523426
    .word -17861009, -142922965
    .word 86730411, 694012722
    .word 71847431, 574919807
    .word 100099056, 800987999
    .word -95560742, -764672621
    .word 67012048, 536227297
    .word 35918322, 287416745
    .word -108349160, -867004948
    .word -100123291, -801181926
    .word -10130658, -81065055
    .word 91029450, 728413433
    .word -47317233, -378630302
    .word -25944135, -207603764
    .word -84143174, -673309772
    .word 36946189, 295641689
    .word 48587502, 388794935
    .word 24688427, 197555647
    .word -91452641, -731799787
    .word 69584498, 556811922
    .word 111341228, 890947337
    .word -117274103, -938421927
    .word -118518376, -948378542
    .word 74454717, 595783189
    .word -92744225, -742134983
    .word 42719459, 341839128
    .word -34339674, -274784477
    .word -9810331, -78501813
    .word 70582130, 564794927
    .word 50986641, 407992734
    .word -47994339, -384048472
    .word -1613379, -12910184
    .word 131414476, 1051572536
    .word 98085790, 784877938
    .word -97765534, -782315264
    .word -49286409, -394387557
    .word -67307067, -538588025
    .word 68267735, 546275246
    .word -113201512, -905833243
    .word -97007849, -776252304
    .word -124730815, -998090191
    .word 56094099, 448862376
    .word 37011073, 296160888
    .word 83725194, 669965115
    .word 88552238, 708590897
    .word 1698059, 13587789
    .word -28824907, -230655568
    .word -43078133, -344709220
    .word -75074761, -600744752
    .word 110403916, 883447010
    .word -101483624, -812067248
    .word -1562592, -12503789
    .word 29274521, 234253358
    .word -73081523, -584794954
    .word -66148505, -529317266
    .word -92650808, -741387464
    .word -3179002, -25438226
    .word -99693395, -797741918
    .word 130557622, 1044716030
    .word -134100899, -1073069168
    .word 78852289, 630972356
    .word 114486793, 916118002
    .word 42733001, 341947490
    .word -6010959, -48099415
    .word -33383981, -267137066
    .word 66298746, 530519487
    .word 27692847, 221596876
    .word -74093574, -592893339
    .word -112472991, -900003652
    .word 68559335, 548608616
    .word 104174682, 833600969
    .word 30930936, 247507914
    .word 46529833, 372329563
    .word 78049958, 624552140
    .word 91898237, 735365426
    .word 126063290, 1008752594
    .word 25574347, 204644737
    .word 84058929, 672635647
    .word 69161747, 553429088
    .word -53222994, -425887927
    .word 105446074, 843774589
    .word 77981460, 624004022
    .word -29871855, -239033197
    .word 66310724, 530615335
    .word -102065274, -816721584
    .word 131491239, 1052186790
    .word -108810259, -870694641
    .word 113948404, 911809838
    .word 72052889, 576563873
    .word -14568946, -116580029
    .word -59283803, -474386239
    .word 68493159, 548079078
    .word 78462606, 627854130
    .word -65324949, -522727209
    .word 99962405, 799894524
    .word 11500489, 92026379
    .word 42982065, 343940489
    .word 126188511, 1009754606
    .word -40475021, -323879239
    .word -67970382, -543895841
    .word -92760331, -742263862
    .word 61345534, 490884115
    .word 3883583, 31076251
    .word -96828143, -774814305
    .word 19095174, 152798696
    .word 62408001, 499385927
    .word -63350037, -506924055
    .word 42980173, 343925349
    .word 97617150, 781127902
    .word -40550456, -324482866
    .word 72738487, 582049996
    .word -129101436, -1033063697
    .word -93509205, -748256317
    .word -68736878, -550029306
    .word -80159028, -641428820
    .word -101414187, -811511616
    .word 70982951, 568002278
    .word -5829490, -46647308
    .word -15417588, -123370823
    .word 29987725, 239960383
    .word 119480423, 956076798
    .word -87074609, -696766979
    .word -74998629, -600135547
    .word 63483304, 507990451
    .word 86517113, 692305921
    .word -95282463, -762445845
    .word 56700993, 453718713
    .word 58786546, 470407212
    .word 112745081, 902180904
    .word 107527972, 860433840
    .word -39141691, -313209994
    .word 7460524, 59698767
    .word -131798756, -1054647526
    .word -119568150, -956778785
    .word 77337691, 618852613
    .word 61997323, 496099700
    .word -89995519, -720139965
    .word -23606744, -188900069
    .word 81777479, 654379590
    .word -95251863, -762200985
    .word 115957373, 927885515
    .word 20857483, 166900611
    .word -124400208, -995444689
    .word -11100143, -88822829
    .word -96332896, -770851361
    .word -34481514, -275919474
    .word 78607636, 629014654
    .word 34855849, 278914885
    .word 57801361, 462523807
    .word -129576773, -1036867322
    .word 26687688, 213553640
    .word -43575145, -348686287
    .word 47877183, 383110996
    .word -5299132, -42403408
    .word -85021501, -680338104
    .word -123335450, -986924545
    .word -52673254, -421488933
    .word -49057739, -392557750
    .word 15927889, 127454228
    .word -23892097, -191183451
    .word -25800822, -206456980
    .word 99187435, 793693250
    .word 85922744, 687549808
    .word -95434564, -763662950
    .word -76642651, -613290935
    .word -5292226, -42348147
    .word 118841873, 950967150
    .word 65593170, 524873501
    .word 33727019, 269882040
    .word -82934386, -663637106
    .word 32225581, 257867603
    .word 107562680, 860711571
    .word 103143177, 825346914
    .word -85340443, -682890263
    .word 98878775, 791223367
    .word 49504466, 396132439
    .word -82776351, -662372518
    .word 23405380, 187288764
    .word -11101448, -88833271
    .word 82684352, 661636346
    .word 82771912, 662336997
    .word -61644903, -493279652
    .word -108083129, -864876180
    .word -91704337, -733813847
    .word -57538295, -460418765
    .word 131377029, 1051272887
    .word -108965460, -871936552
    .word -81527994, -652383223
    .word 40758458, 326147289
    .word 5905084, 47252208
    .word 71295013, 570499384
    .word 34019410, 272221739
    .word -69075086, -552735631
    .word 14237844, 113930567
    .word 101839787, 814917247
    .word 44547301, 356465434
    .word -105996489, -848178984
    .word 67321994, 538707470
    .word -106542036, -852544426
    .word 21739535, 173958750
    .word 36955649, 295717388
    .word -76925614, -615555192
    .word 25065602, 200573783
    .word 10112777, 80921972
    .word -17079898, -136672551
    .word 80505160, 644198553
    .word -22541719, -180377789
    .word 66505970, 532177684
    .word -128108241, -1025116197
    .word 132750946, 1062266907
    .word 23486645, 187939043
    .word -10720790, -85787264
    .word 59966873, 479852134
    .word 75537498, 604447552
    .word 44942358, 359626662
    .word -50138453, -401205573
    .word 18533839, 148306919
    .word -108115637, -865136308
    .word -94666956, -757520587
    .word -83231671, -666015967
    .word 11695616, 93587776
    .word -123440080, -987761789
    .word -9720223, -77780773
    .word -35924353, -287465005
    .word -73648196, -589329445
    .word 98889920, 791312549
    .word 10571783, 84594917
    .word -32260862, -258149920
    .word -62045777, -496487427
    .word 62117518, 497061495
    .word -133503098, -1068285592
    .word 124590349, 996966188
    .word -76573097, -612734367
    .word -117221766, -938003129
    .word 78777967, 630377634
    .word 21080194, 168682734
    .word -68315815, -546659980
    .word -86901749, -695383761
    .word -50725340, -405901816
    .word 119169851, 953591615
    .word 88202115, 705789229
    .word 126520315, 1012409687
    .word -116401819, -931441951
    .word 57599709, 460910197
    .word 126821849, 1014822548
    .word -56246211, -450079569
    .word 55721255, 445878895
    .word -124400051, -995443432
    .word 129001811, 1032266502
    .word 57574719, 460710228
    .word -100484142, -804069439
    .word 122332647, 978900162
    .word 66003795, 528159303
    .word -94612904, -757088065
    .word -25569479, -204605784
    .word -6574921, -52612213
    .word -57620092, -461073301
    .word -133492414, -1068200099
    .word -52226496, -417913996
    .word -45508694, -364158457
    .word 71471012, 571907720
    .word -119979522, -960070565
    .word 41630462, 333125024
    .word 56943278, 455657467
    .word 85069259, 680720261
    .word 85667364, 685506269
    .word 129187632, 1033753433
    .word 72041134, 576469810
    .word -27685019, -221534237
    .word 16985430, 135916622
    .word 71933862, 575611424
    .word 6292910, 50355574
    .word -130838261, -1046961690
    .word 48631162, 389144300
    .word -81956368, -655811052
    .word -54534442, -436382073
    .word -30748955, -246051710
    .word -60548134, -484503357
    .word 40553702, 324508841
    .word 87202272, 697788532
    .word 5258704, 42079905
    .word -43783325, -350352134
    .word 41155851, 329327209
    .word 16471674, 131805571
    .word -92577793, -740803201
    .word -55609416, -444983965
    .word -13519489, -108182323
    .word 109642647, 877355371
    .word -70516281, -564268007
    .word 132483080, 1060123455
    .word -13919506, -111383241
    .word 61720173, 493881959
    .word -130295133, -1042615605
    .word -57635675, -461197995
    .word -104557084, -836660932
    .word 117507527, 940289775
    .word 11699091, 93615583
    .word 63079505, 504759270
    .word 37936257, 303564167
    .word -13083849, -104696352
    .word 109553202, 876639636
    .word -25345558, -202813978
    .word -128814716, -1030769377
    .word -24153138, -193272289
.Lwntt_f0_512:
    .word 1, 8
    .word 71064168, 568652173
    .word 39593842, 316828085
    .word -64217206, -513863101
    .word -102773617, -822389712
    .word -37051834, -296487055
    .word 49823188, 398682837
    .word 120936039, 967724569
    .word -47600907, -380900248
    .word 2419351, 19359534
    .word 122985686, 984125749
    .word -21625356, -173045095
    .word -51997749, -416083573
    .word 83853696, 670993382
    .word 66112528, 529029380
    .word 87844233, 702925474
    .word -90670588, -725541836
    .word -133081916, -1064915313
    .word 111284191, 890490930
    .word 53818192, 430650674
    .word -73825164, -590745535
    .word 9757140, 78076181
    .word -34809444, -278543555
    .word 132703565, 1061887766
    .word -133035932, -1064547351
    .word -14542514, -116368522
    .word 115504656, 924262895
    .word 104784816, 838483233
    .word 62061822, 496615818
    .word 54284329, 434380680
    .word 128164980, 1025570220
    .word 96648403, 773376034
    .word -69574326, -556730526
    .word -6576175, -52622247
    .word 119224607, 954029770
    .word -47751177, -382102701
    .word -102579498, -820836380
    .word 117496916, 940204867
    .word 120670867, 965602675
    .word 123954975, 991881955
    .word -7802111, -62432130
    .word 119707826, 957896466
    .word -33165861, -265391680
    .word 34119889, 273025768
    .word -47713731, -381803060
    .word 78488715, 628063053
    .word 4690923, 37536548
    .word 37667151, 301410793
    .word 87759933, 702250909
    .word 21713495, 173750379
    .word 91114882, 729097055
    .word 63703579, 509753082
    .word 83571649, 668736455
    .word 106640438, 853331834
    .word -95727610, -766007891
    .word -106338196, -850913307
    .word -46265048, -370210766
    .word -123185272, -985722827
    .word -41084242, -328754197
    .word 96142103, 769324645
    .word -39264098, -314189489
    .word 59208162, 473780963
    .word 6323336, 50599041
    .word -9446767, -75592591
    .word -84873119, -679150758
    .word 68136911, 545228398
    .word -124918999, -999596030
    .word 39153512, 313304585
    .word -84893967, -679317582
    .word -75673633, -605536898
    .word -71460019, -571819754
    .word -58071669, -464686799
    .word -125976015, -1008054223
    .word 12328961, 98655774
    .word 74680748, 597591878
    .word 2795054, 22365892
    .word 94135184, 753265372
    .word 27244461, 218008912
    .word 75324254, 602741183
    .word -13250338, -106028589
    .word -71274504, -570335272
    .word 7055647, 56458960
    .word 109254766, 874251565
    .word -33479018, -267897548
    .word 99790517, 798519084
    .word 90597117, 724953924
    .word 114407843, 915486248
    .word 19493867, 155989019
    .word 105312654, 842706968
    .word 98142515, 785331848
    .word -118939950, -951751958
    .word 41086336, 328770953
    .word 35289455, 282384580
    .word 22463657, 179753140
    .word -76707105, -613806693
    .word 18399308, 147230408
    .word -18186460, -145527209
    .word 18729522, 149872765
    .word 99093252, 792939602
    .word 13860432, 110910533
    .word -72061017, -576628912
    .word -18203709, -145665234
    .word -121675103, -973638525
    .word -122008382, -976305408
    .word 133782759, 1070523426
    .word 86730411, 694012722
    .word 100099056, 800987999
    .word 67012048, 536227297
    .word -108349160, -867004948
    .word -10130658, -81065055
    .word -47317233, -378630302
    .word -84143174, -673309772
    .word 48587502, 388794935
    .word -91452641, -731799787
    .word 111341228, 890947337
    .word -118518376, -948378542
    .word -92744225, -742134983
    .word -34339674, -274784477
    .word 70582130, 564794927
    .word -47994339, -384048472
    .word 131414476, 1051572536
    .word -97765534, -782315264
    .word -67307067, -538588025
    .word -113201512, -905833243
    .word -124730815, -998090191
    .word 37011073, 296160888
    .word 88552238, 708590897
    .word -28824907, -230655568
    .word -75074761, -600744752
    .word -101483624, -812067248
    .word 29274521, 234253358
    .word -66148505, -529317266
    .word -3179002, -25438226
    .word 130557622, 1044716030
    .word 78852289, 630972356
    .word 42733001, 341947490
    .word -33383981, -267137066
    .word 27692847, 221596876
    .word -112472991, -900003652
    .word 104174682, 833600969
    .word 46529833, 372329563
    .word 91898237, 735365426
    .word 25574347, 204644737
    .word 69161747, 553429088
    .word 105446074, 843774589
    .word -29871855, -239033197
    .word -102065274, -816721584
    .word -108810259, -870694641
    .word 72052889, 576563873
    .word -59283803, -474386239
    .word 78462606, 627854130
    .word 99962405, 799894524
    .word 42982065, 343940489
    .word -40475021, -323879239
    .word -92760331, -742263862
    .word 3883583, 31076251
    .word 19095174, 152798696
    .word -63350037, -506924055
    .word 97617150, 781127902
    .word 72738487, 582049996
    .word -93509205, -748256317
    .word -80159028, -641428820
    .word 70982951, 568002278
    .word -15417588, -123370823
    .word 119480423, 956076798
    .word -74998629, -600135547
    .word 86517113, 692305921
    .word 56700993, 453718713
    .word 112745081, 902180904
    .word -39141691, -313209994
    .word -131798756, -1054647526
    .word 77337691, 618852613
    .word -89995519, -720139965
    .word 81777479, 654379590
    .word 115957373, 927885515
    .word -124400208, -995444689
    .word -96332896, -770851361
    .word 78607636, 629014654
    .word 57801361, 462523807
    .word 26687688, 213553640
    .word 47877183, 383110996
    .word -85021501, -680338104
    .word -52673254, -421488933
    .word 15927889, 127454228
    .word -25800822, -206456980
    .word 85922744, 687549808
    .word -76642651, -613290935
    .word 118841873, 950967150
    .word 33727019, 269882040
    .word 32225581, 257867603
    .word 103143177, 825346914
    .word 98878775, 791223367
    .word -82776351, -662372518
    .word -11101448, -88833271
    .word 82771912, 662336997
    .word -108083129, -864876180
    .word -57538295, -460418765
    .word -108965460, -871936552
    .word 40758458, 326147289
    .word 71295013, 570499384
    .word -69075086, -552735631
    .word 101839787, 814917247
    .word -105996489, -848178984
    .word -106542036, -852544426
    .word 36955649, 295717388
    .word 25065602, 200573783
    .word -17079898, -136672551
    .word -22541719, -180377789
    .word -128108241, -1025116197
    .word 23486645, 187939043
    .word 59966873, 479852134
    .word 44942358, 359626662
    .word 18533839, 148306919
    .word -94666956, -757520587
    .word 11695616, 93587776
    .word -9720223, -77780773
    .word -73648196, -589329445
    .word 10571783, 84594917
    .word -62045777, -496487427
    .word -133503098, -1068285592
    .word -76573097, -612734367
    .word 78777967, 630377634
    .word -68315815, -546659980
    .word -50725340, -405901816
    .word 88202115, 705789229
    .word -116401819, -931441951
    .word 126821849, 1014822548
    .word 55721255, 445878895
    .word 129001811, 1032266502
    .word -100484142, -804069439
    .word 66003795, 528159303
    .word -25569479, -204605784
    .word -57620092, -461073301
    .word -52226496, -417913996
    .word 71471012, 571907720
    .word 41630462, 333125024
    .word 85069259, 680720261
    .word 129187632, 1033753433
    .word -27685019, -221534237
    .word 71933862, 575611424
    .word -130838261, -1046961690
    .word -81956368, -655811052
    .word -30748955, -246051710
    .word 40553702, 324508841
    .word 5258704, 42079905
    .word 41155851, 329327209
    .word -92577793, -740803201
    .word -13519489, -108182323
    .word -70516281, -564268007
    .word -13919506, -111383241
    .word -130295133, -1042615605
    .word -104557084, -836660932
    .word 11699091, 93615583
    .word 37936257, 303564167
    .word 109553202, 876639636
    .word -128814716, -1030769377
.Lwntt_f0_256:
    .word 1, 8
    .word 39593842, 316828085
    .word -102773617, -822389712
    .word 49823188, 398682837
    .word -47600907, -380900248
    .word 122985686, 984125749
    .word -51997749, -416083573
    .word 66112528, 529029380
    .word -90670588, -725541836
    .word 111284191, 890490930
    .word -73825164, -590745535
    .word -34809444, -278543555
    .word -133035932, -1064547351
    .word 115504656, 924262895
    .word 62061822, 496615818
    .word 128164980, 1025570220
    .word -69574326, -556730526
    .word 119224607, 954029770
    .word -102579498, -820836380
    .word 120670867, 965602675
    .word -7802111, -62432130
    .word -33165861, -265391680
    .word -47713731, -381803060
    .word 4690923, 37536548
    .word 87759933, 702250909
    .word 91114882, 729097055
    .word 83571649, 668736455
    .word -95727610, -766007891
    .word -46265048, -370210766
    .word -41084242, -328754197
    .word -39264098, -314189489
    .word 6323336, 50599041
    .word -84873119, -679150758
    .word -124918999, -999596030
    .word -84893967, -679317582
    .word -71460019, -571819754
    .word -125976015, -1008054223
    .word 74680748, 597591878
    .word 94135184, 753265372
    .word 75324254, 602741183
    .word -71274504, -570335272
    .word 109254766, 874251565
    .word 99790517, 798519084
    .word 114407843, 915486248
    .word 105312654, 842706968
    .word -118939950, -951751958
    .word 35289455, 282384580
    .word -76707105, -613806693
    .word -18186460, -145527209
    .word 99093252, 792939602
    .word -72061017, -576628912
    .word -121675103, -973638525
    .word 133782759, 1070523426
    .word 100099056, 800987999
    .word -108349160, -867004948
    .word -47317233, -378630302
    .word 48587502, 388794935
    .word 111341228, 890947337
    .word -92744225, -742134983
    .word 70582130, 564794927
    .word 131414476, 1051572536
    .word -67307067, -538588025
    .word -124730815, -998090191
    .word 88552238, 708590897
    .word -75074761, -600744752
    .word 29274521, 234253358
    .word -3179002, -25438226
    .word 78852289, 630972356
    .word -33383981, -267137066
    .word -112472991, -900003652
    .word 46529833, 372329563
    .word 25574347, 204644737
    .word 105446074, 843774589
    .word -102065274, -816721584
    .word 72052889, 576563873
    .word 78462606, 627854130
    .word 42982065, 343940489
    .word -92760331, -742263862
    .word 19095174, 152798696
    .word 97617150, 781127902
    .word -93509205, -748256317
    .word 70982951, 568002278
    .word 119480423, 956076798
    .word 86517113, 692305921
    .word 112745081, 902180904
    .word -131798756, -1054647526
    .word -89995519, -720139965
    .word 115957373, 927885515
    .word -96332896, -770851361
    .word 57801361, 462523807
    .word 47877183, 383110996
    .word -52673254, -421488933
    .word -25800822, -206456980
    .word -76642651, -613290935
    .word 33727019, 269882040
    .word 103143177, 825346914
    .word -82776351, -662372518
    .word 82771912, 662336997
    .word -57538295, -460418765
    .word 40758458, 326147289
    .word -69075086, -552735631
    .word -105996489, -848178984
    .word 36955649, 295717388
    .word -17079898, -136672551
    .word -128108241, -1025116197
    .word 59966873, 479852134
    .word 18533839, 148306919
    .word 11695616, 93587776
    .word -73648196, -589329445
    .word -62045777, -496487427
    .word -76573097, -612734367
    .word -68315815, -546659980
    .word 88202115, 705789229
    .word 126821849, 1014822548
    .word 129001811, 1032266502
    .word 66003795, 528159303
    .word -57620092, -461073301
    .word 71471012, 571907720
    .word 85069259, 680720261
    .word -27685019, -221534237
    .word -130838261, -1046961690
    .word -30748955, -246051710
    .word 5258704, 42079905
    .word -92577793, -740803201
    .word -70516281, -564268007
    .word -130295133, -1042615605
    .word 11699091, 93615583
    .word 109553202, 876639636
.Lwntt_f0_128:
    .word 1, 8
    .word -102773617, -822389712
    .word -47600907, -380900248
    .word -51997749, -416083573
    .word -90670588, -725541836
    .word -73825164, -590745535
    .word -133035932, -1064547351
    .word 62061822, 496615818
    .word -69574326, -556730526
    .word -102579498, -820836380
    .word -7802111, -62432130
    .word -47713731, -381803060
    .word 87759933, 702250909
    .word 83571649, 668736455
    .word -46265048, -370210766
    .word -39264098, -314189489
    .word -84873119, -679150758
    .word -84893967, -679317582
    .word -125976015, -1008054223
    .word 94135184, 753265372
    .word -71274504, -570335272
    .word 99790517, 798519084
    .word 105312654, 842706968
    .word 35289455, 282384580
    .word -18186460, -145527209
    .word -72061017, -576628912
    .word 133782759, 1070523426
    .word -108349160, -867004948
    .word 48587502, 388794935
    .word -92744225, -742134983
    .word 131414476, 1051572536
    .word -124730815, -998090191
    .word -75074761, -600744752
    .word -3179002, -25438226
    .word -33383981, -267137066
    .word 46529833, 372329563
    .word 105446074, 843774589
    .word 72052889, 576563873
    .word 42982065, 343940489
    .word 19095174, 152798696
    .word -93509205, -748256317
    .word 119480423, 956076798
    .word 112745081, 902180904
    .word -89995519, -720139965
    .word -96332896, -770851361
    .word 47877183, 383110996
    .word -25800822, -206456980
    .word 33727019, 269882040
    .word -82776351, -662372518
    .word -57538295, -460418765
    .word -69075086, -552735631
    .word 36955649, 295717388
    .word -128108241, -1025116197
    .word 18533839, 148306919
    .word -73648196, -589329445
    .word -76573097, -612734367
    .word 88202115, 705789229
    .word 129001811, 1032266502
    .word -57620092, -461073301
    .word 85069259, 680720261
    .word -130838261, -1046961690
    .word 5258704, 42079905
    .word -70516281, -564268007
    .word 11699091, 93615583
.Lwntt_f0_64:
    .word 1, 8
    .word -47600907, -380900248
    .word -90670588, -725541836
    .word -133035932, -1064547351
    .word -69574326, -556730526
    .word -7802111, -62432130
    .word 87759933, 702250909
    .word -46265048, -370210766
    .word -84873119, -679150758
    .word -125976015, -1008054223
    .word -71274504, -570335272
    .word 105312654, 842706968
    .word -18186460, -145527209
    .word 133782759, 1070523426
    .word 48587502, 388794935
    .word 131414476, 1051572536
    .word -75074761, -600744752
    .word -33383981, -267137066
    .word 105446074, 843774589
    .word 42982065, 343940489
    .word -93509205, -748256317
    .word 112745081, 902180904
    .word -96332896, -770851361
    .word -25800822, -206456980
    .word -82776351, -662372518
    .word -69075086, -552735631
    .word -128108241, -1025116197
    .word -73648196, -589329445
    .word 88202115, 705789229
    .word -57620092, -461073301
    .word -130838261, -1046961690
    .word -70516281, -564268007
.Lwntt_f0_32:
    .word 1, 8
    .word -90670588, -725541836
    .word -69574326, -556730526
    .word 87759933, 702250909
    .word -84873119, -679150758
    .word -71274504, -570335272
    .word -18186460, -145527209
    .word 48587502, 388794935
    .word -75074761, -600744752
    .word 105446074, 843774589
    .word -93509205, -748256317
    .word -96332896, -770851361
    .word -82776351, -662372518
    .word -128108241, -1025116197
    .word 88202115, 705789229
    .word -130838261, -1046961690
.Lwntt_f0_16:
    .word 1, 8
    .word -69574326, -556730526
    .word -84873119, -679150758
    .word -18186460, -145527209
    .word -75074761, -600744752
    .word -93509205, -748256317
    .word -82776351, -662372518
    .word 88202115, 705789229
.Lwntt_f0_8:
    .word 1, 8
    .word -84873119, -679150758
    .word -75074761, -600744752
    .word -82776351, -662372518
.Lwntt_i0_1024:
    .word 1, 8
    .word 24153138, 193272289
    .word 128814716, 1030769377
    .word 25345558, 202813978
    .word -109553202, -876639636
    .word 13083849, 104696352
    .word -37936257, -303564167
    .word -63079505, -504759270
    .word -11699091, -93615583
    .word -117507527, -940289775
    .word 104557084, 836660932
    .word 57635675, 461197995
    .word 130295133, 1042615605
    .word -61720173, -493881959
    .word 13919506, 111383241
    .word -132483080, -1060123455
    .word 70516281, 564268007
    .word -109642647, -877355371
    .word 13519489, 108182323
    .word 55609416, 444983965
    .word 92577793, 740803201
    .word -16471674, -131805571
    .word -41155851, -329327209
    .word 43783325, 350352134
    .word -5258704, -42079905
    .word -87202272, -697788532
    .word -40553702, -324508841
    .word 60548134, 484503357
    .word 30748955, 246051710
    .word 54534442, 436382073
    .word 81956368, 655811052
    .word -48631162, -389144300
    .word 130838261, 1046961690
    .word -6292910, -50355574
    .word -71933862, -575611424
    .word -16985430, -135916622
    .word 27685019, 221534237
    .word -72041134, -576469810
    .word -129187632, -1033753433
    .word -85667364, -685506269
    .word -85069259, -680720261
    .word -56943278, -455657467
    .word -41630462, -333125024
    .word 119979522, 960070565
    .word -71471012, -571907720
    .word 45508694, 364158457
    .word 52226496, 417913996
    .word 133492414, 1068200099
    .word 57620092, 461073301
    .word 6574921, 52612213
    .word 25569479, 204605784
    .word 94612904, 757088065
    .word -66003795, -528159303
    .word -122332647, -978900162
    .word 100484142, 804069439
    .word -57574719, -460710228
    .word -129001811, -1032266502
    .word 124400051, 995443432
    .word -55721255, -445878895
    .word 56246211, 450079569
    .word -126821849, -1014822548
    .word -57599709, -460910197
    .word 116401819, 931441951
    .word -126520315, -1012409687
    .word -88202115, -705789229
    .word -119169851, -953591615
    .word 50725340, 405901816
    .word 86901749, 695383761
    .word 68315815, 546659980
    .word -21080194, -168682734
    .word -78777967, -630377634
    .word 117221766, 938003129
    .word 76573097, 612734367
    .word -124590349, -996966188
    .word 133503098, 1068285592
    .word -62117518, -497061495
    .word 62045777, 496487427
    .word 32260862, 258149920
    .word -10571783, -84594917
    .word -98889920, -791312549
    .word 73648196, 589329445
    .word 35924353, 287465005
    .word 9720223, 77780773
    .word 123440080, 987761789
    .word -11695616, -93587776
    .word 83231671, 666015967
    .word 94666956, 757520587
    .word 108115637, 865136308
    .word -18533839, -148306919
    .word 50138453, 401205573
    .word -44942358, -359626662
    .word -75537498, -604447552
    .word -59966873, -479852134
    .word 10720790, 85787264
    .word -23486645, -187939043
    .word -132750946, -1062266907
    .word 128108241, 1025116197
    .word -66505970, -532177684
    .word 22541719, 180377789
    .word -80505160, -644198553
    .word 17079898, 136672551
    .word -10112777, -80921972
    .word -25065602, -200573783
    .word 76925614, 615555192
    .word -36955649, -295717388
    .word -21739535, -173958750
    .word 106542036, 852544426
    .word -67321994, -538707470
    .word 105996489, 848178984
    .word -44547301, -356465434
    .word -101839787, -814917247
    .word -14237844, -113930567
    .word 69075086, 552735631
    .word -34019410, -272221739
    .word -71295013, -570499384
    .word -5905084, -47252208
    .word -40758458, -326147289
    .word 81527994, 652383223
    .word 108965460, 871936552
    .word -131377029, -1051272887
    .word 57538295, 460418765
    .word 91704337, 733813847
    .word 108083129, 864876180
    .word 61644903, 493279652
    .word -82771912, -662336997
    .word -82684352, -661636346
    .word 11101448, 88833271
    .word -23405380, -187288764
    .word 82776351, 662372518
    .word -49504466, -396132439
    .word -98878775, -791223367
    .word 85340443, 682890263
    .word -103143177, -825346914
    .word -107562680, -860711571
    .word -32225581, -257867603
    .word 82934386, 663637106
    .word -33727019, -269882040
    .word -65593170, -524873501
    .word -118841873, -950967150
    .word 5292226, 42348147
    .word 76642651, 613290935
    .word 95434564, 763662950
    .word -85922744, -687549808
    .word -99187435, -793693250
    .word 25800822, 206456980
    .word 23892097, 191183451
    .word -15927889, -127454228
    .word 49057739, 392557750
    .word 52673254, 421488933
    .word 123335450, 986924545
    .word 85021501, 680338104
    .word 5299132, 42403408
    .word -47877183, -383110996
    .word 43575145, 348686287
    .word -26687688, -213553640
    .word 129576773, 1036867322
    .word -57801361, -462523807
    .word -34855849, -278914885
    .word -78607636, -629014654
    .word 34481514, 275919474
    .word 96332896, 770851361
    .word 11100143, 88822829
    .word 124400208, 995444689
    .word -20857483, -166900611
    .word -115957373, -927885515
    .word 95251863, 762200985
    .word -81777479, -654379590
    .word 23606744, 188900069
    .word 89995519, 720139965
    .word -61997323, -496099700
    .word -77337691, -618852613
    .word 119568150, 956778785
    .word 131798756, 1054647526
    .word -7460524, -59698767
    .word 39141691, 313209994
    .word -107527972, -860433840
    .word -112745081, -902180904
    .word -58786546, -470407212
    .word -56700993, -453718713
    .word 95282463, 762445845
    .word -86517113, -692305921
    .word -63483304, -507990451
    .word 74998629, 600135547
    .word 87074609, 696766979
    .word -119480423, -956076798
    .word -29987725, -239960383
    .word 15417588, 123370823
    .word 5829490, 46647308
    .word -70982951, -568002278
    .word 101414187, 811511616
    .word 80159028, 641428820
    .word 68736878, 550029306
    .word 93509205, 748256317
    .word 129101436, 1033063697
    .word -72738487, -582049996
    .word 40550456, 324482866
    .word -97617150, -781127902
    .word -42980173, -343925349
    .word 63350037, 506924055
    .word -62408001, -499385927
    .word -19095174, -152798696
    .word 96828143, 774814305
    .word -3883583, -31076251
    .word -61345534, -490884115
    .word 92760331, 742263862
    .word 67970382, 543895841
    .word 40475021, 323879239
    .word -126188511, -1009754606
    .word -42982065, -343940489
    .word -11500489, -92026379
    .word -99962405, -799894524
    .word 65324949, 522727209
    .word -78462606, -627854130
    .word -68493159, -548079078
    .word 59283803, 474386239
    .word 14568946, 116580029
    .word -72052889, -576563873
    .word -113948404, -911809838
    .word 108810259, 870694641
    .word -131491239, -1052186790
    .word 102065274, 816721584
    .word -66310724, -530615335
    .word 29871855, 239033197
    .word -77981460, -624004022
    .word -105446074, -843774589
    .word 53222994, 425887927
    .word -69161747, -553429088
    .word -84058929, -672635647
    .word -25574347, -204644737
    .word -126063290, -1008752594
    .word -91898237, -735365426
    .word -78049958, -624552140
    .word -46529833, -372329563
    .word -30930936, -247507914
    .word -104174682, -833600969
    .word -68559335, -548608616
    .word 112472991, 900003652
    .word 74093574, 592893339
    .word -27692847, -221596876
    .word -66298746, -530519487
    .word 33383981, 267137066
    .word 6010959, 48099415
    .word -42733001, -341947490
    .word -114486793, -916118002
    .word -78852289, -630972356
    .word 134100899, 1073069168
    .word -130557622, -1044716030
    .word 99693395, 797741918
    .word 3179002, 25438226
    .word 92650808, 741387464
    .word 66148505, 529317266
    .word 73081523, 584794954
    .word -29274521, -234253358
    .word 1562592, 12503789
    .word 101483624, 812067248
    .word -110403916, -883447010
    .word 75074761, 600744752
    .word 43078133, 344709220
    .word 28824907, 230655568
    .word -1698059, -13587789
    .word -88552238, -708590897
    .word -83725194, -669965115
    .word -37011073, -296160888
    .word -56094099, -448862376
    .word 124730815, 998090191
    .word 97007849, 776252304
    .word 113201512, 905833243
    .word -68267735, -546275246
    .word 67307067, 538588025
    .word 49286409, 394387557
    .word 97765534, 782315264
    .word -98085790, -784877938
    .word -131414476, -1051572536
    .word 1613379, 12910184
    .word 47994339, 384048472
    .word -50986641, -407992734
    .word -70582130, -564794927
    .word 9810331, 78501813
    .word 34339674, 274784477
    .word -42719459, -341839128
    .word 92744225, 742134983
    .word -74454717, -595783189
    .word 118518376, 948378542
    .word 117274103, 938421927
    .word -111341228, -890947337
    .word -69584498, -556811922
    .word 91452641, 731799787
    .word -24688427, -197555647
    .word -48587502, -388794935
    .word -36946189, -295641689
    .word 84143174, 673309772
    .word 25944135, 207603764
    .word 47317233, 378630302
    .word -91029450, -728413433
    .word 10130658, 81065055
    .word 100123291, 801181926
    .word 108349160, 867004948
    .word -35918322, -287416745
    .word -67012048, -536227297
    .word 95560742, 764672621
    .word -100099056, -800987999
    .word -71847431, -574919807
    .word -86730411, -694012722
    .word 17861009, 142922965
    .word -133782759, -1070523426
    .word -26067051, -208587332
    .word 122008382, 976305408
    .word -10003248, -80045526
    .word 121675103, 973638525
    .word 12097645, 96804794
    .word 18203709, 145665234
    .word 81506359, 652210101
    .word 72061017, 576628912
    .word -16128104, -129056339
    .word -13860432, -110910533
    .word 32087335, 256761365
    .word -99093252, -792939602
    .word -131023241, -1048441891
    .word -18729522, -149872765
    .word -45686070, -365577811
    .word 18186460, 145527209
    .word -25853611, -206879395
    .word -18399308, -147230408
    .word -27056737, -216506753
    .word 76707105, 613806693
    .word 47879495, 383129496
    .word -22463657, -179753140
    .word -44301230, -354496386
    .word -35289455, -282384580
    .word 112003761, 896248895
    .word -41086336, -328770953
    .word 126945619, 1015812949
    .word 118939950, 951751958
    .word -39269267, -314230851
    .word -98142515, -785331848
    .word 78649100, 629346447
    .word -105312654, -842706968
    .word -21116414, -168972564
    .word -19493867, -155989019
    .word 59284831, 474394465
    .word -114407843, -915486248
    .word 43104106, 344917055
    .word -90597117, -724953924
    .word -64884498, -519202741
    .word -99790517, -798519084
    .word 17231623, 137886647
    .word 33479018, 267897548
    .word 79852752, 638978014
    .word -109254766, -874251565
    .word 31267878, 250204108
    .word -7055647, -56458960
    .word -42355602, -338927561
    .word 71274504, 570335272
    .word 60072008, 480693419
    .word 13250338, 106028589
    .word -61040039, -488439558
    .word -75324254, -602741183
    .word -103731033, -830050910
    .word -27244461, -218008912
    .word 62844488, 502878675
    .word -94135184, -753265372
    .word -61664240, -493434386
    .word -2795054, -22365892
    .word -66242139, -530066521
    .word -74680748, -597591878
    .word -58483920, -467985613
    .word -12328961, -98655774
    .word -100457939, -803859764
    .word 125976015, 1008054223
    .word -95861179, -767076704
    .word 58071669, 464686799
    .word -82155735, -657406377
    .word 71460019, 571819754
    .word 125267062, 1002381214
    .word 75673633, 605536898
    .word 79136411, 633245887
    .word 84893967, 679317582
    .word 8950678, 71622910
    .word -39153512, -313304585
    .word -129490303, -1036175393
    .word 124918999, 999596030
    .word -50222736, -401880002
    .word -68136911, -545228398
    .word 89982925, 720039188
    .word 84873119, 679150758
    .word -73698550, -589732375
    .word 9446767, 75592591
    .word -113309038, -906693661
    .word -6323336, -50599041
    .word 109902969, 879438455
    .word -59208162, -473780963
    .word -109479656, -876051124
    .word 39264098, 314189489
    .word 42585458, 340766858
    .word -96142103, -769324645
    .word 58644800, 469272967
    .word 41084242, 328754197
    .word 18298478, 146423571
    .word 123185272, 985722827
    .word 102915173, 823522436
    .word 46265048, 370210766
    .word -102496964, -820175947
    .word 106338196, 850913307
    .word 71598752, 572929889
    .word 95727610, 766007891
    .word -93740850, -750109930
    .word -106640438, -853331834
    .word 34256894, 274122075
    .word -83571649, -668736455
    .word -47375162, -379093847
    .word -63703579, -509753082
    .word -92160417, -737463378
    .word -91114882, -729097055
    .word 55567611, 444649443
    .word -21713495, -173750379
    .word -4839268, -38723598
    .word -87759933, -702250909
    .word -85678851, -685598188
    .word -37667151, -301410793
    .word 40158424, 321345844
    .word -4690923, -37536548
    .word -97318594, -778738871
    .word -78488715, -628063053
    .word -13458851, -107697101
    .word 47713731, 381803060
    .word 67620310, 541094581
    .word -34119889, -273025768
    .word -85252512, -682186643
    .word 33165861, 265391680
    .word 93469550, 747939000
    .word -119707826, -957896466
    .word -67225153, -537932553
    .word 7802111, 62432130
    .word 130696933, 1045830790
    .word -123954975, -991881955
    .word -56155754, -449355736
    .word -120670867, -965602675
    .word -103234978, -826081501
    .word -117496916, -940204867
    .word 100229847, 802034582
    .word 102579498, 820836380
    .word -103019692, -824358792
    .word 47751177, 382102701
    .word 99392088, 795330874
    .word -119224607, -954029770
    .word 48471700, 387868293
    .word 6576175, 52622247
    .word -12196542, -97596163
    .word 69574326, 556730526
    .word 49675259, 397499116
    .word -96648403, -773376034
    .word -131304314, -1050691024
    .word -128164980, -1025570220
    .word -61574386, -492715378
    .word -54284329, -434380680
    .word -75073484, -600734533
    .word -62061822, -496615818
    .word -43194148, -345637567
    .word -104784816, -838483233
    .word 9842125, 78756227
    .word -115504656, -924262895
    .word -101003336, -808224005
    .word 14542514, 116368522
    .word -35754446, -286105417
    .word 133035932, 1064547351
    .word 26344019, 210803617
    .word -132703565, -1061887766
    .word -69773246, -558322275
    .word 34809444, 278543555
    .word -34971158, -279837583
    .word -9757140, -78076181
    .word 8411857, 67311289
    .word 73825164, 590745535
    .word 40718170, 325824906
    .word -53818192, -430650674
    .word -58711370, -469805657
    .word -111284191, -890490930
    .word 10143115, 81164735
    .word 133081916, 1064915313
    .word -98861208, -791082797
    .word 90670588, 725541836
    .word -110201077, -881823902
    .word -87844233, -702925474
    .word -72621624, -581114864
    .word -66112528, -529029380
    .word -97439895, -779709516
    .word -83853696, -670993382
    .word -65413984, -523439663
    .word 51997749, 416083573
    .word 107197955, 857793059
    .word 21625356, 173045095
    .word -118377542, -947251595
    .word -122985686, -984125749
    .word 64764693, 518244066
    .word -2419351, -19359534
    .word -51974898, -415900721
    .word 47600907, 380900248
    .word 42156432, 337333812
    .word -120936039, -967724569
    .word 77389872, 619270163
    .word -49823188, -398682837
    .word -44144526, -353242448
    .word 37051834, 296487055
    .word -87088032, -696874389
    .word 102773617, 822389712
    .word 57455860, 459759124
    .word 64217206, 513863101
    .word 128003797, 1024280441
    .word -39593842, -316828085
    .word 19223387, 153824650
    .word -71064168, -568652173
    .word -28242170, -225992533
.Lwntt_i0_512:
    .word 1, 8
    .word 128814716, 1030769377
    .word -109553202, -876639636
    .word -37936257, -303564167
    .word -11699091, -93615583
    .word 104557084, 836660932
    .word 130295133, 1042615605
    .word 13919506, 111383241
    .word 70516281, 564268007
    .word 13519489, 108182323
    .word 92577793, 740803201
    .word -41155851, -329327209
    .word -5258704, -42079905
    .word -40553702, -324508841
    .word 30748955, 246051710
    .word 81956368, 655811052
    .word 130838261, 1046961690
    .word -71933862, -575611424
    .word 27685019, 221534237
    .word -129187632, -1033753433
    .word -85069259, -680720261
    .word -41630462, -333125024
    .word -71471012, -571907720
    .word 52226496, 417913996
    .word 57620092, 461073301
    .word 25569479, 204605784
    .word -66003795, -528159303
    .word 100484142, 804069439
    .word -129001811, -1032266502
    .word -55721255, -445878895
    .word -126821849, -1014822548
    .word 116401819, 931441951
    .word -88202115, -705789229
    .word 50725340, 405901816
    .word 68315815, 546659980
    .word -78777967, -630377634
    .word 76573097, 612734367
    .word 133503098, 1068285592
    .word 62045777, 496487427
    .word -10571783, -84594917
    .word 73648196, 589329445
    .word 9720223, 77780773
    .word -11695616, -93587776
    .word 94666956, 757520587
    .word -18533839, -148306919
    .word -44942358, -359626662
    .word -59966873, -479852134
    .word -23486645, -187939043
    .word 128108241, 1025116197
    .word 22541719, 180377789
    .word 17079898, 136672551
    .word -25065602, -200573783
    .word -36955649, -295717388
    .word 106542036, 852544426
    .word 105996489, 848178984
    .word -101839787, -814917247
    .word 69075086, 552735631
    .word -71295013, -570499384
    .word -40758458, -326147289
    .word 108965460, 871936552
    .word 57538295, 460418765
    .word 108083129, 864876180
    .word -82771912, -662336997
    .word 11101448, 88833271
    .word 82776351, 662372518
    .word -98878775, -791223367
    .word -103143177, -825346914
    .word -32225581, -257867603
    .word -33727019, -269882040
    .word -118841873, -950967150
    .word 76642651, 613290935
    .word -85922744, -687549808
    .word 25800822, 206456980
    .word -15927889, -127454228
    .word 52673254, 421488933
    .word 85021501, 680338104
    .word -47877183, -383110996
    .word -26687688, -213553640
    .word -57801361, -462523807
    .word -78607636, -629014654
    .word 96332896, 770851361
    .word 124400208, 995444689
    .word -115957373, -927885515
    .word -81777479, -654379590
    .word 89995519, 720139965
    .word -77337691, -618852613
    .word 131798756, 1054647526
    .word 39141691, 313209994
    .word -112745081, -902180904
    .word -56700993, -453718713
    .word -86517113, -692305921
    .word 74998629, 600135547
    .word -119480423, -956076798
    .word 15417588, 123370823
    .word -70982951, -568002278
    .word 80159028, 641428820
    .word 93509205, 748256317
    .word -72738487, -582049996
    .word -97617150, -781127902
    .word 63350037, 506924055
    .word -19095174, -152798696
    .word -3883583, -31076251
    .word 92760331, 742263862
    .word 40475021, 323879239
    .word -42982065, -343940489
    .word -99962405, -799894524
    .word -78462606, -627854130
    .word 59283803, 474386239
    .word -72052889, -576563873
    .word 108810259, 870694641
    .word 102065274, 816721584
    .word 29871855, 239033197
    .word -105446074, -843774589
    .word -69161747, -553429088
    .word -25574347, -204644737
    .word -91898237, -735365426
    .word -46529833, -372329563
    .word -104174682, -833600969
    .word 112472991, 900003652
    .word -27692847, -221596876
    .word 33383981, 267137066
    .word -42733001, -341947490
    .word -78852289, -630972356
    .word -130557622, -1044716030
    .word 3179002, 25438226
    .word 66148505, 529317266
    .word -29274521, -234253358
    .word 101483624, 812067248
    .word 75074761, 600744752
    .word 28824907, 230655568
    .word -88552238, -708590897
    .word -37011073, -296160888
    .word 124730815, 998090191
    .word 113201512, 905833243
    .word 67307067, 538588025
    .word 97765534, 782315264
    .word -131414476, -1051572536
    .word 47994339, 384048472
    .word -70582130, -564794927
    .word 34339674, 274784477
    .word 92744225, 742134983
    .word 118518376, 948378542
    .word -111341228, -890947337
    .word 91452641, 731799787
    .word -48587502, -388794935
    .word 84143174, 673309772
    .word 47317233, 378630302
    .word 10130658, 81065055
    .word 108349160, 867004948
    .word -67012048, -536227297
    .word -100099056, -800987999
    .word -86730411, -694012722
    .word -133782759, -1070523426
    .word 122008382, 976305408
    .word 121675103, 973638525
    .word 18203709, 145665234
    .word 72061017, 576628912
    .word -13860432, -110910533
    .word -99093252, -792939602
    .word -18729522, -149872765
    .word 18186460, 145527209
    .word -18399308, -147230408
    .word 76707105, 613806693
    .word -22463657, -179753140
    .word -35289455, -282384580
    .word -41086336, -328770953
    .word 118939950, 951751958
    .word -98142515, -785331848
    .word -105312654, -842706968
    .word -19493867, -155989019
    .word -114407843, -915486248
    .word -90597117, -724953924
    .word -99790517, -798519084
    .word 33479018, 267897548
    .word -109254766, -874251565
    .word -7055647, -56458960
    .word 71274504, 570335272
    .word 13250338, 106028589
    .word -75324254, -602741183
    .word -27244461, -218008912
    .word -94135184, -753265372
    .word -2795054, -22365892
    .word -74680748, -597591878
    .word -12328961, -98655774
    .word 125976015, 1008054223
    .word 58071669, 464686799
    .word 71460019, 571819754
    .word 75673633, 605536898
    .word 84893967, 679317582
    .word -39153512, -313304585
    .word 124918999, 999596030
    .word -68136911, -545228398
    .word 84873119, 679150758
    .word 9446767, 75592591
    .word -6323336, -50599041
    .word -59208162, -473780963
    .word 39264098, 314189489
    .word -96142103, -769324645
    .word 41084242, 328754197
    .word 123185272, 985722827
    .word 46265048, 370210766
    .word 106338196, 850913307
    .word 95727610, 766007891
    .word -106640438, -853331834
    .word -83571649, -668736455
    .word -63703579, -509753082
    .word -91114882, -729097055
    .word -21713495, -173750379
    .word -87759933, -702250909
    .word -37667151, -301410793
    .word -4690923, -37536548
    .word -78488715, -628063053
    .word 47713731, 381803060
    .word -34119889, -273025768
    .word 33165861, 265391680
    .word -119707826, -957896466
    .word 7802111, 62432130
    .word -123954975, -991881955
    .word -120670867, -965602675
    .word -117496916, -940204867
    .word 102579498, 820836380
    .word 47751177, 382102701
    .word -119224607, -954029770
    .word 6576175, 52622247
    .word 69574326, 556730526
    .word -96648403, -773376034
    .word -128164980, -1025570220
    .word -54284329, -434380680
    .word -62061822, -496615818
    .word -104784816, -838483233
    .word -115504656, -924262895
    .word 14542514, 116368522
    .word 133035932, 1064547351
    .word -132703565, -1061887766
    .word 34809444, 278543555
    .word -9757140, -78076181
    .word 73825164, 590745535
    .word -53818192, -430650674
    .word -111284191, -890490930
    .word 133081916, 1064915313
    .word 90670588, 725541836
    .word -87844233, -702925474
    .word -66112528, -529029380
    .word -83853696, -670993382
    .word 51997749, 416083573
    .word 21625356, 173045095
    .word -122985686, -984125749
    .word -2419351, -19359534
    .word 47600907, 380900248
    .word -120936039, -967724569
    .word -49823188, -398682837
    .word 37051834, 296487055
    .word 102773617, 822389712
    .word 64217206, 513863101
    .word -39593842, -316828085
    .word -71064168, -568652173
.Lwntt_i0_256:
    .word 1, 8
    .word -109553202, -876639636
    .word -11699091, -93615583
    .word 130295133, 1042615605
    .word 70516281, 564268007
    .word 92577793, 740803201
    .word -5258704, -42079905
    .word 30748955, 246051710
    .word 130838261, 1046961690
    .word 27685019, 221534237
    .word -85069259, -680720261
    .word -71471012, -571907720
    .word 57620092, 461073301
    .word -66003795, -528159303
    .word -129001811, -1032266502
    .word -126821849, -1014822548
    .word -88202115, -705789229
    .word 68315815, 546659980
    .word 76573097, 612734367
    .word 62045777, 496487427
    .word 73648196, 589329445
    .word -11695616, -93587776
    .word -18533839, -148306919
    .word -59966873, -479852134
    .word 128108241, 1025116197
    .word 17079898, 136672551
    .word -36955649, -295717388
    .word 105996489, 848178984
    .word 69075086, 552735631
    .word -40758458, -326147289
    .word 57538295, 460418765
    .word -82771912, -662336997
    .word 82776351, 662372518
    .word -103143177, -825346914
    .word -33727019, -269882040
    .word 76642651, 613290935
    .word 25800822, 206456980
    .word 52673254, 421488933
    .word -47877183, -383110996
    .word -57801361, -462523807
    .word 96332896, 770851361
    .word -115957373, -927885515
    .word 89995519, 720139965
    .word 131798756, 1054647526
    .word -112745081, -902180904
    .word -86517113, -692305921
    .word -119480423, -956076798
    .word -70982951, -568002278
    .word 93509205, 748256317
    .word -97617150, -781127902
    .word -19095174, -152798696
    .word 92760331, 742263862
    .word -42982065, -343940489
    .word -78462606, -627854130
    .word -72052889, -576563873
    .word 102065274, 816721584
    .word -105446074, -843774589
    .word -25574347, -204644737
    .word -46529833, -372329563
    .word 112472991, 900003652
    .word 33383981, 267137066
    .word -78852289, -630972356
    .word 3179002, 25438226
    .word -29274521, -234253358
    .word 75074761, 600744752
    .word -88552238, -708590897
    .word 124730815, 998090191
    .word 67307067, 538588025
    .word -131414476, -1051572536
    .word -70582130, -564794927
    .word 92744225, 742134983
    .word -111341228, -890947337
    .word -48587502, -388794935
    .word 47317233, 378630302
    .word 108349160, 867004948
    .word -100099056, -800987999
    .word -133782759, -1070523426
    .word 121675103, 973638525
    .word 72061017, 576628912
    .word -99093252, -792939602
    .word 18186460, 145527209
    .word 76707105, 613806693
    .word -35289455, -282384580
    .word 118939950, 951751958
    .word -105312654, -842706968
    .word -114407843, -915486248
    .word -99790517, -798519084
    .word -109254766, -874251565
    .word 71274504, 570335272
    .word -75324254, -602741183
    .word -94135184, -753265372
    .word -74680748, -597591878
    .word 125976015, 1008054223
    .word 71460019, 571819754
    .word 84893967, 679317582
    .word 124918999, 999596030
    .word 84873119, 679150758
    .word -6323336, -50599041
    .word 39264098, 314189489
    .word 41084242, 328754197
    .word 46265048, 370210766
    .word 95727610, 766007891
    .word -83571649, -668736455
    .word -91114882, -729097055
    .word -87759933, -702250909
    .word -4690923, -37536548
    .word 47713731, 381803060
    .word 33165861, 265391680
    .word 7802111, 62432130
    .word -120670867, -965602675
    .word 102579498, 820836380
    .word -119224607, -954029770
    .word 69574326, 556730526
    .word -128164980, -1025570220
    .word -62061822, -496615818
    .word -115504656, -924262895
    .word 133035932, 1064547351
    .word 34809444, 278543555
    .word 73825164, 590745535
    .word -111284191, -890490930
    .word 90670588, 725541836
    .word -66112528, -529029380
    .word 51997749, 416083573
    .word -122985686, -984125749
    .word 47600907, 380900248
    .word -49823188, -398682837
    .word 102773617, 822389712
    .word -39593842, -316828085
.Lwntt_i0_128:
    .word 1, 8
    .word -11699091, -93615583
    .word 70516281, 564268007
    .word -5258704, -42079905
    .word 130838261, 1046961690
    .word -85069259, -680720261
    .word 57620092, 461073301
    .word -129001811, -1032266502
    .word -88202115, -705789229
    .word 76573097, 612734367
    .word 73648196, 589329445
    .word -18533839, -148306919
    .word 128108241, 1025116197
    .word -36955649, -295717388
    .word 69075086, 552735631
    .word 57538295, 460418765
    .word 82776351, 662372518
    .word -33727019, -269882040
    .word 25800822, 206456980
    .word -47877183, -383110996
    .word 96332896, 770851361
    .word 89995519, 720139965
    .word -112745081, -902180904
    .word -119480423, -956076798
    .word 93509205, 748256317
    .word -19095174, -152798696
    .word -42982065, -343940489
    .word -72052889, -576563873
    .word -105446074, -843774589
    .word -46529833, -372329563
    .word 33383981, 267137066
    .word 3179002, 25438226
    .word 75074761, 600744752
    .word 124730815, 998090191
    .word -131414476, -1051572536
    .word 92744225, 742134983
    .word -48587502, -388794935
    .word 108349160, 867004948
    .word -133782759, -1070523426
    .word 72061017, 576628912
    .word 18186460, 145527209
    .word -35289455, -282384580
    .word -105312654, -842706968
    .word -99790517, -798519084
    .word 71274504, 570335272
    .word -94135184, -753265372
    .word 125976015, 1008054223
    .word 84893967, 679317582
    .word 84873119, 679150758
    .word 39264098, 314189489
    .word 46265048, 370210766
    .word -83571649, -668736455
    .word -87759933, -702250909
    .word 47713731, 381803060
    .word 7802111, 62432130
    .word 102579498, 820836380
    .word 69574326, 556730526
    .word -62061822, -496615818
    .word 133035932, 1064547351
    .word 73825164, 590745535
    .word 90670588, 725541836
    .word 51997749, 416083573
    .word 47600907, 380900248
    .word 102773617, 822389712
.Lwntt_i0_64:
    .word 1, 8
    .word 70516281, 564268007
    .word 130838261, 1046961690
    .word 57620092, 461073301
    .word -88202115, -705789229
    .word 73648196, 589329445
    .word 128108241, 1025116197
    .word 69075086, 552735631
    .word 82776351, 662372518
    .word 25800822, 206456980
    .word 96332896, 770851361
    .word -112745081, -902180904
    .word 93509205, 748256317
    .word -42982065, -343940489
    .word -105446074, -843774589
    .word 33383981, 267137066
    .word 75074761, 600744752
    .word -131414476, -1051572536
    .word -48587502, -388794935
    .word -133782759, -1070523426
    .word 18186460, 145527209
    .word -105312654, -842706968
    .word 71274504, 570335272
    .word 125976015, 1008054223
    .word 84873119, 679150758
    .word 46265048, 370210766
    .word -87759933, -702250909
    .word 7802111, 62432130
    .word 69574326, 556730526
    .word 133035932, 1064547351
    .word 90670588, 725541836
    .word 47600907, 380900248
.Lwntt_i0_32:
    .word 1, 8
    .word 130838261, 1046961690
    .word -88202115, -705789229
    .word 128108241, 1025116197
    .word 82776351, 662372518
    .word 96332896, 770851361
    .word 93509205, 748256317
    .word -105446074, -843774589
    .word 75074761, 600744752
    .word -48587502, -388794935
    .word 18186460, 145527209
    .word 71274504, 570335272
    .word 84873119, 679150758
    .word -87759933, -702250909
    .word 69574326, 556730526
    .word 90670588, 725541836
.Lwntt_i0_16:
    .word 1, 8
    .word -88202115, -705789229
    .word 82776351, 662372518
    .word 93509205, 748256317
    .word 75074761, 600744752
    .word 18186460, 145527209
    .word 84873119, 679150758
    .word 69574326, 556730526
.Lwntt_i0_8:
    .word 1, 8
    .word 82776351, 662372518
    .word 75074761, 600744752
    .word 84873119, 679150758
.Lwntt_bottom0:
    .word -75074761, -600744752
    .word 75074761, 600744752
.Lwntt_quartic_twists0:
    .word 1, 8
    .word -1, -8
    .word -75074761, -600744752
    .word 75074761, 600744752
    .word -84873119, -679150758
    .word 84873119, 679150758
    .word -82776351, -662372518
    .word 82776351, 662372518
    .word -69574326, -556730526
    .word 69574326, 556730526
    .word -93509205, -748256317
    .word 93509205, 748256317
    .word -18186460, -145527209
    .word 18186460, 145527209
    .word 88202115, 705789229
    .word -88202115, -705789229
    .word -90670588, -725541836
    .word 90670588, 725541836
    .word 105446074, 843774589
    .word -105446074, -843774589
    .word -71274504, -570335272
    .word 71274504, 570335272
    .word -128108241, -1025116197
    .word 128108241, 1025116197
    .word 87759933, 702250909
    .word -87759933, -702250909
    .word -96332896, -770851361
    .word 96332896, 770851361
    .word 48587502, 388794935
    .word -48587502, -388794935
    .word -130838261, -1046961690
    .word 130838261, 1046961690
    .word -47600907, -380900248
    .word 47600907, 380900248
    .word -33383981, -267137066
    .word 33383981, 267137066
    .word -125976015, -1008054223
    .word 125976015, 1008054223
    .word -69075086, -552735631
    .word 69075086, 552735631
    .word -7802111, -62432130
    .word 7802111, 62432130
    .word 112745081, 902180904
    .word -112745081, -902180904
    .word 133782759, 1070523426
    .word -133782759, -1070523426
    .word -57620092, -461073301
    .word 57620092, 461073301
    .word -133035932, -1064547351
    .word 133035932, 1064547351
    .word 42982065, 343940489
    .word -42982065, -343940489
    .word 105312654, 842706968
    .word -105312654, -842706968
    .word -73648196, -589329445
    .word 73648196, 589329445
    .word -46265048, -370210766
    .word 46265048, 370210766
    .word -25800822, -206456980
    .word 25800822, 206456980
    .word 131414476, 1051572536
    .word -131414476, -1051572536
    .word -70516281, -564268007
    .word 70516281, 564268007
    .word -102773617, -822389712
    .word 102773617, 822389712
    .word -3179002, -25438226
    .word 3179002, 25438226
    .word -84893967, -679317582
    .word 84893967, 679317582
    .word -57538295, -460418765
    .word 57538295, 460418765
    .word -102579498, -820836380
    .word 102579498, 820836380
    .word 119480423, 956076798
    .word -119480423, -956076798
    .word -72061017, -576628912
    .word 72061017, 576628912
    .word 129001811, 1032266502
    .word -129001811, -1032266502
    .word -73825164, -590745535
    .word 73825164, 590745535
    .word 72052889, 576563873
    .word -72052889, -576563873
    .word 99790517, 798519084
    .word -99790517, -798519084
    .word 18533839, 148306919
    .word -18533839, -148306919
    .word 83571649, 668736455
    .word -83571649, -668736455
    .word 47877183, 383110996
    .word -47877183, -383110996
    .word -92744225, -742134983
    .word 92744225, 742134983
    .word 5258704, 42079905
    .word -5258704, -42079905
    .word -51997749, -416083573
    .word 51997749, 416083573
    .word 46529833, 372329563
    .word -46529833, -372329563
    .word 94135184, 753265372
    .word -94135184, -753265372
    .word 36955649, 295717388
    .word -36955649, -295717388
    .word -47713731, -381803060
    .word 47713731, 381803060
    .word -89995519, -720139965
    .word 89995519, 720139965
    .word -108349160, -867004948
    .word 108349160, 867004948
    .word 85069259, 680720261
    .word -85069259, -680720261
    .word 62061822, 496615818
    .word -62061822, -496615818
    .word 19095174, 152798696
    .word -19095174, -152798696
    .word 35289455, 282384580
    .word -35289455, -282384580
    .word -76573097, -612734367
    .word 76573097, 612734367
    .word -39264098, -314189489
    .word 39264098, 314189489
    .word 33727019, 269882040
    .word -33727019, -269882040
    .word -124730815, -998090191
    .word 124730815, 998090191
    .word 11699091, 93615583
    .word -11699091, -93615583
    .word 39593842, 316828085
    .word -39593842, -316828085
    .word 29274521, 234253358
    .word -29274521, -234253358
    .word -124918999, -999596030
    .word 124918999, 999596030
    .word 82771912, 662336997
    .word -82771912, -662336997
    .word 119224607, 954029770
    .word -119224607, -954029770
    .word 70982951, 568002278
    .word -70982951, -568002278
    .word 99093252, 792939602
    .word -99093252, -792939602
    .word 126821849, 1014822548
    .word -126821849, -1014822548
    .word 111284191, 890490930
    .word -111284191, -890490930
    .word -102065274, -816721584
    .word 102065274, 816721584
    .word 109254766, 874251565
    .word -109254766, -874251565
    .word 59966873, 479852134
    .word -59966873, -479852134
    .word 91114882, 729097055
    .word -91114882, -729097055
    .word 57801361, 462523807
    .word -57801361, -462523807
    .word 111341228, 890947337
    .word -111341228, -890947337
    .word -30748955, -246051710
    .word 30748955, 246051710
    .word 122985686, 984125749
    .word -122985686, -984125749
    .word -112472991, -900003652
    .word 112472991, 900003652
    .word 74680748, 597591878
    .word -74680748, -597591878
    .word -105996489, -848178984
    .word 105996489, 848178984
    .word -33165861, -265391680
    .word 33165861, 265391680
    .word -131798756, -1054647526
    .word 131798756, 1054647526
    .word 100099056, 800987999
    .word -100099056, -800987999
    .word 71471012, 571907720
    .word -71471012, -571907720
    .word 115504656, 924262895
    .word -115504656, -924262895
    .word -92760331, -742263862
    .word 92760331, 742263862
    .word -118939950, -951751958
    .word 118939950, 951751958
    .word -62045777, -496487427
    .word 62045777, 496487427
    .word -41084242, -328754197
    .word 41084242, 328754197
    .word -76642651, -613290935
    .word 76642651, 613290935
    .word -67307067, -538588025
    .word 67307067, 538588025
    .word -130295133, -1042615605
    .word 130295133, 1042615605
    .word 49823188, 398682837
    .word -49823188, -398682837
    .word 78852289, 630972356
    .word -78852289, -630972356
    .word -71460019, -571819754
    .word 71460019, 571819754
    .word 40758458, 326147289
    .word -40758458, -326147289
    .word 120670867, 965602675
    .word -120670867, -965602675
    .word 86517113, 692305921
    .word -86517113, -692305921
    .word -121675103, -973638525
    .word 121675103, 973638525
    .word 66003795, 528159303
    .word -66003795, -528159303
    .word -34809444, -278543555
    .word 34809444, 278543555
    .word 78462606, 627854130
    .word -78462606, -627854130
    .word 114407843, 915486248
    .word -114407843, -915486248
    .word 11695616, 93587776
    .word -11695616, -93587776
    .word -95727610, -766007891
    .word 95727610, 766007891
    .word -52673254, -421488933
    .word 52673254, 421488933
    .word 70582130, 564794927
    .word -70582130, -564794927
    .word -92577793, -740803201
    .word 92577793, 740803201
    .word 66112528, 529029380
    .word -66112528, -529029380
    .word 25574347, 204644737
    .word -25574347, -204644737
    .word 75324254, 602741183
    .word -75324254, -602741183
    .word -17079898, -136672551
    .word 17079898, 136672551
    .word 4690923, 37536548
    .word -4690923, -37536548
    .word 115957373, 927885515
    .word -115957373, -927885515
    .word -47317233, -378630302
    .word 47317233, 378630302
    .word -27685019, -221534237
    .word 27685019, 221534237
    .word 128164980, 1025570220
    .word -128164980, -1025570220
    .word 97617150, 781127902
    .word -97617150, -781127902
    .word -76707105, -613806693
    .word 76707105, 613806693
    .word -68315815, -546659980
    .word 68315815, 546659980
    .word 6323336, 50599041
    .word -6323336, -50599041
    .word 103143177, 825346914
    .word -103143177, -825346914
    .word 88552238, 708590897
    .word -88552238, -708590897
    .word 109553202, 876639636
    .word -109553202, -876639636
    .word 71064168, 568652173
    .word -71064168, -568652173
    .word -101483624, -812067248
    .word 101483624, 812067248
    .word 68136911, 545228398
    .word -68136911, -545228398
    .word -11101448, -88833271
    .word 11101448, 88833271
    .word -6576175, -52622247
    .word 6576175, 52622247
    .word -80159028, -641428820
    .word 80159028, 641428820
    .word 18729522, 149872765
    .word -18729522, -149872765
    .word -116401819, -931441951
    .word 116401819, 931441951
    .word -133081916, -1064915313
    .word 133081916, 1064915313
    .word -29871855, -239033197
    .word 29871855, 239033197
    .word 7055647, 56458960
    .word -7055647, -56458960
    .word 23486645, 187939043
    .word -23486645, -187939043
    .word 21713495, 173750379
    .word -21713495, -173750379
    .word 78607636, 629014654
    .word -78607636, -629014654
    .word -91452641, -731799787
    .word 91452641, 731799787
    .word -81956368, -655811052
    .word 81956368, 655811052
    .word 2419351, 19359534
    .word -2419351, -19359534
    .word 27692847, 221596876
    .word -27692847, -221596876
    .word 12328961, 98655774
    .word -12328961, -98655774
    .word 101839787, 814917247
    .word -101839787, -814917247
    .word 119707826, 957896466
    .word -119707826, -957896466
    .word -39141691, -313209994
    .word 39141691, 313209994
    .word 86730411, 694012722
    .word -86730411, -694012722
    .word -52226496, -417913996
    .word 52226496, 417913996
    .word -14542514, -116368522
    .word 14542514, 116368522
    .word -40475021, -323879239
    .word 40475021, 323879239
    .word 98142515, 785331848
    .word -98142515, -785331848
    .word 10571783, 84594917
    .word -10571783, -84594917
    .word -123185272, -985722827
    .word 123185272, 985722827
    .word 85922744, 687549808
    .word -85922744, -687549808
    .word -97765534, -782315264
    .word 97765534, 782315264
    .word -13919506, -111383241
    .word 13919506, 111383241
    .word -37051834, -296487055
    .word 37051834, 296487055
    .word 130557622, 1044716030
    .word -130557622, -1044716030
    .word -75673633, -605536898
    .word 75673633, 605536898
    .word -108965460, -871936552
    .word 108965460, 871936552
    .word 117496916, 940204867
    .word -117496916, -940204867
    .word -74998629, -600135547
    .word 74998629, 600135547
    .word -18203709, -145665234
    .word 18203709, 145665234
    .word -100484142, -804069439
    .word 100484142, 804069439
    .word 9757140, 78076181
    .word -9757140, -78076181
    .word -59283803, -474386239
    .word 59283803, 474386239
    .word 90597117, 724953924
    .word -90597117, -724953924
    .word -94666956, -757520587
    .word 94666956, 757520587
    .word 106640438, 853331834
    .word -106640438, -853331834
    .word -85021501, -680338104
    .word 85021501, 680338104
    .word -34339674, -274784477
    .word 34339674, 274784477
    .word 41155851, 329327209
    .word -41155851, -329327209
    .word 83853696, 670993382
    .word -83853696, -670993382
    .word 91898237, 735365426
    .word -91898237, -735365426
    .word 27244461, 218008912
    .word -27244461, -218008912
    .word 25065602, 200573783
    .word -25065602, -200573783
    .word 78488715, 628063053
    .word -78488715, -628063053
    .word 81777479, 654379590
    .word -81777479, -654379590
    .word -10130658, -81065055
    .word 10130658, 81065055
    .word 129187632, 1033753433
    .word -129187632, -1033753433
    .word 54284329, 434380680
    .word -54284329, -434380680
    .word -63350037, -506924055
    .word 63350037, 506924055
    .word 22463657, 179753140
    .word -22463657, -179753140
    .word 78777967, 630377634
    .word -78777967, -630377634
    .word 59208162, 473780963
    .word -59208162, -473780963
    .word 32225581, 257867603
    .word -32225581, -257867603
    .word 37011073, 296160888
    .word -37011073, -296160888
    .word 37936257, 303564167
    .word -37936257, -303564167
    .word -64217206, -513863101
    .word 64217206, 513863101
    .word -66148505, -529317266
    .word 66148505, 529317266
    .word 39153512, 313304585
    .word -39153512, -313304585
    .word -108083129, -864876180
    .word 108083129, 864876180
    .word -47751177, -382102701
    .word 47751177, 382102701
    .word -15417588, -123370823
    .word 15417588, 123370823
    .word 13860432, 110910533
    .word -13860432, -110910533
    .word 55721255, 445878895
    .word -55721255, -445878895
    .word 53818192, 430650674
    .word -53818192, -430650674
    .word -108810259, -870694641
    .word 108810259, 870694641
    .word -33479018, -267897548
    .word 33479018, 267897548
    .word 44942358, 359626662
    .word -44942358, -359626662
    .word 63703579, 509753082
    .word -63703579, -509753082
    .word 26687688, 213553640
    .word -26687688, -213553640
    .word -118518376, -948378542
    .word 118518376, 948378542
    .word 40553702, 324508841
    .word -40553702, -324508841
    .word -21625356, -173045095
    .word 21625356, 173045095
    .word 104174682, 833600969
    .word -104174682, -833600969
    .word 2795054, 22365892
    .word -2795054, -22365892
    .word -106542036, -852544426
    .word 106542036, 852544426
    .word 34119889, 273025768
    .word -34119889, -273025768
    .word 77337691, 618852613
    .word -77337691, -618852613
    .word 67012048, 536227297
    .word -67012048, -536227297
    .word 41630462, 333125024
    .word -41630462, -333125024
    .word 104784816, 838483233
    .word -104784816, -838483233
    .word 3883583, 31076251
    .word -3883583, -31076251
    .word 41086336, 328770953
    .word -41086336, -328770953
    .word -133503098, -1068285592
    .word 133503098, 1068285592
    .word 96142103, 769324645
    .word -96142103, -769324645
    .word 118841873, 950967150
    .word -118841873, -950967150
    .word -113201512, -905833243
    .word 113201512, 905833243
    .word -104557084, -836660932
    .word 104557084, 836660932
    .word 120936039, 967724569
    .word -120936039, -967724569
    .word 42733001, 341947490
    .word -42733001, -341947490
    .word -58071669, -464686799
    .word 58071669, 464686799
    .word 71295013, 570499384
    .word -71295013, -570499384
    .word 123954975, 991881955
    .word -123954975, -991881955
    .word 56700993, 453718713
    .word -56700993, -453718713
    .word -122008382, -976305408
    .word 122008382, 976305408
    .word -25569479, -204605784
    .word 25569479, 204605784
    .word 132703565, 1061887766
    .word -132703565, -1061887766
    .word 99962405, 799894524
    .word -99962405, -799894524
    .word 19493867, 155989019
    .word -19493867, -155989019
    .word -9720223, -77780773
    .word 9720223, 77780773
    .word -106338196, -850913307
    .word 106338196, 850913307
    .word 15927889, 127454228
    .word -15927889, -127454228
    .word -47994339, -384048472
    .word 47994339, 384048472
    .word -13519489, -108182323
    .word 13519489, 108182323
    .word 87844233, 702925474
    .word -87844233, -702925474
    .word 69161747, 553429088
    .word -69161747, -553429088
    .word -13250338, -106028589
    .word 13250338, 106028589
    .word -22541719, -180377789
    .word 22541719, 180377789
    .word 37667151, 301410793
    .word -37667151, -301410793
    .word -124400208, -995444689
    .word 124400208, 995444689
    .word -84143174, -673309772
    .word 84143174, 673309772
    .word 71933862, 575611424
    .word -71933862, -575611424
    .word 96648403, 773376034
    .word -96648403, -773376034
    .word 72738487, 582049996
    .word -72738487, -582049996
    .word 18399308, 147230408
    .word -18399308, -147230408
    .word -50725340, -405901816
    .word 50725340, 405901816
    .word -9446767, -75592591
    .word 9446767, 75592591
    .word 98878775, 791223367
    .word -98878775, -791223367
    .word -28824907, -230655568
    .word 28824907, 230655568
    .word -128814716, -1030769377
    .word 128814716, 1030769377
    .word 28242170, 225992533
    .word -28242170, -225992533
    .word 110403916, 883447010
    .word -110403916, -883447010
    .word -89982925, -720039188
    .word 89982925, 720039188
    .word 23405380, 187288764
    .word -23405380, -187288764
    .word 12196542, 97596163
    .word -12196542, -97596163
    .word -68736878, -550029306
    .word 68736878, 550029306
    .word 45686070, 365577811
    .word -45686070, -365577811
    .word 126520315, 1012409687
    .word -126520315, -1012409687
    .word 98861208, 791082797
    .word -98861208, -791082797
    .word 77981460, 624004022
    .word -77981460, -624004022
    .word 42355602, 338927561
    .word -42355602, -338927561
    .word 132750946, 1062266907
    .word -132750946, -1062266907
    .word 4839268, 38723598
    .word -4839268, -38723598
    .word -34481514, -275919474
    .word 34481514, 275919474
    .word 24688427, 197555647
    .word -24688427, -197555647
    .word 48631162, 389144300
    .word -48631162, -389144300
    .word 51974898, 415900721
    .word -51974898, -415900721
    .word 66298746, 530519487
    .word -66298746, -530519487
    .word 100457939, 803859764
    .word -100457939, -803859764
    .word 14237844, 113930567
    .word -14237844, -113930567
    .word 67225153, 537932553
    .word -67225153, -537932553
    .word 107527972, 860433840
    .word -107527972, -860433840
    .word -17861009, -142922965
    .word 17861009, 142922965
    .word -133492414, -1068200099
    .word 133492414, 1068200099
    .word 35754446, 286105417
    .word -35754446, -286105417
    .word 126188511, 1009754606
    .word -126188511, -1009754606
    .word -78649100, -629346447
    .word 78649100, 629346447
    .word 98889920, 791312549
    .word -98889920, -791312549
    .word -102915173, -823522436
    .word 102915173, 823522436
    .word 99187435, 793693250
    .word -99187435, -793693250
    .word 98085790, 784877938
    .word -98085790, -784877938
    .word 132483080, 1060123455
    .word -132483080, -1060123455
    .word 87088032, 696874389
    .word -87088032, -696874389
    .word -99693395, -797741918
    .word 99693395, 797741918
    .word -79136411, -633245887
    .word 79136411, 633245887
    .word 131377029, 1051272887
    .word -131377029, -1051272887
    .word -100229847, -802034582
    .word 100229847, 802034582
    .word -87074609, -696766979
    .word 87074609, 696766979
    .word -81506359, -652210101
    .word 81506359, 652210101
    .word 57574719, 460710228
    .word -57574719, -460710228
    .word -8411857, -67311289
    .word 8411857, 67311289
    .word -14568946, -116580029
    .word 14568946, 116580029
    .word 64884498, 519202741
    .word -64884498, -519202741
    .word -108115637, -865136308
    .word 108115637, 865136308
    .word -34256894, -274122075
    .word 34256894, 274122075
    .word -5299132, -42403408
    .word 5299132, 42403408
    .word 42719459, 341839128
    .word -42719459, -341839128
    .word -43783325, -350352134
    .word 43783325, 350352134
    .word 65413984, 523439663
    .word -65413984, -523439663
    .word 78049958, 624552140
    .word -78049958, -624552140
    .word -62844488, -502878675
    .word 62844488, 502878675
    .word -76925614, -615555192
    .word 76925614, 615555192
    .word 13458851, 107697101
    .word -13458851, -107697101
    .word -23606744, -188900069
    .word 23606744, 188900069
    .word -100123291, -801181926
    .word 100123291, 801181926
    .word 85667364, 685506269
    .word -85667364, -685506269
    .word 75073484, 600734533
    .word -75073484, -600734533
    .word 62408001, 499385927
    .word -62408001, -499385927
    .word 44301230, 354496386
    .word -44301230, -354496386
    .word -117221766, -938003129
    .word 117221766, 938003129
    .word 109479656, 876051124
    .word -109479656, -876051124
    .word -82934386, -663637106
    .word 82934386, 663637106
    .word 56094099, 448862376
    .word -56094099, -448862376
    .word 63079505, 504759270
    .word -63079505, -504759270
    .word -128003797, -1024280441
    .word 128003797, 1024280441
    .word -73081523, -584794954
    .word 73081523, 584794954
    .word 129490303, 1036175393
    .word -129490303, -1036175393
    .word -61644903, -493279652
    .word 61644903, 493279652
    .word -99392088, -795330874
    .word 99392088, 795330874
    .word -5829490, -46647308
    .word 5829490, 46647308
    .word -32087335, -256761365
    .word 32087335, 256761365
    .word -56246211, -450079569
    .word 56246211, 450079569
    .word 58711370, 469805657
    .word -58711370, -469805657
    .word 131491239, 1052186790
    .word -131491239, -1052186790
    .word -79852752, -638978014
    .word 79852752, 638978014
    .word 75537498, 604447552
    .word -75537498, -604447552
    .word 92160417, 737463378
    .word -92160417, -737463378
    .word -129576773, -1036867322
    .word 129576773, 1036867322
    .word -117274103, -938421927
    .word 117274103, 938421927
    .word -60548134, -484503357
    .word 60548134, 484503357
    .word 118377542, 947251595
    .word -118377542, -947251595
    .word 68559335, 548608616
    .word -68559335, -548608616
    .word 66242139, 530066521
    .word -66242139, -530066521
    .word 67321994, 538707470
    .word -67321994, -538707470
    .word 85252512, 682186643
    .word -85252512, -682186643
    .word -119568150, -956778785
    .word 119568150, 956778785
    .word -95560742, -764672621
    .word 95560742, 764672621
    .word -119979522, -960070565
    .word 119979522, 960070565
    .word -9842125, -78756227
    .word 9842125, 78756227
    .word 61345534, 490884115
    .word -61345534, -490884115
    .word -126945619, -1015812949
    .word 126945619, 1015812949
    .word 62117518, 497061495
    .word -62117518, -497061495
    .word -58644800, -469272967
    .word 58644800, 469272967
    .word -5292226, -42348147
    .word 5292226, 42348147
    .word 68267735, 546275246
    .word -68267735, -546275246
    .word -57635675, -461197995
    .word 57635675, 461197995
    .word -77389872, -619270163
    .word 77389872, 619270163
    .word 114486793, 916118002
    .word -114486793, -916118002
    .word 82155735, 657406377
    .word -82155735, -657406377
    .word 5905084, 47252208
    .word -5905084, -47252208
    .word 56155754, 449355736
    .word -56155754, -449355736
    .word -95282463, -762445845
    .word 95282463, 762445845
    .word 10003248, 80045526
    .word -10003248, -80045526
    .word -94612904, -757088065
    .word 94612904, 757088065
    .word 69773246, 558322275
    .word -69773246, -558322275
    .word -65324949, -522727209
    .word 65324949, 522727209
    .word -59284831, -474394465
    .word 59284831, 474394465
    .word -123440080, -987761789
    .word 123440080, 987761789
    .word -71598752, -572929889
    .word 71598752, 572929889
    .word -49057739, -392557750
    .word 49057739, 392557750
    .word 50986641, 407992734
    .word -50986641, -407992734
    .word -55609416, -444983965
    .word 55609416, 444983965
    .word 72621624, 581114864
    .word -72621624, -581114864
    .word 84058929, 672635647
    .word -84058929, -672635647
    .word 61040039, 488439558
    .word -61040039, -488439558
    .word 80505160, 644198553
    .word -80505160, -644198553
    .word -40158424, -321345844
    .word 40158424, 321345844
    .word 20857483, 166900611
    .word -20857483, -166900611
    .word -25944135, -207603764
    .word 25944135, 207603764
    .word 16985430, 135916622
    .word -16985430, -135916622
    .word 131304314, 1050691024
    .word -131304314, -1050691024
    .word -40550456, -324482866
    .word 40550456, 324482866
    .word 27056737, 216506753
    .word -27056737, -216506753
    .word -86901749, -695383761
    .word 86901749, 695383761
    .word 113309038, 906693661
    .word -113309038, -906693661
    .word -85340443, -682890263
    .word 85340443, 682890263
    .word 1698059, 13587789
    .word -1698059, -13587789
    .word -25345558, -202813978
    .word 25345558, 202813978
    .word -19223387, -153824650
    .word 19223387, 153824650
    .word -1562592, -12503789
    .word 1562592, 12503789
    .word 50222736, 401880002
    .word -50222736, -401880002
    .word 82684352, 661636346
    .word -82684352, -661636346
    .word -48471700, -387868293
    .word 48471700, 387868293
    .word -101414187, -811511616
    .word 101414187, 811511616
    .word 131023241, 1048441891
    .word -131023241, -1048441891
    .word 57599709, 460910197
    .word -57599709, -460910197
    .word -10143115, -81164735
    .word 10143115, 81164735
    .word 66310724, 530615335
    .word -66310724, -530615335
    .word -31267878, -250204108
    .word 31267878, 250204108
    .word -10720790, -85787264
    .word 10720790, 85787264
    .word -55567611, -444649443
    .word 55567611, 444649443
    .word 34855849, 278914885
    .word -34855849, -278914885
    .word 69584498, 556811922
    .word -69584498, -556811922
    .word -54534442, -436382073
    .word 54534442, 436382073
    .word -64764693, -518244066
    .word 64764693, 518244066
    .word -74093574, -592893339
    .word 74093574, 592893339
    .word 58483920, 467985613
    .word -58483920, -467985613
    .word 44547301, 356465434
    .word -44547301, -356465434
    .word -93469550, -747939000
    .word 93469550, 747939000
    .word 7460524, 59698767
    .word -7460524, -59698767
    .word 71847431, 574919807
    .word -71847431, -574919807
    .word -45508694, -364158457
    .word 45508694, 364158457
    .word 101003336, 808224005
    .word -101003336, -808224005
    .word -67970382, -543895841
    .word 67970382, 543895841
    .word 39269267, 314230851
    .word -39269267, -314230851
    .word -32260862, -258149920
    .word 32260862, 258149920
    .word -18298478, -146423571
    .word 18298478, 146423571
    .word -95434564, -763662950
    .word 95434564, 763662950
    .word -49286409, -394387557
    .word 49286409, 394387557
    .word 61720173, 493881959
    .word -61720173, -493881959
    .word 44144526, 353242448
    .word -44144526, -353242448
    .word -134100899, -1073069168
    .word 134100899, 1073069168
    .word -125267062, -1002381214
    .word 125267062, 1002381214
    .word -81527994, -652383223
    .word 81527994, 652383223
    .word 103234978, 826081501
    .word -103234978, -826081501
    .word 63483304, 507990451
    .word -63483304, -507990451
    .word -12097645, -96804794
    .word 12097645, 96804794
    .word 122332647, 978900162
    .word -122332647, -978900162
    .word 34971158, 279837583
    .word -34971158, -279837583
    .word 68493159, 548079078
    .word -68493159, -548079078
    .word -43104106, -344917055
    .word 43104106, 344917055
    .word -83231671, -666015967
    .word 83231671, 666015967
    .word 93740850, 750109930
    .word -93740850, -750109930
    .word -123335450, -986924545
    .word 123335450, 986924545
    .word -9810331, -78501813
    .word 9810331, 78501813
    .word 16471674, 131805571
    .word -16471674, -131805571
    .word 97439895, 779709516
    .word -97439895, -779709516
    .word 126063290, 1008752594
    .word -126063290, -1008752594
    .word 103731033, 830050910
    .word -103731033, -830050910
    .word 10112777, 80921972
    .word -10112777, -80921972
    .word 97318594, 778738871
    .word -97318594, -778738871
    .word -95251863, -762200985
    .word 95251863, 762200985
    .word 91029450, 728413433
    .word -91029450, -728413433
    .word 72041134, 576469810
    .word -72041134, -576469810
    .word 61574386, 492715378
    .word -61574386, -492715378
    .word 42980173, 343925349
    .word -42980173, -343925349
    .word -47879495, -383129496
    .word 47879495, 383129496
    .word 21080194, 168682734
    .word -21080194, -168682734
    .word -109902969, -879438455
    .word 109902969, 879438455
    .word 107562680, 860711571
    .word -107562680, -860711571
    .word 83725194, 669965115
    .word -83725194, -669965115
    .word -13083849, -104696352
    .word 13083849, 104696352
    .word -57455860, -459759124
    .word 57455860, 459759124
    .word -92650808, -741387464
    .word 92650808, 741387464
    .word -8950678, -71622910
    .word 8950678, 71622910
    .word -91704337, -733813847
    .word 91704337, 733813847
    .word 103019692, 824358792
    .word -103019692, -824358792
    .word 29987725, 239960383
    .word -29987725, -239960383
    .word 16128104, 129056339
    .word -16128104, -129056339
    .word -124400051, -995443432
    .word 124400051, 995443432
    .word -40718170, -325824906
    .word 40718170, 325824906
    .word 113948404, 911809838
    .word -113948404, -911809838
    .word -17231623, -137886647
    .word 17231623, 137886647
    .word -50138453, -401205573
    .word 50138453, 401205573
    .word 47375162, 379093847
    .word -47375162, -379093847
    .word -43575145, -348686287
    .word 43575145, 348686287
    .word 74454717, 595783189
    .word -74454717, -595783189
    .word 87202272, 697788532
    .word -87202272, -697788532
    .word -107197955, -857793059
    .word 107197955, 857793059
    .word 30930936, 247507914
    .word -30930936, -247507914
    .word 61664240, 493434386
    .word -61664240, -493434386
    .word 21739535, 173958750
    .word -21739535, -173958750
    .word -67620310, -541094581
    .word 67620310, 541094581
    .word 61997323, 496099700
    .word -61997323, -496099700
    .word 35918322, 287416745
    .word -35918322, -287416745
    .word 56943278, 455657467
    .word -56943278, -455657467
    .word 43194148, 345637567
    .word -43194148, -345637567
    .word -96828143, -774814305
    .word 96828143, 774814305
    .word -112003761, -896248895
    .word 112003761, 896248895
    .word 124590349, 996966188
    .word -124590349, -996966188
    .word -42585458, -340766858
    .word 42585458, 340766858
    .word 65593170, 524873501
    .word -65593170, -524873501
    .word -97007849, -776252304
    .word 97007849, 776252304
    .word 117507527, 940289775
    .word -117507527, -940289775
    .word -42156432, -337333812
    .word 42156432, 337333812
    .word -6010959, -48099415
    .word 6010959, 48099415
    .word 95861179, 767076704
    .word -95861179, -767076704
    .word 34019410, 272221739
    .word -34019410, -272221739
    .word -130696933, -1045830790
    .word 130696933, 1045830790
    .word 58786546, 470407212
    .word -58786546, -470407212
    .word 26067051, 208587332
    .word -26067051, -208587332
    .word -6574921, -52612213
    .word 6574921, 52612213
    .word -26344019, -210803617
    .word 26344019, 210803617
    .word 11500489, 92026379
    .word -11500489, -92026379
    .word 21116414, 168972564
    .word -21116414, -168972564
    .word -35924353, -287465005
    .word 35924353, 287465005
    .word 102496964, 820175947
    .word -102496964, -820175947
    .word -23892097, -191183451
    .word 23892097, 191183451
    .word -1613379, -12910184
    .word 1613379, 12910184
    .word 109642647, 877355371
    .word -109642647, -877355371
    .word 110201077, 881823902
    .word -110201077, -881823902
    .word -53222994, -425887927
    .word 53222994, 425887927
    .word -60072008, -480693419
    .word 60072008, 480693419
    .word 66505970, 532177684
    .word -66505970, -532177684
    .word 85678851, 685598188
    .word -85678851, -685598188
    .word -11100143, -88822829
    .word 11100143, 88822829
    .word 36946189, 295641689
    .word -36946189, -295641689
    .word 6292910, 50355574
    .word -6292910, -50355574
    .word -49675259, -397499116
    .word 49675259, 397499116
    .word -129101436, -1033063697
    .word 129101436, 1033063697
    .word 25853611, 206879395
    .word -25853611, -206879395
    .word 119169851, 953591615
    .word -119169851, -953591615
    .word 73698550, 589732375
    .word -73698550, -589732375
    .word 49504466, 396132439
    .word -49504466, -396132439
    .word -43078133, -344709220
    .word 43078133, 344709220
    .word -24153138, -193272289
    .word 24153138, 193272289
.Lwntt_constants1:
    .word 268361729, 268361729, 268361729, 268361729
    .word 872488961, 872488961, 872488961, 872488961
    .word 106710581, 106710581, 106710581, 106710581
    .word 853919181, 853919181, 853919181, 853919181
    .word 8, 8, 8, 8
    .word 2147483648, 2147483648, 2147483648, 2147483648
    .word 1179632, 1179632, 1179632, 1179632
    .word 9439649, 9439649, 9439649, 9439649
    .word -96135585, -96135585, -96135585, -96135585
    .word 121672807, 121672807, 121672807, 121672807
    .word 973649873, 973649873, 973649873, 973649873
    .word 6505058, 6505058, 6505058, 6505058
.Lwntt_f1_1024:
    .word 1, 8
    .word -88883151, -711260559
    .word 4134539, 33085399
    .word -59623995, -477123004
    .word 38966950, 311821243
    .word -111680447, -893689032
    .word -52795642, -422481172
    .word 52684402, 421591008
    .word 57851291, 462937476
    .word -11966145, -95755460
    .word 25037710, 200356709
    .word -129908902, -1039556735
    .word -75049144, -600558098
    .word -34173941, -273466637
    .word -95266637, -762342477
    .word 31917217, 255407885
    .word 7876743, 63031256
    .word 123648148, 989456943
    .word -68134589, -545226461
    .word 69885688, 559239102
    .word 95419867, 763568654
    .word 28963532, 231771913
    .word -74507942, -596227292
    .word 66661807, 533440968
    .word -74587161, -596861219
    .word 25955374, 207700038
    .word 61038907, 488445410
    .word -55576850, -444736949
    .word 103195544, 825791159
    .word 76634100, 613241229
    .word 103612677, 829129140
    .word 32601470, 260883413
    .word -4562919, -36513381
    .word 125015397, 1000397940
    .word -5372370, -42990768
    .word -25622486, -205036202
    .word 27021900, 216234590
    .word -33312559, -266573688
    .word 86195465, 689753164
    .word 20884556, 167122349
    .word 39511673, 316180224
    .word -58643356, -469275737
    .word 34062287, 272573159
    .word -30491758, -244001080
    .word -87560843, -700679189
    .word 249684, 1998021
    .word 9228829, 73850915
    .word -59335787, -474816707
    .word -59013034, -472233973
    .word -30541095, -244395884
    .word 109808184, 878706813
    .word -30586919, -244762577
    .word -103003154, -824251616
    .word -28321381, -226633294
    .word -83819223, -670738005
    .word 29106585, 232916652
    .word -97187925, -777717003
    .word 55618658, 445071505
    .word -125111089, -1001163686
    .word -44781064, -358346934
    .word -51494956, -412072826
    .word -126412629, -1011578867
    .word 94157614, 753467855
    .word -129995108, -1040246572
    .word -78220446, -625935484
    .word -71866863, -575092856
    .word -81349204, -650972424
    .word -69212590, -553852838
    .word 55462950, 443825499
    .word 9838560, 78730104
    .word -25791805, -206391126
    .word -92496251, -740173300
    .word 66429461, 531581689
    .word 61521619, 492308167
    .word 117346700, 939031509
    .word 88606739, 709048655
    .word 117471452, 940029799
    .word -92327991, -738826850
    .word 118237642, 946161003
    .word -122909538, -983546439
    .word -49536793, -396403218
    .word 53850811, 430924843
    .word -9552730, -76442835
    .word 91264176, 730313992
    .word 2724105, 21798827
    .word -81320166, -650740057
    .word 44958194, 359764363
    .word -111848160, -895031104
    .word 118147258, 945437733
    .word 83452831, 667806064
    .word 82178728, 657610440
    .word -131226887, -1050103512
    .word -19030134, -152282897
    .word 58711218, 469818782
    .word -124234445, -994148607
    .word -97791158, -782544193
    .word -26199714, -209655295
    .word -61566350, -492666113
    .word -64134454, -513216589
    .word -129439467, -1035800223
    .word -55413909, -443433063
    .word 71117396, 569095473
    .word -93748220, -750191804
    .word -126805089, -1014719409
    .word -92106720, -737056196
    .word 12204215, 97660543
    .word -114464630, -915968615
    .word 88786660, 710488419
    .word 115853220, 927080387
    .word -100649360, -805416091
    .word 1188293, 9508956
    .word -100468713, -803970518
    .word -122782605, -982530696
    .word -59093787, -472880175
    .word -52252226, -418132650
    .word 75371193, 603135198
    .word 108101327, 865048205
    .word 8517750, 68160721
    .word -61449564, -491731568
    .word 128232309, 1026140306
    .word -55918284, -447469171
    .word -121511616, -972359991
    .word -12860286, -102910553
    .word 110321296, 882812836
    .word -39566197, -316616536
    .word -20895531, -167210173
    .word -41814363, -334606805
    .word 35210032, 281757642
    .word 73387536, 587261582
    .word -131550195, -1052690686
    .word -95911404, -767502030
    .word 38948355, 311672442
    .word 98985216, 792099282
    .word 85267876, 682330413
    .word -109792801, -878583715
    .word 44084341, 352771618
    .word 102886818, 823320673
    .word 92796018, 742572095
    .word -7691513, -61549009
    .word 42366272, 339023290
    .word 4418993, 35361656
    .word -63884272, -511214583
    .word -104334551, -834905719
    .word 65718623, 525893423
    .word 107506771, 860290451
    .word -40792703, -326431280
    .word -82981608, -664035244
    .word -115473913, -924045097
    .word 114945544, 919816984
    .word -47548096, -380489271
    .word -50214735, -401828244
    .word 738122, 5906598
    .word 51067937, 408655735
    .word -15386430, -123125257
    .word -69051764, -552565877
    .word -110322862, -882825368
    .word -49156688, -393361543
    .word -13111047, -104917192
    .word 23108841, 184921518
    .word 129020480, 1032447406
    .word 114706887, 917907203
    .word -114248694, -914240652
    .word -20811325, -166536340
    .word 72194341, 577713400
    .word 123038553, 984578843
    .word -113509302, -908323891
    .word 128942751, 1031825403
    .word -59562139, -476628020
    .word 9520717, 76186661
    .word -114363800, -915161753
    .word -59388715, -475240247
    .word -32706276, -261722091
    .word 119749577, 958259806
    .word -45317496, -362639569
    .word -113429154, -907682531
    .word -15747292, -126012946
    .word -111265682, -890370000
    .word -17122240, -137015552
    .word 83304427, 666618506
    .word -86745805, -694157093
    .word 29921580, 239438403
    .word -2604742, -20843661
    .word -134000090, -1072295231
    .word -51199168, -409705872
    .word -102375674, -819230397
    .word 116780293, 934499008
    .word 3878254, 31034556
    .word 10087333, 80720834
    .word -89254573, -714232751
    .word 107028868, 856466176
    .word 115806614, 926707436
    .word -44162698, -353398647
    .word -9414919, -75340044
    .word 118100191, 945061093
    .word 55727567, 445943016
    .word 44085140, 352778012
    .word -67254375, -538182814
    .word -92409798, -739481486
    .word 121124244, 969260164
    .word 46998758, 376093360
    .word -132164132, -1057603532
    .word -114810777, -918738552
    .word 126072923, 1008860472
    .word 130682744, 1045749172
    .word -60782569, -486394142
    .word 105569641, 844789153
    .word -24205183, -193694663
    .word 33287327, 266371776
    .word -85498686, -684177400
    .word 49139977, 393227818
    .word -42722607, -341874753
    .word 121936012, 975756092
    .word 88821917, 710770552
    .word 22507946, 180113037
    .word -49626684, -397122543
    .word -84580165, -676827214
    .word 13596686, 108803371
    .word 31347133, 250845960
    .word -118091437, -944991042
    .word 110182679, 881703596
    .word -79164149, -633487182
    .word 82365050, 659101425
    .word 121332539, 970926981
    .word -129978535, -1040113952
    .word -101151488, -809434219
    .word 17607089, 140895410
    .word -121932161, -975725275
    .word 51729786, 413951982
    .word 66259732, 530223484
    .word -113099766, -905046703
    .word 132098104, 1057075162
    .word 88853504, 711023318
    .word 70826107, 566764520
    .word 124256415, 994324416
    .word -65096108, -520911935
    .word -112604587, -901084183
    .word -4004551, -32045209
    .word 94110444, 753090392
    .word -127054605, -1016716086
    .word -5448093, -43596718
    .word -38942633, -311626654
    .word 125462946, 1003979315
    .word -43267870, -346238056
    .word 29050970, 232471609
    .word -83793240, -670530084
    .word 99233926, 794089508
    .word -14152688, -113252609
    .word 97618090, 781159269
    .word 92708973, 741875543
    .word -42459788, -339771624
    .word 24497606, 196034690
    .word 127586637, 1020973511
    .word -118154191, -945493212
    .word -15096732, -120807036
    .word -32232612, -257931738
    .word -41040167, -328411536
    .word 101426887, 811638016
    .word -1760332, -14086525
    .word 111022075, 888420609
    .word 77145261, 617331641
    .word -124377663, -995294666
    .word 99075374, 792820744
    .word 107729687, 862074269
    .word -102467220, -819962967
    .word 17736730, 141932822
    .word -106591150, -852963470
    .word -129234257, -1034158092
    .word -25195676, -201620784
    .word -39921512, -319459837
    .word -117451873, -939873124
    .word -93434602, -747682170
    .word 55021010, 440289007
    .word 118232583, 946120520
    .word 31055296, 248510623
    .word -33954732, -271712483
    .word 53058120, 424581573
    .word 102518035, 820369598
    .word -87155725, -697437354
    .word 75956628, 607819964
    .word -128512987, -1028386347
    .word -110438365, -883749646
    .word 43490370, 348018545
    .word 119108456, 953129429
    .word 74713728, 597874033
    .word 23951689, 191666154
    .word -70212844, -561857069
    .word -42778835, -342324701
    .word -125090456, -1000998577
    .word 13220339, 105791768
    .word -82581591, -660834229
    .word 90226001, 722006310
    .word 87496880, 700167344
    .word -10491136, -83952146
    .word -130443821, -1043837263
    .word 100397153, 803397881
    .word -108632593, -869299501
    .word -73891695, -591295962
    .word 62205055, 497777157
    .word -3587154, -28705116
    .word -67603627, -540977598
    .word 51202908, 409735800
    .word -88788564, -710503655
    .word 49777014, 398325514
    .word 10977245, 87842086
    .word 5886820, 47107498
    .word -24766883, -198189498
    .word -48497404, -388085822
    .word -53652220, -429335679
    .word 108437464, 867738040
    .word 72441362, 579690110
    .word 133053517, 1064720566
    .word 88070172, 704754940
    .word -21515166, -172168615
    .word -3101961, -24822506
    .word -88798199, -710580756
    .word 96659660, 773489722
    .word -107770128, -862397885
    .word -79383144, -635239623
    .word -33271262, -266243221
    .word 130437880, 1043789722
    .word 86881995, 695246913
    .word -33746267, -270044305
    .word 62563710, 500647185
    .word 31317122, 250605806
    .word 106928693, 855664556
    .word 11651548, 93237992
    .word 128902553, 1031503731
    .word -102718147, -821970934
    .word -74767754, -598306360
    .word -87614489, -701108475
    .word -25432642, -203517033
    .word -125462211, -1003973434
    .word -73947968, -591746270
    .word 57856176, 462976567
    .word 3118742, 24956790
    .word 95131050, 761257483
    .word 47713217, 381810602
    .word 10035745, 80308017
    .word -13762479, -110130080
    .word -106356238, -851083658
    .word 36322876, 290662840
    .word 26532641, 212319442
    .word -96474984, -772011909
    .word -131869663, -1055247132
    .word -127973226, -1024067073
    .word 62473241, 499923234
    .word 10257185, 82080024
    .word -112791601, -902580706
    .word 64102303, 512959311
    .word 27575147, 220661782
    .word -35093625, -280826130
    .word -7884398, -63092513
    .word -20110258, -160926263
    .word 84922566, 679567174
    .word -131504992, -1052328963
    .word 30820531, 246631987
    .word -115610341, -925136821
    .word 72383578, 579227711
    .word -18080430, -144683178
    .word 19807406, 158502781
    .word 63535012, 508419736
    .word -114434451, -915727117
    .word -40346014, -322856786
    .word 103901716, 831442087
    .word -127801520, -1022693047
    .word 23675865, 189458956
    .word 118637514, 949360858
    .word 89484279, 716070904
    .word 128591575, 1029015224
    .word -119550011, -956662840
    .word -104393257, -835375496
    .word 14522553, 116212342
    .word -15736747, -125928563
    .word 3426420, 27418891
    .word 106991417, 856166486
    .word 119808199, 958728911
    .word -42065154, -336613684
    .word -69125183, -553153390
    .word 117938043, 943763553
    .word -85760030, -686268727
    .word 4454410, 35645070
    .word 112999660, 904245635
    .word 71490907, 572084382
    .word 101133209, 809287947
    .word 15602674, 124855684
    .word -43660371, -349378926
    .word -1706650, -13656951
    .word -111110016, -889124330
    .word 92317976, 738746708
    .word -109335470, -874924062
    .word 43207719, 345756716
    .word 78999693, 632171173
    .word -109901095, -879450305
    .word -42457037, -339749610
    .word -15515676, -124159509
    .word -37850921, -302890558
    .word 93613712, 749115444
    .word 106652847, 853457182
    .word 9037396, 72319031
    .word -98155920, -785463091
    .word 120883129, 967330714
    .word 8635912, 69106276
    .word -67711882, -541843876
    .word -13078882, -104659801
    .word -45944037, -367653274
    .word 9049831, 72418538
    .word 21823146, 174633132
    .word 8423626, 67407522
    .word 67715314, 541871339
    .word 93390523, 747329441
    .word 12510248, 100109480
    .word 121398556, 971455263
    .word 68608212, 549016486
    .word -75168718, -601514953
    .word -118191583, -945792430
    .word 112033524, 896514424
    .word -54558996, -436591880
    .word -129863659, -1039194691
    .word -14940772, -119559013
    .word -23351077, -186859938
    .word -91572514, -732781374
    .word -122923463, -983657870
    .word -35953266, -287705148
    .word -90194758, -721756298
    .word -56611881, -453019472
    .word 103901464, 831440071
    .word -3270975, -26174989
    .word 55218953, 441872986
    .word 115627430, 925273571
    .word -69164877, -553471029
    .word 94082674, 752868171
    .word 35227052, 281893839
    .word 37223889, 297872924
    .word -72469413, -579914580
    .word 47752774, 382127145
    .word -133756733, -1070347840
    .word 103903783, 831458628
    .word -21490272, -171969408
    .word -17807350, -142497938
    .word 53873460, 431106085
    .word 125651229, 1005485993
    .word 76194566, 609723991
    .word -24918322, -199401342
    .word 107765432, 862360307
    .word -96190084, -769732082
    .word -60479394, -483968076
    .word -37440707, -299607945
    .word -52980017, -423956578
    .word 106306913, 850688950
    .word -100466474, -803952601
    .word -7754776, -62055252
    .word 73840248, 590884273
    .word 93764011, 750318166
    .word 104810318, 838712900
    .word -99649807, -797417470
    .word -121763928, -974379042
    .word 88127483, 705213554
    .word 38557751, 308546752
    .word -11944039, -95578563
    .word 118681442, 949712379
    .word 25222372, 201834411
    .word 69730234, 557995128
    .word -71927331, -575576733
    .word 24678781, 197484488
    .word 36614586, 292997161
    .word -40636505, -325181353
    .word -27713420, -221768270
    .word 12928835, 103459096
    .word -76743979, -614120503
    .word 68094284, 544903932
    .word 4794946, 38370107
    .word -85380553, -683232077
    .word -63128252, -505164762
    .word -35573700, -284667785
    .word -17525989, -140246431
    .word -105572999, -844816025
    .word 75583593, 604834865
    .word 37740619, 302007900
    .word 105024062, 840423322
    .word 60365675, 483058074
    .word -104033509, -832496721
    .word 47088684, 376812965
    .word 115697307, 925832740
    .word 6748672, 54004208
    .word -22317756, -178591099
    .word 5171162, 41380661
    .word 132686605, 1061784464
    .word -7985112, -63898446
    .word 15365303, 122956194
    .word -91996601, -736175002
    .word -22520666, -180214825
    .word 35343127, 282822695
    .word 92142969, 737346267
    .word 13373560, 107017873
    .word -26837670, -214760345
    .word -13616049, -108958318
    .word 9337603, 74721347
    .word 32808022, 262536283
    .word -102925652, -823631430
    .word -73068482, -584708449
    .word -72682071, -581616312
    .word -29142254, -233202082
    .word 44834538, 358774843
    .word 68460701, 547836074
    .word 86686419, 693681875
    .word -21963995, -175760233
    .word 19853723, 158873419
    .word -68446995, -547726396
    .word 43095635, 344859797
    .word 65630710, 525189926
    .word -64864388, -519057666
    .word 109622985, 877224814
.Lwntt_f1_512:
    .word 1, 8
    .word 4134539, 33085399
    .word 38966950, 311821243
    .word -52795642, -422481172
    .word 57851291, 462937476
    .word 25037710, 200356709
    .word -75049144, -600558098
    .word -95266637, -762342477
    .word 7876743, 63031256
    .word -68134589, -545226461
    .word 95419867, 763568654
    .word -74507942, -596227292
    .word -74587161, -596861219
    .word 61038907, 488445410
    .word 103195544, 825791159
    .word 103612677, 829129140
    .word -4562919, -36513381
    .word -5372370, -42990768
    .word 27021900, 216234590
    .word 86195465, 689753164
    .word 39511673, 316180224
    .word 34062287, 272573159
    .word -87560843, -700679189
    .word 9228829, 73850915
    .word -59013034, -472233973
    .word 109808184, 878706813
    .word -103003154, -824251616
    .word -83819223, -670738005
    .word -97187925, -777717003
    .word -125111089, -1001163686
    .word -51494956, -412072826
    .word 94157614, 753467855
    .word -78220446, -625935484
    .word -81349204, -650972424
    .word 55462950, 443825499
    .word -25791805, -206391126
    .word 66429461, 531581689
    .word 117346700, 939031509
    .word 117471452, 940029799
    .word 118237642, 946161003
    .word -49536793, -396403218
    .word -9552730, -76442835
    .word 2724105, 21798827
    .word 44958194, 359764363
    .word 118147258, 945437733
    .word 82178728, 657610440
    .word -19030134, -152282897
    .word -124234445, -994148607
    .word -26199714, -209655295
    .word -64134454, -513216589
    .word -55413909, -443433063
    .word -93748220, -750191804
    .word -92106720, -737056196
    .word -114464630, -915968615
    .word 115853220, 927080387
    .word 1188293, 9508956
    .word -122782605, -982530696
    .word -52252226, -418132650
    .word 108101327, 865048205
    .word -61449564, -491731568
    .word -55918284, -447469171
    .word -12860286, -102910553
    .word -39566197, -316616536
    .word -41814363, -334606805
    .word 73387536, 587261582
    .word -95911404, -767502030
    .word 98985216, 792099282
    .word -109792801, -878583715
    .word 102886818, 823320673
    .word -7691513, -61549009
    .word 4418993, 35361656
    .word -104334551, -834905719
    .word 107506771, 860290451
    .word -82981608, -664035244
    .word 114945544, 919816984
    .word -50214735, -401828244
    .word 51067937, 408655735
    .word -69051764, -552565877
    .word -49156688, -393361543
    .word 23108841, 184921518
    .word 114706887, 917907203
    .word -20811325, -166536340
    .word 123038553, 984578843
    .word 128942751, 1031825403
    .word 9520717, 76186661
    .word -59388715, -475240247
    .word 119749577, 958259806
    .word -113429154, -907682531
    .word -111265682, -890370000
    .word 83304427, 666618506
    .word 29921580, 239438403
    .word -134000090, -1072295231
    .word -102375674, -819230397
    .word 3878254, 31034556
    .word -89254573, -714232751
    .word 115806614, 926707436
    .word -9414919, -75340044
    .word 55727567, 445943016
    .word -67254375, -538182814
    .word 121124244, 969260164
    .word -132164132, -1057603532
    .word 126072923, 1008860472
    .word -60782569, -486394142
    .word -24205183, -193694663
    .word -85498686, -684177400
    .word -42722607, -341874753
    .word 88821917, 710770552
    .word -49626684, -397122543
    .word 13596686, 108803371
    .word -118091437, -944991042
    .word -79164149, -633487182
    .word 121332539, 970926981
    .word -101151488, -809434219
    .word -121932161, -975725275
    .word 66259732, 530223484
    .word 132098104, 1057075162
    .word 70826107, 566764520
    .word -65096108, -520911935
    .word -4004551, -32045209
    .word -127054605, -1016716086
    .word -38942633, -311626654
    .word -43267870, -346238056
    .word -83793240, -670530084
    .word -14152688, -113252609
    .word 92708973, 741875543
    .word 24497606, 196034690
    .word -118154191, -945493212
    .word -32232612, -257931738
    .word 101426887, 811638016
    .word 111022075, 888420609
    .word -124377663, -995294666
    .word 107729687, 862074269
    .word 17736730, 141932822
    .word -129234257, -1034158092
    .word -39921512, -319459837
    .word -93434602, -747682170
    .word 118232583, 946120520
    .word -33954732, -271712483
    .word 102518035, 820369598
    .word 75956628, 607819964
    .word -110438365, -883749646
    .word 119108456, 953129429
    .word 23951689, 191666154
    .word -42778835, -342324701
    .word 13220339, 105791768
    .word 90226001, 722006310
    .word -10491136, -83952146
    .word 100397153, 803397881
    .word -73891695, -591295962
    .word -3587154, -28705116
    .word 51202908, 409735800
    .word 49777014, 398325514
    .word 5886820, 47107498
    .word -48497404, -388085822
    .word 108437464, 867738040
    .word 133053517, 1064720566
    .word -21515166, -172168615
    .word -88798199, -710580756
    .word -107770128, -862397885
    .word -33271262, -266243221
    .word 86881995, 695246913
    .word 62563710, 500647185
    .word 106928693, 855664556
    .word 128902553, 1031503731
    .word -74767754, -598306360
    .word -25432642, -203517033
    .word -73947968, -591746270
    .word 3118742, 24956790
    .word 47713217, 381810602
    .word -13762479, -110130080
    .word 36322876, 290662840
    .word -96474984, -772011909
    .word -127973226, -1024067073
    .word 10257185, 82080024
    .word 64102303, 512959311
    .word -35093625, -280826130
    .word -20110258, -160926263
    .word -131504992, -1052328963
    .word -115610341, -925136821
    .word -18080430, -144683178
    .word 63535012, 508419736
    .word -40346014, -322856786
    .word -127801520, -1022693047
    .word 118637514, 949360858
    .word 128591575, 1029015224
    .word -104393257, -835375496
    .word -15736747, -125928563
    .word 106991417, 856166486
    .word -42065154, -336613684
    .word 117938043, 943763553
    .word 4454410, 35645070
    .word 71490907, 572084382
    .word 15602674, 124855684
    .word -1706650, -13656951
    .word 92317976, 738746708
    .word 43207719, 345756716
    .word -109901095, -879450305
    .word -15515676, -124159509
    .word 93613712, 749115444
    .word 9037396, 72319031
    .word 120883129, 967330714
    .word -67711882, -541843876
    .word -45944037, -367653274
    .word 21823146, 174633132
    .word 67715314, 541871339
    .word 12510248, 100109480
    .word 68608212, 549016486
    .word -118191583, -945792430
    .word -54558996, -436591880
    .word -14940772, -119559013
    .word -91572514, -732781374
    .word -35953266, -287705148
    .word -56611881, -453019472
    .word -3270975, -26174989
    .word 115627430, 925273571
    .word 94082674, 752868171
    .word 37223889, 297872924
    .word 47752774, 382127145
    .word 103903783, 831458628
    .word -17807350, -142497938
    .word 125651229, 1005485993
    .word -24918322, -199401342
    .word -96190084, -769732082
    .word -37440707, -299607945
    .word 106306913, 850688950
    .word -7754776, -62055252
    .word 93764011, 750318166
    .word -99649807, -797417470
    .word 88127483, 705213554
    .word -11944039, -95578563
    .word 25222372, 201834411
    .word -71927331, -575576733
    .word 36614586, 292997161
    .word -27713420, -221768270
    .word -76743979, -614120503
    .word 4794946, 38370107
    .word -63128252, -505164762
    .word -17525989, -140246431
    .word 75583593, 604834865
    .word 105024062, 840423322
    .word -104033509, -832496721
    .word 115697307, 925832740
    .word -22317756, -178591099
    .word 132686605, 1061784464
    .word 15365303, 122956194
    .word -22520666, -180214825
    .word 92142969, 737346267
    .word -26837670, -214760345
    .word 9337603, 74721347
    .word -102925652, -823631430
    .word -72682071, -581616312
    .word 44834538, 358774843
    .word 86686419, 693681875
    .word 19853723, 158873419
    .word 43095635, 344859797
    .word -64864388, -519057666
.Lwntt_f1_256:
    .word 1, 8
    .word 38966950, 311821243
    .word 57851291, 462937476
    .word -75049144, -600558098
    .word 7876743, 63031256
    .word 95419867, 763568654
    .word -74587161, -596861219
    .word 103195544, 825791159
    .word -4562919, -36513381
    .word 27021900, 216234590
    .word 39511673, 316180224
    .word -87560843, -700679189
    .word -59013034, -472233973
    .word -103003154, -824251616
    .word -97187925, -777717003
    .word -51494956, -412072826
    .word -78220446, -625935484
    .word 55462950, 443825499
    .word 66429461, 531581689
    .word 117471452, 940029799
    .word -49536793, -396403218
    .word 2724105, 21798827
    .word 118147258, 945437733
    .word -19030134, -152282897
    .word -26199714, -209655295
    .word -55413909, -443433063
    .word -92106720, -737056196
    .word 115853220, 927080387
    .word -122782605, -982530696
    .word 108101327, 865048205
    .word -55918284, -447469171
    .word -39566197, -316616536
    .word 73387536, 587261582
    .word 98985216, 792099282
    .word 102886818, 823320673
    .word 4418993, 35361656
    .word 107506771, 860290451
    .word 114945544, 919816984
    .word 51067937, 408655735
    .word -49156688, -393361543
    .word 114706887, 917907203
    .word 123038553, 984578843
    .word 9520717, 76186661
    .word 119749577, 958259806
    .word -111265682, -890370000
    .word 29921580, 239438403
    .word -102375674, -819230397
    .word -89254573, -714232751
    .word -9414919, -75340044
    .word -67254375, -538182814
    .word -132164132, -1057603532
    .word -60782569, -486394142
    .word -85498686, -684177400
    .word 88821917, 710770552
    .word 13596686, 108803371
    .word -79164149, -633487182
    .word -101151488, -809434219
    .word 66259732, 530223484
    .word 70826107, 566764520
    .word -4004551, -32045209
    .word -38942633, -311626654
    .word -83793240, -670530084
    .word 92708973, 741875543
    .word -118154191, -945493212
    .word 101426887, 811638016
    .word -124377663, -995294666
    .word 17736730, 141932822
    .word -39921512, -319459837
    .word 118232583, 946120520
    .word 102518035, 820369598
    .word -110438365, -883749646
    .word 23951689, 191666154
    .word 13220339, 105791768
    .word -10491136, -83952146
    .word -73891695, -591295962
    .word 51202908, 409735800
    .word 5886820, 47107498
    .word 108437464, 867738040
    .word -21515166, -172168615
    .word -107770128, -862397885
    .word 86881995, 695246913
    .word 106928693, 855664556
    .word -74767754, -598306360
    .word -73947968, -591746270
    .word 47713217, 381810602
    .word 36322876, 290662840
    .word -127973226, -1024067073
    .word 64102303, 512959311
    .word -20110258, -160926263
    .word -115610341, -925136821
    .word 63535012, 508419736
    .word -127801520, -1022693047
    .word 128591575, 1029015224
    .word -15736747, -125928563
    .word -42065154, -336613684
    .word 4454410, 35645070
    .word 15602674, 124855684
    .word 92317976, 738746708
    .word -109901095, -879450305
    .word 93613712, 749115444
    .word 120883129, 967330714
    .word -45944037, -367653274
    .word 67715314, 541871339
    .word 68608212, 549016486
    .word -54558996, -436591880
    .word -91572514, -732781374
    .word -56611881, -453019472
    .word 115627430, 925273571
    .word 37223889, 297872924
    .word 103903783, 831458628
    .word 125651229, 1005485993
    .word -96190084, -769732082
    .word 106306913, 850688950
    .word 93764011, 750318166
    .word 88127483, 705213554
    .word 25222372, 201834411
    .word 36614586, 292997161
    .word -76743979, -614120503
    .word -63128252, -505164762
    .word 75583593, 604834865
    .word -104033509, -832496721
    .word -22317756, -178591099
    .word 15365303, 122956194
    .word 92142969, 737346267
    .word 9337603, 74721347
    .word -72682071, -581616312
    .word 86686419, 693681875
    .word 43095635, 344859797
.Lwntt_f1_128:
    .word 1, 8
    .word 57851291, 462937476
    .word 7876743, 63031256
    .word -74587161, -596861219
    .word -4562919, -36513381
    .word 39511673, 316180224
    .word -59013034, -472233973
    .word -97187925, -777717003
    .word -78220446, -625935484
    .word 66429461, 531581689
    .word -49536793, -396403218
    .word 118147258, 945437733
    .word -26199714, -209655295
    .word -92106720, -737056196
    .word -122782605, -982530696
    .word -55918284, -447469171
    .word 73387536, 587261582
    .word 102886818, 823320673
    .word 107506771, 860290451
    .word 51067937, 408655735
    .word 114706887, 917907203
    .word 9520717, 76186661
    .word -111265682, -890370000
    .word -102375674, -819230397
    .word -9414919, -75340044
    .word -132164132, -1057603532
    .word -85498686, -684177400
    .word 13596686, 108803371
    .word -101151488, -809434219
    .word 70826107, 566764520
    .word -38942633, -311626654
    .word 92708973, 741875543
    .word 101426887, 811638016
    .word 17736730, 141932822
    .word 118232583, 946120520
    .word -110438365, -883749646
    .word 13220339, 105791768
    .word -73891695, -591295962
    .word 5886820, 47107498
    .word -21515166, -172168615
    .word 86881995, 695246913
    .word -74767754, -598306360
    .word 47713217, 381810602
    .word -127973226, -1024067073
    .word -20110258, -160926263
    .word 63535012, 508419736
    .word 128591575, 1029015224
    .word -42065154, -336613684
    .word 15602674, 124855684
    .word -109901095, -879450305
    .word 120883129, 967330714
    .word 67715314, 541871339
    .word -54558996, -436591880
    .word -56611881, -453019472
    .word 37223889, 297872924
    .word 125651229, 1005485993
    .word 106306913, 850688950
    .word 88127483, 705213554
    .word 36614586, 292997161
    .word -63128252, -505164762
    .word -104033509, -832496721
    .word 15365303, 122956194
    .word 9337603, 74721347
    .word 86686419, 693681875
.Lwntt_f1_64:
    .word 1, 8
    .word 7876743, 63031256
    .word -4562919, -36513381
    .word -59013034, -472233973
    .word -78220446, -625935484
    .word -49536793, -396403218
    .word -26199714, -209655295
    .word -122782605, -982530696
    .word 73387536, 587261582
    .word 107506771, 860290451
    .word 114706887, 917907203
    .word -111265682, -890370000
    .word -9414919, -75340044
    .word -85498686, -684177400
    .word -101151488, -809434219
    .word -38942633, -311626654
    .word 101426887, 811638016
    .word 118232583, 946120520
    .word 13220339, 105791768
    .word 5886820, 47107498
    .word 86881995, 695246913
    .word 47713217, 381810602
    .word -20110258, -160926263
    .word 128591575, 1029015224
    .word 15602674, 124855684
    .word 120883129, 967330714
    .word -54558996, -436591880
    .word 37223889, 297872924
    .word 106306913, 850688950
    .word 36614586, 292997161
    .word -104033509, -832496721
    .word 9337603, 74721347
.Lwntt_f1_32:
    .word 1, 8
    .word -4562919, -36513381
    .word -78220446, -625935484
    .word -26199714, -209655295
    .word 73387536, 587261582
    .word 114706887, 917907203
    .word -9414919, -75340044
    .word -101151488, -809434219
    .word 101426887, 811638016
    .word 13220339, 105791768
    .word 86881995, 695246913
    .word -20110258, -160926263
    .word 15602674, 124855684
    .word -54558996, -436591880
    .word 106306913, 850688950
    .word -104033509, -832496721
.Lwntt_f1_16:
    .word 1, 8
    .word -78220446, -625935484
    .word 73387536, 587261582
    .word -9414919, -75340044
    .word 101426887, 811638016
    .word 86881995, 695246913
    .word 15602674, 124855684
    .word 106306913, 850688950
.Lwntt_f1_8:
    .word 1, 8
    .word 73387536, 587261582
    .word 101426887, 811638016
    .word 15602674, 124855684
.Lwntt_i1_1024:
    .word 1, 8
    .word -109622985, -877224814
    .word 64864388, 519057666
    .word -65630710, -525189926
    .word -43095635, -344859797
    .word 68446995, 547726396
    .word -19853723, -158873419
    .word 21963995, 175760233
    .word -86686419, -693681875
    .word -68460701, -547836074
    .word -44834538, -358774843
    .word 29142254, 233202082
    .word 72682071, 581616312
    .word 73068482, 584708449
    .word 102925652, 823631430
    .word -32808022, -262536283
    .word -9337603, -74721347
    .word 13616049, 108958318
    .word 26837670, 214760345
    .word -13373560, -107017873
    .word -92142969, -737346267
    .word -35343127, -282822695
    .word 22520666, 180214825
    .word 91996601, 736175002
    .word -15365303, -122956194
    .word 7985112, 63898446
    .word -132686605, -1061784464
    .word -5171162, -41380661
    .word 22317756, 178591099
    .word -6748672, -54004208
    .word -115697307, -925832740
    .word -47088684, -376812965
    .word 104033509, 832496721
    .word -60365675, -483058074
    .word -105024062, -840423322
    .word -37740619, -302007900
    .word -75583593, -604834865
    .word 105572999, 844816025
    .word 17525989, 140246431
    .word 35573700, 284667785
    .word 63128252, 505164762
    .word 85380553, 683232077
    .word -4794946, -38370107
    .word -68094284, -544903932
    .word 76743979, 614120503
    .word -12928835, -103459096
    .word 27713420, 221768270
    .word 40636505, 325181353
    .word -36614586, -292997161
    .word -24678781, -197484488
    .word 71927331, 575576733
    .word -69730234, -557995128
    .word -25222372, -201834411
    .word -118681442, -949712379
    .word 11944039, 95578563
    .word -38557751, -308546752
    .word -88127483, -705213554
    .word 121763928, 974379042
    .word 99649807, 797417470
    .word -104810318, -838712900
    .word -93764011, -750318166
    .word -73840248, -590884273
    .word 7754776, 62055252
    .word 100466474, 803952601
    .word -106306913, -850688950
    .word 52980017, 423956578
    .word 37440707, 299607945
    .word 60479394, 483968076
    .word 96190084, 769732082
    .word -107765432, -862360307
    .word 24918322, 199401342
    .word -76194566, -609723991
    .word -125651229, -1005485993
    .word -53873460, -431106085
    .word 17807350, 142497938
    .word 21490272, 171969408
    .word -103903783, -831458628
    .word 133756733, 1070347840
    .word -47752774, -382127145
    .word 72469413, 579914580
    .word -37223889, -297872924
    .word -35227052, -281893839
    .word -94082674, -752868171
    .word 69164877, 553471029
    .word -115627430, -925273571
    .word -55218953, -441872986
    .word 3270975, 26174989
    .word -103901464, -831440071
    .word 56611881, 453019472
    .word 90194758, 721756298
    .word 35953266, 287705148
    .word 122923463, 983657870
    .word 91572514, 732781374
    .word 23351077, 186859938
    .word 14940772, 119559013
    .word 129863659, 1039194691
    .word 54558996, 436591880
    .word -112033524, -896514424
    .word 118191583, 945792430
    .word 75168718, 601514953
    .word -68608212, -549016486
    .word -121398556, -971455263
    .word -12510248, -100109480
    .word -93390523, -747329441
    .word -67715314, -541871339
    .word -8423626, -67407522
    .word -21823146, -174633132
    .word -9049831, -72418538
    .word 45944037, 367653274
    .word 13078882, 104659801
    .word 67711882, 541843876
    .word -8635912, -69106276
    .word -120883129, -967330714
    .word 98155920, 785463091
    .word -9037396, -72319031
    .word -106652847, -853457182
    .word -93613712, -749115444
    .word 37850921, 302890558
    .word 15515676, 124159509
    .word 42457037, 339749610
    .word 109901095, 879450305
    .word -78999693, -632171173
    .word -43207719, -345756716
    .word 109335470, 874924062
    .word -92317976, -738746708
    .word 111110016, 889124330
    .word 1706650, 13656951
    .word 43660371, 349378926
    .word -15602674, -124855684
    .word -101133209, -809287947
    .word -71490907, -572084382
    .word -112999660, -904245635
    .word -4454410, -35645070
    .word 85760030, 686268727
    .word -117938043, -943763553
    .word 69125183, 553153390
    .word 42065154, 336613684
    .word -119808199, -958728911
    .word -106991417, -856166486
    .word -3426420, -27418891
    .word 15736747, 125928563
    .word -14522553, -116212342
    .word 104393257, 835375496
    .word 119550011, 956662840
    .word -128591575, -1029015224
    .word -89484279, -716070904
    .word -118637514, -949360858
    .word -23675865, -189458956
    .word 127801520, 1022693047
    .word -103901716, -831442087
    .word 40346014, 322856786
    .word 114434451, 915727117
    .word -63535012, -508419736
    .word -19807406, -158502781
    .word 18080430, 144683178
    .word -72383578, -579227711
    .word 115610341, 925136821
    .word -30820531, -246631987
    .word 131504992, 1052328963
    .word -84922566, -679567174
    .word 20110258, 160926263
    .word 7884398, 63092513
    .word 35093625, 280826130
    .word -27575147, -220661782
    .word -64102303, -512959311
    .word 112791601, 902580706
    .word -10257185, -82080024
    .word -62473241, -499923234
    .word 127973226, 1024067073
    .word 131869663, 1055247132
    .word 96474984, 772011909
    .word -26532641, -212319442
    .word -36322876, -290662840
    .word 106356238, 851083658
    .word 13762479, 110130080
    .word -10035745, -80308017
    .word -47713217, -381810602
    .word -95131050, -761257483
    .word -3118742, -24956790
    .word -57856176, -462976567
    .word 73947968, 591746270
    .word 125462211, 1003973434
    .word 25432642, 203517033
    .word 87614489, 701108475
    .word 74767754, 598306360
    .word 102718147, 821970934
    .word -128902553, -1031503731
    .word -11651548, -93237992
    .word -106928693, -855664556
    .word -31317122, -250605806
    .word -62563710, -500647185
    .word 33746267, 270044305
    .word -86881995, -695246913
    .word -130437880, -1043789722
    .word 33271262, 266243221
    .word 79383144, 635239623
    .word 107770128, 862397885
    .word -96659660, -773489722
    .word 88798199, 710580756
    .word 3101961, 24822506
    .word 21515166, 172168615
    .word -88070172, -704754940
    .word -133053517, -1064720566
    .word -72441362, -579690110
    .word -108437464, -867738040
    .word 53652220, 429335679
    .word 48497404, 388085822
    .word 24766883, 198189498
    .word -5886820, -47107498
    .word -10977245, -87842086
    .word -49777014, -398325514
    .word 88788564, 710503655
    .word -51202908, -409735800
    .word 67603627, 540977598
    .word 3587154, 28705116
    .word -62205055, -497777157
    .word 73891695, 591295962
    .word 108632593, 869299501
    .word -100397153, -803397881
    .word 130443821, 1043837263
    .word 10491136, 83952146
    .word -87496880, -700167344
    .word -90226001, -722006310
    .word 82581591, 660834229
    .word -13220339, -105791768
    .word 125090456, 1000998577
    .word 42778835, 342324701
    .word 70212844, 561857069
    .word -23951689, -191666154
    .word -74713728, -597874033
    .word -119108456, -953129429
    .word -43490370, -348018545
    .word 110438365, 883749646
    .word 128512987, 1028386347
    .word -75956628, -607819964
    .word 87155725, 697437354
    .word -102518035, -820369598
    .word -53058120, -424581573
    .word 33954732, 271712483
    .word -31055296, -248510623
    .word -118232583, -946120520
    .word -55021010, -440289007
    .word 93434602, 747682170
    .word 117451873, 939873124
    .word 39921512, 319459837
    .word 25195676, 201620784
    .word 129234257, 1034158092
    .word 106591150, 852963470
    .word -17736730, -141932822
    .word 102467220, 819962967
    .word -107729687, -862074269
    .word -99075374, -792820744
    .word 124377663, 995294666
    .word -77145261, -617331641
    .word -111022075, -888420609
    .word 1760332, 14086525
    .word -101426887, -811638016
    .word 41040167, 328411536
    .word 32232612, 257931738
    .word 15096732, 120807036
    .word 118154191, 945493212
    .word -127586637, -1020973511
    .word -24497606, -196034690
    .word 42459788, 339771624
    .word -92708973, -741875543
    .word -97618090, -781159269
    .word 14152688, 113252609
    .word -99233926, -794089508
    .word 83793240, 670530084
    .word -29050970, -232471609
    .word 43267870, 346238056
    .word -125462946, -1003979315
    .word 38942633, 311626654
    .word 5448093, 43596718
    .word 127054605, 1016716086
    .word -94110444, -753090392
    .word 4004551, 32045209
    .word 112604587, 901084183
    .word 65096108, 520911935
    .word -124256415, -994324416
    .word -70826107, -566764520
    .word -88853504, -711023318
    .word -132098104, -1057075162
    .word 113099766, 905046703
    .word -66259732, -530223484
    .word -51729786, -413951982
    .word 121932161, 975725275
    .word -17607089, -140895410
    .word 101151488, 809434219
    .word 129978535, 1040113952
    .word -121332539, -970926981
    .word -82365050, -659101425
    .word 79164149, 633487182
    .word -110182679, -881703596
    .word 118091437, 944991042
    .word -31347133, -250845960
    .word -13596686, -108803371
    .word 84580165, 676827214
    .word 49626684, 397122543
    .word -22507946, -180113037
    .word -88821917, -710770552
    .word -121936012, -975756092
    .word 42722607, 341874753
    .word -49139977, -393227818
    .word 85498686, 684177400
    .word -33287327, -266371776
    .word 24205183, 193694663
    .word -105569641, -844789153
    .word 60782569, 486394142
    .word -130682744, -1045749172
    .word -126072923, -1008860472
    .word 114810777, 918738552
    .word 132164132, 1057603532
    .word -46998758, -376093360
    .word -121124244, -969260164
    .word 92409798, 739481486
    .word 67254375, 538182814
    .word -44085140, -352778012
    .word -55727567, -445943016
    .word -118100191, -945061093
    .word 9414919, 75340044
    .word 44162698, 353398647
    .word -115806614, -926707436
    .word -107028868, -856466176
    .word 89254573, 714232751
    .word -10087333, -80720834
    .word -3878254, -31034556
    .word -116780293, -934499008
    .word 102375674, 819230397
    .word 51199168, 409705872
    .word 134000090, 1072295231
    .word 2604742, 20843661
    .word -29921580, -239438403
    .word 86745805, 694157093
    .word -83304427, -666618506
    .word 17122240, 137015552
    .word 111265682, 890370000
    .word 15747292, 126012946
    .word 113429154, 907682531
    .word 45317496, 362639569
    .word -119749577, -958259806
    .word 32706276, 261722091
    .word 59388715, 475240247
    .word 114363800, 915161753
    .word -9520717, -76186661
    .word 59562139, 476628020
    .word -128942751, -1031825403
    .word 113509302, 908323891
    .word -123038553, -984578843
    .word -72194341, -577713400
    .word 20811325, 166536340
    .word 114248694, 914240652
    .word -114706887, -917907203
    .word -129020480, -1032447406
    .word -23108841, -184921518
    .word 13111047, 104917192
    .word 49156688, 393361543
    .word 110322862, 882825368
    .word 69051764, 552565877
    .word 15386430, 123125257
    .word -51067937, -408655735
    .word -738122, -5906598
    .word 50214735, 401828244
    .word 47548096, 380489271
    .word -114945544, -919816984
    .word 115473913, 924045097
    .word 82981608, 664035244
    .word 40792703, 326431280
    .word -107506771, -860290451
    .word -65718623, -525893423
    .word 104334551, 834905719
    .word 63884272, 511214583
    .word -4418993, -35361656
    .word -42366272, -339023290
    .word 7691513, 61549009
    .word -92796018, -742572095
    .word -102886818, -823320673
    .word -44084341, -352771618
    .word 109792801, 878583715
    .word -85267876, -682330413
    .word -98985216, -792099282
    .word -38948355, -311672442
    .word 95911404, 767502030
    .word 131550195, 1052690686
    .word -73387536, -587261582
    .word -35210032, -281757642
    .word 41814363, 334606805
    .word 20895531, 167210173
    .word 39566197, 316616536
    .word -110321296, -882812836
    .word 12860286, 102910553
    .word 121511616, 972359991
    .word 55918284, 447469171
    .word -128232309, -1026140306
    .word 61449564, 491731568
    .word -8517750, -68160721
    .word -108101327, -865048205
    .word -75371193, -603135198
    .word 52252226, 418132650
    .word 59093787, 472880175
    .word 122782605, 982530696
    .word 100468713, 803970518
    .word -1188293, -9508956
    .word 100649360, 805416091
    .word -115853220, -927080387
    .word -88786660, -710488419
    .word 114464630, 915968615
    .word -12204215, -97660543
    .word 92106720, 737056196
    .word 126805089, 1014719409
    .word 93748220, 750191804
    .word -71117396, -569095473
    .word 55413909, 443433063
    .word 129439467, 1035800223
    .word 64134454, 513216589
    .word 61566350, 492666113
    .word 26199714, 209655295
    .word 97791158, 782544193
    .word 124234445, 994148607
    .word -58711218, -469818782
    .word 19030134, 152282897
    .word 131226887, 1050103512
    .word -82178728, -657610440
    .word -83452831, -667806064
    .word -118147258, -945437733
    .word 111848160, 895031104
    .word -44958194, -359764363
    .word 81320166, 650740057
    .word -2724105, -21798827
    .word -91264176, -730313992
    .word 9552730, 76442835
    .word -53850811, -430924843
    .word 49536793, 396403218
    .word 122909538, 983546439
    .word -118237642, -946161003
    .word 92327991, 738826850
    .word -117471452, -940029799
    .word -88606739, -709048655
    .word -117346700, -939031509
    .word -61521619, -492308167
    .word -66429461, -531581689
    .word 92496251, 740173300
    .word 25791805, 206391126
    .word -9838560, -78730104
    .word -55462950, -443825499
    .word 69212590, 553852838
    .word 81349204, 650972424
    .word 71866863, 575092856
    .word 78220446, 625935484
    .word 129995108, 1040246572
    .word -94157614, -753467855
    .word 126412629, 1011578867
    .word 51494956, 412072826
    .word 44781064, 358346934
    .word 125111089, 1001163686
    .word -55618658, -445071505
    .word 97187925, 777717003
    .word -29106585, -232916652
    .word 83819223, 670738005
    .word 28321381, 226633294
    .word 103003154, 824251616
    .word 30586919, 244762577
    .word -109808184, -878706813
    .word 30541095, 244395884
    .word 59013034, 472233973
    .word 59335787, 474816707
    .word -9228829, -73850915
    .word -249684, -1998021
    .word 87560843, 700679189
    .word 30491758, 244001080
    .word -34062287, -272573159
    .word 58643356, 469275737
    .word -39511673, -316180224
    .word -20884556, -167122349
    .word -86195465, -689753164
    .word 33312559, 266573688
    .word -27021900, -216234590
    .word 25622486, 205036202
    .word 5372370, 42990768
    .word -125015397, -1000397940
    .word 4562919, 36513381
    .word -32601470, -260883413
    .word -103612677, -829129140
    .word -76634100, -613241229
    .word -103195544, -825791159
    .word 55576850, 444736949
    .word -61038907, -488445410
    .word -25955374, -207700038
    .word 74587161, 596861219
    .word -66661807, -533440968
    .word 74507942, 596227292
    .word -28963532, -231771913
    .word -95419867, -763568654
    .word -69885688, -559239102
    .word 68134589, 545226461
    .word -123648148, -989456943
    .word -7876743, -63031256
    .word -31917217, -255407885
    .word 95266637, 762342477
    .word 34173941, 273466637
    .word 75049144, 600558098
    .word 129908902, 1039556735
    .word -25037710, -200356709
    .word 11966145, 95755460
    .word -57851291, -462937476
    .word -52684402, -421591008
    .word 52795642, 422481172
    .word 111680447, 893689032
    .word -38966950, -311821243
    .word 59623995, 477123004
    .word -4134539, -33085399
    .word 88883151, 711260559
.Lwntt_i1_512:
    .word 1, 8
    .word 64864388, 519057666
    .word -43095635, -344859797
    .word -19853723, -158873419
    .word -86686419, -693681875
    .word -44834538, -358774843
    .word 72682071, 581616312
    .word 102925652, 823631430
    .word -9337603, -74721347
    .word 26837670, 214760345
    .word -92142969, -737346267
    .word 22520666, 180214825
    .word -15365303, -122956194
    .word -132686605, -1061784464
    .word 22317756, 178591099
    .word -115697307, -925832740
    .word 104033509, 832496721
    .word -105024062, -840423322
    .word -75583593, -604834865
    .word 17525989, 140246431
    .word 63128252, 505164762
    .word -4794946, -38370107
    .word 76743979, 614120503
    .word 27713420, 221768270
    .word -36614586, -292997161
    .word 71927331, 575576733
    .word -25222372, -201834411
    .word 11944039, 95578563
    .word -88127483, -705213554
    .word 99649807, 797417470
    .word -93764011, -750318166
    .word 7754776, 62055252
    .word -106306913, -850688950
    .word 37440707, 299607945
    .word 96190084, 769732082
    .word 24918322, 199401342
    .word -125651229, -1005485993
    .word 17807350, 142497938
    .word -103903783, -831458628
    .word -47752774, -382127145
    .word -37223889, -297872924
    .word -94082674, -752868171
    .word -115627430, -925273571
    .word 3270975, 26174989
    .word 56611881, 453019472
    .word 35953266, 287705148
    .word 91572514, 732781374
    .word 14940772, 119559013
    .word 54558996, 436591880
    .word 118191583, 945792430
    .word -68608212, -549016486
    .word -12510248, -100109480
    .word -67715314, -541871339
    .word -21823146, -174633132
    .word 45944037, 367653274
    .word 67711882, 541843876
    .word -120883129, -967330714
    .word -9037396, -72319031
    .word -93613712, -749115444
    .word 15515676, 124159509
    .word 109901095, 879450305
    .word -43207719, -345756716
    .word -92317976, -738746708
    .word 1706650, 13656951
    .word -15602674, -124855684
    .word -71490907, -572084382
    .word -4454410, -35645070
    .word -117938043, -943763553
    .word 42065154, 336613684
    .word -106991417, -856166486
    .word 15736747, 125928563
    .word 104393257, 835375496
    .word -128591575, -1029015224
    .word -118637514, -949360858
    .word 127801520, 1022693047
    .word 40346014, 322856786
    .word -63535012, -508419736
    .word 18080430, 144683178
    .word 115610341, 925136821
    .word 131504992, 1052328963
    .word 20110258, 160926263
    .word 35093625, 280826130
    .word -64102303, -512959311
    .word -10257185, -82080024
    .word 127973226, 1024067073
    .word 96474984, 772011909
    .word -36322876, -290662840
    .word 13762479, 110130080
    .word -47713217, -381810602
    .word -3118742, -24956790
    .word 73947968, 591746270
    .word 25432642, 203517033
    .word 74767754, 598306360
    .word -128902553, -1031503731
    .word -106928693, -855664556
    .word -62563710, -500647185
    .word -86881995, -695246913
    .word 33271262, 266243221
    .word 107770128, 862397885
    .word 88798199, 710580756
    .word 21515166, 172168615
    .word -133053517, -1064720566
    .word -108437464, -867738040
    .word 48497404, 388085822
    .word -5886820, -47107498
    .word -49777014, -398325514
    .word -51202908, -409735800
    .word 3587154, 28705116
    .word 73891695, 591295962
    .word -100397153, -803397881
    .word 10491136, 83952146
    .word -90226001, -722006310
    .word -13220339, -105791768
    .word 42778835, 342324701
    .word -23951689, -191666154
    .word -119108456, -953129429
    .word 110438365, 883749646
    .word -75956628, -607819964
    .word -102518035, -820369598
    .word 33954732, 271712483
    .word -118232583, -946120520
    .word 93434602, 747682170
    .word 39921512, 319459837
    .word 129234257, 1034158092
    .word -17736730, -141932822
    .word -107729687, -862074269
    .word 124377663, 995294666
    .word -111022075, -888420609
    .word -101426887, -811638016
    .word 32232612, 257931738
    .word 118154191, 945493212
    .word -24497606, -196034690
    .word -92708973, -741875543
    .word 14152688, 113252609
    .word 83793240, 670530084
    .word 43267870, 346238056
    .word 38942633, 311626654
    .word 127054605, 1016716086
    .word 4004551, 32045209
    .word 65096108, 520911935
    .word -70826107, -566764520
    .word -132098104, -1057075162
    .word -66259732, -530223484
    .word 121932161, 975725275
    .word 101151488, 809434219
    .word -121332539, -970926981
    .word 79164149, 633487182
    .word 118091437, 944991042
    .word -13596686, -108803371
    .word 49626684, 397122543
    .word -88821917, -710770552
    .word 42722607, 341874753
    .word 85498686, 684177400
    .word 24205183, 193694663
    .word 60782569, 486394142
    .word -126072923, -1008860472
    .word 132164132, 1057603532
    .word -121124244, -969260164
    .word 67254375, 538182814
    .word -55727567, -445943016
    .word 9414919, 75340044
    .word -115806614, -926707436
    .word 89254573, 714232751
    .word -3878254, -31034556
    .word 102375674, 819230397
    .word 134000090, 1072295231
    .word -29921580, -239438403
    .word -83304427, -666618506
    .word 111265682, 890370000
    .word 113429154, 907682531
    .word -119749577, -958259806
    .word 59388715, 475240247
    .word -9520717, -76186661
    .word -128942751, -1031825403
    .word -123038553, -984578843
    .word 20811325, 166536340
    .word -114706887, -917907203
    .word -23108841, -184921518
    .word 49156688, 393361543
    .word 69051764, 552565877
    .word -51067937, -408655735
    .word 50214735, 401828244
    .word -114945544, -919816984
    .word 82981608, 664035244
    .word -107506771, -860290451
    .word 104334551, 834905719
    .word -4418993, -35361656
    .word 7691513, 61549009
    .word -102886818, -823320673
    .word 109792801, 878583715
    .word -98985216, -792099282
    .word 95911404, 767502030
    .word -73387536, -587261582
    .word 41814363, 334606805
    .word 39566197, 316616536
    .word 12860286, 102910553
    .word 55918284, 447469171
    .word 61449564, 491731568
    .word -108101327, -865048205
    .word 52252226, 418132650
    .word 122782605, 982530696
    .word -1188293, -9508956
    .word -115853220, -927080387
    .word 114464630, 915968615
    .word 92106720, 737056196
    .word 93748220, 750191804
    .word 55413909, 443433063
    .word 64134454, 513216589
    .word 26199714, 209655295
    .word 124234445, 994148607
    .word 19030134, 152282897
    .word -82178728, -657610440
    .word -118147258, -945437733
    .word -44958194, -359764363
    .word -2724105, -21798827
    .word 9552730, 76442835
    .word 49536793, 396403218
    .word -118237642, -946161003
    .word -117471452, -940029799
    .word -117346700, -939031509
    .word -66429461, -531581689
    .word 25791805, 206391126
    .word -55462950, -443825499
    .word 81349204, 650972424
    .word 78220446, 625935484
    .word -94157614, -753467855
    .word 51494956, 412072826
    .word 125111089, 1001163686
    .word 97187925, 777717003
    .word 83819223, 670738005
    .word 103003154, 824251616
    .word -109808184, -878706813
    .word 59013034, 472233973
    .word -9228829, -73850915
    .word 87560843, 700679189
    .word -34062287, -272573159
    .word -39511673, -316180224
    .word -86195465, -689753164
    .word -27021900, -216234590
    .word 5372370, 42990768
    .word 4562919, 36513381
    .word -103612677, -829129140
    .word -103195544, -825791159
    .word -61038907, -488445410
    .word 74587161, 596861219
    .word 74507942, 596227292
    .word -95419867, -763568654
    .word 68134589, 545226461
    .word -7876743, -63031256
    .word 95266637, 762342477
    .word 75049144, 600558098
    .word -25037710, -200356709
    .word -57851291, -462937476
    .word 52795642, 422481172
    .word -38966950, -311821243
    .word -4134539, -33085399
.Lwntt_i1_256:
    .word 1, 8
    .word -43095635, -344859797
    .word -86686419, -693681875
    .word 72682071, 581616312
    .word -9337603, -74721347
    .word -92142969, -737346267
    .word -15365303, -122956194
    .word 22317756, 178591099
    .word 104033509, 832496721
    .word -75583593, -604834865
    .word 63128252, 505164762
    .word 76743979, 614120503
    .word -36614586, -292997161
    .word -25222372, -201834411
    .word -88127483, -705213554
    .word -93764011, -750318166
    .word -106306913, -850688950
    .word 96190084, 769732082
    .word -125651229, -1005485993
    .word -103903783, -831458628
    .word -37223889, -297872924
    .word -115627430, -925273571
    .word 56611881, 453019472
    .word 91572514, 732781374
    .word 54558996, 436591880
    .word -68608212, -549016486
    .word -67715314, -541871339
    .word 45944037, 367653274
    .word -120883129, -967330714
    .word -93613712, -749115444
    .word 109901095, 879450305
    .word -92317976, -738746708
    .word -15602674, -124855684
    .word -4454410, -35645070
    .word 42065154, 336613684
    .word 15736747, 125928563
    .word -128591575, -1029015224
    .word 127801520, 1022693047
    .word -63535012, -508419736
    .word 115610341, 925136821
    .word 20110258, 160926263
    .word -64102303, -512959311
    .word 127973226, 1024067073
    .word -36322876, -290662840
    .word -47713217, -381810602
    .word 73947968, 591746270
    .word 74767754, 598306360
    .word -106928693, -855664556
    .word -86881995, -695246913
    .word 107770128, 862397885
    .word 21515166, 172168615
    .word -108437464, -867738040
    .word -5886820, -47107498
    .word -51202908, -409735800
    .word 73891695, 591295962
    .word 10491136, 83952146
    .word -13220339, -105791768
    .word -23951689, -191666154
    .word 110438365, 883749646
    .word -102518035, -820369598
    .word -118232583, -946120520
    .word 39921512, 319459837
    .word -17736730, -141932822
    .word 124377663, 995294666
    .word -101426887, -811638016
    .word 118154191, 945493212
    .word -92708973, -741875543
    .word 83793240, 670530084
    .word 38942633, 311626654
    .word 4004551, 32045209
    .word -70826107, -566764520
    .word -66259732, -530223484
    .word 101151488, 809434219
    .word 79164149, 633487182
    .word -13596686, -108803371
    .word -88821917, -710770552
    .word 85498686, 684177400
    .word 60782569, 486394142
    .word 132164132, 1057603532
    .word 67254375, 538182814
    .word 9414919, 75340044
    .word 89254573, 714232751
    .word 102375674, 819230397
    .word -29921580, -239438403
    .word 111265682, 890370000
    .word -119749577, -958259806
    .word -9520717, -76186661
    .word -123038553, -984578843
    .word -114706887, -917907203
    .word 49156688, 393361543
    .word -51067937, -408655735
    .word -114945544, -919816984
    .word -107506771, -860290451
    .word -4418993, -35361656
    .word -102886818, -823320673
    .word -98985216, -792099282
    .word -73387536, -587261582
    .word 39566197, 316616536
    .word 55918284, 447469171
    .word -108101327, -865048205
    .word 122782605, 982530696
    .word -115853220, -927080387
    .word 92106720, 737056196
    .word 55413909, 443433063
    .word 26199714, 209655295
    .word 19030134, 152282897
    .word -118147258, -945437733
    .word -2724105, -21798827
    .word 49536793, 396403218
    .word -117471452, -940029799
    .word -66429461, -531581689
    .word -55462950, -443825499
    .word 78220446, 625935484
    .word 51494956, 412072826
    .word 97187925, 777717003
    .word 103003154, 824251616
    .word 59013034, 472233973
    .word 87560843, 700679189
    .word -39511673, -316180224
    .word -27021900, -216234590
    .word 4562919, 36513381
    .word -103195544, -825791159
    .word 74587161, 596861219
    .word -95419867, -763568654
    .word -7876743, -63031256
    .word 75049144, 600558098
    .word -57851291, -462937476
    .word -38966950, -311821243
.Lwntt_i1_128:
    .word 1, 8
    .word -86686419, -693681875
    .word -9337603, -74721347
    .word -15365303, -122956194
    .word 104033509, 832496721
    .word 63128252, 505164762
    .word -36614586, -292997161
    .word -88127483, -705213554
    .word -106306913, -850688950
    .word -125651229, -1005485993
    .word -37223889, -297872924
    .word 56611881, 453019472
    .word 54558996, 436591880
    .word -67715314, -541871339
    .word -120883129, -967330714
    .word 109901095, 879450305
    .word -15602674, -124855684
    .word 42065154, 336613684
    .word -128591575, -1029015224
    .word -63535012, -508419736
    .word 20110258, 160926263
    .word 127973226, 1024067073
    .word -47713217, -381810602
    .word 74767754, 598306360
    .word -86881995, -695246913
    .word 21515166, 172168615
    .word -5886820, -47107498
    .word 73891695, 591295962
    .word -13220339, -105791768
    .word 110438365, 883749646
    .word -118232583, -946120520
    .word -17736730, -141932822
    .word -101426887, -811638016
    .word -92708973, -741875543
    .word 38942633, 311626654
    .word -70826107, -566764520
    .word 101151488, 809434219
    .word -13596686, -108803371
    .word 85498686, 684177400
    .word 132164132, 1057603532
    .word 9414919, 75340044
    .word 102375674, 819230397
    .word 111265682, 890370000
    .word -9520717, -76186661
    .word -114706887, -917907203
    .word -51067937, -408655735
    .word -107506771, -860290451
    .word -102886818, -823320673
    .word -73387536, -587261582
    .word 55918284, 447469171
    .word 122782605, 982530696
    .word 92106720, 737056196
    .word 26199714, 209655295
    .word -118147258, -945437733
    .word 49536793, 396403218
    .word -66429461, -531581689
    .word 78220446, 625935484
    .word 97187925, 777717003
    .word 59013034, 472233973
    .word -39511673, -316180224
    .word 4562919, 36513381
    .word 74587161, 596861219
    .word -7876743, -63031256
    .word -57851291, -462937476
.Lwntt_i1_64:
    .word 1, 8
    .word -9337603, -74721347
    .word 104033509, 832496721
    .word -36614586, -292997161
    .word -106306913, -850688950
    .word -37223889, -297872924
    .word 54558996, 436591880
    .word -120883129, -967330714
    .word -15602674, -124855684
    .word -128591575, -1029015224
    .word 20110258, 160926263
    .word -47713217, -381810602
    .word -86881995, -695246913
    .word -5886820, -47107498
    .word -13220339, -105791768
    .word -118232583, -946120520
    .word -101426887, -811638016
    .word 38942633, 311626654
    .word 101151488, 809434219
    .word 85498686, 684177400
    .word 9414919, 75340044
    .word 111265682, 890370000
    .word -114706887, -917907203
    .word -107506771, -860290451
    .word -73387536, -587261582
    .word 122782605, 982530696
    .word 26199714, 209655295
    .word 49536793, 396403218
    .word 78220446, 625935484
    .word 59013034, 472233973
    .word 4562919, 36513381
    .word -7876743, -63031256
.Lwntt_i1_32:
    .word 1, 8
    .word 104033509, 832496721
    .word -106306913, -850688950
    .word 54558996, 436591880
    .word -15602674, -124855684
    .word 20110258, 160926263
    .word -86881995, -695246913
    .word -13220339, -105791768
    .word -101426887, -811638016
    .word 101151488, 809434219
    .word 9414919, 75340044
    .word -114706887, -917907203
    .word -73387536, -587261582
    .word 26199714, 209655295
    .word 78220446, 625935484
    .word 4562919, 36513381
.Lwntt_i1_16:
    .word 1, 8
    .word -106306913, -850688950
    .word -15602674, -124855684
    .word -86881995, -695246913
    .word -101426887, -811638016
    .word 9414919, 75340044
    .word -73387536, -587261582
    .word 78220446, 625935484
.Lwntt_i1_8:
    .word 1, 8
    .word -15602674, -124855684
    .word -101426887, -811638016
    .word -73387536, -587261582
.Lwntt_bottom1:
    .word 101426887, 811638016
    .word -101426887, -811638016
.Lwntt_quartic_twists1:
    .word 1, 8
    .word -1, -8
    .word 101426887, 811638016
    .word -101426887, -811638016
    .word 73387536, 587261582
    .word -73387536, -587261582
    .word 15602674, 124855684
    .word -15602674, -124855684
    .word -78220446, -625935484
    .word 78220446, 625935484
    .word 86881995, 695246913
    .word -86881995, -695246913
    .word -9414919, -75340044
    .word 9414919, 75340044
    .word 106306913, 850688950
    .word -106306913, -850688950
    .word -4562919, -36513381
    .word 4562919, 36513381
    .word 13220339, 105791768
    .word -13220339, -105791768
    .word 114706887, 917907203
    .word -114706887, -917907203
    .word -54558996, -436591880
    .word 54558996, 436591880
    .word -26199714, -209655295
    .word 26199714, 209655295
    .word -20110258, -160926263
    .word 20110258, 160926263
    .word -101151488, -809434219
    .word 101151488, 809434219
    .word -104033509, -832496721
    .word 104033509, 832496721
    .word 7876743, 63031256
    .word -7876743, -63031256
    .word 118232583, 946120520
    .word -118232583, -946120520
    .word 107506771, 860290451
    .word -107506771, -860290451
    .word 120883129, 967330714
    .word -120883129, -967330714
    .word -49536793, -396403218
    .word 49536793, 396403218
    .word 47713217, 381810602
    .word -47713217, -381810602
    .word -85498686, -684177400
    .word 85498686, 684177400
    .word 36614586, 292997161
    .word -36614586, -292997161
    .word -59013034, -472233973
    .word 59013034, 472233973
    .word 5886820, 47107498
    .word -5886820, -47107498
    .word -111265682, -890370000
    .word 111265682, 890370000
    .word 37223889, 297872924
    .word -37223889, -297872924
    .word -122782605, -982530696
    .word 122782605, 982530696
    .word 128591575, 1029015224
    .word -128591575, -1029015224
    .word -38942633, -311626654
    .word 38942633, 311626654
    .word 9337603, 74721347
    .word -9337603, -74721347
    .word 57851291, 462937476
    .word -57851291, -462937476
    .word 17736730, 141932822
    .word -17736730, -141932822
    .word 102886818, 823320673
    .word -102886818, -823320673
    .word -109901095, -879450305
    .word 109901095, 879450305
    .word 66429461, 531581689
    .word -66429461, -531581689
    .word -74767754, -598306360
    .word 74767754, 598306360
    .word -132164132, -1057603532
    .word 132164132, 1057603532
    .word 88127483, 705213554
    .word -88127483, -705213554
    .word 39511673, 316180224
    .word -39511673, -316180224
    .word -73891695, -591295962
    .word 73891695, 591295962
    .word 9520717, 76186661
    .word -9520717, -76186661
    .word -56611881, -453019472
    .word 56611881, 453019472
    .word -92106720, -737056196
    .word 92106720, 737056196
    .word 63535012, 508419736
    .word -63535012, -508419736
    .word 70826107, 566764520
    .word -70826107, -566764520
    .word 15365303, 122956194
    .word -15365303, -122956194
    .word -74587161, -596861219
    .word 74587161, 596861219
    .word -110438365, -883749646
    .word 110438365, 883749646
    .word 51067937, 408655735
    .word -51067937, -408655735
    .word 67715314, 541871339
    .word -67715314, -541871339
    .word 118147258, 945437733
    .word -118147258, -945437733
    .word -127973226, -1024067073
    .word 127973226, 1024067073
    .word 13596686, 108803371
    .word -13596686, -108803371
    .word -63128252, -505164762
    .word 63128252, 505164762
    .word -97187925, -777717003
    .word 97187925, 777717003
    .word -21515166, -172168615
    .word 21515166, 172168615
    .word -102375674, -819230397
    .word 102375674, 819230397
    .word 125651229, 1005485993
    .word -125651229, -1005485993
    .word -55918284, -447469171
    .word 55918284, 447469171
    .word -42065154, -336613684
    .word 42065154, 336613684
    .word 92708973, 741875543
    .word -92708973, -741875543
    .word 86686419, 693681875
    .word -86686419, -693681875
    .word 38966950, 311821243
    .word -38966950, -311821243
    .word -124377663, -995294666
    .word 124377663, 995294666
    .word 98985216, 792099282
    .word -98985216, -792099282
    .word 92317976, 738746708
    .word -92317976, -738746708
    .word 55462950, 443825499
    .word -55462950, -443825499
    .word 106928693, 855664556
    .word -106928693, -855664556
    .word -67254375, -538182814
    .word 67254375, 538182814
    .word 93764011, 750318166
    .word -93764011, -750318166
    .word 27021900, 216234590
    .word -27021900, -216234590
    .word -10491136, -83952146
    .word 10491136, 83952146
    .word 123038553, 984578843
    .word -123038553, -984578843
    .word -91572514, -732781374
    .word 91572514, 732781374
    .word -55413909, -443433063
    .word 55413909, 443433063
    .word -115610341, -925136821
    .word 115610341, 925136821
    .word 66259732, 530223484
    .word -66259732, -530223484
    .word -22317756, -178591099
    .word 22317756, 178591099
    .word 95419867, 763568654
    .word -95419867, -763568654
    .word 102518035, 820369598
    .word -102518035, -820369598
    .word 114945544, 919816984
    .word -114945544, -919816984
    .word -45944037, -367653274
    .word 45944037, 367653274
    .word 2724105, 21798827
    .word -2724105, -21798827
    .word 36322876, 290662840
    .word -36322876, -290662840
    .word 88821917, 710770552
    .word -88821917, -710770552
    .word -76743979, -614120503
    .word 76743979, 614120503
    .word -103003154, -824251616
    .word 103003154, 824251616
    .word 108437464, 867738040
    .word -108437464, -867738040
    .word 29921580, 239438403
    .word -29921580, -239438403
    .word 103903783, 831458628
    .word -103903783, -831458628
    .word 108101327, 865048205
    .word -108101327, -865048205
    .word -15736747, -125928563
    .word 15736747, 125928563
    .word -83793240, -670530084
    .word 83793240, 670530084
    .word -72682071, -581616312
    .word 72682071, 581616312
    .word -75049144, -600558098
    .word 75049144, 600558098
    .word -39921512, -319459837
    .word 39921512, 319459837
    .word 4418993, 35361656
    .word -4418993, -35361656
    .word 93613712, 749115444
    .word -93613712, -749115444
    .word 117471452, 940029799
    .word -117471452, -940029799
    .word -73947968, -591746270
    .word 73947968, 591746270
    .word -60782569, -486394142
    .word 60782569, 486394142
    .word 25222372, 201834411
    .word -25222372, -201834411
    .word -87560843, -700679189
    .word 87560843, 700679189
    .word 51202908, 409735800
    .word -51202908, -409735800
    .word 119749577, 958259806
    .word -119749577, -958259806
    .word 115627430, 925273571
    .word -115627430, -925273571
    .word 115853220, 927080387
    .word -115853220, -927080387
    .word -127801520, -1022693047
    .word 127801520, 1022693047
    .word -4004551, -32045209
    .word 4004551, 32045209
    .word 92142969, 737346267
    .word -92142969, -737346267
    .word 103195544, 825791159
    .word -103195544, -825791159
    .word 23951689, 191666154
    .word -23951689, -191666154
    .word -49156688, -393361543
    .word 49156688, 393361543
    .word 68608212, 549016486
    .word -68608212, -549016486
    .word -19030134, -152282897
    .word 19030134, 152282897
    .word 64102303, 512959311
    .word -64102303, -512959311
    .word -79164149, -633487182
    .word 79164149, 633487182
    .word 75583593, 604834865
    .word -75583593, -604834865
    .word -51494956, -412072826
    .word 51494956, 412072826
    .word -107770128, -862397885
    .word 107770128, 862397885
    .word -89254573, -714232751
    .word 89254573, 714232751
    .word -96190084, -769732082
    .word 96190084, 769732082
    .word -39566197, -316616536
    .word 39566197, 316616536
    .word 4454410, 35645070
    .word -4454410, -35645070
    .word -118154191, -945493212
    .word 118154191, 945493212
    .word 43095635, 344859797
    .word -43095635, -344859797
    .word 4134539, 33085399
    .word -4134539, -33085399
    .word 111022075, 888420609
    .word -111022075, -888420609
    .word -95911404, -767502030
    .word 95911404, 767502030
    .word -1706650, -13656951
    .word 1706650, 13656951
    .word -81349204, -650972424
    .word 81349204, 650972424
    .word 62563710, 500647185
    .word -62563710, -500647185
    .word 55727567, 445943016
    .word -55727567, -445943016
    .word -7754776, -62055252
    .word 7754776, 62055252
    .word -5372370, -42990768
    .word 5372370, 42990768
    .word 90226001, 722006310
    .word -90226001, -722006310
    .word -20811325, -166536340
    .word 20811325, 166536340
    .word -14940772, -119559013
    .word 14940772, 119559013
    .word -64134454, -513216589
    .word 64134454, 513216589
    .word -131504992, -1052328963
    .word 131504992, 1052328963
    .word -121932161, -975725275
    .word 121932161, 975725275
    .word 115697307, 925832740
    .word -115697307, -925832740
    .word -68134589, -545226461
    .word 68134589, 545226461
    .word -33954732, -271712483
    .word 33954732, 271712483
    .word -82981608, -664035244
    .word 82981608, 664035244
    .word -67711882, -541843876
    .word 67711882, 541843876
    .word -9552730, -76442835
    .word 9552730, 76442835
    .word -13762479, -110130080
    .word 13762479, 110130080
    .word -42722607, -341874753
    .word 42722607, 341874753
    .word -27713420, -221768270
    .word 27713420, 221768270
    .word 109808184, 878706813
    .word -109808184, -878706813
    .word -48497404, -388085822
    .word 48497404, 388085822
    .word 83304427, 666618506
    .word -83304427, -666618506
    .word 47752774, 382127145
    .word -47752774, -382127145
    .word -52252226, -418132650
    .word 52252226, 418132650
    .word -104393257, -835375496
    .word 104393257, 835375496
    .word -43267870, -346238056
    .word 43267870, 346238056
    .word -102925652, -823631430
    .word 102925652, 823631430
    .word 25037710, 200356709
    .word -25037710, -200356709
    .word -129234257, -1034158092
    .word 129234257, 1034158092
    .word -7691513, -61549009
    .word 7691513, 61549009
    .word -15515676, -124159509
    .word 15515676, 124159509
    .word 117346700, 939031509
    .word -117346700, -939031509
    .word -25432642, -203517033
    .word 25432642, 203517033
    .word 126072923, 1008860472
    .word -126072923, -1008860472
    .word -11944039, -95578563
    .word 11944039, 95578563
    .word 34062287, 272573159
    .word -34062287, -272573159
    .word -3587154, -28705116
    .word 3587154, 28705116
    .word -59388715, -475240247
    .word 59388715, 475240247
    .word -3270975, -26174989
    .word 3270975, 26174989
    .word -114464630, -915968615
    .word 114464630, 915968615
    .word -40346014, -322856786
    .word 40346014, 322856786
    .word -65096108, -520911935
    .word 65096108, 520911935
    .word -22520666, -180214825
    .word 22520666, 180214825
    .word 61038907, 488445410
    .word -61038907, -488445410
    .word 119108456, 953129429
    .word -119108456, -953129429
    .word -69051764, -552565877
    .word 69051764, 552565877
    .word 12510248, 100109480
    .word -12510248, -100109480
    .word 82178728, 657610440
    .word -82178728, -657610440
    .word 10257185, 82080024
    .word -10257185, -82080024
    .word -118091437, -944991042
    .word 118091437, 944991042
    .word -17525989, -140246431
    .word 17525989, 140246431
    .word -125111089, -1001163686
    .word 125111089, 1001163686
    .word -88798199, -710580756
    .word 88798199, 710580756
    .word 3878254, 31034556
    .word -3878254, -31034556
    .word -24918322, -199401342
    .word 24918322, 199401342
    .word -12860286, -102910553
    .word 12860286, 102910553
    .word 117938043, 943763553
    .word -117938043, -943763553
    .word 24497606, 196034690
    .word -24497606, -196034690
    .word 19853723, 158873419
    .word -19853723, -158873419
    .word -52795642, -422481172
    .word 52795642, 422481172
    .word 107729687, 862074269
    .word -107729687, -862074269
    .word -109792801, -878583715
    .word 109792801, 878583715
    .word 43207719, 345756716
    .word -43207719, -345756716
    .word -25791805, -206391126
    .word 25791805, 206391126
    .word 128902553, 1031503731
    .word -128902553, -1031503731
    .word 121124244, 969260164
    .word -121124244, -969260164
    .word -99649807, -797417470
    .word 99649807, 797417470
    .word 86195465, 689753164
    .word -86195465, -689753164
    .word 100397153, 803397881
    .word -100397153, -803397881
    .word 128942751, 1031825403
    .word -128942751, -1031825403
    .word -35953266, -287705148
    .word 35953266, 287705148
    .word -93748220, -750191804
    .word 93748220, 750191804
    .word -18080430, -144683178
    .word 18080430, 144683178
    .word 132098104, 1057075162
    .word -132098104, -1057075162
    .word 132686605, 1061784464
    .word -132686605, -1061784464
    .word -74507942, -596227292
    .word 74507942, 596227292
    .word 75956628, 607819964
    .word -75956628, -607819964
    .word -50214735, -401828244
    .word 50214735, 401828244
    .word 21823146, 174633132
    .word -21823146, -174633132
    .word 44958194, 359764363
    .word -44958194, -359764363
    .word -96474984, -772011909
    .word 96474984, 772011909
    .word -49626684, -397122543
    .word 49626684, 397122543
    .word 4794946, 38370107
    .word -4794946, -38370107
    .word -83819223, -670738005
    .word 83819223, 670738005
    .word 133053517, 1064720566
    .word -133053517, -1064720566
    .word -134000090, -1072295231
    .word 134000090, 1072295231
    .word -17807350, -142497938
    .word 17807350, 142497938
    .word -61449564, -491731568
    .word 61449564, 491731568
    .word 106991417, 856166486
    .word -106991417, -856166486
    .word -14152688, -113252609
    .word 14152688, 113252609
    .word 44834538, 358774843
    .word -44834538, -358774843
    .word -95266637, -762342477
    .word 95266637, 762342477
    .word -93434602, -747682170
    .word 93434602, 747682170
    .word -104334551, -834905719
    .word 104334551, 834905719
    .word 9037396, 72319031
    .word -9037396, -72319031
    .word 118237642, 946161003
    .word -118237642, -946161003
    .word 3118742, 24956790
    .word -3118742, -24956790
    .word -24205183, -193694663
    .word 24205183, 193694663
    .word -71927331, -575576733
    .word 71927331, 575576733
    .word 9228829, 73850915
    .word -9228829, -73850915
    .word 49777014, 398325514
    .word -49777014, -398325514
    .word -113429154, -907682531
    .word 113429154, 907682531
    .word 94082674, 752868171
    .word -94082674, -752868171
    .word 1188293, 9508956
    .word -1188293, -9508956
    .word 118637514, 949360858
    .word -118637514, -949360858
    .word -127054605, -1016716086
    .word 127054605, 1016716086
    .word -26837670, -214760345
    .word 26837670, 214760345
    .word 103612677, 829129140
    .word -103612677, -829129140
    .word -42778835, -342324701
    .word 42778835, 342324701
    .word 23108841, 184921518
    .word -23108841, -184921518
    .word -118191583, -945792430
    .word 118191583, 945792430
    .word -124234445, -994148607
    .word 124234445, 994148607
    .word -35093625, -280826130
    .word 35093625, 280826130
    .word 121332539, 970926981
    .word -121332539, -970926981
    .word 105024062, 840423322
    .word -105024062, -840423322
    .word 94157614, 753467855
    .word -94157614, -753467855
    .word -33271262, -266243221
    .word 33271262, 266243221
    .word 115806614, 926707436
    .word -115806614, -926707436
    .word -37440707, -299607945
    .word 37440707, 299607945
    .word -41814363, -334606805
    .word 41814363, 334606805
    .word 71490907, 572084382
    .word -71490907, -572084382
    .word -32232612, -257931738
    .word 32232612, 257931738
    .word -64864388, -519057666
    .word 64864388, 519057666
    .word -88883151, -711260559
    .word 88883151, 711260559
    .word -1760332, -14086525
    .word 1760332, 14086525
    .word -131550195, -1052690686
    .word 131550195, 1052690686
    .word -43660371, -349378926
    .word 43660371, 349378926
    .word -71866863, -575092856
    .word 71866863, 575092856
    .word -33746267, -270044305
    .word 33746267, 270044305
    .word 118100191, 945061093
    .word -118100191, -945061093
    .word -100466474, -803952601
    .word 100466474, 803952601
    .word 125015397, 1000397940
    .word -125015397, -1000397940
    .word -82581591, -660834229
    .word 82581591, 660834229
    .word -114248694, -914240652
    .word 114248694, 914240652
    .word -129863659, -1039194691
    .word 129863659, 1039194691
    .word -61566350, -492666113
    .word 61566350, 492666113
    .word 84922566, 679567174
    .word -84922566, -679567174
    .word 17607089, 140895410
    .word -17607089, -140895410
    .word 47088684, 376812965
    .word -47088684, -376812965
    .word 123648148, 989456943
    .word -123648148, -989456943
    .word 31055296, 248510623
    .word -31055296, -248510623
    .word -40792703, -326431280
    .word 40792703, 326431280
    .word 8635912, 69106276
    .word -8635912, -69106276
    .word 53850811, 430924843
    .word -53850811, -430924843
    .word 10035745, 80308017
    .word -10035745, -80308017
    .word 49139977, 393227818
    .word -49139977, -393227818
    .word -40636505, -325181353
    .word 40636505, 325181353
    .word -30541095, -244395884
    .word 30541095, 244395884
    .word -24766883, -198189498
    .word 24766883, 198189498
    .word -17122240, -137015552
    .word 17122240, 137015552
    .word -72469413, -579914580
    .word 72469413, 579914580
    .word -59093787, -472880175
    .word 59093787, 472880175
    .word -119550011, -956662840
    .word 119550011, 956662840
    .word 125462946, 1003979315
    .word -125462946, -1003979315
    .word 32808022, 262536283
    .word -32808022, -262536283
    .word -11966145, -95755460
    .word 11966145, 95755460
    .word -106591150, -852963470
    .word 106591150, 852963470
    .word 92796018, 742572095
    .word -92796018, -742572095
    .word -42457037, -339749610
    .word 42457037, 339749610
    .word 61521619, 492308167
    .word -61521619, -492308167
    .word -87614489, -701108475
    .word 87614489, 701108475
    .word -114810777, -918738552
    .word 114810777, 918738552
    .word 38557751, 308546752
    .word -38557751, -308546752
    .word -58643356, -469275737
    .word 58643356, 469275737
    .word 62205055, 497777157
    .word -62205055, -497777157
    .word -114363800, -915161753
    .word 114363800, 915161753
    .word 103901464, 831440071
    .word -103901464, -831440071
    .word 12204215, 97660543
    .word -12204215, -97660543
    .word -114434451, -915727117
    .word 114434451, 915727117
    .word 124256415, 994324416
    .word -124256415, -994324416
    .word -91996601, -736175002
    .word 91996601, 736175002
    .word 25955374, 207700038
    .word -25955374, -207700038
    .word 43490370, 348018545
    .word -43490370, -348018545
    .word -15386430, -123125257
    .word 15386430, 123125257
    .word 93390523, 747329441
    .word -93390523, -747329441
    .word 83452831, 667806064
    .word -83452831, -667806064
    .word 62473241, 499923234
    .word -62473241, -499923234
    .word 31347133, 250845960
    .word -31347133, -250845960
    .word -35573700, -284667785
    .word 35573700, 284667785
    .word 55618658, 445071505
    .word -55618658, -445071505
    .word -3101961, -24822506
    .word 3101961, 24822506
    .word 116780293, 934499008
    .word -116780293, -934499008
    .word 76194566, 609723991
    .word -76194566, -609723991
    .word -121511616, -972359991
    .word 121511616, 972359991
    .word -69125183, -553153390
    .word 69125183, 553153390
    .word -42459788, -339771624
    .word 42459788, 339771624
    .word -21963995, -175760233
    .word 21963995, 175760233
    .word -111680447, -893689032
    .word 111680447, 893689032
    .word 99075374, 792820744
    .word -99075374, -792820744
    .word 85267876, 682330413
    .word -85267876, -682330413
    .word -109335470, -874924062
    .word 109335470, 874924062
    .word 9838560, 78730104
    .word -9838560, -78730104
    .word 11651548, 93237992
    .word -11651548, -93237992
    .word -92409798, -739481486
    .word 92409798, 739481486
    .word 104810318, 838712900
    .word -104810318, -838712900
    .word -33312559, -266573688
    .word 33312559, 266573688
    .word -130443821, -1043837263
    .word 130443821, 1043837263
    .word -113509302, -908323891
    .word 113509302, 908323891
    .word -122923463, -983657870
    .word 122923463, 983657870
    .word 71117396, 569095473
    .word -71117396, -569095473
    .word 72383578, 579227711
    .word -72383578, -579227711
    .word -113099766, -905046703
    .word 113099766, 905046703
    .word 5171162, 41380661
    .word -5171162, -41380661
    .word 28963532, 231771913
    .word -28963532, -231771913
    .word -87155725, -697437354
    .word 87155725, 697437354
    .word -47548096, -380489271
    .word 47548096, 380489271
    .word 9049831, 72418538
    .word -9049831, -72418538
    .word -81320166, -650740057
    .word 81320166, 650740057
    .word 26532641, 212319442
    .word -26532641, -212319442
    .word 22507946, 180113037
    .word -22507946, -180113037
    .word 68094284, 544903932
    .word -68094284, -544903932
    .word -28321381, -226633294
    .word 28321381, 226633294
    .word 72441362, 579690110
    .word -72441362, -579690110
    .word -2604742, -20843661
    .word 2604742, 20843661
    .word -21490272, -171969408
    .word 21490272, 171969408
    .word 8517750, 68160721
    .word -8517750, -68160721
    .word 3426420, 27418891
    .word -3426420, -27418891
    .word 99233926, 794089508
    .word -99233926, -794089508
    .word -29142254, -233202082
    .word 29142254, 233202082
    .word -34173941, -273466637
    .word 34173941, 273466637
    .word -117451873, -939873124
    .word 117451873, 939873124
    .word -63884272, -511214583
    .word 63884272, 511214583
    .word 106652847, 853457182
    .word -106652847, -853457182
    .word -92327991, -738826850
    .word 92327991, 738826850
    .word 57856176, 462976567
    .word -57856176, -462976567
    .word 105569641, 844789153
    .word -105569641, -844789153
    .word 69730234, 557995128
    .word -69730234, -557995128
    .word 249684, 1998021
    .word -249684, -1998021
    .word -88788564, -710503655
    .word 88788564, 710503655
    .word -45317496, -362639569
    .word 45317496, 362639569
    .word -69164877, -553471029
    .word 69164877, 553471029
    .word -100649360, -805416091
    .word 100649360, 805416091
    .word 23675865, 189458956
    .word -23675865, -189458956
    .word 94110444, 753090392
    .word -94110444, -753090392
    .word 13373560, 107017873
    .word -13373560, -107017873
    .word 76634100, 613241229
    .word -76634100, -613241229
    .word -70212844, -561857069
    .word 70212844, 561857069
    .word -13111047, -104917192
    .word 13111047, 104917192
    .word -75168718, -601514953
    .word 75168718, 601514953
    .word 58711218, 469818782
    .word -58711218, -469818782
    .word 27575147, 220661782
    .word -27575147, -220661782
    .word 82365050, 659101425
    .word -82365050, -659101425
    .word 37740619, 302007900
    .word -37740619, -302007900
    .word -126412629, -1011578867
    .word 126412629, 1011578867
    .word -79383144, -635239623
    .word 79383144, 635239623
    .word 107028868, 856466176
    .word -107028868, -856466176
    .word -60479394, -483968076
    .word 60479394, 483968076
    .word -20895531, -167210173
    .word 20895531, 167210173
    .word 112999660, 904245635
    .word -112999660, -904245635
    .word -15096732, -120807036
    .word 15096732, 120807036
    .word 65630710, 525189926
    .word -65630710, -525189926
    .word -59623995, -477123004
    .word 59623995, 477123004
    .word 77145261, 617331641
    .word -77145261, -617331641
    .word 38948355, 311672442
    .word -38948355, -311672442
    .word -111110016, -889124330
    .word 111110016, 889124330
    .word -69212590, -553852838
    .word 69212590, 553852838
    .word 31317122, 250605806
    .word -31317122, -250605806
    .word 44085140, 352778012
    .word -44085140, -352778012
    .word 73840248, 590884273
    .word -73840248, -590884273
    .word -25622486, -205036202
    .word 25622486, 205036202
    .word 87496880, 700167344
    .word -87496880, -700167344
    .word 72194341, 577713400
    .word -72194341, -577713400
    .word -23351077, -186859938
    .word 23351077, 186859938
    .word -129439467, -1035800223
    .word 129439467, 1035800223
    .word 30820531, 246631987
    .word -30820531, -246631987
    .word 51729786, 413951982
    .word -51729786, -413951982
    .word 6748672, 54004208
    .word -6748672, -54004208
    .word 69885688, 559239102
    .word -69885688, -559239102
    .word 53058120, 424581573
    .word -53058120, -424581573
    .word -115473913, -924045097
    .word 115473913, 924045097
    .word -13078882, -104659801
    .word 13078882, 104659801
    .word 91264176, 730313992
    .word -91264176, -730313992
    .word -106356238, -851083658
    .word 106356238, 851083658
    .word 121936012, 975756092
    .word -121936012, -975756092
    .word 12928835, 103459096
    .word -12928835, -103459096
    .word -30586919, -244762577
    .word 30586919, 244762577
    .word -53652220, -429335679
    .word 53652220, 429335679
    .word -86745805, -694157093
    .word 86745805, 694157093
    .word -133756733, -1070347840
    .word 133756733, 1070347840
    .word 75371193, 603135198
    .word -75371193, -603135198
    .word 14522553, 116212342
    .word -14522553, -116212342
    .word 29050970, 232471609
    .word -29050970, -232471609
    .word -73068482, -584708449
    .word 73068482, 584708449
    .word -129908902, -1039556735
    .word 129908902, 1039556735
    .word -25195676, -201620784
    .word 25195676, 201620784
    .word 42366272, 339023290
    .word -42366272, -339023290
    .word -37850921, -302890558
    .word 37850921, 302890558
    .word 88606739, 709048655
    .word -88606739, -709048655
    .word -125462211, -1003973434
    .word 125462211, 1003973434
    .word 130682744, 1045749172
    .word -130682744, -1045749172
    .word 118681442, 949712379
    .word -118681442, -949712379
    .word -30491758, -244001080
    .word 30491758, 244001080
    .word -67603627, -540977598
    .word 67603627, 540977598
    .word -32706276, -261722091
    .word 32706276, 261722091
    .word 55218953, 441872986
    .word -55218953, -441872986
    .word 88786660, 710488419
    .word -88786660, -710488419
    .word 103901716, 831442087
    .word -103901716, -831442087
    .word -112604587, -901084183
    .word 112604587, 901084183
    .word 35343127, 282822695
    .word -35343127, -282822695
    .word -55576850, -444736949
    .word 55576850, 444736949
    .word 74713728, 597874033
    .word -74713728, -597874033
    .word -110322862, -882825368
    .word 110322862, 882825368
    .word 121398556, 971455263
    .word -121398556, -971455263
    .word -131226887, -1050103512
    .word 131226887, 1050103512
    .word -112791601, -902580706
    .word 112791601, 902580706
    .word 110182679, 881703596
    .word -110182679, -881703596
    .word -105572999, -844816025
    .word 105572999, 844816025
    .word -44781064, -358346934
    .word 44781064, 358346934
    .word 96659660, 773489722
    .word -96659660, -773489722
    .word 10087333, 80720834
    .word -10087333, -80720834
    .word 107765432, 862360307
    .word -107765432, -862360307
    .word 110321296, 882812836
    .word -110321296, -882812836
    .word -85760030, -686268727
    .word 85760030, 686268727
    .word 127586637, 1020973511
    .word -127586637, -1020973511
    .word -68446995, -547726396
    .word 68446995, 547726396
    .word 52684402, 421591008
    .word -52684402, -421591008
    .word -102467220, -819962967
    .word 102467220, 819962967
    .word 44084341, 352771618
    .word -44084341, -352771618
    .word 78999693, 632171173
    .word -78999693, -632171173
    .word -92496251, -740173300
    .word 92496251, 740173300
    .word -102718147, -821970934
    .word 102718147, 821970934
    .word 46998758, 376093360
    .word -46998758, -376093360
    .word -121763928, -974379042
    .word 121763928, 974379042
    .word 20884556, 167122349
    .word -20884556, -167122349
    .word -108632593, -869299501
    .word 108632593, 869299501
    .word -59562139, -476628020
    .word 59562139, 476628020
    .word -90194758, -721756298
    .word 90194758, 721756298
    .word -126805089, -1014719409
    .word 126805089, 1014719409
    .word 19807406, 158502781
    .word -19807406, -158502781
    .word 88853504, 711023318
    .word -88853504, -711023318
    .word -7985112, -63898446
    .word 7985112, 63898446
    .word 66661807, 533440968
    .word -66661807, -533440968
    .word -128512987, -1028386347
    .word 128512987, 1028386347
    .word 738122, 5906598
    .word -738122, -5906598
    .word 8423626, 67407522
    .word -8423626, -67407522
    .word -111848160, -895031104
    .word 111848160, 895031104
    .word -131869663, -1055247132
    .word 131869663, 1055247132
    .word -84580165, -676827214
    .word 84580165, 676827214
    .word -85380553, -683232077
    .word 85380553, 683232077
    .word 29106585, 232916652
    .word -29106585, -232916652
    .word 88070172, 704754940
    .word -88070172, -704754940
    .word -51199168, -409705872
    .word 51199168, 409705872
    .word 53873460, 431106085
    .word -53873460, -431106085
    .word 128232309, 1026140306
    .word -128232309, -1026140306
    .word 119808199, 958728911
    .word -119808199, -958728911
    .word 97618090, 781159269
    .word -97618090, -781159269
    .word 68460701, 547836074
    .word -68460701, -547836074
    .word 31917217, 255407885
    .word -31917217, -255407885
    .word 55021010, 440289007
    .word -55021010, -440289007
    .word 65718623, 525893423
    .word -65718623, -525893423
    .word -98155920, -785463091
    .word 98155920, 785463091
    .word -122909538, -983546439
    .word 122909538, 983546439
    .word 95131050, 761257483
    .word -95131050, -761257483
    .word 33287327, 266371776
    .word -33287327, -266371776
    .word 24678781, 197484488
    .word -24678781, -197484488
    .word -59335787, -474816707
    .word 59335787, 474816707
    .word 10977245, 87842086
    .word -10977245, -87842086
    .word -15747292, -126012946
    .word 15747292, 126012946
    .word 35227052, 281893839
    .word -35227052, -281893839
    .word -100468713, -803970518
    .word 100468713, 803970518
    .word 89484279, 716070904
    .word -89484279, -716070904
    .word -5448093, -43596718
    .word 5448093, 43596718
    .word -13616049, -108958318
    .word 13616049, 108958318
    .word 32601470, 260883413
    .word -32601470, -260883413
    .word -125090456, -1000998577
    .word 125090456, 1000998577
    .word 129020480, 1032447406
    .word -129020480, -1032447406
    .word 112033524, 896514424
    .word -112033524, -896514424
    .word -97791158, -782544193
    .word 97791158, 782544193
    .word -7884398, -63092513
    .word 7884398, 63092513
    .word -129978535, -1040113952
    .word 129978535, 1040113952
    .word 60365675, 483058074
    .word -60365675, -483058074
    .word -129995108, -1040246572
    .word 129995108, 1040246572
    .word 130437880, 1043789722
    .word -130437880, -1043789722
    .word -44162698, -353398647
    .word 44162698, 353398647
    .word -52980017, -423956578
    .word 52980017, 423956578
    .word 35210032, 281757642
    .word -35210032, -281757642
    .word 101133209, 809287947
    .word -101133209, -809287947
    .word -41040167, -328411536
    .word 41040167, 328411536
    .word 109622985, 877224814
    .word -109622985, -877224814
.Lwntt_constants2:
    .word 268271617, 268271617, 268271617, 268271617
    .word 805470209, 805470209, 805470209, 805470209
    .word -76048406, -76048406, -76048406, -76048406
    .word -608758803, -608758803, -608758803, -608758803
    .word 8, 8, 8, 8
    .word 2147483648, 2147483648, 2147483648, 2147483648
    .word 2621424, 2621424, 2621424, 2621424
    .word 20984200, 20984200, 20984200, 20984200
    .word -90976648, -90976648, -90976648, -90976648
    .word -63612891, -63612891, -63612891, -63612891
    .word -509213926, -509213926, -509213926, -509213926
    .word -63510280, -63510280, -63510280, -63510280
.Lwntt_f2_1024:
    .word 1, 8
    .word -132302883, -1059069465
    .word -16639045, -133193654
    .word -73504928, -588398552
    .word -99861677, -799381317
    .word -106818942, -855073428
    .word -98069413, -785034448
    .word -6380775, -51077375
    .word -49928339, -399670650
    .word -99697577, -798067715
    .word -56227049, -450091104
    .word -96836087, -775161814
    .word 131649596, 1053839977
    .word 20600406, 164903897
    .word 47646620, 381405750
    .word 99131864, 793539247
    .word -117892436, -943715483
    .word -93597124, -749234286
    .word -75494166, -604322175
    .word 122900818, 983807008
    .word 98216542, 786212199
    .word -64234229, -514187665
    .word -57618341, -461228238
    .word -41429631, -331639463
    .word -60800045, -486697415
    .word 88857280, 711292376
    .word 2605472, 20856506
    .word 133014119, 1064762828
    .word 127452960, 1020246385
    .word 51536029, 412540025
    .word -88018073, -704574620
    .word 65988537, 528230700
    .word 69885033, 559421706
    .word 129776307, 1038844513
    .word -104286389, -834800631
    .word 113251246, 906563287
    .word 31070849, 248718597
    .word 108816479, 871063484
    .word -70590718, -565070634
    .word -126206409, -1010267887
    .word 48352741, 387058168
    .word 89902633, 719660307
    .word -73248749, -586347868
    .word 115966046, 928294951
    .word -113005484, -904595990
    .word 4320939, 34588623
    .word -89535838, -716724155
    .word -41650489, -333407406
    .word -55190071, -441790214
    .word -97823393, -783065086
    .word -34637442, -277268766
    .word -31175436, -249555804
    .word -128925401, -1032033107
    .word 20410654, 163384954
    .word -73617224, -589297468
    .word 102538231, 820806826
    .word -120434027, -964060628
    .word 30213419, 241854968
    .word 38637400, 309287973
    .word 61171572, 489671446
    .word -115044796, -920920450
    .word -74206656, -594015804
    .word 47396574, 379404161
    .word -8635873, -69129177
    .word 52517198, 420394171
    .word -37122723, -297163157
    .word 20097467, 160877927
    .word 113340396, 907276923
    .word 58964421, 472003454
    .word 11725122, 93858262
    .word 35866541, 287107563
    .word 67170803, 537694605
    .word -22737910, -182014372
    .word -94539904, -756781132
    .word 84759658, 678491380
    .word -101058157, -808959002
    .word -45052207, -360637770
    .word 18066234, 144618139
    .word -46056828, -368679647
    .word -95139222, -761578604
    .word -116485153, -932450343
    .word 53837646, 430964206
    .word -100840673, -807218068
    .word -64705627, -517961152
    .word 7845167, 62799666
    .word 113839050, 911268591
    .word 53197579, 425840543
    .word -10049732, -80446957
    .word -76012895, -608474541
    .word -48236032, -386123926
    .word -117615011, -941494727
    .word -103090310, -825226155
    .word -12839572, -102779307
    .word -119598178, -957369753
    .word 114090790, 913283741
    .word 46681709, 373681748
    .word 69789806, 558659425
    .word 96466577, 772203929
    .word -30118176, -241092558
    .word 23999138, 192110358
    .word -133292888, -1066994342
    .word 101304524, 810931142
    .word -17858354, -142954084
    .word 128913628, 1031938866
    .word -3577397, -28636654
    .word 126813599, 1015128373
    .word 95014288, 760578521
    .word -42539963, -340527544
    .word -108149749, -865726386
    .word -108477719, -868351749
    .word -56360257, -451157419
    .word -130004621, -1040672140
    .word 125456302, 1004263366
    .word 87572164, 701005169
    .word -94484126, -756334635
    .word 110192120, 882075333
    .word 26084653, 208804667
    .word -7803580, -62466766
    .word 57030299, 456521029
    .word 119609866, 957463314
    .word 115684711, 926042896
    .word -26917344, -215470264
    .word 78600981, 629191874
    .word -29941786, -239680577
    .word 66429598, 531761343
    .word 65321159, 522888416
    .word -133967403, -1072393757
    .word 95307836, 762928340
    .word 124482626, 996469201
    .word -45200690, -361826360
    .word 21344664, 170861597
    .word 55940954, 447800946
    .word 42890591, 343334281
    .word 4357631, 34882338
    .word 96262358, 770569179
    .word 24710663, 197806034
    .word 104829071, 839144738
    .word 99540726, 796812141
    .word 13067064, 104600355
    .word -66878411, -535354040
    .word -51200060, -409850631
    .word 76668559, 613723057
    .word -25343096, -202868588
    .word 28391053, 227267136
    .word 27428934, 219565483
    .word 18454149, 147723355
    .word -80682354, -645853027
    .word -15175377, -121477159
    .word 4725806, 37829537
    .word 96355757, 771316828
    .word -73308017, -586822302
    .word 132142397, 1057784793
    .word -116550516, -932973566
    .word 31605180, 252995855
    .word -96077656, -769090661
    .word -38485616, -308072960
    .word -50074309, -400839123
    .word 83240954, 666334328
    .word 82222900, 658184922
    .word -105817842, -847059737
    .word 134059974, 1073134777
    .word -101359128, -811368241
    .word -1892507, -15149302
    .word 61804390, 494737082
    .word 55003972, 440300512
    .word 99581784, 797140805
    .word -115002134, -920578945
    .word 55020478, 440432641
    .word 39157366, 313450242
    .word -48943096, -391783892
    .word -93069016, -745006841
    .word -16868348, -135029199
    .word -121332824, -971255396
    .word -75863016, -607274777
    .word 92804983, 742893287
    .word -108088934, -865239569
    .word -105970300, -848280146
    .word -39342608, -314933083
    .word -122246870, -978572229
    .word -97836424, -783169398
    .word 90820089, 727004438
    .word 28753423, 230167866
    .word -15881323, -127128176
    .word -67690426, -541854127
    .word 90866982, 727379811
    .word -924354, -7399348
    .word 131515345, 1052765313
    .word 87727703, 702250241
    .word -41677844, -333626380
    .word 106061064, 849006701
    .word 74590150, 597085630
    .word -3101417, -24826489
    .word -124877012, -999626216
    .word -111219355, -890298232
    .word -6966731, -55767886
    .word 95931851, 767923508
    .word 121449429, 972188805
    .word 125798003, 1006998643
    .word 119958553, 960254513
    .word 75851027, 607178806
    .word 64659600, 517592712
    .word -483609, -3871235
    .word 84290247, 674733798
    .word -15238510, -121982532
    .word 45842950, 366967578
    .word 17531570, 140338215
    .word -49119459, -393195658
    .word 48125321, 385237697
    .word -128193376, -1026173331
    .word 7207366, 57694141
    .word 65693302, 525867378
    .word -104159279, -833783130
    .word -31623622, -253143482
    .word 95489327, 764381154
    .word -6976342, -55844821
    .word 51475784, 412057771
    .word -118844425, -951336046
    .word -45778167, -366448997
    .word 14690574, 117596367
    .word 37224330, 297976509
    .word -96674195, -773865887
    .word -109055377, -872975835
    .word 7633563, 61105800
    .word -88041887, -704765248
    .word -123297366, -986981330
    .word 74924354, 599760895
    .word 103830774, 831153485
    .word 42076601, 336818384
    .word -120207977, -962251124
    .word -116625571, -933574373
    .word -49414510, -395557508
    .word -56932316, -455736686
    .word -131918181, -1055989969
    .word 95657180, 765724798
    .word 81658719, 653668717
    .word 113659986, 909835204
    .word -61586562, -492993393
    .word 19325746, 154700389
    .word 68341243, 547063843
    .word -61536839, -492595367
    .word 79666411, 637720519
    .word 74773536, 598553614
    .word -14561775, -116565345
    .word 96859993, 775353179
    .word -42006164, -336254544
    .word 53197835, 425842592
    .word -77364038, -619290286
    .word -43262543, -346311715
    .word -86484410, -692297822
    .word 71870909, 575318416
    .word -85034528, -680691683
    .word 98922698, 791864897
    .word 124824741, 999207792
    .word -58797995, -470671233
    .word 9905612, 79293292
    .word -105939037, -848029889
    .word -12582931, -100724925
    .word -130045342, -1040998107
    .word -67729266, -542165037
    .word -7980933, -63886457
    .word -6741907, -53968195
    .word 116370751, 931534568
    .word 44223797, 354006443
    .word -14527469, -116290730
    .word -66627799, -533347920
    .word 20917042, 167438532
    .word -121933950, -976067341
    .word -103506110, -828554586
    .word 16401425, 131291534
    .word -61417991, -491644002
    .word 82643231, 661549623
    .word -12357717, -98922113
    .word 68691269, 549865761
    .word 72607977, 581218561
    .word -110165306, -881860690
    .word 28273793, 226328483
    .word -15849979, -126877271
    .word -26599592, -212926695
    .word 76663950, 613686162
    .word -22740790, -182037426
    .word -7933004, -63502791
    .word -15410185, -123356771
    .word -73171330, -585728138
    .word -30595871, -244916452
    .word -50925505, -407652850
    .word -96160089, -769750528
    .word 39022822, 312373232
    .word -116455545, -932213334
    .word 132229216, 1058479769
    .word 65275396, 522522088
    .word 89014870, 712553866
    .word -75196492, -601939328
    .word 72697127, 581932197
    .word -82271734, -658575832
    .word -68817564, -550876738
    .word 90607280, 725300926
    .word -101493997, -812447852
    .word 5573299, 44613622
    .word 61088290, 489004783
    .word -118196214, -946147191
    .word 35837229, 286872924
    .word -5218053, -41769918
    .word -16850576, -134886936
    .word -7446495, -59608342
    .word 118622795, 949561923
    .word -22272260, -178286897
    .word 35205494, 281815958
    .word 66025985, 528530467
    .word 31745205, 254116740
    .word -42486179, -340097009
    .word 18231904, 145944309
    .word -68759687, -550413440
    .word 73411920, 587654033
    .word -24396432, -195290651
    .word 12157829, 97322032
    .word 10525209, 84253096
    .word 109583034, 877199669
    .word -104978103, -840337722
    .word 104683881, 837982509
    .word 102531445, 820752505
    .word 50099529, 401041007
    .word 422032, 3378318
    .word 126142805, 1009758744
    .word 68407152, 547591437
    .word -111613518, -893453461
    .word 111219802, 890301810
    .word -112666230, -901880301
    .word -21979690, -175944908
    .word 19256646, 154147251
    .word 37392417, 299322027
    .word -115677801, -925987583
    .word 83666550, 669741175
    .word 34121762, 273140807
    .word -50939713, -407766583
    .word -116018744, -928716792
    .word 99279605, 794721897
    .word 128428115, 1028052390
    .word 78353719, 627212570
    .word -132005654, -1056690181
    .word 56456076, 451924439
    .word -92951838, -744068845
    .word -123889326, -991719902
    .word -53235478, -426143920
    .word -107780798, -862772976
    .word -27392217, -219271568
    .word 79031376, 632637137
    .word -661002, -5291246
    .word -52798979, -422649795
    .word 110540941, 884867605
    .word -36408631, -291446932
    .word 314270, 2515695
    .word 54335186, 434946957
    .word -2313586, -18519992
    .word -61325924, -490907016
    .word -42387662, -339308392
    .word -88380662, -707477103
    .word 110295535, 882903158
    .word 44177825, 353638442
    .word -40490817, -324124365
    .word 21168874, 169454418
    .word 40179326, 321630915
    .word 55170990, 441637472
    .word 133217946, 1066394440
    .word -109339441, -875249735
    .word 54692928, 437810641
    .word 56288687, 450584509
    .word 132347299, 1059425010
    .word -126713515, -1014327212
    .word 121987043, 976492344
    .word -97713098, -782182187
    .word -14782829, -118334857
    .word 11488186, 91961617
    .word 81578196, 653024140
    .word -63746509, -510283522
    .word 15778675, 126306491
    .word -20042781, -160440172
    .word 56710356, 453959921
    .word -4454427, -35657179
    .word 79691398, 637920537
    .word 133772306, 1070832028
    .word 46627160, 373245089
    .word 16714039, 133793973
    .word -91419646, -731803823
    .word 2611614, 20905672
    .word 123434626, 988080081
    .word -126346970, -1011393062
    .word 85399664, 683614555
    .word 98749872, 790481445
    .word -91849662, -735246052
    .word -2669448, -21368626
    .word 106712339, 854220083
    .word -129686296, -1038123985
    .word -33436694, -267656916
    .word -49893030, -399388006
    .word 99745014, 798447443
    .word -49425724, -395647274
    .word 45555636, 364667662
    .word 9558634, 76515773
    .word -18759269, -150165805
    .word -103496378, -828476683
    .word -119765948, -958712732
    .word 43452737, 347834196
    .word -55185143, -441750766
    .word 81870110, 655360878
    .word 59263600, 474398348
    .word -96777670, -774694193
    .word 31147538, 249332484
    .word -34422968, -275551927
    .word 65769346, 526476102
    .word 45858220, 367089812
    .word 106055787, 848964460
    .word -74115310, -593284590
    .word 76320289, 610935195
    .word 108141479, 865660186
    .word -26605614, -212974901
    .word 37922886, 303568370
    .word 112275059, 898749022
    .word -9424638, -75443151
    .word -113356605, -907406674
    .word -124840172, -999331316
    .word 77580198, 621020623
    .word 11260314, 90137527
    .word 108086329, 865218716
    .word 25952670, 207748159
    .word -75947121, -607948028
    .word 56649772, 453474953
    .word 14036519, 112360731
    .word -25143008, -201266907
    .word 47488058, 380136479
    .word 4959944, 39703785
    .word 19279276, 154328402
    .word -65604153, -525153750
    .word -3915883, -31346196
    .word -48828690, -390868085
    .word 84472860, 676195595
    .word 31943614, 255704981
    .word -15747493, -126056883
    .word 32471301, 259929055
    .word -58104268, -465118028
    .word 86485179, 692303978
    .word 130426524, 1044049425
    .word -101625078, -813497140
    .word -18901143, -151301491
    .word 75499725, 604366674
    .word 6146399, 49201222
    .word -40959832, -327878776
    .word 28012168, 224234205
    .word -19468529, -155843351
    .word -79980526, -640234974
    .word 20858922, 166973288
    .word 120539556, 964905376
    .word 106881622, 855575174
    .word -102683940, -821973210
    .word 111087071, 889239313
    .word 57791657, 462615612
    .word 83151061, 665614745
    .word -100312042, -802986437
    .word 13589568, 108782939
    .word -85645649, -685583636
    .word 127794996, 1022984344
    .word 27273418, 218320596
    .word -126330655, -1011262462
    .word 77293901, 618728848
    .word 123607101, 989460723
    .word 117649625, 941771808
    .word -32399662, -259355593
    .word 48097641, 385016122
    .word 108036014, 864815951
    .word -46393423, -371374051
    .word 110157014, 881794313
    .word 64590130, 517036612
    .word 95199981, 762064973
    .word 16348744, 130869828
    .word 90151672, 721653836
    .word -67471480, -540101490
    .word 68234473, 546209162
    .word 75287936, 602671327
    .word -132418330, -1059993605
    .word -90219239, -722194702
    .word 29545467, 236508088
    .word 124043812, 992956545
    .word -80263281, -642498396
    .word -81362595, -651298278
    .word -53910415, -431546714
    .word -82457196, -660060434
    .word -106707906, -854184598
    .word 72760719, 582441244
    .word 47244884, 378189899
    .word -115709756, -926243379
    .word 129880512, 1039678662
    .word 20459843, 163778706
    .word 81027692, 648617418
    .word -127014424, -1016735955
    .word 10516507, 84183437
    .word -12509264, -100135229
    .word 89589924, 717157107
    .word -83239208, -666320351
    .word -101194381, -810049460
    .word 27379908, 219173036
    .word 28440281, 227661201
    .word 119422136, 955960556
    .word -55206410, -441921006
    .word -133707842, -1070316001
    .word 71570792, 572916014
    .word -86186153, -689910309
    .word -116959492, -936247373
    .word -40036210, -320485288
    .word -103846558, -831279834
    .word 361943, 2897312
    .word 112981214, 904401712
    .word 43665598, 349538124
    .word -97897214, -783656015
.Lwntt_f2_512:
    .word 1, 8
    .word -16639045, -133193654
    .word -99861677, -799381317
    .word -98069413, -785034448
    .word -49928339, -399670650
    .word -56227049, -450091104
    .word 131649596, 1053839977
    .word 47646620, 381405750
    .word -117892436, -943715483
    .word -75494166, -604322175
    .word 98216542, 786212199
    .word -57618341, -461228238
    .word -60800045, -486697415
    .word 2605472, 20856506
    .word 127452960, 1020246385
    .word -88018073, -704574620
    .word 69885033, 559421706
    .word -104286389, -834800631
    .word 31070849, 248718597
    .word -70590718, -565070634
    .word 48352741, 387058168
    .word -73248749, -586347868
    .word -113005484, -904595990
    .word -89535838, -716724155
    .word -55190071, -441790214
    .word -34637442, -277268766
    .word -128925401, -1032033107
    .word -73617224, -589297468
    .word -120434027, -964060628
    .word 38637400, 309287973
    .word -115044796, -920920450
    .word 47396574, 379404161
    .word 52517198, 420394171
    .word 20097467, 160877927
    .word 58964421, 472003454
    .word 35866541, 287107563
    .word -22737910, -182014372
    .word 84759658, 678491380
    .word -45052207, -360637770
    .word -46056828, -368679647
    .word -116485153, -932450343
    .word -100840673, -807218068
    .word 7845167, 62799666
    .word 53197579, 425840543
    .word -76012895, -608474541
    .word -117615011, -941494727
    .word -12839572, -102779307
    .word 114090790, 913283741
    .word 69789806, 558659425
    .word -30118176, -241092558
    .word -133292888, -1066994342
    .word -17858354, -142954084
    .word -3577397, -28636654
    .word 95014288, 760578521
    .word -108149749, -865726386
    .word -56360257, -451157419
    .word 125456302, 1004263366
    .word -94484126, -756334635
    .word 26084653, 208804667
    .word 57030299, 456521029
    .word 115684711, 926042896
    .word 78600981, 629191874
    .word 66429598, 531761343
    .word -133967403, -1072393757
    .word 124482626, 996469201
    .word 21344664, 170861597
    .word 42890591, 343334281
    .word 96262358, 770569179
    .word 104829071, 839144738
    .word 13067064, 104600355
    .word -51200060, -409850631
    .word -25343096, -202868588
    .word 27428934, 219565483
    .word -80682354, -645853027
    .word 4725806, 37829537
    .word -73308017, -586822302
    .word -116550516, -932973566
    .word -96077656, -769090661
    .word -50074309, -400839123
    .word 82222900, 658184922
    .word 134059974, 1073134777
    .word -1892507, -15149302
    .word 55003972, 440300512
    .word -115002134, -920578945
    .word 39157366, 313450242
    .word -93069016, -745006841
    .word -121332824, -971255396
    .word 92804983, 742893287
    .word -105970300, -848280146
    .word -122246870, -978572229
    .word 90820089, 727004438
    .word -15881323, -127128176
    .word 90866982, 727379811
    .word 131515345, 1052765313
    .word -41677844, -333626380
    .word 74590150, 597085630
    .word -124877012, -999626216
    .word -6966731, -55767886
    .word 121449429, 972188805
    .word 119958553, 960254513
    .word 64659600, 517592712
    .word 84290247, 674733798
    .word 45842950, 366967578
    .word -49119459, -393195658
    .word -128193376, -1026173331
    .word 65693302, 525867378
    .word -31623622, -253143482
    .word -6976342, -55844821
    .word -118844425, -951336046
    .word 14690574, 117596367
    .word -96674195, -773865887
    .word 7633563, 61105800
    .word -123297366, -986981330
    .word 103830774, 831153485
    .word -120207977, -962251124
    .word -49414510, -395557508
    .word -131918181, -1055989969
    .word 81658719, 653668717
    .word -61586562, -492993393
    .word 68341243, 547063843
    .word 79666411, 637720519
    .word -14561775, -116565345
    .word -42006164, -336254544
    .word -77364038, -619290286
    .word -86484410, -692297822
    .word -85034528, -680691683
    .word 124824741, 999207792
    .word 9905612, 79293292
    .word -12582931, -100724925
    .word -67729266, -542165037
    .word -6741907, -53968195
    .word 44223797, 354006443
    .word -66627799, -533347920
    .word -121933950, -976067341
    .word 16401425, 131291534
    .word 82643231, 661549623
    .word 68691269, 549865761
    .word -110165306, -881860690
    .word -15849979, -126877271
    .word 76663950, 613686162
    .word -7933004, -63502791
    .word -73171330, -585728138
    .word -50925505, -407652850
    .word 39022822, 312373232
    .word 132229216, 1058479769
    .word 89014870, 712553866
    .word 72697127, 581932197
    .word -68817564, -550876738
    .word -101493997, -812447852
    .word 61088290, 489004783
    .word 35837229, 286872924
    .word -16850576, -134886936
    .word 118622795, 949561923
    .word 35205494, 281815958
    .word 31745205, 254116740
    .word 18231904, 145944309
    .word 73411920, 587654033
    .word 12157829, 97322032
    .word 109583034, 877199669
    .word 104683881, 837982509
    .word 50099529, 401041007
    .word 126142805, 1009758744
    .word -111613518, -893453461
    .word -112666230, -901880301
    .word 19256646, 154147251
    .word -115677801, -925987583
    .word 34121762, 273140807
    .word -116018744, -928716792
    .word 128428115, 1028052390
    .word -132005654, -1056690181
    .word -92951838, -744068845
    .word -53235478, -426143920
    .word -27392217, -219271568
    .word -661002, -5291246
    .word 110540941, 884867605
    .word 314270, 2515695
    .word -2313586, -18519992
    .word -42387662, -339308392
    .word 110295535, 882903158
    .word -40490817, -324124365
    .word 40179326, 321630915
    .word 133217946, 1066394440
    .word 54692928, 437810641
    .word 132347299, 1059425010
    .word 121987043, 976492344
    .word -14782829, -118334857
    .word 81578196, 653024140
    .word 15778675, 126306491
    .word 56710356, 453959921
    .word 79691398, 637920537
    .word 46627160, 373245089
    .word -91419646, -731803823
    .word 123434626, 988080081
    .word 85399664, 683614555
    .word -91849662, -735246052
    .word 106712339, 854220083
    .word -33436694, -267656916
    .word 99745014, 798447443
    .word 45555636, 364667662
    .word -18759269, -150165805
    .word -119765948, -958712732
    .word -55185143, -441750766
    .word 59263600, 474398348
    .word 31147538, 249332484
    .word 65769346, 526476102
    .word 106055787, 848964460
    .word 76320289, 610935195
    .word -26605614, -212974901
    .word 112275059, 898749022
    .word -113356605, -907406674
    .word 77580198, 621020623
    .word 108086329, 865218716
    .word -75947121, -607948028
    .word 14036519, 112360731
    .word 47488058, 380136479
    .word 19279276, 154328402
    .word -3915883, -31346196
    .word 84472860, 676195595
    .word -15747493, -126056883
    .word -58104268, -465118028
    .word 130426524, 1044049425
    .word -18901143, -151301491
    .word 6146399, 49201222
    .word 28012168, 224234205
    .word -79980526, -640234974
    .word 120539556, 964905376
    .word -102683940, -821973210
    .word 57791657, 462615612
    .word -100312042, -802986437
    .word -85645649, -685583636
    .word 27273418, 218320596
    .word 77293901, 618728848
    .word 117649625, 941771808
    .word 48097641, 385016122
    .word -46393423, -371374051
    .word 64590130, 517036612
    .word 16348744, 130869828
    .word -67471480, -540101490
    .word 75287936, 602671327
    .word -90219239, -722194702
    .word 124043812, 992956545
    .word -81362595, -651298278
    .word -82457196, -660060434
    .word 72760719, 582441244
    .word -115709756, -926243379
    .word 20459843, 163778706
    .word -127014424, -1016735955
    .word -12509264, -100135229
    .word -83239208, -666320351
    .word 27379908, 219173036
    .word 119422136, 955960556
    .word -133707842, -1070316001
    .word -86186153, -689910309
    .word -40036210, -320485288
    .word 361943, 2897312
    .word 43665598, 349538124
.Lwntt_f2_256:
    .word 1, 8
    .word -99861677, -799381317
    .word -49928339, -399670650
    .word 131649596, 1053839977
    .word -117892436, -943715483
    .word 98216542, 786212199
    .word -60800045, -486697415
    .word 127452960, 1020246385
    .word 69885033, 559421706
    .word 31070849, 248718597
    .word 48352741, 387058168
    .word -113005484, -904595990
    .word -55190071, -441790214
    .word -128925401, -1032033107
    .word -120434027, -964060628
    .word -115044796, -920920450
    .word 52517198, 420394171
    .word 58964421, 472003454
    .word -22737910, -182014372
    .word -45052207, -360637770
    .word -116485153, -932450343
    .word 7845167, 62799666
    .word -76012895, -608474541
    .word -12839572, -102779307
    .word 69789806, 558659425
    .word -133292888, -1066994342
    .word -3577397, -28636654
    .word -108149749, -865726386
    .word 125456302, 1004263366
    .word 26084653, 208804667
    .word 115684711, 926042896
    .word 66429598, 531761343
    .word 124482626, 996469201
    .word 42890591, 343334281
    .word 104829071, 839144738
    .word -51200060, -409850631
    .word 27428934, 219565483
    .word 4725806, 37829537
    .word -116550516, -932973566
    .word -50074309, -400839123
    .word 134059974, 1073134777
    .word 55003972, 440300512
    .word 39157366, 313450242
    .word -121332824, -971255396
    .word -105970300, -848280146
    .word 90820089, 727004438
    .word 90866982, 727379811
    .word -41677844, -333626380
    .word -124877012, -999626216
    .word 121449429, 972188805
    .word 64659600, 517592712
    .word 45842950, 366967578
    .word -128193376, -1026173331
    .word -31623622, -253143482
    .word -118844425, -951336046
    .word -96674195, -773865887
    .word -123297366, -986981330
    .word -120207977, -962251124
    .word -131918181, -1055989969
    .word -61586562, -492993393
    .word 79666411, 637720519
    .word -42006164, -336254544
    .word -86484410, -692297822
    .word 124824741, 999207792
    .word -12582931, -100724925
    .word -6741907, -53968195
    .word -66627799, -533347920
    .word 16401425, 131291534
    .word 68691269, 549865761
    .word -15849979, -126877271
    .word -7933004, -63502791
    .word -50925505, -407652850
    .word 132229216, 1058479769
    .word 72697127, 581932197
    .word -101493997, -812447852
    .word 35837229, 286872924
    .word 118622795, 949561923
    .word 31745205, 254116740
    .word 73411920, 587654033
    .word 109583034, 877199669
    .word 50099529, 401041007
    .word -111613518, -893453461
    .word 19256646, 154147251
    .word 34121762, 273140807
    .word 128428115, 1028052390
    .word -92951838, -744068845
    .word -27392217, -219271568
    .word 110540941, 884867605
    .word -2313586, -18519992
    .word 110295535, 882903158
    .word 40179326, 321630915
    .word 54692928, 437810641
    .word 121987043, 976492344
    .word 81578196, 653024140
    .word 56710356, 453959921
    .word 46627160, 373245089
    .word 123434626, 988080081
    .word -91849662, -735246052
    .word -33436694, -267656916
    .word 45555636, 364667662
    .word -119765948, -958712732
    .word 59263600, 474398348
    .word 65769346, 526476102
    .word 76320289, 610935195
    .word 112275059, 898749022
    .word 77580198, 621020623
    .word -75947121, -607948028
    .word 47488058, 380136479
    .word -3915883, -31346196
    .word -15747493, -126056883
    .word 130426524, 1044049425
    .word 6146399, 49201222
    .word -79980526, -640234974
    .word -102683940, -821973210
    .word -100312042, -802986437
    .word 27273418, 218320596
    .word 117649625, 941771808
    .word -46393423, -371374051
    .word 16348744, 130869828
    .word 75287936, 602671327
    .word 124043812, 992956545
    .word -82457196, -660060434
    .word -115709756, -926243379
    .word -127014424, -1016735955
    .word -83239208, -666320351
    .word 119422136, 955960556
    .word -86186153, -689910309
    .word 361943, 2897312
.Lwntt_f2_128:
    .word 1, 8
    .word -49928339, -399670650
    .word -117892436, -943715483
    .word -60800045, -486697415
    .word 69885033, 559421706
    .word 48352741, 387058168
    .word -55190071, -441790214
    .word -120434027, -964060628
    .word 52517198, 420394171
    .word -22737910, -182014372
    .word -116485153, -932450343
    .word -76012895, -608474541
    .word 69789806, 558659425
    .word -3577397, -28636654
    .word 125456302, 1004263366
    .word 115684711, 926042896
    .word 124482626, 996469201
    .word 104829071, 839144738
    .word 27428934, 219565483
    .word -116550516, -932973566
    .word 134059974, 1073134777
    .word 39157366, 313450242
    .word -105970300, -848280146
    .word 90866982, 727379811
    .word -124877012, -999626216
    .word 64659600, 517592712
    .word -128193376, -1026173331
    .word -118844425, -951336046
    .word -123297366, -986981330
    .word -131918181, -1055989969
    .word 79666411, 637720519
    .word -86484410, -692297822
    .word -12582931, -100724925
    .word -66627799, -533347920
    .word 68691269, 549865761
    .word -7933004, -63502791
    .word 132229216, 1058479769
    .word -101493997, -812447852
    .word 118622795, 949561923
    .word 73411920, 587654033
    .word 50099529, 401041007
    .word 19256646, 154147251
    .word 128428115, 1028052390
    .word -27392217, -219271568
    .word -2313586, -18519992
    .word 40179326, 321630915
    .word 121987043, 976492344
    .word 56710356, 453959921
    .word 123434626, 988080081
    .word -33436694, -267656916
    .word -119765948, -958712732
    .word 65769346, 526476102
    .word 112275059, 898749022
    .word -75947121, -607948028
    .word -3915883, -31346196
    .word 130426524, 1044049425
    .word -79980526, -640234974
    .word -100312042, -802986437
    .word 117649625, 941771808
    .word 16348744, 130869828
    .word 124043812, 992956545
    .word -115709756, -926243379
    .word -83239208, -666320351
    .word -86186153, -689910309
.Lwntt_f2_64:
    .word 1, 8
    .word -117892436, -943715483
    .word 69885033, 559421706
    .word -55190071, -441790214
    .word 52517198, 420394171
    .word -116485153, -932450343
    .word 69789806, 558659425
    .word 125456302, 1004263366
    .word 124482626, 996469201
    .word 27428934, 219565483
    .word 134059974, 1073134777
    .word -105970300, -848280146
    .word -124877012, -999626216
    .word -128193376, -1026173331
    .word -123297366, -986981330
    .word 79666411, 637720519
    .word -12582931, -100724925
    .word 68691269, 549865761
    .word 132229216, 1058479769
    .word 118622795, 949561923
    .word 50099529, 401041007
    .word 128428115, 1028052390
    .word -2313586, -18519992
    .word 121987043, 976492344
    .word 123434626, 988080081
    .word -119765948, -958712732
    .word 112275059, 898749022
    .word -3915883, -31346196
    .word -79980526, -640234974
    .word 117649625, 941771808
    .word 124043812, 992956545
    .word -83239208, -666320351
.Lwntt_f2_32:
    .word 1, 8
    .word 69885033, 559421706
    .word 52517198, 420394171
    .word 69789806, 558659425
    .word 124482626, 996469201
    .word 134059974, 1073134777
    .word -124877012, -999626216
    .word -123297366, -986981330
    .word -12582931, -100724925
    .word 132229216, 1058479769
    .word 50099529, 401041007
    .word -2313586, -18519992
    .word 123434626, 988080081
    .word 112275059, 898749022
    .word -79980526, -640234974
    .word 124043812, 992956545
.Lwntt_f2_16:
    .word 1, 8
    .word 52517198, 420394171
    .word 124482626, 996469201
    .word -124877012, -999626216
    .word -12582931, -100724925
    .word 50099529, 401041007
    .word 123434626, 988080081
    .word -79980526, -640234974
.Lwntt_f2_8:
    .word 1, 8
    .word 124482626, 996469201
    .word -12582931, -100724925
    .word 123434626, 988080081
.Lwntt_i2_1024:
    .word 1, 8
    .word 97897214, 783656015
    .word -43665598, -349538124
    .word -112981214, -904401712
    .word -361943, -2897312
    .word 103846558, 831279834
    .word 40036210, 320485288
    .word 116959492, 936247373
    .word 86186153, 689910309
    .word -71570792, -572916014
    .word 133707842, 1070316001
    .word 55206410, 441921006
    .word -119422136, -955960556
    .word -28440281, -227661201
    .word -27379908, -219173036
    .word 101194381, 810049460
    .word 83239208, 666320351
    .word -89589924, -717157107
    .word 12509264, 100135229
    .word -10516507, -84183437
    .word 127014424, 1016735955
    .word -81027692, -648617418
    .word -20459843, -163778706
    .word -129880512, -1039678662
    .word 115709756, 926243379
    .word -47244884, -378189899
    .word -72760719, -582441244
    .word 106707906, 854184598
    .word 82457196, 660060434
    .word 53910415, 431546714
    .word 81362595, 651298278
    .word 80263281, 642498396
    .word -124043812, -992956545
    .word -29545467, -236508088
    .word 90219239, 722194702
    .word 132418330, 1059993605
    .word -75287936, -602671327
    .word -68234473, -546209162
    .word 67471480, 540101490
    .word -90151672, -721653836
    .word -16348744, -130869828
    .word -95199981, -762064973
    .word -64590130, -517036612
    .word -110157014, -881794313
    .word 46393423, 371374051
    .word -108036014, -864815951
    .word -48097641, -385016122
    .word 32399662, 259355593
    .word -117649625, -941771808
    .word -123607101, -989460723
    .word -77293901, -618728848
    .word 126330655, 1011262462
    .word -27273418, -218320596
    .word -127794996, -1022984344
    .word 85645649, 685583636
    .word -13589568, -108782939
    .word 100312042, 802986437
    .word -83151061, -665614745
    .word -57791657, -462615612
    .word -111087071, -889239313
    .word 102683940, 821973210
    .word -106881622, -855575174
    .word -120539556, -964905376
    .word -20858922, -166973288
    .word 79980526, 640234974
    .word 19468529, 155843351
    .word -28012168, -224234205
    .word 40959832, 327878776
    .word -6146399, -49201222
    .word -75499725, -604366674
    .word 18901143, 151301491
    .word 101625078, 813497140
    .word -130426524, -1044049425
    .word -86485179, -692303978
    .word 58104268, 465118028
    .word -32471301, -259929055
    .word 15747493, 126056883
    .word -31943614, -255704981
    .word -84472860, -676195595
    .word 48828690, 390868085
    .word 3915883, 31346196
    .word 65604153, 525153750
    .word -19279276, -154328402
    .word -4959944, -39703785
    .word -47488058, -380136479
    .word 25143008, 201266907
    .word -14036519, -112360731
    .word -56649772, -453474953
    .word 75947121, 607948028
    .word -25952670, -207748159
    .word -108086329, -865218716
    .word -11260314, -90137527
    .word -77580198, -621020623
    .word 124840172, 999331316
    .word 113356605, 907406674
    .word 9424638, 75443151
    .word -112275059, -898749022
    .word -37922886, -303568370
    .word 26605614, 212974901
    .word -108141479, -865660186
    .word -76320289, -610935195
    .word 74115310, 593284590
    .word -106055787, -848964460
    .word -45858220, -367089812
    .word -65769346, -526476102
    .word 34422968, 275551927
    .word -31147538, -249332484
    .word 96777670, 774694193
    .word -59263600, -474398348
    .word -81870110, -655360878
    .word 55185143, 441750766
    .word -43452737, -347834196
    .word 119765948, 958712732
    .word 103496378, 828476683
    .word 18759269, 150165805
    .word -9558634, -76515773
    .word -45555636, -364667662
    .word 49425724, 395647274
    .word -99745014, -798447443
    .word 49893030, 399388006
    .word 33436694, 267656916
    .word 129686296, 1038123985
    .word -106712339, -854220083
    .word 2669448, 21368626
    .word 91849662, 735246052
    .word -98749872, -790481445
    .word -85399664, -683614555
    .word 126346970, 1011393062
    .word -123434626, -988080081
    .word -2611614, -20905672
    .word 91419646, 731803823
    .word -16714039, -133793973
    .word -46627160, -373245089
    .word -133772306, -1070832028
    .word -79691398, -637920537
    .word 4454427, 35657179
    .word -56710356, -453959921
    .word 20042781, 160440172
    .word -15778675, -126306491
    .word 63746509, 510283522
    .word -81578196, -653024140
    .word -11488186, -91961617
    .word 14782829, 118334857
    .word 97713098, 782182187
    .word -121987043, -976492344
    .word 126713515, 1014327212
    .word -132347299, -1059425010
    .word -56288687, -450584509
    .word -54692928, -437810641
    .word 109339441, 875249735
    .word -133217946, -1066394440
    .word -55170990, -441637472
    .word -40179326, -321630915
    .word -21168874, -169454418
    .word 40490817, 324124365
    .word -44177825, -353638442
    .word -110295535, -882903158
    .word 88380662, 707477103
    .word 42387662, 339308392
    .word 61325924, 490907016
    .word 2313586, 18519992
    .word -54335186, -434946957
    .word -314270, -2515695
    .word 36408631, 291446932
    .word -110540941, -884867605
    .word 52798979, 422649795
    .word 661002, 5291246
    .word -79031376, -632637137
    .word 27392217, 219271568
    .word 107780798, 862772976
    .word 53235478, 426143920
    .word 123889326, 991719902
    .word 92951838, 744068845
    .word -56456076, -451924439
    .word 132005654, 1056690181
    .word -78353719, -627212570
    .word -128428115, -1028052390
    .word -99279605, -794721897
    .word 116018744, 928716792
    .word 50939713, 407766583
    .word -34121762, -273140807
    .word -83666550, -669741175
    .word 115677801, 925987583
    .word -37392417, -299322027
    .word -19256646, -154147251
    .word 21979690, 175944908
    .word 112666230, 901880301
    .word -111219802, -890301810
    .word 111613518, 893453461
    .word -68407152, -547591437
    .word -126142805, -1009758744
    .word -422032, -3378318
    .word -50099529, -401041007
    .word -102531445, -820752505
    .word -104683881, -837982509
    .word 104978103, 840337722
    .word -109583034, -877199669
    .word -10525209, -84253096
    .word -12157829, -97322032
    .word 24396432, 195290651
    .word -73411920, -587654033
    .word 68759687, 550413440
    .word -18231904, -145944309
    .word 42486179, 340097009
    .word -31745205, -254116740
    .word -66025985, -528530467
    .word -35205494, -281815958
    .word 22272260, 178286897
    .word -118622795, -949561923
    .word 7446495, 59608342
    .word 16850576, 134886936
    .word 5218053, 41769918
    .word -35837229, -286872924
    .word 118196214, 946147191
    .word -61088290, -489004783
    .word -5573299, -44613622
    .word 101493997, 812447852
    .word -90607280, -725300926
    .word 68817564, 550876738
    .word 82271734, 658575832
    .word -72697127, -581932197
    .word 75196492, 601939328
    .word -89014870, -712553866
    .word -65275396, -522522088
    .word -132229216, -1058479769
    .word 116455545, 932213334
    .word -39022822, -312373232
    .word 96160089, 769750528
    .word 50925505, 407652850
    .word 30595871, 244916452
    .word 73171330, 585728138
    .word 15410185, 123356771
    .word 7933004, 63502791
    .word 22740790, 182037426
    .word -76663950, -613686162
    .word 26599592, 212926695
    .word 15849979, 126877271
    .word -28273793, -226328483
    .word 110165306, 881860690
    .word -72607977, -581218561
    .word -68691269, -549865761
    .word 12357717, 98922113
    .word -82643231, -661549623
    .word 61417991, 491644002
    .word -16401425, -131291534
    .word 103506110, 828554586
    .word 121933950, 976067341
    .word -20917042, -167438532
    .word 66627799, 533347920
    .word 14527469, 116290730
    .word -44223797, -354006443
    .word -116370751, -931534568
    .word 6741907, 53968195
    .word 7980933, 63886457
    .word 67729266, 542165037
    .word 130045342, 1040998107
    .word 12582931, 100724925
    .word 105939037, 848029889
    .word -9905612, -79293292
    .word 58797995, 470671233
    .word -124824741, -999207792
    .word -98922698, -791864897
    .word 85034528, 680691683
    .word -71870909, -575318416
    .word 86484410, 692297822
    .word 43262543, 346311715
    .word 77364038, 619290286
    .word -53197835, -425842592
    .word 42006164, 336254544
    .word -96859993, -775353179
    .word 14561775, 116565345
    .word -74773536, -598553614
    .word -79666411, -637720519
    .word 61536839, 492595367
    .word -68341243, -547063843
    .word -19325746, -154700389
    .word 61586562, 492993393
    .word -113659986, -909835204
    .word -81658719, -653668717
    .word -95657180, -765724798
    .word 131918181, 1055989969
    .word 56932316, 455736686
    .word 49414510, 395557508
    .word 116625571, 933574373
    .word 120207977, 962251124
    .word -42076601, -336818384
    .word -103830774, -831153485
    .word -74924354, -599760895
    .word 123297366, 986981330
    .word 88041887, 704765248
    .word -7633563, -61105800
    .word 109055377, 872975835
    .word 96674195, 773865887
    .word -37224330, -297976509
    .word -14690574, -117596367
    .word 45778167, 366448997
    .word 118844425, 951336046
    .word -51475784, -412057771
    .word 6976342, 55844821
    .word -95489327, -764381154
    .word 31623622, 253143482
    .word 104159279, 833783130
    .word -65693302, -525867378
    .word -7207366, -57694141
    .word 128193376, 1026173331
    .word -48125321, -385237697
    .word 49119459, 393195658
    .word -17531570, -140338215
    .word -45842950, -366967578
    .word 15238510, 121982532
    .word -84290247, -674733798
    .word 483609, 3871235
    .word -64659600, -517592712
    .word -75851027, -607178806
    .word -119958553, -960254513
    .word -125798003, -1006998643
    .word -121449429, -972188805
    .word -95931851, -767923508
    .word 6966731, 55767886
    .word 111219355, 890298232
    .word 124877012, 999626216
    .word 3101417, 24826489
    .word -74590150, -597085630
    .word -106061064, -849006701
    .word 41677844, 333626380
    .word -87727703, -702250241
    .word -131515345, -1052765313
    .word 924354, 7399348
    .word -90866982, -727379811
    .word 67690426, 541854127
    .word 15881323, 127128176
    .word -28753423, -230167866
    .word -90820089, -727004438
    .word 97836424, 783169398
    .word 122246870, 978572229
    .word 39342608, 314933083
    .word 105970300, 848280146
    .word 108088934, 865239569
    .word -92804983, -742893287
    .word 75863016, 607274777
    .word 121332824, 971255396
    .word 16868348, 135029199
    .word 93069016, 745006841
    .word 48943096, 391783892
    .word -39157366, -313450242
    .word -55020478, -440432641
    .word 115002134, 920578945
    .word -99581784, -797140805
    .word -55003972, -440300512
    .word -61804390, -494737082
    .word 1892507, 15149302
    .word 101359128, 811368241
    .word -134059974, -1073134777
    .word 105817842, 847059737
    .word -82222900, -658184922
    .word -83240954, -666334328
    .word 50074309, 400839123
    .word 38485616, 308072960
    .word 96077656, 769090661
    .word -31605180, -252995855
    .word 116550516, 932973566
    .word -132142397, -1057784793
    .word 73308017, 586822302
    .word -96355757, -771316828
    .word -4725806, -37829537
    .word 15175377, 121477159
    .word 80682354, 645853027
    .word -18454149, -147723355
    .word -27428934, -219565483
    .word -28391053, -227267136
    .word 25343096, 202868588
    .word -76668559, -613723057
    .word 51200060, 409850631
    .word 66878411, 535354040
    .word -13067064, -104600355
    .word -99540726, -796812141
    .word -104829071, -839144738
    .word -24710663, -197806034
    .word -96262358, -770569179
    .word -4357631, -34882338
    .word -42890591, -343334281
    .word -55940954, -447800946
    .word -21344664, -170861597
    .word 45200690, 361826360
    .word -124482626, -996469201
    .word -95307836, -762928340
    .word 133967403, 1072393757
    .word -65321159, -522888416
    .word -66429598, -531761343
    .word 29941786, 239680577
    .word -78600981, -629191874
    .word 26917344, 215470264
    .word -115684711, -926042896
    .word -119609866, -957463314
    .word -57030299, -456521029
    .word 7803580, 62466766
    .word -26084653, -208804667
    .word -110192120, -882075333
    .word 94484126, 756334635
    .word -87572164, -701005169
    .word -125456302, -1004263366
    .word 130004621, 1040672140
    .word 56360257, 451157419
    .word 108477719, 868351749
    .word 108149749, 865726386
    .word 42539963, 340527544
    .word -95014288, -760578521
    .word -126813599, -1015128373
    .word 3577397, 28636654
    .word -128913628, -1031938866
    .word 17858354, 142954084
    .word -101304524, -810931142
    .word 133292888, 1066994342
    .word -23999138, -192110358
    .word 30118176, 241092558
    .word -96466577, -772203929
    .word -69789806, -558659425
    .word -46681709, -373681748
    .word -114090790, -913283741
    .word 119598178, 957369753
    .word 12839572, 102779307
    .word 103090310, 825226155
    .word 117615011, 941494727
    .word 48236032, 386123926
    .word 76012895, 608474541
    .word 10049732, 80446957
    .word -53197579, -425840543
    .word -113839050, -911268591
    .word -7845167, -62799666
    .word 64705627, 517961152
    .word 100840673, 807218068
    .word -53837646, -430964206
    .word 116485153, 932450343
    .word 95139222, 761578604
    .word 46056828, 368679647
    .word -18066234, -144618139
    .word 45052207, 360637770
    .word 101058157, 808959002
    .word -84759658, -678491380
    .word 94539904, 756781132
    .word 22737910, 182014372
    .word -67170803, -537694605
    .word -35866541, -287107563
    .word -11725122, -93858262
    .word -58964421, -472003454
    .word -113340396, -907276923
    .word -20097467, -160877927
    .word 37122723, 297163157
    .word -52517198, -420394171
    .word 8635873, 69129177
    .word -47396574, -379404161
    .word 74206656, 594015804
    .word 115044796, 920920450
    .word -61171572, -489671446
    .word -38637400, -309287973
    .word -30213419, -241854968
    .word 120434027, 964060628
    .word -102538231, -820806826
    .word 73617224, 589297468
    .word -20410654, -163384954
    .word 128925401, 1032033107
    .word 31175436, 249555804
    .word 34637442, 277268766
    .word 97823393, 783065086
    .word 55190071, 441790214
    .word 41650489, 333407406
    .word 89535838, 716724155
    .word -4320939, -34588623
    .word 113005484, 904595990
    .word -115966046, -928294951
    .word 73248749, 586347868
    .word -89902633, -719660307
    .word -48352741, -387058168
    .word 126206409, 1010267887
    .word 70590718, 565070634
    .word -108816479, -871063484
    .word -31070849, -248718597
    .word -113251246, -906563287
    .word 104286389, 834800631
    .word -129776307, -1038844513
    .word -69885033, -559421706
    .word -65988537, -528230700
    .word 88018073, 704574620
    .word -51536029, -412540025
    .word -127452960, -1020246385
    .word -133014119, -1064762828
    .word -2605472, -20856506
    .word -88857280, -711292376
    .word 60800045, 486697415
    .word 41429631, 331639463
    .word 57618341, 461228238
    .word 64234229, 514187665
    .word -98216542, -786212199
    .word -122900818, -983807008
    .word 75494166, 604322175
    .word 93597124, 749234286
    .word 117892436, 943715483
    .word -99131864, -793539247
    .word -47646620, -381405750
    .word -20600406, -164903897
    .word -131649596, -1053839977
    .word 96836087, 775161814
    .word 56227049, 450091104
    .word 99697577, 798067715
    .word 49928339, 399670650
    .word 6380775, 51077375
    .word 98069413, 785034448
    .word 106818942, 855073428
    .word 99861677, 799381317
    .word 73504928, 588398552
    .word 16639045, 133193654
    .word 132302883, 1059069465
.Lwntt_i2_512:
    .word 1, 8
    .word -43665598, -349538124
    .word -361943, -2897312
    .word 40036210, 320485288
    .word 86186153, 689910309
    .word 133707842, 1070316001
    .word -119422136, -955960556
    .word -27379908, -219173036
    .word 83239208, 666320351
    .word 12509264, 100135229
    .word 127014424, 1016735955
    .word -20459843, -163778706
    .word 115709756, 926243379
    .word -72760719, -582441244
    .word 82457196, 660060434
    .word 81362595, 651298278
    .word -124043812, -992956545
    .word 90219239, 722194702
    .word -75287936, -602671327
    .word 67471480, 540101490
    .word -16348744, -130869828
    .word -64590130, -517036612
    .word 46393423, 371374051
    .word -48097641, -385016122
    .word -117649625, -941771808
    .word -77293901, -618728848
    .word -27273418, -218320596
    .word 85645649, 685583636
    .word 100312042, 802986437
    .word -57791657, -462615612
    .word 102683940, 821973210
    .word -120539556, -964905376
    .word 79980526, 640234974
    .word -28012168, -224234205
    .word -6146399, -49201222
    .word 18901143, 151301491
    .word -130426524, -1044049425
    .word 58104268, 465118028
    .word 15747493, 126056883
    .word -84472860, -676195595
    .word 3915883, 31346196
    .word -19279276, -154328402
    .word -47488058, -380136479
    .word -14036519, -112360731
    .word 75947121, 607948028
    .word -108086329, -865218716
    .word -77580198, -621020623
    .word 113356605, 907406674
    .word -112275059, -898749022
    .word 26605614, 212974901
    .word -76320289, -610935195
    .word -106055787, -848964460
    .word -65769346, -526476102
    .word -31147538, -249332484
    .word -59263600, -474398348
    .word 55185143, 441750766
    .word 119765948, 958712732
    .word 18759269, 150165805
    .word -45555636, -364667662
    .word -99745014, -798447443
    .word 33436694, 267656916
    .word -106712339, -854220083
    .word 91849662, 735246052
    .word -85399664, -683614555
    .word -123434626, -988080081
    .word 91419646, 731803823
    .word -46627160, -373245089
    .word -79691398, -637920537
    .word -56710356, -453959921
    .word -15778675, -126306491
    .word -81578196, -653024140
    .word 14782829, 118334857
    .word -121987043, -976492344
    .word -132347299, -1059425010
    .word -54692928, -437810641
    .word -133217946, -1066394440
    .word -40179326, -321630915
    .word 40490817, 324124365
    .word -110295535, -882903158
    .word 42387662, 339308392
    .word 2313586, 18519992
    .word -314270, -2515695
    .word -110540941, -884867605
    .word 661002, 5291246
    .word 27392217, 219271568
    .word 53235478, 426143920
    .word 92951838, 744068845
    .word 132005654, 1056690181
    .word -128428115, -1028052390
    .word 116018744, 928716792
    .word -34121762, -273140807
    .word 115677801, 925987583
    .word -19256646, -154147251
    .word 112666230, 901880301
    .word 111613518, 893453461
    .word -126142805, -1009758744
    .word -50099529, -401041007
    .word -104683881, -837982509
    .word -109583034, -877199669
    .word -12157829, -97322032
    .word -73411920, -587654033
    .word -18231904, -145944309
    .word -31745205, -254116740
    .word -35205494, -281815958
    .word -118622795, -949561923
    .word 16850576, 134886936
    .word -35837229, -286872924
    .word -61088290, -489004783
    .word 101493997, 812447852
    .word 68817564, 550876738
    .word -72697127, -581932197
    .word -89014870, -712553866
    .word -132229216, -1058479769
    .word -39022822, -312373232
    .word 50925505, 407652850
    .word 73171330, 585728138
    .word 7933004, 63502791
    .word -76663950, -613686162
    .word 15849979, 126877271
    .word 110165306, 881860690
    .word -68691269, -549865761
    .word -82643231, -661549623
    .word -16401425, -131291534
    .word 121933950, 976067341
    .word 66627799, 533347920
    .word -44223797, -354006443
    .word 6741907, 53968195
    .word 67729266, 542165037
    .word 12582931, 100724925
    .word -9905612, -79293292
    .word -124824741, -999207792
    .word 85034528, 680691683
    .word 86484410, 692297822
    .word 77364038, 619290286
    .word 42006164, 336254544
    .word 14561775, 116565345
    .word -79666411, -637720519
    .word -68341243, -547063843
    .word 61586562, 492993393
    .word -81658719, -653668717
    .word 131918181, 1055989969
    .word 49414510, 395557508
    .word 120207977, 962251124
    .word -103830774, -831153485
    .word 123297366, 986981330
    .word -7633563, -61105800
    .word 96674195, 773865887
    .word -14690574, -117596367
    .word 118844425, 951336046
    .word 6976342, 55844821
    .word 31623622, 253143482
    .word -65693302, -525867378
    .word 128193376, 1026173331
    .word 49119459, 393195658
    .word -45842950, -366967578
    .word -84290247, -674733798
    .word -64659600, -517592712
    .word -119958553, -960254513
    .word -121449429, -972188805
    .word 6966731, 55767886
    .word 124877012, 999626216
    .word -74590150, -597085630
    .word 41677844, 333626380
    .word -131515345, -1052765313
    .word -90866982, -727379811
    .word 15881323, 127128176
    .word -90820089, -727004438
    .word 122246870, 978572229
    .word 105970300, 848280146
    .word -92804983, -742893287
    .word 121332824, 971255396
    .word 93069016, 745006841
    .word -39157366, -313450242
    .word 115002134, 920578945
    .word -55003972, -440300512
    .word 1892507, 15149302
    .word -134059974, -1073134777
    .word -82222900, -658184922
    .word 50074309, 400839123
    .word 96077656, 769090661
    .word 116550516, 932973566
    .word 73308017, 586822302
    .word -4725806, -37829537
    .word 80682354, 645853027
    .word -27428934, -219565483
    .word 25343096, 202868588
    .word 51200060, 409850631
    .word -13067064, -104600355
    .word -104829071, -839144738
    .word -96262358, -770569179
    .word -42890591, -343334281
    .word -21344664, -170861597
    .word -124482626, -996469201
    .word 133967403, 1072393757
    .word -66429598, -531761343
    .word -78600981, -629191874
    .word -115684711, -926042896
    .word -57030299, -456521029
    .word -26084653, -208804667
    .word 94484126, 756334635
    .word -125456302, -1004263366
    .word 56360257, 451157419
    .word 108149749, 865726386
    .word -95014288, -760578521
    .word 3577397, 28636654
    .word 17858354, 142954084
    .word 133292888, 1066994342
    .word 30118176, 241092558
    .word -69789806, -558659425
    .word -114090790, -913283741
    .word 12839572, 102779307
    .word 117615011, 941494727
    .word 76012895, 608474541
    .word -53197579, -425840543
    .word -7845167, -62799666
    .word 100840673, 807218068
    .word 116485153, 932450343
    .word 46056828, 368679647
    .word 45052207, 360637770
    .word -84759658, -678491380
    .word 22737910, 182014372
    .word -35866541, -287107563
    .word -58964421, -472003454
    .word -20097467, -160877927
    .word -52517198, -420394171
    .word -47396574, -379404161
    .word 115044796, 920920450
    .word -38637400, -309287973
    .word 120434027, 964060628
    .word 73617224, 589297468
    .word 128925401, 1032033107
    .word 34637442, 277268766
    .word 55190071, 441790214
    .word 89535838, 716724155
    .word 113005484, 904595990
    .word 73248749, 586347868
    .word -48352741, -387058168
    .word 70590718, 565070634
    .word -31070849, -248718597
    .word 104286389, 834800631
    .word -69885033, -559421706
    .word 88018073, 704574620
    .word -127452960, -1020246385
    .word -2605472, -20856506
    .word 60800045, 486697415
    .word 57618341, 461228238
    .word -98216542, -786212199
    .word 75494166, 604322175
    .word 117892436, 943715483
    .word -47646620, -381405750
    .word -131649596, -1053839977
    .word 56227049, 450091104
    .word 49928339, 399670650
    .word 98069413, 785034448
    .word 99861677, 799381317
    .word 16639045, 133193654
.Lwntt_i2_256:
    .word 1, 8
    .word -361943, -2897312
    .word 86186153, 689910309
    .word -119422136, -955960556
    .word 83239208, 666320351
    .word 127014424, 1016735955
    .word 115709756, 926243379
    .word 82457196, 660060434
    .word -124043812, -992956545
    .word -75287936, -602671327
    .word -16348744, -130869828
    .word 46393423, 371374051
    .word -117649625, -941771808
    .word -27273418, -218320596
    .word 100312042, 802986437
    .word 102683940, 821973210
    .word 79980526, 640234974
    .word -6146399, -49201222
    .word -130426524, -1044049425
    .word 15747493, 126056883
    .word 3915883, 31346196
    .word -47488058, -380136479
    .word 75947121, 607948028
    .word -77580198, -621020623
    .word -112275059, -898749022
    .word -76320289, -610935195
    .word -65769346, -526476102
    .word -59263600, -474398348
    .word 119765948, 958712732
    .word -45555636, -364667662
    .word 33436694, 267656916
    .word 91849662, 735246052
    .word -123434626, -988080081
    .word -46627160, -373245089
    .word -56710356, -453959921
    .word -81578196, -653024140
    .word -121987043, -976492344
    .word -54692928, -437810641
    .word -40179326, -321630915
    .word -110295535, -882903158
    .word 2313586, 18519992
    .word -110540941, -884867605
    .word 27392217, 219271568
    .word 92951838, 744068845
    .word -128428115, -1028052390
    .word -34121762, -273140807
    .word -19256646, -154147251
    .word 111613518, 893453461
    .word -50099529, -401041007
    .word -109583034, -877199669
    .word -73411920, -587654033
    .word -31745205, -254116740
    .word -118622795, -949561923
    .word -35837229, -286872924
    .word 101493997, 812447852
    .word -72697127, -581932197
    .word -132229216, -1058479769
    .word 50925505, 407652850
    .word 7933004, 63502791
    .word 15849979, 126877271
    .word -68691269, -549865761
    .word -16401425, -131291534
    .word 66627799, 533347920
    .word 6741907, 53968195
    .word 12582931, 100724925
    .word -124824741, -999207792
    .word 86484410, 692297822
    .word 42006164, 336254544
    .word -79666411, -637720519
    .word 61586562, 492993393
    .word 131918181, 1055989969
    .word 120207977, 962251124
    .word 123297366, 986981330
    .word 96674195, 773865887
    .word 118844425, 951336046
    .word 31623622, 253143482
    .word 128193376, 1026173331
    .word -45842950, -366967578
    .word -64659600, -517592712
    .word -121449429, -972188805
    .word 124877012, 999626216
    .word 41677844, 333626380
    .word -90866982, -727379811
    .word -90820089, -727004438
    .word 105970300, 848280146
    .word 121332824, 971255396
    .word -39157366, -313450242
    .word -55003972, -440300512
    .word -134059974, -1073134777
    .word 50074309, 400839123
    .word 116550516, 932973566
    .word -4725806, -37829537
    .word -27428934, -219565483
    .word 51200060, 409850631
    .word -104829071, -839144738
    .word -42890591, -343334281
    .word -124482626, -996469201
    .word -66429598, -531761343
    .word -115684711, -926042896
    .word -26084653, -208804667
    .word -125456302, -1004263366
    .word 108149749, 865726386
    .word 3577397, 28636654
    .word 133292888, 1066994342
    .word -69789806, -558659425
    .word 12839572, 102779307
    .word 76012895, 608474541
    .word -7845167, -62799666
    .word 116485153, 932450343
    .word 45052207, 360637770
    .word 22737910, 182014372
    .word -58964421, -472003454
    .word -52517198, -420394171
    .word 115044796, 920920450
    .word 120434027, 964060628
    .word 128925401, 1032033107
    .word 55190071, 441790214
    .word 113005484, 904595990
    .word -48352741, -387058168
    .word -31070849, -248718597
    .word -69885033, -559421706
    .word -127452960, -1020246385
    .word 60800045, 486697415
    .word -98216542, -786212199
    .word 117892436, 943715483
    .word -131649596, -1053839977
    .word 49928339, 399670650
    .word 99861677, 799381317
.Lwntt_i2_128:
    .word 1, 8
    .word 86186153, 689910309
    .word 83239208, 666320351
    .word 115709756, 926243379
    .word -124043812, -992956545
    .word -16348744, -130869828
    .word -117649625, -941771808
    .word 100312042, 802986437
    .word 79980526, 640234974
    .word -130426524, -1044049425
    .word 3915883, 31346196
    .word 75947121, 607948028
    .word -112275059, -898749022
    .word -65769346, -526476102
    .word 119765948, 958712732
    .word 33436694, 267656916
    .word -123434626, -988080081
    .word -56710356, -453959921
    .word -121987043, -976492344
    .word -40179326, -321630915
    .word 2313586, 18519992
    .word 27392217, 219271568
    .word -128428115, -1028052390
    .word -19256646, -154147251
    .word -50099529, -401041007
    .word -73411920, -587654033
    .word -118622795, -949561923
    .word 101493997, 812447852
    .word -132229216, -1058479769
    .word 7933004, 63502791
    .word -68691269, -549865761
    .word 66627799, 533347920
    .word 12582931, 100724925
    .word 86484410, 692297822
    .word -79666411, -637720519
    .word 131918181, 1055989969
    .word 123297366, 986981330
    .word 118844425, 951336046
    .word 128193376, 1026173331
    .word -64659600, -517592712
    .word 124877012, 999626216
    .word -90866982, -727379811
    .word 105970300, 848280146
    .word -39157366, -313450242
    .word -134059974, -1073134777
    .word 116550516, 932973566
    .word -27428934, -219565483
    .word -104829071, -839144738
    .word -124482626, -996469201
    .word -115684711, -926042896
    .word -125456302, -1004263366
    .word 3577397, 28636654
    .word -69789806, -558659425
    .word 76012895, 608474541
    .word 116485153, 932450343
    .word 22737910, 182014372
    .word -52517198, -420394171
    .word 120434027, 964060628
    .word 55190071, 441790214
    .word -48352741, -387058168
    .word -69885033, -559421706
    .word 60800045, 486697415
    .word 117892436, 943715483
    .word 49928339, 399670650
.Lwntt_i2_64:
    .word 1, 8
    .word 83239208, 666320351
    .word -124043812, -992956545
    .word -117649625, -941771808
    .word 79980526, 640234974
    .word 3915883, 31346196
    .word -112275059, -898749022
    .word 119765948, 958712732
    .word -123434626, -988080081
    .word -121987043, -976492344
    .word 2313586, 18519992
    .word -128428115, -1028052390
    .word -50099529, -401041007
    .word -118622795, -949561923
    .word -132229216, -1058479769
    .word -68691269, -549865761
    .word 12582931, 100724925
    .word -79666411, -637720519
    .word 123297366, 986981330
    .word 128193376, 1026173331
    .word 124877012, 999626216
    .word 105970300, 848280146
    .word -134059974, -1073134777
    .word -27428934, -219565483
    .word -124482626, -996469201
    .word -125456302, -1004263366
    .word -69789806, -558659425
    .word 116485153, 932450343
    .word -52517198, -420394171
    .word 55190071, 441790214
    .word -69885033, -559421706
    .word 117892436, 943715483
.Lwntt_i2_32:
    .word 1, 8
    .word -124043812, -992956545
    .word 79980526, 640234974
    .word -112275059, -898749022
    .word -123434626, -988080081
    .word 2313586, 18519992
    .word -50099529, -401041007
    .word -132229216, -1058479769
    .word 12582931, 100724925
    .word 123297366, 986981330
    .word 124877012, 999626216
    .word -134059974, -1073134777
    .word -124482626, -996469201
    .word -69789806, -558659425
    .word -52517198, -420394171
    .word -69885033, -559421706
.Lwntt_i2_16:
    .word 1, 8
    .word 79980526, 640234974
    .word -123434626, -988080081
    .word -50099529, -401041007
    .word 12582931, 100724925
    .word 124877012, 999626216
    .word -124482626, -996469201
    .word -52517198, -420394171
.Lwntt_i2_8:
    .word 1, 8
    .word -123434626, -988080081
    .word 12582931, 100724925
    .word -124482626, -996469201
.Lwntt_bottom2:
    .word -12582931, -100724925
    .word 12582931, 100724925
.Lwntt_quartic_twists2:
    .word 1, 8
    .word -1, -8
    .word -12582931, -100724925
    .word 12582931, 100724925
    .word 124482626, 996469201
    .word -124482626, -996469201
    .word 123434626, 988080081
    .word -123434626, -988080081
    .word 52517198, 420394171
    .word -52517198, -420394171
    .word 50099529, 401041007
    .word -50099529, -401041007
    .word -124877012, -999626216
    .word 124877012, 999626216
    .word -79980526, -640234974
    .word 79980526, 640234974
    .word 69885033, 559421706
    .word -69885033, -559421706
    .word 132229216, 1058479769
    .word -132229216, -1058479769
    .word 134059974, 1073134777
    .word -134059974, -1073134777
    .word 112275059, 898749022
    .word -112275059, -898749022
    .word 69789806, 558659425
    .word -69789806, -558659425
    .word -2313586, -18519992
    .word 2313586, 18519992
    .word -123297366, -986981330
    .word 123297366, 986981330
    .word 124043812, 992956545
    .word -124043812, -992956545
    .word -117892436, -943715483
    .word 117892436, 943715483
    .word 68691269, 549865761
    .word -68691269, -549865761
    .word 27428934, 219565483
    .word -27428934, -219565483
    .word -119765948, -958712732
    .word 119765948, 958712732
    .word -116485153, -932450343
    .word 116485153, 932450343
    .word 128428115, 1028052390
    .word -128428115, -1028052390
    .word -128193376, -1026173331
    .word 128193376, 1026173331
    .word 117649625, 941771808
    .word -117649625, -941771808
    .word -55190071, -441790214
    .word 55190071, 441790214
    .word 118622795, 949561923
    .word -118622795, -949561923
    .word -105970300, -848280146
    .word 105970300, 848280146
    .word -3915883, -31346196
    .word 3915883, 31346196
    .word 125456302, 1004263366
    .word -125456302, -1004263366
    .word 121987043, 976492344
    .word -121987043, -976492344
    .word 79666411, 637720519
    .word -79666411, -637720519
    .word -83239208, -666320351
    .word 83239208, 666320351
    .word -49928339, -399670650
    .word 49928339, 399670650
    .word -66627799, -533347920
    .word 66627799, 533347920
    .word 104829071, 839144738
    .word -104829071, -839144738
    .word -33436694, -267656916
    .word 33436694, 267656916
    .word -22737910, -182014372
    .word 22737910, 182014372
    .word 19256646, 154147251
    .word -19256646, -154147251
    .word 64659600, 517592712
    .word -64659600, -517592712
    .word -100312042, -802986437
    .word 100312042, 802986437
    .word 48352741, 387058168
    .word -48352741, -387058168
    .word -101493997, -812447852
    .word 101493997, 812447852
    .word 39157366, 313450242
    .word -39157366, -313450242
    .word -75947121, -607948028
    .word 75947121, 607948028
    .word -3577397, -28636654
    .word 3577397, 28636654
    .word 40179326, 321630915
    .word -40179326, -321630915
    .word -131918181, -1055989969
    .word 131918181, 1055989969
    .word -115709756, -926243379
    .word 115709756, 926243379
    .word -60800045, -486697415
    .word 60800045, 486697415
    .word -7933004, -63502791
    .word 7933004, 63502791
    .word -116550516, -932973566
    .word 116550516, 932973566
    .word 65769346, 526476102
    .word -65769346, -526476102
    .word -76012895, -608474541
    .word 76012895, 608474541
    .word -27392217, -219271568
    .word 27392217, 219271568
    .word -118844425, -951336046
    .word 118844425, 951336046
    .word 16348744, 130869828
    .word -16348744, -130869828
    .word -120434027, -964060628
    .word 120434027, 964060628
    .word 73411920, 587654033
    .word -73411920, -587654033
    .word 90866982, 727379811
    .word -90866982, -727379811
    .word 130426524, 1044049425
    .word -130426524, -1044049425
    .word 115684711, 926042896
    .word -115684711, -926042896
    .word 56710356, 453959921
    .word -56710356, -453959921
    .word -86484410, -692297822
    .word 86484410, 692297822
    .word -86186153, -689910309
    .word 86186153, 689910309
    .word -99861677, -799381317
    .word 99861677, 799381317
    .word -6741907, -53968195
    .word 6741907, 53968195
    .word 42890591, 343334281
    .word -42890591, -343334281
    .word -91849662, -735246052
    .word 91849662, 735246052
    .word 58964421, 472003454
    .word -58964421, -472003454
    .word -111613518, -893453461
    .word 111613518, 893453461
    .word 121449429, 972188805
    .word -121449429, -972188805
    .word -102683940, -821973210
    .word 102683940, 821973210
    .word 31070849, 248718597
    .word -31070849, -248718597
    .word 72697127, 581932197
    .word -72697127, -581932197
    .word 55003972, 440300512
    .word -55003972, -440300512
    .word 77580198, 621020623
    .word -77580198, -621020623
    .word -133292888, -1066994342
    .word 133292888, 1066994342
    .word 110295535, 882903158
    .word -110295535, -882903158
    .word -120207977, -962251124
    .word 120207977, 962251124
    .word -82457196, -660060434
    .word 82457196, 660060434
    .word 98216542, 786212199
    .word -98216542, -786212199
    .word -15849979, -126877271
    .word 15849979, 126877271
    .word 4725806, 37829537
    .word -4725806, -37829537
    .word 59263600, 474398348
    .word -59263600, -474398348
    .word 7845167, 62799666
    .word -7845167, -62799666
    .word -92951838, -744068845
    .word 92951838, 744068845
    .word -31623622, -253143482
    .word 31623622, 253143482
    .word -46393423, -371374051
    .word 46393423, 371374051
    .word -128925401, -1032033107
    .word 128925401, 1032033107
    .word 31745205, 254116740
    .word -31745205, -254116740
    .word 90820089, 727004438
    .word -90820089, -727004438
    .word -15747493, -126056883
    .word 15747493, 126056883
    .word 26084653, 208804667
    .word -26084653, -208804667
    .word 81578196, 653024140
    .word -81578196, -653024140
    .word -42006164, -336254544
    .word 42006164, 336254544
    .word 119422136, 955960556
    .word -119422136, -955960556
    .word 131649596, 1053839977
    .word -131649596, -1053839977
    .word 16401425, 131291534
    .word -16401425, -131291534
    .word -51200060, -409850631
    .word 51200060, 409850631
    .word 45555636, 364667662
    .word -45555636, -364667662
    .word -45052207, -360637770
    .word 45052207, 360637770
    .word 34121762, 273140807
    .word -34121762, -273140807
    .word 45842950, 366967578
    .word -45842950, -366967578
    .word 27273418, 218320596
    .word -27273418, -218320596
    .word -113005484, -904595990
    .word 113005484, 904595990
    .word 35837229, 286872924
    .word -35837229, -286872924
    .word -121332824, -971255396
    .word 121332824, 971255396
    .word 47488058, 380136479
    .word -47488058, -380136479
    .word -108149749, -865726386
    .word 108149749, 865726386
    .word 54692928, 437810641
    .word -54692928, -437810641
    .word -61586562, -492993393
    .word 61586562, 492993393
    .word -127014424, -1016735955
    .word 127014424, 1016735955
    .word 127452960, 1020246385
    .word -127452960, -1020246385
    .word -50925505, -407652850
    .word 50925505, 407652850
    .word -50074309, -400839123
    .word 50074309, 400839123
    .word 76320289, 610935195
    .word -76320289, -610935195
    .word -12839572, -102779307
    .word 12839572, 102779307
    .word 110540941, 884867605
    .word -110540941, -884867605
    .word -96674195, -773865887
    .word 96674195, 773865887
    .word 75287936, 602671327
    .word -75287936, -602671327
    .word -115044796, -920920450
    .word 115044796, 920920450
    .word 109583034, 877199669
    .word -109583034, -877199669
    .word -41677844, -333626380
    .word 41677844, 333626380
    .word 6146399, 49201222
    .word -6146399, -49201222
    .word 66429598, 531761343
    .word -66429598, -531761343
    .word 46627160, 373245089
    .word -46627160, -373245089
    .word 124824741, 999207792
    .word -124824741, -999207792
    .word 361943, 2897312
    .word -361943, -2897312
    .word -16639045, -133193654
    .word 16639045, 133193654
    .word -67729266, -542165037
    .word 67729266, 542165037
    .word 21344664, 170861597
    .word -21344664, -170861597
    .word 85399664, 683614555
    .word -85399664, -683614555
    .word 20097467, 160877927
    .word -20097467, -160877927
    .word 126142805, 1009758744
    .word -126142805, -1009758744
    .word -6966731, -55767886
    .word 6966731, 55767886
    .word 120539556, 964905376
    .word -120539556, -964905376
    .word -104286389, -834800631
    .word 104286389, 834800631
    .word 89014870, 712553866
    .word -89014870, -712553866
    .word -1892507, -15149302
    .word 1892507, 15149302
    .word -113356605, -907406674
    .word 113356605, 907406674
    .word -30118176, -241092558
    .word 30118176, 241092558
    .word -42387662, -339308392
    .word 42387662, 339308392
    .word 103830774, 831153485
    .word -103830774, -831153485
    .word -81362595, -651298278
    .word 81362595, 651298278
    .word -75494166, -604322175
    .word 75494166, 604322175
    .word -110165306, -881860690
    .word 110165306, 881860690
    .word -80682354, -645853027
    .word 80682354, 645853027
    .word -55185143, -441750766
    .word 55185143, 441750766
    .word -100840673, -807218068
    .word 100840673, 807218068
    .word -132005654, -1056690181
    .word 132005654, 1056690181
    .word 65693302, 525867378
    .word -65693302, -525867378
    .word 48097641, 385016122
    .word -48097641, -385016122
    .word -34637442, -277268766
    .word 34637442, 277268766
    .word 35205494, 281815958
    .word -35205494, -281815958
    .word -122246870, -978572229
    .word 122246870, 978572229
    .word 84472860, 676195595
    .word -84472860, -676195595
    .word -94484126, -756334635
    .word 94484126, 756334635
    .word -14782829, -118334857
    .word 14782829, 118334857
    .word -14561775, -116565345
    .word 14561775, 116565345
    .word 27379908, 219173036
    .word -27379908, -219173036
    .word -56227049, -450091104
    .word 56227049, 450091104
    .word -121933950, -976067341
    .word 121933950, 976067341
    .word 13067064, 104600355
    .word -13067064, -104600355
    .word 99745014, 798447443
    .word -99745014, -798447443
    .word 84759658, 678491380
    .word -84759658, -678491380
    .word -115677801, -925987583
    .word 115677801, 925987583
    .word 84290247, 674733798
    .word -84290247, -674733798
    .word -85645649, -685583636
    .word 85645649, 685583636
    .word -73248749, -586347868
    .word 73248749, 586347868
    .word 61088290, 489004783
    .word -61088290, -489004783
    .word -93069016, -745006841
    .word 93069016, 745006841
    .word 14036519, 112360731
    .word -14036519, -112360731
    .word 95014288, 760578521
    .word -95014288, -760578521
    .word 133217946, 1066394440
    .word -133217946, -1066394440
    .word 81658719, 653668717
    .word -81658719, -653668717
    .word 20459843, 163778706
    .word -20459843, -163778706
    .word 2605472, 20856506
    .word -2605472, -20856506
    .word -73171330, -585728138
    .word 73171330, 585728138
    .word -96077656, -769090661
    .word 96077656, 769090661
    .word 106055787, 848964460
    .word -106055787, -848964460
    .word -117615011, -941494727
    .word 117615011, 941494727
    .word -661002, -5291246
    .word 661002, 5291246
    .word 14690574, 117596367
    .word -14690574, -117596367
    .word -67471480, -540101490
    .word 67471480, 540101490
    .word 38637400, 309287973
    .word -38637400, -309287973
    .word 12157829, 97322032
    .word -12157829, -97322032
    .word 131515345, 1052765313
    .word -131515345, -1052765313
    .word -18901143, -151301491
    .word 18901143, 151301491
    .word 78600981, 629191874
    .word -78600981, -629191874
    .word 79691398, 637920537
    .word -79691398, -637920537
    .word -85034528, -680691683
    .word 85034528, 680691683
    .word -40036210, -320485288
    .word 40036210, 320485288
    .word -98069413, -785034448
    .word 98069413, 785034448
    .word 44223797, 354006443
    .word -44223797, -354006443
    .word 96262358, 770569179
    .word -96262358, -770569179
    .word 106712339, 854220083
    .word -106712339, -854220083
    .word 35866541, 287107563
    .word -35866541, -287107563
    .word -112666230, -901880301
    .word 112666230, 901880301
    .word 119958553, 960254513
    .word -119958553, -960254513
    .word 57791657, 462615612
    .word -57791657, -462615612
    .word -70590718, -565070634
    .word 70590718, 565070634
    .word -68817564, -550876738
    .word 68817564, 550876738
    .word -115002134, -920578945
    .word 115002134, 920578945
    .word 108086329, 865218716
    .word -108086329, -865218716
    .word -17858354, -142954084
    .word 17858354, 142954084
    .word -40490817, -324124365
    .word 40490817, 324124365
    .word -49414510, -395557508
    .word 49414510, 395557508
    .word 72760719, 582441244
    .word -72760719, -582441244
    .word -57618341, -461228238
    .word 57618341, 461228238
    .word 76663950, 613686162
    .word -76663950, -613686162
    .word -73308017, -586822302
    .word 73308017, 586822302
    .word 31147538, 249332484
    .word -31147538, -249332484
    .word 53197579, 425840543
    .word -53197579, -425840543
    .word -53235478, -426143920
    .word 53235478, 426143920
    .word -6976342, -55844821
    .word 6976342, 55844821
    .word 64590130, 517036612
    .word -64590130, -517036612
    .word -73617224, -589297468
    .word 73617224, 589297468
    .word 18231904, 145944309
    .word -18231904, -145944309
    .word -15881323, -127128176
    .word 15881323, 127128176
    .word -58104268, -465118028
    .word 58104268, 465118028
    .word 57030299, 456521029
    .word -57030299, -456521029
    .word 15778675, 126306491
    .word -15778675, -126306491
    .word -77364038, -619290286
    .word 77364038, 619290286
    .word -133707842, -1070316001
    .word 133707842, 1070316001
    .word 47646620, 381405750
    .word -47646620, -381405750
    .word 82643231, 661549623
    .word -82643231, -661549623
    .word -25343096, -202868588
    .word 25343096, 202868588
    .word -18759269, -150165805
    .word 18759269, 150165805
    .word -46056828, -368679647
    .word 46056828, 368679647
    .word -116018744, -928716792
    .word 116018744, 928716792
    .word -49119459, -393195658
    .word 49119459, 393195658
    .word 77293901, 618728848
    .word -77293901, -618728848
    .word -89535838, -716724155
    .word 89535838, 716724155
    .word -16850576, -134886936
    .word 16850576, 134886936
    .word 92804983, 742893287
    .word -92804983, -742893287
    .word 19279276, 154328402
    .word -19279276, -154328402
    .word -56360257, -451157419
    .word 56360257, 451157419
    .word 132347299, 1059425010
    .word -132347299, -1059425010
    .word 68341243, 547063843
    .word -68341243, -547063843
    .word -12509264, -100135229
    .word 12509264, 100135229
    .word -88018073, -704574620
    .word 88018073, 704574620
    .word 39022822, 312373232
    .word -39022822, -312373232
    .word 82222900, 658184922
    .word -82222900, -658184922
    .word -26605614, -212974901
    .word 26605614, 212974901
    .word 114090790, 913283741
    .word -114090790, -913283741
    .word 314270, 2515695
    .word -314270, -2515695
    .word 7633563, 61105800
    .word -7633563, -61105800
    .word -90219239, -722194702
    .word 90219239, 722194702
    .word 47396574, 379404161
    .word -47396574, -379404161
    .word 104683881, 837982509
    .word -104683881, -837982509
    .word 74590150, 597085630
    .word -74590150, -597085630
    .word 28012168, 224234205
    .word -28012168, -224234205
    .word -133967403, -1072393757
    .word 133967403, 1072393757
    .word -91419646, -731803823
    .word 91419646, 731803823
    .word 9905612, 79293292
    .word -9905612, -79293292
    .word 43665598, 349538124
    .word -43665598, -349538124
    .word -132302883, -1059069465
    .word 132302883, 1059069465
    .word -130045342, -1040998107
    .word 130045342, 1040998107
    .word -45200690, -361826360
    .word 45200690, 361826360
    .word -126346970, -1011393062
    .word 126346970, 1011393062
    .word -37122723, -297163157
    .word 37122723, 297163157
    .word 422032, 3378318
    .word -422032, -3378318
    .word -111219355, -890298232
    .word 111219355, 890298232
    .word 20858922, 166973288
    .word -20858922, -166973288
    .word 129776307, 1038844513
    .word -129776307, -1038844513
    .word 65275396, 522522088
    .word -65275396, -522522088
    .word -101359128, -811368241
    .word 101359128, 811368241
    .word -9424638, -75443151
    .word 9424638, 75443151
    .word 96466577, 772203929
    .word -96466577, -772203929
    .word -61325924, -490907016
    .word 61325924, 490907016
    .word 74924354, 599760895
    .word -74924354, -599760895
    .word -80263281, -642498396
    .word 80263281, 642498396
    .word -93597124, -749234286
    .word 93597124, 749234286
    .word 72607977, 581218561
    .word -72607977, -581218561
    .word 18454149, 147723355
    .word -18454149, -147723355
    .word 43452737, 347834196
    .word -43452737, -347834196
    .word 53837646, 430964206
    .word -53837646, -430964206
    .word 78353719, 627212570
    .word -78353719, -627212570
    .word 7207366, 57694141
    .word -7207366, -57694141
    .word -32399662, -259355593
    .word 32399662, 259355593
    .word -97823393, -783065086
    .word 97823393, 783065086
    .word -22272260, -178286897
    .word 22272260, 178286897
    .word -39342608, -314933083
    .word 39342608, 314933083
    .word -48828690, -390868085
    .word 48828690, 390868085
    .word 87572164, 701005169
    .word -87572164, -701005169
    .word -97713098, -782182187
    .word 97713098, 782182187
    .word 74773536, 598553614
    .word -74773536, -598553614
    .word -101194381, -810049460
    .word 101194381, 810049460
    .word -99697577, -798067715
    .word 99697577, 798067715
    .word 20917042, 167438532
    .word -20917042, -167438532
    .word 99540726, 796812141
    .word -99540726, -796812141
    .word -49893030, -399388006
    .word 49893030, 399388006
    .word -94539904, -756781132
    .word 94539904, 756781132
    .word 37392417, 299322027
    .word -37392417, -299322027
    .word -483609, -3871235
    .word 483609, 3871235
    .word 13589568, 108782939
    .word -13589568, -108782939
    .word 89902633, 719660307
    .word -89902633, -719660307
    .word 5573299, 44613622
    .word -5573299, -44613622
    .word -48943096, -391783892
    .word 48943096, 391783892
    .word 56649772, 453474953
    .word -56649772, -453474953
    .word 126813599, 1015128373
    .word -126813599, -1015128373
    .word 55170990, 441637472
    .word -55170990, -441637472
    .word 95657180, 765724798
    .word -95657180, -765724798
    .word 129880512, 1039678662
    .word -129880512, -1039678662
    .word 88857280, 711292376
    .word -88857280, -711292376
    .word -15410185, -123356771
    .word 15410185, 123356771
    .word 31605180, 252995855
    .word -31605180, -252995855
    .word 45858220, 367089812
    .word -45858220, -367089812
    .word -48236032, -386123926
    .word 48236032, 386123926
    .word 79031376, 632637137
    .word -79031376, -632637137
    .word -45778167, -366448997
    .word 45778167, 366448997
    .word 90151672, 721653836
    .word -90151672, -721653836
    .word 30213419, 241854968
    .word -30213419, -241854968
    .word -24396432, -195290651
    .word 24396432, 195290651
    .word -924354, -7399348
    .word 924354, 7399348
    .word -101625078, -813497140
    .word 101625078, 813497140
    .word -26917344, -215470264
    .word 26917344, 215470264
    .word -4454427, -35657179
    .word 4454427, 35657179
    .word 71870909, 575318416
    .word -71870909, -575318416
    .word -116959492, -936247373
    .word 116959492, 936247373
    .word -106818942, -855073428
    .word 106818942, 855073428
    .word 116370751, 931534568
    .word -116370751, -931534568
    .word 4357631, 34882338
    .word -4357631, -34882338
    .word -2669448, -21368626
    .word 2669448, 21368626
    .word 11725122, 93858262
    .word -11725122, -93858262
    .word 111219802, 890301810
    .word -111219802, -890301810
    .word 125798003, 1006998643
    .word -125798003, -1006998643
    .word 111087071, 889239313
    .word -111087071, -889239313
    .word 108816479, 871063484
    .word -108816479, -871063484
    .word -82271734, -658575832
    .word 82271734, 658575832
    .word 99581784, 797140805
    .word -99581784, -797140805
    .word 11260314, 90137527
    .word -11260314, -90137527
    .word 101304524, 810931142
    .word -101304524, -810931142
    .word 44177825, 353638442
    .word -44177825, -353638442
    .word -116625571, -933574373
    .word 116625571, 933574373
    .word -106707906, -854184598
    .word 106707906, 854184598
    .word -64234229, -514187665
    .word 64234229, 514187665
    .word -26599592, -212926695
    .word 26599592, 212926695
    .word 96355757, 771316828
    .word -96355757, -771316828
    .word -96777670, -774694193
    .word 96777670, 774694193
    .word 113839050, 911268591
    .word -113839050, -911268591
    .word -123889326, -991719902
    .word 123889326, 991719902
    .word 95489327, 764381154
    .word -95489327, -764381154
    .word 110157014, 881794313
    .word -110157014, -881794313
    .word 20410654, 163384954
    .word -20410654, -163384954
    .word -42486179, -340097009
    .word 42486179, 340097009
    .word 28753423, 230167866
    .word -28753423, -230167866
    .word 32471301, 259929055
    .word -32471301, -259929055
    .word -7803580, -62466766
    .word 7803580, 62466766
    .word -63746509, -510283522
    .word 63746509, 510283522
    .word 53197835, 425842592
    .word -53197835, -425842592
    .word -55206410, -441921006
    .word 55206410, 441921006
    .word 20600406, 164903897
    .word -20600406, -164903897
    .word -61417991, -491644002
    .word 61417991, 491644002
    .word 76668559, 613723057
    .word -76668559, -613723057
    .word 9558634, 76515773
    .word -9558634, -76515773
    .word 18066234, 144618139
    .word -18066234, -144618139
    .word -50939713, -407766583
    .word 50939713, 407766583
    .word 17531570, 140338215
    .word -17531570, -140338215
    .word -126330655, -1011262462
    .word 126330655, 1011262462
    .word 4320939, 34588623
    .word -4320939, -34588623
    .word -5218053, -41769918
    .word 5218053, 41769918
    .word -75863016, -607274777
    .word 75863016, 607274777
    .word 4959944, 39703785
    .word -4959944, -39703785
    .word -108477719, -868351749
    .word 108477719, 868351749
    .word 56288687, 450584509
    .word -56288687, -450584509
    .word 19325746, 154700389
    .word -19325746, -154700389
    .word 10516507, 84183437
    .word -10516507, -84183437
    .word 51536029, 412540025
    .word -51536029, -412540025
    .word -96160089, -769750528
    .word 96160089, 769750528
    .word 83240954, 666334328
    .word -83240954, -666334328
    .word 108141479, 865660186
    .word -108141479, -865660186
    .word -119598178, -957369753
    .word 119598178, 957369753
    .word -36408631, -291446932
    .word 36408631, 291446932
    .word -109055377, -872975835
    .word 109055377, 872975835
    .word -132418330, -1059993605
    .word 132418330, 1059993605
    .word -74206656, -594015804
    .word 74206656, 594015804
    .word -104978103, -840337722
    .word 104978103, 840337722
    .word 106061064, 849006701
    .word -106061064, -849006701
    .word -40959832, -327878776
    .word 40959832, 327878776
    .word 65321159, 522888416
    .word -65321159, -522888416
    .word 16714039, 133793973
    .word -16714039, -133793973
    .word -58797995, -470671233
    .word 58797995, 470671233
    .word 112981214, 904401712
    .word -112981214, -904401712
    .word -73504928, -588398552
    .word 73504928, 588398552
    .word -7980933, -63886457
    .word 7980933, 63886457
    .word 55940954, 447800946
    .word -55940954, -447800946
    .word 98749872, 790481445
    .word -98749872, -790481445
    .word 113340396, 907276923
    .word -113340396, -907276923
    .word 68407152, 547591437
    .word -68407152, -547591437
    .word 95931851, 767923508
    .word -95931851, -767923508
    .word 106881622, 855575174
    .word -106881622, -855575174
    .word 113251246, 906563287
    .word -113251246, -906563287
    .word -75196492, -601939328
    .word 75196492, 601939328
    .word 61804390, 494737082
    .word -61804390, -494737082
    .word -124840172, -999331316
    .word 124840172, 999331316
    .word 23999138, 192110358
    .word -23999138, -192110358
    .word -88380662, -707477103
    .word 88380662, 707477103
    .word 42076601, 336818384
    .word -42076601, -336818384
    .word -53910415, -431546714
    .word 53910415, 431546714
    .word 122900818, 983807008
    .word -122900818, -983807008
    .word 28273793, 226328483
    .word -28273793, -226328483
    .word -15175377, -121477159
    .word 15175377, 121477159
    .word 81870110, 655360878
    .word -81870110, -655360878
    .word -64705627, -517961152
    .word 64705627, 517961152
    .word 56456076, 451924439
    .word -56456076, -451924439
    .word -104159279, -833783130
    .word 104159279, 833783130
    .word 108036014, 864815951
    .word -108036014, -864815951
    .word -31175436, -249555804
    .word 31175436, 249555804
    .word 66025985, 528530467
    .word -66025985, -528530467
    .word -97836424, -783169398
    .word 97836424, 783169398
    .word 31943614, 255704981
    .word -31943614, -255704981
    .word 110192120, 882075333
    .word -110192120, -882075333
    .word 11488186, 91961617
    .word -11488186, -91961617
    .word 96859993, 775353179
    .word -96859993, -775353179
    .word 28440281, 227661201
    .word -28440281, -227661201
    .word -96836087, -775161814
    .word 96836087, 775161814
    .word -103506110, -828554586
    .word 103506110, 828554586
    .word -66878411, -535354040
    .word 66878411, 535354040
    .word -49425724, -395647274
    .word 49425724, 395647274
    .word -101058157, -808959002
    .word 101058157, 808959002
    .word 83666550, 669741175
    .word -83666550, -669741175
    .word -15238510, -121982532
    .word 15238510, 121982532
    .word 127794996, 1022984344
    .word -127794996, -1022984344
    .word 115966046, 928294951
    .word -115966046, -928294951
    .word -118196214, -946147191
    .word 118196214, 946147191
    .word -16868348, -135029199
    .word 16868348, 135029199
    .word -25143008, -201266907
    .word 25143008, 201266907
    .word -42539963, -340527544
    .word 42539963, 340527544
    .word -109339441, -875249735
    .word 109339441, 875249735
    .word 113659986, 909835204
    .word -113659986, -909835204
    .word 81027692, 648617418
    .word -81027692, -648617418
    .word 133014119, 1064762828
    .word -133014119, -1064762828
    .word -30595871, -244916452
    .word 30595871, 244916452
    .word -38485616, -308072960
    .word 38485616, 308072960
    .word -74115310, -593284590
    .word 74115310, 593284590
    .word -103090310, -825226155
    .word 103090310, 825226155
    .word -52798979, -422649795
    .word 52798979, 422649795
    .word 37224330, 297976509
    .word -37224330, -297976509
    .word 68234473, 546209162
    .word -68234473, -546209162
    .word 61171572, 489671446
    .word -61171572, -489671446
    .word 10525209, 84253096
    .word -10525209, -84253096
    .word 87727703, 702250241
    .word -87727703, -702250241
    .word 75499725, 604366674
    .word -75499725, -604366674
    .word -29941786, -239680577
    .word 29941786, 239680577
    .word 133772306, 1070832028
    .word -133772306, -1070832028
    .word 98922698, 791864897
    .word -98922698, -791864897
    .word -103846558, -831279834
    .word 103846558, 831279834
    .word -6380775, -51077375
    .word 6380775, 51077375
    .word -14527469, -116290730
    .word 14527469, 116290730
    .word 24710663, 197806034
    .word -24710663, -197806034
    .word -129686296, -1038123985
    .word 129686296, 1038123985
    .word 67170803, 537694605
    .word -67170803, -537694605
    .word -21979690, -175944908
    .word 21979690, 175944908
    .word 75851027, 607178806
    .word -75851027, -607178806
    .word 83151061, 665614745
    .word -83151061, -665614745
    .word -126206409, -1010267887
    .word 126206409, 1010267887
    .word 90607280, 725300926
    .word -90607280, -725300926
    .word 55020478, 440432641
    .word -55020478, -440432641
    .word 25952670, 207748159
    .word -25952670, -207748159
    .word 128913628, 1031938866
    .word -128913628, -1031938866
    .word 21168874, 169454418
    .word -21168874, -169454418
    .word -56932316, -455736686
    .word 56932316, 455736686
    .word 47244884, 378189899
    .word -47244884, -378189899
    .word -41429631, -331639463
    .word 41429631, 331639463
    .word -22740790, -182037426
    .word 22740790, 182037426
    .word 132142397, 1057784793
    .word -132142397, -1057784793
    .word -34422968, -275551927
    .word 34422968, 275551927
    .word -10049732, -80446957
    .word 10049732, 80446957
    .word -107780798, -862772976
    .word 107780798, 862772976
    .word 51475784, 412057771
    .word -51475784, -412057771
    .word 95199981, 762064973
    .word -95199981, -762064973
    .word 102538231, 820806826
    .word -102538231, -820806826
    .word -68759687, -550413440
    .word 68759687, 550413440
    .word -67690426, -541854127
    .word 67690426, 541854127
    .word 86485179, 692303978
    .word -86485179, -692303978
    .word 119609866, 957463314
    .word -119609866, -957463314
    .word -20042781, -160440172
    .word 20042781, 160440172
    .word -43262543, -346311715
    .word 43262543, 346311715
    .word 71570792, 572916014
    .word -71570792, -572916014
    .word 99131864, 793539247
    .word -99131864, -793539247
    .word -12357717, -98922113
    .word 12357717, 98922113
    .word 28391053, 227267136
    .word -28391053, -227267136
    .word -103496378, -828476683
    .word 103496378, 828476683
    .word -95139222, -761578604
    .word 95139222, 761578604
    .word 99279605, 794721897
    .word -99279605, -794721897
    .word 48125321, 385237697
    .word -48125321, -385237697
    .word 123607101, 989460723
    .word -123607101, -989460723
    .word -41650489, -333407406
    .word 41650489, 333407406
    .word -7446495, -59608342
    .word 7446495, 59608342
    .word -108088934, -865239569
    .word 108088934, 865239569
    .word -65604153, -525153750
    .word 65604153, 525153750
    .word -130004621, -1040672140
    .word 130004621, 1040672140
    .word -126713515, -1014327212
    .word 126713515, 1014327212
    .word -61536839, -492595367
    .word 61536839, 492595367
    .word 89589924, 717157107
    .word -89589924, -717157107
    .word 65988537, 528230700
    .word -65988537, -528230700
    .word -116455545, -932213334
    .word 116455545, 932213334
    .word -105817842, -847059737
    .word 105817842, 847059737
    .word 37922886, 303568370
    .word -37922886, -303568370
    .word 46681709, 373681748
    .word -46681709, -373681748
    .word 54335186, 434946957
    .word -54335186, -434946957
    .word -88041887, -704765248
    .word 88041887, 704765248
    .word 29545467, 236508088
    .word -29545467, -236508088
    .word -8635873, -69129177
    .word 8635873, 69129177
    .word 102531445, 820752505
    .word -102531445, -820752505
    .word -3101417, -24826489
    .word 3101417, 24826489
    .word -19468529, -155843351
    .word 19468529, 155843351
    .word 95307836, 762928340
    .word -95307836, -762928340
    .word 2611614, 20905672
    .word -2611614, -20905672
    .word -105939037, -848029889
    .word 105939037, 848029889
    .word -97897214, -783656015
    .word 97897214, 783656015
.Lwntt_constants3:
    .word 268238849, 268238849, 268238849, 268238849
    .word 4026728449, 4026728449, 4026728449, 4026728449
    .word 97038672, 97038672, 97038672, 97038672
    .word 776878376, 776878376, 776878376, 776878376
    .word 8, 8, 8, 8
    .word 2147483648, 2147483648, 2147483648, 2147483648
    .word 3145712, 3145712, 3145712, 3145712
    .word 25184141, 25184141, 25184141, 25184141
    .word 86423667, 86423667, 86423667, 86423667
    .word -95187536, -95187536, -95187536, -95187536
    .word -762058433, -762058433, -762058433, -762058433
    .word 105897370, 105897370, 105897370, 105897370
.Lwntt_f3_1024:
    .word 1, 8
    .word 133442585, 1068323139
    .word -107305044, -859069550
    .word -58426802, -467757010
    .word -81339244, -651190896
    .word 3631729, 29075127
    .word -90947684, -728114756
    .word -75536896, -604738089
    .word 30300792, 242584009
    .word -35228891, -282037698
    .word -116914738, -936003450
    .word -93555241, -748990502
    .word -55467790, -444067563
    .word 81943665, 656029808
    .word 98724991, 790378816
    .word -127990979, -1024678325
    .word -129606198, -1037609548
    .word -93014947, -744664982
    .word 130001433, 1040773746
    .word -117631807, -941744207
    .word -131129081, -1049801542
    .word -53423951, -427704867
    .word -95398307, -763745837
    .word 93754267, 750583877
    .word 2711661, 21709188
    .word 65048873, 520772407
    .word -129076844, -1033371612
    .word -13609366, -108954728
    .word 34404097, 275434509
    .word -103210317, -826287724
    .word 46505174, 372314082
    .word -50981668, -408152282
    .word -107095923, -857395356
    .word -103787034, -830904842
    .word -30293624, -242526623
    .word 11942637, 95611123
    .word -4860571, -38913069
    .word 11081794, 88719332
    .word -101214325, -810308084
    .word -68878546, -551432247
    .word 76918016, 615795148
    .word -14482267, -115943055
    .word 52215564, 418030685
    .word -14918832, -119438135
    .word 71559708, 572897264
    .word 110786819, 886944166
    .word 67984579, 544275269
    .word -17464639, -139819518
    .word -126188716, -1010249653
    .word 112010690, 896742310
    .word -108804838, -871076696
    .word 45589645, 364984481
    .word 117587162, 941386785
    .word -96480803, -772412153
    .word -58729809, -470182842
    .word -62832928, -503031854
    .word -120743649, -966657189
    .word -124988070, -1000637445
    .word -37154006, -297449906
    .word -93249713, -746544487
    .word -36733967, -294087131
    .word 75062911, 600943430
    .word 101925636, 816002743
    .word -19888508, -159224683
    .word 29412250, 235470463
    .word -26405340, -211397551
    .word -40908242, -327505807
    .word -104649168, -837806969
    .word 76555294, 612891245
    .word 51548017, 412686395
    .word -41082266, -328899020
    .word -75186731, -601934716
    .word 13820366, 110643966
    .word 123767920, 990869091
    .word -24546140, -196513050
    .word -112465983, -900387324
    .word -71465614, -572143961
    .word 43523330, 348441845
    .word -50279506, -402530869
    .word -38832494, -310887652
    .word -17796552, -142476769
    .word -124395790, -995895732
    .word 101426189, 812004239
    .word -89499916, -716524123
    .word -105590735, -845345026
    .word -103331858, -827260765
    .word 95047625, 760938325
    .word -129706093, -1038409294
    .word 57796382, 462709953
    .word 6488075, 51942644
    .word 86877441, 695528946
    .word 29675240, 237575925
    .word 82170291, 657844145
    .word -126320757, -1011306755
    .word 24918968, 199497860
    .word -87733063, -702378939
    .word -38583562, -308894736
    .word -50809794, -406776282
    .word -22547680, -180513651
    .word -20617646, -165062062
    .word -20670559, -165485677
    .word -16948437, -135686876
    .word 3127952, 25041957
    .word 87767453, 702654261
    .word 98853020, 791403799
    .word -7807673, -62507165
    .word 102044759, 816956426
    .word -41266142, -330371106
    .word -83472765, -668271574
    .word -8924983, -71452197
    .word -91967676, -736280673
    .word 116779911, 934924043
    .word 14466423, 115816210
    .word -57924486, -463735536
    .word 58211006, 466029376
    .word -49576719, -396904452
    .word 8764521, 70167560
    .word 62253680, 498394473
    .word 13473107, 107863857
    .word 51024702, 408496806
    .word -50219428, -402049893
    .word 70309073, 562884851
    .word -105971967, -848397117
    .word -116228332, -930508177
    .word -90562610, -725031907
    .word 19330709, 154759020
    .word -35195957, -281774032
    .word 124116485, 993659654
    .word -31038762, -248492096
    .word 61737868, 494264953
    .word -111572117, -893231155
    .word 71561223, 572909393
    .word 24210948, 193829548
    .word 53585413, 428997510
    .word -15249499, -122085410
    .word 34727164, 278020940
    .word -18935704, -151596664
    .word -19777712, -158337665
    .word -123058121, -985186537
    .word -113794986, -911027141
    .word -88719717, -710277956
    .word 121321310, 971281864
    .word 99328078, 795207048
    .word 72553087, 580850121
    .word 93316167, 747076508
    .word 122168466, 978064080
    .word -62895071, -503529362
    .word -39286469, -314522114
    .word -17186069, -137589325
    .word -101457384, -812253982
    .word -121480377, -972555333
    .word 133841644, 1071517951
    .word 44441293, 355790932
    .word 11396264, 91236936
    .word 34714216, 277917280
    .word -107099875, -857426995
    .word -111305820, -891099217
    .word -46380005, -371311996
    .word -38984848, -312107377
    .word 97690615, 782097743
    .word -124852217, -999549824
    .word -116024817, -928878864
    .word -96904491, -775804141
    .word -37285314, -298501140
    .word -5867666, -46975734
    .word -76276687, -610660755
    .word 82259678, 658559765
    .word 129126155, 1033766389
    .word 33713482, 269905540
    .word -73893407, -591580540
    .word -95584845, -765239235
    .word 9543039, 76400269
    .word -48380745, -387329647
    .word 71166630, 569750335
    .word 68565592, 548926780
    .word 102259006, 818671658
    .word -69000614, -552409507
    .word 79796610, 638840779
    .word 126393206, 1011886772
    .word -107673961, -862023049
    .word 42922025, 343627879
    .word -115757316, -926737287
    .word 43194919, 345812631
    .word -4628868, -37058086
    .word -29053634, -232599432
    .word 57089553, 457051177
    .word 12287829, 98374683
    .word -8403776, -67279485
    .word 2752907, 22039398
    .word 44967152, 360000887
    .word -91913168, -735844290
    .word -27665242, -221484155
    .word -20769484, -166277657
    .word 13806275, 110531155
    .word -129604674, -1037597347
    .word -51562949, -412805939
    .word -45426582, -363679021
    .word -104780187, -838855889
    .word 102450150, 820201931
    .word 116554065, 933115951
    .word -20183790, -161588670
    .word 49990984, 400221001
    .word 44036641, 352551343
    .word 23988789, 192050974
    .word 71697029, 573996638
    .word 111271018, 890820597
    .word -3270428, -26182601
    .word 47870358, 383243559
    .word 21397169, 171302817
    .word -99590441, -797307490
    .word 65090038, 521101969
    .word 39784859, 318512156
    .word 131619706, 1053729419
    .word -75380099, -603482794
    .word -7637510, -61144864
    .word -130648283, -1045952338
    .word -102778035, -822826933
    .word 109556694, 877095953
    .word -82332204, -659140398
    .word -128373945, -1027744299
    .word -41818375, -334792208
    .word -101201243, -810203352
    .word -71410868, -571705672
    .word 6229225, 49870326
    .word 126813619, 1015252541
    .word 75739539, 606360421
    .word 17083673, 136769557
    .word -66747065, -534367901
    .word 129033063, 1033021107
    .word 5926701, 47448360
    .word -47474119, -380071323
    .word -106874234, -855620544
    .word -72022934, -576605789
    .word 115891776, 927813756
    .word -118064278, -945206510
    .word 67861489, 543289827
    .word -127572623, -1021329024
    .word -29247516, -234151625
    .word 115288331, 922982657
    .word -76299803, -610845819
    .word -98010531, -784658946
    .word -80352293, -643289501
    .word 45063799, 360774630
    .word 77978256, 624283284
    .word -87872672, -703496630
    .word -99892079, -799722363
    .word 95839050, 767274366
    .word 9693497, 77604815
    .word 46464384, 371987522
    .word -71299910, -570817357
    .word 12349704, 98870046
    .word 91532030, 732792951
    .word -48854145, -391119623
    .word -58438625, -467851663
    .word 7888119, 63151205
    .word -98588829, -789288721
    .word -25903813, -207382395
    .word -37928749, -303652393
    .word 10584665, 84739385
    .word -130306600, -1043216871
    .word -11321651, -90639594
    .word 27283207, 218425635
    .word -119221994, -954475027
    .word 130102142, 1041580008
    .word -14673942, -117477579
    .word 91943235, 736085002
    .word -70834905, -567094590
    .word 56887308, 455432031
    .word -36239908, -290131762
    .word 36141659, 289345194
    .word 73547249, 588809247
    .word -51761540, -414395831
    .word 115262638, 922776963
    .word 12331710, 98725989
    .word -68405061, -547641591
    .word 14872489, 119067119
    .word 45387332, 363364791
    .word 115084511, 921350902
    .word 2358701, 18883439
    .word -38495666, -308191053
    .word 6729992, 53879398
    .word 107713434, 862339065
    .word -70042133, -560747766
    .word -44818786, -358813089
    .word -6726563, -53851946
    .word 119672986, 958085607
    .word -123491764, -988658223
    .word 73734931, 590311803
    .word 62861847, 503263375
    .word -5461299, -43722415
    .word -42574134, -340842711
    .word 28976819, 231984462
    .word 30119358, 241131473
    .word -86923890, -695900810
    .word -109222062, -874416935
    .word -16234804, -129973627
    .word -47827327, -382899058
    .word -42562577, -340750188
    .word 119788763, 959012502
    .word -26075223, -208754680
    .word 99947178, 800163478
    .word 30300775, 242583873
    .word 110396805, 883821767
    .word 97837916, 783277014
    .word 94983846, 760427719
    .word -13894887, -111240571
    .word 20204272, 161752647
    .word 35402525, 283427788
    .word 83180857, 665934599
    .word -108241964, -866570404
    .word -30601498, -244991420
    .word -28358813, -227036790
    .word 131613045, 1053676091
    .word 7106802, 56896088
    .word -105272011, -842793365
    .word 103948789, 832199830
    .word 123690118, 990246218
    .word 60106235, 481202321
    .word 36869878, 295175216
    .word 75048436, 600827545
    .word 108459410, 868311247
    .word 117687682, 942191534
    .word 280303, 2244068
    .word 58843299, 471091428
    .word -35371113, -283176307
    .word 115044689, 921032093
    .word 131576370, 1053382476
    .word 18101932, 144921599
    .word -24936990, -199642142
    .word -53252522, -426332430
    .word -112014760, -896774894
    .word -87085736, -697196527
    .word -6906737, -55294395
    .word 19876764, 159130662
    .word -127774632, -1022946280
    .word 30729474, 246015979
    .word 50295188, 402656417
    .word -114049434, -913064217
    .word -77603679, -621284472
    .word -89043839, -712872833
    .word 80515247, 644594088
    .word -92600743, -741348921
    .word 89970380, 720290594
    .word 76485970, 612336246
    .word 30970940, 247949122
    .word -25972478, -207932117
    .word -102184783, -818077439
    .word 126726593, 1014555823
    .word -34172914, -273583690
    .word -121446269, -972282269
    .word 116740992, 934612463
    .word -65143703, -521531603
    .word -63557131, -508829724
    .word 110195071, 882206712
    .word 105803468, 847048137
    .word 27376993, 219176473
    .word -24684128, -197617763
    .word -63856509, -511226504
    .word -47518942, -380430170
    .word 54232162, 434175294
    .word -128837141, -1031452583
    .word -103683814, -830078477
    .word 116672775, 934066327
    .word 103853865, 831439882
    .word -5320944, -42598752
    .word 50289814, 402613393
    .word 36181002, 289660168
    .word -133822573, -1071365271
    .word 57136779, 457429261
    .word -31711367, -253876880
    .word -28076412, -224775926
    .word 111641318, 893785168
    .word -101852312, -815415721
    .word 15496075, 124059463
    .word -82539638, -660801087
    .word -17767129, -142241212
    .word -55250148, -442325151
    .word 36369307, 291167713
    .word -38511921, -308321188
    .word -123156169, -985971495
    .word -6031393, -48286510
    .word 92098917, 737331371
    .word -24694287, -197699094
    .word -27934678, -223641223
    .word -58259282, -466415867
    .word -459157, -3675948
    .word 20887735, 167224358
    .word 18542437, 148448222
    .word -28640274, -229290128
    .word 51833340, 414970652
    .word 107131780, 857682422
    .word 109968917, 880396154
    .word 11380972, 91114510
    .word -76371261, -611417902
    .word -15406360, -123341217
    .word 115983194, 928545636
    .word -30203570, -241805663
    .word -49942973, -399836632
    .word 51242278, 410238690
    .word -51122379, -409278795
    .word 40994991, 328200308
    .word -312111, -2498718
    .word 10959597, 87741039
    .word 123095989, 985489703
    .word -34072545, -272780149
    .word -56601823, -453146477
    .word 74805955, 598886275
    .word -67116803, -537327973
    .word 115469997, 924437050
    .word 86607281, 693366082
    .word -54260458, -434401828
    .word -32509495, -260266584
    .word -56561842, -452826394
    .word -27909770, -223441813
    .word -17930061, -143545623
    .word -22603673, -180961924
    .word -78140656, -625583437
    .word 28679382, 229603222
    .word 33973545, 271987569
    .word 4000073, 32024039
    .word 61413098, 491664888
    .word 17974967, 143905135
    .word -60560977, -484842924
    .word 80518228, 644617954
    .word -98467925, -788320780
    .word -45657776, -365529929
    .word -6797791, -54422188
    .word 46604072, 373105845
    .word 70657711, 565675999
    .word -27754448, -222198326
    .word 3633928, 29092732
    .word -104004075, -832642442
    .word 10858468, 86931414
    .word 36171865, 289587019
    .word 15085836, 120775146
    .word 90330712, 723175363
    .word 18668997, 149461444
    .word -121254563, -970747497
    .word -78088128, -625162905
    .word -116817806, -935227426
    .word 17556350, 140553744
    .word -118383974, -947765953
    .word -18008862, -144176493
    .word 67614240, 541310386
    .word -26605439, -212999517
    .word 67499548, 540392177
    .word 80443134, 644016762
    .word 30975027, 247981842
    .word 24292400, 194481642
    .word -87381496, -699564342
    .word 68962429, 552103803
    .word -119729231, -958535897
    .word -31706541, -253838244
    .word -75637651, -605544720
    .word -41522456, -332423121
    .word 117670384, 942053049
    .word -94259382, -754627759
    .word 8659331, 69325423
    .word -92533149, -740807773
    .word -59714453, -478065768
    .word 77818794, 623006653
    .word 10290379, 82383371
    .word 20856539, 166974607
    .word -57641592, -461470726
    .word 106915679, 855952347
    .word 51369577, 411257829
    .word 26676064, 213564931
    .word 11345311, 90829013
    .word 53025163, 424512224
    .word -105652110, -845836386
    .word -5209716, -41708276
    .word -126336372, -1011431767
    .word -1666775, -13343973
    .word 60678143, 485780939
    .word 15604219, 124925250
    .word -49464749, -396008035
    .word -133598876, -1069574384
    .word 71001408, 568427591
    .word 41741428, 334176181
    .word 9514119, 76168739
    .word -55618382, -445273182
    .word 77795029, 622816394
    .word -133069268, -1065334414
    .word -21510244, -172208080
    .word 51025514, 408503307
    .word -63335404, -507054608
    .word 116239270, 930595745
    .word -70258918, -562483317
    .word 91301243, 730945302
    .word -92226001, -738348788
    .word -64505224, -516420027
    .word 55540912, 444652968
    .word 50385481, 403379290
    .word 64658589, 517647847
    .word 83523158, 668675014
    .word 101405307, 811837060
    .word 95842375, 767300985
    .word 39232376, 314089053
    .word 14862254, 118985179
    .word 132748965, 1062770112
    .word -55876804, -447342073
    .word 96282750, 770826567
    .word 123518227, 988870082
    .word 121183688, 970180082
    .word -99785705, -798870747
    .word -14274391, -114278828
    .word -89315462, -715047410
    .word 47959766, 383959347
    .word 128511027, 1028841758
    .word 69947790, 559992469
    .word -75077752, -601062245
    .word -115907454, -927939272
.Lwntt_f3_512:
    .word 1, 8
    .word -107305044, -859069550
    .word -81339244, -651190896
    .word -90947684, -728114756
    .word 30300792, 242584009
    .word -116914738, -936003450
    .word -55467790, -444067563
    .word 98724991, 790378816
    .word -129606198, -1037609548
    .word 130001433, 1040773746
    .word -131129081, -1049801542
    .word -95398307, -763745837
    .word 2711661, 21709188
    .word -129076844, -1033371612
    .word 34404097, 275434509
    .word 46505174, 372314082
    .word -107095923, -857395356
    .word -30293624, -242526623
    .word -4860571, -38913069
    .word -101214325, -810308084
    .word 76918016, 615795148
    .word 52215564, 418030685
    .word 71559708, 572897264
    .word 67984579, 544275269
    .word -126188716, -1010249653
    .word -108804838, -871076696
    .word 117587162, 941386785
    .word -58729809, -470182842
    .word -120743649, -966657189
    .word -37154006, -297449906
    .word -36733967, -294087131
    .word 101925636, 816002743
    .word 29412250, 235470463
    .word -40908242, -327505807
    .word 76555294, 612891245
    .word -41082266, -328899020
    .word 13820366, 110643966
    .word -24546140, -196513050
    .word -71465614, -572143961
    .word -50279506, -402530869
    .word -17796552, -142476769
    .word 101426189, 812004239
    .word -105590735, -845345026
    .word 95047625, 760938325
    .word 57796382, 462709953
    .word 86877441, 695528946
    .word 82170291, 657844145
    .word 24918968, 199497860
    .word -38583562, -308894736
    .word -22547680, -180513651
    .word -20670559, -165485677
    .word 3127952, 25041957
    .word 98853020, 791403799
    .word 102044759, 816956426
    .word -83472765, -668271574
    .word -91967676, -736280673
    .word 14466423, 115816210
    .word 58211006, 466029376
    .word 8764521, 70167560
    .word 13473107, 107863857
    .word -50219428, -402049893
    .word -105971967, -848397117
    .word -90562610, -725031907
    .word -35195957, -281774032
    .word -31038762, -248492096
    .word -111572117, -893231155
    .word 24210948, 193829548
    .word -15249499, -122085410
    .word -18935704, -151596664
    .word -123058121, -985186537
    .word -88719717, -710277956
    .word 99328078, 795207048
    .word 93316167, 747076508
    .word -62895071, -503529362
    .word -17186069, -137589325
    .word -121480377, -972555333
    .word 44441293, 355790932
    .word 34714216, 277917280
    .word -111305820, -891099217
    .word -38984848, -312107377
    .word -124852217, -999549824
    .word -96904491, -775804141
    .word -5867666, -46975734
    .word 82259678, 658559765
    .word 33713482, 269905540
    .word -95584845, -765239235
    .word -48380745, -387329647
    .word 68565592, 548926780
    .word -69000614, -552409507
    .word 126393206, 1011886772
    .word 42922025, 343627879
    .word 43194919, 345812631
    .word -29053634, -232599432
    .word 12287829, 98374683
    .word 2752907, 22039398
    .word -91913168, -735844290
    .word -20769484, -166277657
    .word -129604674, -1037597347
    .word -45426582, -363679021
    .word 102450150, 820201931
    .word -20183790, -161588670
    .word 44036641, 352551343
    .word 71697029, 573996638
    .word -3270428, -26182601
    .word 21397169, 171302817
    .word 65090038, 521101969
    .word 131619706, 1053729419
    .word -7637510, -61144864
    .word -102778035, -822826933
    .word -82332204, -659140398
    .word -41818375, -334792208
    .word -71410868, -571705672
    .word 126813619, 1015252541
    .word 17083673, 136769557
    .word 129033063, 1033021107
    .word -47474119, -380071323
    .word -72022934, -576605789
    .word -118064278, -945206510
    .word -127572623, -1021329024
    .word 115288331, 922982657
    .word -98010531, -784658946
    .word 45063799, 360774630
    .word -87872672, -703496630
    .word 95839050, 767274366
    .word 46464384, 371987522
    .word 12349704, 98870046
    .word -48854145, -391119623
    .word 7888119, 63151205
    .word -25903813, -207382395
    .word 10584665, 84739385
    .word -11321651, -90639594
    .word -119221994, -954475027
    .word -14673942, -117477579
    .word -70834905, -567094590
    .word -36239908, -290131762
    .word 73547249, 588809247
    .word 115262638, 922776963
    .word -68405061, -547641591
    .word 45387332, 363364791
    .word 2358701, 18883439
    .word 6729992, 53879398
    .word -70042133, -560747766
    .word -6726563, -53851946
    .word -123491764, -988658223
    .word 62861847, 503263375
    .word -42574134, -340842711
    .word 30119358, 241131473
    .word -109222062, -874416935
    .word -47827327, -382899058
    .word 119788763, 959012502
    .word 99947178, 800163478
    .word 110396805, 883821767
    .word 94983846, 760427719
    .word 20204272, 161752647
    .word 83180857, 665934599
    .word -30601498, -244991420
    .word 131613045, 1053676091
    .word -105272011, -842793365
    .word 123690118, 990246218
    .word 36869878, 295175216
    .word 108459410, 868311247
    .word 280303, 2244068
    .word -35371113, -283176307
    .word 131576370, 1053382476
    .word -24936990, -199642142
    .word -112014760, -896774894
    .word -6906737, -55294395
    .word -127774632, -1022946280
    .word 50295188, 402656417
    .word -77603679, -621284472
    .word 80515247, 644594088
    .word 89970380, 720290594
    .word 30970940, 247949122
    .word -102184783, -818077439
    .word -34172914, -273583690
    .word 116740992, 934612463
    .word -63557131, -508829724
    .word 105803468, 847048137
    .word -24684128, -197617763
    .word -47518942, -380430170
    .word -128837141, -1031452583
    .word 116672775, 934066327
    .word -5320944, -42598752
    .word 36181002, 289660168
    .word 57136779, 457429261
    .word -28076412, -224775926
    .word -101852312, -815415721
    .word -82539638, -660801087
    .word -55250148, -442325151
    .word -38511921, -308321188
    .word -6031393, -48286510
    .word -24694287, -197699094
    .word -58259282, -466415867
    .word 20887735, 167224358
    .word -28640274, -229290128
    .word 107131780, 857682422
    .word 11380972, 91114510
    .word -15406360, -123341217
    .word -30203570, -241805663
    .word 51242278, 410238690
    .word 40994991, 328200308
    .word 10959597, 87741039
    .word -34072545, -272780149
    .word 74805955, 598886275
    .word 115469997, 924437050
    .word -54260458, -434401828
    .word -56561842, -452826394
    .word -17930061, -143545623
    .word -78140656, -625583437
    .word 33973545, 271987569
    .word 61413098, 491664888
    .word -60560977, -484842924
    .word -98467925, -788320780
    .word -6797791, -54422188
    .word 70657711, 565675999
    .word 3633928, 29092732
    .word 10858468, 86931414
    .word 15085836, 120775146
    .word 18668997, 149461444
    .word -78088128, -625162905
    .word 17556350, 140553744
    .word -18008862, -144176493
    .word -26605439, -212999517
    .word 80443134, 644016762
    .word 24292400, 194481642
    .word 68962429, 552103803
    .word -31706541, -253838244
    .word -41522456, -332423121
    .word -94259382, -754627759
    .word -92533149, -740807773
    .word 77818794, 623006653
    .word 20856539, 166974607
    .word 106915679, 855952347
    .word 26676064, 213564931
    .word 53025163, 424512224
    .word -5209716, -41708276
    .word -1666775, -13343973
    .word 15604219, 124925250
    .word -133598876, -1069574384
    .word 41741428, 334176181
    .word -55618382, -445273182
    .word -133069268, -1065334414
    .word 51025514, 408503307
    .word 116239270, 930595745
    .word 91301243, 730945302
    .word -64505224, -516420027
    .word 50385481, 403379290
    .word 83523158, 668675014
    .word 95842375, 767300985
    .word 14862254, 118985179
    .word -55876804, -447342073
    .word 123518227, 988870082
    .word -99785705, -798870747
    .word -89315462, -715047410
    .word 128511027, 1028841758
    .word -75077752, -601062245
.Lwntt_f3_256:
    .word 1, 8
    .word -81339244, -651190896
    .word 30300792, 242584009
    .word -55467790, -444067563
    .word -129606198, -1037609548
    .word -131129081, -1049801542
    .word 2711661, 21709188
    .word 34404097, 275434509
    .word -107095923, -857395356
    .word -4860571, -38913069
    .word 76918016, 615795148
    .word 71559708, 572897264
    .word -126188716, -1010249653
    .word 117587162, 941386785
    .word -120743649, -966657189
    .word -36733967, -294087131
    .word 29412250, 235470463
    .word 76555294, 612891245
    .word 13820366, 110643966
    .word -71465614, -572143961
    .word -17796552, -142476769
    .word -105590735, -845345026
    .word 57796382, 462709953
    .word 82170291, 657844145
    .word -38583562, -308894736
    .word -20670559, -165485677
    .word 98853020, 791403799
    .word -83472765, -668271574
    .word 14466423, 115816210
    .word 8764521, 70167560
    .word -50219428, -402049893
    .word -90562610, -725031907
    .word -31038762, -248492096
    .word 24210948, 193829548
    .word -18935704, -151596664
    .word -88719717, -710277956
    .word 93316167, 747076508
    .word -17186069, -137589325
    .word 44441293, 355790932
    .word -111305820, -891099217
    .word -124852217, -999549824
    .word -5867666, -46975734
    .word 33713482, 269905540
    .word -48380745, -387329647
    .word -69000614, -552409507
    .word 42922025, 343627879
    .word -29053634, -232599432
    .word 2752907, 22039398
    .word -20769484, -166277657
    .word -45426582, -363679021
    .word -20183790, -161588670
    .word 71697029, 573996638
    .word 21397169, 171302817
    .word 131619706, 1053729419
    .word -102778035, -822826933
    .word -41818375, -334792208
    .word 126813619, 1015252541
    .word 129033063, 1033021107
    .word -72022934, -576605789
    .word -127572623, -1021329024
    .word -98010531, -784658946
    .word -87872672, -703496630
    .word 46464384, 371987522
    .word -48854145, -391119623
    .word -25903813, -207382395
    .word -11321651, -90639594
    .word -14673942, -117477579
    .word -36239908, -290131762
    .word 115262638, 922776963
    .word 45387332, 363364791
    .word 6729992, 53879398
    .word -6726563, -53851946
    .word 62861847, 503263375
    .word 30119358, 241131473
    .word -47827327, -382899058
    .word 99947178, 800163478
    .word 94983846, 760427719
    .word 83180857, 665934599
    .word 131613045, 1053676091
    .word 123690118, 990246218
    .word 108459410, 868311247
    .word -35371113, -283176307
    .word -24936990, -199642142
    .word -6906737, -55294395
    .word 50295188, 402656417
    .word 80515247, 644594088
    .word 30970940, 247949122
    .word -34172914, -273583690
    .word -63557131, -508829724
    .word -24684128, -197617763
    .word -128837141, -1031452583
    .word -5320944, -42598752
    .word 57136779, 457429261
    .word -101852312, -815415721
    .word -55250148, -442325151
    .word -6031393, -48286510
    .word -58259282, -466415867
    .word -28640274, -229290128
    .word 11380972, 91114510
    .word -30203570, -241805663
    .word 40994991, 328200308
    .word -34072545, -272780149
    .word 115469997, 924437050
    .word -56561842, -452826394
    .word -78140656, -625583437
    .word 61413098, 491664888
    .word -98467925, -788320780
    .word 70657711, 565675999
    .word 10858468, 86931414
    .word 18668997, 149461444
    .word 17556350, 140553744
    .word -26605439, -212999517
    .word 24292400, 194481642
    .word -31706541, -253838244
    .word -94259382, -754627759
    .word 77818794, 623006653
    .word 106915679, 855952347
    .word 53025163, 424512224
    .word -1666775, -13343973
    .word -133598876, -1069574384
    .word -55618382, -445273182
    .word 51025514, 408503307
    .word 91301243, 730945302
    .word 50385481, 403379290
    .word 95842375, 767300985
    .word -55876804, -447342073
    .word -99785705, -798870747
    .word 128511027, 1028841758
.Lwntt_f3_128:
    .word 1, 8
    .word 30300792, 242584009
    .word -129606198, -1037609548
    .word 2711661, 21709188
    .word -107095923, -857395356
    .word 76918016, 615795148
    .word -126188716, -1010249653
    .word -120743649, -966657189
    .word 29412250, 235470463
    .word 13820366, 110643966
    .word -17796552, -142476769
    .word 57796382, 462709953
    .word -38583562, -308894736
    .word 98853020, 791403799
    .word 14466423, 115816210
    .word -50219428, -402049893
    .word -31038762, -248492096
    .word -18935704, -151596664
    .word 93316167, 747076508
    .word 44441293, 355790932
    .word -124852217, -999549824
    .word 33713482, 269905540
    .word -69000614, -552409507
    .word -29053634, -232599432
    .word -20769484, -166277657
    .word -20183790, -161588670
    .word 21397169, 171302817
    .word -102778035, -822826933
    .word 126813619, 1015252541
    .word -72022934, -576605789
    .word -98010531, -784658946
    .word 46464384, 371987522
    .word -25903813, -207382395
    .word -14673942, -117477579
    .word 115262638, 922776963
    .word 6729992, 53879398
    .word 62861847, 503263375
    .word -47827327, -382899058
    .word 94983846, 760427719
    .word 131613045, 1053676091
    .word 108459410, 868311247
    .word -24936990, -199642142
    .word 50295188, 402656417
    .word 30970940, 247949122
    .word -63557131, -508829724
    .word -128837141, -1031452583
    .word 57136779, 457429261
    .word -55250148, -442325151
    .word -58259282, -466415867
    .word 11380972, 91114510
    .word 40994991, 328200308
    .word 115469997, 924437050
    .word -78140656, -625583437
    .word -98467925, -788320780
    .word 10858468, 86931414
    .word 17556350, 140553744
    .word 24292400, 194481642
    .word -94259382, -754627759
    .word 106915679, 855952347
    .word -1666775, -13343973
    .word -55618382, -445273182
    .word 91301243, 730945302
    .word 95842375, 767300985
    .word -99785705, -798870747
.Lwntt_f3_64:
    .word 1, 8
    .word -129606198, -1037609548
    .word -107095923, -857395356
    .word -126188716, -1010249653
    .word 29412250, 235470463
    .word -17796552, -142476769
    .word -38583562, -308894736
    .word 14466423, 115816210
    .word -31038762, -248492096
    .word 93316167, 747076508
    .word -124852217, -999549824
    .word -69000614, -552409507
    .word -20769484, -166277657
    .word 21397169, 171302817
    .word 126813619, 1015252541
    .word -98010531, -784658946
    .word -25903813, -207382395
    .word 115262638, 922776963
    .word 62861847, 503263375
    .word 94983846, 760427719
    .word 108459410, 868311247
    .word 50295188, 402656417
    .word -63557131, -508829724
    .word 57136779, 457429261
    .word -58259282, -466415867
    .word 40994991, 328200308
    .word -78140656, -625583437
    .word 10858468, 86931414
    .word 24292400, 194481642
    .word 106915679, 855952347
    .word -55618382, -445273182
    .word 95842375, 767300985
.Lwntt_f3_32:
    .word 1, 8
    .word -107095923, -857395356
    .word 29412250, 235470463
    .word -38583562, -308894736
    .word -31038762, -248492096
    .word -124852217, -999549824
    .word -20769484, -166277657
    .word 126813619, 1015252541
    .word -25903813, -207382395
    .word 62861847, 503263375
    .word 108459410, 868311247
    .word -63557131, -508829724
    .word -58259282, -466415867
    .word -78140656, -625583437
    .word 24292400, 194481642
    .word -55618382, -445273182
.Lwntt_f3_16:
    .word 1, 8
    .word 29412250, 235470463
    .word -31038762, -248492096
    .word -20769484, -166277657
    .word -25903813, -207382395
    .word 108459410, 868311247
    .word -58259282, -466415867
    .word 24292400, 194481642
.Lwntt_f3_8:
    .word 1, 8
    .word -31038762, -248492096
    .word -25903813, -207382395
    .word -58259282, -466415867
.Lwntt_i3_1024:
    .word 1, 8
    .word 115907454, 927939272
    .word 75077752, 601062245
    .word -69947790, -559992469
    .word -128511027, -1028841758
    .word -47959766, -383959347
    .word 89315462, 715047410
    .word 14274391, 114278828
    .word 99785705, 798870747
    .word -121183688, -970180082
    .word -123518227, -988870082
    .word -96282750, -770826567
    .word 55876804, 447342073
    .word -132748965, -1062770112
    .word -14862254, -118985179
    .word -39232376, -314089053
    .word -95842375, -767300985
    .word -101405307, -811837060
    .word -83523158, -668675014
    .word -64658589, -517647847
    .word -50385481, -403379290
    .word -55540912, -444652968
    .word 64505224, 516420027
    .word 92226001, 738348788
    .word -91301243, -730945302
    .word 70258918, 562483317
    .word -116239270, -930595745
    .word 63335404, 507054608
    .word -51025514, -408503307
    .word 21510244, 172208080
    .word 133069268, 1065334414
    .word -77795029, -622816394
    .word 55618382, 445273182
    .word -9514119, -76168739
    .word -41741428, -334176181
    .word -71001408, -568427591
    .word 133598876, 1069574384
    .word 49464749, 396008035
    .word -15604219, -124925250
    .word -60678143, -485780939
    .word 1666775, 13343973
    .word 126336372, 1011431767
    .word 5209716, 41708276
    .word 105652110, 845836386
    .word -53025163, -424512224
    .word -11345311, -90829013
    .word -26676064, -213564931
    .word -51369577, -411257829
    .word -106915679, -855952347
    .word 57641592, 461470726
    .word -20856539, -166974607
    .word -10290379, -82383371
    .word -77818794, -623006653
    .word 59714453, 478065768
    .word 92533149, 740807773
    .word -8659331, -69325423
    .word 94259382, 754627759
    .word -117670384, -942053049
    .word 41522456, 332423121
    .word 75637651, 605544720
    .word 31706541, 253838244
    .word 119729231, 958535897
    .word -68962429, -552103803
    .word 87381496, 699564342
    .word -24292400, -194481642
    .word -30975027, -247981842
    .word -80443134, -644016762
    .word -67499548, -540392177
    .word 26605439, 212999517
    .word -67614240, -541310386
    .word 18008862, 144176493
    .word 118383974, 947765953
    .word -17556350, -140553744
    .word 116817806, 935227426
    .word 78088128, 625162905
    .word 121254563, 970747497
    .word -18668997, -149461444
    .word -90330712, -723175363
    .word -15085836, -120775146
    .word -36171865, -289587019
    .word -10858468, -86931414
    .word 104004075, 832642442
    .word -3633928, -29092732
    .word 27754448, 222198326
    .word -70657711, -565675999
    .word -46604072, -373105845
    .word 6797791, 54422188
    .word 45657776, 365529929
    .word 98467925, 788320780
    .word -80518228, -644617954
    .word 60560977, 484842924
    .word -17974967, -143905135
    .word -61413098, -491664888
    .word -4000073, -32024039
    .word -33973545, -271987569
    .word -28679382, -229603222
    .word 78140656, 625583437
    .word 22603673, 180961924
    .word 17930061, 143545623
    .word 27909770, 223441813
    .word 56561842, 452826394
    .word 32509495, 260266584
    .word 54260458, 434401828
    .word -86607281, -693366082
    .word -115469997, -924437050
    .word 67116803, 537327973
    .word -74805955, -598886275
    .word 56601823, 453146477
    .word 34072545, 272780149
    .word -123095989, -985489703
    .word -10959597, -87741039
    .word 312111, 2498718
    .word -40994991, -328200308
    .word 51122379, 409278795
    .word -51242278, -410238690
    .word 49942973, 399836632
    .word 30203570, 241805663
    .word -115983194, -928545636
    .word 15406360, 123341217
    .word 76371261, 611417902
    .word -11380972, -91114510
    .word -109968917, -880396154
    .word -107131780, -857682422
    .word -51833340, -414970652
    .word 28640274, 229290128
    .word -18542437, -148448222
    .word -20887735, -167224358
    .word 459157, 3675948
    .word 58259282, 466415867
    .word 27934678, 223641223
    .word 24694287, 197699094
    .word -92098917, -737331371
    .word 6031393, 48286510
    .word 123156169, 985971495
    .word 38511921, 308321188
    .word -36369307, -291167713
    .word 55250148, 442325151
    .word 17767129, 142241212
    .word 82539638, 660801087
    .word -15496075, -124059463
    .word 101852312, 815415721
    .word -111641318, -893785168
    .word 28076412, 224775926
    .word 31711367, 253876880
    .word -57136779, -457429261
    .word 133822573, 1071365271
    .word -36181002, -289660168
    .word -50289814, -402613393
    .word 5320944, 42598752
    .word -103853865, -831439882
    .word -116672775, -934066327
    .word 103683814, 830078477
    .word 128837141, 1031452583
    .word -54232162, -434175294
    .word 47518942, 380430170
    .word 63856509, 511226504
    .word 24684128, 197617763
    .word -27376993, -219176473
    .word -105803468, -847048137
    .word -110195071, -882206712
    .word 63557131, 508829724
    .word 65143703, 521531603
    .word -116740992, -934612463
    .word 121446269, 972282269
    .word 34172914, 273583690
    .word -126726593, -1014555823
    .word 102184783, 818077439
    .word 25972478, 207932117
    .word -30970940, -247949122
    .word -76485970, -612336246
    .word -89970380, -720290594
    .word 92600743, 741348921
    .word -80515247, -644594088
    .word 89043839, 712872833
    .word 77603679, 621284472
    .word 114049434, 913064217
    .word -50295188, -402656417
    .word -30729474, -246015979
    .word 127774632, 1022946280
    .word -19876764, -159130662
    .word 6906737, 55294395
    .word 87085736, 697196527
    .word 112014760, 896774894
    .word 53252522, 426332430
    .word 24936990, 199642142
    .word -18101932, -144921599
    .word -131576370, -1053382476
    .word -115044689, -921032093
    .word 35371113, 283176307
    .word -58843299, -471091428
    .word -280303, -2244068
    .word -117687682, -942191534
    .word -108459410, -868311247
    .word -75048436, -600827545
    .word -36869878, -295175216
    .word -60106235, -481202321
    .word -123690118, -990246218
    .word -103948789, -832199830
    .word 105272011, 842793365
    .word -7106802, -56896088
    .word -131613045, -1053676091
    .word 28358813, 227036790
    .word 30601498, 244991420
    .word 108241964, 866570404
    .word -83180857, -665934599
    .word -35402525, -283427788
    .word -20204272, -161752647
    .word 13894887, 111240571
    .word -94983846, -760427719
    .word -97837916, -783277014
    .word -110396805, -883821767
    .word -30300775, -242583873
    .word -99947178, -800163478
    .word 26075223, 208754680
    .word -119788763, -959012502
    .word 42562577, 340750188
    .word 47827327, 382899058
    .word 16234804, 129973627
    .word 109222062, 874416935
    .word 86923890, 695900810
    .word -30119358, -241131473
    .word -28976819, -231984462
    .word 42574134, 340842711
    .word 5461299, 43722415
    .word -62861847, -503263375
    .word -73734931, -590311803
    .word 123491764, 988658223
    .word -119672986, -958085607
    .word 6726563, 53851946
    .word 44818786, 358813089
    .word 70042133, 560747766
    .word -107713434, -862339065
    .word -6729992, -53879398
    .word 38495666, 308191053
    .word -2358701, -18883439
    .word -115084511, -921350902
    .word -45387332, -363364791
    .word -14872489, -119067119
    .word 68405061, 547641591
    .word -12331710, -98725989
    .word -115262638, -922776963
    .word 51761540, 414395831
    .word -73547249, -588809247
    .word -36141659, -289345194
    .word 36239908, 290131762
    .word -56887308, -455432031
    .word 70834905, 567094590
    .word -91943235, -736085002
    .word 14673942, 117477579
    .word -130102142, -1041580008
    .word 119221994, 954475027
    .word -27283207, -218425635
    .word 11321651, 90639594
    .word 130306600, 1043216871
    .word -10584665, -84739385
    .word 37928749, 303652393
    .word 25903813, 207382395
    .word 98588829, 789288721
    .word -7888119, -63151205
    .word 58438625, 467851663
    .word 48854145, 391119623
    .word -91532030, -732792951
    .word -12349704, -98870046
    .word 71299910, 570817357
    .word -46464384, -371987522
    .word -9693497, -77604815
    .word -95839050, -767274366
    .word 99892079, 799722363
    .word 87872672, 703496630
    .word -77978256, -624283284
    .word -45063799, -360774630
    .word 80352293, 643289501
    .word 98010531, 784658946
    .word 76299803, 610845819
    .word -115288331, -922982657
    .word 29247516, 234151625
    .word 127572623, 1021329024
    .word -67861489, -543289827
    .word 118064278, 945206510
    .word -115891776, -927813756
    .word 72022934, 576605789
    .word 106874234, 855620544
    .word 47474119, 380071323
    .word -5926701, -47448360
    .word -129033063, -1033021107
    .word 66747065, 534367901
    .word -17083673, -136769557
    .word -75739539, -606360421
    .word -126813619, -1015252541
    .word -6229225, -49870326
    .word 71410868, 571705672
    .word 101201243, 810203352
    .word 41818375, 334792208
    .word 128373945, 1027744299
    .word 82332204, 659140398
    .word -109556694, -877095953
    .word 102778035, 822826933
    .word 130648283, 1045952338
    .word 7637510, 61144864
    .word 75380099, 603482794
    .word -131619706, -1053729419
    .word -39784859, -318512156
    .word -65090038, -521101969
    .word 99590441, 797307490
    .word -21397169, -171302817
    .word -47870358, -383243559
    .word 3270428, 26182601
    .word -111271018, -890820597
    .word -71697029, -573996638
    .word -23988789, -192050974
    .word -44036641, -352551343
    .word -49990984, -400221001
    .word 20183790, 161588670
    .word -116554065, -933115951
    .word -102450150, -820201931
    .word 104780187, 838855889
    .word 45426582, 363679021
    .word 51562949, 412805939
    .word 129604674, 1037597347
    .word -13806275, -110531155
    .word 20769484, 166277657
    .word 27665242, 221484155
    .word 91913168, 735844290
    .word -44967152, -360000887
    .word -2752907, -22039398
    .word 8403776, 67279485
    .word -12287829, -98374683
    .word -57089553, -457051177
    .word 29053634, 232599432
    .word 4628868, 37058086
    .word -43194919, -345812631
    .word 115757316, 926737287
    .word -42922025, -343627879
    .word 107673961, 862023049
    .word -126393206, -1011886772
    .word -79796610, -638840779
    .word 69000614, 552409507
    .word -102259006, -818671658
    .word -68565592, -548926780
    .word -71166630, -569750335
    .word 48380745, 387329647
    .word -9543039, -76400269
    .word 95584845, 765239235
    .word 73893407, 591580540
    .word -33713482, -269905540
    .word -129126155, -1033766389
    .word -82259678, -658559765
    .word 76276687, 610660755
    .word 5867666, 46975734
    .word 37285314, 298501140
    .word 96904491, 775804141
    .word 116024817, 928878864
    .word 124852217, 999549824
    .word -97690615, -782097743
    .word 38984848, 312107377
    .word 46380005, 371311996
    .word 111305820, 891099217
    .word 107099875, 857426995
    .word -34714216, -277917280
    .word -11396264, -91236936
    .word -44441293, -355790932
    .word -133841644, -1071517951
    .word 121480377, 972555333
    .word 101457384, 812253982
    .word 17186069, 137589325
    .word 39286469, 314522114
    .word 62895071, 503529362
    .word -122168466, -978064080
    .word -93316167, -747076508
    .word -72553087, -580850121
    .word -99328078, -795207048
    .word -121321310, -971281864
    .word 88719717, 710277956
    .word 113794986, 911027141
    .word 123058121, 985186537
    .word 19777712, 158337665
    .word 18935704, 151596664
    .word -34727164, -278020940
    .word 15249499, 122085410
    .word -53585413, -428997510
    .word -24210948, -193829548
    .word -71561223, -572909393
    .word 111572117, 893231155
    .word -61737868, -494264953
    .word 31038762, 248492096
    .word -124116485, -993659654
    .word 35195957, 281774032
    .word -19330709, -154759020
    .word 90562610, 725031907
    .word 116228332, 930508177
    .word 105971967, 848397117
    .word -70309073, -562884851
    .word 50219428, 402049893
    .word -51024702, -408496806
    .word -13473107, -107863857
    .word -62253680, -498394473
    .word -8764521, -70167560
    .word 49576719, 396904452
    .word -58211006, -466029376
    .word 57924486, 463735536
    .word -14466423, -115816210
    .word -116779911, -934924043
    .word 91967676, 736280673
    .word 8924983, 71452197
    .word 83472765, 668271574
    .word 41266142, 330371106
    .word -102044759, -816956426
    .word 7807673, 62507165
    .word -98853020, -791403799
    .word -87767453, -702654261
    .word -3127952, -25041957
    .word 16948437, 135686876
    .word 20670559, 165485677
    .word 20617646, 165062062
    .word 22547680, 180513651
    .word 50809794, 406776282
    .word 38583562, 308894736
    .word 87733063, 702378939
    .word -24918968, -199497860
    .word 126320757, 1011306755
    .word -82170291, -657844145
    .word -29675240, -237575925
    .word -86877441, -695528946
    .word -6488075, -51942644
    .word -57796382, -462709953
    .word 129706093, 1038409294
    .word -95047625, -760938325
    .word 103331858, 827260765
    .word 105590735, 845345026
    .word 89499916, 716524123
    .word -101426189, -812004239
    .word 124395790, 995895732
    .word 17796552, 142476769
    .word 38832494, 310887652
    .word 50279506, 402530869
    .word -43523330, -348441845
    .word 71465614, 572143961
    .word 112465983, 900387324
    .word 24546140, 196513050
    .word -123767920, -990869091
    .word -13820366, -110643966
    .word 75186731, 601934716
    .word 41082266, 328899020
    .word -51548017, -412686395
    .word -76555294, -612891245
    .word 104649168, 837806969
    .word 40908242, 327505807
    .word 26405340, 211397551
    .word -29412250, -235470463
    .word 19888508, 159224683
    .word -101925636, -816002743
    .word -75062911, -600943430
    .word 36733967, 294087131
    .word 93249713, 746544487
    .word 37154006, 297449906
    .word 124988070, 1000637445
    .word 120743649, 966657189
    .word 62832928, 503031854
    .word 58729809, 470182842
    .word 96480803, 772412153
    .word -117587162, -941386785
    .word -45589645, -364984481
    .word 108804838, 871076696
    .word -112010690, -896742310
    .word 126188716, 1010249653
    .word 17464639, 139819518
    .word -67984579, -544275269
    .word -110786819, -886944166
    .word -71559708, -572897264
    .word 14918832, 119438135
    .word -52215564, -418030685
    .word 14482267, 115943055
    .word -76918016, -615795148
    .word 68878546, 551432247
    .word 101214325, 810308084
    .word -11081794, -88719332
    .word 4860571, 38913069
    .word -11942637, -95611123
    .word 30293624, 242526623
    .word 103787034, 830904842
    .word 107095923, 857395356
    .word 50981668, 408152282
    .word -46505174, -372314082
    .word 103210317, 826287724
    .word -34404097, -275434509
    .word 13609366, 108954728
    .word 129076844, 1033371612
    .word -65048873, -520772407
    .word -2711661, -21709188
    .word -93754267, -750583877
    .word 95398307, 763745837
    .word 53423951, 427704867
    .word 131129081, 1049801542
    .word 117631807, 941744207
    .word -130001433, -1040773746
    .word 93014947, 744664982
    .word 129606198, 1037609548
    .word 127990979, 1024678325
    .word -98724991, -790378816
    .word -81943665, -656029808
    .word 55467790, 444067563
    .word 93555241, 748990502
    .word 116914738, 936003450
    .word 35228891, 282037698
    .word -30300792, -242584009
    .word 75536896, 604738089
    .word 90947684, 728114756
    .word -3631729, -29075127
    .word 81339244, 651190896
    .word 58426802, 467757010
    .word 107305044, 859069550
    .word -133442585, -1068323139
.Lwntt_i3_512:
    .word 1, 8
    .word 75077752, 601062245
    .word -128511027, -1028841758
    .word 89315462, 715047410
    .word 99785705, 798870747
    .word -123518227, -988870082
    .word 55876804, 447342073
    .word -14862254, -118985179
    .word -95842375, -767300985
    .word -83523158, -668675014
    .word -50385481, -403379290
    .word 64505224, 516420027
    .word -91301243, -730945302
    .word -116239270, -930595745
    .word -51025514, -408503307
    .word 133069268, 1065334414
    .word 55618382, 445273182
    .word -41741428, -334176181
    .word 133598876, 1069574384
    .word -15604219, -124925250
    .word 1666775, 13343973
    .word 5209716, 41708276
    .word -53025163, -424512224
    .word -26676064, -213564931
    .word -106915679, -855952347
    .word -20856539, -166974607
    .word -77818794, -623006653
    .word 92533149, 740807773
    .word 94259382, 754627759
    .word 41522456, 332423121
    .word 31706541, 253838244
    .word -68962429, -552103803
    .word -24292400, -194481642
    .word -80443134, -644016762
    .word 26605439, 212999517
    .word 18008862, 144176493
    .word -17556350, -140553744
    .word 78088128, 625162905
    .word -18668997, -149461444
    .word -15085836, -120775146
    .word -10858468, -86931414
    .word -3633928, -29092732
    .word -70657711, -565675999
    .word 6797791, 54422188
    .word 98467925, 788320780
    .word 60560977, 484842924
    .word -61413098, -491664888
    .word -33973545, -271987569
    .word 78140656, 625583437
    .word 17930061, 143545623
    .word 56561842, 452826394
    .word 54260458, 434401828
    .word -115469997, -924437050
    .word -74805955, -598886275
    .word 34072545, 272780149
    .word -10959597, -87741039
    .word -40994991, -328200308
    .word -51242278, -410238690
    .word 30203570, 241805663
    .word 15406360, 123341217
    .word -11380972, -91114510
    .word -107131780, -857682422
    .word 28640274, 229290128
    .word -20887735, -167224358
    .word 58259282, 466415867
    .word 24694287, 197699094
    .word 6031393, 48286510
    .word 38511921, 308321188
    .word 55250148, 442325151
    .word 82539638, 660801087
    .word 101852312, 815415721
    .word 28076412, 224775926
    .word -57136779, -457429261
    .word -36181002, -289660168
    .word 5320944, 42598752
    .word -116672775, -934066327
    .word 128837141, 1031452583
    .word 47518942, 380430170
    .word 24684128, 197617763
    .word -105803468, -847048137
    .word 63557131, 508829724
    .word -116740992, -934612463
    .word 34172914, 273583690
    .word 102184783, 818077439
    .word -30970940, -247949122
    .word -89970380, -720290594
    .word -80515247, -644594088
    .word 77603679, 621284472
    .word -50295188, -402656417
    .word 127774632, 1022946280
    .word 6906737, 55294395
    .word 112014760, 896774894
    .word 24936990, 199642142
    .word -131576370, -1053382476
    .word 35371113, 283176307
    .word -280303, -2244068
    .word -108459410, -868311247
    .word -36869878, -295175216
    .word -123690118, -990246218
    .word 105272011, 842793365
    .word -131613045, -1053676091
    .word 30601498, 244991420
    .word -83180857, -665934599
    .word -20204272, -161752647
    .word -94983846, -760427719
    .word -110396805, -883821767
    .word -99947178, -800163478
    .word -119788763, -959012502
    .word 47827327, 382899058
    .word 109222062, 874416935
    .word -30119358, -241131473
    .word 42574134, 340842711
    .word -62861847, -503263375
    .word 123491764, 988658223
    .word 6726563, 53851946
    .word 70042133, 560747766
    .word -6729992, -53879398
    .word -2358701, -18883439
    .word -45387332, -363364791
    .word 68405061, 547641591
    .word -115262638, -922776963
    .word -73547249, -588809247
    .word 36239908, 290131762
    .word 70834905, 567094590
    .word 14673942, 117477579
    .word 119221994, 954475027
    .word 11321651, 90639594
    .word -10584665, -84739385
    .word 25903813, 207382395
    .word -7888119, -63151205
    .word 48854145, 391119623
    .word -12349704, -98870046
    .word -46464384, -371987522
    .word -95839050, -767274366
    .word 87872672, 703496630
    .word -45063799, -360774630
    .word 98010531, 784658946
    .word -115288331, -922982657
    .word 127572623, 1021329024
    .word 118064278, 945206510
    .word 72022934, 576605789
    .word 47474119, 380071323
    .word -129033063, -1033021107
    .word -17083673, -136769557
    .word -126813619, -1015252541
    .word 71410868, 571705672
    .word 41818375, 334792208
    .word 82332204, 659140398
    .word 102778035, 822826933
    .word 7637510, 61144864
    .word -131619706, -1053729419
    .word -65090038, -521101969
    .word -21397169, -171302817
    .word 3270428, 26182601
    .word -71697029, -573996638
    .word -44036641, -352551343
    .word 20183790, 161588670
    .word -102450150, -820201931
    .word 45426582, 363679021
    .word 129604674, 1037597347
    .word 20769484, 166277657
    .word 91913168, 735844290
    .word -2752907, -22039398
    .word -12287829, -98374683
    .word 29053634, 232599432
    .word -43194919, -345812631
    .word -42922025, -343627879
    .word -126393206, -1011886772
    .word 69000614, 552409507
    .word -68565592, -548926780
    .word 48380745, 387329647
    .word 95584845, 765239235
    .word -33713482, -269905540
    .word -82259678, -658559765
    .word 5867666, 46975734
    .word 96904491, 775804141
    .word 124852217, 999549824
    .word 38984848, 312107377
    .word 111305820, 891099217
    .word -34714216, -277917280
    .word -44441293, -355790932
    .word 121480377, 972555333
    .word 17186069, 137589325
    .word 62895071, 503529362
    .word -93316167, -747076508
    .word -99328078, -795207048
    .word 88719717, 710277956
    .word 123058121, 985186537
    .word 18935704, 151596664
    .word 15249499, 122085410
    .word -24210948, -193829548
    .word 111572117, 893231155
    .word 31038762, 248492096
    .word 35195957, 281774032
    .word 90562610, 725031907
    .word 105971967, 848397117
    .word 50219428, 402049893
    .word -13473107, -107863857
    .word -8764521, -70167560
    .word -58211006, -466029376
    .word -14466423, -115816210
    .word 91967676, 736280673
    .word 83472765, 668271574
    .word -102044759, -816956426
    .word -98853020, -791403799
    .word -3127952, -25041957
    .word 20670559, 165485677
    .word 22547680, 180513651
    .word 38583562, 308894736
    .word -24918968, -199497860
    .word -82170291, -657844145
    .word -86877441, -695528946
    .word -57796382, -462709953
    .word -95047625, -760938325
    .word 105590735, 845345026
    .word -101426189, -812004239
    .word 17796552, 142476769
    .word 50279506, 402530869
    .word 71465614, 572143961
    .word 24546140, 196513050
    .word -13820366, -110643966
    .word 41082266, 328899020
    .word -76555294, -612891245
    .word 40908242, 327505807
    .word -29412250, -235470463
    .word -101925636, -816002743
    .word 36733967, 294087131
    .word 37154006, 297449906
    .word 120743649, 966657189
    .word 58729809, 470182842
    .word -117587162, -941386785
    .word 108804838, 871076696
    .word 126188716, 1010249653
    .word -67984579, -544275269
    .word -71559708, -572897264
    .word -52215564, -418030685
    .word -76918016, -615795148
    .word 101214325, 810308084
    .word 4860571, 38913069
    .word 30293624, 242526623
    .word 107095923, 857395356
    .word -46505174, -372314082
    .word -34404097, -275434509
    .word 129076844, 1033371612
    .word -2711661, -21709188
    .word 95398307, 763745837
    .word 131129081, 1049801542
    .word -130001433, -1040773746
    .word 129606198, 1037609548
    .word -98724991, -790378816
    .word 55467790, 444067563
    .word 116914738, 936003450
    .word -30300792, -242584009
    .word 90947684, 728114756
    .word 81339244, 651190896
    .word 107305044, 859069550
.Lwntt_i3_256:
    .word 1, 8
    .word -128511027, -1028841758
    .word 99785705, 798870747
    .word 55876804, 447342073
    .word -95842375, -767300985
    .word -50385481, -403379290
    .word -91301243, -730945302
    .word -51025514, -408503307
    .word 55618382, 445273182
    .word 133598876, 1069574384
    .word 1666775, 13343973
    .word -53025163, -424512224
    .word -106915679, -855952347
    .word -77818794, -623006653
    .word 94259382, 754627759
    .word 31706541, 253838244
    .word -24292400, -194481642
    .word 26605439, 212999517
    .word -17556350, -140553744
    .word -18668997, -149461444
    .word -10858468, -86931414
    .word -70657711, -565675999
    .word 98467925, 788320780
    .word -61413098, -491664888
    .word 78140656, 625583437
    .word 56561842, 452826394
    .word -115469997, -924437050
    .word 34072545, 272780149
    .word -40994991, -328200308
    .word 30203570, 241805663
    .word -11380972, -91114510
    .word 28640274, 229290128
    .word 58259282, 466415867
    .word 6031393, 48286510
    .word 55250148, 442325151
    .word 101852312, 815415721
    .word -57136779, -457429261
    .word 5320944, 42598752
    .word 128837141, 1031452583
    .word 24684128, 197617763
    .word 63557131, 508829724
    .word 34172914, 273583690
    .word -30970940, -247949122
    .word -80515247, -644594088
    .word -50295188, -402656417
    .word 6906737, 55294395
    .word 24936990, 199642142
    .word 35371113, 283176307
    .word -108459410, -868311247
    .word -123690118, -990246218
    .word -131613045, -1053676091
    .word -83180857, -665934599
    .word -94983846, -760427719
    .word -99947178, -800163478
    .word 47827327, 382899058
    .word -30119358, -241131473
    .word -62861847, -503263375
    .word 6726563, 53851946
    .word -6729992, -53879398
    .word -45387332, -363364791
    .word -115262638, -922776963
    .word 36239908, 290131762
    .word 14673942, 117477579
    .word 11321651, 90639594
    .word 25903813, 207382395
    .word 48854145, 391119623
    .word -46464384, -371987522
    .word 87872672, 703496630
    .word 98010531, 784658946
    .word 127572623, 1021329024
    .word 72022934, 576605789
    .word -129033063, -1033021107
    .word -126813619, -1015252541
    .word 41818375, 334792208
    .word 102778035, 822826933
    .word -131619706, -1053729419
    .word -21397169, -171302817
    .word -71697029, -573996638
    .word 20183790, 161588670
    .word 45426582, 363679021
    .word 20769484, 166277657
    .word -2752907, -22039398
    .word 29053634, 232599432
    .word -42922025, -343627879
    .word 69000614, 552409507
    .word 48380745, 387329647
    .word -33713482, -269905540
    .word 5867666, 46975734
    .word 124852217, 999549824
    .word 111305820, 891099217
    .word -44441293, -355790932
    .word 17186069, 137589325
    .word -93316167, -747076508
    .word 88719717, 710277956
    .word 18935704, 151596664
    .word -24210948, -193829548
    .word 31038762, 248492096
    .word 90562610, 725031907
    .word 50219428, 402049893
    .word -8764521, -70167560
    .word -14466423, -115816210
    .word 83472765, 668271574
    .word -98853020, -791403799
    .word 20670559, 165485677
    .word 38583562, 308894736
    .word -82170291, -657844145
    .word -57796382, -462709953
    .word 105590735, 845345026
    .word 17796552, 142476769
    .word 71465614, 572143961
    .word -13820366, -110643966
    .word -76555294, -612891245
    .word -29412250, -235470463
    .word 36733967, 294087131
    .word 120743649, 966657189
    .word -117587162, -941386785
    .word 126188716, 1010249653
    .word -71559708, -572897264
    .word -76918016, -615795148
    .word 4860571, 38913069
    .word 107095923, 857395356
    .word -34404097, -275434509
    .word -2711661, -21709188
    .word 131129081, 1049801542
    .word 129606198, 1037609548
    .word 55467790, 444067563
    .word -30300792, -242584009
    .word 81339244, 651190896
.Lwntt_i3_128:
    .word 1, 8
    .word 99785705, 798870747
    .word -95842375, -767300985
    .word -91301243, -730945302
    .word 55618382, 445273182
    .word 1666775, 13343973
    .word -106915679, -855952347
    .word 94259382, 754627759
    .word -24292400, -194481642
    .word -17556350, -140553744
    .word -10858468, -86931414
    .word 98467925, 788320780
    .word 78140656, 625583437
    .word -115469997, -924437050
    .word -40994991, -328200308
    .word -11380972, -91114510
    .word 58259282, 466415867
    .word 55250148, 442325151
    .word -57136779, -457429261
    .word 128837141, 1031452583
    .word 63557131, 508829724
    .word -30970940, -247949122
    .word -50295188, -402656417
    .word 24936990, 199642142
    .word -108459410, -868311247
    .word -131613045, -1053676091
    .word -94983846, -760427719
    .word 47827327, 382899058
    .word -62861847, -503263375
    .word -6729992, -53879398
    .word -115262638, -922776963
    .word 14673942, 117477579
    .word 25903813, 207382395
    .word -46464384, -371987522
    .word 98010531, 784658946
    .word 72022934, 576605789
    .word -126813619, -1015252541
    .word 102778035, 822826933
    .word -21397169, -171302817
    .word 20183790, 161588670
    .word 20769484, 166277657
    .word 29053634, 232599432
    .word 69000614, 552409507
    .word -33713482, -269905540
    .word 124852217, 999549824
    .word -44441293, -355790932
    .word -93316167, -747076508
    .word 18935704, 151596664
    .word 31038762, 248492096
    .word 50219428, 402049893
    .word -14466423, -115816210
    .word -98853020, -791403799
    .word 38583562, 308894736
    .word -57796382, -462709953
    .word 17796552, 142476769
    .word -13820366, -110643966
    .word -29412250, -235470463
    .word 120743649, 966657189
    .word 126188716, 1010249653
    .word -76918016, -615795148
    .word 107095923, 857395356
    .word -2711661, -21709188
    .word 129606198, 1037609548
    .word -30300792, -242584009
.Lwntt_i3_64:
    .word 1, 8
    .word -95842375, -767300985
    .word 55618382, 445273182
    .word -106915679, -855952347
    .word -24292400, -194481642
    .word -10858468, -86931414
    .word 78140656, 625583437
    .word -40994991, -328200308
    .word 58259282, 466415867
    .word -57136779, -457429261
    .word 63557131, 508829724
    .word -50295188, -402656417
    .word -108459410, -868311247
    .word -94983846, -760427719
    .word -62861847, -503263375
    .word -115262638, -922776963
    .word 25903813, 207382395
    .word 98010531, 784658946
    .word -126813619, -1015252541
    .word -21397169, -171302817
    .word 20769484, 166277657
    .word 69000614, 552409507
    .word 124852217, 999549824
    .word -93316167, -747076508
    .word 31038762, 248492096
    .word -14466423, -115816210
    .word 38583562, 308894736
    .word 17796552, 142476769
    .word -29412250, -235470463
    .word 126188716, 1010249653
    .word 107095923, 857395356
    .word 129606198, 1037609548
.Lwntt_i3_32:
    .word 1, 8
    .word 55618382, 445273182
    .word -24292400, -194481642
    .word 78140656, 625583437
    .word 58259282, 466415867
    .word 63557131, 508829724
    .word -108459410, -868311247
    .word -62861847, -503263375
    .word 25903813, 207382395
    .word -126813619, -1015252541
    .word 20769484, 166277657
    .word 124852217, 999549824
    .word 31038762, 248492096
    .word 38583562, 308894736
    .word -29412250, -235470463
    .word 107095923, 857395356
.Lwntt_i3_16:
    .word 1, 8
    .word -24292400, -194481642
    .word 58259282, 466415867
    .word -108459410, -868311247
    .word 25903813, 207382395
    .word 20769484, 166277657
    .word 31038762, 248492096
    .word -29412250, -235470463
.Lwntt_i3_8:
    .word 1, 8
    .word 58259282, 466415867
    .word 25903813, 207382395
    .word 31038762, 248492096
.Lwntt_bottom3:
    .word -25903813, -207382395
    .word 25903813, 207382395
.Lwntt_quartic_twists3:
    .word 1, 8
    .word -1, -8
    .word -25903813, -207382395
    .word 25903813, 207382395
    .word -31038762, -248492096
    .word 31038762, 248492096
    .word -58259282, -466415867
    .word 58259282, 466415867
    .word 29412250, 235470463
    .word -29412250, -235470463
    .word 108459410, 868311247
    .word -108459410, -868311247
    .word -20769484, -166277657
    .word 20769484, 166277657
    .word 24292400, 194481642
    .word -24292400, -194481642
    .word -107095923, -857395356
    .word 107095923, 857395356
    .word 62861847, 503263375
    .word -62861847, -503263375
    .word -124852217, -999549824
    .word 124852217, 999549824
    .word -78140656, -625583437
    .word 78140656, 625583437
    .word -38583562, -308894736
    .word 38583562, 308894736
    .word -63557131, -508829724
    .word 63557131, 508829724
    .word 126813619, 1015252541
    .word -126813619, -1015252541
    .word -55618382, -445273182
    .word 55618382, 445273182
    .word -129606198, -1037609548
    .word 129606198, 1037609548
    .word 115262638, 922776963
    .word -115262638, -922776963
    .word 93316167, 747076508
    .word -93316167, -747076508
    .word 40994991, 328200308
    .word -40994991, -328200308
    .word -17796552, -142476769
    .word 17796552, 142476769
    .word 50295188, 402656417
    .word -50295188, -402656417
    .word 21397169, 171302817
    .word -21397169, -171302817
    .word 106915679, 855952347
    .word -106915679, -855952347
    .word -126188716, -1010249653
    .word 126188716, 1010249653
    .word 94983846, 760427719
    .word -94983846, -760427719
    .word -69000614, -552409507
    .word 69000614, 552409507
    .word 10858468, 86931414
    .word -10858468, -86931414
    .word 14466423, 115816210
    .word -14466423, -115816210
    .word 57136779, 457429261
    .word -57136779, -457429261
    .word -98010531, -784658946
    .word 98010531, 784658946
    .word 95842375, 767300985
    .word -95842375, -767300985
    .word 30300792, 242584009
    .word -30300792, -242584009
    .word -14673942, -117477579
    .word 14673942, 117477579
    .word -18935704, -151596664
    .word 18935704, 151596664
    .word 11380972, 91114510
    .word -11380972, -91114510
    .word 13820366, 110643966
    .word -13820366, -110643966
    .word -24936990, -199642142
    .word 24936990, 199642142
    .word -20183790, -161588670
    .word 20183790, 161588670
    .word -94259382, -754627759
    .word 94259382, 754627759
    .word 76918016, 615795148
    .word -76918016, -615795148
    .word -47827327, -382899058
    .word 47827327, 382899058
    .word 33713482, 269905540
    .word -33713482, -269905540
    .word -98467925, -788320780
    .word 98467925, 788320780
    .word 98853020, 791403799
    .word -98853020, -791403799
    .word -128837141, -1031452583
    .word 128837141, 1031452583
    .word -72022934, -576605789
    .word 72022934, 576605789
    .word 91301243, 730945302
    .word -91301243, -730945302
    .word 2711661, 21709188
    .word -2711661, -21709188
    .word 6729992, 53879398
    .word -6729992, -53879398
    .word 44441293, 355790932
    .word -44441293, -355790932
    .word 115469997, 924437050
    .word -115469997, -924437050
    .word 57796382, 462709953
    .word -57796382, -462709953
    .word 30970940, 247949122
    .word -30970940, -247949122
    .word -102778035, -822826933
    .word 102778035, 822826933
    .word -1666775, -13343973
    .word 1666775, 13343973
    .word -120743649, -966657189
    .word 120743649, 966657189
    .word 131613045, 1053676091
    .word -131613045, -1053676091
    .word -29053634, -232599432
    .word 29053634, 232599432
    .word 17556350, 140553744
    .word -17556350, -140553744
    .word -50219428, -402049893
    .word 50219428, 402049893
    .word -55250148, -442325151
    .word 55250148, 442325151
    .word 46464384, 371987522
    .word -46464384, -371987522
    .word -99785705, -798870747
    .word 99785705, 798870747
    .word -81339244, -651190896
    .word 81339244, 651190896
    .word -11321651, -90639594
    .word 11321651, 90639594
    .word 24210948, 193829548
    .word -24210948, -193829548
    .word -28640274, -229290128
    .word 28640274, 229290128
    .word 76555294, 612891245
    .word -76555294, -612891245
    .word -35371113, -283176307
    .word 35371113, 283176307
    .word -45426582, -363679021
    .word 45426582, 363679021
    .word -31706541, -253838244
    .word 31706541, 253838244
    .word -4860571, -38913069
    .word 4860571, 38913069
    .word 30119358, 241131473
    .word -30119358, -241131473
    .word -5867666, -46975734
    .word 5867666, 46975734
    .word 61413098, 491664888
    .word -61413098, -491664888
    .word -20670559, -165485677
    .word 20670559, 165485677
    .word -24684128, -197617763
    .word 24684128, 197617763
    .word 129033063, 1033021107
    .word -129033063, -1033021107
    .word 51025514, 408503307
    .word -51025514, -408503307
    .word -131129081, -1049801542
    .word 131129081, 1049801542
    .word 45387332, 363364791
    .word -45387332, -363364791
    .word -17186069, -137589325
    .word 17186069, 137589325
    .word -34072545, -272780149
    .word 34072545, 272780149
    .word -105590735, -845345026
    .word 105590735, 845345026
    .word 80515247, 644594088
    .word -80515247, -644594088
    .word 131619706, 1053729419
    .word -131619706, -1053729419
    .word 53025163, 424512224
    .word -53025163, -424512224
    .word 117587162, 941386785
    .word -117587162, -941386785
    .word 83180857, 665934599
    .word -83180857, -665934599
    .word 42922025, 343627879
    .word -42922025, -343627879
    .word 18668997, 149461444
    .word -18668997, -149461444
    .word 8764521, 70167560
    .word -8764521, -70167560
    .word -101852312, -815415721
    .word 101852312, 815415721
    .word -87872672, -703496630
    .word 87872672, 703496630
    .word -55876804, -447342073
    .word 55876804, 447342073
    .word -55467790, -444067563
    .word 55467790, 444067563
    .word -36239908, -290131762
    .word 36239908, 290131762
    .word -88719717, -710277956
    .word 88719717, 710277956
    .word -30203570, -241805663
    .word 30203570, 241805663
    .word -71465614, -572143961
    .word 71465614, 572143961
    .word -6906737, -55294395
    .word 6906737, 55294395
    .word 71697029, 573996638
    .word -71697029, -573996638
    .word 77818794, 623006653
    .word -77818794, -623006653
    .word 71559708, 572897264
    .word -71559708, -572897264
    .word 99947178, 800163478
    .word -99947178, -800163478
    .word -48380745, -387329647
    .word 48380745, 387329647
    .word 70657711, 565675999
    .word -70657711, -565675999
    .word -83472765, -668271574
    .word 83472765, 668271574
    .word -5320944, -42598752
    .word 5320944, 42598752
    .word -127572623, -1021329024
    .word 127572623, 1021329024
    .word 50385481, 403379290
    .word -50385481, -403379290
    .word 34404097, 275434509
    .word -34404097, -275434509
    .word -6726563, -53851946
    .word 6726563, 53851946
    .word -111305820, -891099217
    .word 111305820, 891099217
    .word -56561842, -452826394
    .word 56561842, 452826394
    .word 82170291, 657844145
    .word -82170291, -657844145
    .word -34172914, -273583690
    .word 34172914, 273583690
    .word -41818375, -334792208
    .word 41818375, 334792208
    .word -133598876, -1069574384
    .word 133598876, 1069574384
    .word -36733967, -294087131
    .word 36733967, 294087131
    .word 123690118, 990246218
    .word -123690118, -990246218
    .word 2752907, 22039398
    .word -2752907, -22039398
    .word -26605439, -212999517
    .word 26605439, 212999517
    .word -90562610, -725031907
    .word 90562610, 725031907
    .word -6031393, -48286510
    .word 6031393, 48286510
    .word -48854145, -391119623
    .word 48854145, 391119623
    .word 128511027, 1028841758
    .word -128511027, -1028841758
    .word -107305044, -859069550
    .word 107305044, 859069550
    .word 10584665, 84739385
    .word -10584665, -84739385
    .word -111572117, -893231155
    .word 111572117, 893231155
    .word 20887735, 167224358
    .word -20887735, -167224358
    .word -40908242, -327505807
    .word 40908242, 327505807
    .word 280303, 2244068
    .word -280303, -2244068
    .word -129604674, -1037597347
    .word 129604674, 1037597347
    .word 68962429, 552103803
    .word -68962429, -552103803
    .word -30293624, -242526623
    .word 30293624, 242526623
    .word -42574134, -340842711
    .word 42574134, 340842711
    .word -96904491, -775804141
    .word 96904491, 775804141
    .word 33973545, 271987569
    .word -33973545, -271987569
    .word -22547680, -180513651
    .word 22547680, 180513651
    .word 105803468, 847048137
    .word -105803468, -847048137
    .word 17083673, 136769557
    .word -17083673, -136769557
    .word -133069268, -1065334414
    .word 133069268, 1065334414
    .word 130001433, 1040773746
    .word -130001433, -1040773746
    .word -68405061, -547641591
    .word 68405061, 547641591
    .word -62895071, -503529362
    .word 62895071, 503529362
    .word 10959597, 87741039
    .word -10959597, -87741039
    .word 101426189, 812004239
    .word -101426189, -812004239
    .word -77603679, -621284472
    .word 77603679, 621284472
    .word 65090038, 521101969
    .word -65090038, -521101969
    .word 26676064, 213564931
    .word -26676064, -213564931
    .word -108804838, -871076696
    .word 108804838, 871076696
    .word 20204272, 161752647
    .word -20204272, -161752647
    .word 126393206, 1011886772
    .word -126393206, -1011886772
    .word 15085836, 120775146
    .word -15085836, -120775146
    .word 58211006, 466029376
    .word -58211006, -466029376
    .word -28076412, -224775926
    .word 28076412, 224775926
    .word 45063799, 360774630
    .word -45063799, -360774630
    .word 14862254, 118985179
    .word -14862254, -118985179
    .word -116914738, -936003450
    .word 116914738, 936003450
    .word -70834905, -567094590
    .word 70834905, 567094590
    .word -123058121, -985186537
    .word 123058121, 985186537
    .word -15406360, -123341217
    .word 15406360, 123341217
    .word -24546140, -196513050
    .word 24546140, 196513050
    .word -112014760, -896774894
    .word 112014760, 896774894
    .word 44036641, 352551343
    .word -44036641, -352551343
    .word -92533149, -740807773
    .word 92533149, 740807773
    .word 52215564, 418030685
    .word -52215564, -418030685
    .word 119788763, 959012502
    .word -119788763, -959012502
    .word -95584845, -765239235
    .word 95584845, 765239235
    .word -6797791, -54422188
    .word 6797791, 54422188
    .word 102044759, 816956426
    .word -102044759, -816956426
    .word 116672775, 934066327
    .word -116672775, -934066327
    .word -118064278, -945206510
    .word 118064278, 945206510
    .word -64505224, -516420027
    .word 64505224, 516420027
    .word -129076844, -1033371612
    .word 129076844, 1033371612
    .word -70042133, -560747766
    .word 70042133, 560747766
    .word 34714216, 277917280
    .word -34714216, -277917280
    .word -54260458, -434401828
    .word 54260458, 434401828
    .word 86877441, 695528946
    .word -86877441, -695528946
    .word -102184783, -818077439
    .word 102184783, 818077439
    .word -82332204, -659140398
    .word 82332204, 659140398
    .word 15604219, 124925250
    .word -15604219, -124925250
    .word -37154006, -297449906
    .word 37154006, 297449906
    .word -105272011, -842793365
    .word 105272011, 842793365
    .word 12287829, 98374683
    .word -12287829, -98374683
    .word -18008862, -144176493
    .word 18008862, 144176493
    .word -105971967, -848397117
    .word 105971967, 848397117
    .word -38511921, -308321188
    .word 38511921, 308321188
    .word 12349704, 98870046
    .word -12349704, -98870046
    .word -89315462, -715047410
    .word 89315462, 715047410
    .word -90947684, -728114756
    .word 90947684, 728114756
    .word -119221994, -954475027
    .word 119221994, 954475027
    .word -15249499, -122085410
    .word 15249499, 122085410
    .word 107131780, 857682422
    .word -107131780, -857682422
    .word -41082266, -328899020
    .word 41082266, 328899020
    .word 131576370, 1053382476
    .word -131576370, -1053382476
    .word 102450150, 820201931
    .word -102450150, -820201931
    .word -41522456, -332423121
    .word 41522456, 332423121
    .word -101214325, -810308084
    .word 101214325, 810308084
    .word -109222062, -874416935
    .word 109222062, 874416935
    .word 82259678, 658559765
    .word -82259678, -658559765
    .word -60560977, -484842924
    .word 60560977, 484842924
    .word 3127952, 25041957
    .word -3127952, -25041957
    .word -47518942, -380430170
    .word 47518942, 380430170
    .word -47474119, -380071323
    .word 47474119, 380071323
    .word 116239270, 930595745
    .word -116239270, -930595745
    .word -95398307, -763745837
    .word 95398307, 763745837
    .word 2358701, 18883439
    .word -2358701, -18883439
    .word -121480377, -972555333
    .word 121480377, 972555333
    .word 74805955, 598886275
    .word -74805955, -598886275
    .word 95047625, 760938325
    .word -95047625, -760938325
    .word 89970380, 720290594
    .word -89970380, -720290594
    .word -7637510, -61144864
    .word 7637510, 61144864
    .word -5209716, -41708276
    .word 5209716, 41708276
    .word -58729809, -470182842
    .word 58729809, 470182842
    .word -30601498, -244991420
    .word 30601498, 244991420
    .word 43194919, 345812631
    .word -43194919, -345812631
    .word -78088128, -625162905
    .word 78088128, 625162905
    .word 13473107, 107863857
    .word -13473107, -107863857
    .word -82539638, -660801087
    .word 82539638, 660801087
    .word 95839050, 767274366
    .word -95839050, -767274366
    .word 123518227, 988870082
    .word -123518227, -988870082
    .word 98724991, 790378816
    .word -98724991, -790378816
    .word 73547249, 588809247
    .word -73547249, -588809247
    .word 99328078, 795207048
    .word -99328078, -795207048
    .word 51242278, 410238690
    .word -51242278, -410238690
    .word -50279506, -402530869
    .word 50279506, 402530869
    .word -127774632, -1022946280
    .word 127774632, 1022946280
    .word -3270428, -26182601
    .word 3270428, 26182601
    .word 20856539, 166974607
    .word -20856539, -166974607
    .word 67984579, 544275269
    .word -67984579, -544275269
    .word 110396805, 883821767
    .word -110396805, -883821767
    .word 68565592, 548926780
    .word -68565592, -548926780
    .word 3633928, 29092732
    .word -3633928, -29092732
    .word -91967676, -736280673
    .word 91967676, 736280673
    .word 36181002, 289660168
    .word -36181002, -289660168
    .word 115288331, 922982657
    .word -115288331, -922982657
    .word 83523158, 668675014
    .word -83523158, -668675014
    .word 46505174, 372314082
    .word -46505174, -372314082
    .word -123491764, -988658223
    .word 123491764, 988658223
    .word -38984848, -312107377
    .word 38984848, 312107377
    .word -17930061, -143545623
    .word 17930061, 143545623
    .word 24918968, 199497860
    .word -24918968, -199497860
    .word 116740992, 934612463
    .word -116740992, -934612463
    .word -71410868, -571705672
    .word 71410868, 571705672
    .word 41741428, 334176181
    .word -41741428, -334176181
    .word 101925636, 816002743
    .word -101925636, -816002743
    .word 36869878, 295175216
    .word -36869878, -295175216
    .word -91913168, -735844290
    .word 91913168, 735844290
    .word 80443134, 644016762
    .word -80443134, -644016762
    .word -35195957, -281774032
    .word 35195957, 281774032
    .word -24694287, -197699094
    .word 24694287, 197699094
    .word 7888119, 63151205
    .word -7888119, -63151205
    .word -75077752, -601062245
    .word 75077752, 601062245
    .word 133442585, 1068323139
    .word -133442585, -1068323139
    .word -37928749, -303652393
    .word 37928749, 303652393
    .word 61737868, 494264953
    .word -61737868, -494264953
    .word -459157, -3675948
    .word 459157, 3675948
    .word -26405340, -211397551
    .word 26405340, 211397551
    .word 117687682, 942191534
    .word -117687682, -942191534
    .word 13806275, 110531155
    .word -13806275, -110531155
    .word -87381496, -699564342
    .word 87381496, 699564342
    .word -103787034, -830904842
    .word 103787034, 830904842
    .word -5461299, -43722415
    .word 5461299, 43722415
    .word -116024817, -928878864
    .word 116024817, 928878864
    .word 28679382, 229603222
    .word -28679382, -229603222
    .word -50809794, -406776282
    .word 50809794, 406776282
    .word 110195071, 882206712
    .word -110195071, -882206712
    .word 75739539, 606360421
    .word -75739539, -606360421
    .word 77795029, 622816394
    .word -77795029, -622816394
    .word -93014947, -744664982
    .word 93014947, 744664982
    .word 12331710, 98725989
    .word -12331710, -98725989
    .word 122168466, 978064080
    .word -122168466, -978064080
    .word -312111, -2498718
    .word 312111, 2498718
    .word -124395790, -995895732
    .word 124395790, 995895732
    .word -114049434, -913064217
    .word 114049434, 913064217
    .word -99590441, -797307490
    .word 99590441, 797307490
    .word 51369577, 411257829
    .word -51369577, -411257829
    .word 112010690, 896742310
    .word -112010690, -896742310
    .word -13894887, -111240571
    .word 13894887, 111240571
    .word 79796610, 638840779
    .word -79796610, -638840779
    .word 36171865, 289587019
    .word -36171865, -289587019
    .word -57924486, -463735536
    .word 57924486, 463735536
    .word -31711367, -253876880
    .word 31711367, 253876880
    .word -80352293, -643289501
    .word 80352293, 643289501
    .word 39232376, 314089053
    .word -39232376, -314089053
    .word -35228891, -282037698
    .word 35228891, 282037698
    .word 91943235, 736085002
    .word -91943235, -736085002
    .word -19777712, -158337665
    .word 19777712, 158337665
    .word -76371261, -611417902
    .word 76371261, 611417902
    .word 123767920, 990869091
    .word -123767920, -990869091
    .word -53252522, -426332430
    .word 53252522, 426332430
    .word 49990984, 400221001
    .word -49990984, -400221001
    .word 8659331, 69325423
    .word -8659331, -69325423
    .word -14482267, -115943055
    .word 14482267, 115943055
    .word -42562577, -340750188
    .word 42562577, 340750188
    .word -73893407, -591580540
    .word 73893407, 591580540
    .word -45657776, -365529929
    .word 45657776, 365529929
    .word -7807673, -62507165
    .word 7807673, 62507165
    .word -103683814, -830078477
    .word 103683814, 830078477
    .word 115891776, 927813756
    .word -115891776, -927813756
    .word -92226001, -738348788
    .word 92226001, 738348788
    .word 65048873, 520772407
    .word -65048873, -520772407
    .word 107713434, 862339065
    .word -107713434, -862339065
    .word 11396264, 91236936
    .word -11396264, -91236936
    .word 86607281, 693366082
    .word -86607281, -693366082
    .word 6488075, 51942644
    .word -6488075, -51942644
    .word -25972478, -207932117
    .word 25972478, 207932117
    .word 109556694, 877095953
    .word -109556694, -877095953
    .word 60678143, 485780939
    .word -60678143, -485780939
    .word -124988070, -1000637445
    .word 124988070, 1000637445
    .word 7106802, 56896088
    .word -7106802, -56896088
    .word 57089553, 457051177
    .word -57089553, -457051177
    .word -118383974, -947765953
    .word 118383974, 947765953
    .word 70309073, 562884851
    .word -70309073, -562884851
    .word 36369307, 291167713
    .word -36369307, -291167713
    .word -71299910, -570817357
    .word 71299910, 570817357
    .word -14274391, -114278828
    .word 14274391, 114278828
    .word 3631729, 29075127
    .word -3631729, -29075127
    .word 27283207, 218425635
    .word -27283207, -218425635
    .word 53585413, 428997510
    .word -53585413, -428997510
    .word 51833340, 414970652
    .word -51833340, -414970652
    .word 51548017, 412686395
    .word -51548017, -412686395
    .word 115044689, 921032093
    .word -115044689, -921032093
    .word -104780187, -838855889
    .word 104780187, 838855889
    .word -75637651, -605544720
    .word 75637651, 605544720
    .word 11081794, 88719332
    .word -11081794, -88719332
    .word -86923890, -695900810
    .word 86923890, 695900810
    .word -76276687, -610660755
    .word 76276687, 610660755
    .word 17974967, 143905135
    .word -17974967, -143905135
    .word -16948437, -135686876
    .word 16948437, 135686876
    .word -63856509, -511226504
    .word 63856509, 511226504
    .word 5926701, 47448360
    .word -5926701, -47448360
    .word -63335404, -507054608
    .word 63335404, 507054608
    .word -53423951, -427704867
    .word 53423951, 427704867
    .word 115084511, 921350902
    .word -115084511, -921350902
    .word -101457384, -812253982
    .word 101457384, 812253982
    .word -56601823, -453146477
    .word 56601823, 453146477
    .word -103331858, -827260765
    .word 103331858, 827260765
    .word -92600743, -741348921
    .word 92600743, 741348921
    .word -75380099, -603482794
    .word 75380099, 603482794
    .word -105652110, -845836386
    .word 105652110, 845836386
    .word -96480803, -772412153
    .word 96480803, 772412153
    .word -108241964, -866570404
    .word 108241964, 866570404
    .word -115757316, -926737287
    .word 115757316, 926737287
    .word -121254563, -970747497
    .word 121254563, 970747497
    .word 62253680, 498394473
    .word -62253680, -498394473
    .word 15496075, 124059463
    .word -15496075, -124059463
    .word -99892079, -799722363
    .word 99892079, 799722363
    .word 96282750, 770826567
    .word -96282750, -770826567
    .word 81943665, 656029808
    .word -81943665, -656029808
    .word 36141659, 289345194
    .word -36141659, -289345194
    .word 121321310, 971281864
    .word -121321310, -971281864
    .word -49942973, -399836632
    .word 49942973, 399836632
    .word 43523330, 348441845
    .word -43523330, -348441845
    .word 19876764, 159130662
    .word -19876764, -159130662
    .word 111271018, 890820597
    .word -111271018, -890820597
    .word 10290379, 82383371
    .word -10290379, -82383371
    .word 110786819, 886944166
    .word -110786819, -886944166
    .word 30300775, 242583873
    .word -30300775, -242583873
    .word 71166630, 569750335
    .word -71166630, -569750335
    .word -27754448, -222198326
    .word 27754448, 222198326
    .word -8924983, -71452197
    .word 8924983, 71452197
    .word 50289814, 402613393
    .word -50289814, -402613393
    .word -29247516, -234151625
    .word 29247516, 234151625
    .word 64658589, 517647847
    .word -64658589, -517647847
    .word -103210317, -826287724
    .word 103210317, 826287724
    .word 119672986, 958085607
    .word -119672986, -958085607
    .word -46380005, -371311996
    .word 46380005, 371311996
    .word -27909770, -223441813
    .word 27909770, 223441813
    .word -126320757, -1011306755
    .word 126320757, 1011306755
    .word -121446269, -972282269
    .word 121446269, 972282269
    .word -101201243, -810203352
    .word 101201243, 810203352
    .word 71001408, 568427591
    .word -71001408, -568427591
    .word 75062911, 600943430
    .word -75062911, -600943430
    .word 60106235, 481202321
    .word -60106235, -481202321
    .word 44967152, 360000887
    .word -44967152, -360000887
    .word 67499548, 540392177
    .word -67499548, -540392177
    .word 19330709, 154759020
    .word -19330709, -154759020
    .word 92098917, 737331371
    .word -92098917, -737331371
    .word -58438625, -467851663
    .word 58438625, 467851663
    .word 69947790, 559992469
    .word -69947790, -559992469
    .word -58426802, -467757010
    .word 58426802, 467757010
    .word -130306600, -1043216871
    .word 130306600, 1043216871
    .word 71561223, 572909393
    .word -71561223, -572909393
    .word 18542437, 148448222
    .word -18542437, -148448222
    .word -104649168, -837806969
    .word 104649168, 837806969
    .word 58843299, 471091428
    .word -58843299, -471091428
    .word -51562949, -412805939
    .word 51562949, 412805939
    .word -119729231, -958535897
    .word 119729231, 958535897
    .word 11942637, 95611123
    .word -11942637, -95611123
    .word 28976819, 231984462
    .word -28976819, -231984462
    .word -37285314, -298501140
    .word 37285314, 298501140
    .word 4000073, 32024039
    .word -4000073, -32024039
    .word -20617646, -165062062
    .word 20617646, 165062062
    .word 27376993, 219176473
    .word -27376993, -219176473
    .word -66747065, -534367901
    .word 66747065, 534367901
    .word -21510244, -172208080
    .word 21510244, 172208080
    .word -117631807, -941744207
    .word 117631807, 941744207
    .word 14872489, 119067119
    .word -14872489, -119067119
    .word -39286469, -314522114
    .word 39286469, 314522114
    .word 123095989, 985489703
    .word -123095989, -985489703
    .word -89499916, -716524123
    .word 89499916, 716524123
    .word -89043839, -712872833
    .word 89043839, 712872833
    .word 39784859, 318512156
    .word -39784859, -318512156
    .word 11345311, 90829013
    .word -11345311, -90829013
    .word 45589645, 364984481
    .word -45589645, -364984481
    .word 35402525, 283427788
    .word -35402525, -283427788
    .word -107673961, -862023049
    .word 107673961, 862023049
    .word 90330712, 723175363
    .word -90330712, -723175363
    .word -49576719, -396904452
    .word 49576719, 396904452
    .word 111641318, 893785168
    .word -111641318, -893785168
    .word 77978256, 624283284
    .word -77978256, -624283284
    .word 132748965, 1062770112
    .word -132748965, -1062770112
    .word -93555241, -748990502
    .word 93555241, 748990502
    .word 56887308, 455432031
    .word -56887308, -455432031
    .word -113794986, -911027141
    .word 113794986, 911027141
    .word 115983194, 928545636
    .word -115983194, -928545636
    .word -112465983, -900387324
    .word 112465983, 900387324
    .word -87085736, -697196527
    .word 87085736, 697196527
    .word 23988789, 192050974
    .word -23988789, -192050974
    .word -59714453, -478065768
    .word 59714453, 478065768
    .word -14918832, -119438135
    .word 14918832, 119438135
    .word -26075223, -208754680
    .word 26075223, 208754680
    .word 9543039, 76400269
    .word -9543039, -76400269
    .word 46604072, 373105845
    .word -46604072, -373105845
    .word -41266142, -330371106
    .word 41266142, 330371106
    .word 103853865, 831439882
    .word -103853865, -831439882
    .word 67861489, 543289827
    .word -67861489, -543289827
    .word 55540912, 444652968
    .word -55540912, -444652968
    .word -13609366, -108954728
    .word 13609366, 108954728
    .word -44818786, -358813089
    .word 44818786, 358813089
    .word -107099875, -857426995
    .word 107099875, 857426995
    .word -32509495, -260266584
    .word 32509495, 260266584
    .word 29675240, 237575925
    .word -29675240, -237575925
    .word 126726593, 1014555823
    .word -126726593, -1014555823
    .word -128373945, -1027744299
    .word 128373945, 1027744299
    .word -49464749, -396008035
    .word 49464749, 396008035
    .word -93249713, -746544487
    .word 93249713, 746544487
    .word 103948789, 832199830
    .word -103948789, -832199830
    .word -8403776, -67279485
    .word 8403776, 67279485
    .word 67614240, 541310386
    .word -67614240, -541310386
    .word -116228332, -930508177
    .word 116228332, 930508177
    .word -123156169, -985971495
    .word 123156169, 985971495
    .word 91532030, 732792951
    .word -91532030, -732792951
    .word 47959766, 383959347
    .word -47959766, -383959347
    .word -75536896, -604738089
    .word 75536896, 604738089
    .word 130102142, 1041580008
    .word -130102142, -1041580008
    .word 34727164, 278020940
    .word -34727164, -278020940
    .word 109968917, 880396154
    .word -109968917, -880396154
    .word -75186731, -601934716
    .word 75186731, 601934716
    .word 18101932, 144921599
    .word -18101932, -144921599
    .word 116554065, 933115951
    .word -116554065, -933115951
    .word 117670384, 942053049
    .word -117670384, -942053049
    .word -68878546, -551432247
    .word 68878546, 551432247
    .word -16234804, -129973627
    .word 16234804, 129973627
    .word 129126155, 1033766389
    .word -129126155, -1033766389
    .word 80518228, 644617954
    .word -80518228, -644617954
    .word 87767453, 702654261
    .word -87767453, -702654261
    .word 54232162, 434175294
    .word -54232162, -434175294
    .word -106874234, -855620544
    .word 106874234, 855620544
    .word -70258918, -562483317
    .word 70258918, 562483317
    .word 93754267, 750583877
    .word -93754267, -750583877
    .word -38495666, -308191053
    .word 38495666, 308191053
    .word 133841644, 1071517951
    .word -133841644, -1071517951
    .word -67116803, -537327973
    .word 67116803, 537327973
    .word -129706093, -1038409294
    .word 129706093, 1038409294
    .word 76485970, 612336246
    .word -76485970, -612336246
    .word -130648283, -1045952338
    .word 130648283, 1045952338
    .word -126336372, -1011431767
    .word 126336372, 1011431767
    .word -62832928, -503031854
    .word 62832928, 503031854
    .word -28358813, -227036790
    .word 28358813, 227036790
    .word -4628868, -37058086
    .word 4628868, 37058086
    .word -116817806, -935227426
    .word 116817806, 935227426
    .word 51024702, 408496806
    .word -51024702, -408496806
    .word -17767129, -142241212
    .word 17767129, 142241212
    .word 9693497, 77604815
    .word -9693497, -77604815
    .word 121183688, 970180082
    .word -121183688, -970180082
    .word -127990979, -1024678325
    .word 127990979, 1024678325
    .word -51761540, -414395831
    .word 51761540, 414395831
    .word 72553087, 580850121
    .word -72553087, -580850121
    .word -51122379, -409278795
    .word 51122379, 409278795
    .word -38832494, -310887652
    .word 38832494, 310887652
    .word 30729474, 246015979
    .word -30729474, -246015979
    .word 47870358, 383243559
    .word -47870358, -383243559
    .word -57641592, -461470726
    .word 57641592, 461470726
    .word -17464639, -139819518
    .word 17464639, 139819518
    .word 97837916, 783277014
    .word -97837916, -783277014
    .word 102259006, 818671658
    .word -102259006, -818671658
    .word -104004075, -832642442
    .word 104004075, 832642442
    .word 116779911, 934924043
    .word -116779911, -934924043
    .word -133822573, -1071365271
    .word 133822573, 1071365271
    .word -76299803, -610845819
    .word 76299803, 610845819
    .word 101405307, 811837060
    .word -101405307, -811837060
    .word -50981668, -408152282
    .word 50981668, 408152282
    .word 73734931, 590311803
    .word -73734931, -590311803
    .word 97690615, 782097743
    .word -97690615, -782097743
    .word -22603673, -180961924
    .word 22603673, 180961924
    .word -87733063, -702378939
    .word 87733063, 702378939
    .word -65143703, -521531603
    .word 65143703, 521531603
    .word 6229225, 49870326
    .word -6229225, -49870326
    .word 9514119, 76168739
    .word -9514119, -76168739
    .word -19888508, -159224683
    .word 19888508, 159224683
    .word 75048436, 600827545
    .word -75048436, -600827545
    .word -27665242, -221484155
    .word 27665242, 221484155
    .word 30975027, 247981842
    .word -30975027, -247981842
    .word 124116485, 993659654
    .word -124116485, -993659654
    .word -27934678, -223641223
    .word 27934678, 223641223
    .word -98588829, -789288721
    .word 98588829, 789288721
    .word -115907454, -927939272
    .word 115907454, 927939272
.Lwntt_constants4:
    .word 268189697, 268189697, 268189697, 268189697
    .word 245761, 245761, 245761, 245761
    .word 2631585, 2631585, 2631585, 2631585
    .word 21071972, 21071972, 21071972, 21071972
    .word 8, 8, 8, 8
    .word 2147483648, 2147483648, 2147483648, 2147483648
    .word 3932144, 3932144, 3932144, 3932144
    .word 31485978, 31485978, 31485978, 31485978
    .word 42012646, 42012646, 42012646, 42012646
    .word -60100808, -60100808, -60100808, -60100808
    .word -481247057, -481247057, -481247057, -481247057
    .word -42666259, -42666259, -42666259, -42666259
.Lwntt_f4_1024:
    .word 1, 8
    .word -85593204, -685373107
    .word -115507027, -924902987
    .word -71412591, -571824247
    .word 131751217, 1054975591
    .word 8656448, 69315044
    .word -79883552, -639654034
    .word 78687427, 630076266
    .word 16565808, 132647906
    .word -46391650, -371473293
    .word 13307025, 106553752
    .word 10113020, 80978298
    .word 63844756, 511226088
    .word 24544084, 196532602
    .word 78238903, 626484786
    .word 72240245, 578451546
    .word 82668523, 661954219
    .word 110570302, 885372996
    .word -118524314, -949063402
    .word 21405473, 171400705
    .word 107681526, 862241611
    .word 106476961, 852596260
    .word 105328238, 843398055
    .word 85261681, 682718493
    .word -115993760, -928800419
    .word 109828264, 879431252
    .word 70962504, 568220251
    .word -120557731, -965345645
    .word -101968852, -816498340
    .word -40077087, -320910497
    .word 103400061, 827958504
    .word 88641232, 709779676
    .word 11122066, 89058063
    .word 125553555, 1005348861
    .word -123172019, -986279114
    .word 37679162, 301709518
    .word -131191855, -1050496594
    .word -101534159, -813017609
    .word -45469558, -364089797
    .word -53994704, -432353462
    .word -43729975, -350160380
    .word -30521509, -244395822
    .word 53265412, 426513779
    .word -10263692, -82184778
    .word -2571307, -20589306
    .word 16220639, 129884024
    .word 29028609, 232441678
    .word 109763871, 878915636
    .word 107684629, 862266457
    .word 18564979, 148655930
    .word -11541351, -92415416
    .word 16681530, 133574531
    .word -13065637, -104620879
    .word -116372989, -931837031
    .word -419324, -3357666
    .word -6096020, -48812849
    .word 77501245, 620578114
    .word 24500252, 196181625
    .word 93885298, 751770648
    .word 91147743, 729850139
    .word -70786149, -566808118
    .word 119972259, 960657577
    .word -59531795, -476690782
    .word -7427295, -59472809
    .word -115318, -923389
    .word -16509516, -132197158
    .word 129848384, 1039738978
    .word 124332856, 995574320
    .word -72317259, -579068223
    .word -42218230, -338055338
    .word -36452717, -291888967
    .word 121691209, 974421778
    .word -20635213, -165232979
    .word -55781056, -446657373
    .word 41937284, 335805710
    .word -124437804, -996414673
    .word -106010364, -848860063
    .word 99383426, 795795978
    .word 83970320, 672378138
    .word -92204696, -738313511
    .word -97765752, -782842727
    .word 64868132, 519420598
    .word -32876056, -263249459
    .word -18364226, -147048434
    .word 101135226, 809823220
    .word 86898850, 695827847
    .word 69627446, 557530000
    .word -104047841, -833145492
    .word -60911892, -487741675
    .word 82692873, 662149197
    .word 18188289, 145639649
    .word 58910372, 471714842
    .word 66809971, 534969545
    .word -103529735, -828996846
    .word 93883919, 751759606
    .word 120709379, 966559940
    .word -91275934, -730876607
    .word -95873248, -767688821
    .word 88154528, 705882476
    .word 123867278, 991846283
    .word -66662577, -533789313
    .word 90355936, 723509878
    .word 81723397, 654386282
    .word 1080623, 8652906
    .word 82384359, 659678824
    .word -42208566, -337977955
    .word -112150625, -898027165
    .word 67301195, 538902938
    .word -99824256, -799325850
    .word 91488373, 732577676
    .word 22665292, 181488493
    .word -946669, -7580292
    .word 11493169, 92029607
    .word 82102829, 657424520
    .word -99951593, -800345479
    .word 44020041, 352483035
    .word 13409820, 107376866
    .word -43902681, -351543294
    .word 81459572, 652273748
    .word 55638523, 445516064
    .word 133081615, 1065628528
    .word 58397759, 467610180
    .word -114916571, -920175010
    .word -84822450, -679201425
    .word 27322793, 218782645
    .word -127253920, -1018964246
    .word -32327996, -258860961
    .word -97087408, -777411002
    .word -111243726, -890765325
    .word -34292915, -274594718
    .word -20593511, -164899057
    .word -126896891, -1016105396
    .word 123045147, 985263208
    .word 74277499, 594764513
    .word 49108228, 393225832
    .word 107245760, 858752288
    .word -35688747, -285771607
    .word 29933263, 239685542
    .word -127100008, -1017731822
    .word -107435707, -860273256
    .word 12197401, 97668626
    .word 120592130, 965621089
    .word -32161878, -257530800
    .word -55783631, -446677992
    .word -7493350, -60001733
    .word -116217252, -930589993
    .word 71469016, 572276060
    .word 99966356, 800463691
    .word 53361571, 427283756
    .word -93555895, -749133009
    .word 33520655, 268410977
    .word 50074355, 400961930
    .word 81207529, 650255556
    .word 44327615, 354945881
    .word 74509335, 596620901
    .word 86936411, 696128610
    .word -106810059, -855263486
    .word 109429078, 876234838
    .word 44106951, 353178952
    .word -114324131, -915431147
    .word 117118853, 937809411
    .word 59143736, 473583465
    .word -73395119, -587699004
    .word -75312487, -603052004
    .word 5579678, 44678328
    .word 40280196, 322536858
    .word 7257334, 58111875
    .word 92925991, 744089159
    .word -47684634, -381826643
    .word 32603135, 261064090
    .word 74015319, 592665151
    .word 102436473, 820242736
    .word 27189077, 217711936
    .word 58292669, 466768690
    .word 60644106, 485597424
    .word 14769063, 118260775
    .word 24219832, 193936209
    .word -33161431, -265534551
    .word -38996092, -312254612
    .word -8503222, -68088112
    .word -11829858, -94725588
    .word -115732408, -926707687
    .word 125592923, 1005664093
    .word 47115714, 377271113
    .word -86647139, -693812314
    .word -69480692, -556354892
    .word -108363283, -867700664
    .word -127529581, -1021171555
    .word -117282818, -939122333
    .word 131895811, 1056133403
    .word -105135269, -841852888
    .word 78624782, 629574646
    .word 86218267, 690378194
    .word 133289705, 1067294774
    .word -17265437, -138250067
    .word -6950770, -55657115
    .word 60227130, 482258559
    .word -90086896, -721355586
    .word 31005348, 248270081
    .word -66864222, -535403951
    .word -84163616, -673925923
    .word 25567453, 204727056
    .word 83591797, 669347179
    .word -20382786, -163211712
    .word 75072247, 601128323
    .word -2888799, -23131569
    .word 48127391, 385371945
    .word 58687416, 469929560
    .word 10931566, 87532666
    .word -34472348, -276031497
    .word 73591419, 589270843
    .word -54305360, -434840987
    .word 62953087, 504086199
    .word -56431306, -451864140
    .word -116790429, -935179611
    .word -82103783, -657432159
    .word -41989376, -336222828
    .word -76281750, -610813214
    .word -5981044, -47892198
    .word -133980141, -1072823323
    .word -25830357, -206832216
    .word -12603863, -100923302
    .word -107771813, -862964568
    .word -38986468, -312177550
    .word 121250666, 970894205
    .word -5163641, -41346982
    .word -20314781, -162667174
    .word 98417915, 788064812
    .word -50224501, -402164199
    .word 13909712, 111379667
    .word 118802125, 951287927
    .word 16292891, 130462570
    .word -64923676, -519865357
    .word 23040313, 184491410
    .word 106740280, 854704742
    .word -85799352, -687023803
    .word 15766141, 126244708
    .word -19248437, -154128604
    .word -42476736, -340125281
    .word 133958613, 1072650941
    .word -55082018, -441059945
    .word -6989465, -55966959
    .word -53502040, -428408538
    .word 73022364, 584714232
    .word -85423795, -684016593
    .word 105933933, 848248055
    .word -76487423, -612460106
    .word -34835529, -278939608
    .word 31234073, 250101558
    .word -60947516, -488026928
    .word -61862721, -495355277
    .word 5997066, 48020492
    .word 13586414, 108790913
    .word -118846937, -951646751
    .word -62681737, -501913410
    .word 104665500, 838091292
    .word 78522975, 628759444
    .word 53902971, 431618925
    .word -24646562, -197353177
    .word -70109473, -561389750
    .word 36405869, 291513840
    .word 44569936, 356886226
    .word 30319740, 242780191
    .word -73625851, -589546552
    .word 62925155, 503862538
    .word 89983764, 720529774
    .word -96567175, -773245324
    .word 87611440, 701533791
    .word -17960386, -143814754
    .word 38919408, 311640578
    .word -36885620, -295355365
    .word 51565507, 412902078
    .word -114752088, -918857940
    .word -93651967, -749902289
    .word -88674071, -710042629
    .word -112110167, -897703204
    .word 2821427, 22592100
    .word -77652397, -621788438
    .word 88487476, 708548501
    .word -125014894, -1001035624
    .word -34117767, -273192250
    .word 36784900, 294548866
    .word -61868692, -495403089
    .word -86544332, -692989104
    .word -77856053, -623419179
    .word 132305391, 1059413046
    .word 119372554, 955855540
    .word -90563684, -725173385
    .word -46258996, -370411088
    .word 79625498, 637587711
    .word 22912063, 183464470
    .word -105524324, -844968180
    .word -35690094, -285782393
    .word 2409341, 19292391
    .word -89158899, -713924807
    .word 73412844, 587840934
    .word 84887516, 679722430
    .word -7486355, -59945722
    .word 26914169, 215510657
    .word -112817485, -903366934
    .word -61891875, -495588723
    .word -114864103, -919754881
    .word 115616040, 925775890
    .word -112786734, -903120700
    .word -124821721, -999488824
    .word 101085385, 809424127
    .word 44269235, 354478413
    .word 95324351, 763293621
    .word 25431303, 203636858
    .word -48587344, -389054941
    .word -114299119, -915230867
    .word -49938141, -399871220
    .word -63199504, -506059341
    .word -101739191, -814659368
    .word 39320078, 314848876
    .word 91571575, 733243902
    .word 6120222, 49006643
    .word -107004825, -856823042
    .word 83833822, 671285153
    .word 61184485, 489924417
    .word 44498458, 356313878
    .word 117987288, 944763257
    .word -82172090, -657979115
    .word 37601652, 301088870
    .word -10484504, -83952893
    .word -128526340, -1029152934
    .word -22697531, -181746641
    .word 36457992, 291931206
    .word 5607439, 44900620
    .word 48059372, 384827294
    .word -107301881, -859201667
    .word 66227464, 530305219
    .word -73237183, -586434359
    .word 46287551, 370639737
    .word 87332740, 699302148
    .word -129174342, -1034341700
    .word -34745390, -278217835
    .word 26622013, 213171267
    .word -88437335, -708147005
    .word -32295476, -258600563
    .word -47216325, -378076738
    .word 133324113, 1067570290
    .word -117165912, -938186228
    .word -69615943, -557437892
    .word 49799916, 398764406
    .word -4660751, -37320176
    .word -76685235, -614044052
    .word -23916885, -191510412
    .word 17833385, 142797815
    .word 118782992, 951134722
    .word 104775141, 838969224
    .word 47920635, 383716381
    .word -66362299, -531384887
    .word 25667522, 205528342
    .word 31613810, 253142238
    .word 14683354, 117574474
    .word 71169730, 569879578
    .word 4140654, 33155587
    .word 37500993, 300282860
    .word 121820807, 975459512
    .word 133560109, 1069459988
    .word 8851247, 70874864
    .word 71222639, 570303238
    .word 4533760, 36303317
    .word -85165011, -681944424
    .word 9494924, 76028998
    .word -96093759, -769454526
    .word -55143997, -441556231
    .word -86195106, -690192736
    .word -99247325, -794706172
    .word -48759335, -390432130
    .word -54207982, -434061249
    .word -32662659, -261540719
    .word -23814332, -190689236
    .word 26766383, 214327286
    .word -70819843, -567077917
    .word -14613703, -117016756
    .word 133542776, 1069321197
    .word -29547625, -236597611
    .word 118433525, 948336424
    .word 103521908, 828934173
    .word -93739317, -750601730
    .word -114677637, -918261786
    .word 130297143, 1043332339
    .word 68482754, 548364072
    .word 9820317, 78634528
    .word -25489481, -204102709
    .word -56284240, -450686534
    .word 52878196, 423413213
    .word -103128585, -825784705
    .word -97562862, -781218120
    .word -121031284, -969137540
    .word -33291135, -266573134
    .word 29428209, 235641407
    .word 102072972, 817332063
    .word 19307917, 154604880
    .word 3720967, 29795014
    .word -8266827, -66195219
    .word 22590424, 180889000
    .word 66430285, 531929274
    .word 14810840, 118595297
    .word -29833575, -238887307
    .word -33010289, -264324307
    .word -100620871, -805704610
    .word 104937856, 840272137
    .word 108886682, 871891693
    .word -58294844, -466786106
    .word -19075124, -152740830
    .word -80731427, -646443250
    .word 16331030, 130767961
    .word -99139148, -793839963
    .word -15499518, -124109769
    .word -31694834, -253791024
    .word -28297181, -226584892
    .word 22519406, 180320336
    .word -63080245, -505104395
    .word -25407813, -203448766
    .word 82383793, 659674291
    .word 129399438, 1036144118
    .word 94730286, 758536746
    .word -9816546, -78604332
    .word -114277312, -915056252
    .word 19353351, 154968685
    .word -87303069, -699064562
    .word -18540649, -148461112
    .word 21885236, 175242326
    .word 57186423, 457910612
    .word -122416227, -980227237
    .word -47965642, -384076767
    .word 82887019, 663703788
    .word 10010019, 80153534
    .word 49540479, 396687008
    .word -67506203, -540544505
    .word 7704875, 61695484
    .word -36193772, -289815509
    .word -77579097, -621201501
    .word -131783803, -1055236518
    .word -41359704, -331180836
    .word -50532021, -404626613
    .word -109997970, -880790144
    .word -81053394, -649021346
    .word 102938366, 824261559
    .word 22919365, 183522940
    .word 43083775, 344986043
    .word -11404183, -91317067
    .word -91559173, -733144595
    .word -38215504, -306004186
    .word -9972352, -79851922
    .word 87781787, 702897816
    .word 105774625, 846972423
    .word 36890838, 295397147
    .word 127131223, 1017981770
    .word 21334361, 170831288
    .word -21758738, -174229415
    .word -71858731, -575396637
    .word -42602962, -341136014
    .word -68406625, -547754482
    .word 70220376, 562277787
    .word -5183766, -41508130
    .word -39508112, -316354526
    .word 9042694, 72407843
    .word -100416849, -804070938
    .word 112201826, 898437148
    .word -37100522, -297076156
    .word -124456624, -996565371
    .word 10768734, 86228817
    .word -4052316, -32448235
    .word -97828424, -783344562
    .word 31829826, 254871949
    .word 47218664, 378095467
    .word 1875390, 15016868
    .word 13254638, 106134272
    .word 117746825, 942837790
    .word -33665206, -269568444
    .word -130324349, -1043550187
    .word -110913781, -888123346
    .word 95676496, 766113363
    .word 110275159, 883009688
    .word -12025057, -96288610
    .word -89648518, -717845348
    .word 5739809, 45960550
    .word 17585354, 140811748
    .word -9650204, -77272377
    .word 63806953, 510923386
    .word -4259409, -34106497
    .word -74265970, -594672196
    .word 84927816, 680045125
    .word 42275259, 338511988
    .word 62296898, 498831876
    .word -96596278, -773478362
    .word -107467981, -860531685
    .word 93384197, 747758166
    .word -110596469, -885582524
    .word -84455962, -676266834
    .word -46915154, -375665162
    .word 67968172, 544243644
    .word -62017265, -496592762
    .word 1690911, 13539684
    .word -42854915, -343153485
    .word -5604680, -44878527
    .word 75413849, 603863643
    .word 32774424, 262435658
    .word 25861262, 207079682
    .word -90384246, -723736566
    .word -32030552, -256479229
    .word -34121774, -273224335
    .word -5869135, -46996106
    .word -120628525, -965912516
    .word -94698894, -758285380
    .word 60530821, 484690313
    .word 42389168, 339424095
    .word -5732800, -45904427
.Lwntt_f4_512:
    .word 1, 8
    .word -115507027, -924902987
    .word 131751217, 1054975591
    .word -79883552, -639654034
    .word 16565808, 132647906
    .word 13307025, 106553752
    .word 63844756, 511226088
    .word 78238903, 626484786
    .word 82668523, 661954219
    .word -118524314, -949063402
    .word 107681526, 862241611
    .word 105328238, 843398055
    .word -115993760, -928800419
    .word 70962504, 568220251
    .word -101968852, -816498340
    .word 103400061, 827958504
    .word 11122066, 89058063
    .word -123172019, -986279114
    .word -131191855, -1050496594
    .word -45469558, -364089797
    .word -43729975, -350160380
    .word 53265412, 426513779
    .word -2571307, -20589306
    .word 29028609, 232441678
    .word 107684629, 862266457
    .word -11541351, -92415416
    .word -13065637, -104620879
    .word -419324, -3357666
    .word 77501245, 620578114
    .word 93885298, 751770648
    .word -70786149, -566808118
    .word -59531795, -476690782
    .word -115318, -923389
    .word 129848384, 1039738978
    .word -72317259, -579068223
    .word -36452717, -291888967
    .word -20635213, -165232979
    .word 41937284, 335805710
    .word -106010364, -848860063
    .word 83970320, 672378138
    .word -97765752, -782842727
    .word -32876056, -263249459
    .word 101135226, 809823220
    .word 69627446, 557530000
    .word -60911892, -487741675
    .word 18188289, 145639649
    .word 66809971, 534969545
    .word 93883919, 751759606
    .word -91275934, -730876607
    .word 88154528, 705882476
    .word -66662577, -533789313
    .word 81723397, 654386282
    .word 82384359, 659678824
    .word -112150625, -898027165
    .word -99824256, -799325850
    .word 22665292, 181488493
    .word 11493169, 92029607
    .word -99951593, -800345479
    .word 13409820, 107376866
    .word 81459572, 652273748
    .word 133081615, 1065628528
    .word -114916571, -920175010
    .word 27322793, 218782645
    .word -32327996, -258860961
    .word -111243726, -890765325
    .word -20593511, -164899057
    .word 123045147, 985263208
    .word 49108228, 393225832
    .word -35688747, -285771607
    .word -127100008, -1017731822
    .word 12197401, 97668626
    .word -32161878, -257530800
    .word -7493350, -60001733
    .word 71469016, 572276060
    .word 53361571, 427283756
    .word 33520655, 268410977
    .word 81207529, 650255556
    .word 74509335, 596620901
    .word -106810059, -855263486
    .word 44106951, 353178952
    .word 117118853, 937809411
    .word -73395119, -587699004
    .word 5579678, 44678328
    .word 7257334, 58111875
    .word -47684634, -381826643
    .word 74015319, 592665151
    .word 27189077, 217711936
    .word 60644106, 485597424
    .word 24219832, 193936209
    .word -38996092, -312254612
    .word -11829858, -94725588
    .word 125592923, 1005664093
    .word -86647139, -693812314
    .word -108363283, -867700664
    .word -117282818, -939122333
    .word -105135269, -841852888
    .word 86218267, 690378194
    .word -17265437, -138250067
    .word 60227130, 482258559
    .word 31005348, 248270081
    .word -84163616, -673925923
    .word 83591797, 669347179
    .word 75072247, 601128323
    .word 48127391, 385371945
    .word 10931566, 87532666
    .word 73591419, 589270843
    .word 62953087, 504086199
    .word -116790429, -935179611
    .word -41989376, -336222828
    .word -5981044, -47892198
    .word -25830357, -206832216
    .word -107771813, -862964568
    .word 121250666, 970894205
    .word -20314781, -162667174
    .word -50224501, -402164199
    .word 118802125, 951287927
    .word -64923676, -519865357
    .word 106740280, 854704742
    .word 15766141, 126244708
    .word -42476736, -340125281
    .word -55082018, -441059945
    .word -53502040, -428408538
    .word -85423795, -684016593
    .word -76487423, -612460106
    .word 31234073, 250101558
    .word -61862721, -495355277
    .word 13586414, 108790913
    .word -62681737, -501913410
    .word 78522975, 628759444
    .word -24646562, -197353177
    .word 36405869, 291513840
    .word 30319740, 242780191
    .word 62925155, 503862538
    .word -96567175, -773245324
    .word -17960386, -143814754
    .word -36885620, -295355365
    .word -114752088, -918857940
    .word -88674071, -710042629
    .word 2821427, 22592100
    .word 88487476, 708548501
    .word -34117767, -273192250
    .word -61868692, -495403089
    .word -77856053, -623419179
    .word 119372554, 955855540
    .word -46258996, -370411088
    .word 22912063, 183464470
    .word -35690094, -285782393
    .word -89158899, -713924807
    .word 84887516, 679722430
    .word 26914169, 215510657
    .word -61891875, -495588723
    .word 115616040, 925775890
    .word -124821721, -999488824
    .word 44269235, 354478413
    .word 25431303, 203636858
    .word -114299119, -915230867
    .word -63199504, -506059341
    .word 39320078, 314848876
    .word 6120222, 49006643
    .word 83833822, 671285153
    .word 44498458, 356313878
    .word -82172090, -657979115
    .word -10484504, -83952893
    .word -22697531, -181746641
    .word 5607439, 44900620
    .word -107301881, -859201667
    .word -73237183, -586434359
    .word 87332740, 699302148
    .word -34745390, -278217835
    .word -88437335, -708147005
    .word -47216325, -378076738
    .word -117165912, -938186228
    .word 49799916, 398764406
    .word -76685235, -614044052
    .word 17833385, 142797815
    .word 104775141, 838969224
    .word -66362299, -531384887
    .word 31613810, 253142238
    .word 71169730, 569879578
    .word 37500993, 300282860
    .word 133560109, 1069459988
    .word 71222639, 570303238
    .word -85165011, -681944424
    .word -96093759, -769454526
    .word -86195106, -690192736
    .word -48759335, -390432130
    .word -32662659, -261540719
    .word 26766383, 214327286
    .word -14613703, -117016756
    .word -29547625, -236597611
    .word 103521908, 828934173
    .word -114677637, -918261786
    .word 68482754, 548364072
    .word -25489481, -204102709
    .word 52878196, 423413213
    .word -97562862, -781218120
    .word -33291135, -266573134
    .word 102072972, 817332063
    .word 3720967, 29795014
    .word 22590424, 180889000
    .word 14810840, 118595297
    .word -33010289, -264324307
    .word 104937856, 840272137
    .word -58294844, -466786106
    .word -80731427, -646443250
    .word -99139148, -793839963
    .word -31694834, -253791024
    .word 22519406, 180320336
    .word -25407813, -203448766
    .word 129399438, 1036144118
    .word -9816546, -78604332
    .word 19353351, 154968685
    .word -18540649, -148461112
    .word 57186423, 457910612
    .word -47965642, -384076767
    .word 10010019, 80153534
    .word -67506203, -540544505
    .word -36193772, -289815509
    .word -131783803, -1055236518
    .word -50532021, -404626613
    .word -81053394, -649021346
    .word 22919365, 183522940
    .word -11404183, -91317067
    .word -38215504, -306004186
    .word 87781787, 702897816
    .word 36890838, 295397147
    .word 21334361, 170831288
    .word -71858731, -575396637
    .word -68406625, -547754482
    .word -5183766, -41508130
    .word 9042694, 72407843
    .word 112201826, 898437148
    .word -124456624, -996565371
    .word -4052316, -32448235
    .word 31829826, 254871949
    .word 1875390, 15016868
    .word 117746825, 942837790
    .word -130324349, -1043550187
    .word 95676496, 766113363
    .word -12025057, -96288610
    .word 5739809, 45960550
    .word -9650204, -77272377
    .word -4259409, -34106497
    .word 84927816, 680045125
    .word 62296898, 498831876
    .word -107467981, -860531685
    .word -110596469, -885582524
    .word -46915154, -375665162
    .word -62017265, -496592762
    .word -42854915, -343153485
    .word 75413849, 603863643
    .word 25861262, 207079682
    .word -32030552, -256479229
    .word -5869135, -46996106
    .word -94698894, -758285380
    .word 42389168, 339424095
.Lwntt_f4_256:
    .word 1, 8
    .word 131751217, 1054975591
    .word 16565808, 132647906
    .word 63844756, 511226088
    .word 82668523, 661954219
    .word 107681526, 862241611
    .word -115993760, -928800419
    .word -101968852, -816498340
    .word 11122066, 89058063
    .word -131191855, -1050496594
    .word -43729975, -350160380
    .word -2571307, -20589306
    .word 107684629, 862266457
    .word -13065637, -104620879
    .word 77501245, 620578114
    .word -70786149, -566808118
    .word -115318, -923389
    .word -72317259, -579068223
    .word -20635213, -165232979
    .word -106010364, -848860063
    .word -97765752, -782842727
    .word 101135226, 809823220
    .word -60911892, -487741675
    .word 66809971, 534969545
    .word -91275934, -730876607
    .word -66662577, -533789313
    .word 82384359, 659678824
    .word -99824256, -799325850
    .word 11493169, 92029607
    .word 13409820, 107376866
    .word 133081615, 1065628528
    .word 27322793, 218782645
    .word -111243726, -890765325
    .word 123045147, 985263208
    .word -35688747, -285771607
    .word 12197401, 97668626
    .word -7493350, -60001733
    .word 53361571, 427283756
    .word 81207529, 650255556
    .word -106810059, -855263486
    .word 117118853, 937809411
    .word 5579678, 44678328
    .word -47684634, -381826643
    .word 27189077, 217711936
    .word 24219832, 193936209
    .word -11829858, -94725588
    .word -86647139, -693812314
    .word -117282818, -939122333
    .word 86218267, 690378194
    .word 60227130, 482258559
    .word -84163616, -673925923
    .word 75072247, 601128323
    .word 10931566, 87532666
    .word 62953087, 504086199
    .word -41989376, -336222828
    .word -25830357, -206832216
    .word 121250666, 970894205
    .word -50224501, -402164199
    .word -64923676, -519865357
    .word 15766141, 126244708
    .word -55082018, -441059945
    .word -85423795, -684016593
    .word 31234073, 250101558
    .word 13586414, 108790913
    .word 78522975, 628759444
    .word 36405869, 291513840
    .word 62925155, 503862538
    .word -17960386, -143814754
    .word -114752088, -918857940
    .word 2821427, 22592100
    .word -34117767, -273192250
    .word -77856053, -623419179
    .word -46258996, -370411088
    .word -35690094, -285782393
    .word 84887516, 679722430
    .word -61891875, -495588723
    .word -124821721, -999488824
    .word 25431303, 203636858
    .word -63199504, -506059341
    .word 6120222, 49006643
    .word 44498458, 356313878
    .word -10484504, -83952893
    .word 5607439, 44900620
    .word -73237183, -586434359
    .word -34745390, -278217835
    .word -47216325, -378076738
    .word 49799916, 398764406
    .word 17833385, 142797815
    .word -66362299, -531384887
    .word 71169730, 569879578
    .word 133560109, 1069459988
    .word -85165011, -681944424
    .word -86195106, -690192736
    .word -32662659, -261540719
    .word -14613703, -117016756
    .word 103521908, 828934173
    .word 68482754, 548364072
    .word 52878196, 423413213
    .word -33291135, -266573134
    .word 3720967, 29795014
    .word 14810840, 118595297
    .word 104937856, 840272137
    .word -80731427, -646443250
    .word -31694834, -253791024
    .word -25407813, -203448766
    .word -9816546, -78604332
    .word -18540649, -148461112
    .word -47965642, -384076767
    .word -67506203, -540544505
    .word -131783803, -1055236518
    .word -81053394, -649021346
    .word -11404183, -91317067
    .word 87781787, 702897816
    .word 21334361, 170831288
    .word -68406625, -547754482
    .word 9042694, 72407843
    .word -124456624, -996565371
    .word 31829826, 254871949
    .word 117746825, 942837790
    .word 95676496, 766113363
    .word 5739809, 45960550
    .word -4259409, -34106497
    .word 62296898, 498831876
    .word -110596469, -885582524
    .word -62017265, -496592762
    .word 75413849, 603863643
    .word -32030552, -256479229
    .word -94698894, -758285380
.Lwntt_f4_128:
    .word 1, 8
    .word 16565808, 132647906
    .word 82668523, 661954219
    .word -115993760, -928800419
    .word 11122066, 89058063
    .word -43729975, -350160380
    .word 107684629, 862266457
    .word 77501245, 620578114
    .word -115318, -923389
    .word -20635213, -165232979
    .word -97765752, -782842727
    .word -60911892, -487741675
    .word -91275934, -730876607
    .word 82384359, 659678824
    .word 11493169, 92029607
    .word 133081615, 1065628528
    .word -111243726, -890765325
    .word -35688747, -285771607
    .word -7493350, -60001733
    .word 81207529, 650255556
    .word 117118853, 937809411
    .word -47684634, -381826643
    .word 24219832, 193936209
    .word -86647139, -693812314
    .word 86218267, 690378194
    .word -84163616, -673925923
    .word 10931566, 87532666
    .word -41989376, -336222828
    .word 121250666, 970894205
    .word -64923676, -519865357
    .word -55082018, -441059945
    .word 31234073, 250101558
    .word 78522975, 628759444
    .word 62925155, 503862538
    .word -114752088, -918857940
    .word -34117767, -273192250
    .word -46258996, -370411088
    .word 84887516, 679722430
    .word -124821721, -999488824
    .word -63199504, -506059341
    .word 44498458, 356313878
    .word 5607439, 44900620
    .word -34745390, -278217835
    .word 49799916, 398764406
    .word -66362299, -531384887
    .word 133560109, 1069459988
    .word -86195106, -690192736
    .word -14613703, -117016756
    .word 68482754, 548364072
    .word -33291135, -266573134
    .word 14810840, 118595297
    .word -80731427, -646443250
    .word -25407813, -203448766
    .word -18540649, -148461112
    .word -67506203, -540544505
    .word -81053394, -649021346
    .word 87781787, 702897816
    .word -68406625, -547754482
    .word -124456624, -996565371
    .word 117746825, 942837790
    .word 5739809, 45960550
    .word 62296898, 498831876
    .word -62017265, -496592762
    .word -32030552, -256479229
.Lwntt_f4_64:
    .word 1, 8
    .word 82668523, 661954219
    .word 11122066, 89058063
    .word 107684629, 862266457
    .word -115318, -923389
    .word -97765752, -782842727
    .word -91275934, -730876607
    .word 11493169, 92029607
    .word -111243726, -890765325
    .word -7493350, -60001733
    .word 117118853, 937809411
    .word 24219832, 193936209
    .word 86218267, 690378194
    .word 10931566, 87532666
    .word 121250666, 970894205
    .word -55082018, -441059945
    .word 78522975, 628759444
    .word -114752088, -918857940
    .word -46258996, -370411088
    .word -124821721, -999488824
    .word 44498458, 356313878
    .word -34745390, -278217835
    .word -66362299, -531384887
    .word -86195106, -690192736
    .word 68482754, 548364072
    .word 14810840, 118595297
    .word -25407813, -203448766
    .word -67506203, -540544505
    .word 87781787, 702897816
    .word -124456624, -996565371
    .word 5739809, 45960550
    .word -62017265, -496592762
.Lwntt_f4_32:
    .word 1, 8
    .word 11122066, 89058063
    .word -115318, -923389
    .word -91275934, -730876607
    .word -111243726, -890765325
    .word 117118853, 937809411
    .word 86218267, 690378194
    .word 121250666, 970894205
    .word 78522975, 628759444
    .word -46258996, -370411088
    .word 44498458, 356313878
    .word -66362299, -531384887
    .word 68482754, 548364072
    .word -25407813, -203448766
    .word 87781787, 702897816
    .word 5739809, 45960550
.Lwntt_f4_16:
    .word 1, 8
    .word -115318, -923389
    .word -111243726, -890765325
    .word 86218267, 690378194
    .word 78522975, 628759444
    .word 44498458, 356313878
    .word 68482754, 548364072
    .word 87781787, 702897816
.Lwntt_f4_8:
    .word 1, 8
    .word -111243726, -890765325
    .word 78522975, 628759444
    .word 68482754, 548364072
.Lwntt_i4_1024:
    .word 1, 8
    .word 5732800, 45904427
    .word -42389168, -339424095
    .word -60530821, -484690313
    .word 94698894, 758285380
    .word 120628525, 965912516
    .word 5869135, 46996106
    .word 34121774, 273224335
    .word 32030552, 256479229
    .word 90384246, 723736566
    .word -25861262, -207079682
    .word -32774424, -262435658
    .word -75413849, -603863643
    .word 5604680, 44878527
    .word 42854915, 343153485
    .word -1690911, -13539684
    .word 62017265, 496592762
    .word -67968172, -544243644
    .word 46915154, 375665162
    .word 84455962, 676266834
    .word 110596469, 885582524
    .word -93384197, -747758166
    .word 107467981, 860531685
    .word 96596278, 773478362
    .word -62296898, -498831876
    .word -42275259, -338511988
    .word -84927816, -680045125
    .word 74265970, 594672196
    .word 4259409, 34106497
    .word -63806953, -510923386
    .word 9650204, 77272377
    .word -17585354, -140811748
    .word -5739809, -45960550
    .word 89648518, 717845348
    .word 12025057, 96288610
    .word -110275159, -883009688
    .word -95676496, -766113363
    .word 110913781, 888123346
    .word 130324349, 1043550187
    .word 33665206, 269568444
    .word -117746825, -942837790
    .word -13254638, -106134272
    .word -1875390, -15016868
    .word -47218664, -378095467
    .word -31829826, -254871949
    .word 97828424, 783344562
    .word 4052316, 32448235
    .word -10768734, -86228817
    .word 124456624, 996565371
    .word 37100522, 297076156
    .word -112201826, -898437148
    .word 100416849, 804070938
    .word -9042694, -72407843
    .word 39508112, 316354526
    .word 5183766, 41508130
    .word -70220376, -562277787
    .word 68406625, 547754482
    .word 42602962, 341136014
    .word 71858731, 575396637
    .word 21758738, 174229415
    .word -21334361, -170831288
    .word -127131223, -1017981770
    .word -36890838, -295397147
    .word -105774625, -846972423
    .word -87781787, -702897816
    .word 9972352, 79851922
    .word 38215504, 306004186
    .word 91559173, 733144595
    .word 11404183, 91317067
    .word -43083775, -344986043
    .word -22919365, -183522940
    .word -102938366, -824261559
    .word 81053394, 649021346
    .word 109997970, 880790144
    .word 50532021, 404626613
    .word 41359704, 331180836
    .word 131783803, 1055236518
    .word 77579097, 621201501
    .word 36193772, 289815509
    .word -7704875, -61695484
    .word 67506203, 540544505
    .word -49540479, -396687008
    .word -10010019, -80153534
    .word -82887019, -663703788
    .word 47965642, 384076767
    .word 122416227, 980227237
    .word -57186423, -457910612
    .word -21885236, -175242326
    .word 18540649, 148461112
    .word 87303069, 699064562
    .word -19353351, -154968685
    .word 114277312, 915056252
    .word 9816546, 78604332
    .word -94730286, -758536746
    .word -129399438, -1036144118
    .word -82383793, -659674291
    .word 25407813, 203448766
    .word 63080245, 505104395
    .word -22519406, -180320336
    .word 28297181, 226584892
    .word 31694834, 253791024
    .word 15499518, 124109769
    .word 99139148, 793839963
    .word -16331030, -130767961
    .word 80731427, 646443250
    .word 19075124, 152740830
    .word 58294844, 466786106
    .word -108886682, -871891693
    .word -104937856, -840272137
    .word 100620871, 805704610
    .word 33010289, 264324307
    .word 29833575, 238887307
    .word -14810840, -118595297
    .word -66430285, -531929274
    .word -22590424, -180889000
    .word 8266827, 66195219
    .word -3720967, -29795014
    .word -19307917, -154604880
    .word -102072972, -817332063
    .word -29428209, -235641407
    .word 33291135, 266573134
    .word 121031284, 969137540
    .word 97562862, 781218120
    .word 103128585, 825784705
    .word -52878196, -423413213
    .word 56284240, 450686534
    .word 25489481, 204102709
    .word -9820317, -78634528
    .word -68482754, -548364072
    .word -130297143, -1043332339
    .word 114677637, 918261786
    .word 93739317, 750601730
    .word -103521908, -828934173
    .word -118433525, -948336424
    .word 29547625, 236597611
    .word -133542776, -1069321197
    .word 14613703, 117016756
    .word 70819843, 567077917
    .word -26766383, -214327286
    .word 23814332, 190689236
    .word 32662659, 261540719
    .word 54207982, 434061249
    .word 48759335, 390432130
    .word 99247325, 794706172
    .word 86195106, 690192736
    .word 55143997, 441556231
    .word 96093759, 769454526
    .word -9494924, -76028998
    .word 85165011, 681944424
    .word -4533760, -36303317
    .word -71222639, -570303238
    .word -8851247, -70874864
    .word -133560109, -1069459988
    .word -121820807, -975459512
    .word -37500993, -300282860
    .word -4140654, -33155587
    .word -71169730, -569879578
    .word -14683354, -117574474
    .word -31613810, -253142238
    .word -25667522, -205528342
    .word 66362299, 531384887
    .word -47920635, -383716381
    .word -104775141, -838969224
    .word -118782992, -951134722
    .word -17833385, -142797815
    .word 23916885, 191510412
    .word 76685235, 614044052
    .word 4660751, 37320176
    .word -49799916, -398764406
    .word 69615943, 557437892
    .word 117165912, 938186228
    .word -133324113, -1067570290
    .word 47216325, 378076738
    .word 32295476, 258600563
    .word 88437335, 708147005
    .word -26622013, -213171267
    .word 34745390, 278217835
    .word 129174342, 1034341700
    .word -87332740, -699302148
    .word -46287551, -370639737
    .word 73237183, 586434359
    .word -66227464, -530305219
    .word 107301881, 859201667
    .word -48059372, -384827294
    .word -5607439, -44900620
    .word -36457992, -291931206
    .word 22697531, 181746641
    .word 128526340, 1029152934
    .word 10484504, 83952893
    .word -37601652, -301088870
    .word 82172090, 657979115
    .word -117987288, -944763257
    .word -44498458, -356313878
    .word -61184485, -489924417
    .word -83833822, -671285153
    .word 107004825, 856823042
    .word -6120222, -49006643
    .word -91571575, -733243902
    .word -39320078, -314848876
    .word 101739191, 814659368
    .word 63199504, 506059341
    .word 49938141, 399871220
    .word 114299119, 915230867
    .word 48587344, 389054941
    .word -25431303, -203636858
    .word -95324351, -763293621
    .word -44269235, -354478413
    .word -101085385, -809424127
    .word 124821721, 999488824
    .word 112786734, 903120700
    .word -115616040, -925775890
    .word 114864103, 919754881
    .word 61891875, 495588723
    .word 112817485, 903366934
    .word -26914169, -215510657
    .word 7486355, 59945722
    .word -84887516, -679722430
    .word -73412844, -587840934
    .word 89158899, 713924807
    .word -2409341, -19292391
    .word 35690094, 285782393
    .word 105524324, 844968180
    .word -22912063, -183464470
    .word -79625498, -637587711
    .word 46258996, 370411088
    .word 90563684, 725173385
    .word -119372554, -955855540
    .word -132305391, -1059413046
    .word 77856053, 623419179
    .word 86544332, 692989104
    .word 61868692, 495403089
    .word -36784900, -294548866
    .word 34117767, 273192250
    .word 125014894, 1001035624
    .word -88487476, -708548501
    .word 77652397, 621788438
    .word -2821427, -22592100
    .word 112110167, 897703204
    .word 88674071, 710042629
    .word 93651967, 749902289
    .word 114752088, 918857940
    .word -51565507, -412902078
    .word 36885620, 295355365
    .word -38919408, -311640578
    .word 17960386, 143814754
    .word -87611440, -701533791
    .word 96567175, 773245324
    .word -89983764, -720529774
    .word -62925155, -503862538
    .word 73625851, 589546552
    .word -30319740, -242780191
    .word -44569936, -356886226
    .word -36405869, -291513840
    .word 70109473, 561389750
    .word 24646562, 197353177
    .word -53902971, -431618925
    .word -78522975, -628759444
    .word -104665500, -838091292
    .word 62681737, 501913410
    .word 118846937, 951646751
    .word -13586414, -108790913
    .word -5997066, -48020492
    .word 61862721, 495355277
    .word 60947516, 488026928
    .word -31234073, -250101558
    .word 34835529, 278939608
    .word 76487423, 612460106
    .word -105933933, -848248055
    .word 85423795, 684016593
    .word -73022364, -584714232
    .word 53502040, 428408538
    .word 6989465, 55966959
    .word 55082018, 441059945
    .word -133958613, -1072650941
    .word 42476736, 340125281
    .word 19248437, 154128604
    .word -15766141, -126244708
    .word 85799352, 687023803
    .word -106740280, -854704742
    .word -23040313, -184491410
    .word 64923676, 519865357
    .word -16292891, -130462570
    .word -118802125, -951287927
    .word -13909712, -111379667
    .word 50224501, 402164199
    .word -98417915, -788064812
    .word 20314781, 162667174
    .word 5163641, 41346982
    .word -121250666, -970894205
    .word 38986468, 312177550
    .word 107771813, 862964568
    .word 12603863, 100923302
    .word 25830357, 206832216
    .word 133980141, 1072823323
    .word 5981044, 47892198
    .word 76281750, 610813214
    .word 41989376, 336222828
    .word 82103783, 657432159
    .word 116790429, 935179611
    .word 56431306, 451864140
    .word -62953087, -504086199
    .word 54305360, 434840987
    .word -73591419, -589270843
    .word 34472348, 276031497
    .word -10931566, -87532666
    .word -58687416, -469929560
    .word -48127391, -385371945
    .word 2888799, 23131569
    .word -75072247, -601128323
    .word 20382786, 163211712
    .word -83591797, -669347179
    .word -25567453, -204727056
    .word 84163616, 673925923
    .word 66864222, 535403951
    .word -31005348, -248270081
    .word 90086896, 721355586
    .word -60227130, -482258559
    .word 6950770, 55657115
    .word 17265437, 138250067
    .word -133289705, -1067294774
    .word -86218267, -690378194
    .word -78624782, -629574646
    .word 105135269, 841852888
    .word -131895811, -1056133403
    .word 117282818, 939122333
    .word 127529581, 1021171555
    .word 108363283, 867700664
    .word 69480692, 556354892
    .word 86647139, 693812314
    .word -47115714, -377271113
    .word -125592923, -1005664093
    .word 115732408, 926707687
    .word 11829858, 94725588
    .word 8503222, 68088112
    .word 38996092, 312254612
    .word 33161431, 265534551
    .word -24219832, -193936209
    .word -14769063, -118260775
    .word -60644106, -485597424
    .word -58292669, -466768690
    .word -27189077, -217711936
    .word -102436473, -820242736
    .word -74015319, -592665151
    .word -32603135, -261064090
    .word 47684634, 381826643
    .word -92925991, -744089159
    .word -7257334, -58111875
    .word -40280196, -322536858
    .word -5579678, -44678328
    .word 75312487, 603052004
    .word 73395119, 587699004
    .word -59143736, -473583465
    .word -117118853, -937809411
    .word 114324131, 915431147
    .word -44106951, -353178952
    .word -109429078, -876234838
    .word 106810059, 855263486
    .word -86936411, -696128610
    .word -74509335, -596620901
    .word -44327615, -354945881
    .word -81207529, -650255556
    .word -50074355, -400961930
    .word -33520655, -268410977
    .word 93555895, 749133009
    .word -53361571, -427283756
    .word -99966356, -800463691
    .word -71469016, -572276060
    .word 116217252, 930589993
    .word 7493350, 60001733
    .word 55783631, 446677992
    .word 32161878, 257530800
    .word -120592130, -965621089
    .word -12197401, -97668626
    .word 107435707, 860273256
    .word 127100008, 1017731822
    .word -29933263, -239685542
    .word 35688747, 285771607
    .word -107245760, -858752288
    .word -49108228, -393225832
    .word -74277499, -594764513
    .word -123045147, -985263208
    .word 126896891, 1016105396
    .word 20593511, 164899057
    .word 34292915, 274594718
    .word 111243726, 890765325
    .word 97087408, 777411002
    .word 32327996, 258860961
    .word 127253920, 1018964246
    .word -27322793, -218782645
    .word 84822450, 679201425
    .word 114916571, 920175010
    .word -58397759, -467610180
    .word -133081615, -1065628528
    .word -55638523, -445516064
    .word -81459572, -652273748
    .word 43902681, 351543294
    .word -13409820, -107376866
    .word -44020041, -352483035
    .word 99951593, 800345479
    .word -82102829, -657424520
    .word -11493169, -92029607
    .word 946669, 7580292
    .word -22665292, -181488493
    .word -91488373, -732577676
    .word 99824256, 799325850
    .word -67301195, -538902938
    .word 112150625, 898027165
    .word 42208566, 337977955
    .word -82384359, -659678824
    .word -1080623, -8652906
    .word -81723397, -654386282
    .word -90355936, -723509878
    .word 66662577, 533789313
    .word -123867278, -991846283
    .word -88154528, -705882476
    .word 95873248, 767688821
    .word 91275934, 730876607
    .word -120709379, -966559940
    .word -93883919, -751759606
    .word 103529735, 828996846
    .word -66809971, -534969545
    .word -58910372, -471714842
    .word -18188289, -145639649
    .word -82692873, -662149197
    .word 60911892, 487741675
    .word 104047841, 833145492
    .word -69627446, -557530000
    .word -86898850, -695827847
    .word -101135226, -809823220
    .word 18364226, 147048434
    .word 32876056, 263249459
    .word -64868132, -519420598
    .word 97765752, 782842727
    .word 92204696, 738313511
    .word -83970320, -672378138
    .word -99383426, -795795978
    .word 106010364, 848860063
    .word 124437804, 996414673
    .word -41937284, -335805710
    .word 55781056, 446657373
    .word 20635213, 165232979
    .word -121691209, -974421778
    .word 36452717, 291888967
    .word 42218230, 338055338
    .word 72317259, 579068223
    .word -124332856, -995574320
    .word -129848384, -1039738978
    .word 16509516, 132197158
    .word 115318, 923389
    .word 7427295, 59472809
    .word 59531795, 476690782
    .word -119972259, -960657577
    .word 70786149, 566808118
    .word -91147743, -729850139
    .word -93885298, -751770648
    .word -24500252, -196181625
    .word -77501245, -620578114
    .word 6096020, 48812849
    .word 419324, 3357666
    .word 116372989, 931837031
    .word 13065637, 104620879
    .word -16681530, -133574531
    .word 11541351, 92415416
    .word -18564979, -148655930
    .word -107684629, -862266457
    .word -109763871, -878915636
    .word -29028609, -232441678
    .word -16220639, -129884024
    .word 2571307, 20589306
    .word 10263692, 82184778
    .word -53265412, -426513779
    .word 30521509, 244395822
    .word 43729975, 350160380
    .word 53994704, 432353462
    .word 45469558, 364089797
    .word 101534159, 813017609
    .word 131191855, 1050496594
    .word -37679162, -301709518
    .word 123172019, 986279114
    .word -125553555, -1005348861
    .word -11122066, -89058063
    .word -88641232, -709779676
    .word -103400061, -827958504
    .word 40077087, 320910497
    .word 101968852, 816498340
    .word 120557731, 965345645
    .word -70962504, -568220251
    .word -109828264, -879431252
    .word 115993760, 928800419
    .word -85261681, -682718493
    .word -105328238, -843398055
    .word -106476961, -852596260
    .word -107681526, -862241611
    .word -21405473, -171400705
    .word 118524314, 949063402
    .word -110570302, -885372996
    .word -82668523, -661954219
    .word -72240245, -578451546
    .word -78238903, -626484786
    .word -24544084, -196532602
    .word -63844756, -511226088
    .word -10113020, -80978298
    .word -13307025, -106553752
    .word 46391650, 371473293
    .word -16565808, -132647906
    .word -78687427, -630076266
    .word 79883552, 639654034
    .word -8656448, -69315044
    .word -131751217, -1054975591
    .word 71412591, 571824247
    .word 115507027, 924902987
    .word 85593204, 685373107
.Lwntt_i4_512:
    .word 1, 8
    .word -42389168, -339424095
    .word 94698894, 758285380
    .word 5869135, 46996106
    .word 32030552, 256479229
    .word -25861262, -207079682
    .word -75413849, -603863643
    .word 42854915, 343153485
    .word 62017265, 496592762
    .word 46915154, 375665162
    .word 110596469, 885582524
    .word 107467981, 860531685
    .word -62296898, -498831876
    .word -84927816, -680045125
    .word 4259409, 34106497
    .word 9650204, 77272377
    .word -5739809, -45960550
    .word 12025057, 96288610
    .word -95676496, -766113363
    .word 130324349, 1043550187
    .word -117746825, -942837790
    .word -1875390, -15016868
    .word -31829826, -254871949
    .word 4052316, 32448235
    .word 124456624, 996565371
    .word -112201826, -898437148
    .word -9042694, -72407843
    .word 5183766, 41508130
    .word 68406625, 547754482
    .word 71858731, 575396637
    .word -21334361, -170831288
    .word -36890838, -295397147
    .word -87781787, -702897816
    .word 38215504, 306004186
    .word 11404183, 91317067
    .word -22919365, -183522940
    .word 81053394, 649021346
    .word 50532021, 404626613
    .word 131783803, 1055236518
    .word 36193772, 289815509
    .word 67506203, 540544505
    .word -10010019, -80153534
    .word 47965642, 384076767
    .word -57186423, -457910612
    .word 18540649, 148461112
    .word -19353351, -154968685
    .word 9816546, 78604332
    .word -129399438, -1036144118
    .word 25407813, 203448766
    .word -22519406, -180320336
    .word 31694834, 253791024
    .word 99139148, 793839963
    .word 80731427, 646443250
    .word 58294844, 466786106
    .word -104937856, -840272137
    .word 33010289, 264324307
    .word -14810840, -118595297
    .word -22590424, -180889000
    .word -3720967, -29795014
    .word -102072972, -817332063
    .word 33291135, 266573134
    .word 97562862, 781218120
    .word -52878196, -423413213
    .word 25489481, 204102709
    .word -68482754, -548364072
    .word 114677637, 918261786
    .word -103521908, -828934173
    .word 29547625, 236597611
    .word 14613703, 117016756
    .word -26766383, -214327286
    .word 32662659, 261540719
    .word 48759335, 390432130
    .word 86195106, 690192736
    .word 96093759, 769454526
    .word 85165011, 681944424
    .word -71222639, -570303238
    .word -133560109, -1069459988
    .word -37500993, -300282860
    .word -71169730, -569879578
    .word -31613810, -253142238
    .word 66362299, 531384887
    .word -104775141, -838969224
    .word -17833385, -142797815
    .word 76685235, 614044052
    .word -49799916, -398764406
    .word 117165912, 938186228
    .word 47216325, 378076738
    .word 88437335, 708147005
    .word 34745390, 278217835
    .word -87332740, -699302148
    .word 73237183, 586434359
    .word 107301881, 859201667
    .word -5607439, -44900620
    .word 22697531, 181746641
    .word 10484504, 83952893
    .word 82172090, 657979115
    .word -44498458, -356313878
    .word -83833822, -671285153
    .word -6120222, -49006643
    .word -39320078, -314848876
    .word 63199504, 506059341
    .word 114299119, 915230867
    .word -25431303, -203636858
    .word -44269235, -354478413
    .word 124821721, 999488824
    .word -115616040, -925775890
    .word 61891875, 495588723
    .word -26914169, -215510657
    .word -84887516, -679722430
    .word 89158899, 713924807
    .word 35690094, 285782393
    .word -22912063, -183464470
    .word 46258996, 370411088
    .word -119372554, -955855540
    .word 77856053, 623419179
    .word 61868692, 495403089
    .word 34117767, 273192250
    .word -88487476, -708548501
    .word -2821427, -22592100
    .word 88674071, 710042629
    .word 114752088, 918857940
    .word 36885620, 295355365
    .word 17960386, 143814754
    .word 96567175, 773245324
    .word -62925155, -503862538
    .word -30319740, -242780191
    .word -36405869, -291513840
    .word 24646562, 197353177
    .word -78522975, -628759444
    .word 62681737, 501913410
    .word -13586414, -108790913
    .word 61862721, 495355277
    .word -31234073, -250101558
    .word 76487423, 612460106
    .word 85423795, 684016593
    .word 53502040, 428408538
    .word 55082018, 441059945
    .word 42476736, 340125281
    .word -15766141, -126244708
    .word -106740280, -854704742
    .word 64923676, 519865357
    .word -118802125, -951287927
    .word 50224501, 402164199
    .word 20314781, 162667174
    .word -121250666, -970894205
    .word 107771813, 862964568
    .word 25830357, 206832216
    .word 5981044, 47892198
    .word 41989376, 336222828
    .word 116790429, 935179611
    .word -62953087, -504086199
    .word -73591419, -589270843
    .word -10931566, -87532666
    .word -48127391, -385371945
    .word -75072247, -601128323
    .word -83591797, -669347179
    .word 84163616, 673925923
    .word -31005348, -248270081
    .word -60227130, -482258559
    .word 17265437, 138250067
    .word -86218267, -690378194
    .word 105135269, 841852888
    .word 117282818, 939122333
    .word 108363283, 867700664
    .word 86647139, 693812314
    .word -125592923, -1005664093
    .word 11829858, 94725588
    .word 38996092, 312254612
    .word -24219832, -193936209
    .word -60644106, -485597424
    .word -27189077, -217711936
    .word -74015319, -592665151
    .word 47684634, 381826643
    .word -7257334, -58111875
    .word -5579678, -44678328
    .word 73395119, 587699004
    .word -117118853, -937809411
    .word -44106951, -353178952
    .word 106810059, 855263486
    .word -74509335, -596620901
    .word -81207529, -650255556
    .word -33520655, -268410977
    .word -53361571, -427283756
    .word -71469016, -572276060
    .word 7493350, 60001733
    .word 32161878, 257530800
    .word -12197401, -97668626
    .word 127100008, 1017731822
    .word 35688747, 285771607
    .word -49108228, -393225832
    .word -123045147, -985263208
    .word 20593511, 164899057
    .word 111243726, 890765325
    .word 32327996, 258860961
    .word -27322793, -218782645
    .word 114916571, 920175010
    .word -133081615, -1065628528
    .word -81459572, -652273748
    .word -13409820, -107376866
    .word 99951593, 800345479
    .word -11493169, -92029607
    .word -22665292, -181488493
    .word 99824256, 799325850
    .word 112150625, 898027165
    .word -82384359, -659678824
    .word -81723397, -654386282
    .word 66662577, 533789313
    .word -88154528, -705882476
    .word 91275934, 730876607
    .word -93883919, -751759606
    .word -66809971, -534969545
    .word -18188289, -145639649
    .word 60911892, 487741675
    .word -69627446, -557530000
    .word -101135226, -809823220
    .word 32876056, 263249459
    .word 97765752, 782842727
    .word -83970320, -672378138
    .word 106010364, 848860063
    .word -41937284, -335805710
    .word 20635213, 165232979
    .word 36452717, 291888967
    .word 72317259, 579068223
    .word -129848384, -1039738978
    .word 115318, 923389
    .word 59531795, 476690782
    .word 70786149, 566808118
    .word -93885298, -751770648
    .word -77501245, -620578114
    .word 419324, 3357666
    .word 13065637, 104620879
    .word 11541351, 92415416
    .word -107684629, -862266457
    .word -29028609, -232441678
    .word 2571307, 20589306
    .word -53265412, -426513779
    .word 43729975, 350160380
    .word 45469558, 364089797
    .word 131191855, 1050496594
    .word 123172019, 986279114
    .word -11122066, -89058063
    .word -103400061, -827958504
    .word 101968852, 816498340
    .word -70962504, -568220251
    .word 115993760, 928800419
    .word -105328238, -843398055
    .word -107681526, -862241611
    .word 118524314, 949063402
    .word -82668523, -661954219
    .word -78238903, -626484786
    .word -63844756, -511226088
    .word -13307025, -106553752
    .word -16565808, -132647906
    .word 79883552, 639654034
    .word -131751217, -1054975591
    .word 115507027, 924902987
.Lwntt_i4_256:
    .word 1, 8
    .word 94698894, 758285380
    .word 32030552, 256479229
    .word -75413849, -603863643
    .word 62017265, 496592762
    .word 110596469, 885582524
    .word -62296898, -498831876
    .word 4259409, 34106497
    .word -5739809, -45960550
    .word -95676496, -766113363
    .word -117746825, -942837790
    .word -31829826, -254871949
    .word 124456624, 996565371
    .word -9042694, -72407843
    .word 68406625, 547754482
    .word -21334361, -170831288
    .word -87781787, -702897816
    .word 11404183, 91317067
    .word 81053394, 649021346
    .word 131783803, 1055236518
    .word 67506203, 540544505
    .word 47965642, 384076767
    .word 18540649, 148461112
    .word 9816546, 78604332
    .word 25407813, 203448766
    .word 31694834, 253791024
    .word 80731427, 646443250
    .word -104937856, -840272137
    .word -14810840, -118595297
    .word -3720967, -29795014
    .word 33291135, 266573134
    .word -52878196, -423413213
    .word -68482754, -548364072
    .word -103521908, -828934173
    .word 14613703, 117016756
    .word 32662659, 261540719
    .word 86195106, 690192736
    .word 85165011, 681944424
    .word -133560109, -1069459988
    .word -71169730, -569879578
    .word 66362299, 531384887
    .word -17833385, -142797815
    .word -49799916, -398764406
    .word 47216325, 378076738
    .word 34745390, 278217835
    .word 73237183, 586434359
    .word -5607439, -44900620
    .word 10484504, 83952893
    .word -44498458, -356313878
    .word -6120222, -49006643
    .word 63199504, 506059341
    .word -25431303, -203636858
    .word 124821721, 999488824
    .word 61891875, 495588723
    .word -84887516, -679722430
    .word 35690094, 285782393
    .word 46258996, 370411088
    .word 77856053, 623419179
    .word 34117767, 273192250
    .word -2821427, -22592100
    .word 114752088, 918857940
    .word 17960386, 143814754
    .word -62925155, -503862538
    .word -36405869, -291513840
    .word -78522975, -628759444
    .word -13586414, -108790913
    .word -31234073, -250101558
    .word 85423795, 684016593
    .word 55082018, 441059945
    .word -15766141, -126244708
    .word 64923676, 519865357
    .word 50224501, 402164199
    .word -121250666, -970894205
    .word 25830357, 206832216
    .word 41989376, 336222828
    .word -62953087, -504086199
    .word -10931566, -87532666
    .word -75072247, -601128323
    .word 84163616, 673925923
    .word -60227130, -482258559
    .word -86218267, -690378194
    .word 117282818, 939122333
    .word 86647139, 693812314
    .word 11829858, 94725588
    .word -24219832, -193936209
    .word -27189077, -217711936
    .word 47684634, 381826643
    .word -5579678, -44678328
    .word -117118853, -937809411
    .word 106810059, 855263486
    .word -81207529, -650255556
    .word -53361571, -427283756
    .word 7493350, 60001733
    .word -12197401, -97668626
    .word 35688747, 285771607
    .word -123045147, -985263208
    .word 111243726, 890765325
    .word -27322793, -218782645
    .word -133081615, -1065628528
    .word -13409820, -107376866
    .word -11493169, -92029607
    .word 99824256, 799325850
    .word -82384359, -659678824
    .word 66662577, 533789313
    .word 91275934, 730876607
    .word -66809971, -534969545
    .word 60911892, 487741675
    .word -101135226, -809823220
    .word 97765752, 782842727
    .word 106010364, 848860063
    .word 20635213, 165232979
    .word 72317259, 579068223
    .word 115318, 923389
    .word 70786149, 566808118
    .word -77501245, -620578114
    .word 13065637, 104620879
    .word -107684629, -862266457
    .word 2571307, 20589306
    .word 43729975, 350160380
    .word 131191855, 1050496594
    .word -11122066, -89058063
    .word 101968852, 816498340
    .word 115993760, 928800419
    .word -107681526, -862241611
    .word -82668523, -661954219
    .word -63844756, -511226088
    .word -16565808, -132647906
    .word -131751217, -1054975591
.Lwntt_i4_128:
    .word 1, 8
    .word 32030552, 256479229
    .word 62017265, 496592762
    .word -62296898, -498831876
    .word -5739809, -45960550
    .word -117746825, -942837790
    .word 124456624, 996565371
    .word 68406625, 547754482
    .word -87781787, -702897816
    .word 81053394, 649021346
    .word 67506203, 540544505
    .word 18540649, 148461112
    .word 25407813, 203448766
    .word 80731427, 646443250
    .word -14810840, -118595297
    .word 33291135, 266573134
    .word -68482754, -548364072
    .word 14613703, 117016756
    .word 86195106, 690192736
    .word -133560109, -1069459988
    .word 66362299, 531384887
    .word -49799916, -398764406
    .word 34745390, 278217835
    .word -5607439, -44900620
    .word -44498458, -356313878
    .word 63199504, 506059341
    .word 124821721, 999488824
    .word -84887516, -679722430
    .word 46258996, 370411088
    .word 34117767, 273192250
    .word 114752088, 918857940
    .word -62925155, -503862538
    .word -78522975, -628759444
    .word -31234073, -250101558
    .word 55082018, 441059945
    .word 64923676, 519865357
    .word -121250666, -970894205
    .word 41989376, 336222828
    .word -10931566, -87532666
    .word 84163616, 673925923
    .word -86218267, -690378194
    .word 86647139, 693812314
    .word -24219832, -193936209
    .word 47684634, 381826643
    .word -117118853, -937809411
    .word -81207529, -650255556
    .word 7493350, 60001733
    .word 35688747, 285771607
    .word 111243726, 890765325
    .word -133081615, -1065628528
    .word -11493169, -92029607
    .word -82384359, -659678824
    .word 91275934, 730876607
    .word 60911892, 487741675
    .word 97765752, 782842727
    .word 20635213, 165232979
    .word 115318, 923389
    .word -77501245, -620578114
    .word -107684629, -862266457
    .word 43729975, 350160380
    .word -11122066, -89058063
    .word 115993760, 928800419
    .word -82668523, -661954219
    .word -16565808, -132647906
.Lwntt_i4_64:
    .word 1, 8
    .word 62017265, 496592762
    .word -5739809, -45960550
    .word 124456624, 996565371
    .word -87781787, -702897816
    .word 67506203, 540544505
    .word 25407813, 203448766
    .word -14810840, -118595297
    .word -68482754, -548364072
    .word 86195106, 690192736
    .word 66362299, 531384887
    .word 34745390, 278217835
    .word -44498458, -356313878
    .word 124821721, 999488824
    .word 46258996, 370411088
    .word 114752088, 918857940
    .word -78522975, -628759444
    .word 55082018, 441059945
    .word -121250666, -970894205
    .word -10931566, -87532666
    .word -86218267, -690378194
    .word -24219832, -193936209
    .word -117118853, -937809411
    .word 7493350, 60001733
    .word 111243726, 890765325
    .word -11493169, -92029607
    .word 91275934, 730876607
    .word 97765752, 782842727
    .word 115318, 923389
    .word -107684629, -862266457
    .word -11122066, -89058063
    .word -82668523, -661954219
.Lwntt_i4_32:
    .word 1, 8
    .word -5739809, -45960550
    .word -87781787, -702897816
    .word 25407813, 203448766
    .word -68482754, -548364072
    .word 66362299, 531384887
    .word -44498458, -356313878
    .word 46258996, 370411088
    .word -78522975, -628759444
    .word -121250666, -970894205
    .word -86218267, -690378194
    .word -117118853, -937809411
    .word 111243726, 890765325
    .word 91275934, 730876607
    .word 115318, 923389
    .word -11122066, -89058063
.Lwntt_i4_16:
    .word 1, 8
    .word -87781787, -702897816
    .word -68482754, -548364072
    .word -44498458, -356313878
    .word -78522975, -628759444
    .word -86218267, -690378194
    .word 111243726, 890765325
    .word 115318, 923389
.Lwntt_i4_8:
    .word 1, 8
    .word -68482754, -548364072
    .word -78522975, -628759444
    .word 111243726, 890765325
.Lwntt_bottom4:
    .word 78522975, 628759444
    .word -78522975, -628759444
.Lwntt_quartic_twists4:
    .word 1, 8
    .word -1, -8
    .word 78522975, 628759444
    .word -78522975, -628759444
    .word -111243726, -890765325
    .word 111243726, 890765325
    .word 68482754, 548364072
    .word -68482754, -548364072
    .word -115318, -923389
    .word 115318, 923389
    .word 44498458, 356313878
    .word -44498458, -356313878
    .word 86218267, 690378194
    .word -86218267, -690378194
    .word 87781787, 702897816
    .word -87781787, -702897816
    .word 11122066, 89058063
    .word -11122066, -89058063
    .word -46258996, -370411088
    .word 46258996, 370411088
    .word 117118853, 937809411
    .word -117118853, -937809411
    .word -25407813, -203448766
    .word 25407813, 203448766
    .word -91275934, -730876607
    .word 91275934, 730876607
    .word -66362299, -531384887
    .word 66362299, 531384887
    .word 121250666, 970894205
    .word -121250666, -970894205
    .word 5739809, 45960550
    .word -5739809, -45960550
    .word 82668523, 661954219
    .word -82668523, -661954219
    .word -114752088, -918857940
    .word 114752088, 918857940
    .word -7493350, -60001733
    .word 7493350, 60001733
    .word 14810840, 118595297
    .word -14810840, -118595297
    .word -97765752, -782842727
    .word 97765752, 782842727
    .word -34745390, -278217835
    .word 34745390, 278217835
    .word 10931566, 87532666
    .word -10931566, -87532666
    .word -124456624, -996565371
    .word 124456624, 996565371
    .word 107684629, 862266457
    .word -107684629, -862266457
    .word -124821721, -999488824
    .word 124821721, 999488824
    .word 24219832, 193936209
    .word -24219832, -193936209
    .word -67506203, -540544505
    .word 67506203, 540544505
    .word 11493169, 92029607
    .word -11493169, -92029607
    .word -86195106, -690192736
    .word 86195106, 690192736
    .word -55082018, -441059945
    .word 55082018, 441059945
    .word -62017265, -496592762
    .word 62017265, 496592762
    .word 16565808, 132647906
    .word -16565808, -132647906
    .word 62925155, 503862538
    .word -62925155, -503862538
    .word -35688747, -285771607
    .word 35688747, 285771607
    .word -33291135, -266573134
    .word 33291135, 266573134
    .word -20635213, -165232979
    .word 20635213, 165232979
    .word 5607439, 44900620
    .word -5607439, -44900620
    .word -84163616, -673925923
    .word 84163616, 673925923
    .word -68406625, -547754482
    .word 68406625, 547754482
    .word -43729975, -350160380
    .word 43729975, 350160380
    .word 84887516, 679722430
    .word -84887516, -679722430
    .word -47684634, -381826643
    .word 47684634, 381826643
    .word -18540649, -148461112
    .word 18540649, 148461112
    .word 82384359, 659678824
    .word -82384359, -659678824
    .word 133560109, 1069459988
    .word -133560109, -1069459988
    .word -64923676, -519865357
    .word 64923676, 519865357
    .word 62296898, 498831876
    .word -62296898, -498831876
    .word -115993760, -928800419
    .word 115993760, 928800419
    .word -34117767, -273192250
    .word 34117767, 273192250
    .word 81207529, 650255556
    .word -81207529, -650255556
    .word -80731427, -646443250
    .word 80731427, 646443250
    .word -60911892, -487741675
    .word 60911892, 487741675
    .word 49799916, 398764406
    .word -49799916, -398764406
    .word -41989376, -336222828
    .word 41989376, 336222828
    .word 117746825, 942837790
    .word -117746825, -942837790
    .word 77501245, 620578114
    .word -77501245, -620578114
    .word -63199504, -506059341
    .word 63199504, 506059341
    .word -86647139, -693812314
    .word 86647139, 693812314
    .word -81053394, -649021346
    .word 81053394, 649021346
    .word 133081615, 1065628528
    .word -133081615, -1065628528
    .word -14613703, -117016756
    .word 14613703, 117016756
    .word 31234073, 250101558
    .word -31234073, -250101558
    .word -32030552, -256479229
    .word 32030552, 256479229
    .word 131751217, 1054975591
    .word -131751217, -1054975591
    .word 36405869, 291513840
    .word -36405869, -291513840
    .word 123045147, 985263208
    .word -123045147, -985263208
    .word 52878196, 423413213
    .word -52878196, -423413213
    .word -72317259, -579068223
    .word 72317259, 579068223
    .word -10484504, -83952893
    .word 10484504, 83952893
    .word 60227130, 482258559
    .word -60227130, -482258559
    .word 21334361, 170831288
    .word -21334361, -170831288
    .word -131191855, -1050496594
    .word 131191855, 1050496594
    .word -35690094, -285782393
    .word 35690094, 285782393
    .word 5579678, 44678328
    .word -5579678, -44678328
    .word -9816546, -78604332
    .word 9816546, 78604332
    .word -66662577, -533789313
    .word 66662577, 533789313
    .word 71169730, 569879578
    .word -71169730, -569879578
    .word -50224501, -402164199
    .word 50224501, 402164199
    .word -4259409, -34106497
    .word 4259409, 34106497
    .word 107681526, 862241611
    .word -107681526, -862241611
    .word 2821427, 22592100
    .word -2821427, -22592100
    .word 53361571, 427283756
    .word -53361571, -427283756
    .word 104937856, 840272137
    .word -104937856, -840272137
    .word 101135226, 809823220
    .word -101135226, -809823220
    .word -47216325, -378076738
    .word 47216325, 378076738
    .word 62953087, 504086199
    .word -62953087, -504086199
    .word 31829826, 254871949
    .word -31829826, -254871949
    .word -13065637, -104620879
    .word 13065637, 104620879
    .word 25431303, 203636858
    .word -25431303, -203636858
    .word -11829858, -94725588
    .word 11829858, 94725588
    .word -131783803, -1055236518
    .word 131783803, 1055236518
    .word 13409820, 107376866
    .word -13409820, -107376866
    .word -32662659, -261540719
    .word 32662659, 261540719
    .word -85423795, -684016593
    .word 85423795, 684016593
    .word 75413849, 603863643
    .word -75413849, -603863643
    .word 63844756, 511226088
    .word -63844756, -511226088
    .word -17960386, -143814754
    .word 17960386, 143814754
    .word 12197401, 97668626
    .word -12197401, -97668626
    .word 3720967, 29795014
    .word -3720967, -29795014
    .word -106010364, -848860063
    .word 106010364, 848860063
    .word -73237183, -586434359
    .word 73237183, 586434359
    .word 75072247, 601128323
    .word -75072247, -601128323
    .word 9042694, 72407843
    .word -9042694, -72407843
    .word -2571307, -20589306
    .word 2571307, 20589306
    .word -61891875, -495588723
    .word 61891875, 495588723
    .word 27189077, 217711936
    .word -27189077, -217711936
    .word -47965642, -384076767
    .word 47965642, 384076767
    .word -99824256, -799325850
    .word 99824256, 799325850
    .word -85165011, -681944424
    .word 85165011, 681944424
    .word 15766141, 126244708
    .word -15766141, -126244708
    .word -110596469, -885582524
    .word 110596469, 885582524
    .word -101968852, -816498340
    .word 101968852, 816498340
    .word -77856053, -623419179
    .word 77856053, 623419179
    .word -106810059, -855263486
    .word 106810059, 855263486
    .word -31694834, -253791024
    .word 31694834, 253791024
    .word 66809971, 534969545
    .word -66809971, -534969545
    .word 17833385, 142797815
    .word -17833385, -142797815
    .word -25830357, -206832216
    .word 25830357, 206832216
    .word 95676496, 766113363
    .word -95676496, -766113363
    .word -70786149, -566808118
    .word 70786149, 566808118
    .word 6120222, 49006643
    .word -6120222, -49006643
    .word -117282818, -939122333
    .word 117282818, 939122333
    .word -11404183, -91317067
    .word 11404183, 91317067
    .word 27322793, 218782645
    .word -27322793, -218782645
    .word 103521908, 828934173
    .word -103521908, -828934173
    .word 13586414, 108790913
    .word -13586414, -108790913
    .word -94698894, -758285380
    .word 94698894, 758285380
    .word -115507027, -924902987
    .word 115507027, 924902987
    .word -24646562, -197353177
    .word 24646562, 197353177
    .word -20593511, -164899057
    .word 20593511, 164899057
    .word -25489481, -204102709
    .word 25489481, 204102709
    .word 129848384, 1039738978
    .word -129848384, -1039738978
    .word -82172090, -657979115
    .word 82172090, 657979115
    .word -17265437, -138250067
    .word 17265437, 138250067
    .word 36890838, 295397147
    .word -36890838, -295397147
    .word -123172019, -986279114
    .word 123172019, 986279114
    .word 22912063, 183464470
    .word -22912063, -183464470
    .word -73395119, -587699004
    .word 73395119, 587699004
    .word 129399438, 1036144118
    .word -129399438, -1036144118
    .word 88154528, 705882476
    .word -88154528, -705882476
    .word 31613810, 253142238
    .word -31613810, -253142238
    .word -20314781, -162667174
    .word 20314781, 162667174
    .word -9650204, -77272377
    .word 9650204, 77272377
    .word -118524314, -949063402
    .word 118524314, 949063402
    .word -88674071, -710042629
    .word 88674071, 710042629
    .word 71469016, 572276060
    .word -71469016, -572276060
    .word -33010289, -264324307
    .word 33010289, 264324307
    .word -32876056, -263249459
    .word 32876056, 263249459
    .word -88437335, -708147005
    .word 88437335, 708147005
    .word 73591419, 589270843
    .word -73591419, -589270843
    .word -4052316, -32448235
    .word 4052316, 32448235
    .word -11541351, -92415416
    .word 11541351, 92415416
    .word 44269235, 354478413
    .word -44269235, -354478413
    .word -38996092, -312254612
    .word 38996092, 312254612
    .word -36193772, -289815509
    .word 36193772, 289815509
    .word -99951593, -800345479
    .word 99951593, 800345479
    .word -48759335, -390432130
    .word 48759335, 390432130
    .word -53502040, -428408538
    .word 53502040, 428408538
    .word -42854915, -343153485
    .word 42854915, 343153485
    .word 13307025, 106553752
    .word -13307025, -106553752
    .word -96567175, -773245324
    .word 96567175, 773245324
    .word -127100008, -1017731822
    .word 127100008, 1017731822
    .word 102072972, 817332063
    .word -102072972, -817332063
    .word 41937284, 335805710
    .word -41937284, -335805710
    .word -107301881, -859201667
    .word 107301881, 859201667
    .word 83591797, 669347179
    .word -83591797, -669347179
    .word -5183766, -41508130
    .word 5183766, 41508130
    .word 53265412, 426513779
    .word -53265412, -426513779
    .word 26914169, 215510657
    .word -26914169, -215510657
    .word 74015319, 592665151
    .word -74015319, -592665151
    .word 57186423, 457910612
    .word -57186423, -457910612
    .word -112150625, -898027165
    .word 112150625, 898027165
    .word 71222639, 570303238
    .word -71222639, -570303238
    .word 106740280, 854704742
    .word -106740280, -854704742
    .word -107467981, -860531685
    .word 107467981, 860531685
    .word 70962504, 568220251
    .word -70962504, -568220251
    .word -61868692, -495403089
    .word 61868692, 495403089
    .word 74509335, 596620901
    .word -74509335, -596620901
    .word -99139148, -793839963
    .word 99139148, 793839963
    .word 18188289, 145639649
    .word -18188289, -145639649
    .word -76685235, -614044052
    .word 76685235, 614044052
    .word -5981044, -47892198
    .word 5981044, 47892198
    .word -130324349, -1043550187
    .word 130324349, 1043550187
    .word 93885298, 751770648
    .word -93885298, -751770648
    .word 39320078, 314848876
    .word -39320078, -314848876
    .word -108363283, -867700664
    .word 108363283, 867700664
    .word 22919365, 183522940
    .word -22919365, -183522940
    .word -114916571, -920175010
    .word 114916571, 920175010
    .word -29547625, -236597611
    .word 29547625, 236597611
    .word -61862721, -495355277
    .word 61862721, 495355277
    .word -5869135, -46996106
    .word 5869135, 46996106
    .word -79883552, -639654034
    .word 79883552, 639654034
    .word 30319740, 242780191
    .word -30319740, -242780191
    .word 49108228, 393225832
    .word -49108228, -393225832
    .word -97562862, -781218120
    .word 97562862, 781218120
    .word -36452717, -291888967
    .word 36452717, 291888967
    .word -22697531, -181746641
    .word 22697531, 181746641
    .word 31005348, 248270081
    .word -31005348, -248270081
    .word -71858731, -575396637
    .word 71858731, 575396637
    .word -45469558, -364089797
    .word 45469558, 364089797
    .word -89158899, -713924807
    .word 89158899, 713924807
    .word 7257334, 58111875
    .word -7257334, -58111875
    .word 19353351, 154968685
    .word -19353351, -154968685
    .word 81723397, 654386282
    .word -81723397, -654386282
    .word 37500993, 300282860
    .word -37500993, -300282860
    .word 118802125, 951287927
    .word -118802125, -951287927
    .word 84927816, 680045125
    .word -84927816, -680045125
    .word 105328238, 843398055
    .word -105328238, -843398055
    .word 88487476, 708548501
    .word -88487476, -708548501
    .word 33520655, 268410977
    .word -33520655, -268410977
    .word -58294844, -466786106
    .word 58294844, 466786106
    .word 69627446, 557530000
    .word -69627446, -557530000
    .word -117165912, -938186228
    .word 117165912, 938186228
    .word -116790429, -935179611
    .word 116790429, 935179611
    .word 1875390, 15016868
    .word -1875390, -15016868
    .word -419324, -3357666
    .word 419324, 3357666
    .word -114299119, -915230867
    .word 114299119, 915230867
    .word 125592923, 1005664093
    .word -125592923, -1005664093
    .word -50532021, -404626613
    .word 50532021, 404626613
    .word 81459572, 652273748
    .word -81459572, -652273748
    .word 26766383, 214327286
    .word -26766383, -214327286
    .word -76487423, -612460106
    .word 76487423, 612460106
    .word 25861262, 207079682
    .word -25861262, -207079682
    .word 78238903, 626484786
    .word -78238903, -626484786
    .word -36885620, -295355365
    .word 36885620, 295355365
    .word -32161878, -257530800
    .word 32161878, 257530800
    .word 22590424, 180889000
    .word -22590424, -180889000
    .word 83970320, 672378138
    .word -83970320, -672378138
    .word 87332740, 699302148
    .word -87332740, -699302148
    .word 48127391, 385371945
    .word -48127391, -385371945
    .word 112201826, 898437148
    .word -112201826, -898437148
    .word 29028609, 232441678
    .word -29028609, -232441678
    .word 115616040, 925775890
    .word -115616040, -925775890
    .word 60644106, 485597424
    .word -60644106, -485597424
    .word 10010019, 80153534
    .word -10010019, -80153534
    .word 22665292, 181488493
    .word -22665292, -181488493
    .word -96093759, -769454526
    .word 96093759, 769454526
    .word -42476736, -340125281
    .word 42476736, 340125281
    .word -46915154, -375665162
    .word 46915154, 375665162
    .word 103400061, 827958504
    .word -103400061, -827958504
    .word 119372554, 955855540
    .word -119372554, -955855540
    .word 44106951, 353178952
    .word -44106951, -353178952
    .word 22519406, 180320336
    .word -22519406, -180320336
    .word 93883919, 751759606
    .word -93883919, -751759606
    .word 104775141, 838969224
    .word -104775141, -838969224
    .word -107771813, -862964568
    .word 107771813, 862964568
    .word -12025057, -96288610
    .word 12025057, 96288610
    .word -59531795, -476690782
    .word 59531795, 476690782
    .word 83833822, 671285153
    .word -83833822, -671285153
    .word -105135269, -841852888
    .word 105135269, 841852888
    .word -38215504, -306004186
    .word 38215504, 306004186
    .word -32327996, -258860961
    .word 32327996, 258860961
    .word -114677637, -918261786
    .word 114677637, 918261786
    .word -62681737, -501913410
    .word 62681737, 501913410
    .word 42389168, 339424095
    .word -42389168, -339424095
    .word -85593204, -685373107
    .word 85593204, 685373107
    .word 53902971, 431618925
    .word -53902971, -431618925
    .word -34292915, -274594718
    .word 34292915, 274594718
    .word 9820317, 78634528
    .word -9820317, -78634528
    .word -16509516, -132197158
    .word 16509516, 132197158
    .word 117987288, 944763257
    .word -117987288, -944763257
    .word 133289705, 1067294774
    .word -133289705, -1067294774
    .word 105774625, 846972423
    .word -105774625, -846972423
    .word 125553555, 1005348861
    .word -125553555, -1005348861
    .word 79625498, 637587711
    .word -79625498, -637587711
    .word 59143736, 473583465
    .word -59143736, -473583465
    .word 82383793, 659674291
    .word -82383793, -659674291
    .word -95873248, -767688821
    .word 95873248, 767688821
    .word 25667522, 205528342
    .word -25667522, -205528342
    .word -5163641, -41346982
    .word 5163641, 41346982
    .word 17585354, 140811748
    .word -17585354, -140811748
    .word 110570302, 885372996
    .word -110570302, -885372996
    .word -93651967, -749902289
    .word 93651967, 749902289
    .word -116217252, -930589993
    .word 116217252, 930589993
    .word -29833575, -238887307
    .word 29833575, 238887307
    .word 64868132, 519420598
    .word -64868132, -519420598
    .word 26622013, 213171267
    .word -26622013, -213171267
    .word -34472348, -276031497
    .word 34472348, 276031497
    .word 10768734, 86228817
    .word -10768734, -86228817
    .word 18564979, 148655930
    .word -18564979, -148655930
    .word 101085385, 809424127
    .word -101085385, -809424127
    .word -33161431, -265534551
    .word 33161431, 265534551
    .word 7704875, 61695484
    .word -7704875, -61695484
    .word 82102829, 657424520
    .word -82102829, -657424520
    .word -99247325, -794706172
    .word 99247325, 794706172
    .word -6989465, -55966959
    .word 6989465, 55966959
    .word 1690911, 13539684
    .word -1690911, -13539684
    .word -46391650, -371473293
    .word 46391650, 371473293
    .word 89983764, 720529774
    .word -89983764, -720529774
    .word 29933263, 239685542
    .word -29933263, -239685542
    .word 29428209, 235641407
    .word -29428209, -235641407
    .word -55781056, -446657373
    .word 55781056, 446657373
    .word 48059372, 384827294
    .word -48059372, -384827294
    .word 25567453, 204727056
    .word -25567453, -204727056
    .word 70220376, 562277787
    .word -70220376, -562277787
    .word -30521509, -244395822
    .word 30521509, 244395822
    .word -7486355, -59945722
    .word 7486355, 59945722
    .word 32603135, 261064090
    .word -32603135, -261064090
    .word 21885236, 175242326
    .word -21885236, -175242326
    .word -42208566, -337977955
    .word 42208566, 337977955
    .word 8851247, 70874864
    .word -8851247, -70874864
    .word 23040313, 184491410
    .word -23040313, -184491410
    .word -96596278, -773478362
    .word 96596278, 773478362
    .word 109828264, 879431252
    .word -109828264, -879431252
    .word 36784900, 294548866
    .word -36784900, -294548866
    .word 44327615, 354945881
    .word -44327615, -354945881
    .word 16331030, 130767961
    .word -16331030, -130767961
    .word 82692873, 662149197
    .word -82692873, -662149197
    .word -4660751, -37320176
    .word 4660751, 37320176
    .word -76281750, -610813214
    .word 76281750, 610813214
    .word -33665206, -269568444
    .word 33665206, 269568444
    .word 24500252, 196181625
    .word -24500252, -196181625
    .word -101739191, -814659368
    .word 101739191, 814659368
    .word -69480692, -556354892
    .word 69480692, 556354892
    .word 102938366, 824261559
    .word -102938366, -824261559
    .word 58397759, 467610180
    .word -58397759, -467610180
    .word 133542776, 1069321197
    .word -133542776, -1069321197
    .word -60947516, -488026928
    .word 60947516, 488026928
    .word -34121774, -273224335
    .word 34121774, 273224335
    .word 8656448, 69315044
    .word -8656448, -69315044
    .word 44569936, 356886226
    .word -44569936, -356886226
    .word 74277499, 594764513
    .word -74277499, -594764513
    .word -103128585, -825784705
    .word 103128585, 825784705
    .word -42218230, -338055338
    .word 42218230, 338055338
    .word -128526340, -1029152934
    .word 128526340, 1029152934
    .word -90086896, -721355586
    .word 90086896, 721355586
    .word -21758738, -174229415
    .word 21758738, 174229415
    .word -101534159, -813017609
    .word 101534159, 813017609
    .word 2409341, 19292391
    .word -2409341, -19292391
    .word 40280196, 322536858
    .word -40280196, -322536858
    .word -114277312, -915056252
    .word 114277312, 915056252
    .word 90355936, 723509878
    .word -90355936, -723509878
    .word 4140654, 33155587
    .word -4140654, -33155587
    .word 13909712, 111379667
    .word -13909712, -111379667
    .word -74265970, -594672196
    .word 74265970, 594672196
    .word 106476961, 852596260
    .word -106476961, -852596260
    .word -77652397, -621788438
    .word 77652397, 621788438
    .word -93555895, -749133009
    .word 93555895, 749133009
    .word 108886682, 871891693
    .word -108886682, -871891693
    .word 86898850, 695827847
    .word -86898850, -695827847
    .word 133324113, 1067570290
    .word -133324113, -1067570290
    .word -56431306, -451864140
    .word 56431306, 451864140
    .word 47218664, 378095467
    .word -47218664, -378095467
    .word -116372989, -931837031
    .word 116372989, 931837031
    .word -48587344, -389054941
    .word 48587344, 389054941
    .word -115732408, -926707687
    .word 115732408, 926707687
    .word -41359704, -331180836
    .word 41359704, 331180836
    .word -43902681, -351543294
    .word 43902681, 351543294
    .word -23814332, -190689236
    .word 23814332, 190689236
    .word 105933933, 848248055
    .word -105933933, -848248055
    .word 32774424, 262435658
    .word -32774424, -262435658
    .word 24544084, 196532602
    .word -24544084, -196532602
    .word 38919408, 311640578
    .word -38919408, -311640578
    .word 120592130, 965621089
    .word -120592130, -965621089
    .word -8266827, -66195219
    .word 8266827, 66195219
    .word 99383426, 795795978
    .word -99383426, -795795978
    .word 46287551, 370639737
    .word -46287551, -370639737
    .word -2888799, -23131569
    .word 2888799, 23131569
    .word -100416849, -804070938
    .word 100416849, 804070938
    .word 16220639, 129884024
    .word -16220639, -129884024
    .word -114864103, -919754881
    .word 114864103, 919754881
    .word 58292669, 466768690
    .word -58292669, -466768690
    .word 82887019, 663703788
    .word -82887019, -663703788
    .word 91488373, 732577676
    .word -91488373, -732577676
    .word 9494924, 76028998
    .word -9494924, -76028998
    .word -19248437, -154128604
    .word 19248437, 154128604
    .word -84455962, -676266834
    .word 84455962, 676266834
    .word -40077087, -320910497
    .word 40077087, 320910497
    .word 132305391, 1059413046
    .word -132305391, -1059413046
    .word 109429078, 876234838
    .word -109429078, -876234838
    .word -28297181, -226584892
    .word 28297181, 226584892
    .word -103529735, -828996846
    .word 103529735, 828996846
    .word 118782992, 951134722
    .word -118782992, -951134722
    .word -12603863, -100923302
    .word 12603863, 100923302
    .word 110275159, 883009688
    .word -110275159, -883009688
    .word 119972259, 960657577
    .word -119972259, -960657577
    .word -107004825, -856823042
    .word 107004825, 856823042
    .word 131895811, 1056133403
    .word -131895811, -1056133403
    .word -91559173, -733144595
    .word 91559173, 733144595
    .word -127253920, -1018964246
    .word 127253920, 1018964246
    .word -93739317, -750601730
    .word 93739317, 750601730
    .word -118846937, -951646751
    .word 118846937, 951646751
    .word 60530821, 484690313
    .word -60530821, -484690313
    .word -71412591, -571824247
    .word 71412591, 571824247
    .word -70109473, -561389750
    .word 70109473, 561389750
    .word -126896891, -1016105396
    .word 126896891, 1016105396
    .word -56284240, -450686534
    .word 56284240, 450686534
    .word 124332856, 995574320
    .word -124332856, -995574320
    .word 37601652, 301088870
    .word -37601652, -301088870
    .word -6950770, -55657115
    .word 6950770, 55657115
    .word 127131223, 1017981770
    .word -127131223, -1017981770
    .word 37679162, 301709518
    .word -37679162, -301709518
    .word -105524324, -844968180
    .word 105524324, 844968180
    .word -75312487, -603052004
    .word 75312487, 603052004
    .word 94730286, 758536746
    .word -94730286, -758536746
    .word 123867278, 991846283
    .word -123867278, -991846283
    .word 14683354, 117574474
    .word -14683354, -117574474
    .word 98417915, 788064812
    .word -98417915, -788064812
    .word 63806953, 510923386
    .word -63806953, -510923386
    .word 21405473, 171400705
    .word -21405473, -171400705
    .word -112110167, -897703204
    .word 112110167, 897703204
    .word 99966356, 800463691
    .word -99966356, -800463691
    .word -100620871, -805704610
    .word 100620871, 805704610
    .word -18364226, -147048434
    .word 18364226, 147048434
    .word -32295476, -258600563
    .word 32295476, 258600563
    .word -54305360, -434840987
    .word 54305360, 434840987
    .word -97828424, -783344562
    .word 97828424, 783344562
    .word 16681530, 133574531
    .word -16681530, -133574531
    .word 95324351, 763293621
    .word -95324351, -763293621
    .word -8503222, -68088112
    .word 8503222, 68088112
    .word -77579097, -621201501
    .word 77579097, 621201501
    .word 44020041, 352483035
    .word -44020041, -352483035
    .word -54207982, -434061249
    .word 54207982, 434061249
    .word 73022364, 584714232
    .word -73022364, -584714232
    .word -5604680, -44878527
    .word 5604680, 44878527
    .word 10113020, 80978298
    .word -10113020, -80978298
    .word 87611440, 701533791
    .word -87611440, -701533791
    .word -107435707, -860273256
    .word 107435707, 860273256
    .word 19307917, 154604880
    .word -19307917, -154604880
    .word -124437804, -996414673
    .word 124437804, 996414673
    .word 66227464, 530305219
    .word -66227464, -530305219
    .word -20382786, -163211712
    .word 20382786, 163211712
    .word -39508112, -316354526
    .word 39508112, 316354526
    .word -10263692, -82184778
    .word 10263692, 82184778
    .word -112817485, -903366934
    .word 112817485, 903366934
    .word 102436473, 820242736
    .word -102436473, -820242736
    .word -122416227, -980227237
    .word 122416227, 980227237
    .word 67301195, 538902938
    .word -67301195, -538902938
    .word 4533760, 36303317
    .word -4533760, -36303317
    .word -85799352, -687023803
    .word 85799352, 687023803
    .word 93384197, 747758166
    .word -93384197, -747758166
    .word -120557731, -965345645
    .word 120557731, 965345645
    .word -86544332, -692989104
    .word 86544332, 692989104
    .word 86936411, 696128610
    .word -86936411, -696128610
    .word -15499518, -124109769
    .word 15499518, 124109769
    .word 58910372, 471714842
    .word -58910372, -471714842
    .word -23916885, -191510412
    .word 23916885, 191510412
    .word -133980141, -1072823323
    .word 133980141, 1072823323
    .word -110913781, -888123346
    .word 110913781, 888123346
    .word 91147743, 729850139
    .word -91147743, -729850139
    .word 91571575, 733243902
    .word -91571575, -733243902
    .word -127529581, -1021171555
    .word 127529581, 1021171555
    .word 43083775, 344986043
    .word -43083775, -344986043
    .word -84822450, -679201425
    .word 84822450, 679201425
    .word 118433525, 948336424
    .word -118433525, -948336424
    .word 5997066, 48020492
    .word -5997066, -48020492
    .word -120628525, -965912516
    .word 120628525, 965912516
    .word 78687427, 630076266
    .word -78687427, -630076266
    .word -73625851, -589546552
    .word 73625851, 589546552
    .word 107245760, 858752288
    .word -107245760, -858752288
    .word -121031284, -969137540
    .word 121031284, 969137540
    .word 121691209, 974421778
    .word -121691209, -974421778
    .word 36457992, 291931206
    .word -36457992, -291931206
    .word -66864222, -535403951
    .word 66864222, 535403951
    .word -42602962, -341136014
    .word 42602962, 341136014
    .word -53994704, -432353462
    .word 53994704, 432353462
    .word 73412844, 587840934
    .word -73412844, -587840934
    .word 92925991, 744089159
    .word -92925991, -744089159
    .word -87303069, -699064562
    .word 87303069, 699064562
    .word 1080623, 8652906
    .word -1080623, -8652906
    .word 121820807, 975459512
    .word -121820807, -975459512
    .word 16292891, 130462570
    .word -16292891, -130462570
    .word 42275259, 338511988
    .word -42275259, -338511988
    .word 85261681, 682718493
    .word -85261681, -682718493
    .word -125014894, -1001035624
    .word 125014894, 1001035624
    .word 50074355, 400961930
    .word -50074355, -400961930
    .word -19075124, -152740830
    .word 19075124, 152740830
    .word -104047841, -833145492
    .word 104047841, 833145492
    .word -69615943, -557437892
    .word 69615943, 557437892
    .word -82103783, -657432159
    .word 82103783, 657432159
    .word 13254638, 106134272
    .word -13254638, -106134272
    .word -6096020, -48812849
    .word 6096020, 48812849
    .word -49938141, -399871220
    .word 49938141, 399871220
    .word 47115714, 377271113
    .word -47115714, -377271113
    .word -109997970, -880790144
    .word 109997970, 880790144
    .word 55638523, 445516064
    .word -55638523, -445516064
    .word -70819843, -567077917
    .word 70819843, 567077917
    .word -34835529, -278939608
    .word 34835529, 278939608
    .word -90384246, -723736566
    .word 90384246, 723736566
    .word 72240245, 578451546
    .word -72240245, -578451546
    .word 51565507, 412902078
    .word -51565507, -412902078
    .word -55783631, -446677992
    .word 55783631, 446677992
    .word 66430285, 531929274
    .word -66430285, -531929274
    .word -92204696, -738313511
    .word 92204696, 738313511
    .word -129174342, -1034341700
    .word 129174342, 1034341700
    .word 58687416, 469929560
    .word -58687416, -469929560
    .word -37100522, -297076156
    .word 37100522, 297076156
    .word 109763871, 878915636
    .word -109763871, -878915636
    .word -112786734, -903120700
    .word 112786734, 903120700
    .word 14769063, 118260775
    .word -14769063, -118260775
    .word 49540479, 396687008
    .word -49540479, -396687008
    .word -946669, -7580292
    .word 946669, 7580292
    .word -55143997, -441556231
    .word 55143997, 441556231
    .word 133958613, 1072650941
    .word -133958613, -1072650941
    .word 67968172, 544243644
    .word -67968172, -544243644
    .word 88641232, 709779676
    .word -88641232, -709779676
    .word -90563684, -725173385
    .word 90563684, 725173385
    .word -114324131, -915431147
    .word 114324131, 915431147
    .word -63080245, -505104395
    .word 63080245, 505104395
    .word 120709379, 966559940
    .word -120709379, -966559940
    .word 47920635, 383716381
    .word -47920635, -383716381
    .word -38986468, -312177550
    .word 38986468, 312177550
    .word -89648518, -717845348
    .word 89648518, 717845348
    .word -7427295, -59472809
    .word 7427295, 59472809
    .word 61184485, 489924417
    .word -61184485, -489924417
    .word 78624782, 629574646
    .word -78624782, -629574646
    .word -9972352, -79851922
    .word 9972352, 79851922
    .word -97087408, -777411002
    .word 97087408, 777411002
    .word 130297143, 1043332339
    .word -130297143, -1043332339
    .word 104665500, 838091292
    .word -104665500, -838091292
    .word -5732800, -45904427
    .word 5732800, 45904427
.Lwntt_crt:
    .word 16777216, 16777216, 16777216, 16777216
    .word -1868267581, -1064189974, 277381099, 540229622
    .word 1075560442, 0, 0, 0
    .word 962068292, -322185521, -1313960213, 841492403
    .word -2079041576, 0, 0, 0
    .word -63921036, -23031379, -21985169, -10472645
    .word -6284354, 0, 0, 0
.section .note.GNU-stack,"",%progbits
