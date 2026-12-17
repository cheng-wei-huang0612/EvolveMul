// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: tmp/mull50.QvjPckYp/jobs/12288/m001a0/sym/__9.sym.s; SHA-256: 8eaedea43982365e89e4f8626c0a00054e7bc152c3a1499a00216ca627d27b59
// SLOTHY version: 0.1.12; revision unavailable for the runtime snapshot.
// SLOTHY Python source tree SHA-256: a30eb1429baf7b59b69f3ddfb1526c4d5fed01478e121f4a3dc5a7b7f5254b44
// CPU timing model: slothy-related/my_cortex_a76_frontend.py; SHA-256: 95f3a6a0188739bfcad57dd6fd8d82588dbf91962d817b63a8fa84397b39d993
// CPU model revision: repository-local file; version unavailable.
// Architecture model: slothy-related/my_aarch64_neon.py; SHA-256: 6dee692f12965f980b8658fd9f05cc5088e9a389c19dc979ed2c4c448af8f072
// Architecture runtime path: /work/slothy-related/my_aarch64_neon.py; version unavailable.
// CPU timing extension: slothy-related/aarch64_asr.py; SHA-256: 77728e907f6bc8874b80a11a84da5d388d4daa7aabef247f7f21ec025398a325
// CPU timing extension: slothy-related/smaddl_a76.py; SHA-256: 8616de846c2fcbd482e0f0605f35506d37cd4c1ec07d6a4bf50cc2d73931d1d8
// CPU timing extension: slothy-related/neon_addp_words.py; SHA-256: cc2fdd958a0a9657891e316f6a4621511ab2d3df757405a6f139f10823a46200
// Architecture extension: slothy-related/aarch64_asr.py; SHA-256: 77728e907f6bc8874b80a11a84da5d388d4daa7aabef247f7f21ec025398a325
// Architecture extension: slothy-related/smaddl_a76.py; SHA-256: 8616de846c2fcbd482e0f0605f35506d37cd4c1ec07d6a4bf50cc2d73931d1d8
// Architecture extension: slothy-related/neon_addp_words.py; SHA-256: cc2fdd958a0a9657891e316f6a4621511ab2d3df757405a6f139f10823a46200
// Solver: OR-Tools 9.14.6206; execution host: colossus0b.
// Effective configuration: {"allocation_stage": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "source_order_constraints": {"file": "tools/adjacent_source_order.py", "policy": "adjacent-strict-order-v1", "sha256": "64baef7b1896849bb427e55b620f122b1550198182abefff0d9c3464fee3d6b5", "slothy_core_sha256": "ae364ff72171d762fc5456623d222e9e8aa0d037067c4d0502215315cea58188", "solves": [{"adjacent_pairs": 8, "instructions": 9, "ordered_pairs": 36}]}, "timeout_seconds_per_solver_call": 75.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "c1897627343e72a5f0e52720887e55953bace577326e90dd063e93f7da7b1287", "definitions": 8}]}}, "allow_renaming": true, "allow_reordering": true, "allow_spills": false, "allow_useless_instructions": true, "architecture_input_binding": "static", "callee_saved_gpr_pool": [], "fixed_vector_regs": [], "functional_only": false, "hints": {"order_hint_orig_order": true, "rename_hint_orig_rename": true}, "inputs_are_outputs": false, "mode": "window", "outputs": ["x0", "x1", "x2", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "pass_scopes": {"allocation": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}, {"begin": "slothy_zone2_begin", "end": "slothy_zone2_end"}, {"begin": "slothy_zone3_begin", "end": "slothy_zone3_end"}, {"begin": "slothy_zone4_begin", "end": "slothy_zone4_end"}, {"begin": "slothy_zone5_begin", "end": "slothy_zone5_end"}, {"begin": "slothy_zone6_begin", "end": "slothy_zone6_end"}, {"begin": "slothy_zone7_begin", "end": "slothy_zone7_end"}, {"begin": "slothy_zone8_begin", "end": "slothy_zone8_end"}, {"begin": "slothy_zone9_begin", "end": "slothy_zone9_end"}, {"begin": "slothy_zone10_begin", "end": "slothy_zone10_end"}, {"begin": "slothy_zone11_begin", "end": "slothy_zone11_end"}, {"begin": "slothy_zone12_begin", "end": "slothy_zone12_end"}]}, "scheduling": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}, {"begin": "slothy_zone2_begin", "end": "slothy_zone2_end"}, {"begin": "slothy_zone3_begin", "end": "slothy_zone3_end"}, {"begin": "slothy_zone4_begin", "end": "slothy_zone4_end"}, {"begin": "slothy_zone5_begin", "end": "slothy_zone5_end"}, {"begin": "slothy_zone6_begin", "end": "slothy_zone6_end"}, {"begin": "slothy_zone7_begin", "end": "slothy_zone7_end"}, {"begin": "slothy_zone8_begin", "end": "slothy_zone8_end"}, {"begin": "slothy_zone9_begin", "end": "slothy_zone9_end"}, {"begin": "slothy_zone10_begin", "end": "slothy_zone10_end"}, {"begin": "slothy_zone11_begin", "end": "slothy_zone11_end"}, {"begin": "slothy_zone12_begin", "end": "slothy_zone12_end"}]}}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "region_boundary_contract": "Explicit shared register state is reserved and declared live in every region", "region_jobs": 3, "region_live_gprs": ["x3", "x4", "x5", "x6", "x7", "x8", "x9"], "region_stages": [{"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "source_order_constraints": {"file": "tools/adjacent_source_order.py", "policy": "adjacent-strict-order-v1", "sha256": "64baef7b1896849bb427e55b620f122b1550198182abefff0d9c3464fee3d6b5", "slothy_core_sha256": "ae364ff72171d762fc5456623d222e9e8aa0d037067c4d0502215315cea58188", "solves": [{"adjacent_pairs": 29, "instructions": 30, "ordered_pairs": 435}]}, "timeout_seconds_per_solver_call": 75.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "568ead494565376241e1adefa990db3942d52409ef1316a7b4a5cd52b5f36ac1", "definitions": 20}]}}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "window": {"allow_renaming": true, "estimate_performance": false, "factor": 1.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.6, "stride_instructions": 18, "target_window_instructions": 32}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "source_order_constraints": {"file": "tools/adjacent_source_order.py", "policy": "adjacent-strict-order-v1", "sha256": "64baef7b1896849bb427e55b620f122b1550198182abefff0d9c3464fee3d6b5", "slothy_core_sha256": "ae364ff72171d762fc5456623d222e9e8aa0d037067c4d0502215315cea58188", "solves": [{"adjacent_pairs": 24, "instructions": 25, "ordered_pairs": 300}]}, "timeout_seconds_per_solver_call": 75.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "8bd5e95aa5fa20abbf8b302189217e764ea33615fe8d9ac945b938fc2562fa4d", "definitions": 24}]}}, "region": ["slothy_zone1_begin", "slothy_zone1_end"], "window": {"allow_renaming": true, "estimate_performance": false, "factor": 1.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.72, "stride_instructions": 18, "target_window_instructions": 32}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "source_order_constraints": {"file": "tools/adjacent_source_order.py", "policy": "adjacent-strict-order-v1", "sha256": "64baef7b1896849bb427e55b620f122b1550198182abefff0d9c3464fee3d6b5", "slothy_core_sha256": "ae364ff72171d762fc5456623d222e9e8aa0d037067c4d0502215315cea58188", "solves": [{"adjacent_pairs": 16, "instructions": 17, "ordered_pairs": 136}]}, "timeout_seconds_per_solver_call": 75.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "7c9722ee07fdebf6335c1b3bbc18e9f1146cfbf566a8b7ee420d2e65ccb040e6", "definitions": 16}]}}, "region": ["slothy_zone2_begin", "slothy_zone2_end"], "window": {"allow_renaming": true, "estimate_performance": false, "factor": 1.0, "optimize_seam": 0, "repeat": 1, "stepsize": 1.0, "stride_instructions": 18, "target_window_instructions": 32}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "source_order_constraints": {"file": "tools/adjacent_source_order.py", "policy": "adjacent-strict-order-v1", "sha256": "64baef7b1896849bb427e55b620f122b1550198182abefff0d9c3464fee3d6b5", "slothy_core_sha256": "ae364ff72171d762fc5456623d222e9e8aa0d037067c4d0502215315cea58188", "solves": [{"adjacent_pairs": 6, "instructions": 7, "ordered_pairs": 21}]}, "timeout_seconds_per_solver_call": 75.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "ce2bb285e9b98123e24e5bce18ad3eca98800d8a2a54de988af1ef44168533ee", "definitions": 5}]}}, "region": ["slothy_zone3_begin", "slothy_zone3_end"], "window": {"allow_renaming": true, "estimate_performance": false, "factor": 1.0, "optimize_seam": 0, "repeat": 1, "stepsize": 1.0, "stride_instructions": 18, "target_window_instructions": 32}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "source_order_constraints": {"file": "tools/adjacent_source_order.py", "policy": "adjacent-strict-order-v1", "sha256": "64baef7b1896849bb427e55b620f122b1550198182abefff0d9c3464fee3d6b5", "slothy_core_sha256": "ae364ff72171d762fc5456623d222e9e8aa0d037067c4d0502215315cea58188", "solves": [{"adjacent_pairs": 27, "instructions": 28, "ordered_pairs": 378}]}, "timeout_seconds_per_solver_call": 75.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "a4e645feba403ea81e60987b7c910e4792b1209bac3ac7ba13d633f6684c8140", "definitions": 28}]}}, "region": ["slothy_zone4_begin", "slothy_zone4_end"], "window": {"allow_renaming": true, "estimate_performance": false, "factor": 1.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.6428571428571429, "stride_instructions": 18, "target_window_instructions": 32}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "source_order_constraints": {"file": "tools/adjacent_source_order.py", "policy": "adjacent-strict-order-v1", "sha256": "64baef7b1896849bb427e55b620f122b1550198182abefff0d9c3464fee3d6b5", "slothy_core_sha256": "ae364ff72171d762fc5456623d222e9e8aa0d037067c4d0502215315cea58188", "solves": [{"adjacent_pairs": 16, "instructions": 17, "ordered_pairs": 136}]}, "timeout_seconds_per_solver_call": 75.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "e00e24560a67ba9f37c430aa23d5422b4df9baefc541d4da493272dc4ced73bb", "definitions": 14}]}}, "region": ["slothy_zone5_begin", "slothy_zone5_end"], "window": {"allow_renaming": true, "estimate_performance": false, "factor": 1.0, "optimize_seam": 0, "repeat": 1, "stepsize": 1.0, "stride_instructions": 18, "target_window_instructions": 32}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "source_order_constraints": {"file": "tools/adjacent_source_order.py", "policy": "adjacent-strict-order-v1", "sha256": "64baef7b1896849bb427e55b620f122b1550198182abefff0d9c3464fee3d6b5", "slothy_core_sha256": "ae364ff72171d762fc5456623d222e9e8aa0d037067c4d0502215315cea58188", "solves": [{"adjacent_pairs": 21, "instructions": 22, "ordered_pairs": 231}]}, "timeout_seconds_per_solver_call": 75.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "16fdb913e0159f9808772d9b78e525e8c3ab4c344af0b0f3d99f36a9ba50512f", "definitions": 16}]}}, "region": ["slothy_zone6_begin", "slothy_zone6_end"], "window": {"allow_renaming": true, "estimate_performance": false, "factor": 1.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.8181818181818182, "stride_instructions": 18, "target_window_instructions": 32}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "source_order_constraints": {"file": "tools/adjacent_source_order.py", "policy": "adjacent-strict-order-v1", "sha256": "64baef7b1896849bb427e55b620f122b1550198182abefff0d9c3464fee3d6b5", "slothy_core_sha256": "ae364ff72171d762fc5456623d222e9e8aa0d037067c4d0502215315cea58188", "solves": [{"adjacent_pairs": 10, "instructions": 11, "ordered_pairs": 55}]}, "timeout_seconds_per_solver_call": 75.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "5e97e15bbdd02e0cddda7fe66c4bcd899758150fbdbd8406e2091292faceafad", "definitions": 8}]}}, "region": ["slothy_zone7_begin", "slothy_zone7_end"], "window": {"allow_renaming": true, "estimate_performance": false, "factor": 1.0, "optimize_seam": 0, "repeat": 1, "stepsize": 1.0, "stride_instructions": 18, "target_window_instructions": 32}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "source_order_constraints": {"file": "tools/adjacent_source_order.py", "policy": "adjacent-strict-order-v1", "sha256": "64baef7b1896849bb427e55b620f122b1550198182abefff0d9c3464fee3d6b5", "slothy_core_sha256": "ae364ff72171d762fc5456623d222e9e8aa0d037067c4d0502215315cea58188", "solves": [{"adjacent_pairs": 11, "instructions": 12, "ordered_pairs": 66}]}, "timeout_seconds_per_solver_call": 75.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "00a304cc4925b0556878e1dd86841926f22e443b17ec988b207da09f2fe82f9d", "definitions": 12}]}}, "region": ["slothy_zone8_begin", "slothy_zone8_end"], "window": {"allow_renaming": true, "estimate_performance": false, "factor": 1.0, "optimize_seam": 0, "repeat": 1, "stepsize": 1.0, "stride_instructions": 18, "target_window_instructions": 32}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "source_order_constraints": {"file": "tools/adjacent_source_order.py", "policy": "adjacent-strict-order-v1", "sha256": "64baef7b1896849bb427e55b620f122b1550198182abefff0d9c3464fee3d6b5", "slothy_core_sha256": "ae364ff72171d762fc5456623d222e9e8aa0d037067c4d0502215315cea58188", "solves": [{"adjacent_pairs": 6, "instructions": 7, "ordered_pairs": 21}]}, "timeout_seconds_per_solver_call": 75.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "a185abeea5c307b4da6551144dc81530afd4fe2635ea8b5b6a98502d5a163e45", "definitions": 6}]}}, "region": ["slothy_zone9_begin", "slothy_zone9_end"], "window": {"allow_renaming": true, "estimate_performance": false, "factor": 1.0, "optimize_seam": 0, "repeat": 1, "stepsize": 1.0, "stride_instructions": 18, "target_window_instructions": 32}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "source_order_constraints": {"file": "tools/adjacent_source_order.py", "policy": "adjacent-strict-order-v1", "sha256": "64baef7b1896849bb427e55b620f122b1550198182abefff0d9c3464fee3d6b5", "slothy_core_sha256": "ae364ff72171d762fc5456623d222e9e8aa0d037067c4d0502215315cea58188", "solves": [{"adjacent_pairs": 1, "instructions": 2, "ordered_pairs": 1}]}, "timeout_seconds_per_solver_call": 75.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "d8b9fa3875c1f2abf09a5075d5c647c2edd95334647578370aa3a02de6b21709", "definitions": 2}]}}, "region": ["slothy_zone10_begin", "slothy_zone10_end"], "window": {"allow_renaming": true, "estimate_performance": false, "factor": 1.0, "optimize_seam": 0, "repeat": 1, "stepsize": 1.0, "stride_instructions": 18, "target_window_instructions": 32}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "source_order_constraints": {"file": "tools/adjacent_source_order.py", "policy": "adjacent-strict-order-v1", "sha256": "64baef7b1896849bb427e55b620f122b1550198182abefff0d9c3464fee3d6b5", "slothy_core_sha256": "ae364ff72171d762fc5456623d222e9e8aa0d037067c4d0502215315cea58188", "solves": [{"adjacent_pairs": 16, "instructions": 17, "ordered_pairs": 136}]}, "timeout_seconds_per_solver_call": 75.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "a52d03dd5798484a928d2a120d9b3434b8aace77ca9bf55697729fdbfae8a069", "definitions": 16}]}}, "region": ["slothy_zone11_begin", "slothy_zone11_end"], "window": {"allow_renaming": true, "estimate_performance": false, "factor": 1.0, "optimize_seam": 0, "repeat": 1, "stepsize": 1.0, "stride_instructions": 18, "target_window_instructions": 32}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "source_order_constraints": {"file": "tools/adjacent_source_order.py", "policy": "adjacent-strict-order-v1", "sha256": "64baef7b1896849bb427e55b620f122b1550198182abefff0d9c3464fee3d6b5", "slothy_core_sha256": "ae364ff72171d762fc5456623d222e9e8aa0d037067c4d0502215315cea58188", "solves": [{"adjacent_pairs": 8, "instructions": 9, "ordered_pairs": 36}]}, "timeout_seconds_per_solver_call": 75.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "c1897627343e72a5f0e52720887e55953bace577326e90dd063e93f7da7b1287", "definitions": 8}]}}, "region": ["slothy_zone12_begin", "slothy_zone12_end"], "window": {"allow_renaming": true, "estimate_performance": false, "factor": 1.0, "optimize_seam": 0, "repeat": 1, "stepsize": 1.0, "stride_instructions": 18, "target_window_instructions": 32}}], "regions": [["slothy_zone0_begin", "slothy_zone0_end"], ["slothy_zone1_begin", "slothy_zone1_end"], ["slothy_zone2_begin", "slothy_zone2_end"], ["slothy_zone3_begin", "slothy_zone3_end"], ["slothy_zone4_begin", "slothy_zone4_end"], ["slothy_zone5_begin", "slothy_zone5_end"], ["slothy_zone6_begin", "slothy_zone6_end"], ["slothy_zone7_begin", "slothy_zone7_end"], ["slothy_zone8_begin", "slothy_zone8_end"], ["slothy_zone9_begin", "slothy_zone9_end"], ["slothy_zone10_begin", "slothy_zone10_end"], ["slothy_zone11_begin", "slothy_zone11_end"], ["slothy_zone12_begin", "slothy_zone12_end"]], "reserved_regs": ["flags", "sp", "t0", "t00", "t01", "t02", "t03", "t04", "t05", "t06", "t07", "t0_0", "t0_1", "t0_10", "t0_11", "t0_12", "t0_13", "t0_14", "t0_15", "t0_2", "t0_3", "t0_4", "t0_5", "t0_6", "t0_7", "t0_8", "t0_9", "t1", "t10", "t10_0", "t10_1", "t10_10", "t10_11", "t10_12", "t10_13", "t10_14", "t10_15", "t10_2", "t10_3", "t10_4", "t10_5", "t10_6", "t10_7", "t10_8", "t10_9", "t11", "t11_0", "t11_1", "t11_10", "t11_11", "t11_12", "t11_13", "t11_14", "t11_15", "t11_2", "t11_3", "t11_4", "t11_5", "t11_6", "t11_7", "t11_8", "t11_9", "t12", "t12_0", "t12_1", "t12_10", "t12_11", "t12_12", "t12_13", "t12_14", "t12_15", "t12_2", "t12_3", "t12_4", "t12_5", "t12_6", "t12_7", "t12_8", "t12_9", "t13", "t13_0", "t13_1", "t13_10", "t13_11", "t13_12", "t13_13", "t13_14", "t13_15", "t13_2", "t13_3", "t13_4", "t13_5", "t13_6", "t13_7", "t13_8", "t13_9", "t14", "t14_0", "t14_1", "t14_10", "t14_11", "t14_12", "t14_13", "t14_14", "t14_15", "t14_2", "t14_3", "t14_4", "t14_5", "t14_6", "t14_7", "t14_8", "t14_9", "t15", "t15_0", "t15_1", "t15_10", "t15_11", "t15_12", "t15_13", "t15_14", "t15_15", "t15_2", "t15_3", "t15_4", "t15_5", "t15_6", "t15_7", "t15_8", "t15_9", "t16", "t17", "t18", "t19", "t1_0", "t1_1", "t1_10", "t1_11", "t1_12", "t1_13", "t1_14", "t1_15", "t1_2", "t1_3", "t1_4", "t1_5", "t1_6", "t1_7", "t1_8", "t1_9", "t2", "t20", "t21", "t22", "t23", "t24", "t25", "t26", "t27", "t28", "t29", "t2_0", "t2_1", "t2_10", "t2_11", "t2_12", "t2_13", "t2_14", "t2_15", "t2_2", "t2_3", "t2_4", "t2_5", "t2_6", "t2_7", "t2_8", "t2_9", "t3", "t30", "t31", "t32", "t33", "t34", "t35", "t36", "t37", "t38", "t39", "t3_0", "t3_1", "t3_10", "t3_11", "t3_12", "t3_13", "t3_14", "t3_15", "t3_2", "t3_3", "t3_4", "t3_5", "t3_6", "t3_7", "t3_8", "t3_9", "t4", "t40", "t41", "t42", "t43", "t44", "t45", "t46", "t47", "t48", "t49", "t4_0", "t4_1", "t4_10", "t4_11", "t4_12", "t4_13", "t4_14", "t4_15", "t4_2", "t4_3", "t4_4", "t4_5", "t4_6", "t4_7", "t4_8", "t4_9", "t5", "t50", "t51", "t52", "t53", "t54", "t55", "t56", "t57", "t58", "t59", "t5_0", "t5_1", "t5_10", "t5_11", "t5_12", "t5_13", "t5_14", "t5_15", "t5_2", "t5_3", "t5_4", "t5_5", "t5_6", "t5_7", "t5_8", "t5_9", "t6", "t60", "t61", "t62", "t63", "t64", "t65", "t66", "t67", "t68", "t69", "t6_0", "t6_1", "t6_10", "t6_11", "t6_12", "t6_13", "t6_14", "t6_15", "t6_2", "t6_3", "t6_4", "t6_5", "t6_6", "t6_7", "t6_8", "t6_9", "t7", "t70", "t71", "t72", "t73", "t74", "t75", "t76", "t77", "t78", "t79", "t7_0", "t7_1", "t7_10", "t7_11", "t7_12", "t7_13", "t7_14", "t7_15", "t7_2", "t7_3", "t7_4", "t7_5", "t7_6", "t7_7", "t7_8", "t7_9", "t8", "t80", "t81", "t82", "t83", "t84", "t85", "t86", "t87", "t88", "t89", "t8_0", "t8_1", "t8_10", "t8_11", "t8_12", "t8_13", "t8_14", "t8_15", "t8_2", "t8_3", "t8_4", "t8_5", "t8_6", "t8_7", "t8_8", "t8_9", "t9", "t90", "t91", "t92", "t93", "t94", "t95", "t96", "t97", "t98", "t99", "t9_0", "t9_1", "t9_10", "t9_11", "t9_12", "t9_13", "t9_14", "t9_15", "t9_2", "t9_3", "t9_4", "t9_5", "t9_6", "t9_7", "t9_8", "t9_9", "v10", "v11", "v12", "v13", "v14", "v15", "v8", "v9", "x0", "x1", "x18", "x19", "x2", "x20", "x21", "x22", "x23", "x24", "x25", "x26", "x27", "x28", "x29", "x3", "x30", "x4", "x5", "x6", "x7", "x8", "x9"], "seed": 19, "selfcheck": true, "selftest": false, "software_pipelining": false, "source_metadata": {"id": "mull_12288bits__9", "note": "Extract the first eight light rows and joint projection for signed 4096-bit products.", "parent": "mull_12288bits__8", "tags": "toom3, balanced, paired-evaluation, shared-odd, pinned-child"}, "stalls_first_attempt": 32, "timeout_seconds_per_solver_call": 5.0, "variable_size": true, "window_stage": {"allow_renaming": true, "estimate_performance": false, "factor": 1.0, "optimize_seam": 0, "repeat": 1, "stepsize": 1.0, "stride_instructions": 18, "target_window_instructions": 32}, "workers": 3}
// Selfcheck passed. Callable correctness and speed are recorded in README.md.
// @id: mull_12288bits__9
// @tags: toom3, balanced, paired-evaluation, shared-odd, pinned-child
// @parent: mull_12288bits__8
// @note: Extract the first eight light rows and joint projection for signed 4096-bit products.
// @wide-recipe: balanced-toom3 single49-frame
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9
// Child archive: mull/8192bits/opt/__49.opt.9934f295bd350ece.s; SHA-256: 9934f295bd350ece7b1bb80e6f356ae70affc6385992099b7328ac53fa17ee05

.text
.global mul12288
.p2align 6
.type mul12288, %function
mul12288:
    stp x19, x20, [sp, #-160]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x30, [sp, #48]
    stp x26, x27, [sp, #64]
    stp x28, x29, [sp, #80]
    stp d8, d9, [sp, #96]
    stp d10, d11, [sp, #112]
    stp d12, d13, [sp, #128]
    stp d14, d15, [sp, #144]
    mov x19, x0
    mov x20, x1
    mov x21, x2
    sub sp, sp, #2, lsl #12
    sub sp, sp, #160
    mov x22, sp
    add x23, x22, #4096
    add x23, x23, #2144
    add x24, x22, #4096
    add x24, x24, #2672
    add x0, x22, #0
    mov x1, x20
    mov x2, x21
    bl .Ltoom_leaf4096
    add x0, x22, #1024
    stp xzr, xzr, [x0]
    add x0, x22, #1040
    add x1, x20, #1024
    add x2, x21, #1024
    bl .Ltoom_leaf4096
    add x0, x22, #2064
    stp xzr, xzr, [x0]
    add x2, x22, #4096
    add x2, x2, #3200
    mov x0, x23
    mov x1, x20
    bl .Ltoom_eval_opposites
    add x2, x22, #4096
    add x2, x2, #3728
    mov x0, x24
    mov x1, x21
    bl .Ltoom_eval_opposites
    add x0, x22, #2080
    mov x1, x23
    mov x2, x24
    bl .Ltoom_widened_product
    add x0, x22, #3120
    add x1, x22, #4096
    add x1, x1, #3200
    add x2, x22, #4096
    add x2, x2, #3728
    bl .Ltoom_signed_product
    mov x0, x23
    mov x1, x20
    bl .Ltoom_eval_two
    mov x0, x24
    mov x1, x21
    bl .Ltoom_eval_two
    add x0, x22, #4096
    add x0, x0, #64
    mov x1, x23
    mov x2, x24
    bl .Ltoom_widened_product
    add x0, x22, #4096
    add x0, x0, #1104
    mov x1, x22
    bl .Ltoom_odd_one
    add x0, x22, #3120
    mov x1, x22
    bl .Ltoom_coefficient_two
    add x0, x22, #4096
    add x0, x0, #64
    mov x1, x22
    bl .Ltoom_coefficient_three
    add x0, x22, #4096
    add x0, x0, #1104
    mov x1, x22
    bl .Ltoom_coefficient_one
    mov x0, x19
    mov x1, x22
    bl .Ltoom_copy_output
    mov x25, #0
    add x0, x19, #512
    add x2, x22, #512
    add x1, x22, #4096
    add x1, x1, #1104
    mov x4, x25
    bl .Ltoom_sum_output
    mov x25, x0
    add x0, x19, #1024
    add x2, x22, #4096
    add x2, x2, #1616
    add x1, x22, #3120
    add x5, x22, #1024
    ldr x5, [x5]
    add x4, x25, x5
    bl .Ltoom_sum_output
    mov x25, x0
    add x0, x19, #1536
    add x2, x22, #3632
    add x1, x22, #4096
    add x1, x1, #64
    add x5, x22, #4096
    add x5, x5, #2128
    ldr x5, [x5]
    add x4, x25, x5
    bl .Ltoom_sum_output
    mov x25, x0
    add x0, x19, #2048
    add x2, x22, #4096
    add x2, x2, #576
    add x1, x22, #1040
    add x5, x22, #4096
    add x5, x5, #48
    ldr x5, [x5]
    add x4, x25, x5
    bl .Ltoom_sum_output
    mov x25, x0
    add x0, x19, #2560
    add x1, x22, #1552
    add x5, x22, #4096
    add x5, x5, #1088
    ldr x5, [x5]
    add x4, x25, x5
    bl .Ltoom_tail_output
    mov x25, x0
    add sp, sp, #160
    add sp, sp, #2, lsl #12
    ldp d14, d15, [sp, #144]
    ldp d12, d13, [sp, #128]
    ldp d10, d11, [sp, #112]
    ldp d8, d9, [sp, #96]
    ldp x28, x29, [sp, #80]
    ldp x26, x27, [sp, #64]
    ldp x25, x30, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #160
    ret
.size mul12288, .-mul12288

.p2align 4
.Ltoom_eval_opposites:
    add x6, x1, #512
    add x7, x1, #1024
    mov x4, #0
    mov x5, #1
    mov x8, #0
    mov x3, #16
.Ltoom_eval_pair_loop:
        slothy_zone0_begin:
                                       // Instructions:    30
                                       // Expected cycles: 7
                                       // Expected IPC:    4.29
                                       //
                                       // ----- cycle (expected) ------>
                                       // 0                        25
                                       // |------------------------|----
        cmp x8, #1                     // *.............................
        ldp x11, x13, [x1, #0]         // *.............................
        ldp x16, x17, [x7, #0]         // *.............................
        ldp x12, x15, [x1, #16]        // *.............................
        ldp x14, x10, [x7, #16]        // .*............................
        adcs x11, x11, x16             // .*............................
        adcs x16, x13, x17             // .*............................
        ldp x13, x17, [x6, #0]         // .*............................
        adcs x12, x12, x14             // ..*...........................
        adcs x14, x15, x10             // ..*...........................
        ldp x15, x10, [x6, #16]        // ..*...........................
        cset x8, cs                    // ..*...........................
        cmp x4, #1                     // ...*..........................
        adcs x9, x11, x13              // ...*..........................
        str x9, [x0, #0]               // ...*..........................
        adcs x9, x16, x17              // ...*..........................
        str x9, [x0, #8]               // ....*.........................
        adcs x9, x12, x15              // ....*.........................
        str x9, [x0, #16]              // ....*.........................
        adcs x9, x14, x10              // ....*.........................
        str x9, [x0, #24]              // .....*........................
        cset x4, cs                    // .....*........................
        cmp x5, #1                     // .....*........................
        sbcs x11, x11, x13             // .....*........................
        sbcs x16, x16, x17             // ......*.......................
        sbcs x15, x12, x15             // ......*.......................
        stp x11, x16, [x2]             // ......*.......................
        sbcs x11, x14, x10             // ......*.......................
        cset x5, cs                    // .......*......................
        stp x15, x11, [x2, #16]        // .......*......................

                                        // ------ cycle (expected) ------>
                                        // 0                        25
                                        // |------------------------|-----
        // cmp x8, #1                   // *..............................
        // ldp x10, x11, [x1, #0]       // *..............................
        // ldp x12, x13, [x7, #0]       // *..............................
        // adcs x10, x10, x12           // .*.............................
        // adcs x11, x11, x13           // .*.............................
        // ldp x12, x13, [x1, #16]      // *..............................
        // ldp x14, x15, [x7, #16]      // .*.............................
        // adcs x12, x12, x14           // ..*............................
        // adcs x13, x13, x15           // ..*............................
        // cset x8, cs                  // ..*............................
        // cmp x4, #1                   // ...*...........................
        // ldp x14, x15, [x6, #0]       // .*.............................
        // adcs x9, x10, x14            // ...*...........................
        // str x9, [x0, #0]             // ...*...........................
        // adcs x9, x11, x15            // ...*...........................
        // str x9, [x0, #8]             // ....*..........................
        // ldp x16, x17, [x6, #16]      // ..*............................
        // adcs x9, x12, x16            // ....*..........................
        // str x9, [x0, #16]            // ....*..........................
        // adcs x9, x13, x17            // ....*..........................
        // str x9, [x0, #24]            // .....*.........................
        // cset x4, cs                  // .....*.........................
        // cmp x5, #1                   // .....*.........................
        // sbcs x10, x10, x14           // .....*.........................
        // sbcs x11, x11, x15           // ......*........................
        // sbcs x12, x12, x16           // ......*........................
        // sbcs x13, x13, x17           // ......*........................
        // cset x5, cs                  // .......*.......................
        // stp x10, x11, [x2]           // ......*........................
        // stp x12, x13, [x2, #16]      // .......*.......................

        slothy_zone0_end:
    add x0, x0, #32
    add x1, x1, #32
    add x2, x2, #32
    add x6, x6, #32
    add x7, x7, #32
    sub x3, x3, #1
    cbnz x3, .Ltoom_eval_pair_loop
    add x4, x4, x8
    add x5, x5, x8
    sub x5, x5, #1
    str x4, [x0]
    str x5, [x2]
    ret

.p2align 4
.Ltoom_eval_two:
    add x7, x1, #1024
    mov x4, #0
    mov x5, #1
    mov x6, #0
    mov x3, #16
.Ltoom_reuse_loop:
        slothy_zone1_begin:
                                       // Instructions:    25
                                       // Expected cycles: 6
                                       // Expected IPC:    4.17
                                       //
                                       // ----- cycle (expected) ------>
                                       // 0                        25
                                       // |------------------------|----
        cmp x4, #1                     // *.............................
        ldp x11, x14, [x0, #0]         // *.............................
        ldp x16, x17, [x7, #0]         // *.............................
        ldp x12, x13, [x0, #16]        // *.............................
        ldp x15, x10, [x7, #16]        // .*............................
        adcs x16, x11, x16             // .*............................
        extr x11, x16, x6, #63         // .*............................
        adcs x17, x14, x17             // .*............................
        extr x14, x17, x16, #63        // ..*...........................
        adcs x12, x12, x15             // ..*...........................
        ldp x15, x16, [x1, #0]         // ..*...........................
        extr x17, x12, x17, #63        // ..*...........................
        adcs x13, x13, x10             // ...*..........................
        extr x12, x13, x12, #63        // ...*..........................
        cset x4, cs                    // ...*..........................
        cmp x5, #1                     // ...*..........................
        mov x6, x13                    // ....*.........................
        ldp x10, x13, [x1, #16]        // ....*.........................
        sbcs x15, x11, x15             // ....*.........................
        sbcs x16, x14, x16             // ....*.........................
        stp x15, x16, [x0, #0]         // .....*........................
        sbcs x15, x17, x10             // .....*........................
        sbcs x11, x12, x13             // .....*........................
        stp x15, x11, [x0, #16]        // .....*........................
        cset x5, cs                    // ......*.......................

                                        // ------ cycle (expected) ------>
                                        // 0                        25
                                        // |------------------------|-----
        // cmp x4, #1                   // *..............................
        // ldp x10, x11, [x0, #0]       // *..............................
        // ldp x12, x13, [x7, #0]       // *..............................
        // adcs x10, x10, x12           // .*.............................
        // adcs x11, x11, x13           // .*.............................
        // ldp x12, x13, [x0, #16]      // *..............................
        // ldp x14, x15, [x7, #16]      // .*.............................
        // adcs x12, x12, x14           // ..*............................
        // adcs x13, x13, x15           // ...*...........................
        // cset x4, cs                  // ...*...........................
        // cmp x5, #1                   // ...*...........................
        // extr x14, x10, x6, #63       // .*.............................
        // extr x10, x11, x10, #63      // ..*............................
        // ldp x15, x16, [x1, #0]       // ..*............................
        // sbcs x14, x14, x15           // ....*..........................
        // sbcs x10, x10, x16           // ....*..........................
        // stp x14, x10, [x0, #0]       // .....*.........................
        // extr x10, x12, x11, #63      // ..*............................
        // extr x11, x13, x12, #63      // ...*...........................
        // ldp x12, x14, [x1, #16]      // ....*..........................
        // sbcs x10, x10, x12           // .....*.........................
        // sbcs x11, x11, x14           // .....*.........................
        // stp x10, x11, [x0, #16]      // .....*.........................
        // mov x6, x13                  // ....*..........................
        // cset x5, cs                  // ......*........................

        slothy_zone1_end:
    add x0, x0, #32
    add x1, x1, #32
    add x7, x7, #32
    sub x3, x3, #1
    cbnz x3, .Ltoom_reuse_loop
    ldr x2, [x0]
    add x4, x4, x2
    extr x4, x4, x6, #63
    cmp x5, #1
    sbc x4, x4, xzr
    str x4, [x0]
    ret
.Ltoom_signed_product:
.Ltoom_widened_product:
    ldr x4, [x1, #512]
    ldr x5, [x2, #512]
    b .Ltoom_leaf4096_open
.Ltoom_leaf4096:
    mov x4, xzr
    mov x5, xzr
.Ltoom_leaf4096_open:
    b .Ltoom_leaf4096_body

.p2align 4
.Ltoom_odd_one:
    add x1, x22, #2080
    add x2, x22, #3120
    ldr x9, [x1], #8
    ldr x4, [x2], #8
    subs x9, x9, x4
    cset x4, cs
    mov x3, #32
.Ltoom_odd_one_four:
        slothy_zone2_begin:
                                       // Instructions:    17
                                       // Expected cycles: 4
                                       // Expected IPC:    4.25
                                       //
                                       // ----- cycle (expected) ------>
                                       // 0                        25
                                       // |------------------------|----
        ldp x11, x15, [x1, #0]         // *.............................
        cmp x4, #1                     // *.............................
        ldp x12, x17, [x2, #0]         // *.............................
        ldp x13, x14, [x1, #16]        // *.............................
        ldp x16, x10, [x2, #16]        // .*............................
        sbcs x12, x11, x12             // .*............................
        extr x11, x12, x9, #1          // .*............................
        sbcs x17, x15, x17             // .*............................
        extr x12, x17, x12, #1         // ..*...........................
        sbcs x15, x13, x16             // ..*...........................
        extr x17, x15, x17, #1         // ..*...........................
        sbcs x13, x14, x10             // ..*...........................
        extr x14, x13, x15, #1         // ...*..........................
        cset x4, cs                    // ...*..........................
        mov x9, x13                    // ...*..........................
        stp x11, x12, [x0, #0]         // ...*..........................
        stp x17, x14, [x0, #16]        // ....*.........................

                                        // ------ cycle (expected) ------>
                                        // 0                        25
                                        // |------------------------|-----
        // ldp x10, x11, [x1, #0]       // *..............................
        // ldp x12, x13, [x1, #16]      // *..............................
        // cmp x4, #1                   // *..............................
        // ldp x14, x15, [x2, #0]       // *..............................
        // sbcs x10, x10, x14           // .*.............................
        // sbcs x11, x11, x15           // .*.............................
        // ldp x14, x15, [x2, #16]      // .*.............................
        // sbcs x12, x12, x14           // ..*............................
        // sbcs x13, x13, x15           // ..*............................
        // cset x4, cs                  // ...*...........................
        // extr x14, x10, x9, #1        // .*.............................
        // extr x10, x11, x10, #1       // ..*............................
        // extr x11, x12, x11, #1       // ..*............................
        // extr x12, x13, x12, #1       // ...*...........................
        // mov x9, x13                  // ...*...........................
        // stp x14, x10, [x0, #0]       // ...*...........................
        // stp x11, x12, [x0, #16]      // ....*..........................

        slothy_zone2_end:
    add x0, x0, #32
    add x1, x1, #32
    add x2, x2, #32
    sub x3, x3, #1
    cbnz x3, .Ltoom_odd_one_four
        slothy_zone3_begin:
                                     // Instructions:    7
                                     // Expected cycles: 1
                                     // Expected IPC:    7.00
                                     //
                                     // ----- cycle (expected) ------>
                                     // 0                        25
                                     // |------------------------|----
        ldr x11, [x1]                // *.............................
        ldr x17, [x2]                // *.............................
        cmp x4, #1                   // *.............................
        sbc x10, x11, x17            // *.............................
        extr x11, x10, x9, #1        // .*............................
        lsr x10, x10, #1             // .*............................
        stp x11, x10, [x0]           // .*............................

                                      // ------ cycle (expected) ------>
                                      // 0                        25
                                      // |------------------------|-----
        // ldr x10, [x1]              // *..............................
        // ldr x11, [x2]              // *..............................
        // cmp x4, #1                 // *..............................
        // sbc x10, x10, x11          // *..............................
        // extr x11, x10, x9, #1      // .*.............................
        // lsr x10, x10, #1           // .*.............................
        // stp x11, x10, [x0]         // .*.............................

        slothy_zone3_end:
    ret

.p2align 4
.Ltoom_coefficient_two:
    add x1, x22, #2080
    add x2, x22, #4096
    add x2, x2, #1104
    add x7, x22, #0
    add x8, x22, #1040
    mov x4, #1
    mov x5, #1
    mov x6, #1
    mov x3, #32
.Ltoom_coefficient_two_four:
        slothy_zone4_begin:
                                       // Instructions:    28
                                       // Expected cycles: 7
                                       // Expected IPC:    4.00
                                       //
                                       // ----- cycle (expected) ------>
                                       // 0                        25
                                       // |------------------------|----
        ldp x11, x15, [x1, #0]         // *.............................
        ldp x10, x17, [x2, #0]         // *.............................
        ldp x13, x16, [x1, #16]        // *.............................
        ldp x12, x14, [x2, #16]        // *.............................
        cmp x4, #1                     // .*............................
        sbcs x10, x11, x10             // .*............................
        sbcs x15, x15, x17             // .*............................
        ldp x17, x11, [x7, #0]         // .*............................
        sbcs x13, x13, x12             // ..*...........................
        sbcs x14, x16, x14             // ..*...........................
        ldp x16, x12, [x7, #16]        // ..*...........................
        cset x4, cs                    // ..*...........................
        cmp x5, #1                     // ...*..........................
        sbcs x10, x10, x17             // ...*..........................
        sbcs x17, x15, x11             // ...*..........................
        ldp x15, x11, [x8, #0]         // ...*..........................
        sbcs x13, x13, x16             // ....*.........................
        sbcs x12, x14, x12             // ....*.........................
        ldp x16, x14, [x8, #16]        // ....*.........................
        cset x5, cs                    // ....*.........................
        cmp x6, #1                     // .....*........................
        sbcs x15, x10, x15             // .....*........................
        sbcs x11, x17, x11             // .....*........................
        stp x15, x11, [x0, #0]         // .....*........................
        sbcs x17, x13, x16             // ......*.......................
        sbcs x13, x12, x14             // ......*.......................
        cset x6, cs                    // ......*.......................
        stp x17, x13, [x0, #16]        // ......*.......................

                                        // ------ cycle (expected) ------>
                                        // 0                        25
                                        // |------------------------|-----
        // ldp x10, x11, [x1, #0]       // *..............................
        // ldp x12, x13, [x1, #16]      // *..............................
        // cmp x4, #1                   // .*.............................
        // ldp x14, x15, [x2, #0]       // *..............................
        // sbcs x10, x10, x14           // .*.............................
        // sbcs x11, x11, x15           // .*.............................
        // ldp x14, x15, [x2, #16]      // *..............................
        // sbcs x12, x12, x14           // ..*............................
        // sbcs x13, x13, x15           // ..*............................
        // cset x4, cs                  // ..*............................
        // cmp x5, #1                   // ...*...........................
        // ldp x14, x15, [x7, #0]       // .*.............................
        // sbcs x10, x10, x14           // ...*...........................
        // sbcs x11, x11, x15           // ...*...........................
        // ldp x14, x15, [x7, #16]      // ..*............................
        // sbcs x12, x12, x14           // ....*..........................
        // sbcs x13, x13, x15           // ....*..........................
        // cset x5, cs                  // ....*..........................
        // cmp x6, #1                   // .....*.........................
        // ldp x14, x15, [x8, #0]       // ...*...........................
        // sbcs x10, x10, x14           // .....*.........................
        // sbcs x11, x11, x15           // .....*.........................
        // ldp x14, x15, [x8, #16]      // ....*..........................
        // sbcs x12, x12, x14           // ......*........................
        // sbcs x13, x13, x15           // ......*........................
        // cset x6, cs                  // ......*........................
        // stp x10, x11, [x0, #0]       // .....*.........................
        // stp x12, x13, [x0, #16]      // ......*........................

        slothy_zone4_end:
    add x0, x0, #32
    add x1, x1, #32
    add x2, x2, #32
    add x7, x7, #32
    add x8, x8, #32
    sub x3, x3, #1
    cbnz x3, .Ltoom_coefficient_two_four
        slothy_zone5_begin:
                                      // Instructions:    17
                                      // Expected cycles: 4
                                      // Expected IPC:    4.25
                                      //
                                      // ----- cycle (expected) ------>
                                      // 0                        25
                                      // |------------------------|----
        ldp x11, x15, [x1, #0]        // *.............................
        cmp x4, #1                    // *.............................
        ldp x13, x17, [x2, #0]        // *.............................
        ldp x14, x10, [x7, #0]        // *.............................
        ldp x16, x12, [x8, #0]        // .*............................
        sbcs x11, x11, x13            // .*............................
        sbcs x15, x15, x17            // .*............................
        cset x4, cs                   // .*............................
        cmp x5, #1                    // ..*...........................
        sbcs x13, x11, x14            // ..*...........................
        sbcs x14, x15, x10            // ..*...........................
        cset x5, cs                   // ..*...........................
        cmp x6, #1                    // ...*..........................
        sbcs x13, x13, x16            // ...*..........................
        sbcs x17, x14, x12            // ...*..........................
        cset x6, cs                   // ...*..........................
        stp x13, x17, [x0, #0]        // ....*.........................

                                       // ------ cycle (expected) ------>
                                       // 0                        25
                                       // |------------------------|-----
        // ldp x10, x11, [x1, #0]      // *..............................
        // cmp x4, #1                  // *..............................
        // ldp x12, x13, [x2, #0]      // *..............................
        // sbcs x10, x10, x12          // .*.............................
        // sbcs x11, x11, x13          // .*.............................
        // cset x4, cs                 // .*.............................
        // cmp x5, #1                  // ..*............................
        // ldp x12, x13, [x7, #0]      // *..............................
        // sbcs x10, x10, x12          // ..*............................
        // sbcs x11, x11, x13          // ..*............................
        // cset x5, cs                 // ..*............................
        // cmp x6, #1                  // ...*...........................
        // ldp x12, x13, [x8, #0]      // .*.............................
        // sbcs x10, x10, x12          // ...*...........................
        // sbcs x11, x11, x13          // ...*...........................
        // cset x6, cs                 // ...*...........................
        // stp x10, x11, [x0, #0]      // ....*..........................

        slothy_zone5_end:
    ret

.p2align 4
.Ltoom_coefficient_three:
    add x20, x22, #4096
    add x20, x20, #1104
    add x21, x22, #1040
    add x23, x22, #3120
    mov x7, #3
    movz x8, #43691
    movk x8, #43690, lsl #16
    movk x8, #43690, lsl #32
    movk x8, #43690, lsl #48
    mov x6, #0
    ldr x2, [x0]
    ldr x10, [x1]
    subs x2, x2, x10
    cset x24, cs
    mov x25, #1
    mov x26, #1
    mov x27, #1
    mov x28, #0
    mov x29, #0
    mov x3, #32
.Ltoom_divided_chains:
    cmp x24, #1
    ldp x10, x11, [x0, #8]
    ldp x12, x13, [x1, #8]
    sbcs x10, x10, x12
    sbcs x11, x11, x13
    extr x4, x10, x2, #1
    extr x5, x11, x10, #1
    mov x2, x11
    ldp x10, x11, [x0, #24]
    ldp x12, x13, [x1, #24]
    sbcs x10, x10, x12
    sbcs x11, x11, x13
    extr x7, x10, x2, #1
    extr x9, x11, x10, #1
    mov x2, x11
    cset x24, cs
    cmp x25, #1
    ldp x10, x11, [x23, #0]
    extr x12, x10, x28, #63
    extr x13, x11, x10, #63
    mov x28, x11
    sbcs x4, x4, x12
    sbcs x5, x5, x13
    ldp x10, x11, [x23, #16]
    extr x12, x10, x28, #63
    extr x13, x11, x10, #63
    mov x28, x11
    sbcs x7, x7, x12
    sbcs x9, x9, x13
    cset x25, cs
    cmp x26, #1
    ldp x10, x11, [x21, #0]
    extr x12, x10, x29, #61
    extr x13, x11, x10, #61
    mov x29, x11
    sbcs x4, x4, x12
    sbcs x5, x5, x13
    ldp x10, x11, [x21, #16]
    extr x12, x10, x29, #61
    extr x13, x11, x10, #61
    mov x29, x11
    sbcs x7, x7, x12
    sbcs x9, x9, x13
    cset x26, cs
    cmp x27, #1
    ldp x10, x11, [x20, #0]
    sbcs x4, x4, x10
    sbcs x5, x5, x11
    ldp x10, x11, [x20, #16]
    sbcs x7, x7, x10
    sbcs x9, x9, x11
    cset x27, cs
        slothy_zone6_begin:
                                       // Instructions:    22
                                       // Expected cycles: 5
                                       // Expected IPC:    4.40
                                       //
                                       // ----- cycle (expected) ------>
                                       // 0                        25
                                       // |------------------------|----
        mul x11, x4, x8                // *.............................
        umulh x17, x4, x8              // *.............................
        adds x11, x11, x6              // *.............................
        mul x12, x5, x8                // *.............................
        sub x17, x17, x4               // .*............................
        adc x6, x11, x17               // .*............................
        umulh x17, x5, x8              // .*............................
        adds x13, x12, x6              // .*............................
        stp x11, x13, [x0]             // ..*...........................
        mul x11, x7, x8                // ..*...........................
        sub x12, x17, x5               // ..*...........................
        adc x6, x13, x12               // ..*...........................
        umulh x13, x7, x8              // ...*..........................
        adds x16, x11, x6              // ...*..........................
        mul x15, x9, x8                // ...*..........................
        sub x13, x13, x7               // ...*..........................
        adc x6, x16, x13               // ....*.........................
        umulh x12, x9, x8              // ....*.........................
        adds x17, x15, x6              // ....*.........................
        stp x16, x17, [x0, #16]        // ....*.........................
        sub x16, x12, x9               // .....*........................
        adc x6, x17, x16               // .....*........................

                                        // ------ cycle (expected) ------>
                                        // 0                        25
                                        // |------------------------|-----
        // mul x10, x4, x8              // *..............................
        // umulh x11, x4, x8            // *..............................
        // sub x11, x11, x4             // .*.............................
        // adds x10, x10, x6            // *..............................
        // adc x6, x10, x11             // .*.............................
        // mul x11, x5, x8              // *..............................
        // umulh x12, x5, x8            // .*.............................
        // sub x12, x12, x5             // ..*............................
        // adds x11, x11, x6            // .*.............................
        // adc x6, x11, x12             // ..*............................
        // stp x10, x11, [x0]           // ..*............................
        // mul x10, x7, x8              // ..*............................
        // umulh x11, x7, x8            // ...*...........................
        // sub x11, x11, x7             // ...*...........................
        // adds x10, x10, x6            // ...*...........................
        // adc x6, x10, x11             // ....*..........................
        // mul x11, x9, x8              // ...*...........................
        // umulh x12, x9, x8            // ....*..........................
        // sub x12, x12, x9             // .....*.........................
        // adds x11, x11, x6            // ....*..........................
        // adc x6, x11, x12             // .....*.........................
        // stp x10, x11, [x0, #16]      // ....*..........................

        slothy_zone6_end:
    add x0, x0, #32
    add x1, x1, #32
    add x20, x20, #32
    add x21, x21, #32
    add x23, x23, #32
    sub x3, x3, #1
    cbnz x3, .Ltoom_divided_chains
    cmp x24, #1
    ldr x10, [x0, #8]
    ldr x12, [x1, #8]
    sbcs x10, x10, x12
    mov x11, xzr
    extr x4, x10, x2, #1
    extr x5, x11, x10, #1
    mov x2, x11
    cset x24, cs
    cmp x25, #1
    ldp x10, x11, [x23, #0]
    extr x12, x10, x28, #63
    extr x13, x11, x10, #63
    mov x28, x11
    sbcs x4, x4, x12
    sbcs x5, x5, x13
    cset x25, cs
    cmp x26, #1
    ldp x10, x11, [x21, #0]
    extr x12, x10, x29, #61
    extr x13, x11, x10, #61
    mov x29, x11
    sbcs x4, x4, x12
    sbcs x5, x5, x13
    cset x26, cs
    cmp x27, #1
    ldp x10, x11, [x20, #0]
    sbcs x4, x4, x10
    sbcs x5, x5, x11
    cset x27, cs
        slothy_zone7_begin:
                                  // Instructions:    11
                                  // Expected cycles: 2
                                  // Expected IPC:    5.50
                                  //
                                  // ----- cycle (expected) ------>
                                  // 0                        25
                                  // |------------------------|----
        mul x11, x4, x8           // *.............................
        umulh x17, x4, x8         // *.............................
        adds x11, x11, x6         // *.............................
        mul x10, x5, x8           // *.............................
        sub x17, x17, x4          // .*............................
        adc x6, x11, x17          // .*............................
        umulh x14, x5, x8         // .*............................
        adds x17, x10, x6         // .*............................
        stp x11, x17, [x0]        // ..*...........................
        sub x12, x14, x5          // ..*...........................
        adc x6, x17, x12          // ..*...........................

                                   // ------ cycle (expected) ------>
                                   // 0                        25
                                   // |------------------------|-----
        // mul x10, x4, x8         // *..............................
        // umulh x11, x4, x8       // *..............................
        // sub x11, x11, x4        // .*.............................
        // adds x10, x10, x6       // *..............................
        // adc x6, x10, x11        // .*.............................
        // mul x11, x5, x8         // *..............................
        // umulh x12, x5, x8       // .*.............................
        // sub x12, x12, x5        // ..*............................
        // adds x11, x11, x6       // .*.............................
        // adc x6, x11, x12        // ..*............................
        // stp x10, x11, [x0]      // ..*............................

        slothy_zone7_end:
    ret

.p2align 4
.Ltoom_coefficient_one:
    add x1, x22, #4096
    add x1, x1, #1104
    add x2, x22, #4096
    add x2, x2, #64
    mov x4, #1
    mov x3, #32
.Ltoom_coefficient_one_four:
        slothy_zone8_begin:
                                       // Instructions:    12
                                       // Expected cycles: 3
                                       // Expected IPC:    4.00
                                       //
                                       // ----- cycle (expected) ------>
                                       // 0                        25
                                       // |------------------------|----
        ldp x11, x13, [x1, #0]         // *.............................
        cmp x4, #1                     // *.............................
        ldp x16, x17, [x2, #0]         // *.............................
        ldp x15, x14, [x1, #16]        // *.............................
        ldp x12, x10, [x2, #16]        // .*............................
        sbcs x11, x11, x16             // .*............................
        sbcs x17, x13, x17             // .*............................
        sbcs x12, x15, x12             // .*............................
        stp x11, x17, [x0, #0]         // ..*...........................
        sbcs x17, x14, x10             // ..*...........................
        cset x4, cs                    // ..*...........................
        stp x12, x17, [x0, #16]        // ..*...........................

                                        // ------ cycle (expected) ------>
                                        // 0                        25
                                        // |------------------------|-----
        // ldp x10, x11, [x1, #0]       // *..............................
        // ldp x12, x13, [x1, #16]      // *..............................
        // cmp x4, #1                   // *..............................
        // ldp x14, x15, [x2, #0]       // *..............................
        // sbcs x10, x10, x14           // .*.............................
        // sbcs x11, x11, x15           // .*.............................
        // ldp x14, x15, [x2, #16]      // .*.............................
        // sbcs x12, x12, x14           // .*.............................
        // sbcs x13, x13, x15           // ..*............................
        // cset x4, cs                  // ..*............................
        // stp x10, x11, [x0, #0]       // ..*............................
        // stp x12, x13, [x0, #16]      // ..*............................

        slothy_zone8_end:
    add x0, x0, #32
    add x1, x1, #32
    add x2, x2, #32
    sub x3, x3, #1
    cbnz x3, .Ltoom_coefficient_one_four
        slothy_zone9_begin:
                                      // Instructions:    7
                                      // Expected cycles: 1
                                      // Expected IPC:    7.00
                                      //
                                      // ----- cycle (expected) ------>
                                      // 0                        25
                                      // |------------------------|----
        ldp x11, x14, [x1, #0]        // *.............................
        cmp x4, #1                    // *.............................
        ldp x12, x17, [x2, #0]        // *.............................
        sbcs x11, x11, x12            // *.............................
        sbcs x10, x14, x17            // .*............................
        cset x4, cs                   // .*............................
        stp x11, x10, [x0, #0]        // .*............................

                                       // ------ cycle (expected) ------>
                                       // 0                        25
                                       // |------------------------|-----
        // ldp x10, x11, [x1, #0]      // *..............................
        // cmp x4, #1                  // *..............................
        // ldp x12, x13, [x2, #0]      // *..............................
        // sbcs x10, x10, x12          // *..............................
        // sbcs x11, x11, x13          // .*.............................
        // cset x4, cs                 // .*.............................
        // stp x10, x11, [x0, #0]      // .*.............................

        slothy_zone9_end:
    ret

.p2align 4
.Ltoom_copy_output:
    mov x3, #32
.Ltoom_copy_output_loop:
        slothy_zone10_begin:
                                  // Instructions:    2
                                  // Expected cycles: 0
                                  // Expected IPC:    0.00
                                  //
                                  // ----- cycle (expected) ------>
                                  // 0                        25
                                  // |------------------------|----
        ldp x11, x17, [x1]        // *.............................
        stp x11, x17, [x0]        // *.............................

                                   // ------ cycle (expected) ------>
                                   // 0                        25
                                   // |------------------------|-----
        // ldp x10, x11, [x1]      // *..............................
        // stp x10, x11, [x0]      // *..............................

        slothy_zone10_end:
    add x0, x0, #16
    add x1, x1, #16
    sub x3, x3, #1
    cbnz x3, .Ltoom_copy_output_loop
    ret

.p2align 4
.Ltoom_sum_output:
    mov x3, #16
    mov x5, #0
.Ltoom_sum_output_loop:
        slothy_zone11_begin:
                                       // Instructions:    17
                                       // Expected cycles: 4
                                       // Expected IPC:    4.25
                                       //
                                       // ----- cycle (expected) ------>
                                       // 0                        25
                                       // |------------------------|----
        cmp x5, #1                     // *.............................
        ldp x11, x15, [x1, #0]         // *.............................
        ldp x14, x17, [x2, #0]         // *.............................
        ldp x12, x16, [x1, #16]        // *.............................
        ldp x13, x10, [x2, #16]        // .*............................
        adcs x11, x11, x14             // .*............................
        adcs x17, x15, x17             // .*............................
        adcs x14, x12, x13             // .*............................
        adcs x12, x16, x10             // ..*...........................
        cset x5, cs                    // ..*...........................
        adds x10, x11, x4              // ..*...........................
        adcs x16, x17, xzr             // ..*...........................
        adcs x11, x14, xzr             // ...*..........................
        stp x10, x16, [x0, #0]         // ...*..........................
        adcs x13, x12, xzr             // ...*..........................
        cset x4, cs                    // ...*..........................
        stp x11, x13, [x0, #16]        // ....*.........................

                                        // ------ cycle (expected) ------>
                                        // 0                        25
                                        // |------------------------|-----
        // cmp x5, #1                   // *..............................
        // ldp x10, x11, [x1, #0]       // *..............................
        // ldp x12, x13, [x2, #0]       // *..............................
        // adcs x10, x10, x12           // .*.............................
        // adcs x11, x11, x13           // .*.............................
        // ldp x12, x13, [x1, #16]      // *..............................
        // ldp x14, x15, [x2, #16]      // .*.............................
        // adcs x12, x12, x14           // .*.............................
        // adcs x13, x13, x15           // ..*............................
        // cset x5, cs                  // ..*............................
        // adds x10, x10, x4            // ..*............................
        // adcs x11, x11, xzr           // ..*............................
        // adcs x12, x12, xzr           // ...*...........................
        // adcs x13, x13, xzr           // ...*...........................
        // cset x4, cs                  // ...*...........................
        // stp x10, x11, [x0, #0]       // ...*...........................
        // stp x12, x13, [x0, #16]      // ....*..........................

        slothy_zone11_end:
    add x0, x0, #32
    add x1, x1, #32
    add x2, x2, #32
    sub x3, x3, #1
    cbnz x3, .Ltoom_sum_output_loop
    add x0, x4, x5
    ret

.p2align 4
.Ltoom_tail_output:
    mov x3, #16
.Ltoom_tail_output_loop:
        slothy_zone12_begin:
                                       // Instructions:    9
                                       // Expected cycles: 2
                                       // Expected IPC:    4.50
                                       //
                                       // ----- cycle (expected) ------>
                                       // 0                        25
                                       // |------------------------|----
        ldp x11, x17, [x1, #0]         // *.............................
        ldp x12, x10, [x1, #16]        // *.............................
        adds x11, x11, x4              // *.............................
        adcs x14, x17, xzr             // *.............................
        adcs x12, x12, xzr             // .*............................
        stp x11, x14, [x0, #0]         // .*............................
        adcs x13, x10, xzr             // .*............................
        cset x4, cs                    // .*............................
        stp x12, x13, [x0, #16]        // ..*...........................

                                        // ------ cycle (expected) ------>
                                        // 0                        25
                                        // |------------------------|-----
        // ldp x10, x11, [x1, #0]       // *..............................
        // ldp x12, x13, [x1, #16]      // *..............................
        // adds x10, x10, x4            // *..............................
        // adcs x11, x11, xzr           // *..............................
        // adcs x12, x12, xzr           // .*.............................
        // adcs x13, x13, xzr           // .*.............................
        // cset x4, cs                  // .*.............................
        // stp x10, x11, [x0, #0]       // .*.............................
        // stp x12, x13, [x0, #16]      // ..*............................

        slothy_zone12_end:
    add x0, x0, #32
    add x1, x1, #32
    sub x3, x3, #1
    cbnz x3, .Ltoom_tail_output_loop
    mov x0, x4
    ret

.p2align 6
.type .Ltoom_leaf4096_body, %function
.Ltoom_leaf4096_body:
    stp x19, x20, [sp, #-48]!
    stp x21, x22, [sp, #16]
    stp x23, x30, [sp, #32]
    stp x24, x25, [sp, #-16]!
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
    bl .Ltoom_leaf4096_body_wk_pack_pair
    stp x19, x20, [sp, #-32]!
    stp x21, x22, [sp, #16]
    add x0, x23, #2912
    add x2, x22, #576
    mov x1, x22
    mov x3, x25
    bl .Ltoom_leaf4096_body_wk_fused_short9
    add x3, x3, #144
    add x1, x3, #1152
    add x2, x3, #1728
    add x0, x0, #848
    bl .Ltoom_leaf4096_body_wk_fused_short9
    add x3, x3, #432
    add x1, sp, #1184
    add x2, sp, #1904
    add x0, x0, #848
    bl .Ltoom_leaf4096_body_wk_fused_short9
    sub x3, x3, #288
    add x1, x3, #1152
    add x2, x3, #1728
    add x0, x0, #848
    bl .Ltoom_leaf4096_body_wk_fused_short9
    add x3, x3, #144
    add x1, x3, #1152
    add x2, x3, #1728
    add x0, x0, #848
    bl .Ltoom_leaf4096_body_wk_fused_short9
    add x3, x3, #288
    add x1, sp, #1328
    add x2, sp, #2048
    add x0, x0, #848
    bl .Ltoom_leaf4096_body_wk_fused_short9
    add x3, x3, #144
    add x1, sp, #1472
    add x2, sp, #2192
    add x0, x0, #848
    bl .Ltoom_leaf4096_body_wk_fused_short9
    add x3, x3, #144
    add x1, sp, #1616
    add x2, sp, #2336
    add x0, x0, #848
    bl .Ltoom_leaf4096_body_wk_fused_short9
    add x25, sp, #3, lsl #12
    add x25, x25, #1424
    add x0, x0, #1376
    add x1, sp, #2624
    sub x2, x25, #1152
    bl .Ltoom_leaf4096_body_wk_project_joint
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #32
    mov x23, sp
    add x20, x19, #512
    mov x11, xzr
    mov x12, xzr
    mov x10, xzr
    add x24, x23, #2848
    add x26, x24, #432
    ldp x17, x5, [x26, #-128]
    ldp x15, x13, [x24, #-256]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    and x9, x10, #0x1ffffffffffffff
    ldp x15, x11, [x24, #-240]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #57
    ubfx x9, x10, #7, #50
    ldp x17, x5, [x26, #-112]
    ldp x15, x13, [x24, #-224]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #50
    stp x8, x9, [x20, #-512]
    ubfx x9, x10, #14, #43
    ldp x15, x11, [x24, #-208]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #43
    ubfx x9, x10, #21, #36
    ldp x17, x5, [x26, #-96]
    ldp x15, x13, [x24, #-192]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #36
    stp x8, x9, [x20, #-496]
    ubfx x9, x10, #28, #29
    ldp x15, x11, [x24, #-176]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #29
    ubfx x9, x10, #35, #22
    ldp x17, x5, [x26, #-80]
    ldp x15, x13, [x24, #-160]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #22
    stp x8, x9, [x20, #-480]
    ubfx x9, x10, #42, #15
    ldp x15, x11, [x24, #-144]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #15
    ubfx x9, x10, #49, #8
    ldp x17, x5, [x26, #-64]
    ldp x15, x13, [x24, #-128]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #8
    stp x8, x9, [x20, #-464]
    ubfx x9, x10, #56, #1
    ldp x15, x11, [x24, #-112]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    bfi x9, x10, #1, #57
    ldp x17, x5, [x26, #-48]
    ldp x15, x13, [x24, #-96]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #58
    ubfx x9, x10, #6, #51
    ldp x15, x11, [x24, #-80]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #51
    stp x8, x9, [x20, #-448]
    ubfx x9, x10, #13, #44
    ldp x17, x5, [x26, #-32]
    ldp x15, x13, [x24, #-64]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #44
    ubfx x9, x10, #20, #37
    ldp x15, x11, [x24, #-48]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #37
    stp x8, x9, [x20, #-432]
    ubfx x9, x10, #27, #30
    ldp x17, x5, [x26, #-16]
    ldp x15, x13, [x24, #-32]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #30
    ubfx x9, x10, #34, #23
    ldp x15, x11, [x24, #-16]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #23
    stp x8, x9, [x20, #-416]
    ubfx x9, x10, #41, #16
    ldp x17, x5, [x26, #0]
    ldp x15, x13, [x24, #0]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #16
    ubfx x9, x10, #48, #9
    ldp x15, x11, [x24, #16]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #9
    stp x8, x9, [x20, #-400]
    ubfx x9, x10, #55, #2
    add x24, x23, #2, lsl #12
    add x24, x24, #2576
    add x26, x24, #2032
    ldp x17, x5, [x26, #-128]
    ldp x15, x13, [x24, #-256]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    bfi x9, x10, #2, #57
    ldp x15, x11, [x24, #-240]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #59
    ubfx x9, x10, #5, #52
    ldp x17, x5, [x26, #-112]
    ldp x15, x13, [x24, #-224]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #52
    stp x8, x9, [x20, #-384]
    ubfx x9, x10, #12, #45
    ldp x15, x11, [x24, #-208]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #45
    ubfx x9, x10, #19, #38
    ldp x17, x5, [x26, #-96]
    ldp x15, x13, [x24, #-192]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #38
    stp x8, x9, [x20, #-368]
    ubfx x9, x10, #26, #31
    ldp x15, x11, [x24, #-176]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #31
    ubfx x9, x10, #33, #24
    ldp x17, x5, [x26, #-80]
    ldp x15, x13, [x24, #-160]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #24
    stp x8, x9, [x20, #-352]
    ubfx x9, x10, #40, #17
    ldp x15, x11, [x24, #-144]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #17
    ubfx x9, x10, #47, #10
    ldp x17, x5, [x26, #-64]
    ldp x15, x13, [x24, #-128]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #10
    stp x8, x9, [x20, #-336]
    ubfx x9, x10, #54, #3
    ldp x15, x11, [x24, #-112]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    bfi x9, x10, #3, #57
    ldp x17, x5, [x26, #-48]
    ldp x15, x13, [x24, #-96]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #60
    ubfx x9, x10, #4, #53
    ldp x15, x11, [x24, #-80]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #53
    stp x8, x9, [x20, #-320]
    ubfx x9, x10, #11, #46
    ldp x17, x5, [x26, #-32]
    ldp x15, x13, [x24, #-64]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #46
    ubfx x9, x10, #18, #39
    ldp x15, x11, [x24, #-48]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #39
    stp x8, x9, [x20, #-304]
    ubfx x9, x10, #25, #32
    ldp x17, x5, [x26, #-16]
    ldp x15, x13, [x24, #-32]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #32
    ubfx x9, x10, #32, #25
    ldp x15, x11, [x24, #-16]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #25
    stp x8, x9, [x20, #-288]
    ubfx x9, x10, #39, #18
    ldp x17, x5, [x26, #0]
    ldp x15, x13, [x24, #0]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #18
    ubfx x9, x10, #46, #11
    ldp x15, x11, [x24, #16]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #11
    stp x8, x9, [x20, #-272]
    ubfx x9, x10, #53, #4
    ldp x17, x5, [x26, #16]
    ldp x15, x13, [x24, #32]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    bfi x9, x10, #4, #57
    ldp x15, x11, [x24, #48]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #61
    ubfx x9, x10, #3, #54
    ldp x17, x5, [x26, #32]
    ldp x15, x13, [x24, #64]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #54
    stp x8, x9, [x20, #-256]
    ubfx x9, x10, #10, #47
    ldp x15, x11, [x24, #80]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #47
    ubfx x9, x10, #17, #40
    ldp x17, x5, [x26, #48]
    ldp x15, x13, [x24, #96]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #40
    stp x8, x9, [x20, #-240]
    ubfx x9, x10, #24, #33
    ldp x15, x11, [x24, #112]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #33
    ubfx x9, x10, #31, #26
    ldp x17, x5, [x26, #64]
    ldp x15, x13, [x24, #128]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #26
    stp x8, x9, [x20, #-224]
    ubfx x9, x10, #38, #19
    ldp x15, x11, [x24, #144]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #19
    ubfx x9, x10, #45, #12
    ldp x17, x5, [x26, #80]
    ldp x15, x13, [x24, #160]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #12
    stp x8, x9, [x20, #-208]
    ubfx x9, x10, #52, #5
    ldp x15, x11, [x24, #176]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    bfi x9, x10, #5, #57
    ldp x17, x5, [x26, #96]
    ldp x15, x13, [x24, #192]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #62
    ubfx x9, x10, #2, #55
    ldp x15, x11, [x24, #208]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #55
    stp x8, x9, [x20, #-192]
    ubfx x9, x10, #9, #48
    ldp x17, x5, [x26, #112]
    ldp x15, x13, [x24, #224]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #48
    ubfx x9, x10, #16, #41
    ldp x15, x11, [x24, #240]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #41
    stp x8, x9, [x20, #-176]
    ubfx x9, x10, #23, #34
    ldp x17, x5, [x26, #128]
    ldp x15, x13, [x24, #256]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #34
    ubfx x9, x10, #30, #27
    ldp x15, x11, [x24, #272]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #27
    stp x8, x9, [x20, #-160]
    ubfx x9, x10, #37, #20
    ldp x17, x5, [x26, #144]
    ldp x15, x13, [x24, #288]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #20
    ubfx x9, x10, #44, #13
    ldp x15, x11, [x24, #304]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #13
    stp x8, x9, [x20, #-144]
    ubfx x9, x10, #51, #6
    add x24, x23, #2, lsl #12
    add x24, x24, #3152
    add x26, x24, #1744
    ldp x17, x5, [x26, #-128]
    ldp x15, x13, [x24, #-256]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    bfi x9, x10, #6, #57
    ldp x15, x11, [x24, #-240]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #63
    ubfx x9, x10, #1, #56
    ldp x17, x5, [x26, #-112]
    ldp x15, x13, [x24, #-224]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #56
    stp x8, x9, [x20, #-128]
    ubfx x9, x10, #8, #49
    ldp x15, x11, [x24, #-208]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #49
    ubfx x9, x10, #15, #42
    ldp x17, x5, [x26, #-96]
    ldp x15, x13, [x24, #-192]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #42
    stp x8, x9, [x20, #-112]
    ubfx x9, x10, #22, #35
    ldp x15, x11, [x24, #-176]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #35
    ubfx x9, x10, #29, #28
    ldp x17, x5, [x26, #-80]
    ldp x15, x13, [x24, #-160]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #28
    stp x8, x9, [x20, #-96]
    ubfx x9, x10, #36, #21
    ldp x15, x11, [x24, #-144]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #21
    ubfx x9, x10, #43, #14
    ldp x17, x5, [x26, #-64]
    ldp x15, x13, [x24, #-128]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #14
    stp x8, x9, [x20, #-80]
    ubfx x9, x10, #50, #7
    ldp x15, x11, [x24, #-112]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #7
    ldp x17, x5, [x26, #-48]
    ldp x15, x13, [x24, #-96]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    and x9, x10, #0x1ffffffffffffff
    ldp x15, x11, [x24, #-80]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #57
    stp x8, x9, [x20, #-64]
    ubfx x9, x10, #7, #50
    ldp x17, x5, [x26, #-32]
    ldp x15, x13, [x24, #-64]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #50
    ubfx x9, x10, #14, #43
    ldp x15, x11, [x24, #-48]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #43
    stp x8, x9, [x20, #-48]
    ubfx x9, x10, #21, #36
    ldp x17, x5, [x26, #-16]
    ldp x15, x13, [x24, #-32]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #36
    ubfx x9, x10, #28, #29
    ldp x15, x11, [x24, #-16]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #29
    stp x8, x9, [x20, #-32]
    ubfx x9, x10, #35, #22
    ldp x17, x5, [x26, #0]
    ldp x15, x13, [x24, #0]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #22
    ubfx x9, x10, #42, #15
    ldp x15, x11, [x24, #16]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #15
    stp x8, x9, [x20, #-16]
    ubfx x9, x10, #49, #8
    add x24, x23, #2, lsl #12
    add x24, x24, #3440
    add x26, x24, #1600
    ldp x17, x5, [x26, #-128]
    ldp x15, x13, [x24, #-256]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #8
    ubfx x9, x10, #56, #1
    ldp x15, x11, [x24, #-240]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    bfi x9, x10, #1, #57
    ldp x17, x5, [x26, #-112]
    ldp x15, x13, [x24, #-224]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #58
    stp x8, x9, [x20, #0]
    ubfx x9, x10, #6, #51
    ldp x15, x11, [x24, #-208]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #51
    ubfx x9, x10, #13, #44
    ldp x17, x5, [x26, #-96]
    ldp x15, x13, [x24, #-192]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #44
    stp x8, x9, [x20, #16]
    ubfx x9, x10, #20, #37
    ldp x15, x11, [x24, #-176]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #37
    ubfx x9, x10, #27, #30
    ldp x17, x5, [x26, #-80]
    ldp x15, x13, [x24, #-160]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #30
    stp x8, x9, [x20, #32]
    ubfx x9, x10, #34, #23
    ldp x15, x11, [x24, #-144]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #23
    ubfx x9, x10, #41, #16
    ldp x17, x5, [x26, #-64]
    ldp x15, x13, [x24, #-128]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #16
    stp x8, x9, [x20, #48]
    ubfx x9, x10, #48, #9
    ldp x15, x11, [x24, #-112]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #9
    ubfx x9, x10, #55, #2
    ldp x17, x5, [x26, #-48]
    ldp x15, x13, [x24, #-96]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    bfi x9, x10, #2, #57
    ldp x15, x11, [x24, #-80]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #59
    stp x8, x9, [x20, #64]
    ubfx x9, x10, #5, #52
    ldp x17, x5, [x26, #-32]
    ldp x15, x13, [x24, #-64]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #52
    ubfx x9, x10, #12, #45
    ldp x15, x11, [x24, #-48]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #45
    stp x8, x9, [x20, #80]
    ubfx x9, x10, #19, #38
    ldp x17, x5, [x26, #-16]
    ldp x15, x13, [x24, #-32]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #38
    ubfx x9, x10, #26, #31
    ldp x15, x11, [x24, #-16]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #31
    stp x8, x9, [x20, #96]
    ubfx x9, x10, #33, #24
    ldp x17, x5, [x26, #0]
    ldp x15, x13, [x24, #0]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #24
    ubfx x9, x10, #40, #17
    ldp x15, x11, [x24, #16]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #17
    stp x8, x9, [x20, #112]
    ubfx x9, x10, #47, #10
    ldp x17, x5, [x26, #16]
    ldp x15, x13, [x24, #32]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #10
    ubfx x9, x10, #54, #3
    ldp x15, x11, [x24, #48]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    bfi x9, x10, #3, #57
    ldp x17, x5, [x26, #32]
    ldp x15, x13, [x24, #64]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #60
    stp x8, x9, [x20, #128]
    ubfx x9, x10, #4, #53
    ldp x15, x11, [x24, #80]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #53
    ubfx x9, x10, #11, #46
    ldp x17, x5, [x26, #48]
    ldp x15, x13, [x24, #96]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #46
    stp x8, x9, [x20, #144]
    ubfx x9, x10, #18, #39
    ldp x15, x11, [x24, #112]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #39
    ubfx x9, x10, #25, #32
    ldp x17, x5, [x26, #64]
    ldp x15, x13, [x24, #128]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #32
    stp x8, x9, [x20, #160]
    ubfx x9, x10, #32, #25
    ldp x15, x11, [x24, #144]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #25
    ubfx x9, x10, #39, #18
    ldp x17, x5, [x26, #80]
    ldp x15, x13, [x24, #160]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #18
    stp x8, x9, [x20, #176]
    ubfx x9, x10, #46, #11
    ldp x15, x11, [x24, #176]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #11
    ubfx x9, x10, #53, #4
    ldp x17, x5, [x26, #96]
    ldp x15, x13, [x24, #192]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    bfi x9, x10, #4, #57
    ldp x15, x11, [x24, #208]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #61
    stp x8, x9, [x20, #192]
    ubfx x9, x10, #3, #54
    ldp x17, x5, [x26, #112]
    ldp x15, x13, [x24, #224]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #54
    ubfx x9, x10, #10, #47
    ldp x15, x11, [x24, #240]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #47
    stp x8, x9, [x20, #208]
    ubfx x9, x10, #17, #40
    ldp x17, x5, [x26, #128]
    ldp x15, x13, [x24, #256]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #40
    ubfx x9, x10, #24, #33
    ldp x15, x11, [x24, #272]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #33
    stp x8, x9, [x20, #224]
    ubfx x9, x10, #31, #26
    ldp x17, x5, [x26, #144]
    ldp x15, x13, [x24, #288]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #26
    ubfx x9, x10, #38, #19
    ldp x15, x11, [x24, #304]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #19
    stp x8, x9, [x20, #240]
    ubfx x9, x10, #45, #12
    add x24, x23, #2, lsl #12
    add x24, x24, #4016
    add x26, x24, #1312
    ldp x17, x5, [x26, #-128]
    ldp x15, x13, [x24, #-256]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #12
    ubfx x9, x10, #52, #5
    ldp x15, x11, [x24, #-240]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    bfi x9, x10, #5, #57
    ldp x17, x5, [x26, #-112]
    ldp x15, x13, [x24, #-224]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #62
    stp x8, x9, [x20, #256]
    ubfx x9, x10, #2, #55
    ldp x15, x11, [x24, #-208]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #55
    ubfx x9, x10, #9, #48
    ldp x17, x5, [x26, #-96]
    ldp x15, x13, [x24, #-192]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #48
    stp x8, x9, [x20, #272]
    ubfx x9, x10, #16, #41
    ldp x15, x11, [x24, #-176]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #41
    ubfx x9, x10, #23, #34
    ldp x17, x5, [x26, #-80]
    ldp x15, x13, [x24, #-160]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #34
    stp x8, x9, [x20, #288]
    ubfx x9, x10, #30, #27
    ldp x15, x11, [x24, #-144]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #27
    ubfx x9, x10, #37, #20
    ldp x17, x5, [x26, #-64]
    ldp x15, x13, [x24, #-128]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #20
    stp x8, x9, [x20, #304]
    ubfx x9, x10, #44, #13
    ldp x15, x11, [x24, #-112]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #13
    ubfx x9, x10, #51, #6
    ldp x17, x5, [x26, #-48]
    ldp x15, x13, [x24, #-96]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    bfi x9, x10, #6, #57
    ldp x15, x11, [x24, #-80]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #63
    stp x8, x9, [x20, #320]
    ubfx x9, x10, #1, #56
    ldp x17, x5, [x26, #-32]
    ldp x15, x13, [x24, #-64]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #56
    ubfx x9, x10, #8, #49
    ldp x15, x11, [x24, #-48]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #49
    stp x8, x9, [x20, #336]
    ubfx x9, x10, #15, #42
    ldp x17, x5, [x26, #-16]
    ldp x15, x13, [x24, #-32]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #42
    ubfx x9, x10, #22, #35
    ldp x15, x11, [x24, #-16]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #35
    stp x8, x9, [x20, #352]
    ubfx x9, x10, #29, #28
    ldp x17, x5, [x26, #0]
    ldp x15, x13, [x24, #0]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #28
    ubfx x9, x10, #36, #21
    ldp x15, x11, [x24, #16]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #21
    stp x8, x9, [x20, #368]
    ubfx x9, x10, #43, #14
    add x24, x23, #1, lsl #12
    add x24, x24, #2432
    add x26, x24, #288
    ldp x17, x5, [x26, #-128]
    ldp x15, x13, [x24, #-256]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #14
    ubfx x9, x10, #50, #7
    ldp x15, x11, [x24, #-240]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #7
    stp x8, x9, [x20, #384]
    ldp x17, x5, [x26, #-112]
    ldp x15, x13, [x24, #-224]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    and x9, x10, #0x1ffffffffffffff
    ldp x15, x11, [x24, #-208]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #57
    ubfx x9, x10, #7, #50
    ldp x17, x5, [x26, #-96]
    ldp x15, x13, [x24, #-192]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #50
    stp x8, x9, [x20, #400]
    ubfx x9, x10, #14, #43
    ldp x15, x11, [x24, #-176]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #43
    ubfx x9, x10, #21, #36
    ldp x17, x5, [x26, #-80]
    ldp x15, x13, [x24, #-160]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #36
    stp x8, x9, [x20, #416]
    ubfx x9, x10, #28, #29
    ldp x15, x11, [x24, #-144]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #29
    ubfx x9, x10, #35, #22
    ldp x17, x5, [x26, #-64]
    ldp x15, x13, [x24, #-128]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #22
    stp x8, x9, [x20, #432]
    ubfx x9, x10, #42, #15
    ldp x15, x11, [x24, #-112]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #15
    ubfx x9, x10, #49, #8
    ldp x17, x5, [x26, #-48]
    ldp x15, x13, [x24, #-96]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #8
    stp x8, x9, [x20, #448]
    ubfx x9, x10, #56, #1
    ldp x15, x11, [x24, #-80]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    bfi x9, x10, #1, #57
    ldp x17, x5, [x26, #-32]
    ldp x15, x13, [x24, #-64]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #58
    ubfx x9, x10, #6, #51
    ldp x15, x11, [x24, #-48]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #51
    stp x8, x9, [x20, #464]
    ubfx x9, x10, #13, #44
    ldp x17, x5, [x26, #-16]
    ldp x15, x13, [x24, #-32]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #44
    ubfx x9, x10, #20, #37
    ldp x15, x11, [x24, #-16]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #37
    stp x8, x9, [x20, #480]
    ubfx x9, x10, #27, #30
    ldp x17, x5, [x26, #0]
    ldp x15, x13, [x24, #0]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #30
    ubfx x9, x10, #34, #23
    lsl x15, x13, #1
    add x15, x15, x14, asr #28
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #23
    stp x8, x9, [x20, #496]
    asr x4, x10, #41
    asr x5, x4, #63
    str x4, [x19, #1024]
    str x5, [x19, #1032]
    add sp, sp, #4, lsl #12
    add sp, sp, #496
    ldp x24, x25, [sp], #16
    ldp x23, x30, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #48
    ret
.size .Ltoom_leaf4096_body, .-.Ltoom_leaf4096_body
.p2align 5
.Ltoom_leaf4096_body_wk_pack_pair:
    add x10, x1, #256
    add x11, x2, #256
    adr x12, .Ltoom_leaf4096_body_wk_round_shifts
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
    ldr x17, [x10, #248]
    extr x17, x4, x17, #8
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
    ldr x7, [x11, #248]
    extr x7, x5, x7, #8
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
.Ltoom_leaf4096_body_wk_project_joint:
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
.p2align 6
.type .Ltoom_leaf4096_body_wk_fused_short9, %function
.Ltoom_leaf4096_body_wk_fused_short9:
    ldp q0, q1, [x1, #0]
    ldr q2, [x1, #128]
    ldp q3, q4, [x2, #0]
    ldp w12, w13, [x3, #40]
    ldp q5, q6, [x1, #32]
    ldp w4, w29, [x3, #16]
    ldp q7, q8, [x2, #32]
    ldp w10, w11, [x3, #24]
    ldp q9, q10, [x2, #64]
    ldr q11, [x2, #128]
    ldp q12, q13, [x1, #64]
    ldp w6, w7, [x3, #32]
    ldp q14, q15, [x1, #96]
    ldp q16, q17, [x2, #96]
    ldp w1, w2, [x3, #0]
    ext v18.16B, v0.16B, v0.16B, #8
    smull2 v19.2D, v18.4S, v3.4S
    ldp w8, w9, [x3, #8]
    smull v20.2D, v1.2S, v4.2S
    ext v21.16B, v1.16B, v1.16B, #8
    smull v22.2D, v0.2S, v3.2S
    ext v23.16B, v1.16B, v5.16B, #8
    smull2 v24.2D, v1.4S, v7.4S
    smlal v19.2D, v18.2S, v3.2S
    smull x24, w4, w10
    smull v18.2D, v18.2S, v4.2S
    smlal v20.2D, v21.2S, v7.2S
    smull x26, w29, w13
    smlal2 v20.2D, v23.4S, v4.4S
    smaddl x24, w29, w12, x24
    smull v25.2D, v0.2S, v4.2S
    smull x27, w6, w13
    sub v26.4S, v0.4S, v23.4S
    smlal2 v18.2D, v21.4S, v3.4S
    smull x28, w7, w13
    smlal2 v18.2D, v1.4S, v4.4S
    ext v27.16B, v4.16B, v7.16B, #8
    smaddl x26, w6, w12, x26
    ext v28.16B, v4.16B, v4.16B, #8
    smlal v24.2D, v5.2S, v7.2S
    smull x14, w1, w8
    sub v21.4S, v21.4S, v5.4S
    sub v28.4S, v28.4S, v7.4S
    smull x15, w1, w9
    smlal2 v25.2D, v0.4S, v3.4S
    sub v29.4S, v3.4S, v27.4S
    smull x16, w1, w10
    add v30.2D, v19.2D, v20.2D
    smull x21, w2, w10
    smaddl x16, w2, w9, x16
    sub w1, w1, w29
    add v31.2D, v22.2D, v18.2D
    smaddl x21, w4, w9, x21
    smlsl2 v18.2D, v26.4S, v28.4S
    smlsl2 v18.2D, v21.4S, v29.4S
    smlsl2 v20.2D, v21.4S, v28.4S
    smlal2 v24.2D, v5.4S, v4.4S
    smaddl x26, w7, w11, x26
    sub w9, w9, w12
    smaddl x15, w2, w8, x15
    ext v21.16B, v21.16B, v26.16B, #8
    smull2 v28.2D, v21.4S, v28.4S
    smaddl x27, w7, w12, x27
    smlsl v31.2D, v26.2S, v29.2S
    sub w10, w10, w13
    ldp w12, w13, [x3, #88]
    smlal v25.2D, v1.2S, v3.2S
    smaddl x21, w29, w11, x21
    sub w2, w2, w6
    ext v29.16B, v29.16B, v29.16B, #8
    smaddl x16, w4, w8, x16
    smull2 v23.2D, v23.4S, v7.4S
    stp q22, q19, [x0, #-320]
    smaddl x24, w6, w11, x24
    ldp w6, w5, [x3, #80]
    smlsl v30.2D, v26.2S, v29.2S
    sub w8, w8, w11
    sub w4, w4, w7
    smlsl2 v30.2D, v26.4S, v29.4S
    add x20, x16, x26
    smsubl x20, w1, w10, x20
    smull2 v19.2D, v12.4S, v10.4S
    smsubl x20, w4, w8, x20
    smull v22.2D, v6.2S, v9.2S
    ext v29.16B, v29.16B, v29.16B, #8
    sub v28.2D, v24.2D, v28.2D
    add x17, x14, x21
    smsubl x20, w2, w9, x20
    add x19, x15, x24
    smsubl x19, w1, w9, x19
    stp x14, x15, [x0, #240]
    add v28.2D, v25.2D, v28.2D
    smlsl v28.2D, v21.2S, v29.2S
    smlsl2 v28.2D, v26.4S, v29.4S
    smsubl x19, w2, w8, x19
    smlal2 v23.2D, v5.4S, v27.4S
    ext v27.16B, v9.16B, v10.16B, #8
    smsubl x21, w2, w10, x21
    smsubl x17, w1, w8, x17
    ldp w1, w2, [x3, #48]
    smull2 v29.2D, v5.4S, v7.4S
    ext v26.16B, v12.16B, v13.16B, #8
    smsubl x24, w4, w10, x24
    ldp w10, w11, [x3, #72]
    stp q25, q31, [x0, #-288]
    smlal v19.2D, v13.2S, v10.2S
    smsubl x21, w4, w9, x21
    ldp w4, w29, [x3, #64]
    ldp w8, w9, [x3, #56]
    smlal2 v22.2D, v6.4S, v8.4S
    smull x22, w6, w13
    smull x23, w5, w13
    ext v31.16B, v6.16B, v6.16B, #8
    sub v25.4S, v8.4S, v27.4S
    smull x15, w2, w10
    smlal v22.2D, v12.2S, v8.2S
    smull x7, w29, w13
    smlal2 v29.2D, v31.4S, v8.4S
    smaddl x25, w5, w12, x22
    sub v21.4S, v6.4S, v26.4S
    smull x14, w4, w10
    smlal v29.2D, v31.2S, v8.2S
    stp x19, x20, [x0, #272]
    stp x16, x17, [x0, #256]
    smull v31.2D, v31.2S, v9.2S
    stp q30, q28, [x0, #-256]
    smaddl x28, w1, w9, x28
    smaddl x28, w2, w8, x28
    ext v28.16B, v6.16B, v12.16B, #8
    smlal v23.2D, v6.2S, v8.2S
    smull x22, w1, w10
    add v24.2D, v24.2D, v22.2D
    sub w10, w10, w13
    smaddl x15, w4, w9, x15
    smull v30.2D, v12.2S, v9.2S
    add x24, x24, x28
    smlal2 v19.2D, v13.4S, v9.4S
    smaddl x19, w2, w9, x22
    smlal2 v31.2D, v28.4S, v8.4S
    sub w2, w2, w6
    add v20.2D, v20.2D, v29.2D
    smaddl x20, w4, w8, x19
    sub w9, w9, w12
    add v18.2D, v18.2D, v23.2D
    smaddl x17, w6, w12, x7
    smlal2 v31.2D, v12.4S, v9.4S
    sub w4, w4, w5
    smlal v30.2D, v26.2S, v10.2S
    smaddl x17, w5, w11, x17
    add x26, x26, x20
    sub v28.4S, v28.4S, v13.4S
    smlal2 v30.2D, v26.4S, v9.4S
    smaddl x27, w1, w8, x27
    add v22.2D, v22.2D, v19.2D
    sub w8, w8, w11
    add x16, x20, x17
    add v23.2D, v23.2D, v31.2D
    smlsl2 v31.2D, v28.4S, v25.4S
    smaddl x15, w29, w11, x15
    smlsl2 v22.2D, v21.4S, v25.4S
    smsubl x13, w2, w9, x16
    smlsl v23.2D, v21.2S, v25.2S
    add v29.2D, v29.2D, v30.2D
    add x21, x21, x27
    stp x21, x24, [x0, #288]
    smsubl x22, w4, w8, x13
    smull2 v26.2D, v26.4S, v10.4S
    stp q24, q23, [x0, #-192]
    ldp w19, w13, [x3, #136]
    sub w1, w1, w29
    add x27, x27, x15
    ext v23.16B, v28.16B, v21.16B, #8
    ldp w7, w5, [x3, #128]
    smsubl x15, w4, w9, x15
    smlsl v22.2D, v23.2S, v25.2S
    smlsl2 v29.2D, v23.4S, v25.4S
    smaddl x16, w29, w12, x14
    ldp w20, w29, [x3, #112]
    smaddl x16, w6, w11, x16
    ldp w21, w11, [x3, #120]
    smlsl v29.2D, v28.2S, v25.2S
    stp q18, q20, [x0, #-224]
    smull v20.2D, v14.2S, v17.2S
    smlal2 v26.2D, v13.4S, v27.4S
    smsubl x27, w1, w8, x27
    stp x26, x27, [x0, #304]
    sub v0.4S, v0.4S, v6.4S
    smsubl x14, w1, w10, x22
    smlal v26.2D, v14.2S, v16.2S
    smull2 v27.2D, v13.4S, v10.4S
    ldp w24, w12, [x3, #96]
    smsubl x15, w2, w10, x15
    ext v18.16B, v9.16B, v9.16B, #8
    add x28, x28, x16
    smsubl x28, w1, w9, x28
    sub v18.4S, v18.4S, v10.4S
    ldp w26, w9, [x3, #104]
    smlsl2 v22.2D, v23.4S, v18.4S
    smlsl2 v31.2D, v21.4S, v18.4S
    smsubl x16, w4, w10, x16
    sub v1.4S, v1.4S, v12.4S
    smull x27, w29, w13
    smlal2 v20.2D, v14.4S, v16.4S
    smsubl x28, w2, w8, x28
    stp q29, q22, [x0, #-160]
    stp x28, x14, [x0, #320]
    smlal v20.2D, v15.2S, v16.2S
    sub w10, w24, w29
    smull2 v22.2D, v15.4S, v11.4S
    smaddl x27, w7, w19, x27
    ext v29.16B, v16.16B, v17.16B, #8
    smlsl2 v30.2D, v28.4S, v18.4S
    smull x28, w7, w13
    ext v18.16B, v14.16B, v15.16B, #8
    smlal v27.2D, v14.2S, v29.2S
    smlal v27.2D, v18.2S, v16.2S
    ext v28.16B, v15.16B, v2.16B, #8
    ext v21.16B, v17.16B, v11.16B, #8
    smull2 v23.2D, v14.4S, v29.4S
    smull x6, w20, w21
    smull x22, w24, w21
    sub w8, w21, w13
    smlal2 v22.2D, v28.4S, v21.4S
    sub v5.4S, v5.4S, v13.4S
    smlal2 v22.2D, v2.4S, v17.4S
    add v31.2D, v31.2D, v26.2D
    smaddl x1, w24, w9, x23
    smlal2 v23.2D, v18.4S, v16.4S
    smaddl x4, w24, w26, x25
    smull2 v25.2D, v18.4S, v29.4S
    sub v3.4S, v3.4S, v8.4S
    sub v8.4S, v8.4S, v16.4S
    sub w25, w26, w11
    smull x24, w12, w21
    smlal2 v23.2D, v15.4S, v17.4S
    sub v7.4S, v7.4S, v10.4S
    add v19.2D, v19.2D, v20.2D
    smaddl x2, w12, w9, x22
    add x15, x15, x4
    smull2 v24.2D, v28.4S, v11.4S
    smaddl x24, w20, w9, x24
    smlal2 v25.2D, v15.4S, v21.4S
    smaddl x24, w29, w11, x24
    smlal2 v25.2D, v28.4S, v17.4S
    smaddl x21, w20, w26, x2
    add v20.2D, v20.2D, v22.2D
    add x14, x4, x24
    smaddl x23, w12, w26, x1
    smlal2 v24.2D, v2.4S, v21.4S
    add x17, x17, x21
    add v26.2D, v26.2D, v23.2D
    add x16, x16, x23
    smaddl x27, w5, w11, x27
    smsubl x22, w10, w25, x14
    sub v4.4S, v4.4S, v9.4S
    sub w2, w12, w7
    ldp w14, w12, [x3, #80]
    sub v28.4S, v14.4S, v28.4S
    sub w9, w9, w19
    sub w4, w20, w5
    smaddl x28, w5, w19, x28
    add x21, x21, x27
    smaddl x26, w29, w19, x6
    add x1, x17, x27
    sub v21.4S, v16.4S, v21.4S
    smull2 v16.2D, v2.4S, v11.4S
    add v23.2D, v23.2D, v24.2D
    add x24, x24, x28
    sub v18.4S, v18.4S, v2.4S
    add x20, x22, x28
    add v30.2D, v30.2D, v27.2D
    stp x27, x28, [x0, #496]
    smlsl v26.2D, v28.2S, v21.2S
    smsubl x21, w2, w9, x21
    sub v29.4S, v29.4S, v11.4S
    smlsl2 v23.2D, v18.4S, v21.4S
    stp x15, x16, [x0, #336]
    smull x29, w5, w13
    add v27.2D, v27.2D, v25.2D
    smlsl2 v20.2D, v28.4S, v21.4S
    ext v21.16B, v29.16B, v21.16B, #8
    sub w6, w12, w5
    smaddl x26, w7, w11, x26
    smlsl2 v20.2D, v18.4S, v21.4S
    sub w27, w14, w7
    str x29, [x0, #512]
    sub v14.4S, v6.4S, v14.4S
    smsubl x21, w4, w25, x21
    smsubl x24, w4, w9, x24
    sub v15.4S, v12.4S, v15.4S
    add x28, x23, x26
    ldp w12, w5, [x3, #88]
    add x26, x26, x29
    smlsl v27.2D, v28.2S, v29.2S
    smsubl x26, w4, w8, x26
    ldp w4, w11, [x3, #112]
    smlsl2 v27.2D, v28.4S, v21.4S
    smsubl x14, w10, w9, x28
    ldp x7, x23, [x0, #320]
    stp q22, q24, [x0, #192]
    ldp q12, q6, [x0, #-192]
    add v22.2D, v19.2D, v22.2D
    smsubl x21, w10, w8, x21
    add x16, x16, x26
    ldp w9, w28, [x3, #64]
    smsubl x24, w2, w8, x24
    sub w13, w5, w13
    smlsl2 v23.2D, v28.4S, v29.4S
    sub v11.4S, v10.4S, v11.4S
    sub w12, w12, w19
    smsubl x10, w2, w25, x14
    sub v17.4S, v9.4S, v17.4S
    ldp q9, q10, [x0, #-160]
    str x21, [x0, #472]
    stp x24, x26, [x0, #480]
    ldp x8, x26, [x0, #288]
    stp x10, x21, [x0, #368]
    add v12.2D, v12.2D, v22.2D
    smlsl v20.2D, v28.2S, v21.2S
    add x21, x21, x23
    add x15, x15, x24
    ldp w5, w2, [x3, #96]
    ldp w19, w25, [x3, #48]
    add x14, x10, x29
    add v25.2D, v25.2D, v16.2D
    sub w4, w9, w4
    sub w29, w28, w11
    smlsl v12.2D, v14.2S, v17.2S
    str q16, [x0, #224]
    ldp w10, w11, [x3, #120]
    smlsl2 v22.2D, v15.4S, v11.4S
    sub v2.4S, v13.4S, v2.4S
    smlsl2 v12.2D, v14.4S, v8.4S
    add v16.2D, v27.2D, v16.2D
    add x26, x26, x16
    smsubl x16, w4, w13, x16
    smlsl v12.2D, v15.2S, v8.2S
    add x24, x8, x15
    ldp w8, w9, [x3, #104]
    smsubl x16, w29, w12, x16
    ldp w23, w28, [x3, #72]
    sub w19, w19, w5
    smlsl v22.2D, v2.2S, v11.2S
    add x5, x7, x14
    smsubl x7, w6, w13, x14
    smsubl x21, w19, w13, x21
    add v10.2D, v20.2D, v10.2D
    sub w2, w25, w2
    smlsl2 v25.2D, v18.4S, v29.4S
    smsubl x15, w2, w13, x15
    ldp w14, w25, [x3, #56]
    sub w11, w28, w11
    ext v29.16B, v14.16B, v14.16B, #8
    ldp q18, q13, [x0, #-224]
    smsubl x15, w4, w12, x15
    smlsl2 v22.2D, v2.4S, v17.4S
    sub w10, w23, w10
    add v9.2D, v9.2D, v16.2D
    smsubl x21, w2, w12, x21
    smlsl2 v16.2D, v2.4S, v11.4S
    ext v21.16B, v15.16B, v15.16B, #8
    smlsl2 v10.2D, v29.4S, v11.4S
    smsubl x21, w4, w11, x21
    stp q23, q25, [x0, #160]
    smsubl x28, w19, w12, x5
    smlsl v10.2D, v29.2S, v11.2S
    add v25.2D, v30.2D, v25.2D
    str q20, [x0, #144]
    smlsl2 v10.2D, v21.4S, v17.4S
    ext v28.16B, v2.16B, v2.16B, #8
    smsubl x21, w29, w10, x21
    smlsl v10.2D, v21.2S, v17.2S
    add v23.2D, v31.2D, v23.2D
    ldp x23, x5, [x0, #304]
    smsubl x28, w2, w11, x28
    sub w8, w14, w8
    smlsl v9.2D, v14.2S, v11.2S
    smsubl x16, w27, w11, x16
    sub w9, w25, w9
    add v13.2D, v13.2D, v25.2D
    smlsl2 v9.2D, v14.4S, v17.4S
    smsubl x24, w19, w8, x24
    add v18.2D, v18.2D, v23.2D
    smlsl2 v23.2D, v14.4S, v11.4S
    add v24.2D, v26.2D, v24.2D
    smsubl x26, w19, w9, x26
    smlsl2 v10.2D, v28.4S, v8.4S
    smlsl2 v13.2D, v29.4S, v8.4S
    smsubl x16, w6, w10, x16
    smsubl x26, w2, w8, x26
    add v6.2D, v6.2D, v24.2D
    add x14, x5, x20
    smlsl v23.2D, v15.2S, v11.2S
    smsubl x25, w27, w13, x20
    add x20, x23, x1
    smlsl v9.2D, v15.2S, v17.2S
    smsubl x25, w6, w12, x25
    smsubl x13, w29, w13, x1
    smlsl2 v24.2D, v28.4S, v11.4S
    stp x25, x7, [x0, #456]
    ldp w1, w25, [x3, #40]
    smsubl x7, w27, w12, x13
    ldp w12, w13, [x3, #136]
    smlsl v24.2D, v28.2S, v11.2S
    smsubl x14, w19, w11, x14
    smlsl2 v9.2D, v15.4S, v8.4S
    smsubl x14, w2, w10, x14
    smlsl2 v25.2D, v21.4S, v11.4S
    smsubl x19, w19, w10, x20
    smlsl v25.2D, v21.2S, v11.2S
    smsubl x20, w2, w9, x19
    ldp w2, w19, [x3, #0]
    sub w12, w1, w12
    smlsl v13.2D, v29.2S, v8.2S
    stp q24, q16, [x0, #112]
    sub w13, w25, w13
    ldp w1, w25, [x3, #96]
    add v11.4S, v7.4S, v11.4S
    smsubl x28, w4, w10, x28
    smlsl2 v23.2D, v15.4S, v17.4S
    add v15.4S, v1.4S, v15.4S
    smlsl v23.2D, v2.2S, v17.2S
    smsubl x7, w6, w11, x7
    smsubl x15, w29, w11, x15
    smlsl v18.2D, v14.2S, v8.2S
    smsubl x15, w27, w10, x15
    ldp w10, w11, [x3, #24]
    stp x16, x7, [x0, #440]
    ldp w16, w7, [x3, #120]
    smlsl v10.2D, v28.2S, v8.2S
    sub w1, w2, w1
    smsubl x2, w4, w8, x20
    add v14.4S, v0.4S, v14.4S
    sub w20, w19, w25
    smlsl2 v23.2D, v2.4S, v8.4S
    smsubl x19, w29, w9, x28
    ext v16.16B, v15.16B, v15.16B, #8
    smlsl2 v6.2D, v29.4S, v17.4S
    ext v24.16B, v14.16B, v14.16B, #8
    smlsl2 v25.2D, v28.4S, v17.4S
    ldp w25, w28, [x3, #112]
    smsubl x4, w4, w9, x14
    smlsl v25.2D, v28.2S, v17.2S
    smsubl x21, w27, w9, x21
    smlsl v6.2D, v29.2S, v17.2S
    sub w11, w11, w7
    add v17.4S, v4.4S, v17.4S
    ldp w14, w7, [x3, #104]
    sub w10, w10, w16
    stp q10, q23, [x0, #48]
    smlsl v27.2D, v14.2S, v11.2S
    smsubl x15, w6, w9, x15
    ldp w16, w9, [x3, #16]
    smlsl v9.2D, v2.2S, v8.2S
    smsubl x29, w29, w8, x4
    stp q25, q22, [x0, #80]
    smlsl2 v20.2D, v24.4S, v11.4S
    smsubl x21, w6, w8, x21
    ldp w6, w4, [x3, #32]
    add v2.4S, v5.4S, v2.4S
    smsubl x22, w1, w11, x22
    smlsl v19.2D, v14.2S, v17.2S
    smsubl x27, w27, w8, x19
    ldp x8, x19, [x0, #336]
    sub w9, w9, w28
    sub w28, w16, w25
    ldp w16, w25, [x3, #8]
    ext v22.16B, v2.16B, v2.16B, #8
    stp x21, x15, [x0, #424]
    ldp w21, w15, [x3, #128]
    sub w25, w25, w7
    sub w7, w16, w14
    ldp x16, x14, [x0, #368]
    smlsl2 v26.2D, v24.4S, v17.4S
    smlsl v26.2D, v24.2S, v17.2S
    smsubl x24, w20, w13, x24
    smlsl2 v9.2D, v2.4S, v11.4S
    str q9, [x0, #32]
    sub w4, w4, w15
    smlsl v20.2D, v24.2S, v11.2S
    smsubl x15, w9, w13, x2
    sub w6, w6, w21
    smlsl2 v18.2D, v14.4S, v11.4S
    smsubl x24, w28, w12, x24
    add v9.4S, v3.4S, v8.4S
    smlsl2 v27.2D, v14.4S, v17.4S
    smlsl2 v20.2D, v16.4S, v17.4S
    smsubl x26, w28, w13, x26
    ldp w2, w21, [x3, #72]
    smlsl2 v6.2D, v21.4S, v8.4S
    ldp q25, q23, [x0, #-256]
    smsubl x26, w9, w12, x26
    smsubl x17, w1, w10, x17
    smlsl v20.2D, v16.2S, v17.2S
    smlsl v18.2D, v15.2S, v11.2S
    smsubl x24, w9, w11, x24
    smlsl2 v12.2D, v15.4S, v11.4S
    smsubl x27, w4, w13, x27
    str x27, [x0, #416]
    smlsl v6.2D, v21.2S, v8.2S
    smsubl x24, w6, w10, x24
    smlsl v27.2D, v15.2S, v17.2S
    smsubl x26, w6, w11, x26
    smlsl2 v13.2D, v16.4S, v11.4S
    smsubl x24, w4, w25, x24
    smlsl v12.2D, v2.2S, v11.2S
    smsubl x27, w6, w12, x15
    smlsl2 v12.2D, v2.4S, v17.4S
    smlsl2 v18.2D, v15.4S, v17.4S
    smsubl x27, w4, w11, x27
    smlsl2 v30.2D, v24.4S, v9.4S
    smsubl x15, w1, w12, x16
    smsubl x16, w1, w13, x14
    smlsl2 v6.2D, v22.4S, v11.4S
    ldp q8, q21, [x0, #-160]
    smsubl x14, w6, w13, x29
    ldp x13, x29, [x0, #272]
    smlsl v6.2D, v22.2S, v11.2S
    stp q12, q6, [x0, #0]
    smsubl x15, w20, w11, x15
    ldp q6, q12, [x0, #-224]
    smlsl2 v20.2D, v22.4S, v9.4S
    smsubl x16, w20, w12, x16
    smlsl v20.2D, v22.2S, v9.2S
    smsubl x11, w28, w11, x16
    smlsl v18.2D, v2.2S, v17.2S
    smsubl x16, w4, w12, x14
    ldp w12, w14, [x3, #24]
    stp x27, x16, [x0, #400]
    ldp x27, x16, [x0, #256]
    smsubl x15, w28, w10, x15
    smlsl2 v19.2D, v14.4S, v9.4S
    smsubl x11, w9, w10, x11
    smlsl2 v26.2D, v16.4S, v9.4S
    sub w12, w12, w2
    smsubl x2, w20, w10, x22
    smlsl2 v18.2D, v2.4S, v9.4S
    sub w22, w14, w21
    ldp x14, x21, [x0, #320]
    smlsl2 v27.2D, v15.4S, v9.4S
    smsubl x26, w4, w10, x26
    stp x24, x26, [x0, #384]
    ldp w10, w24, [x3, #80]
    ldp q10, q29, [x0, #-192]
    smsubl x26, w6, w25, x11
    smlsl v27.2D, v2.2S, v9.2S
    ldp q2, q28, [x0, #-288]
    smlsl v26.2D, v16.2S, v9.2S
    smsubl x11, w4, w7, x26
    ldp w4, w26, [x3, #32]
    add x13, x13, x14
    smlsl v30.2D, v24.2S, v9.2S
    smsubl x14, w9, w25, x15
    add x15, x29, x21
    ldp x29, x21, [x0, #288]
    smlsl v31.2D, v14.2S, v9.2S
    smsubl x6, w6, w7, x14
    add x14, x6, x13
    add v8.2D, v25.2D, v8.2D
    add x6, x11, x15
    smsubl x11, w20, w25, x17
    smlsl v19.2D, v15.2S, v9.2S
    smlsl v13.2D, v16.2S, v11.2S
    add v21.2D, v23.2D, v21.2D
    smsubl x17, w1, w25, x19
    str x6, [x0, #376]
    sub w26, w26, w24
    ldp x19, x6, [x0, #240]
    smsubl x20, w20, w7, x17
    sub w17, w4, w10
    add v27.2D, v27.2D, v8.2D
    ldp w4, w10, [x3, #8]
    smlsl2 v13.2D, v22.4S, v17.4S
    smsubl x24, w28, w25, x2
    ldp w25, w2, [x3, #56]
    sub w10, w10, w2
    sub w2, w4, w25
    smlsl v13.2D, v22.2S, v17.2S
    stp q18, q13, [x0, #-32]
    smsubl x9, w9, w7, x24
    add x24, x19, x29
    ldp w19, w29, [x3, #48]
    ldp w4, w25, [x3, #0]
    smsubl x1, w1, w7, x8
    add x8, x6, x21
    ldp q13, q18, [x0, #-320]
    smsubl x6, w28, w7, x11
    ldp w21, w28, [x3, #16]
    ext v17.16B, v0.16B, v0.16B, #8
    add x7, x20, x8
    ldp w11, w20, [x3, #64]
    sub w4, w4, w19
    add x1, x1, x24
    sub w19, w25, w29
    add v20.2D, v20.2D, v21.2D
    smlsl v8.2D, v0.2S, v7.2S
    smlsl2 v8.2D, v0.4S, v4.4S
    smlsl2 v27.2D, v5.4S, v7.4S
    add v29.2D, v28.2D, v29.2D
    add x25, x27, x23
    add x27, x16, x5
    add v10.2D, v2.2D, v10.2D
    smsubl x29, w4, w2, x24
    smlsl v8.2D, v1.2S, v4.2S
    smsubl x24, w4, w10, x8
    ldp w23, w16, [x3, #88]
    ldp w5, w8, [x3, #40]
    smsubl x24, w19, w2, x24
    stp x29, x24, [x0, #288]
    add x29, x6, x25
    add v19.2D, v19.2D, v10.2D
    add x24, x9, x27
    smlsl v10.2D, v0.2S, v4.2S
    add v26.2D, v26.2D, v29.2D
    smsubl x6, w4, w12, x25
    sub w25, w28, w20
    smlsl2 v29.2D, v17.4S, v4.4S
    smsubl x9, w19, w10, x6
    sub w6, w21, w11
    add v6.2D, v13.2D, v6.2D
    ext v13.16B, v1.16B, v1.16B, #8
    smsubl x27, w4, w22, x27
    smlsl2 v10.2D, v0.4S, v3.4S
    sub w20, w5, w23
    smlsl2 v19.2D, v1.4S, v7.4S
    smsubl x27, w19, w12, x27
    smsubl x28, w6, w2, x9
    add v12.2D, v18.2D, v12.2D
    sub w21, w8, w16
    smsubl x27, w6, w10, x27
    smlsl v10.2D, v1.2S, v3.2S
    smlsl2 v21.2D, v17.4S, v7.4S
    smsubl x27, w25, w2, x27
    smlsl v19.2D, v5.2S, v7.2S
    add v30.2D, v30.2D, v12.2D
    smsubl x11, w4, w20, x13
    smlsl v29.2D, v17.2S, v4.2S
    smsubl x9, w4, w21, x15
    add v31.2D, v31.2D, v6.2D
    ext v18.16B, v5.16B, v5.16B, #8
    smsubl x5, w19, w22, x11
    smsubl x23, w19, w20, x9
    smlsl v21.2D, v17.2S, v7.2S
    smlsl2 v31.2D, v0.4S, v7.4S
    smsubl x15, w6, w21, x7
    smsubl x8, w19, w21, x1
    smlsl2 v29.2D, v13.4S, v3.4S
    smsubl x16, w6, w12, x5
    smlsl2 v21.2D, v13.4S, v4.4S
    smlsl2 v30.2D, v13.4S, v7.4S
    smsubl x13, w6, w22, x23
    smlsl2 v8.2D, v1.4S, v3.4S
    smsubl x4, w6, w20, x8
    smlsl v21.2D, v13.2S, v4.2S
    smsubl x11, w25, w10, x16
    stp x28, x27, [x0, #304]
    smsubl x9, w25, w22, x4
    smlsl v30.2D, v13.2S, v7.2S
    smlsl2 v12.2D, v17.4S, v3.4S
    smsubl x7, w25, w12, x13
    smlsl v6.2D, v0.2S, v3.2S
    smsubl x16, w25, w21, x29
    smlsl2 v30.2D, v18.4S, v4.4S
    smsubl x28, w17, w2, x11
    smlsl v12.2D, v17.2S, v3.2S
    stp q6, q12, [x0, #-224]
    smsubl x15, w25, w20, x15
    smsubl x19, w17, w10, x7
    smlsl v30.2D, v18.2S, v4.2S
    smlsl v31.2D, v1.2S, v7.2S
    smsubl x1, w17, w12, x9
    smlsl2 v31.2D, v1.4S, v4.4S
    smsubl x15, w17, w22, x15
    smsubl x5, w17, w21, x24
    smlsl v31.2D, v5.2S, v4.2S
    smlsl2 v21.2D, v18.4S, v3.4S
    smsubl x23, w26, w2, x19
    stp x28, x23, [x0, #320]
    smlsl2 v26.2D, v18.4S, v7.4S
    stp q27, q20, [x0, #-64]
    smlsl v21.2D, v18.2S, v3.2S
    smsubl x19, w26, w21, x14
    str x19, [x0, #368]
    smsubl x21, w26, w10, x1
    smlsl2 v31.2D, v5.4S, v3.4S
    stp q31, q30, [x0, #-128]
    smlsl2 v19.2D, v5.4S, v4.4S
    smsubl x15, w26, w12, x15
    stp x21, x15, [x0, #336]
    smsubl x16, w17, w20, x16
    smlsl v26.2D, v18.2S, v7.2S
    stp q19, q26, [x0, #-96]
    smsubl x17, w26, w20, x5
    smlsl v29.2D, v13.2S, v3.2S
    stp q10, q29, [x0, #-192]
    smsubl x16, w26, w22, x16
    stp x16, x17, [x0, #352]
    smlsl v8.2D, v5.2S, v3.2S
    stp q8, q21, [x0, #-160]
    ret
.size .Ltoom_leaf4096_body_wk_fused_short9, .-.Ltoom_leaf4096_body_wk_fused_short9
.section .rodata
.p2align 4
.Ltoom_leaf4096_body_wk_round_shifts:
.word -3, -4, -3, -4
.quad -5, 2
.quad -25, -18
.quad -7, 0
.quad -27, -20
.quad -9, -2
.quad -29, -22
.quad -11, -4
.quad -31, -24
.Ltoom_leaf4096_body_wk_difference_radix:
.word -29, -28, -29, -28
.word 536870912, 268435456, 536870912, 268435456
.word -29, -28, -29, -32
.word 536870912, -1, 536870912, -1
.section .note.GNU-stack,"",%progbits
