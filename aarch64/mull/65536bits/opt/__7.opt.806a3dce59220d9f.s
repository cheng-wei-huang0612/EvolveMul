// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: tmp/mull-large-campaign/65536/trial-0033/__7.sym.s; SHA-256: 28fa0c45cec6c6d1c4841ebee322bc8ad74e0b611015b0ad914dcd8f3399294e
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
// Solver: OR-Tools 9.14.6206; execution host: hydra4.
// Effective configuration: {"allow_renaming": true, "allow_reordering": true, "allow_spills": false, "allow_useless_instructions": true, "architecture_input_binding": "static", "callee_saved_gpr_pool": ["x19", "x20", "x21", "x22", "x23", "x24", "x25", "x26", "x27", "x28"], "combined_regions": ["slothy_zone0_begin", "slothy_zone10_begin", "slothy_zone11_begin", "slothy_zone12_begin", "slothy_zone13_begin", "slothy_zone14_begin", "slothy_zone1_begin", "slothy_zone2_begin", "slothy_zone7_begin", "slothy_zone8_begin", "slothy_zone9_begin"], "fixed_vector_regs": ["v23", "v24", "v25", "v26", "v28", "v29", "v30", "v31"], "functional_only": false, "hints": {"order_hint_orig_order": true, "rename_hint_orig_rename": true}, "inputs_are_outputs": false, "memory_output_contract": {"kind": "explicit per-word reads/writes annotations", "meaning": "Metadata-only memory state; no allocated CPU registers or spills", "outputs": ["hint_ntt_x0_0", "hint_ntt_x0_16", "hint_ntt_x0_24", "hint_ntt_x0_8", "hint_ntt_x11_0", "hint_ntt_x11_16", "hint_ntt_x11_32", "hint_ntt_x11_48", "hint_ntt_x11_52", "hint_ntt_x11_56", "hint_ntt_x11_60", "hint_ntt_x5_0", "hint_ntt_x5_16", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x5_52", "hint_ntt_x5_56", "hint_ntt_x5_60", "hint_ntt_x6_0", "hint_ntt_x6_16", "hint_ntt_x6_32", "hint_ntt_x6_48", "hint_ntt_x6_52", "hint_ntt_x6_56", "hint_ntt_x6_60", "hint_ntt_x8_0", "hint_ntt_x8_16", "hint_ntt_x8_2048", "hint_ntt_x8_32", "hint_ntt_x8_4096", "hint_ntt_x8_48", "hint_ntt_x8_52", "hint_ntt_x8_56", "hint_ntt_x8_60", "hint_ntt_x8_6144"]}, "mode": "window", "outputs": ["hint_ntt_x0_0", "hint_ntt_x0_16", "hint_ntt_x0_24", "hint_ntt_x0_8", "hint_ntt_x11_0", "hint_ntt_x11_16", "hint_ntt_x11_32", "hint_ntt_x11_48", "hint_ntt_x11_52", "hint_ntt_x11_56", "hint_ntt_x11_60", "hint_ntt_x5_0", "hint_ntt_x5_16", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x5_52", "hint_ntt_x5_56", "hint_ntt_x5_60", "hint_ntt_x6_0", "hint_ntt_x6_16", "hint_ntt_x6_32", "hint_ntt_x6_48", "hint_ntt_x6_52", "hint_ntt_x6_56", "hint_ntt_x6_60", "hint_ntt_x8_0", "hint_ntt_x8_16", "hint_ntt_x8_2048", "hint_ntt_x8_32", "hint_ntt_x8_4096", "hint_ntt_x8_48", "hint_ntt_x8_52", "hint_ntt_x8_56", "hint_ntt_x8_60", "hint_ntt_x8_6144", "v23", "v24", "v25", "v26", "v28", "v29", "v30", "v31", "x0", "x1", "x10", "x11", "x12", "x13", "x14", "x15", "x2", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "pass_scopes": {"scheduling": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}, {"begin": "slothy_zone2_begin", "end": "slothy_zone2_end"}, {"begin": "slothy_zone3_begin", "end": "slothy_zone3_end"}, {"begin": "slothy_zone4_begin", "end": "slothy_zone4_end"}, {"begin": "slothy_zone5_begin", "end": "slothy_zone5_end"}, {"begin": "slothy_zone6_begin", "end": "slothy_zone6_end"}, {"begin": "slothy_zone7_begin", "end": "slothy_zone7_end"}, {"begin": "slothy_zone8_begin", "end": "slothy_zone8_end"}, {"begin": "slothy_zone9_begin", "end": "slothy_zone9_end"}, {"begin": "slothy_zone10_begin", "end": "slothy_zone10_end"}, {"begin": "slothy_zone11_begin", "end": "slothy_zone11_end"}, {"begin": "slothy_zone12_begin", "end": "slothy_zone12_end"}, {"begin": "slothy_zone13_begin", "end": "slothy_zone13_end"}, {"begin": "slothy_zone14_begin", "end": "slothy_zone14_end"}]}}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "region_boundary_contract": "Explicit shared register state is reserved and declared live in every region", "region_jobs": 3, "region_live_gprs": ["x10", "x11", "x12", "x13", "x14", "x15", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "region_stages": [{"allocation": null, "mode": "combined", "region": ["slothy_zone0_begin", "slothy_zone0_end"], "window": null}, {"allocation": null, "mode": "combined", "region": ["slothy_zone1_begin", "slothy_zone1_end"], "window": null}, {"allocation": null, "mode": "combined", "region": ["slothy_zone2_begin", "slothy_zone2_end"], "window": null}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 65.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "9f61a586ec8de8a2aeb73425abf52885387c9173d6c436ba0988044e3d70b2a6", "definitions": 102}]}}, "mode": "window", "region": ["slothy_zone3_begin", "slothy_zone3_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5, "target_window_instructions": 24}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 65.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "5506919758fb7875298983bbad763d211e0180bd2aea8935ccedc707fa25b120", "definitions": 104}]}}, "mode": "window", "region": ["slothy_zone4_begin", "slothy_zone4_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5, "target_window_instructions": 24}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 65.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "1d73d5f1f082d6354dbd1540c2416628392c2d3ade91a543acec6c1ec60d114a", "definitions": 132}]}}, "mode": "window", "region": ["slothy_zone5_begin", "slothy_zone5_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5, "target_window_instructions": 24}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 65.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "a0066778bf61bdd38bb1740d2839c2a609ca60249367dfd73e191f28ea0ec51f", "definitions": 134}]}}, "mode": "window", "region": ["slothy_zone6_begin", "slothy_zone6_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5, "target_window_instructions": 24}}, {"allocation": null, "mode": "combined", "region": ["slothy_zone7_begin", "slothy_zone7_end"], "window": null}, {"allocation": null, "mode": "combined", "region": ["slothy_zone8_begin", "slothy_zone8_end"], "window": null}, {"allocation": null, "mode": "combined", "region": ["slothy_zone9_begin", "slothy_zone9_end"], "window": null}, {"allocation": null, "mode": "combined", "region": ["slothy_zone10_begin", "slothy_zone10_end"], "window": null}, {"allocation": null, "mode": "combined", "region": ["slothy_zone11_begin", "slothy_zone11_end"], "window": null}, {"allocation": null, "mode": "combined", "region": ["slothy_zone12_begin", "slothy_zone12_end"], "window": null}, {"allocation": null, "mode": "combined", "region": ["slothy_zone13_begin", "slothy_zone13_end"], "window": null}, {"allocation": null, "mode": "combined", "region": ["slothy_zone14_begin", "slothy_zone14_end"], "window": null}], "region_vector_outputs": ["v23", "v24", "v25", "v26", "v28", "v29", "v30", "v31"], "regions": [["slothy_zone0_begin", "slothy_zone0_end"], ["slothy_zone1_begin", "slothy_zone1_end"], ["slothy_zone2_begin", "slothy_zone2_end"], ["slothy_zone3_begin", "slothy_zone3_end"], ["slothy_zone4_begin", "slothy_zone4_end"], ["slothy_zone5_begin", "slothy_zone5_end"], ["slothy_zone6_begin", "slothy_zone6_end"], ["slothy_zone7_begin", "slothy_zone7_end"], ["slothy_zone8_begin", "slothy_zone8_end"], ["slothy_zone9_begin", "slothy_zone9_end"], ["slothy_zone10_begin", "slothy_zone10_end"], ["slothy_zone11_begin", "slothy_zone11_end"], ["slothy_zone12_begin", "slothy_zone12_end"], ["slothy_zone13_begin", "slothy_zone13_end"], ["slothy_zone14_begin", "slothy_zone14_end"]], "reserved_regs": ["flags", "hint_ntt_x0_0", "hint_ntt_x0_16", "hint_ntt_x0_24", "hint_ntt_x0_8", "hint_ntt_x11_0", "hint_ntt_x11_16", "hint_ntt_x11_32", "hint_ntt_x11_48", "hint_ntt_x11_52", "hint_ntt_x11_56", "hint_ntt_x11_60", "hint_ntt_x5_0", "hint_ntt_x5_16", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x5_52", "hint_ntt_x5_56", "hint_ntt_x5_60", "hint_ntt_x6_0", "hint_ntt_x6_16", "hint_ntt_x6_32", "hint_ntt_x6_48", "hint_ntt_x6_52", "hint_ntt_x6_56", "hint_ntt_x6_60", "hint_ntt_x8_0", "hint_ntt_x8_16", "hint_ntt_x8_2048", "hint_ntt_x8_32", "hint_ntt_x8_4096", "hint_ntt_x8_48", "hint_ntt_x8_52", "hint_ntt_x8_56", "hint_ntt_x8_60", "hint_ntt_x8_6144", "sp", "t0", "t00", "t01", "t02", "t03", "t04", "t05", "t06", "t07", "t0_0", "t0_1", "t0_10", "t0_11", "t0_12", "t0_13", "t0_14", "t0_15", "t0_2", "t0_3", "t0_4", "t0_5", "t0_6", "t0_7", "t0_8", "t0_9", "t1", "t10", "t10_0", "t10_1", "t10_10", "t10_11", "t10_12", "t10_13", "t10_14", "t10_15", "t10_2", "t10_3", "t10_4", "t10_5", "t10_6", "t10_7", "t10_8", "t10_9", "t11", "t11_0", "t11_1", "t11_10", "t11_11", "t11_12", "t11_13", "t11_14", "t11_15", "t11_2", "t11_3", "t11_4", "t11_5", "t11_6", "t11_7", "t11_8", "t11_9", "t12", "t12_0", "t12_1", "t12_10", "t12_11", "t12_12", "t12_13", "t12_14", "t12_15", "t12_2", "t12_3", "t12_4", "t12_5", "t12_6", "t12_7", "t12_8", "t12_9", "t13", "t13_0", "t13_1", "t13_10", "t13_11", "t13_12", "t13_13", "t13_14", "t13_15", "t13_2", "t13_3", "t13_4", "t13_5", "t13_6", "t13_7", "t13_8", "t13_9", "t14", "t14_0", "t14_1", "t14_10", "t14_11", "t14_12", "t14_13", "t14_14", "t14_15", "t14_2", "t14_3", "t14_4", "t14_5", "t14_6", "t14_7", "t14_8", "t14_9", "t15", "t15_0", "t15_1", "t15_10", "t15_11", "t15_12", "t15_13", "t15_14", "t15_15", "t15_2", "t15_3", "t15_4", "t15_5", "t15_6", "t15_7", "t15_8", "t15_9", "t16", "t17", "t18", "t19", "t1_0", "t1_1", "t1_10", "t1_11", "t1_12", "t1_13", "t1_14", "t1_15", "t1_2", "t1_3", "t1_4", "t1_5", "t1_6", "t1_7", "t1_8", "t1_9", "t2", "t20", "t21", "t22", "t23", "t24", "t25", "t26", "t27", "t28", "t29", "t2_0", "t2_1", "t2_10", "t2_11", "t2_12", "t2_13", "t2_14", "t2_15", "t2_2", "t2_3", "t2_4", "t2_5", "t2_6", "t2_7", "t2_8", "t2_9", "t3", "t30", "t31", "t32", "t33", "t34", "t35", "t36", "t37", "t38", "t39", "t3_0", "t3_1", "t3_10", "t3_11", "t3_12", "t3_13", "t3_14", "t3_15", "t3_2", "t3_3", "t3_4", "t3_5", "t3_6", "t3_7", "t3_8", "t3_9", "t4", "t40", "t41", "t42", "t43", "t44", "t45", "t46", "t47", "t48", "t49", "t4_0", "t4_1", "t4_10", "t4_11", "t4_12", "t4_13", "t4_14", "t4_15", "t4_2", "t4_3", "t4_4", "t4_5", "t4_6", "t4_7", "t4_8", "t4_9", "t5", "t50", "t51", "t52", "t53", "t54", "t55", "t56", "t57", "t58", "t59", "t5_0", "t5_1", "t5_10", "t5_11", "t5_12", "t5_13", "t5_14", "t5_15", "t5_2", "t5_3", "t5_4", "t5_5", "t5_6", "t5_7", "t5_8", "t5_9", "t6", "t60", "t61", "t62", "t63", "t64", "t65", "t66", "t67", "t68", "t69", "t6_0", "t6_1", "t6_10", "t6_11", "t6_12", "t6_13", "t6_14", "t6_15", "t6_2", "t6_3", "t6_4", "t6_5", "t6_6", "t6_7", "t6_8", "t6_9", "t7", "t70", "t71", "t72", "t73", "t74", "t75", "t76", "t77", "t78", "t79", "t7_0", "t7_1", "t7_10", "t7_11", "t7_12", "t7_13", "t7_14", "t7_15", "t7_2", "t7_3", "t7_4", "t7_5", "t7_6", "t7_7", "t7_8", "t7_9", "t8", "t80", "t81", "t82", "t83", "t84", "t85", "t86", "t87", "t88", "t89", "t8_0", "t8_1", "t8_10", "t8_11", "t8_12", "t8_13", "t8_14", "t8_15", "t8_2", "t8_3", "t8_4", "t8_5", "t8_6", "t8_7", "t8_8", "t8_9", "t9", "t90", "t91", "t92", "t93", "t94", "t95", "t96", "t97", "t98", "t99", "t9_0", "t9_1", "t9_10", "t9_11", "t9_12", "t9_13", "t9_14", "t9_15", "t9_2", "t9_3", "t9_4", "t9_5", "t9_6", "t9_7", "t9_8", "t9_9", "v10", "v11", "v12", "v13", "v14", "v15", "v23", "v24", "v25", "v26", "v28", "v29", "v30", "v31", "v8", "v9", "x0", "x1", "x10", "x11", "x12", "x13", "x14", "x15", "x18", "x2", "x29", "x3", "x30", "x4", "x5", "x6", "x7", "x8", "x9"], "seed": 42, "selfcheck": true, "selftest": false, "software_pipelining": false, "source_metadata": {"id": "mull_65536bits__7", "note": "Full limb digits with half-length transforms and direct five-prime recovery.", "parent": "mull_65536bits__6", "tags": "ntt, neon, dif-dit, crt5"}, "stalls_first_attempt": 32, "timeout_seconds_per_solver_call": 30.0, "variable_size": true, "workers": 5}
// Selfcheck passed. Callable correctness and speed are recorded in README.md.
// @id: mull_65536bits__7
// @tags: ntt, neon, dif-dit, crt5
// @parent: mull_65536bits__6
// @note: Full limb digits with half-length transforms and direct five-prime recovery.
// @wide-recipe: wide-ntt crt5 b4 u4 l29 columns select-outer select-inverse ld4 st4 join-scale scale-tail shift peel-units wide-points mixed-stage vec-crt signed-crt stream-crt factor-crt shifted-carry twin-forward
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15
// @region-live-vectors: v23, v24, v25, v26, v28, v29, v30, v31
// @wide-ntt-gpr-pool: x19-x28
// Digits: 1024 unsigned radix-2^64; transform length: 2048.
// Modulus 268369921; root 135902522; maximum spectrum magnitude 1399877763; public runs select the forward and point reductions. Partition normalization: 1. Normalize 1 groups of span 8 in the inverse. First inverse join sum bound: 1543773229.
// Modulus 268361729; root 174002270; maximum spectrum magnitude 1317338618; public runs select the forward and point reductions. Partition normalization: 0. Normalize 1 groups of span 8 in the inverse. First inverse join sum bound: 1493638097.
// Modulus 268271617; root 230570464; maximum spectrum magnitude 1390372413; public runs select the forward and point reductions. Partition normalization: 0. Normalize 1 groups of span 8 in the inverse. First inverse join sum bound: 1579853003.
// Modulus 268238849; root 253216014; maximum spectrum magnitude 1316086930; public runs select the forward and point reductions. Partition normalization: 0. Normalize 1 groups of span 8 in the inverse. First inverse join sum bound: 1464476758.
// Modulus 268189697; root 1671982; maximum spectrum magnitude 1410336106; public runs select the forward and point reductions. Partition normalization: 0. Normalize 1 groups of span 8 in the inverse. First inverse join sum bound: 1527209860.

.text
.p2align 6
.global mul65536
.type mul65536, %function
mul65536:
    stp x19, x20, [sp, #-96]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    str x30, [sp, #80]
    sub sp, sp, #12, lsl #12
    add x3, sp, #0
    add x4, x3, #2, lsl #12
    mov x13, #0x40000000
    mov w15, #134217728
    adr x7, .Lwntt_constants0
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldr q26, [x7, #80]
    ldp q25, q24, [x7, #96]
    ldr q23, [x7, #128]
    ldr w14, [x7]
    mov x5, x1
    mov x6, x3
    adr x7, .Lwntt_f0_pair2048
    mov x9, #512
    bl .Lwntt_partition1
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f0_pair2048
    mov x9, #512
    bl .Lwntt_partition1
    mov x5, x3
    mov x11, x4
    mov x6, #4096
    adr x7, .Lwntt_f0_512
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #2048
    adr x7, .Lwntt_f0_256
    mov x9, #2
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #1024
    adr x7, .Lwntt_f0_128
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #512
    adr x7, .Lwntt_f0_64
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
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #128
    adr x7, .Lwntt_f0_16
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
    mov x9, #2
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
    mov x5, x3
    mov x8, x4
    mov x9, #64
    adr x7, .Lwntt_bottom0
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1111
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1111
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1111
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1111
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1111
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x5, x3
    mov x6, #64
    adr x7, .Lwntt_i0_8
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #63
    bl .Lwntt_inverse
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
    ldr q26, [x7, #80]
    ldp q25, q24, [x7, #96]
    ldr q23, [x7, #128]
    ldr w14, [x7]
    mov x5, x1
    mov x6, x3
    adr x7, .Lwntt_f1_pair2048
    mov x9, #512
    bl .Lwntt_partition0
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f1_pair2048
    mov x9, #512
    bl .Lwntt_partition0
    mov x5, x3
    mov x11, x4
    mov x6, #4096
    adr x7, .Lwntt_f1_512
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x5, x3
    mov x11, x4
    mov x6, #2048
    adr x7, .Lwntt_f1_256
    mov x9, #2
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #1024
    adr x7, .Lwntt_f1_128
    mov x9, #4
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #512
    adr x7, .Lwntt_f1_64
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
    mov x5, x3
    mov x11, x4
    mov x6, #256
    adr x7, .Lwntt_f1_32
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
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x8, x4
    mov x9, #128
    adr x7, .Lwntt_bottom1
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x5, x3
    mov x6, #64
    adr x7, .Lwntt_i1_8
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #63
    bl .Lwntt_inverse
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
    ldr q26, [x7, #80]
    ldp q25, q24, [x7, #96]
    ldr q23, [x7, #128]
    ldr w14, [x7]
    mov x5, x1
    mov x6, x3
    adr x7, .Lwntt_f2_pair2048
    mov x9, #512
    bl .Lwntt_partition0
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f2_pair2048
    mov x9, #512
    bl .Lwntt_partition0
    mov x5, x3
    mov x11, x4
    mov x6, #4096
    adr x7, .Lwntt_f2_512
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x5, x3
    mov x11, x4
    mov x6, #2048
    adr x7, .Lwntt_f2_256
    mov x9, #2
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #1024
    adr x7, .Lwntt_f2_128
    mov x9, #4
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
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x8, x4
    mov x9, #128
    adr x7, .Lwntt_bottom2
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1111
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1111
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1111
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1111
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1111
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1111
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x5, x3
    mov x6, #64
    adr x7, .Lwntt_i2_8
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #63
    bl .Lwntt_inverse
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
    add x8, x4, #6, lsl #12
    mov x9, #512
    adr x7, .Lwntt_i2_pair2048
    bl .Lwntt_join_fused
    adr x7, .Lwntt_constants3
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldr q26, [x7, #80]
    ldp q25, q24, [x7, #96]
    ldr q23, [x7, #128]
    ldr w14, [x7]
    mov x5, x1
    mov x6, x3
    adr x7, .Lwntt_f3_pair2048
    mov x9, #512
    bl .Lwntt_partition0
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f3_pair2048
    mov x9, #512
    bl .Lwntt_partition0
    mov x5, x3
    mov x11, x4
    mov x6, #4096
    adr x7, .Lwntt_f3_512
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x5, x3
    mov x11, x4
    mov x6, #2048
    adr x7, .Lwntt_f3_256
    mov x9, #2
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #1024
    adr x7, .Lwntt_f3_128
    mov x9, #4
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
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x8, x4
    mov x9, #128
    adr x7, .Lwntt_bottom3
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1111
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1111
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1111
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1111
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1111
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1111
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1111
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1111
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1111
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1111
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1111
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1111
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1111
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1111
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x5, x3
    mov x6, #64
    adr x7, .Lwntt_i3_8
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #63
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #128
    mov x9, #32
    adr x7, .Lwntt_i3_16
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #256
    mov x9, #16
    adr x7, .Lwntt_i3_32
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #512
    mov x9, #8
    adr x7, .Lwntt_i3_64
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #1024
    mov x9, #4
    adr x7, .Lwntt_i3_128
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #2048
    mov x9, #2
    adr x7, .Lwntt_i3_256
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #4096
    mov x9, #1
    adr x7, .Lwntt_i3_512
    bl .Lwntt_inverse
    mov x5, x3
    add x8, x4, #8, lsl #12
    mov x9, #512
    adr x7, .Lwntt_i3_pair2048
    bl .Lwntt_join_fused
    adr x7, .Lwntt_constants4
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldr q26, [x7, #80]
    ldp q25, q24, [x7, #96]
    ldr q23, [x7, #128]
    ldr w14, [x7]
    mov x5, x1
    mov x6, x3
    adr x7, .Lwntt_f4_pair2048
    mov x9, #512
    bl .Lwntt_partition0
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f4_pair2048
    mov x9, #512
    bl .Lwntt_partition0
    mov x5, x3
    mov x11, x4
    mov x6, #4096
    adr x7, .Lwntt_f4_512
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x5, x3
    mov x11, x4
    mov x6, #2048
    adr x7, .Lwntt_f4_256
    mov x9, #2
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #1024
    adr x7, .Lwntt_f4_128
    mov x9, #4
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #512
    adr x7, .Lwntt_f4_64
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
    mov x5, x3
    mov x11, x4
    mov x6, #256
    adr x7, .Lwntt_f4_32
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
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x8, x4
    mov x9, #128
    adr x7, .Lwntt_bottom4
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1111
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1111
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1111
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1111
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #192
    bl .Lwntt_spectral_0000
    mov x9, #64
    bl .Lwntt_spectral_1100
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x5, x3
    mov x6, #64
    adr x7, .Lwntt_i4_8
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #63
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #128
    mov x9, #32
    adr x7, .Lwntt_i4_16
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #256
    mov x9, #16
    adr x7, .Lwntt_i4_32
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #512
    mov x9, #8
    adr x7, .Lwntt_i4_64
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #1024
    mov x9, #4
    adr x7, .Lwntt_i4_128
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #2048
    mov x9, #2
    adr x7, .Lwntt_i4_256
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #4096
    mov x9, #1
    adr x7, .Lwntt_i4_512
    bl .Lwntt_inverse
    mov x5, x3
    mov x8, x4
    mov x9, #512
    adr x7, .Lwntt_i4_pair2048
    bl .Lwntt_join_fused
    mov x5, x4
    adr x7, .Lwntt_crt
    mov x11, #0
    mov x3, #0
    add x8, x4, #2, lsl #12
    add x6, x4, #4, lsl #12
    add x10, x4, #6, lsl #12
    add x12, x4, #8, lsl #12
    mov x9, #8192
    bl .Lwntt_pack
    b .Lwntt_restore_gprs
.Lwntt_partition0:

    // Fuse the first two DIF layers and put the four quadrants in different lanes.
        slothy_zone0_begin:
                                                      // Instructions:    46
                                                      // Expected cycles: 55
                                                      // Expected IPC:    0.84
                                                      //
                                                      // Cycle bound:     55.0
                                                      // IPC bound:       0.84
                                                      //
                                                      // Wall time:     0.39s
                                                      // User time:     0.39s
                                                      //
                                                      // ------------------ cycle (expected) ------------------>
                                                      // 0                        25                       50
                                                      // |------------------------|------------------------|----
        ldr q7, [x5]                                  // *...................................................... // @slothy:reads=["ntt_x5_0"]
        ldr q3, [x5, #16]                             // *...................................................... // @slothy:reads=["ntt_x5_16"]
        ldr q19, [x5, #4096]                          // .*..................................................... // @slothy:reads=["ntt_x5_4096"]
        ldr q2, [x5, #4112]                           // .*..................................................... // @slothy:reads=["ntt_x5_4112"]
        uzp1 v16.4S, v7.4S, v3.4S                     // ....*..................................................
        uzp2 v17.4S, v7.4S, v3.4S                     // ....*..................................................
        uzp1 v3.4S, v19.4S, v2.4S                     // .....*.................................................
        uzp2 v20.4S, v19.4S, v2.4S                    // .....*.................................................
        eor v21.16B, v16.16B, v26.16B                 // ......*................................................
        eor v7.16B, v17.16B, v26.16B                  // ......*................................................
        eor v16.16B, v3.16B, v26.16B                  // .......*...............................................
        eor v3.16B, v20.16B, v26.16B                  // .......*...............................................
        srshr v2.4S, v21.4S, #28                      // ........*..............................................
        sqrdmulh v22.4S, v7.4S, v24.4S                // ........*..............................................
        srshr v5.4S, v16.4S, #28                      // .........*.............................................
        mls v21.4S, v2.4S, v28.4S                     // ..........*............................................
        mul v18.4S, v7.4S, v25.4S                     // ............*..........................................
        ldp q4, q7, [x7, #32]                         // ............*..........................................
        mls v18.4S, v22.4S, v28.4S                    // ..............*........................................
        sqrdmulh v27.4S, v3.4S, v24.4S                // ................*......................................
        mls v16.4S, v5.4S, v28.4S                     // ..................*....................................
        ldp q5, q1, [x7, #0]                          // ..................*....................................
        add v18.4S, v21.4S, v18.4S                    // ...................*...................................
        mul v3.4S, v3.4S, v25.4S                      // ....................*..................................
        add v21.4S, v18.4S, v23.4S                    // .....................*.................................
        mls v3.4S, v27.4S, v28.4S                     // ......................*................................
        sqrdmulh v2.4S, v21.4S, v1.4S                 // ........................*..............................
        add v3.4S, v16.4S, v3.4S                      // ...........................*...........................
        mul v6.4S, v21.4S, v5.4S                      // ...........................*...........................
        add v17.4S, v3.4S, v23.4S                     // .............................*.........................
        mls v6.4S, v2.4S, v28.4S                      // .............................*.........................
        sqrdmulh v2.4S, v17.4S, v7.4S                 // ...............................*.......................
        add v0.4S, v21.4S, v17.4S                     // ...............................*.......................
        mul v5.4S, v17.4S, v4.4S                      // .................................*.....................
        ldp q18, q4, [x7, #64]                        // .................................*.....................
        mls v5.4S, v2.4S, v28.4S                      // ....................................*..................
        sub v2.4S, v21.4S, v17.4S                     // ....................................*..................
        mul v1.4S, v2.4S, v18.4S                      // ......................................*................
        sqrdmulh v21.4S, v2.4S, v4.4S                 // ........................................*..............
        sub v7.4S, v6.4S, v5.4S                       // .........................................*.............
        sqrdmulh v2.4S, v7.4S, v4.4S                  // ...........................................*...........
        mls v1.4S, v21.4S, v28.4S                     // .............................................*.........
        mul v3.4S, v7.4S, v18.4S                      // ...............................................*.......
        mls v3.4S, v2.4S, v28.4S                      // .................................................*.....
        add v2.4S, v6.4S, v5.4S                       // ..................................................*....
        st4 {v0.4S, v1.4S, v2.4S, v3.4S}, [x6]        // ......................................................* // @slothy:writes=["ntt_x6_0", "ntt_x6_16", "ntt_x6_32", "ntt_x6_48"]

                                                                                    // ------------------ cycle (expected) ------------------>
                                                                                    // 0                        25                       50
                                                                                    // |------------------------|------------------------|----
        // ldr q<input_1>, [x5]                                                     // *......................................................
        // ldr q<input_2>, [x5, #16]                                                // *......................................................
        // uzp1 v<uzp1_3>.4s, v<input_1>.4s, v<input_2>.4s                          // ....*..................................................
        // eor v<eor_4>.16b, v<uzp1_3>.16b, v26.16b                                 // ......*................................................
        // uzp2 v<uzp2_5>.4s, v<input_1>.4s, v<input_2>.4s                          // ....*..................................................
        // eor v<eor_6>.16b, v<uzp2_5>.16b, v26.16b                                 // ......*................................................
        // srshr v<reduce_quotient_7>.4s, v<eor_4>.4s, #28                          // ........*..............................................
        // mls v<eor_4>.4s, v<reduce_quotient_7>.4s, v28.4s                         // ..........*............................................
        // mul v<mul_8>.4s, v<eor_6>.4s, v25.4s                                     // ............*..........................................
        // sqrdmulh v<sqrdmulh_9>.4s, v<eor_6>.4s, v24.4s                           // ........*..............................................
        // mls v<mul_8>.4s, v<sqrdmulh_9>.4s, v28.4s                                // ..............*........................................
        // add v<add_10>.4s, v<eor_4>.4s, v<mul_8>.4s                               // ...................*...................................
        // add v<add_11>.4s, v<add_10>.4s, v23.4s                                   // .....................*.................................
        // ldr q<input_12>, [x5, #4096]                                             // .*.....................................................
        // ldr q<input_13>, [x5, #4112]                                             // .*.....................................................
        // uzp1 v<uzp1_14>.4s, v<input_12>.4s, v<input_13>.4s                       // .....*.................................................
        // eor v<eor_15>.16b, v<uzp1_14>.16b, v26.16b                               // .......*...............................................
        // uzp2 v<uzp2_16>.4s, v<input_12>.4s, v<input_13>.4s                       // .....*.................................................
        // eor v<eor_17>.16b, v<uzp2_16>.16b, v26.16b                               // .......*...............................................
        // srshr v<reduce_quotient_18>.4s, v<eor_15>.4s, #28                        // .........*.............................................
        // mls v<eor_15>.4s, v<reduce_quotient_18>.4s, v28.4s                       // ..................*....................................
        // mul v<mul_19>.4s, v<eor_17>.4s, v25.4s                                   // ....................*..................................
        // sqrdmulh v<sqrdmulh_20>.4s, v<eor_17>.4s, v24.4s                         // ................*......................................
        // mls v<mul_19>.4s, v<sqrdmulh_20>.4s, v28.4s                              // ......................*................................
        // add v<add_21>.4s, v<eor_15>.4s, v<mul_19>.4s                             // ...........................*...........................
        // add v<add_22>.4s, v<add_21>.4s, v23.4s                                   // .............................*.........................
        // ldp q<load_lo_23>, q<load_hi_24>, [x7, #0]                               // ..................*....................................
        // ldp q<load_lo_25>, q<load_hi_26>, [x7, #32]                              // ............*..........................................
        // ldp q<load_lo_27>, q<load_hi_28>, [x7, #64]                              // .................................*.....................
        // mul v<mul_29>.4s, v<add_11>.4s, v<load_lo_23>.4s                         // ...........................*...........................
        // sqrdmulh v<sqrdmulh_30>.4s, v<add_11>.4s, v<load_hi_24>.4s               // ........................*..............................
        // mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s                              // .............................*.........................
        // mul v<mul_31>.4s, v<add_22>.4s, v<load_lo_25>.4s                         // .................................*.....................
        // sqrdmulh v<sqrdmulh_32>.4s, v<add_22>.4s, v<load_hi_26>.4s               // ...............................*.......................
        // mls v<mul_31>.4s, v<sqrdmulh_32>.4s, v28.4s                              // ....................................*..................
        // add v<add_33>.4s, v<add_11>.4s, v<add_22>.4s                             // ...............................*.......................
        // sub v<sub_34>.4s, v<add_11>.4s, v<add_22>.4s                             // ....................................*..................
        // mul v<mul_35>.4s, v<sub_34>.4s, v<load_lo_27>.4s                         // ......................................*................
        // sqrdmulh v<sqrdmulh_36>.4s, v<sub_34>.4s, v<load_hi_28>.4s               // ........................................*..............
        // mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s                              // .............................................*.........
        // add v<add_37>.4s, v<mul_29>.4s, v<mul_31>.4s                             // ..................................................*....
        // sub v<sub_38>.4s, v<mul_29>.4s, v<mul_31>.4s                             // .........................................*.............
        // mul v<mul_39>.4s, v<sub_38>.4s, v<load_lo_27>.4s                         // ...............................................*.......
        // sqrdmulh v<sqrdmulh_40>.4s, v<sub_38>.4s, v<load_hi_28>.4s               // ...........................................*...........
        // mls v<mul_39>.4s, v<sqrdmulh_40>.4s, v28.4s                              // .................................................*.....
        // st4 {v<add_33>.4s, v<mul_35>.4s, v<add_37>.4s, v<mul_39>.4s}, [x6]       // ......................................................*

        slothy_zone0_end:
    add x5, x5, #32
    add x6, x6, #64
    add x7, x7, #96
    subs x9, x9, #4
    b.ne .Lwntt_partition0
    ret
.Lwntt_partition1:

    // Fuse the first two DIF layers and put the four quadrants in different lanes.
        slothy_zone1_begin:
                                                          // Instructions:    50
                                                          // Expected cycles: 57
                                                          // Expected IPC:    0.88
                                                          //
                                                          // Cycle bound:     57.0
                                                          // IPC bound:       0.88
                                                          //
                                                          // Wall time:     0.43s
                                                          // User time:     0.43s
                                                          //
                                                          // ------------------- cycle (expected) ------------------->
                                                          // 0                        25                       50
                                                          // |------------------------|------------------------|------
        ldr q17, [x5]                                     // *........................................................ // @slothy:reads=["ntt_x5_0"]
        ldr q16, [x5, #16]                                // *........................................................ // @slothy:reads=["ntt_x5_16"]
        ldr q18, [x5, #4096]                              // .*....................................................... // @slothy:reads=["ntt_x5_4096"]
        ldr q7, [x5, #4112]                               // .*....................................................... // @slothy:reads=["ntt_x5_4112"]
        ldp q5, q20, [x7, #0]                             // ..*......................................................
        ldp q2, q1, [x7, #32]                             // ...*.....................................................
        uzp1 v6.4S, v17.4S, v16.4S                        // ....*....................................................
        uzp2 v22.4S, v17.4S, v16.4S                       // ....*....................................................
        ldp q4, q21, [x7, #64]                            // ....*....................................................
        uzp1 v17.4S, v18.4S, v7.4S                        // .....*...................................................
        uzp2 v3.4S, v18.4S, v7.4S                         // .....*...................................................
        eor v7.16B, v6.16B, v26.16B                       // ......*..................................................
        eor v18.16B, v22.16B, v26.16B                     // ......*..................................................
        eor v16.16B, v17.16B, v26.16B                     // .......*.................................................
        eor v3.16B, v3.16B, v26.16B                       // .......*.................................................
        srshr v0.4S, v7.4S, #28                           // ........*................................................
        sqrdmulh v27.4S, v18.4S, v24.4S                   // ........*................................................
        srshr v19.4S, v16.4S, #28                         // .........*...............................................
        mls v7.4S, v0.4S, v28.4S                          // ..........*..............................................
        mul v22.4S, v18.4S, v25.4S                        // ............*............................................
        mls v22.4S, v27.4S, v28.4S                        // ..............*..........................................
        sqrdmulh v6.4S, v3.4S, v24.4S                     // ................*........................................
        mul v17.4S, v3.4S, v25.4S                         // ..................*......................................
        add v22.4S, v7.4S, v22.4S                         // ...................*.....................................
        mls v16.4S, v19.4S, v28.4S                        // ....................*....................................
        add v3.4S, v22.4S, v23.4S                         // .....................*...................................
        mls v17.4S, v6.4S, v28.4S                         // ......................*..................................
        sqrdmulh v27.4S, v3.4S, v20.4S                    // ........................*................................
        mul v5.4S, v3.4S, v5.4S                           // ..........................*..............................
        add v7.4S, v16.4S, v17.4S                         // ...........................*.............................
        add v0.4S, v7.4S, v23.4S                          // .............................*...........................
        mls v5.4S, v27.4S, v28.4S                         // .............................*...........................
        add v18.4S, v3.4S, v0.4S                          // ...............................*.........................
        sqrdmulh v7.4S, v0.4S, v1.4S                      // ...............................*.........................
        sub v6.4S, v3.4S, v0.4S                           // ................................*........................
        mul v16.4S, v0.4S, v2.4S                          // .................................*.......................
        sqrdmulh v3.4S, v6.4S, v21.4S                     // ...................................*.....................
        mls v16.4S, v7.4S, v28.4S                         // .....................................*...................
        mul v19.4S, v6.4S, v4.4S                          // .......................................*.................
        mls v19.4S, v3.4S, v28.4S                         // .........................................*...............
        srshr v3.4S, v18.4S, #28                          // .........................................*...............
        add v20.4S, v5.4S, v16.4S                         // ..........................................*..............
        mls v18.4S, v3.4S, v28.4S                         // ...........................................*.............
        sub v3.4S, v5.4S, v16.4S                          // ...........................................*.............
        srshr v0.4S, v20.4S, #28                          // ............................................*............
        sqrdmulh v16.4S, v3.4S, v21.4S                    // .............................................*...........
        mul v21.4S, v3.4S, v4.4S                          // ...............................................*.........
        mls v20.4S, v0.4S, v28.4S                         // .................................................*.......
        mls v21.4S, v16.4S, v28.4S                        // ...................................................*.....
        st4 {v18.4S, v19.4S, v20.4S, v21.4S}, [x6]        // ........................................................* // @slothy:writes=["ntt_x6_0", "ntt_x6_16", "ntt_x6_32", "ntt_x6_48"]

                                                                                    // ------------------- cycle (expected) ------------------->
                                                                                    // 0                        25                       50
                                                                                    // |------------------------|------------------------|------
        // ldr q<input_1>, [x5]                                                     // *........................................................
        // ldr q<input_2>, [x5, #16]                                                // *........................................................
        // uzp1 v<uzp1_3>.4s, v<input_1>.4s, v<input_2>.4s                          // ....*....................................................
        // eor v<eor_4>.16b, v<uzp1_3>.16b, v26.16b                                 // ......*..................................................
        // uzp2 v<uzp2_5>.4s, v<input_1>.4s, v<input_2>.4s                          // ....*....................................................
        // eor v<eor_6>.16b, v<uzp2_5>.16b, v26.16b                                 // ......*..................................................
        // srshr v<reduce_quotient_7>.4s, v<eor_4>.4s, #28                          // ........*................................................
        // mls v<eor_4>.4s, v<reduce_quotient_7>.4s, v28.4s                         // ..........*..............................................
        // mul v<mul_8>.4s, v<eor_6>.4s, v25.4s                                     // ............*............................................
        // sqrdmulh v<sqrdmulh_9>.4s, v<eor_6>.4s, v24.4s                           // ........*................................................
        // mls v<mul_8>.4s, v<sqrdmulh_9>.4s, v28.4s                                // ..............*..........................................
        // add v<add_10>.4s, v<eor_4>.4s, v<mul_8>.4s                               // ...................*.....................................
        // add v<add_11>.4s, v<add_10>.4s, v23.4s                                   // .....................*...................................
        // ldr q<input_12>, [x5, #4096]                                             // .*.......................................................
        // ldr q<input_13>, [x5, #4112]                                             // .*.......................................................
        // uzp1 v<uzp1_14>.4s, v<input_12>.4s, v<input_13>.4s                       // .....*...................................................
        // eor v<eor_15>.16b, v<uzp1_14>.16b, v26.16b                               // .......*.................................................
        // uzp2 v<uzp2_16>.4s, v<input_12>.4s, v<input_13>.4s                       // .....*...................................................
        // eor v<eor_17>.16b, v<uzp2_16>.16b, v26.16b                               // .......*.................................................
        // srshr v<reduce_quotient_18>.4s, v<eor_15>.4s, #28                        // .........*...............................................
        // mls v<eor_15>.4s, v<reduce_quotient_18>.4s, v28.4s                       // ....................*....................................
        // mul v<mul_19>.4s, v<eor_17>.4s, v25.4s                                   // ..................*......................................
        // sqrdmulh v<sqrdmulh_20>.4s, v<eor_17>.4s, v24.4s                         // ................*........................................
        // mls v<mul_19>.4s, v<sqrdmulh_20>.4s, v28.4s                              // ......................*..................................
        // add v<add_21>.4s, v<eor_15>.4s, v<mul_19>.4s                             // ...........................*.............................
        // add v<add_22>.4s, v<add_21>.4s, v23.4s                                   // .............................*...........................
        // ldp q<load_lo_23>, q<load_hi_24>, [x7, #0]                               // ..*......................................................
        // ldp q<load_lo_25>, q<load_hi_26>, [x7, #32]                              // ...*.....................................................
        // ldp q<load_lo_27>, q<load_hi_28>, [x7, #64]                              // ....*....................................................
        // mul v<mul_29>.4s, v<add_11>.4s, v<load_lo_23>.4s                         // ..........................*..............................
        // sqrdmulh v<sqrdmulh_30>.4s, v<add_11>.4s, v<load_hi_24>.4s               // ........................*................................
        // mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s                              // .............................*...........................
        // mul v<mul_31>.4s, v<add_22>.4s, v<load_lo_25>.4s                         // .................................*.......................
        // sqrdmulh v<sqrdmulh_32>.4s, v<add_22>.4s, v<load_hi_26>.4s               // ...............................*.........................
        // mls v<mul_31>.4s, v<sqrdmulh_32>.4s, v28.4s                              // .....................................*...................
        // add v<add_33>.4s, v<add_11>.4s, v<add_22>.4s                             // ...............................*.........................
        // sub v<sub_34>.4s, v<add_11>.4s, v<add_22>.4s                             // ................................*........................
        // mul v<mul_35>.4s, v<sub_34>.4s, v<load_lo_27>.4s                         // .......................................*.................
        // sqrdmulh v<sqrdmulh_36>.4s, v<sub_34>.4s, v<load_hi_28>.4s               // ...................................*.....................
        // mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s                              // .........................................*...............
        // add v<add_37>.4s, v<mul_29>.4s, v<mul_31>.4s                             // ..........................................*..............
        // sub v<sub_38>.4s, v<mul_29>.4s, v<mul_31>.4s                             // ...........................................*.............
        // mul v<mul_39>.4s, v<sub_38>.4s, v<load_lo_27>.4s                         // ...............................................*.........
        // sqrdmulh v<sqrdmulh_40>.4s, v<sub_38>.4s, v<load_hi_28>.4s               // .............................................*...........
        // mls v<mul_39>.4s, v<sqrdmulh_40>.4s, v28.4s                              // ...................................................*.....
        // srshr v<reduce_quotient_41>.4s, v<add_33>.4s, #28                        // .........................................*...............
        // mls v<add_33>.4s, v<reduce_quotient_41>.4s, v28.4s                       // ...........................................*.............
        // srshr v<reduce_quotient_42>.4s, v<add_37>.4s, #28                        // ............................................*............
        // mls v<add_37>.4s, v<reduce_quotient_42>.4s, v28.4s                       // .................................................*.......
        // st4 {v<add_33>.4s, v<mul_35>.4s, v<add_37>.4s, v<mul_39>.4s}, [x6]       // ........................................................*

        slothy_zone1_end:
    add x5, x5, #32
    add x6, x6, #64
    add x7, x7, #96
    subs x9, x9, #4
    b.ne .Lwntt_partition1
    ret
.Lwntt_join_fused:

    // Return to natural coefficient order while performing the final two inverse layers.
        slothy_zone2_begin:
                                                      // Instructions:    34
                                                      // Expected cycles: 48
                                                      // Expected IPC:    0.71
                                                      //
                                                      // Cycle bound:     48.0
                                                      // IPC bound:       0.71
                                                      //
                                                      // Wall time:     0.19s
                                                      // User time:     0.19s
                                                      //
                                                      // -------------- cycle (expected) --------------->
                                                      // 0                        25
                                                      // |------------------------|----------------------
        ldp q6, q0, [x7, #64]                         // *...............................................
        ld4 {v2.4S, v3.4S, v4.4S, v5.4S}, [x5]        // .*.............................................. // @slothy:reads=["ntt_x5_0", "ntt_x5_16", "ntt_x5_32", "ntt_x5_48"]
        ldp q18, q22, [x7, #0]                        // .....*..........................................
        sqrdmulh v16.4S, v3.4S, v0.4S                 // .....*..........................................
        ldp q21, q20, [x7, #32]                       // ......*.........................................
        mul v1.4S, v3.4S, v6.4S                       // .......*........................................
        sqrdmulh v7.4S, v5.4S, v0.4S                  // .........*......................................
        mls v1.4S, v16.4S, v28.4S                     // ...........*....................................
        mul v17.4S, v5.4S, v6.4S                      // .............*..................................
        mls v17.4S, v7.4S, v28.4S                     // ...............*................................
        add v0.4S, v2.4S, v1.4S                       // ................*...............................
        sub v5.4S, v2.4S, v1.4S                       // .................*..............................
        mul v16.4S, v0.4S, v30.4S                     // ..................*.............................
        add v7.4S, v4.4S, v17.4S                      // ....................*...........................
        sqrdmulh v3.4S, v0.4S, v31.4S                 // ....................*...........................
        sub v19.4S, v4.4S, v17.4S                     // .....................*..........................
        mul v17.4S, v5.4S, v30.4S                     // ......................*.........................
        sqrdmulh v4.4S, v5.4S, v31.4S                 // ........................*.......................
        mls v16.4S, v3.4S, v28.4S                     // ..........................*.....................
        mul v5.4S, v19.4S, v21.4S                     // ............................*...................
        mls v17.4S, v4.4S, v28.4S                     // ..............................*.................
        sqrdmulh v21.4S, v19.4S, v20.4S               // ................................*...............
        sqrdmulh v6.4S, v7.4S, v22.4S                 // ..................................*.............
        mul v0.4S, v7.4S, v18.4S                      // ....................................*...........
        mls v5.4S, v21.4S, v28.4S                     // ......................................*.........
        mls v0.4S, v6.4S, v28.4S                      // ........................................*.......
        add v1.4S, v17.4S, v5.4S                      // ...........................................*....
        sub v2.4S, v17.4S, v5.4S                      // ...........................................*....
        add v19.4S, v16.4S, v0.4S                     // .............................................*..
        sub v20.4S, v16.4S, v0.4S                     // .............................................*..
        str q1, [x8, #2048]                           // .............................................*.. // @slothy:writes=["ntt_x8_2048"]
        str q2, [x8, #6144]                           // .............................................*.. // @slothy:writes=["ntt_x8_6144"]
        str q19, [x8]                                 // ...............................................* // @slothy:writes=["ntt_x8_0"]
        str q20, [x8, #4096]                          // ...............................................* // @slothy:writes=["ntt_x8_4096"]

                                                                                                    // -------------- cycle (expected) --------------->
                                                                                                    // 0                        25
                                                                                                    // |------------------------|----------------------
        // ld4 {v<quadrant_1>.4s, v<quadrant_2>.4s, v<quadrant_3>.4s, v<quadrant_4>.4s}, [x5]       // .*..............................................
        // ldp q<load_lo_5>, q<load_hi_6>, [x7, #0]                                                 // .....*..........................................
        // ldp q<load_lo_7>, q<load_hi_8>, [x7, #32]                                                // ......*.........................................
        // ldp q<load_lo_9>, q<load_hi_10>, [x7, #64]                                               // *...............................................
        // mul v<mul_11>.4s, v<quadrant_2>.4s, v<load_lo_9>.4s                                      // .......*........................................
        // sqrdmulh v<sqrdmulh_12>.4s, v<quadrant_2>.4s, v<load_hi_10>.4s                           // .....*..........................................
        // mls v<mul_11>.4s, v<sqrdmulh_12>.4s, v28.4s                                              // ...........*....................................
        // add v<add_13>.4s, v<quadrant_1>.4s, v<mul_11>.4s                                         // ................*...............................
        // sub v<sub_14>.4s, v<quadrant_1>.4s, v<mul_11>.4s                                         // .................*..............................
        // mul v<mul_15>.4s, v<quadrant_4>.4s, v<load_lo_9>.4s                                      // .............*..................................
        // sqrdmulh v<sqrdmulh_16>.4s, v<quadrant_4>.4s, v<load_hi_10>.4s                           // .........*......................................
        // mls v<mul_15>.4s, v<sqrdmulh_16>.4s, v28.4s                                              // ...............*................................
        // add v<add_17>.4s, v<quadrant_3>.4s, v<mul_15>.4s                                         // ....................*...........................
        // sub v<sub_18>.4s, v<quadrant_3>.4s, v<mul_15>.4s                                         // .....................*..........................
        // mul v<mul_19>.4s, v<add_13>.4s, v30.4s                                                   // ..................*.............................
        // sqrdmulh v<sqrdmulh_20>.4s, v<add_13>.4s, v31.4s                                         // ....................*...........................
        // mls v<mul_19>.4s, v<sqrdmulh_20>.4s, v28.4s                                              // ..........................*.....................
        // mul v<mul_21>.4s, v<sub_14>.4s, v30.4s                                                   // ......................*.........................
        // sqrdmulh v<sqrdmulh_22>.4s, v<sub_14>.4s, v31.4s                                         // ........................*.......................
        // mls v<mul_21>.4s, v<sqrdmulh_22>.4s, v28.4s                                              // ..............................*.................
        // mul v<mul_23>.4s, v<add_17>.4s, v<load_lo_5>.4s                                          // ....................................*...........
        // sqrdmulh v<sqrdmulh_24>.4s, v<add_17>.4s, v<load_hi_6>.4s                                // ..................................*.............
        // mls v<mul_23>.4s, v<sqrdmulh_24>.4s, v28.4s                                              // ........................................*.......
        // add v<add_25>.4s, v<mul_19>.4s, v<mul_23>.4s                                             // .............................................*..
        // sub v<sub_26>.4s, v<mul_19>.4s, v<mul_23>.4s                                             // .............................................*..
        // mul v<mul_27>.4s, v<sub_18>.4s, v<load_lo_7>.4s                                          // ............................*...................
        // sqrdmulh v<sqrdmulh_28>.4s, v<sub_18>.4s, v<load_hi_8>.4s                                // ................................*...............
        // mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s                                              // ......................................*.........
        // add v<add_29>.4s, v<mul_21>.4s, v<mul_27>.4s                                             // ...........................................*....
        // sub v<sub_30>.4s, v<mul_21>.4s, v<mul_27>.4s                                             // ...........................................*....
        // str q<add_25>, [x8]                                                                      // ...............................................*
        // str q<add_29>, [x8, #2048]                                                               // .............................................*..
        // str q<sub_26>, [x8, #4096]                                                               // ...............................................*
        // str q<sub_30>, [x8, #6144]                                                               // .............................................*..

        slothy_zone2_end:
    add x5, x5, #64
    add x8, x8, #16
    add x7, x7, #96
    subs x9, x9, #4
    b.ne .Lwntt_join_fused
    ret
.Lwntt_forward_twin:
    mov x12, x7
.Lwntt_forward_twin_group:
    add x8, x5, x6
    mov x10, x6
    add x6, x11, x6
    mov x7, x12

    // Share the twiddles across A and B and reduce each leading unit product.
        slothy_zone3_begin:
                                              // Instructions:    119
                                              // Expected cycles: 29
                                              // Expected IPC:    4.10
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
        stp w23, w21, [x5, #56]               // ..............*............... // @slothy:writes=["ntt_x5_56", "ntt_x5_60"]
        ldr q1, [x11, #16]                    // ..............*............... // @slothy:reads=["ntt_x11_16"]
        stp w19, w20, [x8, #56]               // ..............*............... // @slothy:writes=["ntt_x8_56", "ntt_x8_60"]
        ldr q2, [x6, #16]                     // ...............*.............. // @slothy:reads=["ntt_x6_16"]
        ldp w19, w20, [x11, #48]              // ...............*.............. // @slothy:reads=["ntt_x11_48", "ntt_x11_52"]
        ldp w21, w22, [x6, #48]               // ...............*.............. // @slothy:reads=["ntt_x6_48", "ntt_x6_52"]
        add v3.4S, v1.4S, v2.4S               // ...............*..............
        sub v1.4S, v1.4S, v2.4S               // ................*.............
        add w23, w19, w21                     // ................*.............
        mul v2.4S, v1.4S, v0.S[2]             // ................*.............
        sub w19, w19, w21                     // ................*.............
        str q3, [x11, #16]                    // .................*............ // @slothy:writes=["ntt_x11_16"]
        smaddl x21, w19, w17, x13             // .................*............
        sqrdmulh v0.4S, v1.4S, v0.S[3]        // .................*............
        mul w19, w19, w16                     // .................*............
        asr x21, x21, #31                     // ..................*...........
        msub w19, w21, w14, w19               // ..................*...........
        mls v2.4S, v0.4S, v28.4S              // ..................*...........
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
        smaddl x17, w20, w17, x13             // ...........................*..
        mul v2.4S, v1.4S, v0.S[0]             // ...........................*..
        mul w16, w20, w16                     // ...........................*..
        sqrdmulh v0.4S, v1.4S, v0.S[1]        // ...........................*..
        asr x17, x17, #31                     // ............................*.
        mls v2.4S, v0.4S, v28.4S              // ............................*.
        msub w16, w17, w14, w16               // ............................*.
        str q3, [x11, #32]                    // ............................*. // @slothy:writes=["ntt_x11_32"]
        stp w23, w21, [x11, #56]              // .............................* // @slothy:writes=["ntt_x11_56", "ntt_x11_60"]
        str q2, [x6, #32]                     // .............................* // @slothy:writes=["ntt_x6_32"]
        stp w19, w16, [x6, #56]               // .............................* // @slothy:writes=["ntt_x6_56", "ntt_x6_60"]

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
        // smaddl x21, w19, w17, x13           // ..*............................
        // sub v1.4S, v1.4S, v2.4S             // ..*............................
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
        // stp w19, w20, [x8, #56]             // ..............*................
        // ldr q2, [x6, #16]                   // ...............*...............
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
        // mls v2.4S, v0.4S, v28.4S            // ..................*............
        // asr x21, x21, #31                   // ..................*............
        // str q3, [x11, #16]                  // .................*.............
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
        // mul w16, w20, w16                   // ...........................*...
        // sqrdmulh v0.4S, v1.4S, v0.S[1]      // ...........................*...
        // asr x17, x17, #31                   // ............................*..
        // mls v2.4S, v0.4S, v28.4S            // ............................*..
        // msub w16, w17, w14, w16             // ............................*..
        // str q3, [x11, #32]                  // ............................*..
        // stp w23, w21, [x11, #56]            // .............................*.
        // str q2, [x6, #32]                   // .............................*.
        // stp w19, w16, [x6, #56]             // .............................*.

        slothy_zone3_end:
    add x5, x5, #64
    add x8, x8, #64
    add x11, x11, #64
    add x6, x6, #64
    add x7, x7, #32
    subs x10, x10, #64
    cbz x10, .Lwntt_forward_twin_next
.Lwntt_forward_twin_loop:

    // Advance the two mixed forward tiles through the same public group.
        slothy_zone4_begin:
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
        msub w20, w22, w14, w20               // ..............*...............
        str q3, [x5, #16]                     // ..............*............... // @slothy:writes=["ntt_x5_16"]
        stp w23, w21, [x5, #56]               // ..............*............... // @slothy:writes=["ntt_x5_56", "ntt_x5_60"]
        str q2, [x8, #16]                     // ..............*............... // @slothy:writes=["ntt_x8_16"]
        stp w19, w20, [x8, #56]               // ...............*.............. // @slothy:writes=["ntt_x8_56", "ntt_x8_60"]
        ldr q1, [x11, #16]                    // ...............*.............. // @slothy:reads=["ntt_x11_16"]
        ldr q2, [x6, #16]                     // ...............*.............. // @slothy:reads=["ntt_x6_16"]
        ldp w21, w22, [x6, #48]               // ...............*.............. // @slothy:reads=["ntt_x6_48", "ntt_x6_52"]
        ldp w19, w20, [x11, #48]              // ................*............. // @slothy:reads=["ntt_x11_48", "ntt_x11_52"]
        add v3.4S, v1.4S, v2.4S               // ................*.............
        sub v1.4S, v1.4S, v2.4S               // ................*.............
        add w23, w19, w21                     // ................*.............
        sub w19, w19, w21                     // .................*............
        smaddl x21, w19, w17, x13             // .................*............
        mul v2.4S, v1.4S, v0.S[2]             // .................*............
        str q3, [x11, #16]                    // .................*............ // @slothy:writes=["ntt_x11_16"]
        mul w19, w19, w16                     // ..................*...........
        asr x21, x21, #31                     // ..................*...........
        sqrdmulh v0.4S, v1.4S, v0.S[3]        // ..................*...........
        msub w19, w21, w14, w19               // ..................*...........
        mls v2.4S, v0.4S, v28.4S              // ...................*..........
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
        mul v2.4S, v1.4S, v0.S[0]             // ...........................*..
        mul w16, w20, w16                     // ............................*.
        sqrdmulh v0.4S, v1.4S, v0.S[1]        // ............................*.
        asr x17, x17, #31                     // ............................*.
        mls v2.4S, v0.4S, v28.4S              // ............................*.
        msub w16, w17, w14, w16               // .............................*
        str q3, [x11, #32]                    // .............................* // @slothy:writes=["ntt_x11_32"]
        stp w23, w21, [x11, #56]              // .............................* // @slothy:writes=["ntt_x11_56", "ntt_x11_60"]
        str q2, [x6, #32]                     // .............................* // @slothy:writes=["ntt_x6_32"]
        stp w19, w16, [x6, #56]               // ..............................* // @slothy:writes=["ntt_x6_56", "ntt_x6_60"]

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
        // str q2, [x8, #16]                   // ..............*................
        // stp w19, w20, [x8, #56]             // ...............*...............
        // ldr q1, [x11, #16]                  // ...............*...............
        // ldp w19, w20, [x11, #48]            // ................*..............
        // ldr q2, [x6, #16]                   // ...............*...............
        // ldp w21, w22, [x6, #48]             // ...............*...............
        // add v3.4S, v1.4S, v2.4S             // ................*..............
        // add w23, w19, w21                   // ................*..............
        // sub w19, w19, w21                   // .................*.............
        // sub v1.4S, v1.4S, v2.4S             // ................*..............
        // smaddl x21, w19, w17, x13           // .................*.............
        // mul v2.4S, v1.4S, v0.S[2]           // .................*.............
        // mul w19, w19, w16                   // ..................*............
        // sqrdmulh v0.4S, v1.4S, v0.S[3]      // ..................*............
        // asr x21, x21, #31                   // ..................*............
        // mls v2.4S, v0.4S, v28.4S            // ...................*...........
        // msub w19, w21, w14, w19             // ..................*............
        // str q3, [x11, #16]                  // .................*.............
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
        // mul v2.4S, v1.4S, v0.S[0]           // ...........................*...
        // mul w16, w20, w16                   // ............................*..
        // sqrdmulh v0.4S, v1.4S, v0.S[1]      // ............................*..
        // asr x17, x17, #31                   // ............................*..
        // mls v2.4S, v0.4S, v28.4S            // ............................*..
        // msub w16, w17, w14, w16             // .............................*.
        // str q3, [x11, #32]                  // .............................*.
        // stp w23, w21, [x11, #56]            // .............................*.
        // str q2, [x6, #32]                   // .............................*.
        // stp w19, w16, [x6, #56]             // ..............................*

        slothy_zone4_end:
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
        slothy_zone5_begin:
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
        asr w22, w22, #28                     // ..................*...................
        msub w22, w22, w14, w23               // ..................*...................
        str q2, [x8, #16]                     // ..................*................... // @slothy:writes=["ntt_x8_16"]
        stp w21, w22, [x5, #56]               // ..................*................... // @slothy:writes=["ntt_x5_56", "ntt_x5_60"]
        ldr q1, [x11, #16]                    // ...................*.................. // @slothy:reads=["ntt_x11_16"]
        stp w19, w20, [x8, #56]               // ...................*.................. // @slothy:writes=["ntt_x8_56", "ntt_x8_60"]
        ldr q2, [x6, #16]                     // ...................*.................. // @slothy:reads=["ntt_x6_16"]
        ldp w21, w22, [x6, #48]               // ...................*.................. // @slothy:reads=["ntt_x6_48", "ntt_x6_52"]
        ldp w19, w20, [x11, #48]              // ....................*................. // @slothy:reads=["ntt_x11_48", "ntt_x11_52"]
        add v3.4S, v1.4S, v2.4S               // ....................*.................
        sub v1.4S, v1.4S, v2.4S               // ....................*.................
        add w23, w19, w21                     // ....................*.................
        sub w19, w19, w21                     // .....................*................
        mul v2.4S, v1.4S, v0.S[2]             // .....................*................
        smaddl x21, w19, w17, x13             // .....................*................
        mul w19, w19, w16                     // .....................*................
        sqrdmulh v0.4S, v1.4S, v0.S[3]        // ......................*...............
        asr x21, x21, #31                     // ......................*...............
        msub w19, w21, w14, w19               // ......................*...............
        add w21, w23, w15                     // ......................*...............
        asr w21, w21, #28                     // .......................*..............
        msub w21, w21, w14, w23               // .......................*..............
        mls v2.4S, v0.4S, v28.4S              // .......................*..............
        srshr v0.4S, v3.4S, #28               // .......................*..............
        mls v3.4S, v0.4S, v28.4S              // ........................*.............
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
        mul w16, w20, w16                     // ...................................*..
        sqrdmulh v0.4S, v1.4S, v0.S[1]        // ...................................*..
        asr x17, x17, #31                     // ...................................*..
        mls v2.4S, v0.4S, v28.4S              // ....................................*.
        msub w16, w17, w14, w16               // ....................................*.
        srshr v0.4S, v3.4S, #28               // ....................................*.
        add w17, w23, w15                     // ....................................*.
        asr w17, w17, #28                     // .....................................*
        mls v3.4S, v0.4S, v28.4S              // .....................................*
        msub w17, w17, w14, w23               // .....................................*
        str q3, [x11, #32]                    // .....................................* // @slothy:writes=["ntt_x11_32"]
        stp w21, w17, [x11, #56]              // ......................................* // @slothy:writes=["ntt_x11_56", "ntt_x11_60"]
        str q2, [x6, #32]                     // ......................................* // @slothy:writes=["ntt_x6_32"]
        stp w19, w16, [x6, #56]               // ......................................* // @slothy:writes=["ntt_x6_56", "ntt_x6_60"]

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
        // msub w22, w22, w14, w23             // ..................*....................
        // str q2, [x8, #16]                   // ..................*....................
        // stp w21, w22, [x5, #56]             // ..................*....................
        // ldr q1, [x11, #16]                  // ...................*...................
        // stp w19, w20, [x8, #56]             // ...................*...................
        // ldr q2, [x6, #16]                   // ...................*...................
        // ldp w19, w20, [x11, #48]            // ....................*..................
        // ldp w21, w22, [x6, #48]             // ...................*...................
        // add v3.4S, v1.4S, v2.4S             // ....................*..................
        // add w23, w19, w21                   // ....................*..................
        // sub v1.4S, v1.4S, v2.4S             // ....................*..................
        // sub w19, w19, w21                   // .....................*.................
        // mul v2.4S, v1.4S, v0.S[2]           // .....................*.................
        // smaddl x21, w19, w17, x13           // .....................*.................
        // mul w19, w19, w16                   // .....................*.................
        // sqrdmulh v0.4S, v1.4S, v0.S[3]      // ......................*................
        // asr x21, x21, #31                   // ......................*................
        // mls v2.4S, v0.4S, v28.4S            // .......................*...............
        // msub w19, w21, w14, w19             // ......................*................
        // srshr v0.4S, v3.4S, #28             // .......................*...............
        // add w21, w23, w15                   // ......................*................
        // asr w21, w21, #28                   // .......................*...............
        // mls v3.4S, v0.4S, v28.4S            // ........................*..............
        // msub w21, w21, w14, w23             // .......................*...............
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
        // srshr v0.4S, v3.4S, #28             // ....................................*..
        // add w17, w23, w15                   // ....................................*..
        // asr w17, w17, #28                   // .....................................*.
        // mls v3.4S, v0.4S, v28.4S            // .....................................*.
        // msub w17, w17, w14, w23             // .....................................*.
        // str q3, [x11, #32]                  // .....................................*.
        // stp w21, w17, [x11, #56]            // ......................................*
        // str q2, [x6, #32]                   // ......................................*
        // stp w19, w16, [x6, #56]             // ......................................*

        slothy_zone5_end:
    add x5, x5, #64
    add x8, x8, #64
    add x11, x11, #64
    add x6, x6, #64
    add x7, x7, #32
    subs x10, x10, #64
    cbz x10, .Lwntt_forward_twin_reduced_next
.Lwntt_forward_twin_reduced_loop:

    // Advance the two mixed forward tiles through the same public group.
        slothy_zone6_begin:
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
        add w23, w19, w21                     // ..*....................................
        sub w19, w19, w21                     // ..*....................................
        mul v2.4S, v1.4S, v0.S[0]             // ..*....................................
        smaddl x21, w19, w17, x13             // ..*....................................
        mul w19, w19, w16                     // ...*...................................
        sqrdmulh v1.4S, v1.4S, v0.S[1]        // ...*...................................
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
        asr w22, w22, #28                     // ..................*....................
        msub w22, w22, w14, w23               // ..................*....................
        str q3, [x5, #16]                     // ..................*.................... // @slothy:writes=["ntt_x5_16"]
        stp w21, w22, [x5, #56]               // ...................*................... // @slothy:writes=["ntt_x5_56", "ntt_x5_60"]
        str q2, [x8, #16]                     // ...................*................... // @slothy:writes=["ntt_x8_16"]
        stp w19, w20, [x8, #56]               // ...................*................... // @slothy:writes=["ntt_x8_56", "ntt_x8_60"]
        ldr q1, [x11, #16]                    // ...................*................... // @slothy:reads=["ntt_x11_16"]
        ldr q2, [x6, #16]                     // ....................*.................. // @slothy:reads=["ntt_x6_16"]
        ldp w19, w20, [x11, #48]              // ....................*.................. // @slothy:reads=["ntt_x11_48", "ntt_x11_52"]
        ldp w21, w22, [x6, #48]               // ....................*.................. // @slothy:reads=["ntt_x6_48", "ntt_x6_52"]
        add v3.4S, v1.4S, v2.4S               // ....................*..................
        sub v1.4S, v1.4S, v2.4S               // .....................*.................
        add w23, w19, w21                     // .....................*.................
        sub w19, w19, w21                     // .....................*.................
        mul v2.4S, v1.4S, v0.S[2]             // .....................*.................
        smaddl x21, w19, w17, x13             // ......................*................
        mul w19, w19, w16                     // ......................*................
        sqrdmulh v0.4S, v1.4S, v0.S[3]        // ......................*................
        asr x21, x21, #31                     // ......................*................
        msub w19, w21, w14, w19               // .......................*...............
        add w21, w23, w15                     // .......................*...............
        asr w21, w21, #28                     // .......................*...............
        msub w21, w21, w14, w23               // .......................*...............
        mls v2.4S, v0.4S, v28.4S              // ........................*..............
        srshr v0.4S, v3.4S, #28               // ........................*..............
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
        sqrdmulh v0.4S, v1.4S, v0.S[1]        // ....................................*..
        asr x17, x17, #31                     // ....................................*..
        mls v2.4S, v0.4S, v28.4S              // ....................................*..
        msub w16, w17, w14, w16               // ....................................*..
        add w17, w23, w15                     // .....................................*.
        srshr v0.4S, v3.4S, #28               // .....................................*.
        asr w17, w17, #28                     // .....................................*.
        mls v3.4S, v0.4S, v28.4S              // .....................................*.
        msub w17, w17, w14, w23               // ......................................*
        str q3, [x11, #32]                    // ......................................* // @slothy:writes=["ntt_x11_32"]
        stp w21, w17, [x11, #56]              // ......................................* // @slothy:writes=["ntt_x11_56", "ntt_x11_60"]
        str q2, [x6, #32]                     // ......................................* // @slothy:writes=["ntt_x6_32"]
        stp w19, w16, [x6, #56]               // .......................................* // @slothy:writes=["ntt_x6_56", "ntt_x6_60"]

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
        // msub w22, w22, w14, w23             // ..................*.....................
        // str q3, [x5, #16]                   // ..................*.....................
        // stp w21, w22, [x5, #56]             // ...................*....................
        // str q2, [x8, #16]                   // ...................*....................
        // stp w19, w20, [x8, #56]             // ...................*....................
        // ldr q1, [x11, #16]                  // ...................*....................
        // ldp w19, w20, [x11, #48]            // ....................*...................
        // ldp w21, w22, [x6, #48]             // ....................*...................
        // ldr q2, [x6, #16]                   // ....................*...................
        // add w23, w19, w21                   // .....................*..................
        // add v3.4S, v1.4S, v2.4S             // ....................*...................
        // sub w19, w19, w21                   // .....................*..................
        // sub v1.4S, v1.4S, v2.4S             // .....................*..................
        // smaddl x21, w19, w17, x13           // ......................*.................
        // mul w19, w19, w16                   // ......................*.................
        // mul v2.4S, v1.4S, v0.S[2]           // .....................*..................
        // asr x21, x21, #31                   // ......................*.................
        // sqrdmulh v0.4S, v1.4S, v0.S[3]      // ......................*.................
        // msub w19, w21, w14, w19             // .......................*................
        // mls v2.4S, v0.4S, v28.4S            // ........................*...............
        // add w21, w23, w15                   // .......................*................
        // srshr v0.4S, v3.4S, #28             // ........................*...............
        // asr w21, w21, #28                   // .......................*................
        // msub w21, w21, w14, w23             // .......................*................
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
        // mls v2.4S, v0.4S, v28.4S            // ....................................*...
        // msub w16, w17, w14, w16             // ....................................*...
        // add w17, w23, w15                   // .....................................*..
        // srshr v0.4S, v3.4S, #28             // .....................................*..
        // asr w17, w17, #28                   // .....................................*..
        // mls v3.4S, v0.4S, v28.4S            // .....................................*..
        // msub w17, w17, w14, w23             // ......................................*.
        // str q3, [x11, #32]                  // ......................................*.
        // stp w21, w17, [x11, #56]            // ......................................*.
        // str q2, [x6, #32]                   // ......................................*.
        // stp w19, w16, [x6, #56]             // .......................................*

        slothy_zone6_end:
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
        slothy_zone7_begin:
                                               // Instructions:    61
                                               // Expected cycles: 24
                                               // Expected IPC:    2.54
                                               //
                                               // Cycle bound:     24.0
                                               // IPC bound:       2.54
                                               //
                                               // Wall time:     0.70s
                                               // User time:     0.70s
                                               //
                                               // ----- cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|----
        ldr q6, [x8, #32]                      // *............................. // @slothy:reads=["ntt_x8_32"]
        ldr q22, [x7, #16]                     // *............................. // @slothy:reads=["ntt_x7_16"]
        ldp w27, w17, [x8, #48]                // .*............................ // @slothy:reads=["ntt_x8_48", "ntt_x8_52"]
        ldp w25, w26, [x7, #24]                // .*............................ // @slothy:reads=["ntt_x7_24", "ntt_x7_28"]
        ldr q21, [x8]                          // ..*........................... // @slothy:reads=["ntt_x8_0"]
        ldr q20, [x5, #32]                     // ...*.......................... // @slothy:reads=["ntt_x5_32"]
        mul v18.4S, v6.4S, v22.S[0]            // ....*.........................
        ldr q2, [x8, #16]                      // ....*......................... // @slothy:reads=["ntt_x8_16"]
        ldr q1, [x7]                           // .....*........................ // @slothy:reads=["ntt_x7_0"]
        smaddl x28, w27, w26, x13              // .....*........................
        mul w23, w27, w25                      // ......*.......................
        ldp w24, w27, [x5, #48]                // ......*....................... // @slothy:reads=["ntt_x5_48", "ntt_x5_52"]
        sqrdmulh v3.4S, v6.4S, v22.S[1]        // ......*.......................
        srshr v17.4S, v21.4S, #28              // ......*.......................
        mul w21, w17, w25                      // .......*......................
        ldr q19, [x5, #16]                     // .......*...................... // @slothy:reads=["ntt_x5_16"]
        asr x28, x28, #31                      // .......*......................
        msub w23, w28, w14, w23                // ........*.....................
        mls v21.4S, v17.4S, v28.4S             // ........*.....................
        ldr q27, [x5]                          // ........*..................... // @slothy:reads=["ntt_x5_0"]
        smaddl x22, w17, w26, x13              // .........*....................
        sub w17, w24, w23                      // ..........*...................
        add w28, w24, w23                      // ..........*...................
        ldp w23, w16, [x8, #56]                // ..........*................... // @slothy:reads=["ntt_x8_56", "ntt_x8_60"]
        sqrdmulh v7.4S, v2.4S, v1.S[3]         // ..........*...................
        asr x22, x22, #31                      // ...........*..................
        mls v18.4S, v3.4S, v28.4S              // ............*.................
        msub w21, w22, w14, w21                // ............*.................
        add v0.4S, v27.4S, v21.4S              // .............*................
        sub v4.4S, v27.4S, v21.4S              // ..............*...............
        mul w20, w23, w25                      // ..............*...............
        mul v3.4S, v2.4S, v1.S[2]              // ..............*...............
        add w22, w27, w21                      // ..............*...............
        str q0, [x5]                           // ...............*.............. // @slothy:writes=["ntt_x5_0"]
        smaddl x24, w23, w26, x13              // ...............*..............
        sub w23, w27, w21                      // ...............*..............
        ldp w21, w19, [x5, #56]                // ...............*.............. // @slothy:reads=["ntt_x5_56", "ntt_x5_60"]
        str q4, [x8]                           // ................*............. // @slothy:writes=["ntt_x8_0"]
        mls v3.4S, v7.4S, v28.4S               // ................*.............
        smaddl x26, w16, w26, x13              // ................*.............
        stp w17, w23, [x8, #48]                // ................*............. // @slothy:writes=["ntt_x8_48", "ntt_x8_52"]
        asr x23, x24, #31                      // .................*............
        mul w24, w16, w25                      // .................*............
        stp w28, w22, [x5, #48]                // .................*............ // @slothy:writes=["ntt_x5_48", "ntt_x5_52"]
        sub v5.4S, v20.4S, v18.4S              // .................*............
        add v16.4S, v20.4S, v18.4S             // ..................*...........
        asr x17, x26, #31                      // ..................*...........
        msub w28, w23, w14, w20                // ..................*...........
        str q5, [x8, #32]                      // ...................*.......... // @slothy:writes=["ntt_x8_32"]
        msub w27, w17, w14, w24                // ...................*..........
        add w17, w21, w28                      // ....................*.........
        sub w23, w21, w28                      // ....................*.........
        str q16, [x5, #32]                     // ....................*......... // @slothy:writes=["ntt_x5_32"]
        add v7.4S, v19.4S, v3.4S               // .....................*........
        sub v2.4S, v19.4S, v3.4S               // .....................*........
        add w28, w19, w27                      // .....................*........
        sub w22, w19, w27                      // .....................*........
        stp w17, w28, [x5, #56]                // ......................*....... // @slothy:writes=["ntt_x5_56", "ntt_x5_60"]
        stp w23, w22, [x8, #56]                // ......................*....... // @slothy:writes=["ntt_x8_56", "ntt_x8_60"]
        str q7, [x5, #16]                      // .......................*...... // @slothy:writes=["ntt_x5_16"]
        str q2, [x8, #16]                      // .......................*...... // @slothy:writes=["ntt_x8_16"]

                                                                                        // ------ cycle (expected) ------>
                                                                                        // 0                        25
                                                                                        // |------------------------|-----
        // ldp w<column_word_20>, w<column_word_21>, [x7, #24]                          // .*.............................
        // ldr q<input_1>, [x7]                                                         // .....*.........................
        // ldp w<column_word_22>, w<column_word_23>, [x5, #48]                          // ......*........................
        // ldr q<input_2>, [x5]                                                         // ........*......................
        // ldp w<column_word_24>, w<column_word_25>, [x8, #48]                          // .*.............................
        // ldr q<input_3>, [x8]                                                         // ..*............................
        // smaddl x<rounded_product_26>, w<column_word_24>, w<column_word_21>, x13      // .....*.........................
        // srshr v<reduce_quotient_4>.4s, v<input_3>.4s, #28                            // ......*........................
        // mul w<mul_28>, w<column_word_24>, w<column_word_20>                          // ......*........................
        // mls v<input_3>.4s, v<reduce_quotient_4>.4s, v28.4s                           // ........*......................
        // asr x<quotient_27>, x<rounded_product_26>, #31                               // .......*.......................
        // msub w<msub_29>, w<quotient_27>, w14, w<mul_28>                              // ........*......................
        // add v<add_5>.4s, v<input_2>.4s, v<input_3>.4s                                // .............*.................
        // add w<add_30>, w<column_word_22>, w<msub_29>                                 // ..........*....................
        // sub v<sub_6>.4s, v<input_2>.4s, v<input_3>.4s                                // ..............*................
        // sub w<sub_31>, w<column_word_22>, w<msub_29>                                 // ..........*....................
        // str q<add_5>, [x5]                                                           // ...............*...............
        // smaddl x<rounded_product_32>, w<column_word_25>, w<column_word_21>, x13      // .........*.....................
        // str q<sub_6>, [x8]                                                           // ................*..............
        // mul w<mul_34>, w<column_word_25>, w<column_word_20>                          // .......*.......................
        // ldr q<input_7>, [x5, #16]                                                    // .......*.......................
        // asr x<quotient_33>, x<rounded_product_32>, #31                               // ...........*...................
        // ldr q<input_8>, [x8, #16]                                                    // ....*..........................
        // msub w<msub_35>, w<quotient_33>, w14, w<mul_34>                              // ............*..................
        // add w<add_36>, w<column_word_23>, w<msub_35>                                 // ..............*................
        // mul v<column_product_9>.4s, v<input_8>.4s, v<input_1>.s[2]                   // ..............*................
        // sub w<sub_37>, w<column_word_23>, w<msub_35>                                 // ...............*...............
        // sqrdmulh v<column_quotient_10>.4s, v<input_8>.4s, v<input_1>.s[3]            // ..........*....................
        // stp w<add_30>, w<add_36>, [x5, #48]                                          // .................*.............
        // mls v<column_product_9>.4s, v<column_quotient_10>.4s, v28.4s                 // ................*..............
        // stp w<sub_31>, w<sub_37>, [x8, #48]                                          // ................*..............
        // add v<add_11>.4s, v<input_7>.4s, v<column_product_9>.4s                      // .....................*.........
        // ldp w<column_word_38>, w<column_word_39>, [x5, #56]                          // ...............*...............
        // sub v<sub_12>.4s, v<input_7>.4s, v<column_product_9>.4s                      // .....................*.........
        // ldp w<column_word_40>, w<column_word_41>, [x8, #56]                          // ..........*....................
        // smaddl x<rounded_product_42>, w<column_word_40>, w<column_word_21>, x13      // ...............*...............
        // str q<add_11>, [x5, #16]                                                     // .......................*.......
        // mul w<mul_44>, w<column_word_40>, w<column_word_20>                          // ..............*................
        // str q<sub_12>, [x8, #16]                                                     // .......................*.......
        // asr x<quotient_43>, x<rounded_product_42>, #31                               // .................*.............
        // ldr q<input_13>, [x7, #16]                                                   // *..............................
        // msub w<msub_45>, w<quotient_43>, w14, w<mul_44>                              // ..................*............
        // ldr q<input_14>, [x5, #32]                                                   // ...*...........................
        // add w<add_46>, w<column_word_38>, w<msub_45>                                 // ....................*..........
        // ldr q<input_15>, [x8, #32]                                                   // *..............................
        // sub w<sub_47>, w<column_word_38>, w<msub_45>                                 // ....................*..........
        // mul v<column_product_16>.4s, v<input_15>.4s, v<input_13>.s[0]                // ....*..........................
        // smaddl x<rounded_product_48>, w<column_word_41>, w<column_word_21>, x13      // ................*..............
        // mul w<mul_50>, w<column_word_41>, w<column_word_20>                          // .................*.............
        // sqrdmulh v<column_quotient_17>.4s, v<input_15>.4s, v<input_13>.s[1]          // ......*........................
        // asr x<quotient_49>, x<rounded_product_48>, #31                               // ..................*............
        // mls v<column_product_16>.4s, v<column_quotient_17>.4s, v28.4s                // ............*..................
        // msub w<msub_51>, w<quotient_49>, w14, w<mul_50>                              // ...................*...........
        // add v<add_18>.4s, v<input_14>.4s, v<column_product_16>.4s                    // ..................*............
        // add w<add_52>, w<column_word_39>, w<msub_51>                                 // .....................*.........
        // sub v<sub_19>.4s, v<input_14>.4s, v<column_product_16>.4s                    // .................*.............
        // sub w<sub_53>, w<column_word_39>, w<msub_51>                                 // .....................*.........
        // str q<add_18>, [x5, #32]                                                     // ....................*..........
        // stp w<add_46>, w<add_52>, [x5, #56]                                          // ......................*........
        // str q<sub_19>, [x8, #32]                                                     // ...................*...........
        // stp w<sub_47>, w<sub_53>, [x8, #56]                                          // ......................*........

        slothy_zone7_end:
    add x5, x5, #64
    add x8, x8, #64
    add x7, x7, #32
    subs x10, x10, #64
    cbz x10, .Lwntt_inverse_next
.Lwntt_inverse_loop:

    // Reuse one twiddle across the four parallel quadrants.
        slothy_zone8_begin:
                                                // Instructions:    62
                                                // Expected cycles: 28
                                                // Expected IPC:    2.21
                                                //
                                                // Cycle bound:     28.0
                                                // IPC bound:       2.21
                                                //
                                                // Wall time:     0.57s
                                                // User time:     0.57s
                                                //
                                                // ----- cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|----
        ldr q18, [x8]                           // *............................. // @slothy:reads=["ntt_x8_0"]
        ldr q1, [x7]                            // *............................. // @slothy:reads=["ntt_x7_0"]
        ldp w22, w24, [x8, #48]                 // .*............................ // @slothy:reads=["ntt_x8_48", "ntt_x8_52"]
        ldp w25, w17, [x7, #24]                 // .*............................ // @slothy:reads=["ntt_x7_24", "ntt_x7_28"]
        ldr q0, [x7, #16]                       // ..*........................... // @slothy:reads=["ntt_x7_16"]
        ldr q16, [x8, #32]                      // ..*........................... // @slothy:reads=["ntt_x8_32"]
        ldr q27, [x8, #16]                      // ...*.......................... // @slothy:reads=["ntt_x8_16"]
        sqrdmulh v2.4S, v18.4S, v1.S[1]         // ....*.........................
        smaddl x26, w22, w17, x13               // .....*........................
        ldr q6, [x5, #16]                       // .....*........................ // @slothy:reads=["ntt_x5_16"]
        mul v3.4S, v18.4S, v1.S[0]              // ......*.......................
        smaddl x23, w24, w17, x13               // ......*.......................
        mul w27, w22, w25                       // .......*......................
        asr x28, x26, #31                       // .......*......................
        asr x21, x23, #31                       // ........*.....................
        sqrdmulh v19.4S, v27.4S, v1.S[3]        // ........*.....................
        ldp w23, w16, [x8, #56]                 // ........*..................... // @slothy:reads=["ntt_x8_56", "ntt_x8_60"]
        msub w20, w28, w14, w27                 // .........*....................
        mls v3.4S, v2.4S, v28.4S                // ..........*...................
        ldr q22, [x5, #32]                      // ..........*................... // @slothy:reads=["ntt_x5_32"]
        ldr q2, [x5]                            // ...........*.................. // @slothy:reads=["ntt_x5_0"]
        mul v18.4S, v27.4S, v1.S[2]             // ............*.................
        mul w26, w16, w25                       // ............*.................
        smaddl x16, w16, w17, x13               // .............*................
        sqrdmulh v20.4S, v16.4S, v0.S[1]        // ..............*...............
        asr x16, x16, #31                       // ...............*..............
        add v7.4S, v2.4S, v3.4S                 // ...............*..............
        msub w27, w16, w14, w26                 // ................*.............
        sub v2.4S, v2.4S, v3.4S                 // ................*.............
        ldp w16, w28, [x5, #48]                 // ................*............. // @slothy:reads=["ntt_x5_48", "ntt_x5_52"]
        mls v18.4S, v19.4S, v28.4S              // ................*.............
        str q7, [x5]                            // .................*............ // @slothy:writes=["ntt_x5_0"]
        smaddl x19, w23, w17, x13               // .................*............
        str q2, [x8]                            // ..................*........... // @slothy:writes=["ntt_x8_0"]
        mul v21.4S, v16.4S, v0.S[0]             // ..................*...........
        mul w24, w24, w25                       // ..................*...........
        mul w23, w23, w25                       // ...................*..........
        asr x25, x19, #31                       // ...................*..........
        ldp w26, w19, [x5, #56]                 // ...................*.......... // @slothy:reads=["ntt_x5_56", "ntt_x5_60"]
        sub w22, w16, w20                       // ....................*.........
        add w16, w16, w20                       // ....................*.........
        mls v21.4S, v20.4S, v28.4S              // ....................*.........
        msub w20, w21, w14, w24                 // ....................*.........
        add v5.4S, v6.4S, v18.4S                // .....................*........
        msub w25, w25, w14, w23                 // .....................*........
        sub v4.4S, v6.4S, v18.4S                // ......................*.......
        sub w24, w28, w20                       // ......................*.......
        add w28, w28, w20                       // ......................*.......
        str q5, [x5, #16]                       // .......................*...... // @slothy:writes=["ntt_x5_16"]
        stp w16, w28, [x5, #48]                 // .......................*...... // @slothy:writes=["ntt_x5_48", "ntt_x5_52"]
        sub w23, w26, w25                       // .......................*......
        stp w22, w24, [x8, #48]                 // ........................*..... // @slothy:writes=["ntt_x8_48", "ntt_x8_52"]
        str q4, [x8, #16]                       // ........................*..... // @slothy:writes=["ntt_x8_16"]
        add w22, w19, w27                       // ........................*.....
        add v6.4S, v22.4S, v21.4S               // .........................*....
        sub v17.4S, v22.4S, v21.4S              // .........................*....
        sub w17, w19, w27                       // .........................*....
        add w27, w26, w25                       // .........................*....
        stp w27, w22, [x5, #56]                 // ..........................*... // @slothy:writes=["ntt_x5_56", "ntt_x5_60"]
        stp w23, w17, [x8, #56]                 // ..........................*... // @slothy:writes=["ntt_x8_56", "ntt_x8_60"]
        str q6, [x5, #32]                       // ...........................*.. // @slothy:writes=["ntt_x5_32"]
        str q17, [x8, #32]                      // ...........................*.. // @slothy:writes=["ntt_x8_32"]

                                                                                        // ------ cycle (expected) ------>
                                                                                        // 0                        25
                                                                                        // |------------------------|-----
        // ldp w<column_word_21>, w<column_word_22>, [x7, #24]                          // .*.............................
        // ldr q<input_1>, [x7]                                                         // *..............................
        // ldp w<column_word_23>, w<column_word_24>, [x5, #48]                          // ................*..............
        // ldr q<input_2>, [x5]                                                         // ...........*...................
        // ldp w<column_word_25>, w<column_word_26>, [x8, #48]                          // .*.............................
        // ldr q<input_3>, [x8]                                                         // *..............................
        // smaddl x<rounded_product_27>, w<column_word_25>, w<column_word_22>, x13      // .....*.........................
        // mul v<column_product_4>.4s, v<input_3>.4s, v<input_1>.s[0]                   // ......*........................
        // mul w<mul_29>, w<column_word_25>, w<column_word_21>                          // .......*.......................
        // sqrdmulh v<column_quotient_5>.4s, v<input_3>.4s, v<input_1>.s[1]             // ....*..........................
        // asr x<quotient_28>, x<rounded_product_27>, #31                               // .......*.......................
        // mls v<column_product_4>.4s, v<column_quotient_5>.4s, v28.4s                  // ..........*....................
        // msub w<msub_30>, w<quotient_28>, w14, w<mul_29>                              // .........*.....................
        // add v<add_6>.4s, v<input_2>.4s, v<column_product_4>.4s                       // ...............*...............
        // add w<add_31>, w<column_word_23>, w<msub_30>                                 // ....................*..........
        // sub w<sub_32>, w<column_word_23>, w<msub_30>                                 // ....................*..........
        // sub v<sub_7>.4s, v<input_2>.4s, v<column_product_4>.4s                       // ................*..............
        // smaddl x<rounded_product_33>, w<column_word_26>, w<column_word_22>, x13      // ......*........................
        // str q<add_6>, [x5]                                                           // .................*.............
        // mul w<mul_35>, w<column_word_26>, w<column_word_21>                          // ..................*............
        // str q<sub_7>, [x8]                                                           // ..................*............
        // asr x<quotient_34>, x<rounded_product_33>, #31                               // ........*......................
        // ldr q<input_8>, [x5, #16]                                                    // .....*.........................
        // msub w<msub_36>, w<quotient_34>, w14, w<mul_35>                              // ....................*..........
        // ldr q<input_9>, [x8, #16]                                                    // ...*...........................
        // add w<add_37>, w<column_word_24>, w<msub_36>                                 // ......................*........
        // mul v<column_product_10>.4s, v<input_9>.4s, v<input_1>.s[2]                  // ............*..................
        // sub w<sub_38>, w<column_word_24>, w<msub_36>                                 // ......................*........
        // sqrdmulh v<column_quotient_11>.4s, v<input_9>.4s, v<input_1>.s[3]            // ........*......................
        // stp w<add_31>, w<add_37>, [x5, #48]                                          // .......................*.......
        // stp w<sub_32>, w<sub_38>, [x8, #48]                                          // ........................*......
        // mls v<column_product_10>.4s, v<column_quotient_11>.4s, v28.4s                // ................*..............
        // ldp w<column_word_39>, w<column_word_40>, [x5, #56]                          // ...................*...........
        // add v<add_12>.4s, v<input_8>.4s, v<column_product_10>.4s                     // .....................*.........
        // ldp w<column_word_41>, w<column_word_42>, [x8, #56]                          // ........*......................
        // sub v<sub_13>.4s, v<input_8>.4s, v<column_product_10>.4s                     // ......................*........
        // smaddl x<rounded_product_43>, w<column_word_41>, w<column_word_22>, x13      // .................*.............
        // str q<add_12>, [x5, #16]                                                     // .......................*.......
        // mul w<mul_45>, w<column_word_41>, w<column_word_21>                          // ...................*...........
        // str q<sub_13>, [x8, #16]                                                     // ........................*......
        // asr x<quotient_44>, x<rounded_product_43>, #31                               // ...................*...........
        // ldr q<input_14>, [x7, #16]                                                   // ..*............................
        // msub w<msub_46>, w<quotient_44>, w14, w<mul_45>                              // .....................*.........
        // ldr q<input_15>, [x5, #32]                                                   // ..........*....................
        // add w<add_47>, w<column_word_39>, w<msub_46>                                 // .........................*.....
        // sub w<sub_48>, w<column_word_39>, w<msub_46>                                 // .......................*.......
        // ldr q<input_16>, [x8, #32]                                                   // ..*............................
        // smaddl x<rounded_product_49>, w<column_word_42>, w<column_word_22>, x13      // .............*.................
        // mul v<column_product_17>.4s, v<input_16>.4s, v<input_14>.s[0]                // ..................*............
        // mul w<mul_51>, w<column_word_42>, w<column_word_21>                          // ............*..................
        // sqrdmulh v<column_quotient_18>.4s, v<input_16>.4s, v<input_14>.s[1]          // ..............*................
        // asr x<quotient_50>, x<rounded_product_49>, #31                               // ...............*...............
        // mls v<column_product_17>.4s, v<column_quotient_18>.4s, v28.4s                // ....................*..........
        // msub w<msub_52>, w<quotient_50>, w14, w<mul_51>                              // ................*..............
        // add v<add_19>.4s, v<input_15>.4s, v<column_product_17>.4s                    // .........................*.....
        // add w<add_53>, w<column_word_40>, w<msub_52>                                 // ........................*......
        // sub v<sub_20>.4s, v<input_15>.4s, v<column_product_17>.4s                    // .........................*.....
        // sub w<sub_54>, w<column_word_40>, w<msub_52>                                 // .........................*.....
        // str q<add_19>, [x5, #32]                                                     // ...........................*...
        // stp w<add_47>, w<add_53>, [x5, #56]                                          // ..........................*....
        // str q<sub_20>, [x8, #32]                                                     // ...........................*...
        // stp w<sub_48>, w<sub_54>, [x8, #56]                                          // ..........................*....

        slothy_zone8_end:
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
        slothy_zone9_begin:
                                               // Instructions:    97
                                               // Expected cycles: 34
                                               // Expected IPC:    2.85
                                               //
                                               // Cycle bound:     34.0
                                               // IPC bound:       2.85
                                               //
                                               // Wall time:     11.45s
                                               // User time:     11.45s
                                               //
                                               // ------- cycle (expected) -------->
                                               // 0                        25
                                               // |------------------------|--------
        ldr q4, [x8, #16]                      // *................................. // @slothy:reads=["ntt_x8_16"]
        ldr q16, [x7]                          // *................................. // @slothy:reads=["ntt_x7_0"]
        ldp w25, w24, [x7, #24]                // .*................................ // @slothy:reads=["ntt_x7_24", "ntt_x7_28"]
        ldp w17, w22, [x8, #48]                // .*................................ // @slothy:reads=["ntt_x8_48", "ntt_x8_52"]
        ldr q21, [x8]                          // ..*............................... // @slothy:reads=["ntt_x8_0"]
        ldp w16, w19, [x8, #56]                // ...*.............................. // @slothy:reads=["ntt_x8_56", "ntt_x8_60"]
        sqrdmulh v7.4S, v4.4S, v16.S[3]        // ....*.............................
        ldp w21, w28, [x5, #48]                // ....*............................. // @slothy:reads=["ntt_x5_48", "ntt_x5_52"]
        smaddl x20, w17, w24, x13              // .....*............................
        ldr q22, [x8, #32]                     // .....*............................ // @slothy:reads=["ntt_x8_32"]
        mul w27, w17, w25                      // ......*...........................
        srshr v27.4S, v21.4S, #28              // ......*...........................
        mul v20.4S, v4.4S, v16.S[2]            // ......*...........................
        ldr q3, [x7, #16]                      // ......*........................... // @slothy:reads=["ntt_x7_16"]
        asr x17, x20, #31                      // .......*..........................
        ldr q6, [x5, #16]                      // .......*.......................... // @slothy:reads=["ntt_x5_16"]
        smaddl x26, w19, w24, x13              // .......*..........................
        msub w23, w17, w14, w27                // ........*.........................
        mls v21.4S, v27.4S, v28.4S             // ........*.........................
        ldr q4, [x5]                           // ........*......................... // @slothy:reads=["ntt_x5_0"]
        asr x17, x26, #31                      // .........*........................
        mul w26, w19, w25                      // .........*........................
        ldr q16, [x5, #32]                     // .........*........................ // @slothy:reads=["ntt_x5_32"]
        smaddl x20, w22, w24, x13              // ..........*.......................
        add w19, w21, w23                      // ..........*.......................
        sub w27, w21, w23                      // ..........*.......................
        sqrdmulh v0.4S, v22.4S, v3.S[1]        // ..........*.......................
        add w23, w27, w15                      // ...........*......................
        msub w17, w17, w14, w26                // ...........*......................
        add w26, w19, w15                      // ...........*......................
        asr x21, x20, #31                      // ............*.....................
        asr w26, w26, #28                      // ............*.....................
        mul w20, w22, w25                      // ............*.....................
        mls v20.4S, v7.4S, v28.4S              // ............*.....................
        msub w26, w26, w14, w19                // .............*....................
        add v18.4S, v4.4S, v21.4S              // .............*....................
        mul v3.4S, v22.4S, v3.S[0]             // ..............*...................
        sub v22.4S, v4.4S, v21.4S              // ..............*...................
        msub w22, w21, w14, w20                // ..............*...................
        asr w21, w23, #28                      // ..............*...................
        mul w19, w16, w25                      // ...............*..................
        ldp w23, w25, [x5, #56]                // ...............*.................. // @slothy:reads=["ntt_x5_56", "ntt_x5_60"]
        srshr v4.4S, v18.4S, #28               // ...............*..................
        smaddl x16, w16, w24, x13              // ................*.................
        srshr v21.4S, v22.4S, #28              // ................*.................
        sub w24, w28, w22                      // ................*.................
        mls v3.4S, v0.4S, v28.4S               // ................*.................
        add v17.4S, v6.4S, v20.4S              // .................*................
        add w20, w28, w22                      // .................*................
        msub w28, w21, w14, w27                // .................*................
        add w21, w24, w15                      // .................*................
        sub v0.4S, v6.4S, v20.4S               // ..................*...............
        asr x22, x16, #31                      // ..................*...............
        mls v22.4S, v21.4S, v28.4S             // ..................*...............
        srshr v19.4S, v17.4S, #28              // ...................*..............
        add w16, w25, w17                      // ...................*..............
        msub w19, w22, w14, w19                // ...................*..............
        sub w27, w25, w17                      // ....................*.............
        mls v18.4S, v4.4S, v28.4S              // ....................*.............
        srshr v6.4S, v0.4S, #28                // ....................*.............
        add w25, w16, w15                      // ....................*.............
        add w22, w23, w19                      // .....................*............
        sub w19, w23, w19                      // .....................*............
        asr w23, w21, #28                      // .....................*............
        add v1.4S, v16.4S, v3.4S               // .....................*............
        mls v0.4S, v6.4S, v28.4S               // ......................*...........
        add w17, w22, w15                      // ......................*...........
        sub v20.4S, v16.4S, v3.4S              // ......................*...........
        msub w23, w23, w14, w24                // ......................*...........
        str q22, [x8]                          // .......................*.......... // @slothy:writes=["ntt_x8_0"]
        asr w21, w17, #28                      // .......................*..........
        add w17, w19, w15                      // .......................*..........
        srshr v16.4S, v1.4S, #28               // .......................*..........
        mls v17.4S, v19.4S, v28.4S             // ........................*.........
        srshr v19.4S, v20.4S, #28              // ........................*.........
        msub w22, w21, w14, w22                // ........................*.........
        asr w21, w25, #28                      // ........................*.........
        stp w28, w23, [x8, #48]                // .........................*........ // @slothy:writes=["ntt_x8_48", "ntt_x8_52"]
        add w23, w20, w15                      // .........................*........
        asr w24, w17, #28                      // .........................*........
        msub w28, w21, w14, w16                // .........................*........
        asr w23, w23, #28                      // ..........................*.......
        add w21, w27, w15                      // ..........................*.......
        mls v1.4S, v16.4S, v28.4S              // ..........................*.......
        msub w20, w23, w14, w20                // ...........................*......
        str q0, [x8, #16]                      // ...........................*...... // @slothy:writes=["ntt_x8_16"]
        msub w23, w24, w14, w19                // ............................*.....
        stp w22, w28, [x5, #56]                // ............................*..... // @slothy:writes=["ntt_x5_56", "ntt_x5_60"]
        mls v20.4S, v19.4S, v28.4S             // ............................*.....
        asr w19, w21, #28                      // .............................*....
        stp w26, w20, [x5, #48]                // .............................*.... // @slothy:writes=["ntt_x5_48", "ntt_x5_52"]
        str q18, [x5]                          // .............................*.... // @slothy:writes=["ntt_x5_0"]
        str q17, [x5, #16]                     // ..............................*... // @slothy:writes=["ntt_x5_16"]
        msub w25, w19, w14, w27                // ..............................*...
        str q1, [x5, #32]                      // ...............................*.. // @slothy:writes=["ntt_x5_32"]
        stp w23, w25, [x8, #56]                // ................................*. // @slothy:writes=["ntt_x8_56", "ntt_x8_60"]
        str q20, [x8, #32]                     // .................................* // @slothy:writes=["ntt_x8_32"]

                                                                                        // ------- cycle (expected) -------->
                                                                                        // 0                        25
                                                                                        // |------------------------|--------
        // ldp w<column_word_26>, w<column_word_27>, [x7, #24]                          // .*................................
        // ldr q<input_1>, [x7]                                                         // *.................................
        // ldp w<column_word_28>, w<column_word_29>, [x5, #48]                          // ....*.............................
        // ldr q<input_2>, [x5]                                                         // ........*.........................
        // ldp w<column_word_30>, w<column_word_31>, [x8, #48]                          // .*................................
        // smaddl x<rounded_product_32>, w<column_word_30>, w<column_word_27>, x13      // .....*............................
        // ldr q<input_3>, [x8]                                                         // ..*...............................
        // mul w<mul_34>, w<column_word_30>, w<column_word_26>                          // ......*...........................
        // srshr v<reduce_quotient_4>.4s, v<input_3>.4s, #28                            // ......*...........................
        // asr x<quotient_33>, x<rounded_product_32>, #31                               // .......*..........................
        // msub w<msub_35>, w<quotient_33>, w14, w<mul_34>                              // ........*.........................
        // mls v<input_3>.4s, v<reduce_quotient_4>.4s, v28.4s                           // ........*.........................
        // add w<add_36>, w<column_word_28>, w<msub_35>                                 // ..........*.......................
        // add v<add_5>.4s, v<input_2>.4s, v<input_3>.4s                                // .............*....................
        // sub w<sub_37>, w<column_word_28>, w<msub_35>                                 // ..........*.......................
        // sub v<sub_6>.4s, v<input_2>.4s, v<input_3>.4s                                // ..............*...................
        // add w<add_38>, w<add_36>, w15                                                // ...........*......................
        // asr w<asr_39>, w<add_38>, #28                                                // ............*.....................
        // srshr v<reduce_quotient_7>.4s, v<add_5>.4s, #28                              // ...............*..................
        // msub w<msub_40>, w<asr_39>, w14, w<add_36>                                   // .............*....................
        // mls v<add_5>.4s, v<reduce_quotient_7>.4s, v28.4s                             // ....................*.............
        // add w<add_41>, w<sub_37>, w15                                                // ...........*......................
        // asr w<asr_42>, w<add_41>, #28                                                // ..............*...................
        // srshr v<reduce_quotient_8>.4s, v<sub_6>.4s, #28                              // ................*.................
        // msub w<msub_43>, w<asr_42>, w14, w<sub_37>                                   // .................*................
        // mls v<sub_6>.4s, v<reduce_quotient_8>.4s, v28.4s                             // ..................*...............
        // smaddl x<rounded_product_44>, w<column_word_31>, w<column_word_27>, x13      // ..........*.......................
        // mul w<mul_46>, w<column_word_31>, w<column_word_26>                          // ............*.....................
        // str q<add_5>, [x5]                                                           // .............................*....
        // asr x<quotient_45>, x<rounded_product_44>, #31                               // ............*.....................
        // str q<sub_6>, [x8]                                                           // .......................*..........
        // msub w<msub_47>, w<quotient_45>, w14, w<mul_46>                              // ..............*...................
        // ldr q<input_9>, [x5, #16]                                                    // .......*..........................
        // add w<add_48>, w<column_word_29>, w<msub_47>                                 // .................*................
        // sub w<sub_49>, w<column_word_29>, w<msub_47>                                 // ................*.................
        // ldr q<input_10>, [x8, #16]                                                   // *.................................
        // add w<add_50>, w<add_48>, w15                                                // .........................*........
        // mul v<column_product_11>.4s, v<input_10>.4s, v<input_1>.s[2]                 // ......*...........................
        // asr w<asr_51>, w<add_50>, #28                                                // ..........................*.......
        // msub w<msub_52>, w<asr_51>, w14, w<add_48>                                   // ...........................*......
        // sqrdmulh v<column_quotient_12>.4s, v<input_10>.4s, v<input_1>.s[3]           // ....*.............................
        // add w<add_53>, w<sub_49>, w15                                                // .................*................
        // mls v<column_product_11>.4s, v<column_quotient_12>.4s, v28.4s                // ............*.....................
        // asr w<asr_54>, w<add_53>, #28                                                // .....................*............
        // msub w<msub_55>, w<asr_54>, w14, w<sub_49>                                   // ......................*...........
        // add v<add_13>.4s, v<input_9>.4s, v<column_product_11>.4s                     // .................*................
        // stp w<msub_40>, w<msub_52>, [x5, #48]                                        // .............................*....
        // sub v<sub_14>.4s, v<input_9>.4s, v<column_product_11>.4s                     // ..................*...............
        // stp w<msub_43>, w<msub_55>, [x8, #48]                                        // .........................*........
        // srshr v<reduce_quotient_15>.4s, v<add_13>.4s, #28                            // ...................*..............
        // ldp w<column_word_56>, w<column_word_57>, [x5, #56]                          // ...............*..................
        // ldp w<column_word_58>, w<column_word_59>, [x8, #56]                          // ...*..............................
        // mls v<add_13>.4s, v<reduce_quotient_15>.4s, v28.4s                           // ........................*.........
        // smaddl x<rounded_product_60>, w<column_word_58>, w<column_word_27>, x13      // ................*.................
        // srshr v<reduce_quotient_16>.4s, v<sub_14>.4s, #28                            // ....................*.............
        // mul w<mul_62>, w<column_word_58>, w<column_word_26>                          // ...............*..................
        // asr x<quotient_61>, x<rounded_product_60>, #31                               // ..................*...............
        // mls v<sub_14>.4s, v<reduce_quotient_16>.4s, v28.4s                           // ......................*...........
        // msub w<msub_63>, w<quotient_61>, w14, w<mul_62>                              // ...................*..............
        // str q<add_13>, [x5, #16]                                                     // ..............................*...
        // add w<add_64>, w<column_word_56>, w<msub_63>                                 // .....................*............
        // sub w<sub_65>, w<column_word_56>, w<msub_63>                                 // .....................*............
        // str q<sub_14>, [x8, #16]                                                     // ...........................*......
        // add w<add_66>, w<add_64>, w15                                                // ......................*...........
        // ldr q<input_17>, [x7, #16]                                                   // ......*...........................
        // asr w<asr_67>, w<add_66>, #28                                                // .......................*..........
        // ldr q<input_18>, [x5, #32]                                                   // .........*........................
        // msub w<msub_68>, w<asr_67>, w14, w<add_64>                                   // ........................*.........
        // add w<add_69>, w<sub_65>, w15                                                // .......................*..........
        // ldr q<input_19>, [x8, #32]                                                   // .....*............................
        // asr w<asr_70>, w<add_69>, #28                                                // .........................*........
        // mul v<column_product_20>.4s, v<input_19>.4s, v<input_17>.s[0]                // ..............*...................
        // msub w<msub_71>, w<asr_70>, w14, w<sub_65>                                   // ............................*.....
        // smaddl x<rounded_product_72>, w<column_word_59>, w<column_word_27>, x13      // .......*..........................
        // sqrdmulh v<column_quotient_21>.4s, v<input_19>.4s, v<input_17>.s[1]          // ..........*.......................
        // mul w<mul_74>, w<column_word_59>, w<column_word_26>                          // .........*........................
        // mls v<column_product_20>.4s, v<column_quotient_21>.4s, v28.4s                // ................*.................
        // asr x<quotient_73>, x<rounded_product_72>, #31                               // .........*........................
        // msub w<msub_75>, w<quotient_73>, w14, w<mul_74>                              // ...........*......................
        // add v<add_22>.4s, v<input_18>.4s, v<column_product_20>.4s                    // .....................*............
        // add w<add_76>, w<column_word_57>, w<msub_75>                                 // ...................*..............
        // sub v<sub_23>.4s, v<input_18>.4s, v<column_product_20>.4s                    // ......................*...........
        // sub w<sub_77>, w<column_word_57>, w<msub_75>                                 // ....................*.............
        // srshr v<reduce_quotient_24>.4s, v<add_22>.4s, #28                            // .......................*..........
        // add w<add_78>, w<add_76>, w15                                                // ....................*.............
        // asr w<asr_79>, w<add_78>, #28                                                // ........................*.........
        // mls v<add_22>.4s, v<reduce_quotient_24>.4s, v28.4s                           // ..........................*.......
        // msub w<msub_80>, w<asr_79>, w14, w<add_76>                                   // .........................*........
        // srshr v<reduce_quotient_25>.4s, v<sub_23>.4s, #28                            // ........................*.........
        // add w<add_81>, w<sub_77>, w15                                                // ..........................*.......
        // asr w<asr_82>, w<add_81>, #28                                                // .............................*....
        // mls v<sub_23>.4s, v<reduce_quotient_25>.4s, v28.4s                           // ............................*.....
        // msub w<msub_83>, w<asr_82>, w14, w<sub_77>                                   // ..............................*...
        // str q<add_22>, [x5, #32]                                                     // ...............................*..
        // stp w<msub_68>, w<msub_80>, [x5, #56]                                        // ............................*.....
        // str q<sub_23>, [x8, #32]                                                     // .................................*
        // stp w<msub_71>, w<msub_83>, [x8, #56]                                        // ................................*.

        slothy_zone9_end:
    add x5, x5, #64
    add x8, x8, #64
    add x7, x7, #32
    subs x10, x10, #64
    cbz x10, .Lwntt_inverse_reduced_next
.Lwntt_inverse_reduced_loop:

    // Reuse one twiddle across the four parallel quadrants.
        slothy_zone10_begin:
                                                // Instructions:    98
                                                // Expected cycles: 38
                                                // Expected IPC:    2.58
                                                //
                                                // Cycle bound:     38.0
                                                // IPC bound:       2.58
                                                //
                                                // Wall time:     13.04s
                                                // User time:     13.04s
                                                //
                                                // --------- cycle (expected) ---------->
                                                // 0                        25
                                                // |------------------------|------------
        ldr q5, [x8, #32]                       // *..................................... // @slothy:reads=["ntt_x8_32"]
        ldr q16, [x7, #16]                      // *..................................... // @slothy:reads=["ntt_x7_16"]
        ldp w25, w19, [x7, #24]                 // .*.................................... // @slothy:reads=["ntt_x7_24", "ntt_x7_28"]
        ldp w16, w26, [x8, #56]                 // .*.................................... // @slothy:reads=["ntt_x8_56", "ntt_x8_60"]
        ldr q0, [x7]                            // ..*................................... // @slothy:reads=["ntt_x7_0"]
        ldr q2, [x8, #16]                       // ..*................................... // @slothy:reads=["ntt_x8_16"]
        ldr q6, [x8]                            // ...*.................................. // @slothy:reads=["ntt_x8_0"]
        ldr q19, [x5]                           // ...*.................................. // @slothy:reads=["ntt_x5_0"]
        mul v21.4S, v5.4S, v16.S[0]             // ....*.................................
        ldr q27, [x5, #16]                      // ....*................................. // @slothy:reads=["ntt_x5_16"]
        mul w24, w26, w25                       // .....*................................
        ldr q17, [x5, #32]                      // .....*................................ // @slothy:reads=["ntt_x5_32"]
        smaddl x27, w16, w19, x13               // ......*...............................
        sqrdmulh v22.4S, v5.4S, v16.S[1]        // ......*...............................
        mul w21, w16, w25                       // .......*..............................
        ldp w22, w16, [x5, #56]                 // .......*.............................. // @slothy:reads=["ntt_x5_56", "ntt_x5_60"]
        mul v3.4S, v6.4S, v0.S[0]               // ........*.............................
        smaddl x26, w26, w19, x13               // ........*.............................
        asr x17, x27, #31                       // ........*.............................
        ldp w27, w20, [x8, #48]                 // ........*............................. // @slothy:reads=["ntt_x8_48", "ntt_x8_52"]
        msub w28, w17, w14, w21                 // .........*............................
        sqrdmulh v7.4S, v6.4S, v0.S[1]          // ..........*...........................
        asr x26, x26, #31                       // ..........*...........................
        sub w21, w22, w28                       // ...........*..........................
        add w22, w22, w28                       // ...........*..........................
        msub w24, w26, w14, w24                 // ...........*..........................
        add w28, w21, w15                       // ............*.........................
        smaddl x23, w20, w19, x13               // ............*.........................
        mls v21.4S, v22.4S, v28.4S              // ............*.........................
        asr w28, w28, #28                       // .............*........................
        sub w26, w16, w24                       // .............*........................
        mul w17, w20, w25                       // .............*........................
        mul w25, w27, w25                       // ..............*.......................
        add w16, w16, w24                       // ..............*.......................
        asr x23, x23, #31                       // ..............*.......................
        sqrdmulh v1.4S, v2.4S, v0.S[3]          // ..............*.......................
        msub w17, w23, w14, w17                 // ...............*......................
        add w24, w16, w15                       // ...............*......................
        smaddl x19, w27, w19, x13               // ................*.....................
        mls v3.4S, v7.4S, v28.4S                // ................*.....................
        msub w27, w28, w14, w21                 // .................*....................
        ldp w28, w23, [x5, #48]                 // .................*.................... // @slothy:reads=["ntt_x5_48", "ntt_x5_52"]
        add v22.4S, v17.4S, v21.4S              // .................*....................
        asr x21, x19, #31                       // ..................*...................
        mul v18.4S, v2.4S, v0.S[2]              // ..................*...................
        sub v21.4S, v17.4S, v21.4S              // ..................*...................
        add w19, w26, w15                       // ..................*...................
        srshr v2.4S, v22.4S, #28                // ...................*..................
        asr w20, w19, #28                       // ...................*..................
        msub w19, w21, w14, w25                 // ...................*..................
        asr w25, w24, #28                       // ...................*..................
        mls v18.4S, v1.4S, v28.4S               // ....................*.................
        srshr v4.4S, v21.4S, #28                // ....................*.................
        msub w21, w20, w14, w26                 // ....................*.................
        sub w20, w28, w19                       // .....................*................
        sub w24, w23, w17                       // .....................*................
        add v20.4S, v19.4S, v3.4S               // .....................*................
        add w17, w23, w17                       // .....................*................
        add w23, w28, w19                       // ......................*...............
        sub v0.4S, v19.4S, v3.4S                // ......................*...............
        add w28, w20, w15                       // ......................*...............
        mls v22.4S, v2.4S, v28.4S               // ......................*...............
        add w26, w17, w15                       // .......................*..............
        srshr v6.4S, v20.4S, #28                // .......................*..............
        asr w19, w28, #28                       // .......................*..............
        add w28, w24, w15                       // .......................*..............
        msub w19, w19, w14, w20                 // ........................*.............
        asr w26, w26, #28                       // ........................*.............
        srshr v3.4S, v0.4S, #28                 // ........................*.............
        mls v21.4S, v4.4S, v28.4S               // ........................*.............
        add v1.4S, v27.4S, v18.4S               // .........................*............
        stp w27, w21, [x8, #56]                 // .........................*............ // @slothy:writes=["ntt_x8_56", "ntt_x8_60"]
        add w27, w23, w15                       // .........................*............
        mls v0.4S, v3.4S, v28.4S                // ..........................*...........
        asr w21, w27, #28                       // ..........................*...........
        msub w27, w26, w14, w17                 // ..........................*...........
        sub v18.4S, v27.4S, v18.4S              // ..........................*...........
        msub w23, w21, w14, w23                 // ...........................*..........
        srshr v2.4S, v1.4S, #28                 // ...........................*..........
        str q22, [x5, #32]                      // ...........................*.......... // @slothy:writes=["ntt_x5_32"]
        srshr v7.4S, v18.4S, #28                // ............................*.........
        mls v20.4S, v6.4S, v28.4S               // ............................*.........
        stp w23, w27, [x5, #48]                 // .............................*........ // @slothy:writes=["ntt_x5_48", "ntt_x5_52"]
        asr w23, w28, #28                       // .............................*........
        msub w26, w23, w14, w24                 // ..............................*.......
        mls v18.4S, v7.4S, v28.4S               // ..............................*.......
        add w17, w22, w15                       // ..............................*.......
        str q21, [x8, #32]                      // ..............................*....... // @slothy:writes=["ntt_x8_32"]
        str q0, [x8]                            // ...............................*...... // @slothy:writes=["ntt_x8_0"]
        stp w19, w26, [x8, #48]                 // ................................*..... // @slothy:writes=["ntt_x8_48", "ntt_x8_52"]
        mls v1.4S, v2.4S, v28.4S                // ................................*.....
        asr w20, w17, #28                       // ................................*.....
        msub w19, w25, w14, w16                 // ................................*.....
        str q20, [x5]                           // .................................*.... // @slothy:writes=["ntt_x5_0"]
        msub w20, w20, w14, w22                 // .................................*....
        str q18, [x8, #16]                      // ...................................*.. // @slothy:writes=["ntt_x8_16"]
        stp w20, w19, [x5, #56]                 // ....................................*. // @slothy:writes=["ntt_x5_56", "ntt_x5_60"]
        str q1, [x5, #16]                       // .....................................* // @slothy:writes=["ntt_x5_16"]

                                                                                        // --------- cycle (expected) ---------->
                                                                                        // 0                        25
                                                                                        // |------------------------|------------
        // ldp w<column_word_27>, w<column_word_28>, [x7, #24]                          // .*....................................
        // ldr q<input_1>, [x7]                                                         // ..*...................................
        // ldp w<column_word_29>, w<column_word_30>, [x5, #48]                          // .................*....................
        // ldr q<input_2>, [x5]                                                         // ...*..................................
        // ldp w<column_word_31>, w<column_word_32>, [x8, #48]                          // ........*.............................
        // smaddl x<rounded_product_33>, w<column_word_31>, w<column_word_28>, x13      // ................*.....................
        // ldr q<input_3>, [x8]                                                         // ...*..................................
        // mul w<mul_35>, w<column_word_31>, w<column_word_27>                          // ..............*.......................
        // mul v<column_product_4>.4s, v<input_3>.4s, v<input_1>.s[0]                   // ........*.............................
        // asr x<quotient_34>, x<rounded_product_33>, #31                               // ..................*...................
        // sqrdmulh v<column_quotient_5>.4s, v<input_3>.4s, v<input_1>.s[1]             // ..........*...........................
        // msub w<msub_36>, w<quotient_34>, w14, w<mul_35>                              // ...................*..................
        // add w<add_37>, w<column_word_29>, w<msub_36>                                 // ......................*...............
        // mls v<column_product_4>.4s, v<column_quotient_5>.4s, v28.4s                  // ................*.....................
        // sub w<sub_38>, w<column_word_29>, w<msub_36>                                 // .....................*................
        // add v<add_6>.4s, v<input_2>.4s, v<column_product_4>.4s                       // .....................*................
        // add w<add_39>, w<add_37>, w15                                                // .........................*............
        // asr w<asr_40>, w<add_39>, #28                                                // ..........................*...........
        // sub v<sub_7>.4s, v<input_2>.4s, v<column_product_4>.4s                       // ......................*...............
        // msub w<msub_41>, w<asr_40>, w14, w<add_37>                                   // ...........................*..........
        // srshr v<reduce_quotient_8>.4s, v<add_6>.4s, #28                              // .......................*..............
        // add w<add_42>, w<sub_38>, w15                                                // ......................*...............
        // mls v<add_6>.4s, v<reduce_quotient_8>.4s, v28.4s                             // ............................*.........
        // asr w<asr_43>, w<add_42>, #28                                                // .......................*..............
        // msub w<msub_44>, w<asr_43>, w14, w<sub_38>                                   // ........................*.............
        // srshr v<reduce_quotient_9>.4s, v<sub_7>.4s, #28                              // ........................*.............
        // smaddl x<rounded_product_45>, w<column_word_32>, w<column_word_28>, x13      // ............*.........................
        // mls v<sub_7>.4s, v<reduce_quotient_9>.4s, v28.4s                             // ..........................*...........
        // mul w<mul_47>, w<column_word_32>, w<column_word_27>                          // .............*........................
        // asr x<quotient_46>, x<rounded_product_45>, #31                               // ..............*.......................
        // str q<add_6>, [x5]                                                           // .................................*....
        // msub w<msub_48>, w<quotient_46>, w14, w<mul_47>                              // ...............*......................
        // str q<sub_7>, [x8]                                                           // ...............................*......
        // add w<add_49>, w<column_word_30>, w<msub_48>                                 // .....................*................
        // ldr q<input_10>, [x5, #16]                                                   // ....*.................................
        // sub w<sub_50>, w<column_word_30>, w<msub_48>                                 // .....................*................
        // add w<add_51>, w<add_49>, w15                                                // .......................*..............
        // ldr q<input_11>, [x8, #16]                                                   // ..*...................................
        // asr w<asr_52>, w<add_51>, #28                                                // ........................*.............
        // mul v<column_product_12>.4s, v<input_11>.4s, v<input_1>.s[2]                 // ..................*...................
        // msub w<msub_53>, w<asr_52>, w14, w<add_49>                                   // ..........................*...........
        // add w<add_54>, w<sub_50>, w15                                                // .......................*..............
        // sqrdmulh v<column_quotient_13>.4s, v<input_11>.4s, v<input_1>.s[3]           // ..............*.......................
        // asr w<asr_55>, w<add_54>, #28                                                // .............................*........
        // mls v<column_product_12>.4s, v<column_quotient_13>.4s, v28.4s                // ....................*.................
        // msub w<msub_56>, w<asr_55>, w14, w<sub_50>                                   // ..............................*.......
        // add v<add_14>.4s, v<input_10>.4s, v<column_product_12>.4s                    // .........................*............
        // stp w<msub_41>, w<msub_53>, [x5, #48]                                        // .............................*........
        // stp w<msub_44>, w<msub_56>, [x8, #48]                                        // ................................*.....
        // sub v<sub_15>.4s, v<input_10>.4s, v<column_product_12>.4s                    // ..........................*...........
        // ldp w<column_word_57>, w<column_word_58>, [x5, #56]                          // .......*..............................
        // srshr v<reduce_quotient_16>.4s, v<add_14>.4s, #28                            // ...........................*..........
        // ldp w<column_word_59>, w<column_word_60>, [x8, #56]                          // .*....................................
        // mls v<add_14>.4s, v<reduce_quotient_16>.4s, v28.4s                           // ................................*.....
        // smaddl x<rounded_product_61>, w<column_word_59>, w<column_word_28>, x13      // ......*...............................
        // mul w<mul_63>, w<column_word_59>, w<column_word_27>                          // .......*..............................
        // srshr v<reduce_quotient_17>.4s, v<sub_15>.4s, #28                            // ............................*.........
        // asr x<quotient_62>, x<rounded_product_61>, #31                               // ........*.............................
        // mls v<sub_15>.4s, v<reduce_quotient_17>.4s, v28.4s                           // ..............................*.......
        // msub w<msub_64>, w<quotient_62>, w14, w<mul_63>                              // .........*............................
        // add w<add_65>, w<column_word_57>, w<msub_64>                                 // ...........*..........................
        // str q<add_14>, [x5, #16]                                                     // .....................................*
        // sub w<sub_66>, w<column_word_57>, w<msub_64>                                 // ...........*..........................
        // str q<sub_15>, [x8, #16]                                                     // ...................................*..
        // add w<add_67>, w<add_65>, w15                                                // ..............................*.......
        // ldr q<input_18>, [x7, #16]                                                   // *.....................................
        // asr w<asr_68>, w<add_67>, #28                                                // ................................*.....
        // msub w<msub_69>, w<asr_68>, w14, w<add_65>                                   // .................................*....
        // ldr q<input_19>, [x5, #32]                                                   // .....*................................
        // add w<add_70>, w<sub_66>, w15                                                // ............*.........................
        // ldr q<input_20>, [x8, #32]                                                   // *.....................................
        // asr w<asr_71>, w<add_70>, #28                                                // .............*........................
        // msub w<msub_72>, w<asr_71>, w14, w<sub_66>                                   // .................*....................
        // mul v<column_product_21>.4s, v<input_20>.4s, v<input_18>.s[0]                // ....*.................................
        // smaddl x<rounded_product_73>, w<column_word_60>, w<column_word_28>, x13      // ........*.............................
        // sqrdmulh v<column_quotient_22>.4s, v<input_20>.4s, v<input_18>.s[1]          // ......*...............................
        // mul w<mul_75>, w<column_word_60>, w<column_word_27>                          // .....*................................
        // mls v<column_product_21>.4s, v<column_quotient_22>.4s, v28.4s                // ............*.........................
        // asr x<quotient_74>, x<rounded_product_73>, #31                               // ..........*...........................
        // msub w<msub_76>, w<quotient_74>, w14, w<mul_75>                              // ...........*..........................
        // add v<add_23>.4s, v<input_19>.4s, v<column_product_21>.4s                    // .................*....................
        // add w<add_77>, w<column_word_58>, w<msub_76>                                 // ..............*.......................
        // sub v<sub_24>.4s, v<input_19>.4s, v<column_product_21>.4s                    // ..................*...................
        // sub w<sub_78>, w<column_word_58>, w<msub_76>                                 // .............*........................
        // add w<add_79>, w<add_77>, w15                                                // ...............*......................
        // srshr v<reduce_quotient_25>.4s, v<add_23>.4s, #28                            // ...................*..................
        // asr w<asr_80>, w<add_79>, #28                                                // ...................*..................
        // mls v<add_23>.4s, v<reduce_quotient_25>.4s, v28.4s                           // ......................*...............
        // msub w<msub_81>, w<asr_80>, w14, w<add_77>                                   // ................................*.....
        // srshr v<reduce_quotient_26>.4s, v<sub_24>.4s, #28                            // ....................*.................
        // add w<add_82>, w<sub_78>, w15                                                // ..................*...................
        // asr w<asr_83>, w<add_82>, #28                                                // ...................*..................
        // mls v<sub_24>.4s, v<reduce_quotient_26>.4s, v28.4s                           // ........................*.............
        // msub w<msub_84>, w<asr_83>, w14, w<sub_78>                                   // ....................*.................
        // str q<add_23>, [x5, #32]                                                     // ...........................*..........
        // stp w<msub_69>, w<msub_81>, [x5, #56]                                        // ....................................*.
        // str q<sub_24>, [x8, #32]                                                     // ..............................*.......
        // stp w<msub_72>, w<msub_84>, [x8, #56]                                        // .........................*............

        slothy_zone10_end:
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
.Lwntt_spectral_0000:

    // Keep the smallest transforms and the point products in quadrant lanes.
        slothy_zone11_begin:
                                                // Instructions:    75
                                                // Expected cycles: 59
                                                // Expected IPC:    1.27
                                                //
                                                // Cycle bound:     59.0
                                                // IPC bound:       1.27
                                                //
                                                // Wall time:     2.09s
                                                // User time:     2.09s
                                                //
                                                // -------------------- cycle (expected) -------------------->
                                                // 0                        25                       50
                                                // |------------------------|------------------------|--------
        ldr q22, [x5, #16]                      // *.......................................................... // @slothy:reads=["ntt_x5_16"]
        ldr q4, [x5, #48]                       // *.......................................................... // @slothy:reads=["ntt_x5_48"]
        ldr d17, [x7]                           // .*......................................................... // @slothy:reads=["ntt_x7_0"]
        ldr d3, [x7, #8]                        // .*......................................................... // @slothy:reads=["ntt_x7_8"]
        ldr q16, [x5]                           // ..*........................................................ // @slothy:reads=["ntt_x5_0"]
        ldr q1, [x5, #32]                       // ..*........................................................ // @slothy:reads=["ntt_x5_32"]
        ldr q18, [x8]                           // ...*....................................................... // @slothy:reads=["ntt_x8_0"]
        ldr q5, [x8, #16]                       // ...*....................................................... // @slothy:reads=["ntt_x8_16"]
        add v2.4S, v22.4S, v4.4S                // ....*......................................................
        sub v0.4S, v22.4S, v4.4S                // ....*......................................................
        ldr q27, [x8, #32]                      // ....*...................................................... // @slothy:reads=["ntt_x8_32"]
        ldr q7, [x8, #48]                       // ....*...................................................... // @slothy:reads=["ntt_x8_48"]
        add v22.4S, v16.4S, v1.4S               // ......*....................................................
        mul v20.4S, v0.4S, v17.S[0]             // ......*....................................................
        sub v19.4S, v16.4S, v1.4S               // .......*...................................................
        sqrdmulh v16.4S, v0.4S, v17.S[1]        // ........*..................................................
        sub v4.4S, v5.4S, v7.4S                 // ........*..................................................
        add v0.4S, v22.4S, v2.4S                // .........*.................................................
        sub v6.4S, v22.4S, v2.4S                // ..........*................................................
        sqrdmulh v22.4S, v4.4S, v17.S[1]        // ..........*................................................
        add v1.4S, v18.4S, v27.4S               // ...........*...............................................
        sub v2.4S, v18.4S, v27.4S               // ............*..............................................
        mul v21.4S, v4.4S, v17.S[0]             // ............*..............................................
        add v27.4S, v5.4S, v7.4S                // .............*.............................................
        mls v20.4S, v16.4S, v28.4S              // ..............*............................................
        add v16.4S, v1.4S, v27.4S               // ...............*...........................................
        mls v21.4S, v22.4S, v28.4S              // ................*..........................................
        sub v18.4S, v1.4S, v27.4S               // ................*..........................................
        smull v17.2D, v0.2S, v16.2S             // ..................*........................................
        add v5.4S, v19.4S, v20.4S               // ...................*.......................................
        sub v7.4S, v19.4S, v20.4S               // ...................*.......................................
        smull2 v20.2D, v0.4S, v16.4S            // ....................*......................................
        add v4.4S, v2.4S, v21.4S                // .....................*.....................................
        sub v16.4S, v2.4S, v21.4S               // .....................*.....................................
        smull v21.2D, v6.2S, v18.2S             // ......................*....................................
        smull2 v19.2D, v5.4S, v4.4S             // .......................*...................................
        uzp1 v0.4S, v17.4S, v20.4S              // ........................*..................................
        smull v27.2D, v5.2S, v4.2S              // ........................*..................................
        smull v1.2D, v7.2S, v16.2S              // .........................*.................................
        smull2 v22.2D, v7.4S, v16.4S            // ..........................*................................
        mul v4.4S, v0.4S, v29.4S                // ...........................*...............................
        uzp1 v5.4S, v27.4S, v19.4S              // ............................*..............................
        smull2 v18.2D, v6.4S, v18.4S            // .............................*.............................
        mul v5.4S, v5.4S, v29.4S                // ..............................*............................
        uzp1 v6.4S, v1.4S, v22.4S               // ..............................*............................
        mul v7.4S, v6.4S, v29.4S                // ................................*..........................
        uzp1 v16.4S, v21.4S, v18.4S             // .................................*.........................
        smlsl v17.2D, v4.2S, v28.2S             // ..................................*........................
        smlsl v27.2D, v5.2S, v28.2S             // ...................................*.......................
        smlsl2 v19.2D, v5.4S, v28.4S            // ....................................*......................
        smlsl v1.2D, v7.2S, v28.2S              // .....................................*.....................
        smlsl2 v22.2D, v7.4S, v28.4S            // ......................................*....................
        mul v2.4S, v16.4S, v29.4S               // .......................................*...................
        uzp2 v27.4S, v27.4S, v19.4S             // ........................................*..................
        smlsl2 v20.2D, v4.4S, v28.4S            // .........................................*.................
        uzp2 v22.4S, v1.4S, v22.4S              // ..........................................*................
        smlsl v21.2D, v2.2S, v28.2S             // ............................................*..............
        sub v0.4S, v27.4S, v22.4S               // ............................................*..............
        uzp2 v7.4S, v17.4S, v20.4S              // .............................................*.............
        smlsl2 v18.2D, v2.4S, v28.4S            // .............................................*.............
        add v6.4S, v27.4S, v22.4S               // ..............................................*............
        sqrdmulh v16.4S, v0.4S, v3.S[1]         // ..............................................*............
        mul v1.4S, v0.4S, v3.S[0]               // ................................................*..........
        uzp2 v2.4S, v21.4S, v18.4S              // .................................................*.........
        add v22.4S, v7.4S, v2.4S                // ...................................................*.......
        mls v1.4S, v16.4S, v28.4S               // ...................................................*.......
        sub v4.4S, v7.4S, v2.4S                 // ....................................................*......
        add v17.4S, v22.4S, v6.4S               // .....................................................*.....
        sub v19.4S, v22.4S, v6.4S               // .....................................................*.....
        str q17, [x5]                           // .......................................................*... // @slothy:writes=["ntt_x5_0"]
        str q19, [x5, #32]                      // .......................................................*... // @slothy:writes=["ntt_x5_32"]
        add v2.4S, v4.4S, v1.4S                 // ........................................................*..
        sub v7.4S, v4.4S, v1.4S                 // ........................................................*..
        str q2, [x5, #16]                       // ..........................................................* // @slothy:writes=["ntt_x5_16"]
        str q7, [x5, #48]                       // ..........................................................* // @slothy:writes=["ntt_x5_48"]

                                                                                   // -------------------- cycle (expected) -------------------->
                                                                                   // 0                        25                       50
                                                                                   // |------------------------|------------------------|--------
        // ldr d<input_1>, [x7]                                                    // .*.........................................................
        // ldr d<input_2>, [x7, #8]                                                // .*.........................................................
        // ldr q<input_3>, [x5]                                                    // ..*........................................................
        // ldr q<input_4>, [x5, #16]                                               // *..........................................................
        // ldr q<input_5>, [x5, #32]                                               // ..*........................................................
        // ldr q<input_6>, [x5, #48]                                               // *..........................................................
        // add v<add_7>.4s, v<input_3>.4s, v<input_5>.4s                           // ......*....................................................
        // sub v<sub_8>.4s, v<input_3>.4s, v<input_5>.4s                           // .......*...................................................
        // add v<add_9>.4s, v<input_4>.4s, v<input_6>.4s                           // ....*......................................................
        // sub v<sub_10>.4s, v<input_4>.4s, v<input_6>.4s                          // ....*......................................................
        // mul v<column_product_11>.4s, v<sub_10>.4s, v<input_1>.s[0]              // ......*....................................................
        // sqrdmulh v<column_quotient_12>.4s, v<sub_10>.4s, v<input_1>.s[1]        // ........*..................................................
        // mls v<column_product_11>.4s, v<column_quotient_12>.4s, v28.4s           // ..............*............................................
        // add v<add_13>.4s, v<add_7>.4s, v<add_9>.4s                              // .........*.................................................
        // sub v<sub_14>.4s, v<add_7>.4s, v<add_9>.4s                              // ..........*................................................
        // add v<add_15>.4s, v<sub_8>.4s, v<column_product_11>.4s                  // ...................*.......................................
        // sub v<sub_16>.4s, v<sub_8>.4s, v<column_product_11>.4s                  // ...................*.......................................
        // ldr q<input_17>, [x8]                                                   // ...*.......................................................
        // ldr q<input_18>, [x8, #16]                                              // ...*.......................................................
        // ldr q<input_19>, [x8, #32]                                              // ....*......................................................
        // ldr q<input_20>, [x8, #48]                                              // ....*......................................................
        // add v<add_21>.4s, v<input_17>.4s, v<input_19>.4s                        // ...........*...............................................
        // sub v<sub_22>.4s, v<input_17>.4s, v<input_19>.4s                        // ............*..............................................
        // add v<add_23>.4s, v<input_18>.4s, v<input_20>.4s                        // .............*.............................................
        // sub v<sub_24>.4s, v<input_18>.4s, v<input_20>.4s                        // ........*..................................................
        // mul v<column_product_25>.4s, v<sub_24>.4s, v<input_1>.s[0]              // ............*..............................................
        // sqrdmulh v<column_quotient_26>.4s, v<sub_24>.4s, v<input_1>.s[1]        // ..........*................................................
        // mls v<column_product_25>.4s, v<column_quotient_26>.4s, v28.4s           // ................*..........................................
        // add v<add_27>.4s, v<add_21>.4s, v<add_23>.4s                            // ...............*...........................................
        // sub v<sub_28>.4s, v<add_21>.4s, v<add_23>.4s                            // ................*..........................................
        // add v<add_29>.4s, v<sub_22>.4s, v<column_product_25>.4s                 // .....................*.....................................
        // sub v<sub_30>.4s, v<sub_22>.4s, v<column_product_25>.4s                 // .....................*.....................................
        // smull v<point_product_31>.2d, v<add_13>.2s, v<add_27>.2s                // ..................*........................................
        // smull2 v<point_product_32>.2d, v<add_13>.4s, v<add_27>.4s               // ....................*......................................
        // uzp1 v<uzp1_33>.4s, v<point_product_31>.4s, v<point_product_32>.4s      // ........................*..................................
        // mul v<mul_34>.4s, v<uzp1_33>.4s, v29.4s                                 // ...........................*...............................
        // smlsl v<point_product_31>.2d, v<mul_34>.2s, v28.2s                      // ..................................*........................
        // smlsl2 v<point_product_32>.2d, v<mul_34>.4s, v28.4s                     // .........................................*.................
        // uzp2 v<uzp2_35>.4s, v<point_product_31>.4s, v<point_product_32>.4s      // .............................................*.............
        // smull v<point_product_36>.2d, v<sub_14>.2s, v<sub_28>.2s                // ......................*....................................
        // smull2 v<point_product_37>.2d, v<sub_14>.4s, v<sub_28>.4s               // .............................*.............................
        // uzp1 v<uzp1_38>.4s, v<point_product_36>.4s, v<point_product_37>.4s      // .................................*.........................
        // mul v<mul_39>.4s, v<uzp1_38>.4s, v29.4s                                 // .......................................*...................
        // smlsl v<point_product_36>.2d, v<mul_39>.2s, v28.2s                      // ............................................*..............
        // smlsl2 v<point_product_37>.2d, v<mul_39>.4s, v28.4s                     // .............................................*.............
        // uzp2 v<uzp2_40>.4s, v<point_product_36>.4s, v<point_product_37>.4s      // .................................................*.........
        // smull v<point_product_41>.2d, v<add_15>.2s, v<add_29>.2s                // ........................*..................................
        // smull2 v<point_product_42>.2d, v<add_15>.4s, v<add_29>.4s               // .......................*...................................
        // uzp1 v<uzp1_43>.4s, v<point_product_41>.4s, v<point_product_42>.4s      // ............................*..............................
        // mul v<mul_44>.4s, v<uzp1_43>.4s, v29.4s                                 // ..............................*............................
        // smlsl v<point_product_41>.2d, v<mul_44>.2s, v28.2s                      // ...................................*.......................
        // smlsl2 v<point_product_42>.2d, v<mul_44>.4s, v28.4s                     // ....................................*......................
        // uzp2 v<uzp2_45>.4s, v<point_product_41>.4s, v<point_product_42>.4s      // ........................................*..................
        // smull v<point_product_46>.2d, v<sub_16>.2s, v<sub_30>.2s                // .........................*.................................
        // smull2 v<point_product_47>.2d, v<sub_16>.4s, v<sub_30>.4s               // ..........................*................................
        // uzp1 v<uzp1_48>.4s, v<point_product_46>.4s, v<point_product_47>.4s      // ..............................*............................
        // mul v<mul_49>.4s, v<uzp1_48>.4s, v29.4s                                 // ................................*..........................
        // smlsl v<point_product_46>.2d, v<mul_49>.2s, v28.2s                      // .....................................*.....................
        // smlsl2 v<point_product_47>.2d, v<mul_49>.4s, v28.4s                     // ......................................*....................
        // uzp2 v<uzp2_50>.4s, v<point_product_46>.4s, v<point_product_47>.4s      // ..........................................*................
        // add v<add_51>.4s, v<uzp2_35>.4s, v<uzp2_40>.4s                          // ...................................................*.......
        // sub v<sub_52>.4s, v<uzp2_35>.4s, v<uzp2_40>.4s                          // ....................................................*......
        // add v<add_53>.4s, v<uzp2_45>.4s, v<uzp2_50>.4s                          // ..............................................*............
        // sub v<sub_54>.4s, v<uzp2_45>.4s, v<uzp2_50>.4s                          // ............................................*..............
        // add v<add_55>.4s, v<add_51>.4s, v<add_53>.4s                            // .....................................................*.....
        // sub v<sub_56>.4s, v<add_51>.4s, v<add_53>.4s                            // .....................................................*.....
        // mul v<column_product_57>.4s, v<sub_54>.4s, v<input_2>.s[0]              // ................................................*..........
        // sqrdmulh v<column_quotient_58>.4s, v<sub_54>.4s, v<input_2>.s[1]        // ..............................................*............
        // mls v<column_product_57>.4s, v<column_quotient_58>.4s, v28.4s           // ...................................................*.......
        // add v<add_59>.4s, v<sub_52>.4s, v<column_product_57>.4s                 // ........................................................*..
        // sub v<sub_60>.4s, v<sub_52>.4s, v<column_product_57>.4s                 // ........................................................*..
        // str q<add_55>, [x5]                                                     // .......................................................*...
        // str q<add_59>, [x5, #16]                                                // ..........................................................*
        // str q<sub_56>, [x5, #32]                                                // .......................................................*...
        // str q<sub_60>, [x5, #48]                                                // ..........................................................*

        slothy_zone11_end:
    add x5, x5, #64
    add x8, x8, #64
    subs x9, x9, #64
    b.ne .Lwntt_spectral_0000
    ret
.Lwntt_spectral_1100:

    // Keep the smallest transforms and the point products in quadrant lanes.
        slothy_zone12_begin:
                                                // Instructions:    79
                                                // Expected cycles: 61
                                                // Expected IPC:    1.30
                                                //
                                                // Cycle bound:     61.0
                                                // IPC bound:       1.30
                                                //
                                                // Wall time:     3.44s
                                                // User time:     3.44s
                                                //
                                                // --------------------- cycle (expected) --------------------->
                                                // 0                        25                       50
                                                // |------------------------|------------------------|----------
        ldr q16, [x5, #16]                      // *............................................................ // @slothy:reads=["ntt_x5_16"]
        ldr q3, [x5, #48]                       // *............................................................ // @slothy:reads=["ntt_x5_48"]
        ldr d4, [x7]                            // .*........................................................... // @slothy:reads=["ntt_x7_0"]
        ldr d19, [x7, #8]                       // .*........................................................... // @slothy:reads=["ntt_x7_8"]
        ldr q6, [x5]                            // ..*.......................................................... // @slothy:reads=["ntt_x5_0"]
        ldr q7, [x5, #32]                       // ..*.......................................................... // @slothy:reads=["ntt_x5_32"]
        ldr q22, [x8]                           // ...*......................................................... // @slothy:reads=["ntt_x8_0"]
        ldr q18, [x8, #16]                      // ...*......................................................... // @slothy:reads=["ntt_x8_16"]
        add v27.4S, v16.4S, v3.4S               // ....*........................................................
        sub v1.4S, v16.4S, v3.4S                // ....*........................................................
        ldr q2, [x8, #32]                       // ....*........................................................ // @slothy:reads=["ntt_x8_32"]
        ldr q20, [x8, #48]                      // ....*........................................................ // @slothy:reads=["ntt_x8_48"]
        add v5.4S, v6.4S, v7.4S                 // ......*......................................................
        mul v3.4S, v1.4S, v4.S[0]               // ......*......................................................
        sub v0.4S, v6.4S, v7.4S                 // .......*.....................................................
        sqrdmulh v1.4S, v1.4S, v4.S[1]          // ........*....................................................
        sub v6.4S, v18.4S, v20.4S               // ........*....................................................
        add v16.4S, v5.4S, v27.4S               // .........*...................................................
        sub v5.4S, v5.4S, v27.4S                // ..........*..................................................
        sqrdmulh v27.4S, v6.4S, v4.S[1]         // ..........*..................................................
        add v7.4S, v22.4S, v2.4S                // ...........*.................................................
        sub v17.4S, v22.4S, v2.4S               // ............*................................................
        mul v21.4S, v6.4S, v4.S[0]              // ............*................................................
        add v6.4S, v18.4S, v20.4S               // .............*...............................................
        mls v3.4S, v1.4S, v28.4S                // ..............*..............................................
        add v20.4S, v7.4S, v6.4S                // ...............*.............................................
        mls v21.4S, v27.4S, v28.4S              // ................*............................................
        sub v18.4S, v7.4S, v6.4S                // ................*............................................
        srshr v1.4S, v20.4S, #28                // .................*...........................................
        srshr v22.4S, v18.4S, #28               // ..................*..........................................
        add v7.4S, v0.4S, v3.4S                 // ...................*.........................................
        mls v20.4S, v1.4S, v28.4S               // ...................*.........................................
        sub v3.4S, v0.4S, v3.4S                 // ....................*........................................
        add v6.4S, v17.4S, v21.4S               // .....................*.......................................
        mls v18.4S, v22.4S, v28.4S              // .....................*.......................................
        sub v4.4S, v17.4S, v21.4S               // ......................*......................................
        smull2 v21.2D, v7.4S, v6.4S             // .......................*.....................................
        smull v17.2D, v16.2S, v20.2S            // ........................*....................................
        smull v27.2D, v7.2S, v6.2S              // .........................*...................................
        smull v1.2D, v3.2S, v4.2S               // ..........................*..................................
        smull2 v22.2D, v3.4S, v4.4S             // ...........................*.................................
        smull2 v16.2D, v16.4S, v20.4S           // ............................*................................
        smull v3.2D, v5.2S, v18.2S              // .............................*...............................
        uzp1 v0.4S, v27.4S, v21.4S              // .............................*...............................
        smull2 v18.2D, v5.4S, v18.4S            // ..............................*..............................
        mul v5.4S, v0.4S, v29.4S                // ...............................*.............................
        uzp1 v20.4S, v1.4S, v22.4S              // ...............................*.............................
        uzp1 v6.4S, v17.4S, v16.4S              // ................................*............................
        mul v0.4S, v20.4S, v29.4S               // .................................*...........................
        uzp1 v20.4S, v3.4S, v18.4S              // ..................................*..........................
        mul v2.4S, v6.4S, v29.4S                // ...................................*.........................
        smlsl v27.2D, v5.2S, v28.2S             // .....................................*.......................
        smlsl2 v21.2D, v5.4S, v28.4S            // ......................................*......................
        smlsl v1.2D, v0.2S, v28.2S              // .......................................*.....................
        smlsl2 v22.2D, v0.4S, v28.4S            // ........................................*....................
        mul v20.4S, v20.4S, v29.4S              // .........................................*...................
        uzp2 v21.4S, v27.4S, v21.4S             // ..........................................*..................
        smlsl v17.2D, v2.2S, v28.2S             // ...........................................*.................
        smlsl2 v16.2D, v2.4S, v28.4S            // ............................................*................
        uzp2 v6.4S, v1.4S, v22.4S               // ............................................*................
        smlsl v3.2D, v20.2S, v28.2S             // ..............................................*..............
        sub v2.4S, v21.4S, v6.4S                // ..............................................*..............
        smlsl2 v18.2D, v20.4S, v28.4S           // ...............................................*.............
        add v22.4S, v21.4S, v6.4S               // ...............................................*.............
        uzp2 v5.4S, v17.4S, v16.4S              // ................................................*............
        sqrdmulh v17.4S, v2.4S, v19.S[1]        // ................................................*............
        mul v21.4S, v2.4S, v19.S[0]             // ..................................................*..........
        uzp2 v27.4S, v3.4S, v18.4S              // ...................................................*.........
        add v1.4S, v5.4S, v27.4S                // .....................................................*.......
        mls v21.4S, v17.4S, v28.4S              // .....................................................*.......
        sub v5.4S, v5.4S, v27.4S                // ......................................................*......
        add v2.4S, v1.4S, v22.4S                // .......................................................*.....
        sub v19.4S, v1.4S, v22.4S               // .......................................................*.....
        str q2, [x5]                            // .........................................................*... // @slothy:writes=["ntt_x5_0"]
        str q19, [x5, #32]                      // .........................................................*... // @slothy:writes=["ntt_x5_32"]
        add v16.4S, v5.4S, v21.4S               // ..........................................................*..
        sub v2.4S, v5.4S, v21.4S                // ..........................................................*..
        str q16, [x5, #16]                      // ............................................................* // @slothy:writes=["ntt_x5_16"]
        str q2, [x5, #48]                       // ............................................................* // @slothy:writes=["ntt_x5_48"]

                                                                                   // --------------------- cycle (expected) --------------------->
                                                                                   // 0                        25                       50
                                                                                   // |------------------------|------------------------|----------
        // ldr d<input_1>, [x7]                                                    // .*...........................................................
        // ldr d<input_2>, [x7, #8]                                                // .*...........................................................
        // ldr q<input_3>, [x5]                                                    // ..*..........................................................
        // ldr q<input_4>, [x5, #16]                                               // *............................................................
        // ldr q<input_5>, [x5, #32]                                               // ..*..........................................................
        // ldr q<input_6>, [x5, #48]                                               // *............................................................
        // add v<add_7>.4s, v<input_3>.4s, v<input_5>.4s                           // ......*......................................................
        // sub v<sub_8>.4s, v<input_3>.4s, v<input_5>.4s                           // .......*.....................................................
        // add v<add_9>.4s, v<input_4>.4s, v<input_6>.4s                           // ....*........................................................
        // sub v<sub_10>.4s, v<input_4>.4s, v<input_6>.4s                          // ....*........................................................
        // mul v<column_product_11>.4s, v<sub_10>.4s, v<input_1>.s[0]              // ......*......................................................
        // sqrdmulh v<column_quotient_12>.4s, v<sub_10>.4s, v<input_1>.s[1]        // ........*....................................................
        // mls v<column_product_11>.4s, v<column_quotient_12>.4s, v28.4s           // ..............*..............................................
        // add v<add_13>.4s, v<add_7>.4s, v<add_9>.4s                              // .........*...................................................
        // sub v<sub_14>.4s, v<add_7>.4s, v<add_9>.4s                              // ..........*..................................................
        // add v<add_15>.4s, v<sub_8>.4s, v<column_product_11>.4s                  // ...................*.........................................
        // sub v<sub_16>.4s, v<sub_8>.4s, v<column_product_11>.4s                  // ....................*........................................
        // ldr q<input_17>, [x8]                                                   // ...*.........................................................
        // ldr q<input_18>, [x8, #16]                                              // ...*.........................................................
        // ldr q<input_19>, [x8, #32]                                              // ....*........................................................
        // ldr q<input_20>, [x8, #48]                                              // ....*........................................................
        // add v<add_21>.4s, v<input_17>.4s, v<input_19>.4s                        // ...........*.................................................
        // sub v<sub_22>.4s, v<input_17>.4s, v<input_19>.4s                        // ............*................................................
        // add v<add_23>.4s, v<input_18>.4s, v<input_20>.4s                        // .............*...............................................
        // sub v<sub_24>.4s, v<input_18>.4s, v<input_20>.4s                        // ........*....................................................
        // mul v<column_product_25>.4s, v<sub_24>.4s, v<input_1>.s[0]              // ............*................................................
        // sqrdmulh v<column_quotient_26>.4s, v<sub_24>.4s, v<input_1>.s[1]        // ..........*..................................................
        // mls v<column_product_25>.4s, v<column_quotient_26>.4s, v28.4s           // ................*............................................
        // add v<add_27>.4s, v<add_21>.4s, v<add_23>.4s                            // ...............*.............................................
        // sub v<sub_28>.4s, v<add_21>.4s, v<add_23>.4s                            // ................*............................................
        // add v<add_29>.4s, v<sub_22>.4s, v<column_product_25>.4s                 // .....................*.......................................
        // sub v<sub_30>.4s, v<sub_22>.4s, v<column_product_25>.4s                 // ......................*......................................
        // srshr v<reduce_quotient_31>.4s, v<add_27>.4s, #28                       // .................*...........................................
        // mls v<add_27>.4s, v<reduce_quotient_31>.4s, v28.4s                      // ...................*.........................................
        // srshr v<reduce_quotient_32>.4s, v<sub_28>.4s, #28                       // ..................*..........................................
        // mls v<sub_28>.4s, v<reduce_quotient_32>.4s, v28.4s                      // .....................*.......................................
        // smull v<point_product_33>.2d, v<add_13>.2s, v<add_27>.2s                // ........................*....................................
        // smull2 v<point_product_34>.2d, v<add_13>.4s, v<add_27>.4s               // ............................*................................
        // uzp1 v<uzp1_35>.4s, v<point_product_33>.4s, v<point_product_34>.4s      // ................................*............................
        // mul v<mul_36>.4s, v<uzp1_35>.4s, v29.4s                                 // ...................................*.........................
        // smlsl v<point_product_33>.2d, v<mul_36>.2s, v28.2s                      // ...........................................*.................
        // smlsl2 v<point_product_34>.2d, v<mul_36>.4s, v28.4s                     // ............................................*................
        // uzp2 v<uzp2_37>.4s, v<point_product_33>.4s, v<point_product_34>.4s      // ................................................*............
        // smull v<point_product_38>.2d, v<sub_14>.2s, v<sub_28>.2s                // .............................*...............................
        // smull2 v<point_product_39>.2d, v<sub_14>.4s, v<sub_28>.4s               // ..............................*..............................
        // uzp1 v<uzp1_40>.4s, v<point_product_38>.4s, v<point_product_39>.4s      // ..................................*..........................
        // mul v<mul_41>.4s, v<uzp1_40>.4s, v29.4s                                 // .........................................*...................
        // smlsl v<point_product_38>.2d, v<mul_41>.2s, v28.2s                      // ..............................................*..............
        // smlsl2 v<point_product_39>.2d, v<mul_41>.4s, v28.4s                     // ...............................................*.............
        // uzp2 v<uzp2_42>.4s, v<point_product_38>.4s, v<point_product_39>.4s      // ...................................................*.........
        // smull v<point_product_43>.2d, v<add_15>.2s, v<add_29>.2s                // .........................*...................................
        // smull2 v<point_product_44>.2d, v<add_15>.4s, v<add_29>.4s               // .......................*.....................................
        // uzp1 v<uzp1_45>.4s, v<point_product_43>.4s, v<point_product_44>.4s      // .............................*...............................
        // mul v<mul_46>.4s, v<uzp1_45>.4s, v29.4s                                 // ...............................*.............................
        // smlsl v<point_product_43>.2d, v<mul_46>.2s, v28.2s                      // .....................................*.......................
        // smlsl2 v<point_product_44>.2d, v<mul_46>.4s, v28.4s                     // ......................................*......................
        // uzp2 v<uzp2_47>.4s, v<point_product_43>.4s, v<point_product_44>.4s      // ..........................................*..................
        // smull v<point_product_48>.2d, v<sub_16>.2s, v<sub_30>.2s                // ..........................*..................................
        // smull2 v<point_product_49>.2d, v<sub_16>.4s, v<sub_30>.4s               // ...........................*.................................
        // uzp1 v<uzp1_50>.4s, v<point_product_48>.4s, v<point_product_49>.4s      // ...............................*.............................
        // mul v<mul_51>.4s, v<uzp1_50>.4s, v29.4s                                 // .................................*...........................
        // smlsl v<point_product_48>.2d, v<mul_51>.2s, v28.2s                      // .......................................*.....................
        // smlsl2 v<point_product_49>.2d, v<mul_51>.4s, v28.4s                     // ........................................*....................
        // uzp2 v<uzp2_52>.4s, v<point_product_48>.4s, v<point_product_49>.4s      // ............................................*................
        // add v<add_53>.4s, v<uzp2_37>.4s, v<uzp2_42>.4s                          // .....................................................*.......
        // sub v<sub_54>.4s, v<uzp2_37>.4s, v<uzp2_42>.4s                          // ......................................................*......
        // add v<add_55>.4s, v<uzp2_47>.4s, v<uzp2_52>.4s                          // ...............................................*.............
        // sub v<sub_56>.4s, v<uzp2_47>.4s, v<uzp2_52>.4s                          // ..............................................*..............
        // add v<add_57>.4s, v<add_53>.4s, v<add_55>.4s                            // .......................................................*.....
        // sub v<sub_58>.4s, v<add_53>.4s, v<add_55>.4s                            // .......................................................*.....
        // mul v<column_product_59>.4s, v<sub_56>.4s, v<input_2>.s[0]              // ..................................................*..........
        // sqrdmulh v<column_quotient_60>.4s, v<sub_56>.4s, v<input_2>.s[1]        // ................................................*............
        // mls v<column_product_59>.4s, v<column_quotient_60>.4s, v28.4s           // .....................................................*.......
        // add v<add_61>.4s, v<sub_54>.4s, v<column_product_59>.4s                 // ..........................................................*..
        // sub v<sub_62>.4s, v<sub_54>.4s, v<column_product_59>.4s                 // ..........................................................*..
        // str q<add_57>, [x5]                                                     // .........................................................*...
        // str q<add_61>, [x5, #16]                                                // ............................................................*
        // str q<sub_58>, [x5, #32]                                                // .........................................................*...
        // str q<sub_62>, [x5, #48]                                                // ............................................................*

        slothy_zone12_end:
    add x5, x5, #64
    add x8, x8, #64
    subs x9, x9, #64
    b.ne .Lwntt_spectral_1100
    ret
.Lwntt_spectral_1111:

    // Keep the smallest transforms and the point products in quadrant lanes.
        slothy_zone13_begin:
                                                // Instructions:    83
                                                // Expected cycles: 64
                                                // Expected IPC:    1.30
                                                //
                                                // Cycle bound:     64.0
                                                // IPC bound:       1.30
                                                //
                                                // Wall time:     2.17s
                                                // User time:     2.17s
                                                //
                                                // ---------------------- cycle (expected) ----------------------->
                                                // 0                        25                       50
                                                // |------------------------|------------------------|-------------
        ldr q5, [x8, #16]                       // *............................................................... // @slothy:reads=["ntt_x8_16"]
        ldr q2, [x8, #48]                       // *............................................................... // @slothy:reads=["ntt_x8_48"]
        ldr q27, [x5, #32]                      // .*.............................................................. // @slothy:reads=["ntt_x5_32"]
        ldr d16, [x7]                           // .*.............................................................. // @slothy:reads=["ntt_x7_0"]
        ldr q21, [x5, #16]                      // ..*............................................................. // @slothy:reads=["ntt_x5_16"]
        ldr q6, [x5, #48]                       // ..*............................................................. // @slothy:reads=["ntt_x5_48"]
        ldr q7, [x8, #32]                       // ...*............................................................ // @slothy:reads=["ntt_x8_32"]
        add v3.4S, v5.4S, v2.4S                 // ....*...........................................................
        ldr q4, [x8]                            // ....*........................................................... // @slothy:reads=["ntt_x8_0"]
        sub v2.4S, v5.4S, v2.4S                 // ....*...........................................................
        sqrdmulh v1.4S, v2.4S, v16.S[1]         // ......*.........................................................
        sub v0.4S, v21.4S, v6.4S                // ......*.........................................................
        add v20.4S, v21.4S, v6.4S               // .......*........................................................
        mul v21.4S, v0.4S, v16.S[0]             // ........*.......................................................
        mul v18.4S, v2.4S, v16.S[0]             // ..........*.....................................................
        add v19.4S, v4.4S, v7.4S                // ..........*.....................................................
        mls v18.4S, v1.4S, v28.4S               // ............*...................................................
        add v6.4S, v19.4S, v3.4S                // ............*...................................................
        sub v3.4S, v19.4S, v3.4S                // .............*..................................................
        sqrdmulh v17.4S, v0.4S, v16.S[1]        // ..............*.................................................
        srshr v22.4S, v6.4S, #28                // ..............*.................................................
        sub v2.4S, v4.4S, v7.4S                 // ...............*................................................
        mls v6.4S, v22.4S, v28.4S               // ................*...............................................
        srshr v16.4S, v3.4S, #28                // ................*...............................................
        sub v1.4S, v2.4S, v18.4S                // .................*..............................................
        mls v3.4S, v16.4S, v28.4S               // ..................*.............................................
        add v16.4S, v2.4S, v18.4S               // ..................*.............................................
        ldr q2, [x5]                            // ..................*............................................. // @slothy:reads=["ntt_x5_0"]
        srshr v5.4S, v1.4S, #28                 // ...................*............................................
        mls v21.4S, v17.4S, v28.4S              // ....................*...........................................
        srshr v7.4S, v16.4S, #28                // ....................*...........................................
        add v0.4S, v2.4S, v27.4S                // ......................*.........................................
        mls v1.4S, v5.4S, v28.4S                // ......................*.........................................
        sub v27.4S, v2.4S, v27.4S               // .......................*........................................
        mls v16.4S, v7.4S, v28.4S               // ........................*.......................................
        add v4.4S, v0.4S, v20.4S                // ........................*.......................................
        sub v2.4S, v27.4S, v21.4S               // .........................*......................................
        add v18.4S, v27.4S, v21.4S              // ..........................*.....................................
        smull2 v27.2D, v4.4S, v6.4S             // ..........................*.....................................
        sub v7.4S, v0.4S, v20.4S                // ...........................*....................................
        smull2 v19.2D, v2.4S, v1.4S             // ...........................*....................................
        smull v1.2D, v2.2S, v1.2S               // ............................*...................................
        smull2 v5.2D, v18.4S, v16.4S            // .............................*..................................
        smull v18.2D, v18.2S, v16.2S            // ..............................*.................................
        smull v22.2D, v7.2S, v3.2S              // ...............................*................................
        smull2 v0.2D, v7.4S, v3.4S              // ................................*...............................
        uzp1 v21.4S, v1.4S, v19.4S              // ................................*...............................
        smull v16.2D, v4.2S, v6.2S              // .................................*..............................
        mul v6.4S, v21.4S, v29.4S               // ..................................*.............................
        uzp1 v21.4S, v18.4S, v5.4S              // ..................................*.............................
        uzp1 v2.4S, v22.4S, v0.4S               // ....................................*...........................
        mul v21.4S, v21.4S, v29.4S              // ....................................*...........................
        uzp1 v17.4S, v16.4S, v27.4S             // .....................................*..........................
        mul v2.4S, v2.4S, v29.4S                // ......................................*.........................
        smlsl v1.2D, v6.2S, v28.2S              // ........................................*.......................
        smlsl v18.2D, v21.2S, v28.2S            // .........................................*......................
        smlsl2 v5.2D, v21.4S, v28.4S            // ..........................................*.....................
        smlsl2 v19.2D, v6.4S, v28.4S            // ...........................................*....................
        mul v3.4S, v17.4S, v29.4S               // ............................................*...................
        ldr d17, [x7, #8]                       // .............................................*.................. // @slothy:reads=["ntt_x7_8"]
        uzp2 v18.4S, v18.4S, v5.4S              // ..............................................*.................
        smlsl v22.2D, v2.2S, v28.2S             // ..............................................*.................
        smlsl2 v0.2D, v2.4S, v28.4S             // ...............................................*................
        uzp2 v2.4S, v1.4S, v19.4S               // ...............................................*................
        sub v21.4S, v18.4S, v2.4S               // .................................................*..............
        smlsl v16.2D, v3.2S, v28.2S             // .................................................*..............
        smlsl2 v27.2D, v3.4S, v28.4S            // ..................................................*.............
        uzp2 v7.4S, v22.4S, v0.4S               // ...................................................*............
        sqrdmulh v0.4S, v21.4S, v17.S[1]        // ...................................................*............
        mul v17.4S, v21.4S, v17.S[0]            // .....................................................*..........
        uzp2 v6.4S, v16.4S, v27.4S              // ......................................................*.........
        mls v17.4S, v0.4S, v28.4S               // ........................................................*.......
        add v1.4S, v6.4S, v7.4S                 // ........................................................*.......
        sub v0.4S, v6.4S, v7.4S                 // .........................................................*......
        add v2.4S, v18.4S, v2.4S                // ..........................................................*.....
        add v21.4S, v1.4S, v2.4S                // ............................................................*...
        sub v7.4S, v1.4S, v2.4S                 // ............................................................*...
        add v22.4S, v0.4S, v17.4S               // .............................................................*..
        sub v19.4S, v0.4S, v17.4S               // .............................................................*..
        str q21, [x5]                           // ..............................................................*. // @slothy:writes=["ntt_x5_0"]
        str q7, [x5, #32]                       // ..............................................................*. // @slothy:writes=["ntt_x5_32"]
        str q22, [x5, #16]                      // ...............................................................* // @slothy:writes=["ntt_x5_16"]
        str q19, [x5, #48]                      // ...............................................................* // @slothy:writes=["ntt_x5_48"]

                                                                                   // ---------------------- cycle (expected) ----------------------->
                                                                                   // 0                        25                       50
                                                                                   // |------------------------|------------------------|-------------
        // ldr d<input_1>, [x7]                                                    // .*..............................................................
        // ldr d<input_2>, [x7, #8]                                                // .............................................*..................
        // ldr q<input_3>, [x5]                                                    // ..................*.............................................
        // ldr q<input_4>, [x5, #16]                                               // ..*.............................................................
        // ldr q<input_5>, [x5, #32]                                               // .*..............................................................
        // ldr q<input_6>, [x5, #48]                                               // ..*.............................................................
        // add v<add_7>.4s, v<input_3>.4s, v<input_5>.4s                           // ......................*.........................................
        // sub v<sub_8>.4s, v<input_3>.4s, v<input_5>.4s                           // .......................*........................................
        // add v<add_9>.4s, v<input_4>.4s, v<input_6>.4s                           // .......*........................................................
        // sub v<sub_10>.4s, v<input_4>.4s, v<input_6>.4s                          // ......*.........................................................
        // mul v<column_product_11>.4s, v<sub_10>.4s, v<input_1>.s[0]              // ........*.......................................................
        // sqrdmulh v<column_quotient_12>.4s, v<sub_10>.4s, v<input_1>.s[1]        // ..............*.................................................
        // mls v<column_product_11>.4s, v<column_quotient_12>.4s, v28.4s           // ....................*...........................................
        // add v<add_13>.4s, v<add_7>.4s, v<add_9>.4s                              // ........................*.......................................
        // sub v<sub_14>.4s, v<add_7>.4s, v<add_9>.4s                              // ...........................*....................................
        // add v<add_15>.4s, v<sub_8>.4s, v<column_product_11>.4s                  // ..........................*.....................................
        // sub v<sub_16>.4s, v<sub_8>.4s, v<column_product_11>.4s                  // .........................*......................................
        // ldr q<input_17>, [x8]                                                   // ....*...........................................................
        // ldr q<input_18>, [x8, #16]                                              // *...............................................................
        // ldr q<input_19>, [x8, #32]                                              // ...*............................................................
        // ldr q<input_20>, [x8, #48]                                              // *...............................................................
        // add v<add_21>.4s, v<input_17>.4s, v<input_19>.4s                        // ..........*.....................................................
        // sub v<sub_22>.4s, v<input_17>.4s, v<input_19>.4s                        // ...............*................................................
        // add v<add_23>.4s, v<input_18>.4s, v<input_20>.4s                        // ....*...........................................................
        // sub v<sub_24>.4s, v<input_18>.4s, v<input_20>.4s                        // ....*...........................................................
        // mul v<column_product_25>.4s, v<sub_24>.4s, v<input_1>.s[0]              // ..........*.....................................................
        // sqrdmulh v<column_quotient_26>.4s, v<sub_24>.4s, v<input_1>.s[1]        // ......*.........................................................
        // mls v<column_product_25>.4s, v<column_quotient_26>.4s, v28.4s           // ............*...................................................
        // add v<add_27>.4s, v<add_21>.4s, v<add_23>.4s                            // ............*...................................................
        // sub v<sub_28>.4s, v<add_21>.4s, v<add_23>.4s                            // .............*..................................................
        // add v<add_29>.4s, v<sub_22>.4s, v<column_product_25>.4s                 // ..................*.............................................
        // sub v<sub_30>.4s, v<sub_22>.4s, v<column_product_25>.4s                 // .................*..............................................
        // srshr v<reduce_quotient_31>.4s, v<add_27>.4s, #28                       // ..............*.................................................
        // mls v<add_27>.4s, v<reduce_quotient_31>.4s, v28.4s                      // ................*...............................................
        // srshr v<reduce_quotient_32>.4s, v<sub_28>.4s, #28                       // ................*...............................................
        // mls v<sub_28>.4s, v<reduce_quotient_32>.4s, v28.4s                      // ..................*.............................................
        // srshr v<reduce_quotient_33>.4s, v<add_29>.4s, #28                       // ....................*...........................................
        // mls v<add_29>.4s, v<reduce_quotient_33>.4s, v28.4s                      // ........................*.......................................
        // srshr v<reduce_quotient_34>.4s, v<sub_30>.4s, #28                       // ...................*............................................
        // mls v<sub_30>.4s, v<reduce_quotient_34>.4s, v28.4s                      // ......................*.........................................
        // smull v<point_product_35>.2d, v<add_13>.2s, v<add_27>.2s                // .................................*..............................
        // smull2 v<point_product_36>.2d, v<add_13>.4s, v<add_27>.4s               // ..........................*.....................................
        // uzp1 v<uzp1_37>.4s, v<point_product_35>.4s, v<point_product_36>.4s      // .....................................*..........................
        // mul v<mul_38>.4s, v<uzp1_37>.4s, v29.4s                                 // ............................................*...................
        // smlsl v<point_product_35>.2d, v<mul_38>.2s, v28.2s                      // .................................................*..............
        // smlsl2 v<point_product_36>.2d, v<mul_38>.4s, v28.4s                     // ..................................................*.............
        // uzp2 v<uzp2_39>.4s, v<point_product_35>.4s, v<point_product_36>.4s      // ......................................................*.........
        // smull v<point_product_40>.2d, v<sub_14>.2s, v<sub_28>.2s                // ...............................*................................
        // smull2 v<point_product_41>.2d, v<sub_14>.4s, v<sub_28>.4s               // ................................*...............................
        // uzp1 v<uzp1_42>.4s, v<point_product_40>.4s, v<point_product_41>.4s      // ....................................*...........................
        // mul v<mul_43>.4s, v<uzp1_42>.4s, v29.4s                                 // ......................................*.........................
        // smlsl v<point_product_40>.2d, v<mul_43>.2s, v28.2s                      // ..............................................*.................
        // smlsl2 v<point_product_41>.2d, v<mul_43>.4s, v28.4s                     // ...............................................*................
        // uzp2 v<uzp2_44>.4s, v<point_product_40>.4s, v<point_product_41>.4s      // ...................................................*............
        // smull v<point_product_45>.2d, v<add_15>.2s, v<add_29>.2s                // ..............................*.................................
        // smull2 v<point_product_46>.2d, v<add_15>.4s, v<add_29>.4s               // .............................*..................................
        // uzp1 v<uzp1_47>.4s, v<point_product_45>.4s, v<point_product_46>.4s      // ..................................*.............................
        // mul v<mul_48>.4s, v<uzp1_47>.4s, v29.4s                                 // ....................................*...........................
        // smlsl v<point_product_45>.2d, v<mul_48>.2s, v28.2s                      // .........................................*......................
        // smlsl2 v<point_product_46>.2d, v<mul_48>.4s, v28.4s                     // ..........................................*.....................
        // uzp2 v<uzp2_49>.4s, v<point_product_45>.4s, v<point_product_46>.4s      // ..............................................*.................
        // smull v<point_product_50>.2d, v<sub_16>.2s, v<sub_30>.2s                // ............................*...................................
        // smull2 v<point_product_51>.2d, v<sub_16>.4s, v<sub_30>.4s               // ...........................*....................................
        // uzp1 v<uzp1_52>.4s, v<point_product_50>.4s, v<point_product_51>.4s      // ................................*...............................
        // mul v<mul_53>.4s, v<uzp1_52>.4s, v29.4s                                 // ..................................*.............................
        // smlsl v<point_product_50>.2d, v<mul_53>.2s, v28.2s                      // ........................................*.......................
        // smlsl2 v<point_product_51>.2d, v<mul_53>.4s, v28.4s                     // ...........................................*....................
        // uzp2 v<uzp2_54>.4s, v<point_product_50>.4s, v<point_product_51>.4s      // ...............................................*................
        // add v<add_55>.4s, v<uzp2_39>.4s, v<uzp2_44>.4s                          // ........................................................*.......
        // sub v<sub_56>.4s, v<uzp2_39>.4s, v<uzp2_44>.4s                          // .........................................................*......
        // add v<add_57>.4s, v<uzp2_49>.4s, v<uzp2_54>.4s                          // ..........................................................*.....
        // sub v<sub_58>.4s, v<uzp2_49>.4s, v<uzp2_54>.4s                          // .................................................*..............
        // add v<add_59>.4s, v<add_55>.4s, v<add_57>.4s                            // ............................................................*...
        // sub v<sub_60>.4s, v<add_55>.4s, v<add_57>.4s                            // ............................................................*...
        // mul v<column_product_61>.4s, v<sub_58>.4s, v<input_2>.s[0]              // .....................................................*..........
        // sqrdmulh v<column_quotient_62>.4s, v<sub_58>.4s, v<input_2>.s[1]        // ...................................................*............
        // mls v<column_product_61>.4s, v<column_quotient_62>.4s, v28.4s           // ........................................................*.......
        // add v<add_63>.4s, v<sub_56>.4s, v<column_product_61>.4s                 // .............................................................*..
        // sub v<sub_64>.4s, v<sub_56>.4s, v<column_product_61>.4s                 // .............................................................*..
        // str q<add_59>, [x5]                                                     // ..............................................................*.
        // str q<add_63>, [x5, #16]                                                // ...............................................................*
        // str q<sub_60>, [x5, #32]                                                // ..............................................................*.
        // str q<sub_64>, [x5, #48]                                                // ...............................................................*

        slothy_zone13_end:
    add x5, x5, #64
    add x8, x8, #64
    subs x9, x9, #64
    b.ne .Lwntt_spectral_1111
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
                                                 // Wall time:     4.02s
                                                 // User time:     4.02s
                                                 //
                                                 // ------------------------- cycle (expected) ------------------------->
                                                 // 0                        25                       50
                                                 // |------------------------|------------------------|------------------
        ldr q19, [x12]                           // *.................................................................... // @slothy:reads=["ntt_x12_0"]
        ldr q27, [x10]                           // *.................................................................... // @slothy:reads=["ntt_x10_0"]
        ldr q0, [x8]                             // .*................................................................... // @slothy:reads=["ntt_x8_0"]
        ldr q16, [x6]                            // .*................................................................... // @slothy:reads=["ntt_x6_0"]
        ldr q21, [x5]                            // ..*.................................................................. // @slothy:reads=["ntt_x5_0"]
        shadd v2.4S, v27.4S, v19.4S              // ....*................................................................
        shadd v7.4S, v0.4S, v16.4S               // .....*...............................................................
        add v17.4S, v0.4S, v16.4S                // .....*...............................................................
        sshr v4.4S, v21.4S, #1                   // ......*..............................................................
        add v6.4S, v17.4S, v27.4S                // .......*.............................................................
        add v3.4S, v7.4S, v2.4S                  // .......*.............................................................
        ldr q5, [x7]                             // .......*............................................................. // @slothy:reads=["ntt_x7_0"]
        add v20.4S, v6.4S, v19.4S                // .........*...........................................................
        add v2.4S, v3.4S, v4.4S                  // .........*...........................................................
        add v17.4S, v20.4S, v21.4S               // ...........*.........................................................
        add v2.4S, v2.4S, v5.4S                  // ...........*.........................................................
        ldr q21, [x7, #80]                       // ...........*......................................................... // @slothy:reads=["ntt_x7_80"]
        sshr v2.4S, v2.4S, #27                   // .............*.......................................................
        ldr q4, [x7, #32]                        // ..............*...................................................... // @slothy:reads=["ntt_x7_32"]
        mls v17.4S, v2.4S, v28.4S                // ...............*.....................................................
        ldr q18, [x7, #96]                       // ................*.................................................... // @slothy:reads=["ntt_x7_96"]
        sshr v2.4S, v17.4S, #31                  // ....................*................................................
        smull v22.2D, v17.2S, v21.S[0]           // ....................*................................................
        smull2 v20.2D, v17.4S, v21.S[0]          // .....................*...............................................
        zip1 v5.4S, v17.4S, v2.4S                // ......................*..............................................
        zip2 v6.4S, v17.4S, v2.4S                // .......................*.............................................
        smlal v22.2D, v0.2S, v21.S[1]            // .......................*.............................................
        ldr q2, [x7, #16]                        // .......................*............................................. // @slothy:reads=["ntt_x7_16"]
        smlal v22.2D, v16.2S, v21.S[2]           // ........................*............................................
        shl v1.2D, v5.2D, #3                     // ........................*............................................
        smlal v22.2D, v27.2S, v21.S[3]           // .........................*...........................................
        umov x27, v5.d[0]                        // .........................*...........................................
        smlal v22.2D, v19.2S, v18.S[0]           // ..........................*..........................................
        smlal2 v20.2D, v0.4S, v21.S[1]           // ...........................*.........................................
        add x28, x11, x27                        // ...........................*.........................................
        ldr q7, [x7, #48]                        // ...........................*......................................... // @slothy:reads=["ntt_x7_48"]
        smlal2 v20.2D, v16.4S, v21.S[2]          // ............................*........................................
        ext v3.16B, v24.16B, v1.16B, #8          // ............................*........................................
        smlal2 v20.2D, v27.4S, v21.S[3]          // .............................*.......................................
        smlal2 v20.2D, v19.4S, v18.S[0]          // ..............................*......................................
        ext v21.16B, v23.16B, v22.16B, #8        // ..............................*......................................
        smlal v3.2D, v17.2S, v7.S[0]             // ...............................*.....................................
        shl v18.2D, v6.2D, #3                    // ...............................*.....................................
        smlal v21.2D, v17.2S, v2.S[0]            // ................................*....................................
        ext v1.16B, v1.16B, v18.16B, #8          // .................................*...................................
        smlal v3.2D, v0.2S, v7.S[1]              // .................................*...................................
        smlal v3.2D, v16.2S, v7.S[2]             // ..................................*..................................
        mov v24.16B, v18.16B                     // ..................................*..................................
        ext v18.16B, v22.16B, v20.16B, #8        // ...................................*.................................
        smlal v21.2D, v0.2S, v2.S[1]             // ...................................*.................................
        ldr q22, [x7, #64]                       // ...................................*................................. // @slothy:reads=["ntt_x7_64"]
        smlal v21.2D, v16.2S, v2.S[2]            // ....................................*................................
        smlal v21.2D, v27.2S, v2.S[3]            // .....................................*...............................
        smlal v21.2D, v19.2S, v4.S[0]            // ......................................*..............................
        smlal v3.2D, v27.2S, v7.S[3]             // .......................................*.............................
        smlal v3.2D, v19.2S, v22.S[0]            // ........................................*............................
        umov x27, v5.d[1]                        // .........................................*...........................
        smlal2 v18.2D, v17.4S, v2.S[0]           // ..........................................*..........................
        umov x19, v21.d[0]                       // ..........................................*..........................
        smlal2 v18.2D, v0.4S, v2.S[1]            // ...........................................*.........................
        umov x26, v21.d[1]                       // ...........................................*.........................
        smlal2 v1.2D, v17.4S, v7.S[0]            // ............................................*........................
        add x25, x19, x28, asr   #13             // ............................................*........................
        umov x17, v3.d[0]                        // ............................................*........................
        smlal2 v1.2D, v0.4S, v7.S[1]             // .............................................*.......................
        smlal2 v1.2D, v16.4S, v7.S[2]            // ..............................................*......................
        umov x20, v3.d[1]                        // ..............................................*......................
        add x19, x17, x25, asr   #32             // ..............................................*......................
        smlal2 v1.2D, v27.4S, v7.S[3]            // ...............................................*.....................
        asr x11, x19, #19                        // ................................................*....................
        umov x23, v6.d[0]                        // ................................................*....................
        bfi x25, x19, #32, #32                   // ................................................*....................
        smlal2 v18.2D, v16.4S, v2.S[2]           // ................................................*....................
        add x16, x11, x27                        // .................................................*...................
        smlal2 v18.2D, v27.4S, v2.S[3]           // .................................................*...................
        add x19, x26, x16, asr   #13             // ..................................................*..................
        smlal2 v18.2D, v19.4S, v4.S[0]           // ..................................................*..................
        smlal2 v1.2D, v19.4S, v22.S[0]           // ...................................................*.................
        and x27, x16, #8191                      // ...................................................*.................
        mov v23.16B, v20.16B                     // ....................................................*................
        add x21, x20, x19, asr   #32             // ....................................................*................
        umov x24, v18.d[0]                       // ......................................................*..............
        asr x11, x21, #19                        // ......................................................*..............
        bfi x19, x21, #32, #32                   // .......................................................*.............
        add x21, x11, x23                        // .......................................................*.............
        umov x23, v1.d[0]                        // ........................................................*............
        add x16, x24, x21, asr   #13             // ........................................................*............
        and x22, x28, #8191                      // .........................................................*...........
        orr x20, x22, x25, lsl   #13             // ..........................................................*..........
        umov x22, v1.d[1]                        // ..........................................................*..........
        add x24, x23, x16, asr   #32             // ..........................................................*..........
        str x20, [x0, #0]                        // ...........................................................*......... // @slothy:writes=["ntt_x0_0"]
        umov x20, v6.d[1]                        // ...........................................................*.........
        orr x23, x27, x19, lsl   #13             // ...........................................................*.........
        str x23, [x0, #8]                        // ............................................................*........ // @slothy:writes=["ntt_x0_8"]
        umov x23, v18.d[1]                       // ............................................................*........
        asr x11, x24, #19                        // ............................................................*........
        add x26, x11, x20                        // .............................................................*.......
        bfi x16, x24, #32, #32                   // .............................................................*.......
        add x25, x23, x26, asr   #13             // ..............................................................*......
        and x24, x26, #8191                      // ...............................................................*.....
        add x17, x22, x25, asr   #32             // ................................................................*....
        bfi x25, x17, #32, #32                   // ..................................................................*..
        and x23, x21, #8191                      // ..................................................................*..
        orr x20, x24, x25, lsl   #13             // ...................................................................*.
        orr x26, x23, x16, lsl   #13             // ...................................................................*.
        str x20, [x0, #24]                       // ....................................................................* // @slothy:writes=["ntt_x0_24"]
        asr x11, x17, #19                        // ....................................................................*
        str x26, [x0, #16]                       // ....................................................................* // @slothy:writes=["ntt_x0_16"]

                                                                                               // ------------------------- cycle (expected) ------------------------->
                                                                                               // 0                        25                       50
                                                                                               // |------------------------|------------------------|------------------
        // ldr q<input_1>, [x8]                                                                // .*...................................................................
        // ldr q<input_2>, [x6]                                                                // .*...................................................................
        // ldr q<input_3>, [x10]                                                               // *....................................................................
        // ldr q<input_4>, [x12]                                                               // *....................................................................
        // ldr q<input_5>, [x5]                                                                // ..*..................................................................
        // add v<add_6>.4s, v<input_1>.4s, v<input_2>.4s                                       // .....*...............................................................
        // add v<add_7>.4s, v<add_6>.4s, v<input_3>.4s                                         // .......*.............................................................
        // add v<add_8>.4s, v<add_7>.4s, v<input_4>.4s                                         // .........*...........................................................
        // add v<add_9>.4s, v<add_8>.4s, v<input_5>.4s                                         // ...........*.........................................................
        // ldr q<input_10>, [x7]                                                               // .......*.............................................................
        // shadd v<shadd_11>.4s, v<input_1>.4s, v<input_2>.4s                                  // .....*...............................................................
        // shadd v<shadd_12>.4s, v<input_3>.4s, v<input_4>.4s                                  // ....*................................................................
        // sshr v<half_residue_13>.4s, v<input_5>.4s, #1                                       // ......*..............................................................
        // add v<add_14>.4s, v<shadd_11>.4s, v<shadd_12>.4s                                    // .......*.............................................................
        // add v<add_15>.4s, v<add_14>.4s, v<half_residue_13>.4s                               // .........*...........................................................
        // add v<add_16>.4s, v<add_15>.4s, v<input_10>.4s                                      // ...........*.........................................................
        // sshr v<crt_quotient_17>.4s, v<add_16>.4s, #27                                       // .............*.......................................................
        // mls v<add_9>.4s, v<crt_quotient_17>.4s, v28.4s                                      // ...............*.....................................................
        // sshr v<crt_sum_sign_18>.4s, v<add_9>.4s, #31                                        // ....................*................................................
        // zip1 v<zip1_19>.4s, v<add_9>.4s, v<crt_sum_sign_18>.4s                              // ......................*..............................................
        // zip2 v<zip2_20>.4s, v<add_9>.4s, v<crt_sum_sign_18>.4s                              // .......................*.............................................
        // ldr q<input_21>, [x7, #80]                                                          // ...........*.........................................................
        // ldr q<input_22>, [x7, #96]                                                          // ................*....................................................
        // smull v<crt_chunk_23>.2d, v<add_9>.2s, v<input_21>.s[0]                             // ....................*................................................
        // smlal v<crt_chunk_23>.2d, v<input_1>.2s, v<input_21>.s[1]                           // .......................*.............................................
        // smlal v<crt_chunk_23>.2d, v<input_2>.2s, v<input_21>.s[2]                           // ........................*............................................
        // smlal v<crt_chunk_23>.2d, v<input_3>.2s, v<input_21>.s[3]                           // .........................*...........................................
        // smlal v<crt_chunk_23>.2d, v<input_4>.2s, v<input_22>.s[0]                           // ..........................*..........................................
        // smull2 v<crt_chunk_24>.2d, v<add_9>.4s, v<input_21>.s[0]                            // .....................*...............................................
        // smlal2 v<crt_chunk_24>.2d, v<input_1>.4s, v<input_21>.s[1]                          // ...........................*.........................................
        // smlal2 v<crt_chunk_24>.2d, v<input_2>.4s, v<input_21>.s[2]                          // ............................*........................................
        // smlal2 v<crt_chunk_24>.2d, v<input_3>.4s, v<input_21>.s[3]                          // .............................*.......................................
        // smlal2 v<crt_chunk_24>.2d, v<input_4>.4s, v<input_22>.s[0]                          // ..............................*......................................
        // shl v<crt_upper_25>.2d, v<zip1_19>.2d, #3                                           // ........................*............................................
        // shl v<crt_upper_26>.2d, v<zip2_20>.2d, #3                                           // ...............................*.....................................
        // ext v<previous_crt_upper_27>.16b, v23.16b, v<crt_chunk_23>.16b, #8                  // ..............................*......................................
        // ext v<previous_crt_upper_28>.16b, v<crt_chunk_23>.16b, v<crt_chunk_24>.16b, #8      // ...................................*.................................
        // mov v23.16b, v<crt_chunk_24>.16b                                                    // ....................................................*................
        // ldr q<input_29>, [x7, #16]                                                          // .......................*.............................................
        // ldr q<input_30>, [x7, #32]                                                          // ..............*......................................................
        // smlal v<previous_crt_upper_27>.2d, v<add_9>.2s, v<input_29>.s[0]                    // ................................*....................................
        // smlal v<previous_crt_upper_27>.2d, v<input_1>.2s, v<input_29>.s[1]                  // ...................................*.................................
        // smlal v<previous_crt_upper_27>.2d, v<input_2>.2s, v<input_29>.s[2]                  // ....................................*................................
        // smlal v<previous_crt_upper_27>.2d, v<input_3>.2s, v<input_29>.s[3]                  // .....................................*...............................
        // smlal v<previous_crt_upper_27>.2d, v<input_4>.2s, v<input_30>.s[0]                  // ......................................*..............................
        // smlal2 v<previous_crt_upper_28>.2d, v<add_9>.4s, v<input_29>.s[0]                   // ..........................................*..........................
        // smlal2 v<previous_crt_upper_28>.2d, v<input_1>.4s, v<input_29>.s[1]                 // ...........................................*.........................
        // smlal2 v<previous_crt_upper_28>.2d, v<input_2>.4s, v<input_29>.s[2]                 // ................................................*....................
        // smlal2 v<previous_crt_upper_28>.2d, v<input_3>.4s, v<input_29>.s[3]                 // .................................................*...................
        // smlal2 v<previous_crt_upper_28>.2d, v<input_4>.4s, v<input_30>.s[0]                 // ..................................................*..................
        // ext v<previous_crt_upper_31>.16b, v24.16b, v<crt_upper_25>.16b, #8                  // ............................*........................................
        // ext v<previous_crt_upper_32>.16b, v<crt_upper_25>.16b, v<crt_upper_26>.16b, #8      // .................................*...................................
        // mov v24.16b, v<crt_upper_26>.16b                                                    // ..................................*..................................
        // ldr q<input_33>, [x7, #48]                                                          // ...........................*.........................................
        // ldr q<input_34>, [x7, #64]                                                          // ...................................*.................................
        // smlal v<previous_crt_upper_31>.2d, v<add_9>.2s, v<input_33>.s[0]                    // ...............................*.....................................
        // smlal v<previous_crt_upper_31>.2d, v<input_1>.2s, v<input_33>.s[1]                  // .................................*...................................
        // smlal v<previous_crt_upper_31>.2d, v<input_2>.2s, v<input_33>.s[2]                  // ..................................*..................................
        // smlal v<previous_crt_upper_31>.2d, v<input_3>.2s, v<input_33>.s[3]                  // .......................................*.............................
        // smlal v<previous_crt_upper_31>.2d, v<input_4>.2s, v<input_34>.s[0]                  // ........................................*............................
        // smlal2 v<previous_crt_upper_32>.2d, v<add_9>.4s, v<input_33>.s[0]                   // ............................................*........................
        // smlal2 v<previous_crt_upper_32>.2d, v<input_1>.4s, v<input_33>.s[1]                 // .............................................*.......................
        // smlal2 v<previous_crt_upper_32>.2d, v<input_2>.4s, v<input_33>.s[2]                 // ..............................................*......................
        // smlal2 v<previous_crt_upper_32>.2d, v<input_3>.4s, v<input_33>.s[3]                 // ...............................................*.....................
        // smlal2 v<previous_crt_upper_32>.2d, v<input_4>.4s, v<input_34>.s[0]                 // ...................................................*.................
        // umov x<umov_35>, v<previous_crt_upper_27>.d[0]                                      // ..........................................*..........................
        // umov x<umov_36>, v<previous_crt_upper_31>.d[0]                                      // ............................................*........................
        // umov x<umov_37>, v<zip1_19>.d[0]                                                    // .........................*...........................................
        // add x<add_38>, x11, x<umov_37>                                                      // ...........................*.........................................
        // add x<umov_35>, x<umov_35>, x<add_38>, asr #13                                      // ............................................*........................
        // add x<umov_36>, x<umov_36>, x<umov_35>, asr #32                                     // ..............................................*......................
        // asr x11, x<umov_36>, #19                                                            // ................................................*....................
        // bfi x<umov_35>, x<umov_36>, #32, #32                                                // ................................................*....................
        // and x<and_39>, x<add_38>, #8191                                                     // .........................................................*...........
        // orr x<orr_40>, x<and_39>, x<umov_35>, lsl #13                                       // ..........................................................*..........
        // str x<orr_40>, [x0, #0]                                                             // ...........................................................*.........
        // umov x<umov_41>, v<previous_crt_upper_27>.d[1]                                      // ...........................................*.........................
        // umov x<umov_42>, v<previous_crt_upper_31>.d[1]                                      // ..............................................*......................
        // umov x<umov_43>, v<zip1_19>.d[1]                                                    // .........................................*...........................
        // add x<add_44>, x11, x<umov_43>                                                      // .................................................*...................
        // add x<umov_41>, x<umov_41>, x<add_44>, asr #13                                      // ..................................................*..................
        // add x<umov_42>, x<umov_42>, x<umov_41>, asr #32                                     // ....................................................*................
        // asr x11, x<umov_42>, #19                                                            // ......................................................*..............
        // bfi x<umov_41>, x<umov_42>, #32, #32                                                // .......................................................*.............
        // and x<and_45>, x<add_44>, #8191                                                     // ...................................................*.................
        // orr x<orr_46>, x<and_45>, x<umov_41>, lsl #13                                       // ...........................................................*.........
        // str x<orr_46>, [x0, #8]                                                             // ............................................................*........
        // umov x<umov_47>, v<previous_crt_upper_28>.d[0]                                      // ......................................................*..............
        // umov x<umov_48>, v<previous_crt_upper_32>.d[0]                                      // ........................................................*............
        // umov x<umov_49>, v<zip2_20>.d[0]                                                    // ................................................*....................
        // add x<add_50>, x11, x<umov_49>                                                      // .......................................................*.............
        // add x<umov_47>, x<umov_47>, x<add_50>, asr #13                                      // ........................................................*............
        // add x<umov_48>, x<umov_48>, x<umov_47>, asr #32                                     // ..........................................................*..........
        // asr x11, x<umov_48>, #19                                                            // ............................................................*........
        // bfi x<umov_47>, x<umov_48>, #32, #32                                                // .............................................................*.......
        // and x<and_51>, x<add_50>, #8191                                                     // ..................................................................*..
        // orr x<orr_52>, x<and_51>, x<umov_47>, lsl #13                                       // ...................................................................*.
        // str x<orr_52>, [x0, #16]                                                            // ....................................................................*
        // umov x<umov_53>, v<previous_crt_upper_28>.d[1]                                      // ............................................................*........
        // umov x<umov_54>, v<previous_crt_upper_32>.d[1]                                      // ..........................................................*..........
        // umov x<umov_55>, v<zip2_20>.d[1]                                                    // ...........................................................*.........
        // add x<add_56>, x11, x<umov_55>                                                      // .............................................................*.......
        // add x<umov_53>, x<umov_53>, x<add_56>, asr #13                                      // ..............................................................*......
        // add x<umov_54>, x<umov_54>, x<umov_53>, asr #32                                     // ................................................................*....
        // asr x11, x<umov_54>, #19                                                            // ....................................................................*
        // bfi x<umov_53>, x<umov_54>, #32, #32                                                // ..................................................................*..
        // and x<and_57>, x<add_56>, #8191                                                     // ...............................................................*.....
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
    add sp, sp, #12, lsl #12
    ldr x30, [sp, #80]
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #96
    ret
.size mul65536, .-mul65536

.section .rodata
.p2align 4
.Lwntt_constants0:
    .word 268369921, 268369921, 268369921, 268369921
    .word 4026597377, 4026597377, 4026597377, 4026597377
    .word -65178504, -65178504, -65178504, -65178504
    .word -521555363, -521555363, -521555363, -521555363
    .word 8, 8, 8, 8
    .word 2147483648, 2147483648, 2147483648, 2147483648
    .word 1048560, 1048560, 1048560, 1048560
    .word 8390528, 8390528, 8390528, 8390528
    .word 117962872, 117962872, 117962872, 117962872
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
.Lwntt_f0_pair2048:
    .word 1, -132467399, 28242170, 69017626
    .word 8, -1059997977, 225992533, 552275839
    .word -75074761, -78767945, 110403916, -108319109
    .word -600744752, -630297439, 883447010, -866764481
    .word 1, 28242170, 71064168, -19223387
    .word 8, 225992533, 568652173, -153824650
    .word 71064168, 23586243, -19223387, 67784869
    .word 568652173, 188736021, -153824650, 542411375
    .word -101483624, 19637177, -1562592, 119720513
    .word -812067248, 157135779, -12503789, 957997987
    .word 39593842, -128003797, -64217206, -57455860
    .word 316828085, -1024280441, -513863101, -459759124
    .word 39593842, -79325117, -128003797, 15655486
    .word 316828085, -634755903, -1024280441, 125274472
    .word 29274521, -58903295, -73081523, 103368916
    .word 234253358, -471341432, -584794954, 827153267
    .word -102773617, 87088032, -37051834, 44144526
    .word -822389712, 696874389, -296487055, 353242448
    .word -64217206, 84798700, -57455860, -59214954
    .word -513863101, 678555260, -459759124, -473835313
    .word -66148505, -121970089, -92650808, -27298769
    .word -529317266, -975998989, -741387464, -218443482
    .word 49823188, -77389872, 120936039, -42156432
    .word 398682837, -619270163, 967724569, -337333812
    .word -102773617, -94792077, 87088032, 123335487
    .word -822389712, -758521799, 696874389, 986924841
    .word -3179002, 122969043, -99693395, -326097
    .word -25438226, 983992573, -797741918, -2609413
    .word -47600907, 51974898, 2419351, -64764693
    .word -380900248, 415900721, 19359534, -518244066
    .word -37051834, 24153860, 44144526, -5267255
    .word -296487055, 193278066, 353242448, -42148330
    .word 130557622, -36331533, -134100899, -69313946
    .word 1044716030, -290723240, -1073069168, -554646978
    .word 122985686, 118377542, -21625356, -107197955
    .word 984125749, 947251595, -173045095, -857793059
    .word 49823188, 77916555, -77389872, -121355275
    .word 398682837, 623484656, -619270163, -971079276
    .word 78852289, 104215821, 114486793, 112174557
    .word 630972356, 833930161, 916118002, 897615597
    .word -51997749, 65413984, 83853696, 97439895
    .word -416083573, 523439663, 670993382, 779709516
    .word 120936039, 120318911, -42156432, -59894768
    .word 967724569, 962786340, -337333812, -479275153
    .word 42733001, -66582189, -6010959, 133289352
    .word 341947490, -532787585, -48099415, 1066575206
    .word 66112528, 72621624, 87844233, 110201077
    .word 529029380, 581114864, 702925474, 881823902
    .word -47600907, -64830196, 51974898, 49989629
    .word -380900248, -518768218, 415900721, 400014690
    .word -33383981, -62456195, 66298746, 132448369
    .word -267137066, -499771573, 530519487, 1059845699
    .word -90670588, 98861208, -133081916, -10143115
    .word -725541836, 791082797, -1064915313, -81164735
    .word 2419351, 78460783, -64764693, -23776027
    .word 19359534, 627839543, -518244066, -190254664
    .word 27692847, 27439037, -74093574, -58671364
    .word 221596876, 219565900, -592893339, -469485531
    .word 111284191, 58711370, 53818192, -40718170
    .word 890490930, 469805657, 430650674, -325824906
    .word 122985686, -95713937, 118377542, -100724661
    .word 984125749, -765898480, 947251595, -805994061
    .word -112472991, -34932582, 68559335, -77119896
    .word -900003652, -279528899, 548608616, -617109827
    .word -73825164, -8411857, 9757140, 34971158
    .word -590745535, -67311289, 78076181, 279837583
    .word -21625356, 54916848, -107197955, -4720828
    .word -173045095, 439442068, -857793059, -37775846
    .word 104174682, -97171493, 30930936, 80381167
    .word 833600969, -777561776, 247507914, 643206366
    .word -34809444, 69773246, 132703565, -26344019
    .word -278543555, 558322275, 1061887766, -210803617
    .word -51997749, 18205961, 65413984, 9793208
    .word -416083573, 145683255, 523439663, 78364796
    .word 46529833, 105172600, 78049958, -3260661
    .word 372329563, 841586262, 624552140, -26091658
    .word -133035932, 35754446, -14542514, 101003336
    .word -1064547351, 286105417, -116368522, 808224005
    .word 83853696, -58661398, 97439895, -93513491
    .word 670993382, -469405783, 779709516, -748290613
    .word 91898237, 44047649, 126063290, 64464693
    .word 735365426, 352467242, 1008752594, 515843480
    .word 115504656, -9842125, 104784816, 43194148
    .word 924262895, -78756227, 838483233, 345637567
    .word 66112528, -79843127, 72621624, -61322741
    .word 529029380, -638900995, 581114864, -490701726
    .word 25574347, -67209795, 84058929, -62253302
    .word 204644737, -537809659, 672635647, -498148032
    .word 62061822, 75073484, 54284329, 61574386
    .word 496615818, 600734533, 434380680, 492715378
    .word 87844233, -99543252, 110201077, -18433789
    .word 702925474, -796540481, 881823902, -147506324
    .word 69161747, 36492987, -53222994, 7301415
    .word 553429088, 292015188, -425887927, 58425584
    .word 128164980, 131304314, 96648403, -49675259
    .word 1025570220, 1050691024, 773376034, -397499116
    .word -90670588, 70325928, 98861208, -128011618
    .word -725541836, 562744811, 791082797, -1024343024
    .word 105446074, -129268062, 77981460, -106762890
    .word 843774589, -1034397030, 624004022, -854311689
    .word -69574326, 12196542, -6576175, -48471700
    .word -556730526, 97596163, -52622247, -387868293
    .word -133081916, -77783793, -10143115, -56207397
    .word -1064915313, -622422300, -81164735, -449768981
    .word -29871855, 79230237, 66310724, 40916099
    .word -239033197, 633996678, 530615335, 327408725
    .word 119224607, -99392088, -47751177, 103019692
    .word 954029770, -795330874, -382102701, 824358792
    .word 111284191, -43819650, 58711370, 122538584
    .word 890490930, -350642805, 469805657, 980548060
    .word -102065274, -127163336, 131491239, 132190398
    .word -816721584, -1017555111, 1052186790, 1057781427
    .word -102579498, -100229847, 117496916, 103234978
    .word -820836380, -802034582, 940204867, 826081501
    .word 53818192, 60839173, -40718170, -101579460
    .word 430650674, 486832238, -325824906, -812834123
    .word -108810259, 73217275, 113948404, 64518939
    .word -870694641, 585881235, 911809838, 516277554
    .word 120670867, 56155754, 123954975, -130696933
    .word 965602675, 449355736, 991881955, -1045830790
    .word -73825164, -107513427, -8411857, -52844710
    .word -590745535, -860317451, -67311289, -422860916
    .word 72052889, 102034957, -14568946, 19058782
    .word 576563873, 816478989, -116580029, 152507489
    .word -7802111, 67225153, 119707826, -93469550
    .word -62432130, 537932553, 957896466, -747939000
    .word 9757140, 128297265, 34971158, -99277398
    .word 78076181, 1026628758, 279837583, -794413130
    .word -59283803, 130154791, 68493159, 50376784
    .word -474386239, 1041492595, 548079078, 403112687
    .word -33165861, 85252512, 34119889, -67620310
    .word -265391680, 682186643, 273025768, -541094581
    .word -34809444, 90149574, 69773246, 57946842
    .word -278543555, 721372706, 558322275, 463687939
    .word 78462606, -19904170, -65324949, 76624935
    .word 627854130, -159272244, -522727209, 613149172
    .word -47713731, 13458851, 78488715, 97318594
    .word -381803060, 107697101, 628063053, 778738871
    .word 132703565, 94436408, -26344019, 98445813
    .word 1061887766, 755675752, -210803617, 787758825
    .word 99962405, -91458750, 11500489, 100027171
    .word 799894524, -731848671, 92026379, 800412778
    .word 4690923, -40158424, 37667151, 85678851
    .word 37536548, -321345844, 301410793, 685598188
    .word -133035932, 1807449, 35754446, -92379159
    .word -1064547351, 14463123, 286105417, -739213741
    .word 42982065, -65498827, 126188511, 40741603
    .word 343940489, -524118573, 1009754606, 326012416
    .word 87759933, 4839268, 21713495, -55567611
    .word 702250909, 38723598, 173750379, -444649443
    .word -14542514, 63127701, 101003336, 25322265
    .word -116368522, 505144933, 808224005, 202627589
    .word -40475021, 72369588, -67970382, 19700796
    .word -323879239, 579098083, -543895841, 157644855
    .word 91114882, 92160417, 63703579, 47375162
    .word 729097055, 737463378, 509753082, 379093847
    .word 115504656, 58625277, -9842125, 32160642
    .word 924262895, 469116745, -78756227, 257347964
    .word -92760331, 121712648, 61345534, 12711531
    .word -742263862, 973938958, 490884115, 101717081
    .word 83571649, -34256894, 106640438, 93740850
    .word 668736455, -274122075, 853331834, 750109930
    .word 104784816, 129325164, 43194148, -112070980
    .word 838483233, 1034853958, 345637567, -896786779
    .word 3883583, 92441360, -96828143, -121414397
    .word 31076251, 739711471, -774814305, -971552368
    .word -95727610, -71598752, -106338196, 102496964
    .word -766007891, -572929889, -850913307, 820175947
    .word 62061822, 73685379, 75073484, -101783683
    .word 496615818, 589626982, 600734533, -814468306
    .word 19095174, -83977288, 62408001, 83847912
    .word 152798696, -671982360, 499385927, 670947099
    .word -46265048, -102915173, -123185272, -18298478
    .word -370210766, -823522436, -985722827, -146423571
    .word 54284329, -1855205, 61574386, -81838336
    .word 434380680, -14845264, 492715378, -654866565
    .word -63350037, -86359417, 42980173, -94686133
    .word -506924055, -691044045, 343925349, -757674040
    .word -41084242, -58644800, 96142103, -42585458
    .word -328754197, -469272967, 769324645, -340766858
    .word 128164980, 2486257, 131304314, -86752434
    .word 1025570220, 19894913, 1050691024, -694188949
    .word 97617150, -112825183, -40550456, -3395282
    .word 781127902, -902821876, -324482866, -27168889
    .word -39264098, 109479656, 59208162, -109902969
    .word -314189489, 876051124, 473780963, -879438455
    .word 96648403, 32319537, -49675259, -12891648
    .word 773376034, 258619435, -397499116, -103158369
    .word 72738487, 51550886, -129101436, -82321748
    .word 582049996, 412507796, -1033063697, -658734805
    .word 6323336, 113309038, -9446767, 73698550
    .word 50599041, 906693661, -75592591, 589732375
    .word -69574326, -35522695, 12196542, -108321085
    .word -556730526, -284250956, 97596163, -866780293
    .word -93509205, -86776671, -68736878, -129856203
    .word -748256317, -694382892, -550029306, -1039103307
    .word -84873119, -89982925, 68136911, 50222736
    .word -679150758, -720039188, 545228398, 401880002
    .word -6576175, 34052825, -48471700, 54393228
    .word -52622247, 272489125, -387868293, 435252085
    .word -80159028, 3021514, -101414187, -8474832
    .word -641428820, 24178015, -811511616, -67815212
    .word -124918999, 129490303, 39153512, -8950678
    .word -999596030, 1036175393, 313304585, -71622910
    .word 119224607, 86350556, -99392088, -38415865
    .word 954029770, 690973140, -795330874, -307401968
    .word 70982951, -53432143, -5829490, 105793954
    .word 568002278, -427561528, -46647308, 846558308
    .word -84893967, -79136411, -75673633, -125267062
    .word -679317582, -633245887, -605536898, -1002381214
    .word -47751177, 9067201, 103019692, -73072346
    .word -382102701, 72555321, 824358792, -584721520
    .word -15417588, -58726750, 29987725, 72509307
    .word -123370823, -469928727, 239960383, 580216108
    .word -71460019, 82155735, -58071669, 95861179
    .word -571819754, 657406377, -464686799, 767076704
    .word -102579498, -133098101, -100229847, -75689102
    .word -820836380, -1065044825, -802034582, -605660680
    .word 119480423, -123867358, -87074609, -14135718
    .word 956076798, -991180848, -696766979, -113113359
    .word -125976015, 100457939, 12328961, 58483920
    .word -1008054223, 803859764, 98655774, 467985613
    .word 117496916, -97163404, 103234978, -119878395
    .word 940204867, -777497048, 826081501, -959261351
    .word -74998629, -13527354, 63483304, -73099736
    .word -600135547, -108245259, 507990451, -584940694
    .word 74680748, 66242139, 2795054, 61664240
    .word 597591878, 530066521, 22365892, 493434386
    .word 120670867, 94856770, 56155754, -115053845
    .word 965602675, 759039470, 449355736, -920655526
    .word 86517113, 24347842, -95282463, -36213609
    .word 692305921, 194830301, -762445845, -289779618
    .word 94135184, -62844488, 27244461, 103731033
    .word 753265372, -502878675, 218008912, 830050910
    .word 123954975, -115050087, -130696933, 12905978
    .word 991881955, -920625455, -1045830790, 103273037
    .word 56700993, -110378476, 58786546, -112360014
    .word 453718713, -883243440, 470407212, -899099615
    .word 75324254, 61040039, -13250338, -60072008
    .word 602741183, 488439558, -106028589, -480693419
    .word -7802111, 43977927, 67225153, -6001670
    .word -62432130, 351909330, 537932553, -48025085
    .word 112745081, -134161265, 107527972, -102243739
    .word 902180904, -1073552214, 860433840, -818149653
    .word -71274504, 42355602, 7055647, -31267878
    .word -570335272, 338927561, 56458960, -250204108
    .word 119707826, 110720332, -93469550, -8650362
    .word 957896466, 885978956, -747939000, -69219795
    .word -39141691, -120261431, 7460524, 50174239
    .word -313209994, -962326387, 59698767, 401491931
    .word 109254766, -79852752, -33479018, -17231623
    .word 874251565, -638978014, -267897548, -137886647
    .word -33165861, -72351531, 85252512, 46312994
    .word -265391680, -578953592, 682186643, 370594428
    .word -131798756, -25360705, -119568150, -131309632
    .word -1054647526, -202935184, -956778785, -1050733579
    .word 99790517, 64884498, 90597117, -43104106
    .word 798519084, 519202741, 724953924, -344917055
    .word 34119889, 7376627, -67620310, -127102737
    .word 273025768, 59027427, -541094581, -1017070200
    .word 77337691, -1352703, 61997323, -4721397
    .word 618852613, -10824267, 496099700, -37780400
    .word 114407843, -59284831, 19493867, 21116414
    .word 915486248, -474394465, 155989019, 168972564
    .word -47713731, -83905910, 13458851, -41388380
    .word -381803060, -671411196, 107697101, -331187895
    .word -89995519, 50606491, -23606744, 98139687
    .word -720139965, 404950791, -188900069, 785309219
    .word 105312654, -78649100, 98142515, 39269267
    .word 842706968, -629346447, 785331848, 314230851
    .word 78488715, -128052734, 97318594, -46197346
    .word 628063053, -1024672032, 778738871, -369669018
    .word 81777479, -123720956, -95251863, -79336225
    .word 654379590, -990009346, -762200985, -634844789
    .word -118939950, -126945619, 41086336, -112003761
    .word -951751958, -1015812949, 328770953, -896248895
    .word 4690923, 81160963, -40158424, -4457103
    .word 37536548, 649446258, -321345844, -35665531
    .word 115957373, 26068775, 20857483, -20041783
    .word 927885515, 208601127, 166900611, -160373417
    .word 35289455, 44301230, 22463657, -47879495
    .word 282384580, 354496386, 179753140, -383129496
    .word 37667151, 114071698, 85678851, 62435894
    .word 301410793, 912796431, 685598188, 499609125
    .word -124400208, 120080647, -11100143, -44888494
    .word -995444689, 960879762, -88822829, -359195645
    .word -76707105, 27056737, 18399308, 25853611
    .word -613806693, 216506753, 147230408, 206879395
    .word 87759933, 29779638, 4839268, 55581691
    .word 702250909, 238295281, 38723598, 444762111
    .word -96332896, -102698816, -34481514, 21628090
    .word -770851361, -821791158, -275919474, 173066972
    .word -18186460, 45686070, 18729522, 131023241
    .word -145527209, 365577811, 149872765, 1048441891
    .word 21713495, 102785717, -55567611, 8259535
    .word 173750379, 822486535, -444649443, 66092416
    .word 78607636, 30753487, 34855849, 41610257
    .word 629014654, 246087975, 278914885, 332963345
    .word 99093252, -32087335, 13860432, 16128104
    .word 792939602, -256761365, 110910533, 129056339
    .word 91114882, 56257750, 92160417, 29594281
    .word 729097055, 450171904, 737463378, 236812063
    .word 57801361, -21649526, -129576773, 12632169
    .word 462523807, -173238502, -1036867322, 101082030
    .word -72061017, -81506359, -18203709, -12097645
    .word -576628912, -652210101, -145665234, -96804794
    .word 63703579, -4643973, 47375162, -5739737
    .word 509753082, -37160856, 379093847, -45929109
    .word 26687688, -105443909, -43575145, -122025398
    .word 213553640, -843757264, -348686287, -976441569
    .word -121675103, 10003248, -122008382, 26067051
    .word -973638525, 80045526, -976305408, 208587332
    .word 83571649, 50162577, -34256894, -95654178
    .word 668736455, 401398612, -274122075, -765420291
    .word 47877183, 107830842, -5299132, -87605824
    .word 383110996, 862857391, -42403408, -701017736
    .word 133782759, -17861009, 86730411, 71847431
    .word 1070523426, -142922965, 694012722, 574919807
    .word 106640438, 113049121, 93740850, 92902456
    .word 853331834, 904613818, 750109930, 743401140
    .word -85021501, -55641516, -123335450, -33583351
    .word -680338104, -445240828, -986924545, -268732415
    .word 100099056, -95560742, 67012048, 35918322
    .word 800987999, -764672621, 536227297, 287416745
    .word -95727610, 116527240, -71598752, -110983418
    .word -766007891, 932445564, -572929889, -888084158
    .word -52673254, 94178347, -49057739, 17758040
    .word -421488933, 753610760, -392557750, 142099012
    .word -108349160, -100123291, -10130658, 91029450
    .word -867004948, -801181926, -81065055, 728413433
    .word -106338196, -21253452, 102496964, 75195548
    .word -850913307, -170069136, 820175947, 601711284
    .word 15927889, -98269185, -23892097, -103896237
    .word 127454228, -786345456, -191183451, -831372865
    .word -47317233, -25944135, -84143174, 36946189
    .word -378630302, -207603764, -673309772, 295641689
    .word -46265048, -73481957, -102915173, -82779345
    .word -370210766, -587999208, -823522436, -662396475
    .word -25800822, 84669572, 99187435, -35286245
    .word -206456980, 677521984, 793693250, -282358894
    .word 48587502, 24688427, -91452641, 69584498
    .word 388794935, 197555647, -731799787, 556811922
    .word -123185272, 2873515, -18298478, 40126913
    .word -985722827, 22993734, -146423571, 321093695
    .word 85922744, -95968828, -95434564, -20917227
    .word 687549808, -767938106, -763662950, -167378679
    .word 111341228, -117274103, -118518376, 74454717
    .word 890947337, -938421927, -948378542, 595783189
    .word -41084242, -62027985, -58644800, -110055875
    .word -328754197, -496345056, -469272967, -880662002
    .word -76642651, 65889055, -5292226, -34402629
    .word -613290935, 527241159, -42348147, -275288240
    .word -92744225, 42719459, -34339674, -9810331
    .word -742134983, 341839128, -274784477, -78501813
    .word 96142103, -50523873, -42585458, 5368199
    .word 769324645, -404289686, -340766858, 42956079
    .word 118841873, -44896056, 65593170, -47531240
    .word 950967150, -359256156, 524873501, -380342776
    .word 70582130, 50986641, -47994339, -1613379
    .word 564794927, 407992734, -384048472, -12910184
    .word -39264098, -93978858, 109479656, 94741537
    .word -314189489, -752014458, 876051124, 758117380
    .word 33727019, -89028484, -82934386, -58491201
    .word 269882040, -712401796, -663637106, -468043875
    .word 131414476, 98085790, -97765534, -49286409
    .word 1051572536, 784877938, -782315264, -394387557
    .word 59208162, -22997488, -109902969, -12551837
    .word 473780963, -184024831, -879438455, -100439217
    .word 32225581, 133808889, 107562680, -67241659
    .word 257867603, 1070732517, 860711571, -538064633
    .word -67307067, 68267735, -113201512, -97007849
    .word -538588025, 546275246, -905833243, -776252304
    .word 6323336, 56132215, 113309038, 83809662
    .word 50599041, 449167378, 906693661, 670641024
    .word 103143177, -126413069, -85340443, -115132688
    .word 825346914, -1011551509, -682890263, -921286424
    .word -124730815, 56094099, 37011073, 83725194
    .word -998090191, 448862376, 296160888, 669965115
    .word -9446767, 107940029, 73698550, 19817676
    .word -75592591, 863731101, 589732375, 158580123
    .word 98878775, 121145061, 49504466, 127918992
    .word 791223367, 969397154, 396132439, 1023601835
    .word 88552238, 1698059, -28824907, -43078133
    .word 708590897, 13587789, -230655568, -344709220
    .word -84873119, 116513948, -89982925, -56387579
    .word -679150758, 932339202, -720039188, -451210789
    .word -82776351, -79834640, 23405380, -24365404
    .word -662372518, -638833083, 187288764, -194970832
    .word -75074761, 110403916, -101483624, -1562592
    .word -600744752, 883447010, -812067248, -12503789
    .word 68136911, 55947412, 50222736, 104290760
    .word 545228398, 447688593, 401880002, 834529820
    .word -11101448, -5161923, 82684352, 1592710
    .word -88833271, -41305468, 661636346, 12744791
    .word 29274521, -73081523, -66148505, -92650808
    .word 234253358, -584794954, -529317266, -741387464
    .word -124918999, -81414740, 129490303, -121608761
    .word -999596030, -651476970, 1036175393, -973107659
    .word 82771912, 104121890, -61644903, 133573372
    .word 662336997, 833178530, -493279652, 1068847921
    .word -3179002, -99693395, 130557622, -134100899
    .word -25438226, -797741918, 1044716030, -1073069168
    .word 39153512, -106743034, -8950678, -37377133
    .word 313304585, -854152802, -71622910, -299090083
    .word -108083129, -29901564, -91704337, -55944760
    .word -864876180, -239270927, -733813847, -447667372
    .word 78852289, 114486793, 42733001, -6010959
    .word 630972356, 916118002, 341947490, -48099415
    .word -84893967, 1991289, -79136411, 63661975
    .word -679317582, 15934202, -633245887, 509420168
    .word -57538295, -81263879, 131377029, -120466187
    .word -460418765, -650269787, 1051272887, -963964835
    .word -33383981, 66298746, 27692847, -74093574
    .word -267137066, 530519487, 221596876, -592893339
    .word -75673633, -16351380, -125267062, -107024087
    .word -605536898, -130842984, -1002381214, -856401775
    .word -108965460, 131471427, -81527994, -91397014
    .word -871936552, 1052028255, -652383223, -731354663
    .word -112472991, 68559335, 104174682, 30930936
    .word -900003652, 548608616, 833600969, 247507914
    .word -71460019, -6828726, 82155735, 99012968
    .word -571819754, -54643148, 657406377, 792297173
    .word 40758458, 59257554, 5905084, 108878234
    .word 326147289, 474176196, 47252208, 871238573
    .word 46529833, 78049958, 91898237, 126063290
    .word 372329563, 624552140, 735365426, 1008752594
    .word -58071669, 30998914, 95861179, -25652741
    .word -464686799, 248051871, 767076704, -205272042
    .word 71295013, -2487567, 34019410, 124558832
    .word 570499384, -19905396, 272221739, 996713991
    .word 25574347, 84058929, 69161747, -53222994
    .word 204644737, 672635647, 553429088, -425887927
    .word -125976015, -48885659, 100457939, 17642100
    .word -1008054223, -391180774, 803859764, 141171265
    .word -69075086, -2017030, 14237844, -31243956
    .word -552735631, -16140180, 113930567, -250012685
    .word 105446074, 77981460, -29871855, 66310724
    .word 843774589, 624004022, -239033197, 530615335
    .word 12328961, -114052864, 58483920, -58589536
    .word 98655774, -912645722, 467985613, -468830747
    .word 101839787, -37015572, 44547301, 62094530
    .word 814917247, -296196889, 356465434, 496877546
    .word -102065274, 131491239, -108810259, 113948404
    .word -816721584, 1052186790, -870694641, 911809838
    .word 74680748, 31964447, 66242139, -77829020
    .word 597591878, 255778021, 530066521, -622784205
    .word -105996489, 90701762, 67321994, 69205492
    .word -848178984, 725791288, 538707470, 553779134
    .word 72052889, -14568946, -59283803, 68493159
    .word 576563873, -116580029, -474386239, 548079078
    .word 2795054, 75993973, 61664240, -64771890
    .word 22365892, 608100244, 493434386, -518301657
    .word -106542036, 93757293, 21739535, 10310370
    .word -852544426, 750241506, 173958750, 82503102
    .word 78462606, -65324949, 99962405, 11500489
    .word 627854130, -522727209, 799894524, 92026379
    .word 94135184, 20118393, -62844488, -85740049
    .word 753265372, 160986447, -502878675, -686087891
    .word 36955649, -46120362, -76925614, -56723699
    .word 295717388, -369052995, -615555192, -453900406
    .word 42982065, 126188511, -40475021, -67970382
    .word 343940489, 1009754606, -323879239, -543895841
    .word 27244461, 118581568, 103731033, -55222727
    .word 218008912, 948884202, 830050910, -441889698
    .word 25065602, 78612624, 10112777, 12591284
    .word 200573783, 629054567, 80921972, 100754870
    .word -92760331, 61345534, 3883583, -96828143
    .word -742263862, 490884115, 31076251, -774814305
    .word 75324254, -122609533, 61040039, 103641604
    .word 602741183, -981115791, 488439558, 829335303
    .word -17079898, 9205704, 80505160, 60600589
    .word -136672551, 73663616, 644198553, 484923100
    .word 19095174, 62408001, -63350037, 42980173
    .word 152798696, 499385927, -506924055, 343925349
    .word -13250338, 35629855, -60072008, 131659168
    .word -106028589, 285108445, -480693419, 1053530550
    .word -22541719, 509728, 66505970, -74472522
    .word -180377789, 4078820, 532177684, -595925663
    .word 97617150, -40550456, 72738487, -129101436
    .word 781127902, -324482866, 582049996, -1033063697
    .word -71274504, -62688241, 42355602, -25030552
    .word -570335272, -501628394, 338927561, -200293315
    .word -128108241, -102230592, 132750946, 23946816
    .word -1025116197, -818044451, 1062266907, 191621310
    .word -93509205, -68736878, -80159028, -101414187
    .word -748256317, -550029306, -641428820, -811511616
    .word 7055647, 129677075, -31267878, 74931497
    .word 56458960, 1037669934, -250204108, 599598360
    .word 23486645, -133273987, -10720790, 49235988
    .word 187939043, -1066452256, -85787264, 393984090
    .word 70982951, -5829490, -15417588, 29987725
    .word 568002278, -46647308, -123370823, 239960383
    .word 109254766, 16652121, -79852752, 45842328
    .word 874251565, 133249499, -638978014, 366828180
    .word 59966873, 39654323, 75537498, 80502729
    .word 479852134, 317312052, 604447552, 644179100
    .word 119480423, -87074609, -74998629, 63483304
    .word 956076798, -696766979, -600135547, 507990451
    .word -33479018, 8748458, -17231623, 133565368
    .word -267897548, 70004755, -137886647, 1068783874
    .word 44942358, 23442787, -50138453, -128627235
    .word 359626662, 187588093, -401205573, -1029269163
    .word 86517113, -95282463, 56700993, 58786546
    .word 692305921, -762445845, 453718713, 470407212
    .word 99790517, -112756762, 64884498, 90687088
    .word 798519084, -902274374, 519202741, 725673868
    .word 18533839, -92420698, -108115637, -43447238
    .word 148306919, -739546135, -865136308, -347662781
    .word 112745081, 107527972, -39141691, 7460524
    .word 902180904, 860433840, -313209994, 59698767
    .word 90597117, 6760936, -43104106, -84700854
    .word 724953924, 54100696, -344917055, -677772301
    .word -94666956, -108391208, -83231671, -89987026
    .word -757520587, -867341414, -666015967, -720072004
    .word -131798756, -119568150, 77337691, 61997323
    .word -1054647526, -956778785, 618852613, 496099700
    .word 114407843, 37504237, -59284831, -25278905
    .word 915486248, 300107163, -474394465, -202280624
    .word 11695616, -85566308, -123440080, 65803974
    .word 93587776, -684697624, -987761789, 526560345
    .word -89995519, -23606744, 81777479, -95251863
    .word -720139965, -188900069, 654379590, -762200985
    .word 19493867, -50083600, 21116414, -113269084
    .word 155989019, -400766642, 168972564, -906373951
    .word -9720223, 77804235, -35924353, 118946466
    .word -77780773, 622585876, -287465005, 951804099
    .word 115957373, 20857483, -124400208, -11100143
    .word 927885515, 166900611, -995444689, -88822829
    .word 105312654, -98410858, -78649100, -129694458
    .word 842706968, -787479117, -629346447, -1037809031
    .word -73648196, 51159533, 98889920, 74918627
    .word -589329445, 409376208, 791312549, 599495375
    .word -96332896, -34481514, 78607636, 34855849
    .word -770851361, -275919474, 629014654, 278914885
    .word 98142515, 108382823, 39269267, -18338102
    .word 785331848, 867274318, 314230851, -146740641
    .word 10571783, -87202745, -32260862, 54690936
    .word 84594917, -697792317, -258149920, 437634331
    .word 57801361, -129576773, 26687688, -43575145
    .word 462523807, -1036867322, 213553640, -348686287
    .word -118939950, -6257752, -126945619, 100343421
    .word -951751958, -50074241, -1015812949, 802943396
    .word -62045777, -23328014, 62117518, -73071114
    .word -496487427, -186669685, 497061495, -584711662
    .word 47877183, -5299132, -85021501, -123335450
    .word 383110996, -42403408, -680338104, -986924545
    .word 41086336, -98577128, -112003761, -18422700
    .word 328770953, -788809602, -896248895, -147417590
    .word -133503098, 41535530, 124590349, -13228372
    .word -1068285592, 332365383, 996966188, -105852819
    .word -52673254, -49057739, 15927889, -23892097
    .word -421488933, -392557750, 127454228, -191183451
    .word 35289455, 60051251, 44301230, -31540722
    .word 282384580, 480527322, 354496386, -252387393
    .word -76573097, 104546781, -117221766, 84779248
    .word -612734367, 836578488, -938003129, 678399606
    .word -25800822, 99187435, 85922744, -95434564
    .word -206456980, 793693250, 687549808, -763662950
    .word 22463657, 108164959, -47879495, -53284215
    .word 179753140, 865530980, -383129496, -426377815
    .word 78777967, -72677507, 21080194, -61524942
    .word 630377634, -581562037, 168682734, -492319729
    .word -76642651, -5292226, 118841873, 65593170
    .word -613290935, -42348147, 950967150, 524873501
    .word -76707105, -69412414, 27056737, 3341663
    .word -613806693, -555434914, 216506753, 26739832
    .word -68315815, -51010463, -86901749, 66412546
    .word -546659980, -408183357, -695383761, 531430110
    .word 33727019, -82934386, 32225581, 107562680
    .word 269882040, -663637106, 257867603, 860711571
    .word 18399308, 43000087, 25853611, 8836114
    .word 147230408, 344084700, 206879395, 70706174
    .word -50725340, -11535049, 119169851, -30974588
    .word -405901816, -92302927, 953591615, -247857215
    .word 103143177, -85340443, 98878775, 49504466
    .word 825346914, -682890263, 791223367, 396132439
    .word -18186460, 16697663, 45686070, -46282885
    .word -145527209, 133613924, 365577811, -370353497
    .word 88202115, 17682401, 126520315, -83194655
    .word 705789229, 141493752, 1012409687, -665719767
    .word -82776351, 23405380, -11101448, 82684352
    .word -662372518, 187288764, -88833271, 661636346
    .word 18729522, -128159746, 131023241, 84756916
    .word 149872765, -1025528337, 1048441891, 678220907
    .word -116401819, 123018041, 57599709, 94206887
    .word -931441951, 984384653, 460910197, 753839136
    .word 82771912, -61644903, -108083129, -91704337
    .word 662336997, -493279652, -864876180, -733813847
    .word 99093252, -107503597, -32087335, 73188076
    .word 792939602, -860238792, -256761365, 585647586
    .word 126821849, -133952844, -56246211, 1592538
    .word 1014822548, -1071884439, -450079569, 12743415
    .word -57538295, 131377029, -108965460, -81527994
    .word -460418765, 1051272887, -871936552, -652383223
    .word 13860432, 122164342, 16128104, -132747224
    .word 110910533, 977553393, 129056339, -1062237123
    .word 55721255, 77127228, -124400051, -12817079
    .word 445878895, 617168498, -995443432, -102561671
    .word 40758458, 5905084, 71295013, 34019410
    .word 326147289, 47252208, 570499384, 272221739
    .word -72061017, -107138937, -81506359, -101188020
    .word -576628912, -857320800, -652210101, -809701838
    .word 129001811, 56081948, 57574719, 111532362
    .word 1032266502, 448765144, 460710228, 892476783
    .word -69075086, 14237844, 101839787, 44547301
    .word -552735631, 113930567, 814917247, 356465434
    .word -18203709, 45355620, -12097645, -42344203
    .word -145665234, 362933565, -96804794, -338836346
    .word -100484142, -70944317, 122332647, -78273516
    .word -804069439, -567693131, 978900162, -626341041
    .word -105996489, 67321994, -106542036, 21739535
    .word -848178984, 538707470, -852544426, 173958750
    .word -121675103, -118465017, 10003248, -117072589
    .word -973638525, -947951566, 80045526, -936809422
    .word 66003795, 84192270, -94612904, -126749676
    .word 528159303, 673702636, -757088065, -1014245023
    .word 36955649, -76925614, 25065602, 10112777
    .word 295717388, -615555192, 200573783, 80921972
    .word -122008382, 21582278, 26067051, 11850588
    .word -976305408, 172700387, 208587332, 94827855
    .word -25569479, 108831626, -6574921, 40915578
    .word -204605784, 870865618, -52612213, 327404556
    .word -17079898, 80505160, -22541719, 66505970
    .word -136672551, 644198553, -180377789, 532177684
    .word 133782759, 45457492, -17861009, 118444917
    .word 1070523426, 363748740, -142922965, 947790727
    .word -57620092, -80988251, -133492414, -125561953
    .word -461073301, -648064224, -1068200099, -1004740918
    .word -128108241, 132750946, 23486645, -10720790
    .word -1025116197, 1062266907, 187939043, -85787264
    .word 86730411, 51838504, 71847431, 121730405
    .word 694012722, 414809302, 574919807, 974081049
    .word -52226496, -109455096, -45508694, 100611174
    .word -417913996, -875854596, -364158457, 805085943
    .word 59966873, 75537498, 44942358, -50138453
    .word 479852134, 604447552, 359626662, -401205573
    .word 100099056, -74458128, -95560742, 103503994
    .word 800987999, -595810483, -764672621, 828234155
    .word 71471012, -32097135, -119979522, -70017017
    .word 571907720, -256839784, -960070565, -560272919
    .word 18533839, -108115637, -94666956, -83231671
    .word 148306919, -865136308, -757520587, -666015967
    .word 67012048, -104557844, 35918322, 123052007
    .word 536227297, -836667013, 287416745, 984656447
    .word 41630462, 7226699, 56943278, -78552959
    .word 333125024, 57827710, 455657467, -628577131
    .word 11695616, -123440080, -9720223, -35924353
    .word 93587776, -987761789, -77780773, -287465005
    .word -108349160, -54714468, -100123291, -87492030
    .word -867004948, -437822633, -801181926, -700107162
    .word 85069259, -38252193, 85667364, 57996137
    .word 680720261, -306092272, 685506269, 464082396
    .word -73648196, 98889920, 10571783, -32260862
    .word -589329445, 791312549, 84594917, -258149920
    .word -10130658, 4047489, 91029450, 119890469
    .word -81065055, 32387819, 728413433, 959357967
    .word 129187632, -10943590, 72041134, -94341361
    .word 1033753433, -87570099, 576469810, -754915191
    .word -62045777, 62117518, -133503098, 124590349
    .word -496487427, 497061495, -1068285592, 996966188
    .word -47317233, 71304140, -25944135, -103189081
    .word -378630302, 570572418, -207603764, -825714235
    .word -27685019, -863665, 16985430, 99996719
    .word -221534237, -6911007, 135916622, 800169103
    .word -76573097, -117221766, 78777967, 21080194
    .word -612734367, -938003129, 630377634, 168682734
    .word -84143174, -116512807, 36946189, 76313029
    .word -673309772, -932330072, 295641689, 610653315
    .word 71933862, 29537138, 6292910, 129740611
    .word 575611424, 236354807, 50355574, 1038178346
    .word -68315815, -86901749, -50725340, 119169851
    .word -546659980, -695383761, -405901816, 953591615
    .word 48587502, -19447866, 24688427, -31841805
    .word 388794935, -155620921, 197555647, -254796645
    .word -130838261, -120217110, 48631162, 94079265
    .word -1046961690, -961971733, 389144300, 752817911
    .word 88202115, 126520315, -116401819, 57599709
    .word 705789229, 1012409687, -931441951, 460910197
    .word -91452641, -96528187, 69584498, 62513408
    .word -731799787, -772414071, 556811922, 500229388
    .word -81956368, 20236367, -54534442, -56545684
    .word -655811052, 161930469, -436382073, -452475938
    .word 126821849, -56246211, 55721255, -124400051
    .word 1014822548, -450079569, 445878895, -995443432
    .word 111341228, 99899421, -117274103, -37498403
    .word 890947337, 799390529, -938421927, -300060480
    .word -30748955, -33594840, -60548134, 79121706
    .word -246051710, -268824350, -484503357, 633128218
    .word 129001811, 57574719, -100484142, 122332647
    .word 1032266502, 460710228, -804069439, 978900162
    .word -118518376, 10967191, 74454717, 6911767
    .word -948378542, 87758953, 595783189, 55307639
    .word 40553702, -57168430, 87202272, -109220925
    .word 324508841, -457459123, 697788532, -873980771
    .word 66003795, -94612904, -25569479, -6574921
    .word 528159303, -757088065, -204605784, -52612213
    .word -92744225, -125713617, 42719459, 22383105
    .word -742134983, -1005954527, 341839128, 179108567
    .word 5258704, -110530880, -43783325, 53126225
    .word 42079905, -884462970, -350352134, 425113586
    .word -57620092, -133492414, -52226496, -45508694
    .word -461073301, -1068200099, -417913996, -364158457
    .word -34339674, -39337018, -9810331, -107152911
    .word -274784477, -314772992, -78501813, -857432619
    .word 41155851, 7280660, 16471674, 92770973
    .word 329327209, 58259503, 131805571, 742349019
    .word 71471012, -119979522, 41630462, 56943278
    .word 571907720, -960070565, 333125024, 455657467
    .word 70582130, 14882191, 50986641, -36620312
    .word 564794927, 119086601, 407992734, -293034036
    .word -92577793, -82483914, -55609416, -5445105
    .word -740803201, -660032450, -444983965, -43571477
    .word 85069259, 85667364, 129187632, 72041134
    .word 680720261, 685506269, 1033753433, 576469810
    .word -47994339, -53025186, -1613379, -24036023
    .word -384048472, -424305077, -12910184, -192335140
    .word -13519489, 19423491, 109642647, -2204580
    .word -108182323, 155425873, 877355371, -17640947
    .word -27685019, 16985430, 71933862, 6292910
    .word -221534237, 135916622, 575611424, 50355574
    .word 131414476, -77536776, 98085790, -36196902
    .word 1051572536, -620445682, 784877938, -289645929
    .word -70516281, -33096679, 132483080, -66337349
    .word -564268007, -264838089, 1060123455, -530828387
    .word -130838261, 48631162, -81956368, -54534442
    .word -1046961690, 389144300, -655811052, -436382073
    .word -97765534, -62765404, -49286409, -111835742
    .word -782315264, -502245849, -394387557, -894904415
    .word -13919506, 126807666, 61720173, 61348732
    .word -111383241, 1014709056, 493881959, 490909705
    .word -30748955, -60548134, 40553702, 87202272
    .word -246051710, -484503357, 324508841, 697788532
    .word -67307067, -60492437, 68267735, 128589211
    .word -538588025, -484057672, 546275246, 1028964896
    .word -130295133, -118320134, -57635675, 125427955
    .word -1042615605, -946792219, -461197995, 1003668673
    .word 5258704, -43783325, 41155851, 16471674
    .word 42079905, -350352134, 329327209, 131805571
    .word -113201512, -39797461, -97007849, 116257755
    .word -905833243, -318457435, -776252304, 930289158
    .word -104557084, -584543, 117507527, 12912005
    .word -836660932, -4677486, 940289775, 103321265
    .word -92577793, -55609416, -13519489, 109642647
    .word -740803201, -444983965, -108182323, 877355371
    .word -124730815, 18793692, 56094099, 128995628
    .word -998090191, 150386251, 448862376, 1032217026
    .word 11699091, 113006603, 63079505, -20655050
    .word 93615583, 904273591, 504759270, -165280751
    .word -70516281, 132483080, -13919506, 61720173
    .word -564268007, 1060123455, -111383241, 493881959
    .word 37011073, -123313741, 83725194, 99695712
    .word 296160888, -986750830, 669965115, 797760459
    .word 37936257, -81197166, -13083849, 42575603
    .word 303564167, -649735953, -104696352, 340687999
    .word -130295133, -57635675, -104557084, 117507527
    .word -1042615605, -461197995, -836660932, 940289775
    .word 88552238, 92659465, 1698059, 10646661
    .word 708590897, 741456737, 13587789, 85194087
    .word 109553202, 12286825, -25345558, -1361486
    .word 876639636, 98318603, -202813978, -10894548
    .word 11699091, 63079505, 37936257, -13083849
    .word 93615583, 504759270, 303564167, -104696352
    .word -28824907, -70033082, -43078133, 110302060
    .word -230655568, -560401471, -344709220, 882631963
    .word -128814716, -81893503, -24153138, 122455193
    .word -1030769377, -655308009, -193272289, 979880769
    .word 109553202, -25345558, -128814716, -24153138
    .word 876639636, -202813978, -1030769377, -193272289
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
.Lwntt_i0_pair2048:
    .word -65178504, 44218007, 69198236, 29393971
    .word -521555363, 353830439, 553721072, 235209191
    .word 82594284, 90517864, -29355206, -129484844
    .word 660915626, 724319745, -234898996, -1036131710
    .word 1, 24153138, 128814716, 25345558
    .word 8, 193272289, 1030769377, 202813978
    .word 81090847, 114120758, 114950077, 95291962
    .word 648885193, 913189007, 919825179, 762521856
    .word 107989364, -61101791, 116423652, 20118888
    .word 864125877, -488933695, 931616658, 160990408
    .word -109553202, 13083849, -37936257, -63079505
    .word -876639636, 104696352, -303564167, -504759270
    .word -110988535, -112141706, -24916246, 49034141
    .word -888125104, -897352725, -199378644, 392368920
    .word 130416795, 82754896, 75090154, -32762805
    .word 1043589139, 662200836, 600867926, -262166445
    .word -11699091, -117507527, 104557084, 57635675
    .word -93615583, -940289775, 836660932, 461197995
    .word 64526660, 104634934, 42500678, -88607472
    .word 516339337, 837283884, 340088452, -709032877
    .word -128379139, 123205824, -111597974, 13853499
    .word -1027283910, 985887283, -893001807, 110855056
    .word 130295133, -61720173, 13919506, -132483080
    .word 1042615605, -493881959, 111383241, -1060123455
    .word 131685408, -91272195, -75782427, 34310935
    .word 1053740521, -730355867, -606407462, 274554509
    .word -67388899, -22962385, -4407060, -106605609
    .word -539242841, -183743939, -35265090, -853053134
    .word 70516281, -109642647, 13519489, 55609416
    .word 564268007, -877355371, 108182323, 444983965
    .word 82634449, 93233186, -75831851, -18688625
    .word 661237024, 746047626, -606802951, -149545510
    .word 38521713, -75802039, -16866978, 64202558
    .word 308248959, -606564397, -134968775, 513745888
    .word 92577793, -16471674, -41155851, 43783325
    .word 740803201, -131805571, -329327209, 350352134
    .word 47350545, -124480485, -74719552, 52077482
    .word 378896863, -996087062, -597902386, 416721593
    .word -76540386, 44394251, 116840043, -8639259
    .word -612472615, 355240735, 934948599, -69130949
    .word -5258704, -87202272, -40553702, 60548134
    .word -42079905, -697788532, -324508841, 484503357
    .word 119283181, 86797013, 119579921, 20129593
    .word 954498476, 694545668, 956872976, 161076069
    .word 116912278, -86909454, -122390634, 80481069
    .word 935526621, -695445416, -979364171, 644005778
    .word 30748955, 54534442, 81956368, -48631162
    .word 246051710, 436382073, 655811052, -389144300
    .word -33730106, -66506658, -19492138, 44117877
    .word -269906742, -532183190, -155975183, 353029203
    .word -113281286, -64338728, -96500218, -103813856
    .word -906471591, -514835514, -772190264, -830713656
    .word 130838261, -6292910, -71933862, -16985430
    .word 1046961690, -50355574, -575611424, -135916622
    .word -45647243, 125414083, 127571612, 23380859
    .word -365267119, 1003557669, 1020822116, 187092548
    .word 20183760, -33201901, -66845487, 19460654
    .word 161509510, -265680070, -534894483, 155723250
    .word 27685019, -72041134, -129187632, -85667364
    .word 221534237, -576469810, -1033753433, -685506269
    .word 121276765, -49457602, -38919149, 97823600
    .word 970451043, -395757435, -311429223, 782779905
    .word -67106551, -99763356, 37738433, -123844004
    .word -536983505, -798301743, 301981189, -990993970
    .word -85069259, -56943278, -41630462, 119979522
    .word -680720261, -455657467, -333125024, 960070565
    .word 14017059, -123181828, 59051775, -114183411
    .word 112163855, -985695269, 472529562, -913690354
    .word 50781277, 31320217, -101570180, 121706225
    .word 406349421, 250622922, -812759865, 973887562
    .word -71471012, 45508694, 52226496, 133492414
    .word -571907720, 364158457, 417913996, 1068200099
    .word -89044596, -23862557, -66505246, -95995530
    .word -712530723, -190947073, -532171891, -768151774
    .word 113075778, 1909760, -64894991, 79915163
    .word 904827126, 15281811, -519286705, 639477424
    .word 57620092, 6574921, 25569479, 94612904
    .word 461073301, 52612213, 204605784, 757088065
    .word 65368766, -79456958, 56986637, -96969524
    .word 523077831, -635810889, 456004424, -775945629
    .word 70907794, -121605305, -124661209, -71215243
    .word 567400875, -973080005, -997533207, -569861068
    .word -66003795, -122332647, 100484142, -57574719
    .word -528159303, -978900162, 804069439, -460710228
    .word 118109262, -52045191, 110865591, -40808281
    .word 945104831, -416463202, 887141312, -326545970
    .word 37130635, 62250317, -75140226, -106768307
    .word 297117617, 498124146, -601268600, -854355036
    .word -129001811, 124400051, -55721255, 56246211
    .word -1032266502, 995443432, -445878895, 450079569
    .word 54693839, 70459184, -15192512, -28339014
    .word 437657560, 563811119, -121569776, -226767474
    .word 7317229, -2295160, 103819736, -20220557
    .word 58552127, -18365764, 830760707, -161803958
    .word -126821849, -57599709, 116401819, -126520315
    .word -1014822548, -460910197, 931441951, -1012409687
    .word -83630699, 25734963, 95956053, -49101678
    .word -669208971, 205929979, 767835881, -392909348
    .word 85965132, -123365068, 71152364, 21546601
    .word 687888995, -987161547, 569357913, 172414901
    .word -88202115, -119169851, 50725340, 86901749
    .word -705789229, -953591615, 405901816, 695383761
    .word 104357445, 85633719, -48310900, 76862037
    .word 835063430, 685237044, -386581579, 615046452
    .word -82031680, -92760684, 38826644, -6190624
    .word -656413695, -742266687, 310689003, -49537086
    .word 68315815, -21080194, -78777967, 117221766
    .word 546659980, -168682734, -630377634, 938003129
    .word -31482487, -8322313, 91286720, -98429431
    .word -251921399, -66594762, 730472095, -787627737
    .word -120455424, 110816801, 96876887, 35413930
    .word -963878710, 886750897, 775204352, 283380624
    .word 76573097, -124590349, 133503098, -62117518
    .word 612734367, -996966188, 1068285592, -497061495
    .word 30531768, 5006754, 133797423, -7958153
    .word 244313790, 40063813, 1070640767, -63680771
    .word -22168338, 69993747, 100499454, -44809551
    .word -177390011, 560086714, 804191965, -358563947
    .word 62045777, 32260862, -10571783, -98889920
    .word 496487427, 258149920, -84594917, -791312549
    .word -40613037, -47486205, 29483044, -11616039
    .word -324983636, -379982408, 235921949, -92951005
    .word -38476801, 72965076, 31380152, -72963127
    .word -307889575, 583863151, 251102519, -583847555
    .word 73648196, 35924353, 9720223, 123440080
    .word 589329445, 287465005, 77780773, 987761789
    .word -15074825, 52120095, 120887796, 125819572
    .word -120628050, 417062580, 967338531, 1006802374
    .word -115691540, -85677007, 46025892, -48687565
    .word -925758332, -685583432, 368297051, -389595635
    .word -11695616, 83231671, 94666956, 108115637
    .word -93587776, 666015967, 757520587, 865136308
    .word -35029424, -36741633, 15369876, 63194292
    .word -280303825, -294004841, 122989034, 505677791
    .word -76188888, 67114643, 14089932, 36151775
    .word -609659944, 537048257, 112746982, 289284825
    .word -18533839, 50138453, -44942358, -75537498
    .word -148306919, 401205573, -359626662, -604447552
    .word -8249992, -51703154, 129217999, -5224318
    .word -66016053, -413726238, 1033996429, -41804750
    .word -67634590, -30872569, -17342266, -105164049
    .word -541208849, -247040864, -138772007, -841517838
    .word -59966873, 10720790, -23486645, -132750946
    .word -479852134, 85787264, -187939043, -1062266907
    .word 89014917, 106065422, 41581535, -63275431
    .word 712293233, 848730582, 332733513, -506327061
    .word 18546566, 76632622, 63289328, -66717696
    .word 148408760, 613210683, 506438264, -533871906
    .word 128108241, -66505970, 22541719, -80505160
    .word 1025116197, -532177684, 180377789, -644198553
    .word 40569636, -72597886, -46913956, 42926060
    .word 324636344, -580924913, -375403298, 343492339
    .word -2014499, -35909814, 67809122, 124896491
    .word -16119927, -287348664, 542605446, 999415922
    .word 17079898, -10112777, -25065602, 76925614
    .word 136672551, -80921972, -200573783, 615555192
    .word 9779981, -100591361, -95144375, -116360774
    .word 78258954, -804927400, -761340871, -931113511
    .word -41895386, 28407106, 118074413, 38861845
    .word -335244934, 227312343, 944825971, 310970679
    .word -36955649, -21739535, 106542036, -67321994
    .word -295717388, -173958750, 852544426, -538707470
    .word 43659069, 133581351, 3252511, 132406714
    .word 349357843, 1068911769, 26026442, 1059512378
    .word 6231685, -101754414, 14324522, 125509587
    .word 49865654, -814234097, 114624160, 1004321888
    .word 105996489, -44547301, -101839787, -14237844
    .word 848178984, -356465434, -814917247, -113930567
    .word 30274714, -42585756, -57185615, -123875075
    .word 242256856, -340769242, -457596636, -991242599
    .word -77133243, 105201416, -94590347, -74369299
    .word -617216629, 841816847, -756907565, -595099678
    .word 69075086, -34019410, -71295013, -5905084
    .word 552735631, -272221739, -570499384, -47252208
    .word -92656958, -68531465, 68989029, -79702738
    .word -741436676, -548385601, 552047007, -637777609
    .word 97398031, 3307412, -113623129, 45924391
    .word 779374522, 26465757, -909207003, 367484845
    .word -40758458, 81527994, 108965460, -131377029
    .word -326147289, 652383223, 871936552, -1051272887
    .word -55578131, -112574644, 77016922, 3376541
    .word -444733624, -900817075, 616285834, 27018924
    .word -8664066, -84620691, 16229773, -94217585
    .word -69329454, -677130841, 129869890, -753924741
    .word 57538295, 91704337, 108083129, 61644903
    .word 460418765, 733813847, 864876180, 493279652
    .word -126241923, -69447269, -56178674, -34467028
    .word -1010182007, -555713822, -449539141, -275803558
    .word 54470604, -73054442, -20871131, 102907222
    .word 435871244, -584578253, -167009821, 823458813
    .word -82771912, -82684352, 11101448, -23405380
    .word -662336997, -661636346, 88833271, -187288764
    .word -63446804, 100017109, 69345144, 22815120
    .word -507698380, 800332263, 554896623, 182565531
    .word 68648112, -110841675, 123360366, 59684577
    .word 549319005, -886949937, 987123921, 477593214
    .word 82776351, -49504466, -98878775, 85340443
    .word 662372518, -396132439, -791223367, 682890263
    .word -16807311, -98698948, -77731110, -95483816
    .word -134491322, -789784400, -622000733, -764057063
    .word -69124894, 129617209, 116877749, 344288
    .word -553134192, 1037190889, 935250321, 2754977
    .word -103143177, -107562680, -32225581, 82934386
    .word -825346914, -860711571, -257867603, 663637106
    .word -10037825, -88940160, -122553292, -18272557
    .word -80322210, -711695031, -980665753, -146216153
    .word -12378168, -74796362, 6460604, -110352647
    .word -99049526, -598517016, 51697453, -883036758
    .word -33727019, -65593170, -118841873, 5292226
    .word -269882040, -524873501, -950967150, 42348147
    .word 121241350, 111649054, -127363192, 113151102
    .word 970167654, 893410546, -1019154349, 905429865
    .word -98960019, 123491389, 108659123, -70633152
    .word -791873478, 988172361, 869485257, -565203203
    .word 76642651, 95434564, -85922744, -99187435
    .word 613290935, 763662950, -687549808, -793693250
    .word 61136998, -33622738, -124868971, -3917977
    .word 489215420, -269047588, -999195709, -31351470
    .word 95879356, 23080527, -79672999, 29265212
    .word 767222155, 184689305, -637539639, 234178868
    .word 25800822, 23892097, -15927889, 49057739
    .word 206456980, 191183451, -127454228, 392557750
    .word -86343663, 88901510, 43835986, -109925905
    .word -690917983, 711385756, 350773525, -879621988
    .word 19687742, 50869564, 111963311, 107502081
    .word 157540397, 407055889, 895925216, 860226661
    .word 52673254, 123335450, 85021501, 5299132
    .word 421488933, 986924545, 680338104, 42403408
    .word 118085895, -1648062, 106433808, 99613769
    .word 944917849, -13187716, 851678390, 797104755
    .word 99363925, 65765053, -26300366, -50017143
    .word 795105515, 526248901, -210454308, -400234856
    .word -47877183, 43575145, -26687688, 129576773
    .word -383110996, 348686287, -213553640, 1036867322
    .word 78259003, -75733500, 27569349, -77914709
    .word 626224909, -606015951, 220608651, -623469884
    .word 64217070, -684340, 63616081, -55024530
    .word 513862013, -5476057, 509052927, -440303734
    .word -57801361, -34855849, -78607636, 34481514
    .word -462523807, -278914885, -629014654, 275919474
    .word 133733937, 42553117, 38996489, -7938130
    .word 1070132755, 340508067, 312048094, -63520548
    .word -114350353, 15422956, 61036472, 37202431
    .word -915026216, 123413778, 488411015, 297692126
    .word 96332896, 11100143, 124400208, -20857483
    .word 770851361, 88822829, 995444689, -166900611
    .word -133344220, -31801673, 42876303, -57868302
    .word -1067014258, -254475511, 343094186, -463059466
    .word 67825649, 85496041, 70943813, 92819584
    .word 542737694, 684135351, 567689098, 742738002
    .word -115957373, 95251863, -81777479, 23606744
    .word -927885515, 762200985, -654379590, 188900069
    .word -127772589, 58707318, -71361543, -70579741
    .word -1022430325, 469773233, -571031754, -564775811
    .word 60302452, -2932397, -33177930, -10080992
    .word 482537421, -23464905, -265488255, -80667630
    .word 89995519, -61997323, -77337691, 119568150
    .word 720139965, -496099700, -618852613, 956778785
    .word 84910724, 12123998, 41243276, -47603189
    .word 679451671, 97015669, 330026780, -380918508
    .word 120412055, -123918253, 121852775, -67211023
    .word 963531674, -991588107, 975060248, -537819486
    .word 131798756, -7460524, 39141691, -107527972
    .word 1054647526, -59698767, 313209994, -860433840
    .word 9767897, 124586378, 24810081, 30817622
    .word 78162258, 996934412, 198529116, 246601180
    .word 113395591, -74897461, -68807940, -70540130
    .word 907386254, -599326006, -550597941, -564458845
    .word -112745081, -58786546, -56700993, 95282463
    .word -902180904, -470407212, -453718713, 762445845
    .word -7827275, 51949708, -62390500, -70536220
    .word -62633491, 415699152, -499245884, -564427558
    .word 30212955, 3304951, -130814439, -85195686
    .word 241762663, 26446064, -1046771067, -681731924
    .word -86517113, -63483304, 74998629, 87074609
    .word -692305921, -507990451, 600135547, 696766979
    .word 2347389, -24137661, -92533462, 118372078
    .word 18783698, -193148443, -740448467, 947207872
    .word -2764278, 115609855, -113948221, 60555770
    .word -22119624, 925104692, -911808374, 484564460
    .word -119480423, -29987725, 15417588, 5829490
    .word -956076798, -239960383, 123370823, 46647308
    .word -46752438, -80129135, -117218112, 25929866
    .word -374110838, -641189618, -937973890, 207489584
    .word -33454144, 93974996, 93418662, 107945353
    .word -267698507, 751983555, 747531796, 863773703
    .word -70982951, 101414187, 80159028, 68736878
    .word -568002278, 811511616, 641428820, 550029306
    .word -114710854, -6830325, 92721179, -82623125
    .word -917910928, -54655944, 741950570, -661146410
    .word -90356190, 125924215, 13197385, -87837877
    .word -723026037, 1007639722, 105604862, -702874614
    .word 93509205, 129101436, -72738487, 40550456
    .word 748256317, 1033063697, -582049996, 324482866
    .word -108456911, 117017064, -105730379, 59972804
    .word -867867166, 936365113, -846049584, 479899593
    .word 8886933, -62871308, -42698545, -116406603
    .word 71112825, -503093288, -341671775, -931480233
    .word -97617150, -42980173, 63350037, -62408001
    .word -781127902, -343925349, 506924055, -499385927
    .word -23507469, -67997126, 95905217, -25597846
    .word -188105676, -544109845, 767429094, -204832775
    .word -109088886, -23025847, 59248709, 15939387
    .word -872924201, -184251759, 474105419, 127546235
    .word -19095174, 96828143, -3883583, -61345534
    .word -152798696, 774814305, -31076251, -490884115
    .word 47822652, -98270237, 21228845, 103799359
    .word 382674641, -786353874, 169872232, 830597652
    .word -103445508, -99145250, -4376948, -74662685
    .word -827766152, -793355687, -35024135, -597447339
    .word 92760331, 67970382, 40475021, -126188511
    .word 742263862, 543895841, 323879239, -1009754606
    .word -54278254, 107907220, 125263000, -128488188
    .word -434332068, 863468565, 1002348710, -1028156515
    .word 55327259, 118526149, 101393001, 671077
    .word 442726158, 948440741, 811342087, 5369927
    .word -42982065, -11500489, -99962405, 65324949
    .word -343940489, -92026379, -799894524, 522727209
    .word -79351758, 63630879, -113263952, 103420920
    .word -634969083, 509171340, -906332885, 827569400
    .word -115153214, -122729011, 53890351, -42084178
    .word -921450672, -982071848, 431228087, -336755638
    .word -78462606, -68493159, 59283803, 14568946
    .word -627854130, -548079078, 474386239, 116580029
    .word -83082886, 29654977, 56728184, -49756625
    .word -664825396, 237297749, 453936295, -398150203
    .word 130729338, 72172828, -8207721, -36130209
    .word 1046090093, 577523619, -65677802, -289112255
    .word -72052889, -113948404, 108810259, -131491239
    .word -576563873, -911809838, 870694641, -1052186790
    .word -48503792, 125353378, -76749023, -87983008
    .word -388125092, 1003071911, -614142119, -704035945
    .word -41035008, 11430016, -9822137, -42092887
    .word -328360229, 91462457, -78596284, -336825327
    .word 102065274, -66310724, 29871855, -77981460
    .word 816721584, -530615335, 239033197, -624004022
    .word 60593754, 15965716, -29991111, 60482303
    .word 484868406, 127756918, -239987478, 483976581
    .word 90939121, 124512050, 108524670, -97222073
    .word 727690624, 996339643, 868409371, -777966514
    .word -105446074, 53222994, -69161747, -84058929
    .word -843774589, 425887927, -553429088, -672635647
    .word 85718225, 97303202, -59677261, 5729204
    .word 685913257, 778615705, -477534672, 45844824
    .word -89940058, -122959544, -83461691, 1674176
    .word -719696168, -983916562, -667856576, 13396679
    .word -25574347, -126063290, -91898237, -78049958
    .word -204644737, -1008752594, -735365426, -624552140
    .word -12667619, 14326527, -107044584, 43322667
    .word -101365699, 114640204, -856565791, 346665970
    .word -5365174, -33882387, 117147811, -73732611
    .word -42931873, -271125288, 937411345, -590004930
    .word -46529833, -30930936, -104174682, -68559335
    .word -372329563, -247507914, -833600969, -548608616
    .word 59283279, 7051231, -28289079, -75043169
    .word 474382046, 56423623, -226367897, -600491954
    .word 101446483, -116778786, -21456471, -91512285
    .word 811770047, -934458424, -171693685, -732277056
    .word 112472991, 74093574, -27692847, -66298746
    .word 900003652, 592893339, -221596876, -530519487
    .word 58256019, 27172160, 23475254, -75799079
    .word 466161959, 217430363, 187847893, -606540711
    .word -1710528, 44661483, 125391323, -82235214
    .word -13687566, 357379113, 1003375545, -658042364
    .word 33383981, 6010959, -42733001, -114486793
    .word 267137066, 48099415, -341947490, -916118002
    .word 83525013, -97277869, -9810169, -17704130
    .word 668363276, -778412991, -78500517, -141667626
    .word -80441813, 54249830, 68993163, 104570327
    .word -643691653, 434104621, 552080087, 836766902
    .word -78852289, 134100899, -130557622, 99693395
    .word -630972356, 1073069168, -1044716030, 797741918
    .word 121289788, -129365459, -22150387, 94847115
    .word 970555252, -1035176397, -177246368, 758962211
    .word -40116251, 20696377, -117240319, -4008676
    .word -321008378, 165611448, -938151589, -32077239
    .word 3179002, 92650808, 66148505, 73081523
    .word 25438226, 741387464, 529317266, 584794954
    .word -12312644, -104964436, 39250779, 91337451
    .word -98525206, -839920544, 314082911, 730878042
    .word -11974341, 127103171, 59310906, 8658346
    .word -95818121, 1017073673, 474603116, 69283683
    .word -29274521, 1562592, 101483624, -110403916
    .word -234253358, 12503789, 812067248, -883447010
    .word 122475715, -33683640, -90439554, -42791452
    .word 980044985, -269534923, -723693112, -342415212
    .word 82830841, 38330182, -31107430, 69156942
    .word 662808544, 306716337, -248920211, 553390639
    .word 75074761, 43078133, 28824907, -1698059
    .word 600744752, 344709220, 230655568, -13587789
    .word 90518416, 4598350, 52921203, -41313629
    .word 724324162, 36795783, 423473009, -330589741
    .word 68082231, -35963289, 133182397, -68098207
    .word 544790852, -287776569, 1065719357, -544918691
    .word -88552238, -83725194, -37011073, -56094099
    .word -708590897, -669965115, -296160888, -448862376
    .word -73407624, 62854161, 55631012, 57337420
    .word -587404399, 502956078, 445156775, 458811373
    .word -36597433, -87768687, 40859154, -46751155
    .word -292850960, -702320958, 326953053, -374100572
    .word 124730815, 97007849, 113201512, -68267735
    .word 998090191, 776252304, 905833243, -546275246
    .word -7380383, -78459575, -56466024, -125320314
    .word -59057482, -627829876, -451838502, -1002807334
    .word 74631952, 8717027, -105714817, 107068359
    .word 597201415, 69753245, -845925058, 856756038
    .word 67307067, 49286409, 97765534, -98085790
    .word 538588025, 394387557, 782315264, -784877938
    .word 115245798, 18452944, 82056469, 83157838
    .word 922191525, 147659601, 656612055, 665425159
    .word 129736687, -130058269, -12794261, -39376473
    .word 1038146946, -1040720230, -102379083, -315088709
    .word -131414476, 1613379, 47994339, -50986641
    .word -1051572536, 12910184, 384048472, -407992734
    .word -39982513, 114154047, -25239631, 92819528
    .word -319938213, 913455384, -201966355, 742737554
    .word -28387622, 41912786, 108407434, -120769499
    .word -227156433, 335384168, 867471254, -966391924
    .word -70582130, 9810331, 34339674, -42719459
    .word -564794927, 78501813, 274784477, -341839128
    .word -59824686, -13658520, -56925441, 22282779
    .word -478714360, -109294843, -455514736, 178305763
    .word 132179766, -55753477, -93312155, 66604475
    .word 1057696351, -446136734, -746679532, 532965917
    .word 92744225, -74454717, 118518376, 117274103
    .word 742134983, -595783189, 948378542, 938421927
    .word 44168839, 66950025, 4805212, -104739894
    .word 353436999, 535730992, 38451083, -838123769
    .word -25437550, 82967306, 48658265, -92499982
    .word -203550094, 663900531, 389361177, -740180561
    .word -111341228, -69584498, 91452641, -24688427
    .word -890947337, -556811922, 731799787, -197555647
    .word 82300070, -2483242, -53560579, -93069106
    .word 658561339, -19870787, -428589266, -744734665
    .word -62576366, 1735829, 47238369, -105156902
    .word -500733175, 13890023, 377999236, -841460648
    .word -48587502, -36946189, 84143174, 25944135
    .word -388794935, -295641689, 673309772, 207603764
    .word -52990161, 46948258, 25047146, 33213568
    .word -424024808, 375677781, 200426099, 265773429
    .word -14405424, -131119216, 41357568, 63228526
    .word -115271534, -1049209879, 330941339, 505951729
    .word 47317233, -91029450, 10130658, 100123291
    .word 378630302, -728413433, 81065055, 801181926
    .word -84801761, -13216658, 121687292, 109497328
    .word -678579754, -105759084, 973736061, 876192535
    .word 67208787, -40903463, 10835014, -16778646
    .word 537801593, -327307612, 86701279, -134261946
    .word 108349160, -35918322, -67012048, 95560742
    .word 867004948, -287416745, -536227297, 764672621
    .word 12893390, 86816248, -91630738, 57405772
    .word 103172308, 694699586, -733224911, 459358322
    .word 1760387, -122426520, -49919308, -37946724
    .word 14086535, -979651329, -399451985, -303647924
    .word -100099056, -71847431, -86730411, 17861009
    .word -800987999, -574919807, -694012722, 142922965
    .word 124733750, 93444930, -131561186, -62220450
    .word 998113676, 747741991, -1052746502, -497885152
    .word 24417485, -69509369, -118774830, -24848359
    .word 195387581, -556210744, -950430675, -198835415
    .word -133782759, -26067051, 122008382, -10003248
    .word -1070523426, -208587332, 976305408, -80045526
    .word 51174283, 110193305, -17523122, -39769524
    .word 409494237, 881761711, -140219209, -318233885
    .word -39980154, 8388756, 57589659, 53249985
    .word -319919336, 67126436, 460829778, 426103908
    .word 121675103, 12097645, 18203709, 81506359
    .word 973638525, 96804794, 145665234, 652210101
    .word 35824555, -55545798, 73484521, 63957766
    .word 286666426, -444474897, 588019725, 511787074
    .word 19339786, -22352098, -113246502, 21614072
    .word 154756070, -178860450, -906193251, 172954801
    .word 72061017, -16128104, -13860432, 32087335
    .word 576628912, -129056339, -110910533, 256761365
    .word 128368454, 7166506, -61187475, 108379327
    .word 1027198409, 57346048, -489619334, 867246343
    .word 48399244, 1453002, 7064088, 91621027
    .word 387288503, 11626855, 56526504, 733147204
    .word -99093252, -131023241, -18729522, -45686070
    .word -792939602, -1048441891, -149872765, -365577811
    .word -116896673, -32539791, -27629881, -109930556
    .word -935401750, -260381897, -221093025, -879659205
    .word -42146500, -120545914, 87193281, 84055891
    .word -337254336, -964602807, 697716586, 672611337
    .word 18186460, -25853611, -18399308, -27056737
    .word 145527209, -206879395, -147230408, -216506753
    .word -92153745, 109103999, 36669254, -15966675
    .word -737409989, 873045135, 293425668, -127764592
    .word -9043967, -86670464, 50919346, 70300900
    .word -72369404, -693533029, 407454243, 562544538
    .word 76707105, 47879495, -22463657, -44301230
    .word 613806693, 383129496, -179753140, -354496386
    .word -81504200, 124841482, 10799251, 87917735
    .word -652192824, 998975743, 86415105, 703513634
    .word -66598004, 114260360, 20694670, 121975594
    .word -532914136, 914306096, 165597789, 976043040
    .word -35289455, 112003761, -41086336, 126945619
    .word -282384580, 896248895, -328770953, 1015812949
    .word 95861792, 109543485, -12543730, 114555080
    .word 767081609, 876561881, -100374345, 916664432
    .word 95552592, 16544879, 35348258, -117786328
    .word 764607405, 132391354, 282855119, -942520728
    .word 118939950, -39269267, -98142515, 78649100
    .word 951751958, -314230851, -785331848, 629346447
    .word -123550052, 22652429, -100088383, -124490024
    .word -988641780, 181263685, -800902594, -996163392
    .word -48651879, 123587278, -8188941, -82801700
    .word -389310077, 988939661, -65527526, -662575359
    .word -105312654, -21116414, -19493867, 59284831
    .word -842706968, -168972564, -155989019, 474394465
    .word 79470283, -83313682, -106371826, -79280573
    .word 635917515, -666672215, -851182413, -634399464
    .word 9730142, -56600895, 44076449, 31471698
    .word 77860145, -452917734, 352697699, 251835066
    .word -114407843, 43104106, -90597117, -64884498
    .word -915486248, 344917055, -724953924, -519202741
    .word 14121175, 50150652, -107361908, -70985154
    .word 112996987, 401303189, -859105003, -568019907
    .word -7721493, -92299311, 23205496, 75318167
    .word -61787028, -738574801, 185689302, 602692475
    .word -99790517, 17231623, 33479018, 79852752
    .word -798519084, 137886647, 267897548, 638978014
    .word 65494406, 29295531, -69821711, -31653823
    .word 524083196, 234421479, -558710090, -253292422
    .word 66266447, -118073186, -4227896, 108977331
    .word 530261032, -944816152, -33831427, 872031543
    .word -109254766, 31267878, -7055647, -42355602
    .word -874251565, 250204108, -56458960, -338927561
    .word 82571676, 53416172, 49290125, -93715689
    .word 660734718, 427433728, 394417292, -749908592
    .word -53637780, -28551459, -65185791, 45222073
    .word -429207025, -228467449, -521613673, 361864929
    .word 71274504, 60072008, 13250338, -61040039
    .word 570335272, 480693419, 106028589, -488439558
    .word -53097193, 20963636, 73829723, 37790253
    .word -424881273, 167750042, 590782016, 302395850
    .word 115949806, 126141914, -102130908, 122659353
    .word 927824964, 1009381739, -817246784, 981514448
    .word -75324254, -103731033, -27244461, 62844488
    .word -602741183, -830050910, -218008912, 502878675
    .word 123206702, -10919107, 19084904, -88032093
    .word 985894309, -87374187, 152716516, -704428721
    .word 60374579, -6167877, 71049385, -99351321
    .word 483114578, -49355065, 568533880, -795004658
    .word -94135184, -61664240, -2795054, -66242139
    .word -753265372, -493434386, -22365892, -530066521
    .word 92621522, 117497964, -127909128, -14513797
    .word 741153119, 940213253, -1023522904, -116138730
    .word -95601954, 120961304, 85012789, -121558656
    .word -765002397, 967926739, 680268391, -972706722
    .word -74680748, -58483920, -12328961, -100457939
    .word -597591878, -467985613, -98655774, -803859764
    .word 81288244, -94827393, 11915377, 96542297
    .word 650464754, -758804396, 95346294, 772526978
    .word -14821060, 31590961, 41326647, 69035890
    .word -118597434, 252789403, 330693911, 552421987
    .word 125976015, -95861179, 58071669, -82155735
    .word 1008054223, -767076704, 464686799, -657406377
    .word 14230809, 2819315, -108240923, -74384307
    .word 113874273, 22560028, -866138840, -595219771
    .word 101518832, 68664830, 77369060, 18790345
    .word 812348980, 549452782, 619103626, 150359468
    .word 71460019, 125267062, 75673633, 79136411
    .word 571819754, 1002381214, 605536898, 633245887
    .word 107715567, 80775579, -37077973, 131577547
    .word 861934966, 646362433, -296696218, 1052877422
    .word -68069211, 55051090, 79496872, 87811134
    .word -544686666, 440516266, 636130279, 702660617
    .word 84893967, 8950678, -39153512, -129490303
    .word 679317582, 71622910, -313304585, -1036175393
    .word -45731958, 77792823, 46763646, 46101985
    .word -365945005, 622494558, 374200524, 368905944
    .word -107806497, 101901621, 131673097, 20762571
    .word -862662584, 815412040, 1053642009, 166141129
    .word 124918999, -50222736, -68136911, 89982925
    .word 999596030, -401880002, -545228398, 720039188
    .word 40338527, 11321938, 39872802, -30720084
    .word 322787020, 90597622, 319060310, -245820686
    .word -71191877, 109188699, 42528962, -29085858
    .word -569674094, 873722900, 340314779, -232743685
    .word 84873119, -73698550, 9446767, -113309038
    .word 679150758, -589732375, 75592591, -906693661
    .word 44916467, 45657998, 28557470, 125713971
    .word 359419484, 365353180, 228515549, 1005957359
    .word 9221734, -116221494, -70402579, -102687665
    .word 73791887, -929998999, -563358169, -821701928
    .word -6323336, 109902969, -59208162, -109479656
    .word -50599041, 879438455, -473780963, -876051124
    .word -48836816, -44538387, -68106123, -33444297
    .word -390789934, -356394105, -544982034, -267619712
    .word -128031991, 111722581, -79489353, -51208350
    .word -1024506048, 893998906, -636070112, -409766839
    .word 39264098, 42585458, -96142103, 58644800
    .word 314189489, 340766858, -769324645, 469272967
    .word 63744578, -114751379, 61656789, 31905616
    .word 510081154, -918235207, 493374763, 255307258
    .word 28814602, 14748662, -120868382, 18193665
    .word 230573107, 118018109, -967183181, 145584863
    .word 41084242, 18298478, 123185272, 102915173
    .word 328754197, 146423571, 985722827, 823522436
    .word 113980807, 6880481, -41369281, 85589259
    .word 912069126, 55057290, -331035066, 684881277
    .word 101798569, 93796871, 122602670, 68442654
    .word 814587423, 750558207, 981060873, 547674940
    .word 46265048, -102496964, 106338196, 71598752
    .word 370210766, -820175947, 850913307, 572929889
    .word -111017447, -23599522, -41907660, -96481533
    .word -888356457, -188842279, -335343150, -772040748
    .word -123522110, 96142373, 104912219, 21824356
    .word -988418189, 769326805, 839502706, 174637483
    .word 95727610, -93740850, -106640438, 34256894
    .word 766007891, -750109930, -853331834, 274122075
    .word -57148615, -76639832, -98387888, 94671445
    .word -457300564, -613268377, -787295312, 757556507
    .word 42884303, 119169269, -129011709, 115754157
    .word 343158202, 953586958, -1032345706, 926259390
    .word -83571649, -47375162, -63703579, -92160417
    .word -668736455, -379093847, -509753082, -737463378
    .word -36315931, 110104035, 45563895, -106453470
    .word -290598394, 881047376, 364600172, -851835725
    .word -94130183, 86511419, -38285552, -59084916
    .word -753225354, 692260358, -306359210, -472794755
    .word -91114882, 55567611, -21713495, -4839268
    .word -729097055, 444649443, -173750379, -38723598
    .word 67829706, 37501811, 105203514, 92799057
    .word 542770158, 300087750, 841833635, 742573746
    .word 111789262, -90997440, 16290707, -21664363
    .word 894532484, -728157290, 130357481, -173357227
    .word -87759933, -85678851, -37667151, 40158424
    .word -702250909, -685598188, -301410793, 321345844
    .word -123000844, -115152036, 8071133, 59075289
    .word -984247043, -921441246, 64584832, 472717720
    .word 61134732, -44653714, -108415795, -130980364
    .word 489197287, -357316946, -867538158, -1048098792
    .word -4690923, -97318594, -78488715, -13458851
    .word -37536548, -778738871, -628063053, -107697101
    .word 83660717, -22910500, 65783810, 59798372
    .word 669449173, -183328757, 526398993, 478503796
    .word 5983929, -44156635, 41964652, 89917682
    .word 47883122, -353339343, 335799197, 719517117
    .word 47713731, 67620310, -34119889, -85252512
    .word 381803060, 541094581, -273025768, -682186643
    .word -18034325, -8774963, 42544909, 105866488
    .word -144309831, -70216847, 340442387, 847138722
    .word 123464702, 129866697, -20876716, -59768502
    .word 987958813, 1039187280, -167054512, -478264778
    .word 33165861, 93469550, -119707826, -67225153
    .word 265391680, 747939000, -957896466, -537932553
    .word 68476785, -48564739, 34498139, -129034024
    .word 547948054, -388612787, 276052507, -1032524269
    .word -104927276, 84659375, -75440214, -29856945
    .word -839623191, 677440388, -603669090, -238913888
    .word 7802111, 130696933, -123954975, -56155754
    .word 62432130, 1045830790, -991881955, -449355736
    .word -107519591, 83766636, -36215937, -28449261
    .word -860366775, 670296732, -289798246, -227649666
    .word 75251964, 48835058, 88091039, 9337037
    .word 602162722, 390775867, 704900404, 74714537
    .word -120670867, -103234978, -117496916, 100229847
    .word -965602675, -826081501, -940204867, 802034582
    .word -114843933, -18913961, 83813094, 114382948
    .word -918975820, -151348638, 670668487, 915287039
    .word -89056321, -15801982, -131781641, -69740867
    .word -712624546, -126446726, -1054510573, -558063180
    .word 102579498, -103019692, 47751177, 99392088
    .word 820836380, -824358792, 382102701, 795330874
    .word 23396242, 81518345, 74293588, 428326
    .word 187215642, 652306012, 594493842, 3427445
    .word 98739054, 59314952, -34178366, 119775945
    .word 790105326, 474635492, -273493698, 958441551
    .word -119224607, 48471700, 6576175, -12196542
    .word -954029770, 387868293, 52622247, -97596163
    .word 11103164, 24902359, 94411594, -16752816
    .word 88847003, 199267521, 755477192, -134055256
    .word -57409115, -21153076, -58039043, 98900077
    .word -459385073, -169265932, -464425727, 791393824
    .word 69574326, 49675259, -96648403, -131304314
    .word 556730526, 397499116, -773376034, -1050691024
    .word -7985897, 61431616, -32454140, -4113002
    .word -63902777, 491572939, -259696522, -32912051
    .word -100021854, -40333324, -35498663, 31781184
    .word -800370232, -322745386, -284058653, 254311559
    .word -128164980, -61574386, -54284329, -75073484
    .word -1025570220, -492715378, -434380680, -600734533
    .word 35141214, 52016452, -5848037, -91608995
    .word 281198363, 416233234, -46795721, -733050925
    .word -48818355, 58358144, 60535714, 74749593
    .word -390642210, 466979159, 484403973, 598142773
    .word -62061822, -43194148, -104784816, 9842125
    .word -496615818, -345637567, -838483233, 78756227
    .word 12130614, 86477887, 69454824, -21686754
    .word 97068610, 691992037, 555774277, -173536399
    .word 86346673, 61239014, -71139197, -22587464
    .word 690942068, 490031747, -569252552, -180743838
    .word -115504656, -101003336, 14542514, -35754446
    .word -924262895, -808224005, 116368522, -286105417
    .word 19878338, -92175857, -14171275, 18624588
    .word 159065538, -737586928, -113397885, 149033088
    .word 88043341, 74172107, -33361792, -47907921
    .word 704518727, 593521757, -266959511, -383356960
    .word 133035932, 26344019, -132703565, -69773246
    .word 1064547351, 210803617, -1061887766, -558322275
    .word 115121897, 45837102, 77094202, -73784197
    .word 921200075, 366786362, 616904225, -590417719
    .word -6764114, -64379213, -95562246, -3613662
    .word -54126126, -515159473, -764684656, -28916356
    .word 34809444, -34971158, -9757140, 8411857
    .word 278543555, -279837583, -78076181, 67311289
    .word -84537838, -39012451, 99594153, -19837980
    .word -676467855, -312175822, 796947788, -158742595
    .word 3718839, -132674289, 97597529, -117246993
    .word 29757977, -1061653501, 780970896, -938204994
    .word 73825164, 40718170, -53818192, -58711370
    .word 590745535, 325824906, -430650674, -469805657
    .word 77591978, 66961607, 63792371, -4553260
    .word 620887406, 535823670, 510463591, -36434975
    .word 75539961, 80305168, -28976695, -61246715
    .word 604467261, 642598226, -231870168, -490093370
    .word -111284191, 10143115, 133081916, -98861208
    .word -890490930, 81164735, 1064915313, -791082797
    .word -114818919, 61166631, -118655066, 130859997
    .word -918775659, 489452541, -949472329, 1047135620
    .word 46678096, -373021, -80595594, 87297914
    .word 373515957, -2984897, -644922201, 698553855
    .word 90670588, -110201077, -87844233, -72621624
    .word 725541836, -881823902, -702925474, -581114864
    .word -122939181, 54749182, -90041923, -58652679
    .word -983753619, 438100412, -720511287, -469336014
    .word 14985025, -33301670, -106978674, -21443809
    .word 119909474, -266478417, -856038383, -171592364
    .word -66112528, -97439895, -83853696, -65413984
    .word -529029380, -779709516, -670993382, -523439663
    .word -27428333, -69384555, -37493140, 25595380
    .word -219480247, -555211988, -300018366, 204813042
    .word 22237487, -116387112, -1178275, 24945477
    .word 177943339, -931324267, -9428502, 199612549
    .word 51997749, 107197955, 21625356, -118377542
    .word 416083573, 857793059, 173045095, -947251595
    .word 10522161, 114754391, 111943270, -10902551
    .word 84197844, 918259309, 895764849, -87241707
    .word -18774426, -125411933, 133025860, 110471088
    .word -150232085, -1003540465, 1064466756, 883984517
    .word -122985686, 64764693, -2419351, -51974898
    .word -984125749, 518244066, -19359534, -415900721
    .word -82707170, -79861655, 116616298, 38173873
    .word -661818934, -639049256, 933158202, 305465559
    .word -100913491, 43338530, 14044918, -83967863
    .word -807505070, 346792905, 112386782, -671906941
    .word 47600907, 42156432, -120936039, 77389872
    .word 380900248, 337333812, -967724569, 619270163
    .word -130220276, -124011993, 85013662, 54656334
    .word -1042016603, -992338210, 680275376, 437357447
    .word -130438551, -55781755, -82455164, 65617056
    .word -1043763229, -446363014, -659802394, 525064636
    .word -49823188, -44144526, 37051834, -87088032
    .word -398682837, -353242448, 296487055, -696874389
    .word -130355345, -130149827, 49576816, -84236437
    .word -1043097419, -1041452873, 396711380, -674056058
    .word -45867075, 45365991, -74544140, 1869885
    .word -367026205, 363016554, -596498747, 14962733
    .word 102773617, 57455860, 64217206, 128003797
    .word 822389712, 459759124, 513863101, 1024280441
    .word -46512477, 77063445, -22884410, -114661976
    .word -372190681, 616658109, -183119986, -917519808
    .word 113583210, -115186039, 92674397, -8117865
    .word 908887573, -921713336, 741576222, -64958779
    .word -39593842, 19223387, -71064168, -28242170
    .word -316828085, 153824650, -568652173, -225992533
.Lwntt_bottom0:
    .word -75074761, -600744752
    .word 75074761, 600744752
.Lwntt_constants1:
    .word 268361729, 268361729, 268361729, 268361729
    .word 872488961, 872488961, 872488961, 872488961
    .word -80825574, -80825574, -80825574, -80825574
    .word -646782234, -646782234, -646782234, -646782234
    .word 8, 8, 8, 8
    .word 2147483648, 2147483648, 2147483648, 2147483648
    .word 1179632, 1179632, 1179632, 1179632
    .word 9439649, 9439649, 9439649, 9439649
    .word -95545769, -95545769, -95545769, -95545769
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
.Lwntt_f1_pair2048:
    .word 1, -94359459, -88883151, -37060134
    .word 8, -755083059, -711260559, -296562524
    .word 101426887, 34484970, -1760332, -127154536
    .word 811638016, 275955552, -14086525, -1017515753
    .word 1, -88883151, 4134539, -59623995
    .word 8, -711260559, 33085399, -477123004
    .word 4134539, -121188548, -59623995, -72961096
    .word 33085399, -969774737, -477123004, -583849125
    .word 111022075, -59791954, 77145261, 69503218
    .word 888420609, -478467045, 617331641, 556178501
    .word 38966950, -111680447, -52795642, 52684402
    .word 311821243, -893689032, -422481172, 421591008
    .word 38966950, -57120014, -111680447, 92163034
    .word 311821243, -457085653, -893689032, 737506832
    .word -124377663, -24561696, 99075374, -120860530
    .word -995294666, -196547551, 792820744, -967149872
    .word 57851291, -11966145, 25037710, -129908902
    .word 462937476, -95755460, 200356709, -1039556735
    .word -52795642, 104999679, 52684402, 8913104
    .word -422481172, 840228204, 421591008, 71324422
    .word 107729687, 8576204, -102467220, 114277051
    .word 862074269, 68628481, -819962967, 914467571
    .word -75049144, -34173941, -95266637, 31917217
    .word -600558098, -273466637, -762342477, 255407885
    .word 57851291, -12487842, -11966145, -124888953
    .word 462937476, -99930182, -95755460, -999386110
    .word 17736730, 14657186, -106591150, -103147491
    .word 141932822, 117289702, -852963470, -825406630
    .word 7876743, 123648148, -68134589, 69885688
    .word 63031256, 989456943, -545226461, 559239102
    .word 25037710, -14923883, -129908902, 44623710
    .word 200356709, -119423864, -1039556735, 357087756
    .word -129234257, 66589661, -25195676, -14289570
    .word -1034158092, 532863641, -201620784, -114347966
    .word 95419867, 28963532, -74507942, 66661807
    .word 763568654, 231771913, -596227292, 533440968
    .word -75049144, -37392883, -34173941, 48993919
    .word -600558098, -299225248, -273466637, 392059033
    .word -39921512, -114614401, -117451873, 123628036
    .word -319459837, -917167112, -939873124, 989296003
    .word -74587161, 25955374, 61038907, -55576850
    .word -596861219, 207700038, 488445410, -444736949
    .word -95266637, 53905776, 31917217, 53329000
    .word -762342477, 431364684, 255407885, 426749209
    .word -93434602, -7678546, 55021010, 108173310
    .word -747682170, -61445244, 440289007, 865624228
    .word 103195544, 76634100, 103612677, 32601470
    .word 825791159, 613241229, 829129140, 260883413
    .word 7876743, 43815848, 123648148, 3273478
    .word 63031256, 350623084, 989456943, 26195019
    .word 118232583, -55359594, 31055296, -58086188
    .word 946120520, -442998424, 248510623, -464817168
    .word -4562919, 125015397, -5372370, -25622486
    .word -36513381, 1000397940, -42990768, -205036202
    .word -68134589, -57872565, 69885688, 35377985
    .word -545226461, -463107715, 559239102, 283101635
    .word -33954732, 123332121, 53058120, -14747942
    .word -271712483, 986928032, 424581573, -118015950
    .word 27021900, -33312559, 86195465, 20884556
    .word 216234590, -266573688, 689753164, 167122349
    .word 95419867, 39426716, 28963532, 24885549
    .word 763568654, 315500382, 231771913, 199139086
    .word 102518035, 97187636, -87155725, -131114003
    .word 820369598, 777714691, -697437354, -1049200192
    .word 39511673, -58643356, 34062287, -30491758
    .word 316180224, -469275737, 272573159, -244001080
    .word -74507942, 61535725, 66661807, 117616582
    .word -596227292, 492421046, 533440968, 941191158
    .word 75956628, 3676234, -128512987, 100964963
    .word 607819964, 29417952, -1028386347, 807941609
    .word -87560843, 249684, 9228829, -59335787
    .word -700679189, 1998021, 73850915, -474816707
    .word -74587161, -92443049, 25955374, 107056668
    .word -596861219, -739747567, 207700038, 856688637
    .word -110438365, 61239024, 43490370, -69707397
    .word -883749646, 490046786, 348018545, -557812382
    .word -59013034, -30541095, 109808184, -30586919
    .word -472233973, -244395884, 878706813, -244762577
    .word 61038907, -29352283, -55576850, 37201490
    .word 488445410, -234882776, -444736949, 297693683
    .word 119108456, -132835629, 74713728, -67540246
    .word 953129429, -1062976983, 597874033, -540470411
    .word -103003154, -28321381, -83819223, 29106585
    .word -824251616, -226633294, -670738005, 232916652
    .word 103195544, 113924114, 76634100, 23010218
    .word 825791159, 911643299, 613241229, 184132317
    .word 23951689, -2375455, -70212844, 41380291
    .word 191666154, -19008861, -561857069, 331133275
    .word -97187925, 55618658, -125111089, -44781064
    .word -777717003, 445071505, -1001163686, -358346934
    .word 103612677, 16143768, 32601470, -4466559
    .word 829129140, 129185625, 260883413, -35742289
    .word -42778835, 91217697, -125090456, 42243208
    .word -342324701, 729942058, -1000998577, 338038508
    .word -51494956, -126412629, 94157614, -129995108
    .word -412072826, -1011578867, 753467855, -1040246572
    .word -4562919, 109166072, 125015397, -118361895
    .word -36513381, 873568506, 1000397940, -947155300
    .word 13220339, -103560383, -82581591, -62953584
    .word 105791768, -828710673, -660834229, -503767034
    .word -78220446, -71866863, -81349204, -69212590
    .word -625935484, -575092856, -650972424, -553852838
    .word -5372370, -37524525, -25622486, -34988268
    .word -42990768, -300278673, -205036202, -279983043
    .word 90226001, -83408189, 87496880, -7280676
    .word 722006310, -667448830, 700167344, -58261410
    .word 55462950, 9838560, -25791805, -92496251
    .word 443825499, 78730104, -206391126, -740173300
    .word 27021900, 12509150, -33312559, 31428998
    .word 216234590, 100100693, -266573688, 251501060
    .word -10491136, 72447373, -130443821, -103726434
    .word -83952146, 579738212, -1043837263, -830039446
    .word 66429461, 61521619, 117346700, 88606739
    .word 531581689, 492308167, 939031509, 709048655
    .word 86195465, 91033783, 20884556, -88284084
    .word 689753164, 728470342, 167122349, -706466706
    .word 100397153, -16856696, -108632593, 109920833
    .word 803397881, -134890616, -869299501, 879608252
    .word 117471452, -92327991, 118237642, -122909538
    .word 940029799, -738826850, 946161003, -983546439
    .word 39511673, 33973957, -58643356, 95854177
    .word 316180224, 271866325, -469275737, 767044088
    .word -73891695, -52554928, 62205055, 41080842
    .word -591295962, -420554931, 497777157, 328737025
    .word -49536793, 53850811, -9552730, 91264176
    .word -396403218, 430924843, -76442835, 730313992
    .word 34062287, -51077544, -30491758, -11203591
    .word 272573159, -408732612, -244001080, -89653352
    .word -3587154, -54380724, -67603627, -88669926
    .word -28705116, -435165312, -540977598, -709554290
    .word 2724105, -81320166, 44958194, -111848160
    .word 21798827, -650740057, 359764363, -895031104
    .word -87560843, 66071483, 249684, -34248588
    .word -700679189, 528717079, 1998021, -274063977
    .word 51202908, -132073727, -88788564, -40825485
    .word 409735800, -1056880093, -710503655, -326693608
    .word 118147258, 83452831, 82178728, -131226887
    .word 945437733, 667806064, 657610440, -1050103512
    .word 9228829, 58279993, -59335787, 16972834
    .word 73850915, 466368034, -474816707, 135819976
    .word 49777014, 81182721, 10977245, -131258266
    .word 398325514, 649640195, 87842086, -1050354613
    .word -19030134, 58711218, -124234445, -97791158
    .word -152282897, 469818782, -994148607, -782544193
    .word -59013034, -19043957, -30541095, 130512129
    .word -472233973, -152393512, -244395884, 1044383877
    .word 5886820, -38084402, -24766883, -60272956
    .word 47107498, -304758919, -198189498, -482316118
    .word -26199714, -61566350, -64134454, -129439467
    .word -209655295, -492666113, -513216589, -1035800223
    .word 109808184, -114918765, -30586919, -54178032
    .word 878706813, -919602693, -244762577, -433543331
    .word -48497404, 67491801, -53652220, 82683845
    .word -388085822, 540082744, -429335679, 661652486
    .word -55413909, 71117396, -93748220, -126805089
    .word -443433063, 569095473, -750191804, -1014719409
    .word -103003154, -64359461, -28321381, 80587323
    .word -824251616, -515017140, -226633294, 644875702
    .word 108437464, 127089417, 72441362, 15930851
    .word 867738040, 1016994658, 579690110, 127481821
    .word -92106720, 12204215, -114464630, 88786660
    .word -737056196, 97660543, -915968615, 710488419
    .word -83819223, 54483761, 29106585, -52195807
    .word -670738005, 435989835, 232916652, -417681174
    .word 133053517, 128627557, 88070172, 21996929
    .word 1064720566, 1029303159, 704754940, 176023778
    .word 115853220, -100649360, 1188293, -100468713
    .word 927080387, -805416091, 9508956, -803970518
    .word -97187925, -15856982, 55618658, -100047062
    .word -777717003, -126890707, 445071505, -800596383
    .word -21515166, -7808825, -3101961, -92403911
    .word -172168615, -62487763, -24822506, -739434377
    .word -122782605, -59093787, -52252226, 75371193
    .word -982530696, -472880175, -418132650, 603135198
    .word -125111089, -3383140, -44781064, -4381482
    .word -1001163686, -27072556, -358346934, -35061486
    .word -88798199, -96975872, 96659660, -33887488
    .word -710580756, -776020113, 773489722, -271174383
    .word 108101327, 8517750, -61449564, 128232309
    .word 865048205, 68160721, -491731568, 1026140306
    .word -51494956, 94128207, -126412629, 81947618
    .word -412072826, 753232535, -1011578867, 655761052
    .word -107770128, -121481165, -79383144, 102707307
    .word -862397885, -972116316, -635239623, 821884190
    .word -55918284, -121511616, -12860286, 110321296
    .word -447469171, -972359991, -102910553, 882812836
    .word 94157614, -94745582, -129995108, 83778545
    .word 753467855, -758172892, -1040246572, 670412492
    .word -33271262, -118844245, 130437880, 85620472
    .word -266243221, -951015161, 1043789722, 685151956
    .word -39566197, -20895531, -41814363, 35210032
    .word -316616536, -167210173, -334606805, 281757642
    .word -78220446, -77865024, -71866863, -93147163
    .word -625935484, -623091327, -575092856, -745382027
    .word 86881995, -133866719, -33746267, 125085657
    .word 695246913, -1071227970, -270044305, 1000960174
    .word 73387536, -131550195, -95911404, 38948355
    .word 587261582, -1052690686, -767502030, 311672442
    .word -81349204, -124056750, -69212590, -28109537
    .word -650972424, -992726657, -553852838, -224938076
    .word 62563710, 110233929, 31317122, 99696876
    .word 500647185, 882113708, 250605806, 797794126
    .word 98985216, 85267876, -109792801, 44084341
    .word 792099282, 682330413, -878583715, 352771618
    .word 55462950, -113706111, 9838560, -26296955
    .word 443825499, -909898796, 78730104, -210433436
    .word 106928693, -28277110, 11651548, -41764817
    .word 855664556, -226279029, 93237992, -334210328
    .word 102886818, 92796018, -7691513, 42366272
    .word 823320673, 742572095, -61549009, 339023290
    .word -25791805, -101285862, -92496251, -104971311
    .word -206391126, -810509506, -740173300, -840001198
    .word 128902553, 46583476, -102718147, -105104126
    .word 1031503731, 372770191, -821970934, -841064010
    .word 4418993, -63884272, -104334551, 65718623
    .word 35361656, -511214583, -834905719, 525893423
    .word 66429461, 80665012, 61521619, 27014621
    .word 531581689, 645497385, 492308167, 216176342
    .word -74767754, 132268096, -87614489, -33685130
    .word -598306360, 1058435472, -701108475, -269555075
    .word 107506771, -40792703, -82981608, -115473913
    .word 860290451, -326431280, -664035244, -924045097
    .word 117346700, -72985049, 88606739, 47399732
    .word 939031509, -584040801, 709048655, 379302033
    .word -25432642, 70011544, -125462211, 7879247
    .word -203517033, 560246226, -1003973434, 63051293
    .word 114945544, -47548096, -50214735, 738122
    .word 919816984, -380489271, -401828244, 5906598
    .word 117471452, 83028368, -92327991, 57430176
    .word 940029799, 664409427, -738826850, 459567630
    .word -73947968, 32111385, 57856176, 87005365
    .word -591746270, 256961656, 462976567, 696234144
    .word 51067937, -15386430, -69051764, -110322862
    .word 408655735, -123125257, -552565877, -882825368
    .word 118237642, -4346784, -122909538, 39544477
    .word 946161003, -34783826, -983546439, 316442728
    .word 3118742, -19476468, 95131050, -15006689
    .word 24956790, -155854550, 761257483, -120086494
    .word -49156688, -13111047, 23108841, 129020480
    .word -393361543, -104917192, 184921518, 1032447406
    .word -49536793, -31343175, 53850811, -127555231
    .word -396403218, -250814287, 430924843, -1020722194
    .word 47713217, 14045862, 10035745, 27536887
    .word 381810602, 112397767, 80308017, 220355618
    .word 114706887, -114248694, -20811325, 72194341
    .word 917907203, -914240652, -166536340, 577713400
    .word -9552730, -115742786, 91264176, -22648270
    .word -76442835, -926196672, 730313992, -181235937
    .word -13762479, -45566253, -106356238, -130288157
    .word -110130080, -364630171, -851083658, -1042591608
    .word 123038553, -113509302, 128942751, -59562139
    .word 984578843, -908323891, 1031825403, -476628020
    .word 2724105, 109190604, -81320166, 107587627
    .word 21798827, 873764815, -650740057, 860937476
    .word 36322876, 119241942, 26532641, -41179839
    .word 290662840, 954197611, 212319442, -329529219
    .word 9520717, -114363800, -59388715, -32706276
    .word 76186661, -915161753, -475240247, -261722091
    .word 44958194, -49747339, -111848160, 108951171
    .word 359764363, -398088049, -895031104, 871848825
    .word -96474984, -93051910, -131869663, 33349268
    .word -772011909, -744619793, -1055247132, 266867440
    .word 119749577, -45317496, -113429154, -15747292
    .word 958259806, -362639569, -907682531, -126012946
    .word 118147258, 45247852, 83452831, -8405445
    .word 945437733, 362082264, 667806064, -67262034
    .word -127973226, 112477387, 62473241, 129530710
    .word -1024067073, 900066303, 499923234, 1036530368
    .word -111265682, -17122240, 83304427, -86745805
    .word -890370000, -137015552, 666618506, -694157093
    .word 82178728, 22048393, -131226887, -64621084
    .word 657610440, 176435603, -1050103512, -517110699
    .word 10257185, -18482404, -112791601, 128395336
    .word 82080024, -147899853, -902580706, 1027444880
    .word 29921580, -2604742, -134000090, -51199168
    .word 239438403, -20843661, -1072295231, -409705872
    .word -19030134, -123339912, 58711218, 130116563
    .word -152282897, -986990377, 469818782, 1041218479
    .word 64102303, 50542723, 27575147, 63676418
    .word 512959311, 404452869, 220661782, 509551295
    .word -102375674, 116780293, 3878254, 10087333
    .word -819230397, 934499008, 31034556, 80720834
    .word -124234445, -105973505, -97791158, 127506149
    .word -994148607, -848020953, -782544193, 1020329430
    .word -35093625, -3707042, -7884398, 116430058
    .word -280826130, -29664483, -63092513, 931696359
    .word -89254573, 107028868, 115806614, -44162698
    .word -714232751, 856466176, 926707436, -353398647
    .word -26199714, -78068185, -61566350, -27327804
    .word -209655295, -624717061, -492666113, -218682494
    .word -20110258, 33704739, 84922566, 29710352
    .word -160926263, 269711990, 679567174, 237748115
    .word -9414919, 118100191, 55727567, 44085140
    .word -75340044, 945061093, 445943016, 352778012
    .word -64134454, -128922759, -129439467, -69384944
    .word -513216589, -1031665424, -1035800223, -555232049
    .word -131504992, 21053846, 30820531, 53023913
    .word -1052328963, 168477041, 246631987, 424307842
    .word -67254375, -92409798, 121124244, 46998758
    .word -538182814, -739481486, 969260164, 376093360
    .word -55413909, -7229561, 71117396, -94105751
    .word -443433063, -57852377, 569095473, -753052837
    .word -115610341, -9925278, 72383578, -90700115
    .word -925136821, -79424038, 579227711, -725800264
    .word -132164132, -114810777, 126072923, 130682744
    .word -1057603532, -918738552, 1008860472, 1045749172
    .word -93748220, 32553828, -126805089, 86795132
    .word -750191804, 260502172, -1014719409, 694551818
    .word -18080430, 84813193, 19807406, -118263694
    .word -144683178, 678691950, 158502781, -946369477
    .word -60782569, 105569641, -24205183, 33287327
    .word -486394142, 844789153, -193694663, 266371776
    .word -92106720, 124817445, 12204215, -7904045
    .word -737056196, 998813889, 97660543, -63249732
    .word 63535012, 13399849, -114434451, -50419906
    .word 508419736, 107228243, -915727117, -403470063
    .word -85498686, 49139977, -42722607, 121936012
    .word -684177400, 393227818, -341874753, 975756092
    .word -114464630, 37386836, 88786660, -101123009
    .word -915968615, 299176858, 710488419, -809206324
    .word -40346014, -7220523, 103901716, 54992137
    .word -322856786, -57780054, 831442087, 440057960
    .word 88821917, 22507946, -49626684, -84580165
    .word 710770552, 180113037, -397122543, -676827214
    .word 115853220, -97822312, -100649360, 83166718
    .word 927080387, -782793494, -805416091, 665516531
    .word -127801520, 98236979, 23675865, 75480154
    .word -1022693047, 786111741, 189458956, 604007125
    .word 13596686, 31347133, -118091437, 110182679
    .word 108803371, 250845960, -944991042, 881703596
    .word 1188293, -55364436, -100468713, 130279367
    .word 9508956, -443037170, -803970518, 1042521269
    .word 118637514, -50838632, 89484279, -67321262
    .word 949360858, -406820791, 716070904, -538718057
    .word -79164149, 82365050, 121332539, -129978535
    .word -633487182, 659101425, 970926981, -1040113952
    .word -122782605, -37337771, -59093787, -72584556
    .word -982530696, -298784230, -472880175, -580835977
    .word 128591575, 17528602, -119550011, -13204979
    .word 1029015224, 140267341, -956662840, -105668854
    .word -101151488, 17607089, -121932161, 51729786
    .word -809434219, 140895410, -975725275, 413951982
    .word -52252226, 77511223, 75371193, -123273564
    .word -418132650, 620260141, 603135198, -986459448
    .word -104393257, -6502346, 14522553, 82924995
    .word -835375496, -52033059, 116212342, 663582216
    .word 66259732, -113099766, 132098104, 88853504
    .word 530223484, -905046703, 1057075162, 711023318
    .word 108101327, -108552939, 8517750, -53266971
    .word 865048205, -868662094, 68160721, -426252840
    .word -15736747, 6520997, 3426420, 96187466
    .word -125928563, 52182308, 27418891, 769711133
    .word 70826107, 124256415, -65096108, -112604587
    .word 566764520, 994324416, -520911935, -901084183
    .word -61449564, 114933078, 128232309, -95766771
    .word -491731568, 919717228, 1026140306, -766344648
    .word 106991417, 86949669, 119808199, -52313235
    .word 856166486, 695788453, 958728911, -418620856
    .word -4004551, 94110444, -127054605, -5448093
    .word -32045209, 753090392, -1016716086, -43596718
    .word -55918284, -65925941, -121511616, -88529538
    .word -447469171, -527552423, -972359991, -708430878
    .word -42065154, -37927351, -69125183, 124036736
    .word -336613684, -303502166, -553153390, 992566501
    .word -38942633, 125462946, -43267870, 29050970
    .word -311626654, 1003979315, -346238056, 232471609
    .word -12860286, 23798727, 110321296, -67584180
    .word -102910553, 190442122, 882812836, -540821979
    .word 117938043, -34407890, -85760030, 20455097
    .word 943763553, -275338743, -686268727, 163685733
    .word -83793240, 99233926, -14152688, 97618090
    .word -670530084, 794089508, -113252609, 781159269
    .word -39566197, 58461900, -20895531, 75434398
    .word -316616536, 467823690, -167210173, 603640977
    .word 4454410, -63675978, 112999660, 75933036
    .word 35645070, -509547774, 904245635, 607631177
    .word 92708973, -42459788, 24497606, 127586637
    .word 741875543, -339771624, 196034690, 1020973511
    .word -41814363, 132977258, 35210032, -52268801
    .word -334606805, 1064110327, 281757642, -418265286
    .word 71490907, 92596728, 101133209, 31186903
    .word 572084382, 740977337, 809287947, 249563768
    .word -118154191, -15096732, -32232612, -41040167
    .word -945493212, -120807036, -257931738, -328411536
    .word 73387536, 7706808, -131550195, 10358297
    .word 587261582, 61671402, -1052690686, 82889142
    .word 15602674, -59403008, -43660371, -50254119
    .word 124855684, -475354622, -349378926, -402143402
    .word 101426887, -1760332, 111022075, 77145261
    .word 811638016, -14086525, 888420609, 617331641
    .word -95911404, -100013032, 38948355, 8035889
    .word -767502030, -800324069, 311672442, 64304774
    .word -1706650, 64364030, -111110016, 111953464
    .word -13656951, 515053702, -889124330, 895873768
    .word -124377663, 99075374, 107729687, -102467220
    .word -995294666, 792820744, 862074269, -819962967
    .word 98985216, 72434692, 85267876, -95750403
    .word 792099282, 579636736, 682330413, -766213668
    .word 92317976, 50903900, -109335470, 17317587
    .word 738746708, 407343079, -874924062, 138578757
    .word 17736730, -106591150, -129234257, -25195676
    .word 141932822, -852963470, -1034158092, -201620784
    .word -109792801, -116408600, 44084341, -41550894
    .word -878583715, -931524647, 352771618, -332498474
    .word 43207719, 132025205, 78999693, -12268452
    .word 345756716, 1056491810, 632171173, -98174580
    .word -39921512, -117451873, -93434602, 55021010
    .word -319459837, -939873124, -747682170, 440289007
    .word 102886818, 129856940, 92796018, 115985316
    .word 823320673, 1039140925, 742572095, 928137445
    .word -109901095, 37289213, -42457037, -1056693
    .word -879450305, 298395660, -339749610, -8455866
    .word 118232583, 31055296, -33954732, 53058120
    .word 946120520, 248510623, -271712483, 424581573
    .word -7691513, -115358377, 42366272, 41133522
    .word -61549009, -923120555, 339023290, 329158581
    .word -15515676, -107882693, -37850921, -9471407
    .word -124159509, -863298653, -302890558, -75792073
    .word 102518035, -87155725, 75956628, -128512987
    .word 820369598, -697437354, 607819964, -1028386347
    .word 4418993, -43327812, -63884272, 77482375
    .word 35361656, -346717724, -511214583, 620029294
    .word 93613712, -98415711, 106652847, -21407235
    .word 749115444, -787541990, 853457182, -171304930
    .word -110438365, 43490370, 119108456, 74713728
    .word -883749646, 348018545, 953129429, 597874033
    .word -104334551, 49907618, 65718623, 39235394
    .word -834905719, 399370633, 525893423, 313969385
    .word 9037396, -123745979, -98155920, -129424717
    .word 72319031, -990239806, -785463091, -1035682191
    .word 23951689, -70212844, -42778835, -125090456
    .word 191666154, -561857069, -342324701, -1000998577
    .word 107506771, 49419628, -40792703, -104719470
    .word 860290451, 395465640, -326431280, -837985917
    .word 120883129, 133516735, 8635912, -130906566
    .word 967330714, 1068427328, 69106276, -1047540240
    .word 13220339, -82581591, 90226001, 87496880
    .word 105791768, -660834229, 722006310, 700167344
    .word -82981608, -20788360, -115473913, 29942400
    .word -664035244, -166352569, -924045097, 239605009
    .word -67711882, -126288537, -13078882, 73245622
    .word -541843876, -1010585858, -104659801, 586125958
    .word -10491136, -130443821, 100397153, -108632593
    .word -83952146, -1043837263, 803397881, -869299501
    .word 114945544, 72674622, -47548096, 71348610
    .word 919816984, 581556703, -380489271, 570945693
    .word -45944037, 93954361, 9049831, 62222273
    .word -367653274, 751841385, 72418538, 497914939
    .word -73891695, 62205055, -3587154, -67603627
    .word -591295962, 497777157, -28705116, -540977598
    .word -50214735, 18583286, 738122, -67983441
    .word -401828244, 148707131, 5906598, -544016945
    .word 21823146, 73259415, 8423626, 5030690
    .word 174633132, 586236332, 67407522, 40256577
    .word 51202908, -88788564, 49777014, 10977245
    .word 409735800, -710503655, 398325514, 87842086
    .word 51067937, 15893809, -15386430, 8253798
    .word 408655735, 127185404, -123125257, 66048525
    .word 67715314, -71129577, 93390523, -60165964
    .word 541871339, -569192947, 747329441, -481459947
    .word 5886820, -24766883, -48497404, -53652220
    .word 47107498, -198189498, -388085822, -429335679
    .word -69051764, 104950550, -110322862, -32815705
    .word -552565877, 839835064, -882825368, -262597764
    .word 12510248, -52371147, 121398556, -83210588
    .word 100109480, -419084279, 971455263, -665867588
    .word 108437464, 72441362, 133053517, 88070172
    .word 867738040, 579690110, 1064720566, 704754940
    .word -49156688, 11574480, -13111047, -25910633
    .word -393361543, 92621279, -104917192, -207342011
    .word 68608212, 63276436, -75168718, -99976493
    .word 549016486, 506350559, -601514953, -800031676
    .word -21515166, -3101961, -88798199, 96659660
    .word -172168615, -24822506, -710580756, 773489722
    .word 23108841, 70364253, 129020480, -130606761
    .word 184921518, 563068673, 1032447406, -1045141141
    .word -118191583, 20225858, 112033524, 56701786
    .word -945792430, 161851317, 896514424, 453738909
    .word -107770128, -79383144, -33271262, 130437880
    .word -862397885, -635239623, -266243221, 1043789722
    .word 114706887, 43592150, -114248694, 65884266
    .word 917907203, 348833009, -914240652, 527218931
    .word -54558996, 131974043, -129863659, 38005105
    .word -436591880, 1056082402, -1039194691, 304124369
    .word 86881995, -33746267, 62563710, 31317122
    .word 695246913, -270044305, 500647185, 250605806
    .word -20811325, 96902076, 72194341, -42481534
    .word -166536340, 775429583, 577713400, -339945640
    .word -14940772, -24952653, -23351077, 14001954
    .word -119559013, -199676066, -186859938, 112046406
    .word 106928693, 11651548, 128902553, -102718147
    .word 855664556, 93237992, 1031503731, -821970934
    .word 123038553, -132034735, -113509302, 119080758
    .word 984578843, -1056568071, -908323891, 952907784
    .word -91572514, -75693852, -122923463, 95985868
    .word -732781374, -605717179, -983657870, 768097906
    .word -74767754, -87614489, -25432642, -125462211
    .word -598306360, -701108475, -203517033, -1003973434
    .word 128942751, 9728280, -59562139, 95948750
    .word 1031825403, 77847621, -476628020, 767800880
    .word -35953266, -28582092, -90194758, -35576283
    .word -287705148, -228719555, -721756298, -284688455
    .word -73947968, 57856176, 3118742, 95131050
    .word -591746270, 462976567, 24956790, 761257483
    .word 9520717, -102879600, -114363800, 1514103
    .word 76186661, -823262913, -915161753, 12116152
    .word -56611881, 118374749, 103901464, -50618076
    .word -453019472, 947258161, 831440071, -405055858
    .word 47713217, 10035745, -13762479, -106356238
    .word 381810602, 80308017, -110130080, -851083658
    .word -59388715, 62642096, -32706276, 43851134
    .word -475240247, 501274445, -261722091, 350905450
    .word -3270975, 44730232, 55218953, 21757144
    .word -26174989, 357940166, 441872986, 174104971
    .word 36322876, 26532641, -96474984, -131869663
    .word 290662840, 212319442, -772011909, -1055247132
    .word 119749577, 15934115, -45317496, 113051742
    .word 958259806, 127507941, -362639569, 904662406
    .word 115627430, 86759988, -69164877, 103750629
    .word 925273571, 694270589, -553471029, 830233059
    .word -127973226, 62473241, 10257185, -112791601
    .word -1024067073, 499923234, 82080024, -902580706
    .word -113429154, 99045775, -15747292, -58274980
    .word -907682531, 792583887, -126012946, -466327919
    .word 94082674, -128447272, 35227052, 94687084
    .word 752868171, -1027860482, 281893839, 757704779
    .word 64102303, 27575147, -35093625, -7884398
    .word 512959311, 220661782, -280826130, -63092513
    .word -111265682, -107738657, -17122240, 81634831
    .word -890370000, -862146048, -137015552, 653258068
    .word 37223889, -105710722, -72469413, 9520431
    .word 297872924, -845918111, -579914580, 76184372
    .word -20110258, 84922566, -131504992, 30820531
    .word -160926263, 679567174, -1052328963, 246631987
    .word 83304427, -70632958, -86745805, 88900403
    .word 666618506, -565218904, -694157093, 711398613
    .word 47752774, 80214860, -133756733, 99941776
    .word 382127145, 641895179, -1070347840, 799753864
    .word -115610341, 72383578, -18080430, 19807406
    .word -925136821, 579227711, -144683178, 158502781
    .word 29921580, 2663915, -2604742, 4470909
    .word 239438403, 21317175, -20843661, 35777098
    .word 103903783, 112967367, -21490272, -21967234
    .word 831458628, 903987220, -171969408, -175786152
    .word 63535012, -114434451, -40346014, 103901716
    .word 508419736, -915727117, -322856786, 831442087
    .word -134000090, -41621433, -51199168, 123370702
    .word -1072295231, -333062941, -409705872, 987236765
    .word -17807350, -39755405, 53873460, -42132366
    .word -142497938, -318130616, 431106085, -337151528
    .word -127801520, 23675865, 118637514, 89484279
    .word -1022693047, 189458956, 949360858, 716070904
    .word -102375674, -89423511, 116780293, -63391960
    .word -819230397, -715584627, 934499008, -507275005
    .word 125651229, -55229440, 76194566, -18307710
    .word 1005485993, -441956905, 609723991, -146501917
    .word 128591575, -119550011, -104393257, 14522553
    .word 1029015224, -956662840, -835375496, 116212342
    .word 3878254, -87724110, 10087333, 25168326
    .word 31034556, -701985684, 80720834, 201401924
    .word -24918322, -83507247, 107765432, -100075679
    .word -199401342, -668241512, 862360307, -800825382
    .word -15736747, 3426420, 106991417, 119808199
    .word -125928563, 27418891, 856166486, 958728911
    .word -89254573, -94801649, 107028868, 18098132
    .word -714232751, -758621551, 856466176, 144824833
    .word -96190084, 33281565, -60479394, 25038444
    .word -769732082, 266325668, -483968076, 200362582
    .word -42065154, -69125183, 117938043, -85760030
    .word -336613684, -553153390, 943763553, -686268727
    .word 115806614, -24529281, -44162698, 131684078
    .word 926707436, -196288159, -353398647, 1053762044
    .word -37440707, 110120140, -52980017, 7723463
    .word -299607945, 881203146, -423956578, 61804679
    .word 4454410, 112999660, 71490907, 101133209
    .word 35645070, 904245635, 572084382, 809287947
    .word -9414919, 117155118, 118100191, -124710345
    .word -75340044, 937498432, 945061093, -997956853
    .word 106306913, -55224444, -100466474, 60131389
    .word 850688950, -441916926, -803952601, 481183271
    .word 15602674, -43660371, -1706650, -111110016
    .word 124855684, -349378926, -13656951, -889124330
    .word 55727567, -50316967, 44085140, -25112786
    .word 445943016, -402646325, 352778012, -200957482
    .word -7754776, -91203536, 73840248, -100035509
    .word -62055252, -729828739, 590884273, -800503934
    .word 92317976, -109335470, 43207719, 78999693
    .word 738746708, -874924062, 345756716, 632171173
    .word -67254375, 38600064, -92409798, -103442096
    .word -538182814, 308885349, -739481486, -827764117
    .word 93764011, -118451489, 104810318, -6440177
    .word 750318166, -947872249, 838712900, -51535570
    .word -109901095, -42457037, -15515676, -37850921
    .word -879450305, -339749610, -124159509, -302890558
    .word 121124244, 91582841, 46998758, 23736266
    .word 969260164, 732864012, 376093360, 189942297
    .word -99649807, -125689414, -121763928, -43860294
    .word -797417470, -1005791557, -974379042, -350978750
    .word 93613712, 106652847, 9037396, -98155920
    .word 749115444, 853457182, 72319031, -785463091
    .word -132164132, 63822608, -114810777, -24995281
    .word -1057603532, 510721136, -918738552, -200017184
    .word 88127483, -55756741, 38557751, 121936536
    .word 705213554, -446176472, 308546752, 975760285
    .word 120883129, 8635912, -67711882, -13078882
    .word 967330714, 69106276, -541843876, -104659801
    .word 126072923, -74288969, 130682744, -9166391
    .word 1008860472, -594475027, 1045749172, -73351274
    .word -11944039, -59370090, 118681442, 42112550
    .word -95578563, -475091206, 949712379, 336992957
    .word -45944037, 9049831, 21823146, 8423626
    .word -367653274, 72418538, 174633132, 67407522
    .word -60782569, 93709369, 105569641, 47375818
    .word -486394142, 749880910, 844789153, 379110668
    .word 25222372, 105722229, 69730234, -61389769
    .word 201834411, 846010192, 557995128, -491253077
    .word 67715314, 93390523, 12510248, 121398556
    .word 541871339, 747329441, 100109480, 971455263
    .word -24205183, -58554027, 33287327, -58819198
    .word -193694663, -468560908, 266371776, -470682859
    .word -71927331, -4100620, 24678781, 7688812
    .word -575576733, -32813973, 197484488, 61527395
    .word 68608212, -75168718, -118191583, 112033524
    .word 549016486, -601514953, -945792430, 896514424
    .word -85498686, 38003469, 49139977, -64174735
    .word -684177400, 304111278, 393227818, -513538926
    .word 36614586, 115638853, -40636505, 99383786
    .word 292997161, 925364980, -325181353, 795288718
    .word -54558996, -129863659, -14940772, -23351077
    .word -436591880, -1039194691, -119559013, -186859938
    .word -42722607, -41060625, 121936012, 53854341
    .word -341874753, -328575245, 975756092, 430953091
    .word -27713420, 91257367, 12928835, 52400369
    .word -221768270, 730259505, 103459096, 419318120
    .word -91572514, -122923463, -35953266, -90194758
    .word -732781374, -983657870, -287705148, -721756298
    .word 88821917, -52214559, 22507946, -73708249
    .word 710770552, -417831231, 180113037, -589827991
    .word -76743979, -55414672, 68094284, -6555828
    .word -614120503, -443439169, 544903932, -52461033
    .word -56611881, 103901464, -3270975, 55218953
    .word -453019472, 831440071, -26174989, 441872986
    .word -49626684, -74382709, -84580165, 70808086
    .word -397122543, -595225153, -676827214, 566620313
    .word 4794946, -28060729, -85380553, 13170895
    .word 38370107, -224547505, -683232077, 105396108
    .word 115627430, -69164877, 94082674, 35227052
    .word 925273571, -553471029, 752868171, 281893839
    .word 13596686, 36360185, 31347133, 30937235
    .word 108803371, 290961394, 250845960, 247565875
    .word -63128252, -35737651, -35573700, -114644546
    .word -505164762, -285979754, -284667785, -917408338
    .word 37223889, -72469413, 47752774, -133756733
    .word 297872924, -579914580, 382127145, -1070347840
    .word -118091437, 119408121, 110182679, 75234292
    .word -944991042, 955527408, 881703596, 602039689
    .word -17525989, -85649134, -105572999, -123514445
    .word -140246431, -685381315, -844816025, -988387025
    .word 103903783, -21490272, -17807350, 53873460
    .word 831458628, -171969408, -142497938, 431106085
    .word -79164149, -25521669, 82365050, -39119428
    .word -633487182, -204229445, 659101425, -313041402
    .word 75583593, -13358257, 37740619, -94779511
    .word 604834865, -106895415, 302007900, -758444398
    .word 125651229, 76194566, -24918322, 107765432
    .word 1005485993, 609723991, -199401342, 862360307
    .word 121332539, 32740667, -129978535, 8259421
    .word 970926981, 261997295, -1040113952, 66093521
    .word 105024062, -48901678, 60365675, -5454488
    .word 840423322, -391320902, 483058074, -43647892
    .word -96190084, -60479394, -37440707, -52980017
    .word -769732082, -483968076, -299607945, -423956578
    .word -101151488, 4531875, 17607089, -131773331
    .word -809434219, 36264960, 140895410, -1054476265
    .word -104033509, -21334010, 47088684, -15464517
    .word -832496721, -170718969, 376812965, -123750125
    .word 106306913, -100466474, -7754776, 73840248
    .word 850688950, -803952601, -62055252, 590884273
    .word -121932161, -70349884, 51729786, 102078353
    .word -975725275, -562953690, 413951982, 816851176
    .word 115697307, -89836754, 6748672, -124909768
    .word 925832740, -718891479, 54004208, -999552676
    .word 93764011, 104810318, -99649807, -121763928
    .word 750318166, 838712900, -797417470, -974379042
    .word 66259732, 57656632, -113099766, 75932276
    .word 530223484, 461379776, -905046703, 607625095
    .word -22317756, 2104456, 5171162, 128309434
    .word -178591099, 16840273, 41380661, 1026757476
    .word 88127483, 38557751, -11944039, 118681442
    .word 705213554, 308546752, -95578563, 949712379
    .word 132098104, 16635780, 88853504, 109278011
    .word 1057075162, 133122803, 711023318, 874464264
    .word 132686605, 131428146, -7985112, -58925293
    .word 1061784464, 1051714026, -63898446, -471531852
    .word 25222372, 69730234, -71927331, 24678781
    .word 201834411, 557995128, -575576733, 197484488
    .word 70826107, -98299009, 124256415, 123015800
    .word 566764520, -786608117, 994324416, 984396769
    .word 15365303, 133113483, -91996601, 53336975
    .word 122956194, 1065200426, -736175002, 426813026
    .word 36614586, -40636505, -27713420, 12928835
    .word 292997161, -325181353, -221768270, 103459096
    .word -65096108, -129164343, -112604587, -17617966
    .word -520911935, -1033598626, -901084183, -140982449
    .word -22520666, -55987088, 35343127, -32270664
    .word -180214825, -448019755, 282822695, -258236238
    .word -76743979, 68094284, 4794946, -85380553
    .word -614120503, 544903932, 38370107, -683232077
    .word -4004551, -3343999, 94110444, 61659983
    .word -32045209, -26759342, 753090392, 493415383
    .word 92142969, -22248902, 13373560, 33922053
    .word 737346267, -178040116, 107017873, 271450979
    .word -63128252, -35573700, -17525989, -105572999
    .word -505164762, -284667785, -140246431, -844816025
    .word -127054605, 101996619, -5448093, 12754707
    .word -1016716086, 816197124, -43596718, 102065689
    .word -26837670, 80440442, -13616049, 39193400
    .word -214760345, 643700331, -108958318, 313633341
    .word 75583593, 37740619, 105024062, 60365675
    .word 604834865, 302007900, 840423322, 483058074
    .word -38942633, 10938461, 125462946, -124755530
    .word -311626654, 87531729, 1003979315, -998318433
    .word 9337603, -34825939, 32808022, -100511573
    .word 74721347, -278684054, 262536283, -804313492
    .word -104033509, 47088684, 115697307, 6748672
    .word -832496721, 376812965, 925832740, 54004208
    .word -43267870, 101586483, 29050970, -64494117
    .word -346238056, 812915135, 232471609, -516094684
    .word -102925652, 14326100, -73068482, 121667542
    .word -823631430, 114640286, -584708449, 973607742
    .word -22317756, 5171162, 132686605, -7985112
    .word -178591099, 41380661, 1061784464, -63898446
    .word -83793240, 65416708, 99233926, -103773877
    .word -670530084, 523477439, 794089508, -830419094
    .word -72682071, 91789936, -29142254, -33066240
    .word -581616312, 734521228, -233202082, -264602594
    .word 15365303, -91996601, -22520666, 35343127
    .word 122956194, -736175002, -180214825, 282822695
    .word -14152688, 98628420, 97618090, 127410955
    .word -113252609, 789244129, 781159269, 1019567669
    .word 44834538, -36100426, 68460701, 3634942
    .word 358774843, -288882751, 547836074, 29087525
    .word 92142969, 13373560, -26837670, -13616049
    .word 737346267, 107017873, -214760345, -108958318
    .word 92708973, -112345532, -42459788, 76023073
    .word 741875543, -899011173, -339771624, 608351671
    .word 86686419, -119331478, -21963995, 15914280
    .word 693681875, -954914095, -175760233, 127349217
    .word 9337603, 32808022, -102925652, -73068482
    .word 74721347, 262536283, -823631430, -584708449
    .word 24497606, -132911079, 127586637, 74956723
    .word 196034690, -1063580749, 1020973511, 599818527
    .word 19853723, -26207703, -68446995, -59207945
    .word 158873419, -209719224, -547726396, -473793690
    .word -72682071, -29142254, 44834538, 68460701
    .word -581616312, -233202082, 358774843, 547836074
    .word -118154191, -117013907, -15096732, 124139814
    .word -945493212, -936368434, -120807036, 993391351
    .word 43095635, -86473858, 65630710, 132949342
    .word 344859797, -691980920, 525189926, 1063886937
    .word 86686419, -21963995, 19853723, -68446995
    .word 693681875, -175760233, 158873419, -547726396
    .word -32232612, -62418608, -41040167, 42040487
    .word -257931738, -499486050, -328411536, 336416294
    .word -64864388, -62771819, 109622985, -16540446
    .word -519057666, -502312514, 877224814, -132359921
    .word 43095635, 65630710, -64864388, 109622985
    .word 344859797, 525189926, -519057666, 877224814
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
.Lwntt_i1_pair2048:
    .word -80825574, -125849929, 81607229, -83211703
    .word -646782234, -1007076030, 653037192, -665876510
    .word -95425775, -72663597, 25857615, 77875391
    .word -763615931, -581468479, 206917751, 623174286
    .word 1, -109622985, 64864388, -65630710
    .word 8, -877224814, 519057666, -525189926
    .word -72601162, 72670433, 64343332, 73708246
    .word -580968862, 581523182, 514888072, 589827967
    .word 69879297, -33341725, 108249856, 29363104
    .word 559187959, -266807080, 866236764, 234969367
    .word -43095635, 68446995, -19853723, 21963995
    .word -344859797, 547726396, -158873419, 175760233
    .word -72129284, 112721785, -8775645, 19914224
    .word -577192801, 902022024, -70224447, 159357560
    .word -74145984, 89826556, 4361926, -44297467
    .word -593330833, 718809872, 34904995, -354477095
    .word -86686419, -68460701, -44834538, 29142254
    .word -693681875, -547836074, -358774843, 233202082
    .word 8550285, -30408974, 51662762, -74900089
    .word 68421072, -243338626, 413415642, -599365330
    .word 116986548, 45967171, -110393412, 13282942
    .word 936149502, 367838396, -883389923, 106292730
    .word 72682071, 73068482, 102925652, -32808022
    .word 581616312, 584708449, 823631430, -262536283
    .word 41597917, 25017275, 6875577, 118380367
    .word 332874762, 200193184, 55019727, 947303117
    .word -84128065, -38324694, -93756922, 81181630
    .word -673209420, -306681784, -750261439, 649631464
    .word -9337603, 13616049, 26837670, -13373560
    .word -74721347, 108958318, 214760345, -107017873
    .word 14455513, -7337958, -65427522, -55678290
    .word 115675875, -58719792, -523563975, -445548692
    .word -15613729, -131479984, 127759531, -51624579
    .word -124944148, -1052128844, 1022357043, -413110095
    .word -92142969, -35343127, 22520666, 91996601
    .word -737346267, -282822695, 180214825, 736175002
    .word -94664815, 111672734, -47518709, -124691724
    .word -757526578, 893627311, -380254110, -997807844
    .word -84760359, 130214770, 52745903, -345514
    .word -678269162, 1042004351, 422083151, -2764871
    .word -15365303, 7985112, -132686605, -5171162
    .word -122956194, 63898446, -1061784464, -41380661
    .word 38480265, -13137793, -119064844, 75310797
    .word 307926693, -105131219, -952780437, 602651897
    .word 75721540, -30030041, -84055644, -129443184
    .word 605938744, -240306329, -672629893, -1035829967
    .word 22317756, -6748672, -115697307, -47088684
    .word 178591099, -54004208, -925832740, -376812965
    .word -56910055, -14666325, -93219297, -64151493
    .word -455405519, -117362834, -745959257, -513352939
    .word 113437129, 31396169, 124525203, 94697825
    .word 907746349, 251238356, 996475310, 757790731
    .word 104033509, -60365675, -105024062, -37740619
    .word 832496721, -483058074, -840423322, -302007900
    .word -80171748, 6841225, 42759668, 131454905
    .word -641550189, 54744836, 342171323, 1051928157
    .word 40692940, -17662305, -66834424, -123268076
    .word 325632957, -141337259, -534822283, -986415531
    .word -75583593, 105572999, 17525989, 35573700
    .word -604834865, 844816025, 140246431, 284667785
    .word -58371731, -79448211, 40213972, -55400224
    .word -467102140, -635760302, 321800160, -443323553
    .word -125287290, 133565961, 131392139, 55524134
    .word -1002573681, 1068821245, 1051425891, 444315105
    .word 63128252, 85380553, -4794946, -68094284
    .word 505164762, 683232077, -38370107, -544903932
    .word 57681019, 90437647, -122474273, 132777523
    .word 461574926, 723699943, -980063363, 1062512008
    .word -9541532, -77233933, -17786773, 48117736
    .word -76353227, -618041212, -142333276, 385047643
    .word 76743979, -12928835, 27713420, 40636505
    .word 614120503, -103459096, 221768270, 325181353
    .word 53449546, -11125737, 109815384, 69115653
    .word 427713842, -89030349, 878764429, 553077129
    .word 115041357, -124676476, -12824387, 80796868
    .word 920583698, -997685827, -102623282, 646552523
    .word -36614586, -24678781, 71927331, -69730234
    .word -292997161, -197484488, 575576733, -557995128
    .word -64188106, 16901207, 15172106, 27997777
    .word -513645923, 135246802, 121410194, 224043751
    .word 47705654, -53834073, -63976005, -30844964
    .word 381750081, -430790903, -511948649, -246827504
    .word -25222372, -118681442, 11944039, -38557751
    .word -201834411, -949712379, 95578563, -308546752
    .word -15443018, 70846313, -53184447, 104529760
    .word -123578085, 566926213, -425592467, 836467820
    .word -1007090, 31480348, -46282744, 27856904
    .word -8058933, 251911973, -370363674, 222916457
    .word -88127483, 121763928, 99649807, -104810318
    .word -705213554, 974379042, 797417470, -838712900
    .word 106479240, 103237596, 2435114, -3561308
    .word 852067944, 826127668, 19486264, -28498291
    .word 67200531, 113916913, -120310155, -87890243
    .word 537751944, 911585675, -962745662, -703315113
    .word -93764011, -73840248, 7754776, 100466474
    .word -750318166, -590884273, 62055252, 803952601
    .word 45213861, 109669527, 101227141, -44640510
    .word 361810261, 877597252, 810039609, -357222193
    .word 114067896, 99959918, -85398423, 128794609
    .word 912793871, 799899040, -683375076, 1030639942
    .word -106306913, 52980017, 37440707, 60479394
    .word -850688950, 423956578, 299607945, 483968076
    .word 4805617, -85474244, 69998060, -48209707
    .word 38455498, -683981811, 560138324, -385783613
    .word -73084804, 13065862, -4211725, -57059969
    .word -584839061, 104555613, -33703057, -456605161
    .word 96190084, -107765432, 24918322, -76194566
    .word 769732082, -862360307, 199401342, -609723991
    .word -13758722, -89928619, 91735115, -42189946
    .word -110100015, -719626601, 734082539, -337612295
    .word 3287991, -8606509, -66235945, -72784065
    .word 26311154, -68870988, -530033136, -582432488
    .word -125651229, -53873460, 17807350, 21490272
    .word -1005485993, -431106085, 142497938, 171969408
    .word 70769001, -84506914, -123379198, -123245781
    .word 566307547, -676241045, -987304752, -986237122
    .word 17246712, 58948281, -28812233, 40389713
    .word 138011602, 471715807, -230561189, 323206474
    .word -103903783, 133756733, -47752774, 72469413
    .word -831458628, 1070347840, -382127145, 579914580
    .word -85059366, 59381389, 122680009, 5697013
    .word -680661875, 475181623, 981709703, 45588625
    .word -115128266, -43524414, 127086523, 8774502
    .word -921279161, -348290972, 1016971500, 70215301
    .word -37223889, -35227052, -94082674, 69164877
    .word -297872924, -281893839, -752868171, 553471029
    .word -59824617, 62594854, 6216201, -34074769
    .word -478728421, 500896405, 49743270, -272673043
    .word 128038757, -34405873, -65198500, -123821042
    .word 1024591465, -275322603, -521731296, -990840475
    .word -115627430, -55218953, 3270975, -103901464
    .word -925273571, -441872986, 26174989, -831440071
    .word 84830181, -3714045, 64429965, -29466296
    .word 678827891, -29720523, 515581327, -235795130
    .word -125102348, 101381222, -107520697, -127122908
    .word -1001093739, 811272596, -860401889, -1017262660
    .word 56611881, 90194758, 35953266, 122923463
    .word 453019472, 721756298, 287705148, 983657870
    .word 13038792, -126720973, -106855301, 36615689
    .word 104338993, -1014046296, -855077259, 293005987
    .word 102455935, 112254070, 108447077, -52514054
    .word 819872662, 898279276, 867814965, -420227849
    .word 91572514, 23351077, 14940772, 129863659
    .word 732781374, 186859938, 119559013, 1039194691
    .word 3203178, -126695624, -4110345, 89272719
    .word 25632464, -1013843449, -32891794, 714377959
    .word -2897242, -52540673, 88567973, 104617625
    .word -23184304, -420440860, 708738442, 837170933
    .word 54558996, -112033524, 118191583, 75168718
    .word 436591880, -896514424, 945792430, 601514953
    .word 89351768, -131637795, -50387921, -9237000
    .word 715010525, -1053391679, -403214113, -73916301
    .word -14357234, 118837839, 78057141, 107851539
    .word -114889427, 950963898, 624628685, 863049352
    .word -68608212, -121398556, -12510248, -93390523
    .word -549016486, -971455263, -100109480, -747329441
    .word -131785991, -62290651, 133021316, 95061270
    .word -1054577572, -498462113, 1064462887, 760699089
    .word -31019328, 24168129, 1127134, -58613595
    .word -248222800, 193398150, 9019549, -469037583
    .word -67715314, -8423626, -21823146, -9049831
    .word -541871339, -67407522, -174633132, -72418538
    .word 11998081, 112288626, 69616283, 9782850
    .word 96011018, 898555800, 557083269, 78284301
    .word 118776377, 23394541, -2174394, 124019127
    .word 950472067, 187207745, -17399931, 992425590
    .word 45944037, 13078882, 67711882, -8635912
    .word 367653274, 104659801, 541843876, -69106276
    .word -27775385, 44090447, -24455428, 94774644
    .word -222264126, 352820480, -195697173, 758405451
    .word 110998897, -12701183, -9064174, -101802903
    .word 888235134, -101637379, -72533314, -814646970
    .word -120883129, 98155920, -9037396, -106652847
    .word -967330714, 785463091, -72319031, -853457182
    .word -31572601, 45309000, 77982665, 21931353
    .word -252650200, 362571582, 624032713, 175499026
    .word 37047681, -55844744, 73276241, 40254569
    .word 296462873, -446880690, 586370977, 322125025
    .word -93613712, 37850921, 15515676, 42457037
    .word -749115444, 302890558, 124159509, 339749610
    .word -118469835, -108504535, -59549825, 2228013
    .word -948019058, -868274756, -476529481, 17829001
    .word -3959920, -64089019, 74995006, 11800415
    .word -31688063, -512853009, 600124875, 94429255
    .word 109901095, -78999693, -43207719, 109335470
    .word 879450305, -632171173, -345756716, 874924062
    .word 91002331, -58881325, -17940974, 4676506
    .word 728218657, -471180012, -143567223, 37422326
    .word 79433997, -61238812, 128310440, 6432640
    .word 635646559, -490045089, 1026765526, 51475258
    .word -92317976, 111110016, 1706650, 43660371
    .word -738746708, 889124330, 13656951, 349378926
    .word -16358368, -62734794, -56316816, 44719113
    .word -130902897, -502016233, -450658303, 357851189
    .word 18052165, 61125843, -83235587, -96148338
    .word 144456996, 489141089, -666067634, -769398023
    .word -15602674, -101133209, -71490907, -112999660
    .word -124855684, -809287947, -572084382, -904245635
    .word -88705684, -51620979, -115458597, -20789600
    .word -709840433, -413081287, -923922535, -166362492
    .word -97345680, -109163470, 104926771, 33977516
    .word -778979390, -873547684, 839644780, 271894805
    .word -4454410, 85760030, -117938043, 69125183
    .word -35645070, 686268727, -943763553, 553153390
    .word 70718485, 36747056, -52946853, 126097208
    .word 565903308, 294057212, -423691193, 1009054805
    .word -132621393, -38533733, -119531880, -116057994
    .word -1061262625, -308354555, -956517752, -928719029
    .word 42065154, -119808199, -106991417, -3426420
    .word 336613684, -958728911, -856166486, -27418891
    .word -77772484, 107711907, -85535426, 84510947
    .word -622350803, 861931989, -684471401, 676273317
    .word 41215514, -73563662, -83755100, -130308556
    .word 329814697, -588670977, -670224880, -1042754845
    .word 15736747, -14522553, 104393257, 119550011
    .word 125928563, -116212342, 835375496, 956662840
    .word 8927395, 5514939, -89666783, -113990360
    .word 71438781, 44131633, -717531337, -912173413
    .word 84140890, -104582995, 126072528, -117789955
    .word 673312048, -836893817, 1008857311, -942578523
    .word -128591575, -89484279, -118637514, -23675865
    .word -1029015224, -716070904, -949360858, -189458956
    .word -120641753, -89685649, -61353769, 31109583
    .word -965399175, -717682307, -490964998, 248945038
    .word -19970071, -41766829, 9128592, -60172528
    .word -159804459, -334226429, 73048799, -481512474
    .word 127801520, -103901716, 40346014, 114434451
    .word 1022693047, -831442087, 322856786, 915727117
    .word -62512826, -63413537, -123685208, -94555572
    .word -500240001, -507447669, -989753504, -756652394
    .word -59958505, 16348514, -31250587, 125251781
    .word -479799819, 130824043, -250073380, 1002289531
    .word -63535012, -19807406, 18080430, -72383578
    .word -508419736, -158502781, 144683178, -579227711
    .word -108267974, 50887561, 78231885, -72635696
    .word -866381748, 407212331, 626027021, -581245210
    .word -24438194, -115696919, -7523931, 88708047
    .word -195559263, -925829635, -60207984, 709859342
    .word 115610341, -30820531, 131504992, -84922566
    .word 925136821, -246631987, 1052328963, -679567174
    .word -61332419, 5596319, -130603967, -83552513
    .word -490794151, 44782852, -1045118783, -668603739
    .word -44117557, 45413527, -53438240, -30716900
    .word -353037419, 363408028, -427623369, -245802711
    .word 20110258, 7884398, 35093625, -27575147
    .word 160926263, 63092513, 280826130, -220661782
    .word -15523048, -100999639, 61022364, -60939659
    .word -124218501, -808219093, 488313029, -487651208
    .word 55542457, 80658485, -11646523, -48117730
    .word 444461729, 645445154, -93197781, -385047595
    .word -64102303, 112791601, -10257185, -62473241
    .word -512959311, 902580706, -82080024, -499923234
    .word -69568353, 33246464, 52396426, 5850404
    .word -556699724, 266044782, 419286567, 46816090
    .word -15798681, 3662024, 121093572, 40027731
    .word -126424171, 29304241, 969014720, 320309823
    .word 127973226, 131869663, 96474984, -26532641
    .word 1024067073, 1055247132, 772011909, -212319442
    .word 3941803, -107481599, 87829639, 68162264
    .word 31543087, -860089019, 702830147, 545447922
    .word -40316519, -71588458, 46095695, 40632883
    .word -322620761, -572865004, 368866871, 325152369
    .word -36322876, 106356238, 13762479, -10035745
    .word -290662840, 851083658, 110130080, -80308017
    .word -71540102, -110411678, 60803160, 42455876
    .word -572478050, -883536091, 486558916, 339740319
    .word 87893031, 110839893, -64832767, 121382487
    .word 703337423, 886962752, -518804628, 971326675
    .word -47713217, -95131050, -3118742, -57856176
    .word -381810602, -761257483, -24956790, -462976567
    .word 81297469, -89634595, 128576881, 23091688
    .word 650558431, -717273762, 1028897639, 184784256
    .word 105675518, 17867057, 31213836, 104495187
    .word 845636402, 142975725, 249779291, 836191160
    .word 73947968, 125462211, 25432642, 87614489
    .word 591746270, 1003973434, 203517033, 701108475
    .word -85833318, -60684445, -46180079, -40275618
    .word -686855192, -485608935, -369542128, -322293463
    .word 132484181, 25999334, 33639250, -129440108
    .word 1060164627, 208051814, 269187934, -1035805353
    .word 74767754, 102718147, -128902553, -11651548
    .word 598306360, 821970934, -1031503731, -93237992
    .word -90725421, -124207387, 54140459, 82173725
    .word -726002768, -993932084, 433242664, 657570405
    .word 3120515, -106574067, -9804433, -43571063
    .word 24970978, -852826769, -78457013, -348664266
    .word -106928693, -31317122, -62563710, 33746267
    .word -855664556, -250605806, -500647185, 270044305
    .word -104844251, -4127290, -18939675, 50944455
    .word -838984439, -33027391, -151559026, 407667608
    .word 71791944, -89706057, -19720655, -114747210
    .word 574493339, -717845616, -157808583, -918229876
    .word -86881995, -130437880, 33271262, 79383144
    .word -695246913, -1043789722, 266243221, 635239623
    .word -14216994, 32199403, -79351765, -110410017
    .word -113767199, 257665993, -634988522, -883522799
    .word 49099268, 12565316, -30593862, -96415331
    .word 392902056, 100550145, -244818136, -771534553
    .word 107770128, -96659660, 88798199, 3101961
    .word 862397885, -773489722, 710580756, 24822506
    .word -106774121, -92069947, -47423753, 37060544
    .word -854427640, -736761931, -379494254, 296565805
    .word -120032134, 125220708, -73005717, -116110211
    .word -960520883, 1002040879, -584206191, -929136880
    .word 21515166, -88070172, -133053517, -72441362
    .word 172168615, -704754940, -1064720566, -579690110
    .word -106938943, -34655648, -26280195, 10047463
    .word -855746579, -277321352, -210299320, 80401787
    .word -63209346, -45835487, -69669817, 107686686
    .word -505813692, -366784635, -557511659, 861730166
    .word -108437464, 53652220, 48497404, 24766883
    .word -867738040, 429335679, 388085822, 198189498
    .word 77823752, 133171710, -34330836, -92748623
    .word 622761060, 1065666370, -274722142, -742192831
    .word 50364603, -45078255, -93280233, -6114825
    .word 403027517, -360725115, -746446879, -48932039
    .word -5886820, -10977245, -49777014, 88788564
    .word -47107498, -87842086, -398325514, 710503655
    .word -80029179, 67174276, 53784705, 119979224
    .word -640409323, 537541846, 430395850, 960097487
    .word 114245673, -96997922, -102042788, -39677764
    .word 914216478, -776196562, -816566578, -317509317
    .word -51202908, 67603627, 3587154, -62205055
    .word -409735800, 540977598, 28705116, -497777157
    .word 115741430, 123093190, 103925025, -101769282
    .word 926185821, 985016059, 831628611, -814377929
    .word 88087271, 100451345, -72051662, -95652068
    .word 704891770, 803831536, -576571654, -765426772
    .word 73891695, 108632593, -100397153, 130443821
    .word 591295962, 869299501, -803397881, 1043837263
    .word 97880159, -10237343, 127965984, -129928066
    .word 783256397, -81921244, 1024009121, -1039710089
    .word 49585817, 118496918, -90683877, 26054997
    .word 396795518, 948235781, -725670325, 208497241
    .word 10491136, -87496880, -90226001, 82581591
    .word 83952146, -700167344, -722006310, 660834229
    .word -60829078, 104307638, -18397162, -21569049
    .word -486766317, 834690355, -147217730, -172599797
    .word -24607251, -64660161, 1169932, -98846789
    .word -196912091, -517423401, 9362027, -790991561
    .word -13220339, 125090456, 42778835, 70212844
    .word -105791768, 1000998577, 342324701, 561857069
    .word 2447120, -6646092, -42425033, -79968320
    .word 19582338, -53183343, -339493507, -639922318
    .word -25989275, -37564916, 130178454, -36541531
    .word -207971320, -300601890, 1041713743, -292412560
    .word -23951689, -74713728, -119108456, -43490370
    .word -191666154, -597874033, -953129429, -348018545
    .word 77331911, -18876470, -47462299, 96497132
    .word 618825251, -151053247, -379802707, 772189141
    .word -78271969, -81131138, 34112513, 8381989
    .word -626347781, -649227417, 272975078, 67074334
    .word 110438365, 128512987, -75956628, 87155725
    .word 883749646, 1028386347, -607819964, 697437354
    .word 65217762, -87842158, 37249050, 39807211
    .word 521885434, -702930327, 298074267, 318545178
    .word -5094073, 97762759, 6873301, 42967331
    .word -40763780, 782316939, 55001514, 343833083
    .word -102518035, -53058120, 33954732, -31055296
    .word -820369598, -424581573, 271712483, -248510623
    .word 33152129, -35484578, -29086636, 94308552
    .word 265289895, -283954613, -232757016, 754675691
    .word -60038597, -107558174, -97823660, 93355519
    .word -480440731, -860701788, -782804281, 747049332
    .word -118232583, -55021010, 93434602, 117451873
    .word -946120520, -440289007, 747682170, 939873124
    .word 94621079, -21397606, -32259645, 76903610
    .word 757176594, -171227877, -258148062, 615397902
    .word 71709821, 6319283, 86115466, 103975143
    .word 573836175, 50568153, 689112996, 832029665
    .word 39921512, 25195676, 129234257, 106591150
    .word 319459837, 201620784, 1034158092, 852963470
    .word -95516574, 91977262, -121617709, -74117488
    .word -764342522, 736020247, -973208968, -593102802
    .word -97077535, -85565983, -16761768, 67378662
    .word -776833641, -684715924, -134130984, 539177383
    .word -17736730, 102467220, -107729687, -99075374
    .word -141932822, 819962967, -862074269, -792820744
    .word -85182081, -81693074, 70532972, 16997644
    .word -681643865, -653724140, 564418796, 136018510
    .word -131681081, -31040505, -40800468, -110237100
    .word -1053738062, -248392262, -326493417, -882139083
    .word 124377663, -77145261, -111022075, 1760332
    .word 995294666, -617331641, -888420609, 14086525
    .word -15954168, -110216171, 74944832, -114071121
    .word -127668409, -881971605, 599723373, -912819678
    .word 86580908, -39039277, 108711136, 13976785
    .word 692837555, -312400018, 869928018, 111844999
    .word -101426887, 41040167, 32232612, 15096732
    .word -811638016, 328411536, 257931738, 120807036
    .word -38914197, -81233774, 45194511, -60779605
    .word -311399103, -650048731, 361655418, -486370424
    .word -100794772, 49020963, -73354560, -89378960
    .word -806579707, 392275444, -586997702, -715228121
    .word 118154191, -127586637, -24497606, 42459788
    .word 945493212, -1020973511, -196034690, 339771624
    .word -93480854, -74152706, 6704350, -31240738
    .word -748052288, -593384624, 53649535, -249994566
    .word -130273762, -43489691, -101468808, 12630483
    .word -1042476417, -348013111, -811973476, 101071624
    .word -92708973, -97618090, 14152688, -99233926
    .word -741875543, -781159269, 113252609, -794089508
    .word -131826797, -81981692, 86886525, -127443268
    .word -1054904110, -656033719, 695283163, -1019826244
    .word 119946956, -108252846, -106738508, -91161704
    .word 959839272, -866260690, -854142658, -729493991
    .word 83793240, -29050970, 43267870, -125462946
    .word 670530084, -232471609, 346238056, -1003979315
    .word 7514480, 42424814, -53686877, 45907923
    .word 60132356, 339491755, -429613011, 367364282
    .word 75644934, 76648021, 119109398, -53587547
    .word 605325727, 613352628, 953136967, -428818153
    .word 38942633, 5448093, 127054605, -94110444
    .word 311626654, 43596718, 1016716086, -753090392
    .word -41703712, 65332964, 36342034, 84736091
    .word -333721354, 522807303, 290816146, 678074964
    .word 97904165, -115649587, 73702648, -80749487
    .word 783448498, -925450875, 589783171, -646173370
    .word 4004551, 112604587, 65096108, -124256415
    .word 32045209, 901084183, 520911935, -994324416
    .word -64611714, 8034500, -124984174, 5212790
    .word -517035718, 64293659, -1000148087, 41713777
    .word 38917592, -119915146, 2489537, 91892284
    .word 311426271, -959584722, 19921768, 735340236
    .word -70826107, -88853504, -132098104, 113099766
    .word -566764520, -711023318, -1057075162, 905046703
    .word -68406070, 83264309, -97783709, -74224862
    .word -547398906, 666297474, -782484585, -593962030
    .word -16901395, 95564794, -82729730, 22257122
    .word -135248307, 764728388, -662019667, 178105894
    .word -66259732, -51729786, 121932161, -17607089
    .word -530223484, -413951982, 975725275, -140895410
    .word -81108363, -37097353, -85936499, 60153269
    .word -649045167, -296860358, -687680867, 481358359
    .word 79288277, 90019946, -110595814, 6500925
    .word 634480479, 720357417, -885009584, 52021688
    .word 101151488, 129978535, -121332539, -82365050
    .word 809434219, 1040113952, -970926981, -659101425
    .word 52881314, 10997558, 78377611, -124651778
    .word 423166737, 88004635, 627193149, -997488189
    .word -52110086, -130697885, 16889240, 126610826
    .word -416995218, -1045870333, 135151040, 1013164878
    .word 79164149, -110182679, 118091437, -31347133
    .word 633487182, -881703596, 944991042, -250845960
    .word 56559383, 113797219, 60382883, 115660350
    .word 452599372, 910627860, 483195776, 925537003
    .word 134127920, -61321520, -59164615, 103261755
    .word 1073318152, -490706935, -473446954, 826320993
    .word -13596686, 84580165, 49626684, -22507946
    .word -108803371, 676827214, 397122543, -180113037
    .word 27291323, -73277384, 107698412, -21895668
    .word 218390566, -586380124, 861824000, -175213467
    .word 12455547, 76647578, 37458503, -64078141
    .word 99671751, 613349083, 299750352, -512765961
    .word -88821917, -121936012, 42722607, -49139977
    .word -710770552, -975756092, 341874753, -393227818
    .word -31518455, 121208443, 56558877, 63545142
    .word -252216913, 969933941, 452595323, 508500798
    .word -68753565, 132493261, -69319226, 10588311
    .word -550179629, 1060237287, -554706161, 84729759
    .word 85498686, -33287327, 24205183, -105569641
    .word 684177400, -266371776, 193694663, -844789153
    .word -21264610, 19803958, -53958067, 108657418
    .word -170163616, 158475190, -431783127, 869498156
    .word 106725745, -82231600, 72819344, 94748876
    .word 854040526, -658033532, 582714797, 758199251
    .word 60782569, -130682744, -126072923, 114810777
    .word 486394142, -1045749172, -1008860472, 918738552
    .word 39983276, -34705989, 37572806, -49859808
    .word 319954085, -277724190, 300665027, -398988048
    .word -87359477, 34827026, -10108644, -46770419
    .word -699067818, 278692752, -80891369, -374266146
    .word 132164132, -46998758, -121124244, 92409798
    .word 1057603532, -376093360, -969260164, 739481486
    .word 41042448, -47827855, 95335255, 21577768
    .word 328429789, -382727958, 762891572, 172669568
    .word 82704136, 116376316, -110486882, 9716091
    .word 661814858, 931266304, -884137888, 77750082
    .word 67254375, -44085140, -55727567, -118100191
    .word 538182814, -352778012, -445943016, -945061093
    .word 103453081, 108318575, -108012266, -73957440
    .word 827852021, 866786667, -864335522, -591822067
    .word 57104936, -127765497, 128440015, 97955296
    .word 456964995, -1022404784, 1027802411, 783857658
    .word 9414919, 44162698, -115806614, -107028868
    .word 75340044, 353398647, -926707436, -856466176
    .word 60024471, -68077792, -83428289, 127443632
    .word 480327692, -544771960, -667609674, 1019829157
    .word 6086760, -56071493, -101151038, -62668291
    .word 48707458, -448695180, -809430618, -501484063
    .word 89254573, -10087333, -3878254, -116780293
    .word 714232751, -80720834, -31034556, -934499008
    .word 109249826, 40706267, 91882028, -51102843
    .word 874238722, 325739602, 735258166, -408935060
    .word -81763649, 102077672, 58878678, -21657761
    .word -654288895, 816845726, 471158830, -173309688
    .word 102375674, 51199168, 134000090, 2604742
    .word 819230397, 409705872, 1072295231, 20843661
    .word -46745556, -70717523, 41819985, 61794780
    .word -374067187, -565895610, 334651794, 494494055
    .word 68335740, -24736274, 118206318, -117363358
    .word 546836111, -197944558, 945910343, -939164810
    .word -29921580, 86745805, -83304427, 17122240
    .word -239438403, 694157093, -666618506, 137015552
    .word -120996355, -50969117, 3565822, 13798721
    .word -968236771, -407864958, 28534413, 110420095
    .word 49731594, 104958395, 72031999, 115277918
    .word 397962054, 839897842, 576414307, 922476706
    .word 111265682, 15747292, 113429154, 45317496
    .word 890370000, 126012946, 907682531, 362639569
    .word -88795541, 129139730, 59841603, -81309361
    .word -710559486, 1033401668, 478864346, -650653593
    .word -14239090, 63179485, -82841159, 45254560
    .word -113944015, 505574738, -662911344, 362135942
    .word -119749577, 32706276, 59388715, 114363800
    .word -958259806, 261722091, 475240247, 915161753
    .word 99798120, 75042986, 76766842, -9859632
    .word 798604300, 600508820, 614303457, -78898726
    .word -30296780, 69105251, -98039109, 46204656
    .word -242440827, 552993890, -784528346, 369738798
    .word -9520717, 59562139, -128942751, 113509302
    .word -76186661, 476628020, -1031825403, 908323891
    .word -93047759, 130675467, 55301810, 13114451
    .word -744586576, 1045690940, 442536025, 104944431
    .word -13202475, -29979493, 55622929, 49253157
    .word -105648817, -239901834, 445105682, 394133507
    .word -123038553, -72194341, 20811325, 114248694
    .word -984578843, -577713400, 166536340, 914240652
    .word -63859386, -84680942, 92151297, 46996647
    .word -511015441, -677633651, 737412910, 376076467
    .word -5739755, -47124129, 115603405, 81262643
    .word -45930655, -377096603, 925081318, 650279746
    .word -114706887, -129020480, -23108841, 13111047
    .word -917907203, -1032447406, -184921518, 104917192
    .word 61726105, -60926548, -44057879, 111710653
    .word 493944504, -487546291, -352559864, 893930746
    .word 45425172, -123665992, 6367628, 16024916
    .word 363501213, -989599734, 50955019, 128234548
    .word 49156688, 110322862, 69051764, 15386430
    .word 393361543, 882825368, 552565877, 123125257
    .word -11707508, 4522271, -85451304, 44344494
    .word -93685795, 36188107, -683798240, 354853414
    .word -11810390, -27919512, -23531488, 79070521
    .word -94509077, -223417459, -188303622, 632737952
    .word -51067937, -738122, 50214735, 47548096
    .word -408655735, -5906598, 401828244, 380489271
    .word 18276852, -57268676, 101706525, -103482009
    .word 146254986, -458275275, 813875735, -828083509
    .word -8574321, -92030433, 70949376, 21099043
    .word -68613413, -736445732, 567750943, 168838716
    .word -114945544, 115473913, 82981608, 40792703
    .word -919816984, 924045097, 664035244, 326431280
    .word -101377656, 51170753, -53764178, -71831367
    .word -811244060, 409478489, -430231589, -574808810
    .word 59617605, -106101895, 62626921, 125921579
    .word 477071870, -849048355, 501153012, 1007649387
    .word -107506771, -65718623, 104334551, 63884272
    .word -860290451, -525893423, 834905719, 511214583
    .word -133656860, -10625506, 24829882, 21048249
    .word -1069548636, -85027401, 198693628, 168432253
    .word -44046593, 7420825, -69145528, -27693055
    .word -352469551, 59382910, -553316195, -221605305
    .word -4418993, -42366272, 7691513, -92796018
    .word -35361656, -339023290, 61549009, -742572095
    .word -123584749, 114644903, 36554884, 81144440
    .word -988949611, 917411195, 292519414, 649333862
    .word -116765048, -11502479, -11544168, 123446068
    .word -934377015, -92045113, -92378716, 987839859
    .word -102886818, -44084341, 109792801, -85267876
    .word -823320673, -352771618, 878583715, -682330413
    .word -69717601, 64306927, 122491492, -54632318
    .word -557894036, 514596752, 980201153, -437178617
    .word -4177137, -103319949, 46351852, 96681453
    .word -33426277, -826786673, 370916690, 773664114
    .word -98985216, -38948355, 95911404, 131550195
    .word -792099282, -311672442, 767502030, 1052690686
    .word 4773525, -81967314, -131434510, 70074548
    .word 38198691, -655918663, -1051764952, 560750397
    .word -40838241, 121962983, 54114843, 125279080
    .word -326795684, 975971919, 433037680, 1002507983
    .word -73387536, -35210032, 41814363, 20895531
    .word -587261582, -281757642, 334606805, 167210173
    .word 40233435, 105587203, -58730486, -32601293
    .word 321955907, 844929688, -469972968, -260881996
    .word 128768982, 56437374, 110723285, -97413612
    .word 1030434870, 451623032, 886029632, -779522995
    .word 39566197, -110321296, 12860286, 121511616
    .word 316616536, -882812836, 102910553, 972359991
    .word -40463845, 83525195, 84770856, 133169958
    .word -323799693, 668385135, 678353161, 1065652350
    .word -104181819, -24435959, 86643018, -636829
    .word -833683527, -195541378, 693334571, -5096032
    .word 55918284, -128232309, 61449564, -8517750
    .word 447469171, -1026140306, 491731568, -68160721
    .word -30125496, 88084862, -27947177, -58222133
    .word -241070179, 704872492, -223638839, -465905027
    .word 30539245, 12455963, -19931840, 55790673
    .word 244381080, 99675080, -159498527, 446448003
    .word -108101327, -75371193, 52252226, 59093787
    .word -865048205, -603135198, 418132650, 472880175
    .word 43051117, -22198597, -30442630, -51361868
    .word 344503555, -177637565, -243607948, -411007829
    .word 17910850, 78658943, 108083163, 1201772
    .word 143326165, 629444424, 864902853, 9616817
    .word 122782605, 100468713, -1188293, 100649360
    .word 982530696, 803970518, -9508956, 805416091
    .word -40767221, -63211659, 71840162, -113539417
    .word -326227368, -505832201, 574879189, -908564877
    .word 23241553, -109184301, 127356181, 100425990
    .word 185983505, -873714378, 1019129356, 803628640
    .word -115853220, -88786660, 114464630, -12204215
    .word -927080387, -710488419, 915968615, -97660543
    .word 100164728, 33241670, -75791643, 86175112
    .word 801537970, 266006420, -606499722, 689590295
    .word -5677565, -27294646, 123529771, 2614490
    .word -45432998, -218417157, 988509667, 20921666
    .word 92106720, 126805089, 93748220, -71117396
    .word 737056196, 1014719409, 750191804, -569095473
    .word -90660274, -36113760, 87868812, -86522113
    .word -725481449, -288989452, 703143618, -692367066
    .word -51795436, -18374482, -53950911, 124566505
    .word -414477326, -147036240, -431725863, 996805817
    .word 55413909, 129439467, 64134454, 61566350
    .word 443433063, 1035800223, 513216589, 492666113
    .word -8344049, 119892911, -123737617, 113956413
    .word -66770731, 959406793, -990172891, 911901762
    .word -763517, -77103571, -58657836, -93021855
    .word -6109814, -616998029, -469391609, -744379287
    .word 26199714, 97791158, 124234445, -58711218
    .word 209655295, 782544193, 994148607, -469818782
    .word 34858459, 89061401, -61457564, -74502574
    .word 278944285, 712686951, -491795586, -596184337
    .word 20707438, -83047081, 50597816, -29537903
    .word 165705016, -664559172, 404893734, -236368144
    .word 19030134, 131226887, -82178728, -83452831
    .word 152282897, 1050103512, -657610440, -667806064
    .word -13732622, 90051749, -63780516, -46069591
    .word -109891158, 720611911, -510384307, -368657982
    .word -118367853, 65792672, 50462316, 97189705
    .word -947202978, 526485978, 403809436, 777731247
    .word -118147258, 111848160, -44958194, 81320166
    .word -945437733, 895031104, -359764363, 650740057
    .word -62852460, 123184585, -131993991, -77692871
    .word -502957820, 985747420, -1056242030, -621713724
    .word -25600503, -59042902, 40874795, -121475336
    .word -204860290, -472472983, 327088196, -972069671
    .word -2724105, -91264176, 9552730, -53850811
    .word -21798827, -730313992, 76442835, -430924843
    .word 91235102, -108451422, 105219556, -27301908
    .word 730081336, -867849735, 841987704, -218475269
    .word -35371105, -56990304, -51805745, -124134381
    .word -283046580, -456047688, -414559821, -993347875
    .word 49536793, 122909538, -118237642, 92327991
    .word 396403218, 983546439, -946161003, 738826850
    .word -35496218, 123843346, 45832557, -88725743
    .word -284047759, 991018956, 366761189, -710000949
    .word -21839365, 30013053, 69689259, -25686896
    .word -174762919, 240170388, 557667238, -205551624
    .word -117471452, -88606739, -117346700, -61521619
    .word -940029799, -709048655, -939031509, -492308167
    .word 127031480, 124351821, -7474453, -26378215
    .word 1016531035, 995087873, -59812052, -211083695
    .word -11587255, -54360239, -113414571, 65181389
    .word -92723507, -435001387, -907565835, 521594370
    .word -66429461, 92496251, 25791805, -9838560
    .word -531581689, 740173300, 206391126, -78730104
    .word -111264568, 119184292, -31165887, -15559128
    .word -890361086, 953736284, -249395594, -124507220
    .word -46488098, 35512973, 62025056, -111272956
    .word -372006957, 284181836, 496336769, -890428208
    .word -55462950, 69212590, 81349204, 71866863
    .word -443825499, 553852838, 650972424, 575092856
    .word -43806023, -125202567, 104823581, 5951216
    .word -350544463, -1001895711, 838819033, 47622808
    .word 120937137, 79148739, -19864602, 111293845
    .word 967762896, 633363868, -158960475, 890595366
    .word 78220446, 129995108, -94157614, 126412629
    .word 625935484, 1040246572, -753467855, 1011578867
    .word -120400051, -15483470, 2515118, 6594777
    .word -963465028, -123901790, 20126472, 52772710
    .word 10894134, -63048847, 44983799, -117462634
    .word 87177016, -504529347, 359969259, -939959236
    .word 51494956, 44781064, 125111089, -55618658
    .word 412072826, 358346934, 1001163686, -445071505
    .word 97587370, -15119703, -67390709, -6668963
    .word 780913441, -120990855, -539273786, -53366361
    .word 85834249, -105140611, -35361936, -22017815
    .word 686862642, -841355970, -282973208, -176190912
    .word 97187925, -29106585, 83819223, 28321381
    .word 777717003, -232916652, 670738005, 226633294
    .word 51072391, 72049297, -110052017, -28656506
    .word 408691377, 576552729, -880658013, -229315030
    .word 98081624, 63127054, 30142743, -83530627
    .word 784868560, 505155175, 241208193, -668428603
    .word 103003154, 30586919, -109808184, 30541095
    .word 824251616, 244762577, -878706813, 244395884
    .word 98549013, -79046484, -120807555, 128157039
    .word 788608699, -632545603, -966725956, 1025537981
    .word -31294313, 112569640, -126999482, -72490301
    .word -250423284, 900804530, -1016274980, -580081730
    .word 59013034, 59335787, -9228829, -249684
    .word 472233973, 474816707, -73850915, -1998021
    .word 45623489, -57450177, -111482327, -29031313
    .word 365088185, -459727682, -892103636, -232314310
    .word 47360182, -88498988, 132339706, 106260229
    .word 378985546, -708186411, 1059008509, 850315375
    .word 87560843, 30491758, -34062287, 58643356
    .word 700679189, 244001080, -272573159, 469275737
    .word 47906720, 128935595, 103171671, -72762509
    .word 383359051, 1031768140, 825600123, -582259992
    .word -89763268, -71720307, -87759105, 27219937
    .word -718303429, -573920086, -702265720, 217819321
    .word -39511673, -20884556, -86195465, 33312559
    .word -316180224, -167122349, -689753164, 266573688
    .word -89637153, -49092534, 680513, 92529351
    .word -717294232, -392848170, 5445600, 740438173
    .word -37947940, -42273747, 53184040, -127448057
    .word -303666923, -338282887, 425589210, -1019864566
    .word -27021900, 25622486, 5372370, -125015397
    .word -216234590, 205036202, 42990768, -1000397940
    .word 132121302, 23926114, 116999937, 107572240
    .word 1057260797, 191461498, 936256643, 860814347
    .word -37971359, 111358055, -102791588, -95125756
    .word -303854327, 891109187, -822558623, -761215119
    .word 4562919, -32601470, -103612677, -76634100
    .word 36513381, -260883413, -829129140, -613241229
    .word 86118053, -43767695, -33392177, -53716275
    .word 689133698, -350237754, -267210807, -429848260
    .word 98673938, 119218495, -4816081, 99562505
    .word 789608373, 954009983, -38539233, 796718862
    .word -103195544, 55576850, -61038907, -25955374
    .word -825791159, 444736949, -488445410, -207700038
    .word 61329363, -101194243, -45353394, 131509884
    .word 490769696, -809776353, -362926831, 1052368110
    .word 46887234, -114953446, -40384669, 84640171
    .word 375200923, -919880217, -323166111, 677307394
    .word 74587161, -66661807, 74507942, -28963532
    .word 596861219, -533440968, 596227292, -231771913
    .word 109271051, 94531085, 40215833, 133132676
    .word 874408568, 756456444, 321815052, 1065354012
    .word -69650186, 95490022, 34250919, -88559034
    .word -557354568, 764130048, 274082630, -708666911
    .word -95419867, -69885688, 68134589, -123648148
    .word -763568654, -559239102, 545226461, -989456943
    .word 4219974, -96921038, 95735474, -124795530
    .word 33769067, -775581321, 766094203, -998638521
    .word -116883510, -116833102, 122438592, 83372551
    .word -935324971, -934921596, 979777836, 667163647
    .word -7876743, -31917217, 95266637, 34173941
    .word -63031256, -255407885, 762342477, 273466637
    .word 19284931, -100313399, -119366109, -41569321
    .word 154321833, -802727665, -955191220, -332645931
    .word 32078064, -3157768, 83869013, -133927284
    .word 256695014, -25269084, 671136435, -1071712623
    .word 75049144, 129908902, -25037710, 11966145
    .word 600558098, 1039556735, -200356709, 95755460
    .word 112210043, -52398188, 101312205, -68687113
    .word 897926964, -419300667, 810720308, -549647867
    .word 109104362, 132531537, -32526841, -83152634
    .word 873074690, 1060543579, -260286217, -665403828
    .word -57851291, -52684402, 52795642, 111680447
    .word -462937476, -421591008, 422481172, 893689032
    .word 68568869, -56784741, -91211077, 48945923
    .word 548701655, -454402732, -729889083, 391674959
    .word 118310052, 52728509, -21089750, -120523644
    .word 946740443, 421943961, -168764352, -964454044
    .word -38966950, 59623995, -4134539, 88883151
    .word -311821243, 477123004, -33085399, 711260559
.Lwntt_bottom1:
    .word 101426887, 811638016
    .word -101426887, -811638016
.Lwntt_constants2:
    .word 268271617, 268271617, 268271617, 268271617
    .word 805470209, 805470209, 805470209, 805470209
    .word -38024203, -38024203, -38024203, -38024203
    .word -304379401, -304379401, -304379401, -304379401
    .word 8, 8, 8, 8
    .word 2147483648, 2147483648, 2147483648, 2147483648
    .word 2621424, 2621424, 2621424, 2621424
    .word 20984200, 20984200, 20984200, 20984200
    .word -89665936, -89665936, -89665936, -89665936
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
.Lwntt_f2_pair2048:
    .word 1, -37701153, -132302883, 10430886
    .word 8, -301793423, -1059069465, 83498051
    .word -12582931, -132040465, -130045342, -35004467
    .word -100724925, -1056968839, -1040998107, -280206760
    .word 1, -132302883, -16639045, -73504928
    .word 8, -1059069465, -133193654, -588398552
    .word -16639045, 123608254, -73504928, -49296018
    .word -133193654, 989469953, -588398552, -394608993
    .word -67729266, -69577446, -7980933, -118523664
    .word -542165037, -556959507, -63886457, -948768391
    .word -99861677, -106818942, -98069413, -6380775
    .word -799381317, -855073428, -785034448, -51077375
    .word -99861677, 98337877, -106818942, 70746629
    .word -799381317, 787183472, -855073428, 566318683
    .word -6741907, -32010517, 116370751, 121797544
    .word -53968195, -256240532, 931534568, 974975426
    .word -49928339, -99697577, -56227049, -96836087
    .word -399670650, -798067715, -450091104, -775161814
    .word -98069413, 56046126, -6380775, -71961346
    .word -785034448, 448642836, -51077375, -576042354
    .word 44223797, 110617401, -14527469, 71291025
    .word 354006443, 885479659, -116290730, 570676511
    .word 131649596, 20600406, 47646620, 99131864
    .word 1053839977, 164903897, 381405750, 793539247
    .word -49928339, -21525418, -99697577, -49109786
    .word -399670650, -172308512, -798067715, -393118227
    .word -66627799, -77058616, 20917042, -110355161
    .word -533347920, -616845418, 167438532, -883380457
    .word -117892436, -93597124, -75494166, 122900818
    .word -943715483, -749234286, -604322175, 983807008
    .word -56227049, -62048848, -96836087, -114705461
    .word -450091104, -496693940, -775161814, -918204112
    .word -121933950, 120626048, -103506110, 91748321
    .word -976067341, 965597734, -828554586, 734434829
    .word 98216542, -64234229, -57618341, -41429631
    .word 786212199, -514187665, -461228238, -331639463
    .word 131649596, -86176128, 20600406, -118487119
    .word 1053839977, -689830060, 164903897, -948475852
    .word 16401425, 30261125, -61417991, 23634161
    .word 131291534, 242236849, -491644002, 189188759
    .word -60800045, 88857280, 2605472, 133014119
    .word -486697415, 711292376, 20856506, 1064762828
    .word 47646620, 18483439, 99131864, -48617859
    .word 381405750, 147957818, 793539247, -389180407
    .word 82643231, 94605505, -12357717, 105437460
    .word 661549623, 757306260, -98922113, 844014823
    .word 127452960, 51536029, -88018073, 65988537
    .word 1020246385, 412540025, -704574620, 528230700
    .word -117892436, 76724662, -93597124, -74888889
    .word -943715483, 614172155, -749234286, -599477001
    .word 68691269, -107994932, 72607977, -37685563
    .word 549865761, -864487094, 581218561, -301668627
    .word 69885033, 129776307, -104286389, 113251246
    .word 559421706, 1038844513, -834800631, 906563287
    .word -75494166, 113276578, 122900818, 51749874
    .word -604322175, 906766067, 983807008, 414251830
    .word -110165306, -119323588, 28273793, -128721274
    .word -881860690, -955171691, 226328483, -1030399094
    .word 31070849, 108816479, -70590718, -126206409
    .word 248718597, 871063484, -565070634, -1010267887
    .word 98216542, 63238846, -64234229, -24133217
    .word 786212199, 506219738, -514187665, -193183645
    .word -15849979, 65224286, -26599592, 34986898
    .word -126877271, 522112959, -212926695, 280066122
    .word 48352741, 89902633, -73248749, 115966046
    .word 387058168, 719660307, -586347868, 928294951
    .word -57618341, -20859863, -41429631, -101556941
    .word -461228238, -166980820, -331639463, -812951711
    .word 76663950, -74632432, -22740790, 33842739
    .word 613686162, -597424093, -182037426, 270907260
    .word -113005484, 4320939, -89535838, -41650489
    .word -904595990, 34588623, -716724155, -333407406
    .word -60800045, -9294063, 88857280, 56744002
    .word -486697415, -74397913, 711292376, 454229254
    .word -7933004, -19473689, -15410185, 119902106
    .word -63502791, -155884656, -123356771, 959802661
    .word -55190071, -97823393, -34637442, -31175436
    .word -441790214, -783065086, -277268766, -249555804
    .word 2605472, -36314964, 133014119, 125248007
    .word 20856506, -290697138, 1064762828, 1002595988
    .word -73171330, 31413682, -30595871, 69901598
    .word -585728138, 251462936, -244916452, 559554307
    .word -128925401, 20410654, -73617224, 102538231
    .word -1032033107, 163384954, -589297468, 820806826
    .word 127452960, -85269676, 51536029, -65625874
    .word 1020246385, -682574016, 412540025, -525327625
    .word -50925505, 43358685, -96160089, 53155462
    .word -407652850, 347081320, -769750528, 425503401
    .word -120434027, 30213419, 38637400, 61171572
    .word -964060628, 241854968, 309287973, 489671446
    .word -88018073, 21444456, 65988537, 5999656
    .word -704574620, 171660421, 528230700, 48026561
    .word 39022822, -79283128, -116455545, -14818234
    .word 312373232, -634652383, -932213334, -118618270
    .word -115044796, -74206656, 47396574, -8635873
    .word -920920450, -594015804, 379404161, -69129177
    .word 69885033, -67650436, 129776307, -116865331
    .word 559421706, -541534012, 1038844513, -935493625
    .word 132229216, -95643636, 65275396, 62495489
    .word 1058479769, -765616380, 522522088, 500269250
    .word 52517198, -37122723, 20097467, 113340396
    .word 420394171, -297163157, 160877927, 907276923
    .word -104286389, -82723744, 113251246, 121552094
    .word -834800631, -662194121, 906563287, 973010627
    .word 89014870, -124727186, -75196492, 66812417
    .word 712553866, -998426876, -601939328, 534825766
    .word 58964421, 11725122, 35866541, 67170803
    .word 472003454, 93858262, 287107563, 537694605
    .word 31070849, 110555135, 108816479, -42210933
    .word 248718597, 884981226, 871063484, -337893697
    .word 72697127, 79613880, -82271734, -35261210
    .word 581932197, 637300015, -658575832, -282261958
    .word -22737910, -94539904, 84759658, -101058157
    .word -182014372, -756781132, 678491380, -808959002
    .word -70590718, -95267500, -126206409, 33705667
    .word -565070634, -762605455, -1010267887, 269810014
    .word -68817564, 22182934, 90607280, -117422337
    .word -550876738, 177571853, 725300926, -939952394
    .word -45052207, 18066234, -46056828, -95139222
    .word -360637770, 144618139, -368679647, -761578604
    .word 48352741, 108267304, 89902633, 21790612
    .word 387058168, 866667401, 719660307, 174431360
    .word -101493997, 8549505, 5573299, -78372752
    .word -812447852, 68437811, 44613622, -627364927
    .word -116485153, 53837646, -100840673, -64705627
    .word -932450343, 430964206, -807218068, -517961152
    .word -73248749, 21784829, 115966046, 18705534
    .word -586347868, 174385068, 928294951, 149735663
    .word 61088290, -12890986, -118196214, 73979349
    .word 489004783, -103190870, -946147191, 592196238
    .word 7845167, 113839050, 53197579, -10049732
    .word 62799666, 911268591, 425840543, -80446957
    .word -113005484, -67207734, 4320939, 69549562
    .word -904595990, -537990233, 34588623, 556736299
    .word 35837229, 75763807, -5218053, 86781222
    .word 286872924, 606480620, -41769918, 694673769
    .word -76012895, -48236032, -117615011, -103090310
    .word -608474541, -386123926, -941494727, -825226155
    .word -89535838, -19163748, -41650489, -114756113
    .word -716724155, -153403614, -333407406, -918609575
    .word -16850576, -92426679, -7446495, 29007341
    .word -134886936, -739865007, -59608342, 232200451
    .word -12839572, -119598178, 114090790, 46681709
    .word -102779307, -957369753, 913283741, 373681748
    .word -55190071, -105539072, -97823393, 41271224
    .word -441790214, -844828215, -783065086, 330371433
    .word 118622795, -54359709, -22272260, -11022603
    .word 949561923, -435143261, -178286897, -88234678
    .word 69789806, 96466577, -30118176, 23999138
    .word 558659425, 772203929, -241092558, 192110358
    .word -34637442, 116595769, -31175436, -116292990
    .word -277268766, 933335811, -249555804, -930912100
    .word 35205494, 59497002, 66025985, 86742383
    .word 281815958, 476266704, 528530467, 694362867
    .word -133292888, 101304524, -17858354, 128913628
    .word -1066994342, 810931142, -142954084, 1031938866
    .word -128925401, -100468427, 20410654, 19758015
    .word -1032033107, -804238281, 163384954, 158160653
    .word 31745205, -55305860, -42486179, 6550743
    .word 254116740, -442717091, -340097009, 52437949
    .word -3577397, 126813599, 95014288, -42539963
    .word -28636654, 1015128373, 760578521, -340527544
    .word -73617224, 44993393, 102538231, 25443443
    .word -589297468, 360166971, 820806826, 203671855
    .word 18231904, 125262386, -68759687, 113883431
    .word 145944309, 1002711091, -550413440, 911623856
    .word -108149749, -108477719, -56360257, -130004621
    .word -865726386, -868351749, -451157419, -1040672140
    .word -120434027, -9358, 30213419, 16866659
    .word -964060628, -74910, 241854968, 135015679
    .word 73411920, -20171565, -24396432, 84255724
    .word 587654033, -161471074, -195290651, 674457446
    .word 125456302, 87572164, -94484126, 110192120
    .word 1004263366, 701005169, -756334635, 882075333
    .word 38637400, 110645250, 61171572, 10690236
    .word 309287973, 885702587, 489671446, 85574118
    .word 12157829, -115359743, 10525209, 106061488
    .word 97322032, -923441565, 84253096, 849010095
    .word 26084653, -7803580, 57030299, 119609866
    .word 208804667, -62466766, 456521029, 957463314
    .word -115044796, 115531355, -74206656, 31614294
    .word -920920450, 924815299, -594015804, 253068812
    .word 109583034, 46935711, -104978103, -82994455
    .word 877199669, 375715005, -840337722, -664361131
    .word 115684711, -26917344, 78600981, -29941786
    .word 926042896, -215470264, 629191874, -239680577
    .word 47396574, -23634903, -8635873, -113278141
    .word 379404161, -189194699, -69129177, -906778578
    .word 104683881, 96812705, 102531445, -65654917
    .word 837982509, 774974644, 820752505, -525560110
    .word 66429598, 65321159, -133967403, 95307836
    .word 531761343, 522888416, -1072393757, 762928340
    .word 52517198, -99760452, -37122723, -78758360
    .word 420394171, -798571022, -297163157, -630451675
    .word 50099529, 39705134, 422032, 96601374
    .word 401041007, 317835062, 3378318, 773282964
    .word 124482626, -45200690, 21344664, 55940954
    .word 996469201, -361826360, 170861597, 447800946
    .word 20097467, 92083605, 113340396, -29420080
    .word 160877927, 737118739, 907276923, -235504380
    .word 126142805, 98716999, 68407152, -118631607
    .word 1009758744, 790218300, 547591437, -949632462
    .word 42890591, 4357631, 96262358, 24710663
    .word 343334281, 34882338, 770569179, 197806034
    .word 58964421, -73654104, 11725122, 108693275
    .word 472003454, -589592689, 93858262, 870077250
    .word -111613518, -33170226, 111219802, 111756164
    .word -893453461, -265523870, 890301810, 894595326
    .word 104829071, 99540726, 13067064, -66878411
    .word 839144738, 796812141, 104600355, -535354040
    .word 35866541, -9642506, 67170803, 7268274
    .word 287107563, -77187159, 537694605, 58181703
    .word -112666230, 51716113, -21979690, 18448759
    .word -901880301, 413981577, -175944908, 147680208
    .word -51200060, 76668559, -25343096, 28391053
    .word -409850631, 613723057, -202868588, 227267136
    .word -22737910, 104526984, -94539904, -24943113
    .word -182014372, 836726566, -756781132, -199666770
    .word 19256646, -34100970, 37392417, 66557095
    .word 154147251, -272974369, 299322027, 532781942
    .word 27428934, 18454149, -80682354, -15175377
    .word 219565483, 147723355, -645853027, -121477159
    .word 84759658, 115237867, -101058157, -25432765
    .word 678491380, 922465961, -808959002, -203586379
    .word -115677801, -40890583, 83666550, -70340532
    .word -925987583, -327324446, 669741175, -563067923
    .word 4725806, 96355757, -73308017, 132142397
    .word 37829537, 771316828, -586822302, 1057784793
    .word -45052207, -11840194, 18066234, -92778715
    .word -360637770, -94779400, 144618139, -742683015
    .word 34121762, -30100719, -50939713, -37078640
    .word 273140807, -240952817, -407766583, -296810278
    .word -116550516, 31605180, -96077656, -38485616
    .word -932973566, 252995855, -769090661, -308072960
    .word -46056828, -33515092, -95139222, 46000333
    .word -368679647, -268284483, -761578604, 368227411
    .word -116018744, -62940242, 99279605, 68920539
    .word -928716792, -503829447, 794721897, 551701042
    .word -50074309, 83240954, 82222900, -105817842
    .word -400839123, 666334328, 658184922, -847059737
    .word -116485153, -37278547, 53837646, 115586460
    .word -932450343, -298410510, 430964206, 925256408
    .word 128428115, -74186477, 78353719, -121618716
    .word 1028052390, -593854274, 627212570, -973543928
    .word 134059974, -101359128, -1892507, 61804390
    .word 1073134777, -811368241, -15149302, 494737082
    .word -100840673, 30710171, -64705627, 34177278
    .word -807218068, 245831411, -517961152, 273585206
    .word -132005654, 108139556, 56456076, 70345479
    .word -1056690181, 865644792, 451924439, 563107523
    .word 55003972, 99581784, -115002134, 55020478
    .word 440300512, 797140805, -920578945, 440432641
    .word 7845167, 30809502, 113839050, 78207984
    .word 62799666, 246626544, 911268591, 626045978
    .word -92951838, 110483998, -123889326, 83109444
    .word -744068845, 884411783, -991719902, 665281605
    .word 39157366, -48943096, -93069016, -16868348
    .word 313450242, -391783892, -745006841, -135029199
    .word 53197579, 79262944, -10049732, 40533088
    .word 425840543, 634490812, -80446957, 324462739
    .word -53235478, -57897539, -107780798, 71681856
    .word -426143920, -463463186, -862772976, 573805069
    .word -121332824, -75863016, 92804983, -108088934
    .word -971255396, -607274777, 742893287, -865239569
    .word -76012895, 62063432, -48236032, 18929253
    .word -608474541, 496810683, -386123926, 151526508
    .word -27392217, -132305724, 79031376, 7316141
    .word -219271568, -1059092207, 632637137, 58564873
    .word -105970300, -39342608, -122246870, -97836424
    .word -848280146, -314933083, -978572229, -783169398
    .word -117615011, -60114384, -103090310, -132272918
    .word -941494727, -481208777, -825226155, -1058829598
    .word -661002, -17782675, -52798979, 12320745
    .word -5291246, -142348282, -422649795, 98626156
    .word 90820089, 28753423, -15881323, -67690426
    .word 727004438, 230167866, -127128176, -541854127
    .word -12839572, 45427886, -119598178, 54447650
    .word -102779307, 363645038, -957369753, 435847218
    .word 110540941, 37106246, -36408631, -40654018
    .word 884867605, 297031260, -291446932, -325430770
    .word 90866982, -924354, 131515345, 87727703
    .word 727379811, -7399348, 1052765313, 702250241
    .word 114090790, 103217990, 46681709, 107917388
    .word 913283741, 826248219, 373681748, 863866363
    .word 314270, -125388505, 54335186, 103655097
    .word 2515695, -1003720659, 434946957, 829747210
    .word -41677844, 106061064, 74590150, -3101417
    .word -333626380, 849006701, 597085630, -24826489
    .word 69789806, 89267601, 96466577, -9048702
    .word 558659425, 714576948, 772203929, -72433826
    .word -2313586, 99299746, -61325924, -110238344
    .word -18519992, 794883123, -490907016, -882445351
    .word -124877012, -111219355, -6966731, 95931851
    .word -999626216, -890298232, -55767886, 767923508
    .word -30118176, 27811707, 23999138, -51567703
    .word -241092558, 222629537, 192110358, -412793572
    .word -42387662, 22598007, -88380662, -3706279
    .word -339308392, 180894465, -707477103, -29668340
    .word 121449429, 125798003, 119958553, 75851027
    .word 972188805, 1006998643, 960254513, 607178806
    .word -133292888, -21394942, 101304524, 73667005
    .word -1066994342, -171264067, 810931142, 589695960
    .word 110295535, -25267732, 44177825, 5105680
    .word 882903158, -202265308, 353638442, 40870385
    .word 64659600, -483609, 84290247, -15238510
    .word 517592712, -3871235, 674733798, -121982532
    .word -17858354, 64112113, 128913628, -33383439
    .word -142954084, 513210141, 1031938866, -267230616
    .word -40490817, -56020588, 21168874, -66320210
    .word -324124365, -448438407, 169454418, -530885705
    .word 45842950, 17531570, -49119459, 48125321
    .word 366967578, 140338215, -393195658, 385237697
    .word -3577397, 45821693, 126813599, 88554490
    .word -28636654, 366797418, 1015128373, 708868576
    .word 40179326, 35835536, 55170990, -23237329
    .word 321630915, 286859372, 441637472, -186012164
    .word -128193376, 7207366, 65693302, -104159279
    .word -1026173331, 57694141, 525867378, -833783130
    .word 95014288, 65068900, -42539963, 128482409
    .word 760578521, 520869111, -340527544, 1028487007
    .word 133217946, -15467176, -109339441, -41633679
    .word 1066394440, -123812977, -875249735, -333272844
    .word -31623622, 95489327, -6976342, 51475784
    .word -253143482, 764381154, -55844821, 412057771
    .word -108149749, 66440909, -108477719, 6491172
    .word -865726386, 531851887, -868351749, 51961090
    .word 54692928, -94948371, 56288687, 7126688
    .word 437810641, -760050863, 450584509, 57048323
    .word -118844425, -45778167, 14690574, 37224330
    .word -951336046, -366448997, 117596367, 297976509
    .word -56360257, -11530264, -130004621, 54808311
    .word -451157419, -92298446, -1040672140, 438734269
    .word 132347299, 6590780, -126713515, -130458237
    .word 1059425010, 52758441, -1014327212, -1044303284
    .word -96674195, -109055377, 7633563, -88041887
    .word -773865887, -872975835, 61105800, -704765248
    .word 125456302, 12561649, 87572164, 21109316
    .word 1004263366, 100554565, 701005169, 168977663
    .word 121987043, 54863777, -97713098, 2664589
    .word 976492344, 439178268, -782182187, 21329731
    .word -123297366, 74924354, 103830774, 42076601
    .word -986981330, 599760895, 831153485, 336818384
    .word -94484126, 61350516, 110192120, 48059902
    .word -756334635, 491103872, 882075333, 384714025
    .word -14782829, -25798174, 11488186, -39222383
    .word -118334857, -206511436, 91961617, -313970695
    .word -120207977, -116625571, -49414510, -56932316
    .word -962251124, -933574373, -395557508, -455736686
    .word 26084653, 15201947, -7803580, -129329565
    .word 208804667, 121689849, -62466766, -1035268394
    .word 81578196, 124359619, -63746509, -25573580
    .word 653024140, 995484544, -510283522, -204713586
    .word -131918181, 95657180, 81658719, 113659986
    .word -1055989969, 765724798, 653668717, 909835204
    .word 57030299, -84156591, 119609866, 64742817
    .word 456521029, -673663897, 957463314, 518258854
    .word 15778675, 96186886, -20042781, 118311699
    .word 126306491, 769965034, -160440172, 947071635
    .word -61586562, 19325746, 68341243, -61536839
    .word -492993393, 154700389, 547063843, -492595367
    .word 115684711, 17663460, -26917344, -17302181
    .word 926042896, 141393980, -215470264, -138501982
    .word 56710356, 107394134, -4454427, 74698799
    .word 453959921, 859677774, -35657179, 597955353
    .word 79666411, 74773536, -14561775, 96859993
    .word 637720519, 598553614, -116565345, 775353179
    .word 78600981, -13692669, -29941786, 106547850
    .word 629191874, -109608251, -239680577, 852903368
    .word 79691398, -49254390, 133772306, -58050254
    .word 637920537, -394275765, 1070832028, -464685652
    .word -42006164, 53197835, -77364038, -43262543
    .word -336254544, 425842592, -619290286, -346311715
    .word 66429598, 45664451, 65321159, -600323
    .word 531761343, 365538714, 522888416, -4805517
    .word 46627160, 97896463, 16714039, 98966844
    .word 373245089, 783650003, 133793973, 792218281
    .word -86484410, 71870909, -85034528, 98922698
    .word -692297822, 575318416, -680691683, 791864897
    .word -133967403, -31297811, 95307836, -23975843
    .word -1072393757, -250535402, 762928340, -191923884
    .word -91419646, 23125530, 2611614, -78391219
    .word -731803823, 185117226, 20905672, -627512753
    .word 124824741, -58797995, 9905612, -105939037
    .word 999207792, -470671233, 79293292, -848029889
    .word 124482626, 41969499, -45200690, -55371234
    .word 996469201, 335961045, -361826360, -443240403
    .word 123434626, 74833356, -126346970, -92049718
    .word 988080081, 599032466, -1011393062, -736847477
    .word -12582931, -130045342, -67729266, -7980933
    .word -100724925, -1040998107, -542165037, -63886457
    .word 21344664, 98291905, 55940954, 44783281
    .word 170861597, 786815471, 447800946, 358485049
    .word 85399664, 36887163, 98749872, 133275123
    .word 683614555, 295277526, 790481445, 1066852135
    .word -6741907, 116370751, 44223797, -14527469
    .word -53968195, 931534568, 354006443, -116290730
    .word 42890591, -124428818, 4357631, -52699062
    .word 343334281, -996038474, 34882338, -421849971
    .word -91849662, -68224566, -2669448, -24829155
    .word -735246052, -546129857, -21368626, -198754549
    .word -66627799, 20917042, -121933950, -103506110
    .word -533347920, 167438532, -976067341, -828554586
    .word 96262358, -112692095, 24710663, -80657347
    .word 770569179, -902087347, 197806034, -645652849
    .word 106712339, 8172353, -129686296, -33933919
    .word 854220083, 65418752, -1038123985, -271637145
    .word 16401425, -61417991, 82643231, -12357717
    .word 131291534, -491644002, 661549623, -98922113
    .word 104829071, 80481903, 99540726, 1405458
    .word 839144738, 644248440, 796812141, 11250531
    .word -33436694, 26543990, -49893030, -47773141
    .word -267656916, 212481608, -399388006, -382418536
    .word 68691269, 72607977, -110165306, 28273793
    .word 549865761, 581218561, -881860690, 226328483
    .word 13067064, -112530672, -66878411, 26217897
    .word 104600355, -900795174, -535354040, 209871270
    .word 99745014, -81886153, -49425724, -89145335
    .word 798447443, -655489300, -395647274, -713598223
    .word -15849979, -26599592, 76663950, -22740790
    .word -126877271, -212926695, 613686162, -182037426
    .word -51200060, 91350272, 76668559, 761207
    .word -409850631, 731248492, 613723057, 6093375
    .word 45555636, 106717690, 9558634, -113615966
    .word 364667662, 854262918, 76515773, -909482829
    .word -7933004, -15410185, -73171330, -30595871
    .word -63502791, -123356771, -585728138, -244916452
    .word -25343096, 89176870, 28391053, -117945511
    .word -202868588, 713850657, 227267136, -944140342
    .word -18759269, -2789645, -103496378, -88572236
    .word -150165805, -22330790, -828476683, -709010631
    .word -50925505, -96160089, 39022822, -116455545
    .word -407652850, -769750528, 312373232, -932213334
    .word 27428934, -127656874, 18454149, -108343955
    .word 219565483, -1021878693, 147723355, -867280983
    .word -119765948, -131299166, 43452737, 49231461
    .word -958712732, -1051034825, 347834196, 394092221
    .word 132229216, 65275396, 89014870, -75196492
    .word 1058479769, 522522088, 712553866, -601939328
    .word -80682354, -77171613, -15175377, 14386248
    .word -645853027, -617749946, -121477159, 115160272
    .word -55185143, 15409525, 81870110, -63473032
    .word -441750766, 123351487, 655360878, -508094370
    .word 72697127, -82271734, -68817564, 90607280
    .word 581932197, -658575832, -550876738, 725300926
    .word 4725806, -32969640, 96355757, -29436400
    .word 37829537, -263918202, 771316828, -235635019
    .word 59263600, 13229274, -96777670, 7015308
    .word 474398348, 105898827, -774694193, 56156739
    .word -101493997, 5573299, 61088290, -118196214
    .word -812447852, 44613622, 489004783, -946147191
    .word -73308017, 59422840, 132142397, -101240346
    .word -586822302, 475673046, 1057784793, -810417405
    .word 31147538, 10049127, -34422968, -93956373
    .word 249332484, 80442114, -275551927, -752110033
    .word 35837229, -5218053, -16850576, -7446495
    .word 286872924, -41769918, -134886936, -59608342
    .word -116550516, -119888770, 31605180, -236361
    .word -932973566, -959695908, 252995855, -1892043
    .word 65769346, -79463189, 45858220, 55008029
    .word 526476102, -636093750, 367089812, 440332988
    .word 118622795, -22272260, 35205494, 66025985
    .word 949561923, -178286897, 281815958, 528530467
    .word -96077656, -107578459, -38485616, -40589975
    .word -769090661, -861153275, -308072960, -324918113
    .word 106055787, -109980547, -74115310, -15160215
    .word 848964460, -880381715, -593284590, -121355789
    .word 31745205, -42486179, 18231904, -68759687
    .word 254116740, -340097009, 145944309, -550413440
    .word -50074309, -108173146, 83240954, 64158886
    .word -400839123, -865913677, 666334328, 513584553
    .word 76320289, -104705931, 108141479, -9524553
    .word 610935195, -838159017, 865660186, -76242959
    .word 73411920, -24396432, 12157829, 10525209
    .word 587654033, -195290651, 97322032, 84253096
    .word 82222900, -14740659, -105817842, 43730825
    .word 658184922, -117997291, -847059737, 350060259
    .word -26605614, 113542282, 37922886, -113869546
    .word -212974901, 908892997, 303568370, -911512708
    .word 109583034, -104978103, 104683881, 102531445
    .word 877199669, -840337722, 837982509, 820752505
    .word 134059974, -56670999, -101359128, 111974166
    .word 1073134777, -453644873, -811368241, 896340407
    .word 112275059, 118674326, -9424638, 132738305
    .word 898749022, 949974423, -75443151, 1062554968
    .word 50099529, 422032, 126142805, 68407152
    .word 401041007, 3378318, 1009758744, 547591437
    .word -1892507, -91568366, 61804390, -26105874
    .word -15149302, -732994309, 494737082, -208974539
    .word -113356605, 4665531, -124840172, 10541640
    .word -907406674, 37347043, -999331316, 84384624
    .word -111613518, 111219802, -112666230, -21979690
    .word -893453461, 890301810, -901880301, -175944908
    .word 55003972, -123459799, 99581784, -5304326
    .word 440300512, -988281588, 797140805, -42460524
    .word 77580198, 45825012, 11260314, -132348775
    .word 621020623, 366823986, 90137527, -1059436825
    .word 19256646, 37392417, -115677801, 83666550
    .word 154147251, 299322027, -925987583, 669741175
    .word -115002134, -2714016, 55020478, -28539777
    .word -920578945, -21725388, 440432641, -228457655
    .word 108086329, 104031647, 25952670, 24526230
    .word 865218716, 832761450, 207748159, 196329669
    .word 34121762, -50939713, -116018744, 99279605
    .word 273140807, -407766583, -928716792, 794721897
    .word 39157366, -63478124, -48943096, 69479223
    .word 313450242, -508135131, -391783892, 556173243
    .word -75947121, -59018059, 56649772, 129500348
    .word -607948028, -472432820, 453474953, 1036635492
    .word 128428115, 78353719, -132005654, 56456076
    .word 1028052390, 627212570, -1056690181, 451924439
    .word -93069016, -40798524, -16868348, 58236788
    .word -745006841, -326587524, -135029199, 466178835
    .word 14036519, -90440590, -25143008, 70473829
    .word 112360731, -723966591, -201266907, 564134951
    .word -92951838, -123889326, -53235478, -107780798
    .word -744068845, -991719902, -426143920, -862772976
    .word -121332824, 26988696, -75863016, 56021816
    .word -971255396, 216041428, -607274777, 448448237
    .word 47488058, 92263814, 4959944, -96244986
    .word 380136479, 738561291, 39703785, -770430118
    .word -27392217, 79031376, -661002, -52798979
    .word -219271568, 632637137, -5291246, -422649795
    .word 92804983, -97291829, -108088934, -79939904
    .word 742893287, -778809977, -865239569, -639909800
    .word 19279276, -107451300, -65604153, 38484315
    .word 154328402, -860135382, -525153750, 308062545
    .word 110540941, -36408631, 314270, 54335186
    .word 884867605, -291446932, 2515695, 434946957
    .word -105970300, -101550943, -39342608, -14543211
    .word -848280146, -812903698, -314933083, -116416743
    .word -3915883, -54253022, -48828690, 102427231
    .word -31346196, -434289244, -390868085, 819918283
    .word -2313586, -61325924, -42387662, -88380662
    .word -18519992, -490907016, -339308392, -707477103
    .word -122246870, 52793616, -97836424, 119665240
    .word -978572229, 422606865, -783169398, 957906576
    .word 84472860, 42992776, 31943614, -85874626
    .word 676195595, 344152261, 255704981, -687416571
    .word 110295535, 44177825, -40490817, 21168874
    .word 882903158, 353638442, -324124365, 169454418
    .word 90820089, -62841495, 28753423, 115609221
    .word 727004438, -503038989, 230167866, 925438607
    .word -15747493, -127314038, 32471301, -7624251
    .word -126056883, -1019134330, 259929055, -61031258
    .word 40179326, 55170990, 133217946, -109339441
    .word 321630915, 441637472, 1066394440, -875249735
    .word -15881323, 33691033, -67690426, 112397237
    .word -127128176, 269692870, -541854127, 899727042
    .word -58104268, -13139345, 86485179, -26766665
    .word -465118028, -105178956, 692303978, -214264096
    .word 54692928, 56288687, 132347299, -126713515
    .word 437810641, 450584509, 1059425010, -1014327212
    .word 90866982, -73053094, -924354, -76282989
    .word 727379811, -584781672, -7399348, -610636613
    .word 130426524, 76352694, -101625078, 81929141
    .word 1044049425, 611194593, -813497140, 655833415
    .word 121987043, -97713098, -14782829, 11488186
    .word 976492344, -782182187, -118334857, 91961617
    .word 131515345, 118988953, 87727703, -97522765
    .word 1052765313, 952492976, 702250241, -780658593
    .word -18901143, 11091331, 75499725, 94418389
    .word -151301491, 88784838, 604366674, 755808418
    .word 81578196, -63746509, 15778675, -20042781
    .word 653024140, -510283522, 126306491, -160440172
    .word -41677844, -35811546, 106061064, -1425114
    .word -333626380, -286667335, 849006701, -11407875
    .word 6146399, -13123872, -40959832, 31434003
    .word 49201222, -105055096, -327878776, 251625603
    .word 56710356, -4454427, 79691398, 133772306
    .word 453959921, -35657179, 637920537, 1070832028
    .word 74590150, 32943722, -3101417, 7749500
    .word 597085630, 263710731, -24826489, 62033862
    .word 28012168, -107109888, -19468529, -56437340
    .word 224234205, -857402418, -155843351, -451774460
    .word 46627160, 16714039, -91419646, 2611614
    .word 373245089, 133793973, -731803823, 20905672
    .word -124877012, 78856951, -111219355, -63059684
    .word -999626216, 631240885, -890298232, -504785567
    .word -79980526, 95877030, 20858922, 106361160
    .word -640234974, 767484673, 166973288, 851408936
    .word 123434626, -126346970, 85399664, 98749872
    .word 988080081, -1011393062, 683614555, 790481445
    .word -6966731, 50272440, 95931851, -29512323
    .word -55767886, 402425139, 767923508, -236242774
    .word 120539556, -96885469, 106881622, 25657484
    .word 964905376, -775557112, 855575174, 205385228
    .word -91849662, -2669448, 106712339, -129686296
    .word -735246052, -21368626, 854220083, -1038123985
    .word 121449429, -2946482, 125798003, -106071264
    .word 972188805, -23586252, 1006998643, -849088351
    .word -102683940, -26042275, 111087071, -115248511
    .word -821973210, -208465436, 889239313, -922551165
    .word -33436694, -49893030, 99745014, -49425724
    .word -267656916, -399388006, 798447443, -395647274
    .word 119958553, 8582940, 75851027, -94573144
    .word 960254513, 68705454, 607178806, -757047214
    .word 57791657, 99601784, 83151061, 58567954
    .word 462615612, 797300903, 665614745, 468829781
    .word 45555636, 9558634, -18759269, -103496378
    .word 364667662, 76515773, -150165805, -828476683
    .word 64659600, 55973097, -483609, 72995006
    .word 517592712, 448058247, -3871235, 584316684
    .word -100312042, -69074442, 13589568, 69058526
    .word -802986437, -552933017, 108782939, 552805612
    .word -119765948, 43452737, -55185143, 81870110
    .word -958712732, 347834196, -441750766, 655360878
    .word 84290247, 109138494, -15238510, 95492573
    .word 674733798, 873641177, -121982532, 764407138
    .word -85645649, -294531, 127794996, 43248772
    .word -685583636, -2357687, 1022984344, 346201479
    .word 59263600, -96777670, 31147538, -34422968
    .word 474398348, -774694193, 249332484, -275551927
    .word 45842950, 40724257, 17531570, -36269269
    .word 366967578, 325993025, 140338215, -290331355
    .word 27273418, -71336461, -126330655, -39543132
    .word 218320596, -571040221, -1011262462, -316538254
    .word 65769346, 45858220, 106055787, -74115310
    .word 526476102, 367089812, 848964460, -593284590
    .word -49119459, 45898417, 48125321, -124668373
    .word -393195658, 367411585, 385237697, -997956084
    .word 77293901, 132587075, 123607101, -64077473
    .word 618728848, 1061344389, 989460723, -512932851
    .word 76320289, 108141479, -26605614, 37922886
    .word 610935195, 865660186, -212974901, 303568370
    .word -128193376, -112665994, 7207366, -125952506
    .word -1026173331, -901878412, 57694141, -1008235422
    .word 117649625, -54450470, -32399662, 93364440
    .word 941771808, -435869792, -259355593, 747371677
    .word 112275059, -9424638, -113356605, -124840172
    .word 898749022, -75443151, -907406674, -999331316
    .word 65693302, 116516281, -104159279, 127884514
    .word 525867378, 932699519, -833783130, 1023700926
    .word 48097641, -133343463, 108036014, 88941035
    .word 385016122, -1067399189, 864815951, 711962825
    .word 77580198, 11260314, 108086329, 25952670
    .word 621020623, 90137527, 865218716, 207748159
    .word -31623622, -75131277, 95489327, 91928236
    .word -253143482, -601417290, 764381154, 735875028
    .word -46393423, -66220008, 110157014, -67421158
    .word -371374051, -530083599, 881794313, -539698668
    .word -75947121, 56649772, 14036519, -25143008
    .word -607948028, 453474953, 112360731, -201266907
    .word -6976342, -38900644, 51475784, 52827089
    .word -55844821, -311395211, 412057771, 422874813
    .word 64590130, 19275236, 95199981, 40982103
    .word 517036612, 154296062, 762064973, 328057053
    .word 47488058, 4959944, 19279276, -65604153
    .word 380136479, 39703785, 154328402, -525153750
    .word -118844425, -95155600, -45778167, -89717888
    .word -951336046, -761709708, -366448997, -718181444
    .word 16348744, -118349950, 90151672, -65599589
    .word 130869828, -947377830, 721653836, -525117216
    .word -3915883, -48828690, 84472860, 31943614
    .word -31346196, -390868085, 676195595, 255704981
    .word 14690574, 4153784, 37224330, 28124632
    .word 117596367, 33250566, 297976509, 225134466
    .word -67471480, 45135972, 68234473, -68562459
    .word -540101490, 361308300, 546209162, -548834652
    .word -15747493, 32471301, -58104268, 86485179
    .word -126056883, 259929055, -465118028, 692303978
    .word -96674195, 86063047, -109055377, 89262786
    .word -773865887, 688924860, -872975835, 714538405
    .word 75287936, -52497282, -132418330, 56727069
    .word 602671327, -420234745, -1059993605, 454093707
    .word 130426524, -101625078, -18901143, 75499725
    .word 1044049425, -813497140, -151301491, 604366674
    .word 7633563, -115757432, -88041887, -68400101
    .word 61105800, -926625020, -704765248, -547534995
    .word -90219239, -87870692, 29545467, -79272475
    .word -722194702, -703394852, 236508088, -634567107
    .word 6146399, -40959832, 28012168, -19468529
    .word 49201222, -327878776, 224234205, -155843351
    .word -123297366, 24397794, 74924354, 69842149
    .word -986981330, 195301554, 599760895, 559078424
    .word 124043812, 61644885, -80263281, -23851184
    .word 992956545, 493460262, -642498396, -190926003
    .word -79980526, 20858922, 120539556, 106881622
    .word -640234974, 166973288, 964905376, 855575174
    .word 103830774, 130182946, 42076601, 110289788
    .word 831153485, 1042099611, 336818384, 882857154
    .word -81362595, 99347528, -53910415, 14060755
    .word -651298278, 795265613, -431546714, 112554738
    .word -102683940, 111087071, 57791657, 83151061
    .word -821973210, 889239313, 462615612, 665614745
    .word -120207977, 107083848, -116625571, 79405146
    .word -962251124, 857193970, -933574373, 635629123
    .word -82457196, 132822605, -106707906, -4166211
    .word -660060434, 1063229780, -854184598, -33350043
    .word -100312042, 13589568, -85645649, 127794996
    .word -802986437, 108782939, -685583636, 1022984344
    .word -49414510, -73806685, -56932316, 112248282
    .word -395557508, -590814082, -455736686, 898534675
    .word 72760719, 131333433, 47244884, 118204078
    .word 582441244, 1051309128, 378189899, 946210141
    .word 27273418, -126330655, 77293901, 123607101
    .word 218320596, -1011262462, 618728848, 989460723
    .word -131918181, -130100649, 95657180, 99467140
    .word -1055989969, -1041440833, 765724798, 796223093
    .word -115709756, -108378415, 129880512, 72317269
    .word -926243379, -867556831, 1039678662, 578891477
    .word 117649625, -32399662, 48097641, 108036014
    .word 941771808, -259355593, 385016122, 864815951
    .word 81658719, 76034572, 113659986, -57773029
    .word 653668717, 608648063, 909835204, -462466497
    .word 20459843, 99431419, 81027692, -73758474
    .word 163778706, 795937151, 648617418, -590428159
    .word -46393423, 110157014, 64590130, 95199981
    .word -371374051, 881794313, 517036612, 762064973
    .word -61586562, -9910206, 19325746, 1899417
    .word -492993393, -79330067, 154700389, 15204616
    .word -127014424, 83921761, 10516507, 85307303
    .word -1016735955, 671784110, 84183437, 682875215
    .word 16348744, 90151672, -67471480, 68234473
    .word 130869828, 721653836, -540101490, 546209162
    .word 68341243, -5055184, -61536839, 57718771
    .word 547063843, -40466170, -492595367, 462032168
    .word -12509264, -46827715, 89589924, 47163407
    .word -100135229, -374850509, 717157107, 377537685
    .word 75287936, -132418330, -90219239, 29545467
    .word 602671327, -1059993605, -722194702, 236508088
    .word 79666411, 87808334, 74773536, 65412988
    .word 637720519, 702895683, 598553614, 523623496
    .word -83239208, 104445758, -101194381, -15402341
    .word -666320351, 836076361, -810049460, -123293980
    .word 124043812, -80263281, -81362595, -53910415
    .word 992956545, -642498396, -651298278, -431546714
    .word -14561775, 109580286, 96859993, -44696654
    .word -116565345, 877177671, 775353179, -357791609
    .word 27379908, 85900591, 28440281, 101012628
    .word 219173036, 687624418, 227661201, 808594548
    .word -82457196, -106707906, 72760719, 47244884
    .word -660060434, -854184598, 582441244, 378189899
    .word -42006164, -45666966, 53197835, 85545988
    .word -336254544, -365558846, 425842592, 684785862
    .word 119422136, -107875804, -55206410, -58032837
    .word 955960556, -863533488, -441921006, -464546231
    .word -115709756, 129880512, 20459843, 81027692
    .word -926243379, 1039678662, 163778706, 648617418
    .word -77364038, 28123734, -43262543, 49725650
    .word -619290286, 225127278, -346311715, 398048148
    .word -133707842, -36498335, 71570792, 30066439
    .word -1070316001, -292165002, 572916014, 240678410
    .word -127014424, 10516507, -12509264, 89589924
    .word -1016735955, 84183437, -100135229, 717157107
    .word -86484410, 7914644, 71870909, -103149870
    .word -692297822, 63355821, 575318416, -825702926
    .word -86186153, -20049122, -116959492, 103945100
    .word -689910309, -160490931, -936247373, 832068651
    .word -83239208, -101194381, 27379908, 28440281
    .word -666320351, -810049460, 219173036, 227661201
    .word -85034528, 4665767, 98922698, -93431176
    .word -680691683, 37348932, 791864897, -747905891
    .word -40036210, 72984437, -103846558, -81630500
    .word -320485288, 584232081, -831279834, -653442827
    .word 119422136, -55206410, -133707842, 71570792
    .word 955960556, -441921006, -1070316001, 572916014
    .word 124824741, -125186970, -58797995, -41856678
    .word 999207792, -1002107394, -470671233, -335057926
    .word 361943, -32621574, 112981214, -294543
    .word 2897312, -261131973, 904401712, -2357783
    .word -86186153, -116959492, -40036210, -103846558
    .word -689910309, -936247373, -320485288, -831279834
    .word 9905612, -123693446, -105939037, 32787916
    .word 79293292, -990151905, -848029889, 262463522
    .word 43665598, 21253666, -97897214, 128332079
    .word 349538124, 170133168, -783656015, 1027283632
    .word 361943, 112981214, 43665598, -97897214
    .word 2897312, 904401712, 349538124, -783656015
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
.Lwntt_i2_pair2048:
    .word -38024203, 55516239, -87201500, -49066984
    .word -304379401, 444401151, -698038046, -392775602
    .word 67721699, -19407280, 39761541, -4439113
    .word 542104464, -155353059, 318286594, -35534592
    .word 1, 97897214, -43665598, -112981214
    .word 8, 783656015, -349538124, -904401712
    .word -107984860, 40642287, -40287224, 1468697
    .word -864406469, 325336865, -322494626, 11756752
    .word -80469147, -115421861, 53141996, 86130628
    .word -644146329, -923938812, 425395607, 689465838
    .word -361943, 103846558, 40036210, 116959492
    .word -2897312, 831279834, 320485288, 936247373
    .word -8117288, 98292540, 85046067, -129655488
    .word -64977963, 786820554, 680784051, -1037877370
    .word 46200899, -94874488, 19459802, 27162346
    .word 369832919, -759459438, 155773492, 217431477
    .word 86186153, -71570792, 133707842, 55206410
    .word 689910309, -572916014, 1070316001, 441921006
    .word -127697750, -53708680, 43245814, 129746623
    .word -1022205901, -429931848, 346177801, 1038606895
    .word 68101399, 73621832, -103334179, 125363281
    .word 545143919, 589334355, -827178298, 1003518743
    .word -119422136, -28440281, -27379908, 101194381
    .word -955960556, -227661201, -219173036, 810049460
    .word -115178800, 7140001, -75021984, -52853775
    .word -921993137, 57154892, -600542412, -423088431
    .word 82715704, 121562567, 132189049, 128949921
    .word 662129761, 973094462, 1058158237, 1032229387
    .word 83239208, -89589924, 12509264, -10516507
    .word 666320351, -717157107, 100135229, -84183437
    .word 131193405, -17145814, 56108880, 64587361
    .word 1050188220, -137250282, 449145175, 517014447
    .word -28488297, -23566200, -4734258, 26197929
    .word -228045563, -188644739, -37897194, 209711429
    .word 127014424, -81027692, -20459843, -129880512
    .word 1016735955, -648617418, -163778706, -1039678662
    .word 92484685, -12895382, 33697023, -126851828
    .word 740329338, -103226060, 269740820, -1015434392
    .word -62410523, -28826745, 571658, 33311072
    .word -499589107, -230754801, 4576057, 266651326
    .word 115709756, -47244884, -72760719, 106707906
    .word 926243379, -378189899, -582441244, 854184598
    .word 78166319, -119959459, -54946940, -22768660
    .word 625712454, -960261766, -439843978, -182260522
    .word 120081676, -74935915, 80725515, -96713182
    .word 961240099, -599853439, 646198526, -774177974
    .word 82457196, 53910415, 81362595, 80263281
    .word 660060434, 431546714, 651298278, 642498396
    .word -56788546, 3654660, 30927982, 53561956
    .word -454585823, 29255136, 247574963, 428757339
    .word 45231555, 18837171, -70194787, -46321682
    .word 362073431, 150789402, -561901251, -370799773
    .word -124043812, -29545467, 90219239, 132418330
    .word -992956545, -236508088, 722194702, 1059993605
    .word -95540614, 66615472, -119478641, -78696243
    .word -764791701, 533249244, -956412873, -629954435
    .word -37386298, 1132528, -36724941, 42103232
    .word -299273045, 9065757, -293978957, 337031562
    .word -75287936, -68234473, 67471480, -90151672
    .word -602671327, -546209162, 540101490, -721653836
    .word 50225189, 68739047, 3173533, 5090380
    .word 402046900, 550248219, 25403769, 40747910
    .word 30716060, -127308815, 116574773, -94427906
    .word 245878551, -1019092521, 933167741, -755884601
    .word -16348744, -95199981, -64590130, -110157014
    .word -130869828, -762064973, -517036612, -881794313
    .word 45021702, -92204221, -122086086, 83616791
    .word 360393581, -738084256, -977285172, 669342860
    .word 88495534, 8448872, 13241247, -69167708
    .word 708396640, 67632255, 105994670, -553679601
    .word 46393423, -108036014, -48097641, 32399662
    .word 371374051, -864815951, -385016122, 259355593
    .word -34271073, -107127741, 101009375, 62057216
    .word -274336024, -857545329, 808568508, 496760925
    .word -18824483, -66779992, 68586204, -16152825
    .word -150687836, -534566207, 549024728, -129301519
    .word -117649625, -123607101, -77293901, 126330655
    .word -941771808, -989460723, -618728848, 1011262462
    .word 64672828, -48521780, 113102560, 13743708
    .word 517698600, -388411306, 905373072, 110016813
    .word -49350847, 18083887, 95774784, -71290179
    .word -395047893, 144759450, 766666205, -570669739
    .word -27273418, -127794996, 85645649, -13589568
    .word -218320596, -1022984344, 685583636, -108782939
    .word 100219610, 34340902, -116794099, -133797363
    .word 802246529, 274894998, -934923420, -1071032606
    .word 95593520, 82767607, -50626894, -41410306
    .word 765215207, 662545239, -405262503, -331484769
    .word 100312042, -83151061, -57791657, -111087071
    .word 802986437, -665614745, -462615612, -889239313
    .word -105715086, -14516748, -40749582, 121689387
    .word -846237187, -116204909, -326195749, 974109642
    .word 132812627, -45400875, -27383040, 80591503
    .word 1063149907, -363428818, -219198107, 645125775
    .word 102683940, -106881622, -120539556, -20858922
    .word 821973210, -855575174, -964905376, -166973288
    .word 23847191, 111466258, -93474418, -31986446
    .word 190894040, 892274662, -748252038, -256047846
    .word 121578364, -69324862, 25367474, 103414385
    .word 973220915, -554937601, 203063732, 827820338
    .word 79980526, 19468529, -28012168, 40959832
    .word 640234974, 155843351, -224234205, 327878776
    .word 59454239, -132569198, -11001600, -55991498
    .word 475924391, -1061201286, -88066551, -448205545
    .word -82690499, 87544024, 73028272, -89182302
    .word -661927998, 700779912, 584582975, -713894140
    .word -6146399, -75499725, 18901143, 101625078
    .word -49201222, -604366674, 151301491, 813497140
    .word 47153245, 131846485, -127160547, 8592943
    .word 377456340, 1055416051, -1017905653, 68785527
    .word -112736359, -64082761, 16449843, -51931364
    .word -902441675, -512975181, 131679114, -415704636
    .word -130426524, -86485179, 58104268, -32471301
    .word -1044049425, -692303978, 465118028, -259929055
    .word 93859661, -31641672, -3502331, -43730800
    .word 751335864, -253287970, -28035760, -350060058
    .word 60872186, -117723145, -74244337, -67567888
    .word 487274895, -942360328, -594317436, -540873225
    .word 15747493, -31943614, -84472860, 48828690
    .word 126056883, -255704981, -676195595, 390868085
    .word 116775271, 47726456, -77021316, -82712368
    .word 934772704, 382044828, -616546836, -662103057
    .word 23039837, 79302037, 114742749, 11106764
    .word 184431263, 634803747, 918502598, 88908377
    .word 3915883, 65604153, -19279276, -4959944
    .word 31346196, 525153750, -154328402, -39703785
    .word -75877379, -33641034, 60798808, 31541400
    .word -607389751, -269292634, 486687513, 252485304
    .word 81471961, 23885859, -13264865, 83480664
    .word 652173741, 191203573, -106183729, 668253179
    .word -47488058, 25143008, -14036519, -56649772
    .word -380136479, 201266907, -112360731, -453474953
    .word -66924820, 21026239, -118903567, -71944857
    .word -535725539, 168312641, -951809471, -575910362
    .word 115491154, 99668173, -10588388, 34698293
    .word 924493495, 797832339, -84758836, 277755872
    .word 75947121, -25952670, -108086329, -11260314
    .word 607948028, -207748159, -865218716, -90137527
    .word 52483490, 92888283, 81235332, 109721235
    .word 420124342, 743560094, 650279553, 878305952
    .word -58111200, 1665405, -132096754, -78019059
    .word -465173518, 13331377, -1057419426, -624533655
    .word -77580198, 124840172, 113356605, 9424638
    .word -621020623, 999331316, 907406674, 75443151
    .word -78988521, 29208679, -87320076, -115398571
    .word -632294087, 233812139, -698987233, -923752378
    .word 63793867, 18526234, 132869039, 63214939
    .word 510662618, 148300387, 1063601479, 506028365
    .word -112275059, -37922886, 26605614, -108141479
    .word -898749022, -303568370, 212974901, -865660186
    .word 13107083, 71771805, 9453124, -48951861
    .word 104920702, 574525100, 75671178, -391854055
    .word -89254434, 24641484, 127851282, -86405400
    .word -714471548, 197252264, 1023434907, -691665356
    .word -76320289, 74115310, -106055787, -45858220
    .word -610935195, 593284590, -848964460, -367089812
    .word -95695770, -97292178, 79340515, -39610511
    .word -766033707, -778812771, 635111759, -317077616
    .word 126199992, 8354253, -111976123, -123267398
    .word 1010216519, 66874841, -896356073, -986741440
    .word -65769346, 34422968, -31147538, 96777670
    .word -526476102, 275551927, -249332484, 774694193
    .word 98332759, -25199771, 44143286, 52752775
    .word 787142503, -201721288, 353361962, 422279938
    .word 17757739, -122736247, 99470255, 65940425
    .word 142148672, -982489636, 796248028, 527845569
    .word -59263600, -81870110, 55185143, -43452737
    .word -474398348, -655360878, 441750766, -347834196
    .word 133881857, 85519583, 122949503, 43698776
    .word 1071708971, 684574493, 984196726, 349803710
    .word 63164049, -73998372, 107620331, 55754278
    .word 505620997, -592348515, 861488456, 446306626
    .word 119765948, 103496378, 18759269, -9558634
    .word 958712732, 828476683, 150165805, -76515773
    .word -63178198, -85991330, 99328971, -70116701
    .word -505734258, -688350773, 795117066, -561276182
    .word -37926791, -108154343, 25039169, 109160630
    .word -303599629, -865763161, 200435687, 873818373
    .word -45555636, 49425724, -99745014, 49893030
    .word -364667662, 395647274, -798447443, 399388006
    .word 32938942, -35260309, -84407986, 23641701
    .word 263672468, -282254746, -675676286, 189249116
    .word 53541916, 27601984, 76782033, 56931820
    .word 428596921, 220950729, 614631403, 455732715
    .word 33436694, 129686296, -106712339, 2669448
    .word 267656916, 1038123985, -854220083, 21368626
    .word -29571132, -108235299, -78084866, 22413460
    .word -236713534, -866411204, -625060432, 179417187
    .word -122126977, 49559043, -179873, 44761202
    .word -977612500, 396714478, -1439863, 358308309
    .word 91849662, -98749872, -85399664, 126346970
    .word 735246052, -790481445, -683614555, 1011393062
    .word -28824826, 4656463, 107932838, 111582406
    .word -230739439, 37274454, 863990038, 893204413
    .word 15094441, 90122168, 73978145, -130824490
    .word 120829276, 721417660, 592186600, -1047235098
    .word -123434626, -2611614, 91419646, -16714039
    .word -988080081, -20905672, 731803823, -133793973
    .word 99797644, 109410298, 124075305, -129526317
    .word 798868740, 875816937, 993208643, -1036843371
    .word -109896779, -103573078, -86229692, -80784856
    .word -879711162, -829090658, -690258834, -646673544
    .word -46627160, -133772306, -79691398, 4454427
    .word -373245089, -1070832028, -637920537, 35657179
    .word 129083405, -91889615, -90588311, -56736827
    .word 1033297911, -735565871, -725149081, -454171819
    .word 24221342, 58058606, 50085418, -5102898
    .word 193889076, 464752509, 400928050, -40848116
    .word -56710356, 20042781, -15778675, 63746509
    .word -453959921, 160440172, -126306491, 510283522
    .word 104937056, 86711207, -55975049, -126131670
    .word 840009146, 694113307, -448073873, -1009669610
    .word 5500624, 79625825, 50033010, 53055144
    .word 44031867, 637395633, 400508530, 424700367
    .word -81578196, -11488186, 14782829, 97713098
    .word -653024140, -91961617, 118334857, 782182187
    .word 8602720, 97475987, -83709850, 109908362
    .word 68863791, 780284141, -670087787, 879803882
    .word 102984437, 77999769, 119799984, -91872231
    .word 824378654, 624379241, 958985187, -735426714
    .word -121987043, 126713515, -132347299, -56288687
    .word -976492344, 1014327212, -1059425010, -450584509
    .word 126131818, 45534395, -95355633, -110844931
    .word 1009670794, 364497630, -763310949, -887301010
    .word -68682675, -126706899, 41223921, -55639932
    .word -549796967, -1014274252, 329992778, -445391300
    .word -54692928, 109339441, -133217946, -55170990
    .word -437810641, 875249735, -1066394440, -441637472
    .word -133898058, -82539454, -133913813, 94459479
    .word -1071838658, -660718900, -1071964775, 756137339
    .word -32800260, 93223828, -24153202, -24293934
    .word -262562334, 746246094, -193343623, -194470166
    .word -40179326, -21168874, 40490817, -44177825
    .word -321630915, -169454418, 324124365, -353638442
    .word 57277367, -125282324, -107923748, 63081817
    .word 458498780, -1002870692, -863917274, 504962739
    .word 92319837, -89509776, 21155803, -129837080
    .word 739009749, -716515532, 169349786, -1039330993
    .word -110295535, 88380662, 42387662, 61325924
    .word -882903158, 707477103, 339308392, 490907016
    .word -71075973, 118601619, -2367965, 124206017
    .word -568955044, 949392412, -18955289, 994254977
    .word 638079, -117621246, -84791693, -119436647
    .word 5107750, -941544638, -678747816, -956076715
    .word 2313586, -54335186, -314270, 36408631
    .word 18519992, -434946957, -2515695, 291446932
    .word 83702828, -86411127, 19785845, 38689205
    .word 670031576, -691711200, 158383429, 309702666
    .word 52492144, -116700620, 81958802, -53446684
    .word 420193616, -934175132, 656070847, -427834600
    .word -110540941, 52798979, 661002, -79031376
    .word -884867605, 422649795, 5291246, -632637137
    .word 80726558, -79534696, -59460320, 117807744
    .word 646206875, -636666156, -475973069, 943037533
    .word 33634740, -104532369, 23297933, -30038259
    .word 269242251, -836769673, 186497292, -240452832
    .word 27392217, 107780798, 53235478, 123889326
    .word 219271568, 862772976, 426143920, 991719902
    .word -7238611, -7384950, -105552637, -45061149
    .word -57944254, -59115681, -844936801, -360709350
    .word 100111765, -125320373, -12350894, 123388376
    .word 801383243, -1003175270, -98867496, 987709855
    .word 92951838, -56456076, 132005654, -78353719
    .word 744068845, -451924439, 1056690181, -627212570
    .word 122311744, -127659474, -39057214, -60937378
    .word 979091538, -1021899506, -312648536, -487796750
    .word 39008023, -123455777, 57973342, -106244922
    .word 312254768, -988249392, 464069980, -850478464
    .word -128428115, -99279605, 116018744, 50939713
    .word -1028052390, -794721897, 928716792, 407766583
    .word 23969551, -127433938, 13659955, -5503008
    .word 191873518, -1020094116, 109346379, -44050950
    .word -110066056, 3305613, 109672971, -114620961
    .word -881066205, 26461054, 877919604, -917527699
    .word -34121762, -83666550, 115677801, -37392417
    .word -273140807, -669741175, 925987583, -299322027
    .word 34407131, -40684396, -87651013, -93586201
    .word 275425153, -325673942, -701636346, -749146848
    .word -82209213, 97223957, 87471766, 15679432
    .word -658075359, 778266669, 700201494, 125512062
    .word -19256646, 21979690, 112666230, -111219802
    .word -154147251, 175944908, 901880301, -890301810
    .word 24624570, -117289276, 120808745, 126739936
    .word 197116870, -938887256, 967060203, 1014538710
    .word 108197159, 47925761, -17790014, -73180508
    .word 866105898, 383640242, -142407030, -585801607
    .word 111613518, -68407152, -126142805, -422032
    .word 893453461, -547591437, -1009758744, -3378318
    .word 16517224, 3284298, -57741693, 91171272
    .word 132218491, 26290430, -462215656, 729815617
    .word -28947079, -74394944, 13207300, -42870358
    .word -231718061, -595523028, 105722928, -343172318
    .word -50099529, -102531445, -104683881, 104978103
    .word -401041007, -820752505, -837982509, 840337722
    .word 97192081, -73065663, -20465088, -64049967
    .word 778011506, -584882286, -163820692, -512712669
    .word 13243255, 49041597, -84314032, -88954217
    .word 106010743, 392572382, -674924195, -712068345
    .word -109583034, -10525209, -12157829, 24396432
    .word -877199669, -84253096, -97322032, 195290651
    .word -128893004, -17136087, 37810348, -53452411
    .word -1031773773, -137172419, 302667516, -427880444
    .word 112884179, 38746285, 42159423, 63929931
    .word 903624958, 310159585, 337481365, 511751795
    .word -73411920, 68759687, -18231904, 42486179
    .word -587654033, 550413440, -145944309, 340097009
    .word -72779407, -74197417, -52271003, 13694443
    .word -582590839, -593941847, -418423408, 109622452
    .word -94463526, -71204166, -95836042, 6320993
    .word -756169735, -569981215, -767156568, 50598827
    .word -31745205, -66025985, -35205494, 22272260
    .word -254116740, -528530467, -281815958, 178286897
    .word 22893706, 115223618, -119059760, 50063001
    .word 183261501, 922351899, -953059778, 400748604
    .word 128869303, -47853080, -18463929, -27506449
    .word 1031584049, -383058439, -147801642, -220185982
    .word -118622795, 7446495, 16850576, 5218053
    .word -949561923, 59608342, 134886936, 41769918
    .word -129708663, -94518554, 72664755, -21387057
    .word -1038303030, -756610227, 581673063, -171200948
    .word -780781, 68295816, -67256877, -18819623
    .word -6250063, 546700205, -538383617, -150648932
    .word -35837229, 118196214, -61088290, -5573299
    .word -286872924, 946147191, -489004783, -44613622
    .word -111196479, 50522578, 108603353, -82943912
    .word -890115112, 404427465, 869357434, -663956540
    .word -29174407, -64802314, -24397040, -61308080
    .word -233537795, -518735121, -195295518, -490764177
    .word 101493997, -90607280, 68817564, 82271734
    .word 812447852, -725300926, 550876738, 658575832
    .word -122091174, 64118965, 45096864, -81936784
    .word -977325901, 513264990, 360995245, -655894596
    .word 108204782, -109196874, -78966186, -53819758
    .word 866166919, -874108502, -632115298, -430821015
    .word -72697127, 75196492, -89014870, -65275396
    .word -581932197, 601939328, -712553866, -522522088
    .word -125598494, -95219483, 7014429, 33040631
    .word -1005401597, -762221084, 56149703, 264486477
    .word 33276064, 24733409, -90696452, -56400715
    .word 266371091, 197988114, -726014738, -451481281
    .word -132229216, 116455545, -39022822, 96160089
    .word -1058479769, 932213334, -312373232, 769750528
    .word 76767225, -37777176, -44253621, 91238430
    .word 614512867, -302401978, -354245181, 730353210
    .word -63132064, -71808343, -131544165, -53983810
    .word -505364960, -574817583, -1052996014, -432134232
    .word 50925505, 30595871, 73171330, 15410185
    .word 407652850, 244916452, 585728138, 123356771
    .word 65398341, -24485670, 99107741, -81235024
    .word 523506249, -196004991, 793346145, -650277087
    .word 15812863, -128666014, -110487969, -16434753
    .word 126580162, -1029956744, -884443570, -131558320
    .word 7933004, 22740790, -76663950, 26599592
    .word 63502791, 182037426, -613686162, 212926695
    .word 68197749, -83362288, 131452618, 51896742
    .word 545915190, -667305593, 1052263191, 415427491
    .word -94609240, 104563872, -15514480, 35461869
    .word -757336158, 837021850, -124191640, 283868210
    .word 15849979, -28273793, 110165306, -72607977
    .word 126877271, -226328483, 881860690, -581218561
    .word -62153802, 63989215, 49623158, -120931568
    .word -497534085, 512226356, 397227711, -968043387
    .word -48395731, -43433062, -98167572, 57241338
    .word -387402298, -347676700, -785820200, 458210372
    .word -68691269, 12357717, -82643231, 61417991
    .word -549865761, 98922113, -661549623, 491644002
    .word -26386137, -112158406, -115370207, -88682217
    .word -211218012, -897815228, -923525328, -709891016
    .word -110127028, -11426638, -104052404, 11992281
    .word -881554279, -91468932, -832927608, 95996839
    .word -16401425, 103506110, 121933950, -20917042
    .word -131291534, 828554586, 976067341, -167438532
    .word -51157866, -23205901, 30082156, -57698245
    .word -409512873, -185760587, 240804222, -461867860
    .word -30895065, 112546500, 99470448, -21162058
    .word -247311466, 900921876, 796249573, -169399857
    .word 66627799, 14527469, -44223797, -116370751
    .word 533347920, 116290730, -354006443, -931534568
    .word 76290608, 88858418, -111440317, 13508432
    .word 610697602, 711301485, -892067007, 108133455
    .word -89958456, 116389962, -3419956, 112601077
    .word -720107164, 931688350, -27376357, 901358758
    .word 6741907, 7980933, 67729266, 130045342
    .word 53968195, 63886457, 542165037, 1040998107
    .word 124488298, -102631010, 46058454, -128135330
    .word 996514605, -821549511, 368692663, -1025708679
    .word -113300116, 17562248, -44815830, 35821727
    .word -906954486, 140583789, -358745600, 286748833
    .word 12582931, 105939037, -9905612, 58797995
    .word 100724925, 848029889, -79293292, 470671233
    .word 77734849, 60417871, -131503253, -32183551
    .word 622258586, 483638156, -1052668518, -257625649
    .word -24443665, -108270273, 23893670, 115898795
    .word -195668746, -866691167, 191266099, 927756614
    .word -124824741, -98922698, 85034528, -71870909
    .word -999207792, -791864897, 680691683, -575318416
    .word -108609779, 77932908, 131535875, -38314302
    .word -869408874, 623844026, 1052929653, -306701611
    .word -83760849, -105034666, 907402, -124357568
    .word -670496028, -840790503, 7263649, -995468126
    .word 86484410, 43262543, 77364038, -53197835
    .word 692297822, 346311715, 619290286, -425842592
    .word -62075498, 67104785, -68387561, -10882164
    .word -496907270, 537166138, -547434614, -87110480
    .word -116215948, -109032836, 125516419, 70376754
    .word -930295388, -872795397, 1004744596, 563357876
    .word 42006164, -96859993, 14561775, -74773536
    .word 336254544, -775353179, 116565345, -598553614
    .word -95613264, -119622396, 65034163, 96982822
    .word -765373256, -957563615, 520591046, 776336411
    .word 82347288, 59542585, -63342878, 7605981
    .word 659180633, 476631591, -507052502, 60885009
    .word -79666411, 61536839, -68341243, -19325746
    .word -637720519, 492595367, -547063843, -154700389
    .word 44048864, 131919457, 49976901, -40796142
    .word 352606124, 1056000183, 400059383, -326568456
    .word -99320551, 112084797, 131195514, 16561128
    .word -795049665, 897225996, 1050205102, 132569938
    .word 61586562, -113659986, -81658719, -95657180
    .word 492993393, -909835204, -653668717, -765724798
    .word 49562186, 132607798, 28160105, 14454836
    .word 396739637, 1061510275, 225418424, 115709311
    .word -47811884, 41965806, 18903134, 71752571
    .word -382728670, 335931483, 151317428, 574371134
    .word 131918181, 56932316, 49414510, 116625571
    .word 1055989969, 455736686, 395557508, 933574373
    .word -64056059, -73359674, -39159184, -60047391
    .word -512761435, -587235810, -313464795, -480672505
    .word -18487407, -5486214, 119643383, 76658544
    .word -147989581, -43916516, 957731613, 613642888
    .word 120207977, -42076601, -103830774, -74924354
    .word 962251124, -336818384, -831153485, -599760895
    .word 100198158, 10765956, 90660666, 6368386
    .word 802074809, 86180248, 725728275, 50978202
    .word 47804410, 40961865, -125981011, -38650151
    .word 382668841, 327895050, -1008463602, -309390044
    .word 123297366, 88041887, -7633563, 109055377
    .word 986981330, 704765248, -61105800, 872975835
    .word 72478263, 105465624, 66465168, -23938925
    .word 580180216, 844240272, 532046077, -191628360
    .word -111391030, -49755232, 51171354, -31402767
    .word -891672470, -398284948, 409620843, -251375563
    .word 96674195, -37224330, -14690574, 45778167
    .word 773865887, -297976509, -117596367, 366448997
    .word 8371534, -17175583, -82329066, -3000734
    .word 67013173, -137488580, -659034768, -24020533
    .word -25358598, -97661807, 86594500, 128134928
    .word -202992680, -781771609, 693179080, 1025705461
    .word 118844425, -51475784, 6976342, -95489327
    .word 951336046, -412057771, 55844821, -764381154
    .word -59876664, 92307115, 118409817, -110354591
    .word -479305855, 738907911, 947857059, -883375895
    .word 3610445, 20829800, 90785241, -120172775
    .word 28901200, 166740170, 726725483, -961969336
    .word 31623622, 104159279, -65693302, -7207366
    .word 253143482, 833783130, -525867378, -57694141
    .word 109783453, -76142972, -108994654, 131160546
    .word 878804000, -609515793, -872489754, 1049925188
    .word -9796507, 2611847, -100099390, -84456229
    .word -78419919, 20907537, -801284182, -676062465
    .word 128193376, -48125321, 49119459, -17531570
    .word 1026173331, -385237697, 393195658, -140338215
    .word -114909576, 96513501, 127779404, -84509966
    .word -919838029, 772579550, 1022859532, -676492624
    .word -24248228, 36951151, -101746635, 12622764
    .word -194104295, 295789743, -814470190, 101043784
    .word -45842950, 15238510, -84290247, 483609
    .word -366967578, 121982532, -674733798, 3871235
    .word -33505607, -127499814, -25770362, -100971409
    .word -268208557, -1020621446, -206288804, -808264595
    .word 31171212, 49439587, -76632697, 131493882
    .word 249521991, 395758246, -613435985, 1052593504
    .word -64659600, -75851027, -119958553, -125798003
    .word -517592712, -607178806, -960254513, -1006998643
    .word 31339424, 65971978, 92862360, -2603168
    .word 250868509, 528098148, 743352584, -20838062
    .word -29563151, -65524092, 32631364, -55432942
    .word -236649647, -524512871, 261210341, -443734368
    .word -121449429, -95931851, 6966731, 111219355
    .word -972188805, -767923508, 55767886, 890298232
    .word -98532084, 118165496, -133718107, 57118628
    .word -788738077, 945901297, -1070398171, 457228092
    .word -39131981, -59040407, 65768641, -27375607
    .word -313247038, -472611714, 526470458, -219138607
    .word 124877012, 3101417, -74590150, -106061064
    .word 999626216, 24826489, -597085630, -849006701
    .word -24630838, -43818935, 64913599, 28516520
    .word -197167044, -350765569, 519625945, 228271485
    .word -106153269, -29326895, -35841827, 67634110
    .word -849744792, -234758444, -286909731, 541403324
    .word 41677844, -87727703, -131515345, 924354
    .word 333626380, -702250241, -1052765313, 7399348
    .word 42401700, 28421497, -13077835, 128046667
    .word 339420765, 227510837, -104686575, 1024998942
    .word -121692049, 86378666, 46161798, 65422123
    .word -974130951, 691451354, 369519920, 523696621
    .word -90866982, 67690426, 15881323, -28753423
    .word -727379811, 541854127, 127128176, -230167866
    .word 25293707, 7065282, -62817614, 127394098
    .word 202473235, 56556775, -502847824, 1019775202
    .word 108198161, -38712854, -112193408, 92375520
    .word 866113919, -309891974, -898095415, 739455485
    .word -90820089, 97836424, 122246870, 39342608
    .word -727004438, 783169398, 978572229, 314933083
    .word 15890619, -86734806, 46423057, -63327529
    .word 127202590, -694302214, 371611268, -506929635
    .word -53602704, -47534475, 16653246, -85190484
    .word -429083522, -380508042, 133307332, -681940093
    .word 105970300, 108088934, -92804983, 75863016
    .word 848280146, 865239569, -742893287, 607274777
    .word -111262576, -64309682, 107851635, 50431078
    .word -890644211, -514791658, 863340018, 403695018
    .word -81152014, 19959412, -119450312, 18791350
    .word -649612602, 159772813, -956186102, 150422610
    .word 121332824, 16868348, 93069016, 48943096
    .word 971255396, 135029199, 745006841, 391783892
    .word -23115854, -88733282, -112603807, 97143984
    .word -185039771, -710299786, -901380612, 777626495
    .word -11575951, -24856519, 873778, 32778900
    .word -92664165, -198973595, 6994493, 262391350
    .word -39157366, -55020478, 115002134, -99581784
    .word -313450242, -440432641, 920578945, -797140805
    .word -78425936, 120654738, 58662865, 25156126
    .word -627790659, 965827395, 469589533, 201371915
    .word -119398894, 116916677, 87023730, 92712751
    .word -955774507, 935904643, 696615017, 742154981
    .word -55003972, -61804390, 1892507, 101359128
    .word -440300512, -494737082, 15149302, 811368241
    .word 34624943, -14613846, 67390744, -102062041
    .word 277168713, -116982168, 539455207, -816994979
    .word -31681513, -113891295, 34405789, -49412492
    .word -253606892, -911686806, 275414411, -395541354
    .word -134059974, 105817842, -82222900, -83240954
    .word -1073134777, 847059737, -658184922, -666334328
    .word -101241122, -79205823, 12052387, 54968162
    .word -810423616, -634033565, 96477981, 440013858
    .word -12619871, -7957831, -127627037, 23977252
    .word -101020626, -63701528, -1021639852, 191935163
    .word 50074309, 38485616, 96077656, -31605180
    .word 400839123, 308072960, 769090661, -252995855
    .word 52843906, -132209611, -84366335, -92083620
    .word 423009431, -1058322833, -675342874, -737118859
    .word -100137289, 76861199, -34298504, -90026966
    .word -801587559, 615265118, -274555606, -720655579
    .word 116550516, -132142397, 73308017, -96355757
    .word 932973566, -1057784793, 586822302, -771316828
    .word 26982399, -48341765, 87656096, -50070429
    .word 215991022, -386970306, 701677035, -400808064
    .word 81418311, 117145521, 22921661, -79982303
    .word 651744279, 937736513, 183485278, -640249199
    .word -4725806, 15175377, 80682354, -18454149
    .word -37829537, 121477159, 645853027, -147723355
    .word -56935343, -69904968, 55855497, 29064048
    .word -455760917, -559581283, 447116873, 232654384
    .word -41207407, 125461626, 102628214, 91282501
    .word -329860586, 1004305984, 821527129, 730705993
    .word -27428934, -28391053, 25343096, -76668559
    .word -219565483, -227267136, 202868588, -613723057
    .word 69504011, 20317038, 95886743, 88740346
    .word 556371668, 162635568, 767562424, 710356332
    .word 44574326, 59487930, -34991598, 112775876
    .word 356812388, 476194084, -280103745, 902758004
    .word 51200060, 66878411, -13067064, -99540726
    .word 409850631, 535354040, -104600355, -796812141
    .word 64591594, 112818703, -93636785, -62079460
    .word 517048331, 903100830, -749551767, -496938986
    .word -96306931, 111038655, 129244869, -71267808
    .word -770925981, 888851749, 1034590412, -570490662
    .word -104829071, -24710663, -96262358, -4357631
    .word -839144738, -197806034, -770569179, -34882338
    .word -124184049, -16391247, -41145210, -127706953
    .word -994079126, -131210060, -329362706, -1022279570
    .word -46772272, -28139187, 129187961, -107545667
    .word -374406694, -225250977, 1034134870, -860890779
    .word -42890591, -55940954, -21344664, 45200690
    .word -343334281, -447800946, -170861597, 361826360
    .word 54756323, -48724742, -111045589, -131562672
    .word 438318111, -390035994, -888907255, -1053144160
    .word 15243655, 107036105, 51050674, 31713160
    .word 122023717, 856811793, 408654814, 253860223
    .word -124482626, -95307836, 133967403, -65321159
    .word -996469201, -762928340, 1072393757, -522888416
    .word -20823058, -129697034, -73259874, -25376187
    .word -166686201, -1038209941, -586436923, -203133478
    .word -115674672, 118092553, -8411591, -5460868
    .word -925962535, 945317396, -67333825, -43713625
    .word -66429598, 29941786, -78600981, 26917344
    .word -531761343, 239680577, -629191874, 215470264
    .word -102109714, -60264640, -11767896, -23825804
    .word -817376596, -482411559, -94200663, -190722839
    .word -60146443, -133012662, 41792910, -86864918
    .word -481465405, -1064751165, 334547470, -695343746
    .word -115684711, -119609866, -57030299, 7803580
    .word -926042896, -957463314, -456521029, 62466766
    .word -62726304, -38780449, -68049098, -82099888
    .word -502116898, -310433064, -544725256, -657200225
    .word 96172208, -129260337, -98100020, -102327532
    .word 769847539, -1034714232, -785279454, -819120204
    .word -26084653, -110192120, 94484126, -87572164
    .word -208804667, -882075333, 756334635, -701005169
    .word -6558469, 4232101, -40881181, -8151293
    .word -52499795, 33877485, -327249184, -65250169
    .word -121157567, 50621914, 112172032, 56861359
    .word -969852483, 405222639, 897924302, 455168683
    .word -125456302, 130004621, 56360257, 108477719
    .word -1004263366, 1040672140, 451157419, 868351749
    .word 56245196, 72779350, -122479356, 105833762
    .word 450236369, 582590383, -980433253, 847187175
    .word -78631160, -86220307, 62214059, -40713493
    .word -629433453, -690183708, 498016435, -325906861
    .word 108149749, 42539963, -95014288, -126813599
    .word 865726386, 340527544, -760578521, -1015128373
    .word 124678051, 51600827, -132012569, 120470150
    .word 998033556, 413058725, -1056745534, 964349789
    .word -81785373, -100792653, 76466987, -113762382
    .word -654682568, -806833673, 612109496, -910654872
    .word 3577397, -128913628, 17858354, -101304524
    .word 28636654, -1031938866, 142954084, -810931142
    .word -31591400, -117932203, 2197543, -89942987
    .word -252885548, -944033813, 17591081, -719983336
    .word -133088799, -127542641, -28440508, 72146706
    .word -1065360633, -1020964271, -227663018, 577526140
    .word 133292888, -23999138, 30118176, -96466577
    .word 1066994342, -192110358, 241092558, -772203929
    .word -110845906, -24694555, -27627452, -68503972
    .word -887308815, -197677092, -221154597, -548366470
    .word 16496725, 11095417, 87235298, 96964598
    .word 132054399, 88817546, 698308595, 776190530
    .word -69789806, -46681709, -114090790, 119598178
    .word -558659425, -373681748, -913283741, 957369753
    .word 13230426, 38369559, 40038356, 10364025
    .word 105908049, 307143937, 320502466, 82962836
    .word -24100446, 59344571, -7428863, 27445788
    .word -192921317, 475046512, -59467200, 219700398
    .word 12839572, 103090310, 117615011, 48236032
    .word 102779307, 825226155, 941494727, 386123926
    .word -120566992, 15856776, 6607178, 65479605
    .word -965124998, 126931680, 52889705, 524156758
    .word 47242894, 117591259, 22498801, -96286357
    .word 378173970, 941304595, 180100332, -770761288
    .word 76012895, 10049732, -53197579, -113839050
    .word 608474541, 80446957, -425840543, -911268591
    .word -11714268, 23504102, -106478602, 55719936
    .word -93771377, 188147652, -852349045, 446031722
    .word -132171794, 83225269, -61456382, 18859809
    .word -1058020112, 666208771, -491951317, 150970617
    .word -7845167, 64705627, 100840673, -53837646
    .word -62799666, 517961152, 807218068, -430964206
    .word -23793849, -114373287, -48632916, 34788116
    .word -190467043, -915545097, -389300937, 278474895
    .word 129812921, -41019187, 101403692, 80233649
    .word 1039137603, -328353906, 811724971, 642261195
    .word 116485153, 95139222, 46056828, -18066234
    .word 932450343, 761578604, 368679647, -144618139
    .word 132667656, 16056501, 88960317, -121987673
    .word 1061989431, 128530456, 712117175, -976497387
    .word -75650932, 74977178, -33853329, -4554322
    .word -605577069, 600183745, -270992031, -36456827
    .word 45052207, 101058157, -84759658, 94539904
    .word 360637770, 808959002, -678491380, 756781132
    .word -38360327, -114331012, -30362050, 13274507
    .word -307070036, -915206690, -243044742, 106260912
    .word -55335740, -80227673, -116571786, 126648626
    .word -442956277, -642213358, -933143830, 1013807783
    .word 22737910, -67170803, -35866541, -11725122
    .word 182014372, -537694605, -287107563, -93858262
    .word 75582839, 29897628, -68000357, -94940455
    .word 605031992, 239327097, -544335090, -759987497
    .word -85579846, 87224015, -62376611, -124118819
    .word -685056891, 698218276, -499317645, -993556967
    .word -58964421, -113340396, -20097467, 37122723
    .word -472003454, -907276923, -160877927, 297163157
    .word 122569143, -123989168, 121215979, 129773369
    .word 981151988, -992519126, 970320065, 1038820994
    .word 29632451, 124824559, -76623477, -12443528
    .word 237204385, 999206335, -613362180, -99609020
    .word -52517198, 8635873, -47396574, 74206656
    .word -420394171, 69129177, -379404161, 594015804
    .word 50375781, 35043725, -58016397, 121682535
    .word 403252372, 280521015, -464414630, 974054792
    .word 117030341, 82227415, 111514921, -22462652
    .word 936814511, 658221064, 892664204, -179810963
    .word 115044796, -61171572, -38637400, -30213419
    .word 920920450, -489671446, -309287973, -241854968
    .word -39108027, -1201570, 133428600, 41838095
    .word -313055289, -9618431, 1068080701, 334909171
    .word -27236250, -20610784, -52086415, 103948708
    .word -218023070, -164986971, -416945802, 832097533
    .word 120434027, -102538231, 73617224, -20410654
    .word 964060628, -820806826, 589297468, -163384954
    .word -80853078, 51094085, -63769687, 9597385
    .word -647219653, 409002314, -510469060, 76825971
    .word -102289582, -120620599, -43730619, -39971966
    .word -818816419, -965554116, -350058610, -319971022
    .word 128925401, 31175436, 34637442, 97823393
    .word 1032033107, 249555804, 277268766, 783065086
    .word 61288690, 31559353, -96092311, 122346214
    .word 490608962, 252629016, -769207972, 979367467
    .word 61195468, 100139393, 61962904, -22565096
    .word 489862731, 801604402, 496005968, -180631016
    .word 55190071, 41650489, 89535838, -4320939
    .word 441790214, 333407406, 716724155, -34588623
    .word 64541726, -110760877, -25018371, -125422139
    .word 516649144, -886628168, -200269202, -1003989895
    .word -94597876, 63328128, -33970283, -46743255
    .word -757245191, 506934430, -271928235, -374174417
    .word 113005484, -115966046, 73248749, -89902633
    .word 904595990, -928294951, 586347868, -719660307
    .word 99413443, 50277364, 133805925, -101273697
    .word 795793255, 402464555, 1071101144, -810684375
    .word 38240047, 84494186, -68724506, 17433580
    .word 306107208, 676366307, -550131820, 139553816
    .word -48352741, 126206409, 70590718, -108816479
    .word -387058168, 1010267887, 565070634, -871063484
    .word 129931508, -44982384, -15905365, 83585422
    .word 1040086879, -360078845, -127320630, 669091755
    .word 69098592, -45676224, -118610475, 112689977
    .word 553126335, -365632955, -949463303, 902070393
    .word -31070849, -113251246, 104286389, -129776307
    .word -248718597, -906563287, 834800631, -1038844513
    .word -69169624, 128637709, -115981733, 13324476
    .word -553694939, 1029730166, -928420523, 106660908
    .word -48067057, 80359751, -58724699, 54457517
    .word -384771300, 643270627, -470084507, 435926203
    .word -69885033, -65988537, 88018073, -51536029
    .word -559421706, -528230700, 704574620, -412540025
    .word -53611561, -77152001, -5105008, 100125761
    .word -429154421, -617592955, -40865006, 801495279
    .word -130189431, -48854393, 65642500, 131760135
    .word -1042151523, -391073835, 525460714, 1054724829
    .word -127452960, -133014119, -2605472, -88857280
    .word -1020246385, -1064762828, -20856506, -711292376
    .word 85649375, 93908231, -97969324, 18041941
    .word 685613463, 751724662, -784233247, 144423677
    .word 120449301, 91087330, 101786864, -64831307
    .word 964182895, 729143671, 814792219, -518967207
    .word 60800045, 41429631, 57618341, 64234229
    .word 486697415, 331639463, 461228238, 514187665
    .word -25106204, -34187204, -132987352, -78659561
    .word -200972295, -273664663, -1064548561, -629660800
    .word 48513234, -81525722, 95838871, -86274683
    .word 388342896, -652604091, 767179214, -690618982
    .word -98216542, -122900818, 75494166, 93597124
    .word -786212199, -983807008, 604322175, 749234286
    .word -65033190, 50477833, -26483677, 113449651
    .word -520583257, 404069287, -211998809, 908151496
    .word -33959641, 14074174, -106568993, 55953745
    .word -271843047, 112662155, -853072615, 447903337
    .word 117892436, -99131864, -47646620, -20600406
    .word 943715483, -793539247, -381405750, -164903897
    .word 118583348, 59114864, 11079562, -47867102
    .word 949246154, 473207733, 88690628, -383170683
    .word -111577778, -67299218, 116406598, -30358114
    .word -893167367, -538722552, 931821519, -243013235
    .word -131649596, 96836087, 56227049, 99697577
    .word -1053839977, 775161814, 450091104, 798067715
    .word -112059027, 3623032, -31642616, -116790639
    .word -897019710, 29001957, -253295526, -934895724
    .word 53666374, -107296486, 76212756, 26312412
    .word 429593193, -858896113, 610074406, 210627852
    .word 49928339, 6380775, 98069413, 106818942
    .word 399670650, 51077375, 785034448, 855073428
    .word 95007049, 59864700, -45778050, -86798291
    .word 760520574, 479210085, -366448061, -694810404
    .word -8705675, -45419792, 40693170, 37966416
    .word -69687934, -363580246, 325744177, 303916823
    .word 99861677, 73504928, 16639045, 132302883
    .word 799381317, 588398552, 133193654, 1059069465
.Lwntt_bottom2:
    .word -12582931, -100724925
    .word 12582931, 100724925
.Lwntt_constants3:
    .word 268238849, 268238849, 268238849, 268238849
    .word 4026728449, 4026728449, 4026728449, 4026728449
    .word 48519336, 48519336, 48519336, 48519336
    .word 388439188, 388439188, 388439188, 388439188
    .word 8, 8, 8, 8
    .word 2147483648, 2147483648, 2147483648, 2147483648
    .word 3145712, 3145712, 3145712, 3145712
    .word 25184141, 25184141, 25184141, 25184141
    .word 87996523, 87996523, 87996523, 87996523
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
.Lwntt_f3_pair2048:
    .word 1, -15022835, 133442585, 52200364
    .word 8, -120270768, 1068323139, 417908996
    .word -25903813, 125427709, -37928749, 83116031
    .word -207382395, 1004157135, -303652393, 665415610
    .word 1, 133442585, -107305044, -58426802
    .word 8, 1068323139, -859069550, -467757010
    .word -107305044, 79965306, -58426802, -52212261
    .word -859069550, 640191336, -467757010, -418004242
    .word 10584665, 45623076, -130306600, -111890271
    .word 84739385, 365252125, -1043216871, -895778252
    .word -81339244, 3631729, -90947684, -75536896
    .word -651190896, 29075127, -728114756, -604738089
    .word -81339244, 59348180, 3631729, 111638338
    .word -651190896, 475133436, 29075127, 893761311
    .word -11321651, 14959759, 27283207, -9849053
    .word -90639594, 119765791, 218425635, -78850175
    .word 30300792, -35228891, -116914738, -93555241
    .word 242584009, -282037698, -936003450, -748990502
    .word -90947684, 37457455, -75536896, 43819187
    .word -728114756, 299879277, -604738089, 350810436
    .word -119221994, 90352070, 130102142, 47628802
    .word -954475027, 723346352, 1041580008, 381309694
    .word -55467790, 81943665, 98724991, -127990979
    .word -444067563, 656029808, 790378816, -1024678325
    .word 30300792, -57682679, -35228891, -114739505
    .word 242584009, -461799662, -282037698, -918588831
    .word -14673942, -109658459, 91943235, -110599696
    .word -117477579, -877910670, 736085002, -885446085
    .word -129606198, -93014947, 130001433, -117631807
    .word -1037609548, -744664982, 1040773746, -941744207
    .word -116914738, 119990241, -93555241, -129008712
    .word -936003450, 960625508, -748990502, -1032826157
    .word -70834905, 22633815, 56887308, 62996971
    .word -567094590, 181203237, 455432031, 504345160
    .word -131129081, -53423951, -95398307, 93754267
    .word -1049801542, -427704867, -763745837, 750583877
    .word -55467790, 9043848, 81943665, -23024216
    .word -444067563, 72403814, 656029808, -184328734
    .word -36239908, 6725612, 36141659, 121643105
    .word -290131762, 53844333, 289345194, 973858111
    .word 2711661, 65048873, -129076844, -13609366
    .word 21709188, 520772407, -1033371612, -108954728
    .word 98724991, 94673828, -127990979, 55753306
    .word 790378816, 757945757, -1024678325, 446353365
    .word 73547249, -28412861, -51761540, -35287972
    .word 588809247, -227469491, -414395831, -282510692
    .word 34404097, -103210317, 46505174, -50981668
    .word 275434509, -826287724, 372314082, -408152282
    .word -129606198, 69759782, -93014947, 30948538
    .word -1037609548, 558487302, -744664982, 247769775
    .word 115262638, 37970685, 12331710, 38792057
    .word 922776963, 303988126, 98725989, 310563919
    .word -107095923, -103787034, -30293624, 11942637
    .word -857395356, -830904842, -242526623, 95611123
    .word 130001433, 115210457, -117631807, 57085016
    .word 1040773746, 922359209, -941744207, 457014854
    .word -68405061, -107326609, 14872489, -81400255
    .word -547641591, -859242197, 119067119, -651679342
    .word -4860571, 11081794, -101214325, -68878546
    .word -38913069, 88719332, -810308084, -551432247
    .word -131129081, -1638123, -53423951, -18930083
    .word -1049801542, -13114589, -427704867, -151551663
    .word 45387332, 123623142, 115084511, 59743106
    .word 363364791, 989710018, 921350902, 478295160
    .word 76918016, -14482267, 52215564, -14918832
    .word 615795148, -115943055, 418030685, -119438135
    .word -95398307, 65170769, 93754267, -15539044
    .word -763745837, 521748290, 750583877, -124403467
    .word 2358701, -23984435, -38495666, -68028873
    .word 18883439, -192016116, -308191053, -544629881
    .word 71559708, 110786819, 67984579, -17464639
    .word 572897264, 886944166, 544275269, -139819518
    .word 2711661, 61740997, 65048873, 50627304
    .word 21709188, 494290003, 520772407, 405315292
    .word 6729992, -45357636, 107713434, -96596628
    .word 53879398, -363127049, 862339065, -773339432
    .word -126188716, 112010690, -108804838, 45589645
    .word -1010249653, 896742310, -871076696, 364984481
    .word -129076844, -119121354, -13609366, -122596341
    .word -1033371612, -953669317, -108954728, -981489589
    .word -70042133, -123658054, -44818786, -34941194
    .word -560747766, -989989518, -358813089, -279734435
    .word 117587162, -96480803, -58729809, -62832928
    .word 941386785, -772412153, -470182842, -503031854
    .word 34404097, 101758638, -103210317, 82398884
    .word 275434509, 814665780, -826287724, 659674229
    .word -6726563, 33915429, 119672986, -91906348
    .word -53851946, 271522300, 958085607, -735789690
    .word -120743649, -124988070, -37154006, -93249713
    .word -966657189, -1000637445, -297449906, -746544487
    .word 46505174, 60842717, -50981668, -55457319
    .word 372314082, 487098496, -408152282, -443983734
    .word -123491764, -83650199, 73734931, -85589492
    .word -988658223, -669692087, 590311803, -685217802
    .word -36733967, 75062911, 101925636, -19888508
    .word -294087131, 600943430, 816002743, -159224683
    .word -107095923, 103086759, -103787034, -108091121
    .word -857395356, 825298536, -830904842, -865362775
    .word 62861847, -122292600, -5461299, 122929827
    .word 503263375, -979057880, -43722415, 984159432
    .word 29412250, -26405340, -40908242, -104649168
    .word 235470463, -211397551, -327505807, -837806969
    .word -30293624, -62220152, 11942637, 93754302
    .word -242526623, -498126053, 95611123, 750584157
    .word -42574134, 38854723, 28976819, 127826275
    .word -340842711, 311065614, 231984462, 1023359727
    .word 76555294, 51548017, -41082266, -75186731
    .word 612891245, 412686395, -328899020, -601934716
    .word -4860571, 113141703, 11081794, 64716219
    .word -38913069, 905797046, 88719332, 518109225
    .word 30119358, 20418022, -86923890, -58300989
    .word 241131473, 163463900, -695900810, -466749768
    .word 13820366, 123767920, -24546140, -112465983
    .word 110643966, 990869091, -196513050, -900387324
    .word -101214325, -28104122, -68878546, 90144433
    .word -810308084, -224997768, -551432247, 721684038
    .word -109222062, -70712700, -16234804, 95401127
    .word -874416935, -566116234, -129973627, 763768414
    .word -71465614, 43523330, -50279506, -38832494
    .word -572143961, 348441845, -402530869, -310887652
    .word 76918016, -106724237, -14482267, -67513069
    .word 615795148, -854419688, -115943055, -540500424
    .word -47827327, -124769714, -42562577, -29514069
    .word -382899058, -998889317, -340750188, -236285612
    .word -17796552, -124395790, 101426189, -89499916
    .word -142476769, -995895732, 812004239, -716524123
    .word 52215564, 85102304, -14918832, -63409344
    .word 418030685, 681317441, -119438135, -507646562
    .word 119788763, -129977227, -26075223, 96624659
    .word 959012502, -1040579956, -208754680, 773563844
    .word -105590735, -103331858, 95047625, -129706093
    .word -845345026, -827260765, 760938325, -1038409294
    .word 71559708, 1087137, 110786819, 96018720
    .word 572897264, 8703471, 886944166, 768712779
    .word 99947178, 62008884, 30300775, -70533333
    .word 800163478, 496434670, 242583873, -564680246
    .word 57796382, 6488075, 86877441, 29675240
    .word 462709953, 51942644, 695528946, 237575925
    .word 67984579, -85860871, -17464639, -51758070
    .word 544275269, -687390425, -139819518, -414368051
    .word 110396805, 70809703, 97837916, 101774284
    .word 883821767, 566892827, 783277014, 814791040
    .word 82170291, -126320757, 24918968, -87733063
    .word 657844145, -1011306755, 199497860, -702378939
    .word -126188716, -87459635, 112010690, -20648558
    .word -1010249653, -700189912, 896742310, -165309540
    .word 94983846, -46116822, -13894887, 73080184
    .word 760427719, -369204988, -111240571, 585069988
    .word -38583562, -50809794, -22547680, -20617646
    .word -308894736, -406776282, -180513651, -165062062
    .word -108804838, -20838157, 45589645, -45035043
    .word -871076696, -166827443, 364984481, -360544413
    .word 20204272, -43204019, 35402525, -5625209
    .word 161752647, -345885485, 283427788, -45034656
    .word -20670559, -16948437, 3127952, 87767453
    .word -165485677, -135686876, 25041957, 702654261
    .word 117587162, 40261059, -96480803, -24492545
    .word 941386785, 322324548, -772412153, -196083975
    .word 83180857, 115543674, -108241964, -22590071
    .word 665934599, 925026898, -866570404, -180853028
    .word 98853020, -7807673, 102044759, -41266142
    .word 791403799, -62507165, 816956426, -330371106
    .word -58729809, -41314946, -62832928, -44376234
    .word -470182842, -330761824, -503031854, -355270078
    .word -30601498, 103848180, -28358813, -46951697
    .word -244991420, 831394368, -227036790, -375888884
    .word -83472765, -8924983, -91967676, 116779911
    .word -668271574, -71452197, -736280673, 934924043
    .word -120743649, 79393366, -124988070, -9287738
    .word -966657189, 635612462, -1000637445, -74356364
    .word 131613045, 104322328, 7106802, 112855310
    .word 1053676091, 835190333, 56896088, 903504223
    .word 14466423, -57924486, 58211006, -49576719
    .word 115816210, -463735536, 466029376, -396904452
    .word -37154006, 130517736, -93249713, 77443496
    .word -297449906, 1044907197, -746544487, 620002069
    .word -105272011, 104242740, 103948789, 65148787
    .word -842793365, 834553162, 832199830, 521572305
    .word 8764521, 62253680, 13473107, 51024702
    .word 70167560, 498394473, 107863857, 408496806
    .word -36733967, 4611047, 75062911, -113857266
    .word -294087131, 36915414, 600943430, -911525746
    .word 123690118, 109610150, 60106235, -51219901
    .word 990246218, 877523914, 481202321, -410059543
    .word -50219428, 70309073, -105971967, -116228332
    .word -402049893, 562884851, -848397117, -930508177
    .word 101925636, -48654950, -19888508, -91461205
    .word 816002743, -389524895, -159224683, -732225936
    .word 36869878, 60979856, 75048436, 68211669
    .word 295175216, 488196412, 600827545, 546093321
    .word -90562610, 19330709, -35195957, 124116485
    .word -725031907, 154759020, -281774032, 993659654
    .word 29412250, -7668896, -26405340, -78232807
    .word 235470463, -61396136, -211397551, -626321185
    .word 108459410, -20086217, 117687682, 129606729
    .word 868311247, -160807514, 942191534, 1037613799
    .word -31038762, 61737868, -111572117, 71561223
    .word -248492096, 494264953, -893231155, 572909393
    .word -40908242, 34583754, -104649168, -55846347
    .word -327505807, 276872819, -837806969, -447098239
    .word 280303, -132267403, 58843299, 25895040
    .word 2244068, -1058914792, 471091428, 207312159
    .word 24210948, 53585413, -15249499, 34727164
    .word 193829548, 428997510, -122085410, 278020940
    .word 76555294, 2054047, 51548017, -112309514
    .word 612891245, 16444420, 412686395, -899134655
    .word -35371113, -59532420, 115044689, 126445206
    .word -283176307, -476608437, 921032093, 1012303077
    .word -18935704, -19777712, -123058121, -113794986
    .word -151596664, -158337665, -985186537, -911027141
    .word -41082266, 112599440, -75186731, 4869151
    .word -328899020, 901455763, -601934716, 38981759
    .word 131576370, 104200107, 18101932, 85170923
    .word 1053382476, 834211848, 144921599, 681866796
    .word -88719717, 121321310, 99328078, 72553087
    .word -710277956, 971281864, 795207048, 580850121
    .word 13820366, 82889974, 123767920, 19666573
    .word 110643966, 663605829, 990869091, 157447902
    .word -24936990, 31981307, -53252522, -7322049
    .word -199642142, 256037983, -426332430, -58619326
    .word 93316167, 122168466, -62895071, -39286469
    .word 747076508, 978064080, -503529362, -314522114
    .word -24546140, 105326167, -112465983, -10146438
    .word -196513050, 843226931, -900387324, -81230999
    .word -112014760, 5129436, -87085736, 10525085
    .word -896774894, 41065565, -697196527, 84262395
    .word -17186069, -101457384, -121480377, 133841644
    .word -137589325, -812253982, -972555333, 1071517951
    .word -71465614, 59010603, 43523330, -76532543
    .word -572143961, 472430841, 348441845, -612709103
    .word -6906737, -40036540, 19876764, 18472803
    .word -55294395, -320527080, 159130662, 147890742
    .word 44441293, 11396264, 34714216, -107099875
    .word 355790932, 91236936, 277917280, -857426995
    .word -50279506, -26589664, -38832494, -14209029
    .word -402530869, -212873224, -310887652, -113755549
    .word -127774632, -107635955, 30729474, 69889492
    .word -1022946280, -861718778, 246015979, 559525743
    .word -111305820, -46380005, -38984848, 97690615
    .word -891099217, -371311996, -312107377, 782097743
    .word -17796552, -69488776, -124395790, 16858641
    .word -142476769, -556317665, -995895732, 134967981
    .word 50295188, -47799384, -114049434, -44649871
    .word 402656417, -382675350, -913064217, -357460779
    .word -124852217, -116024817, -96904491, -37285314
    .word -999549824, -928878864, -775804141, -298501140
    .word 101426189, -115866933, -89499916, 68268642
    .word 812004239, -927614866, -716524123, 546549439
    .word -77603679, 68798393, -89043839, 123670354
    .word -621284472, 550790553, -712872833, 990087990
    .word -5867666, -76276687, 82259678, 129126155
    .word -46975734, -610660755, 658559765, 1033766389
    .word -105590735, -89388219, -103331858, 70942476
    .word -845345026, -715629892, -827260765, 567955789
    .word 80515247, 25219663, -92600743, 117419300
    .word 644594088, 201905183, -741348921, 940042904
    .word 33713482, -73893407, -95584845, 9543039
    .word 269905540, -591580540, -765239235, 76400269
    .word 95047625, -38341659, -129706093, -20498048
    .word 760938325, -306958094, -1038409294, -164104577
    .word 89970380, 54118219, 76485970, -126383080
    .word 720290594, 433263082, 612336246, -1011805705
    .word -48380745, 71166630, 68565592, 102259006
    .word -387329647, 569750335, 548926780, 818671658
    .word 57796382, 38811318, 6488075, 133890807
    .word 462709953, 310718120, 51942644, 1071911543
    .word 30970940, -40031591, -25972478, 21779730
    .word 247949122, -320487459, -207932117, 174365548
    .word -69000614, 79796610, 126393206, -107673961
    .word -552409507, 638840779, 1011886772, -862023049
    .word 86877441, -103521194, 29675240, 26961375
    .word 695528946, -828776563, 237575925, 215849092
    .word -102184783, -47377691, 126726593, 77125616
    .word -818077439, -379299334, 1014555823, 617457165
    .word 42922025, -115757316, 43194919, -4628868
    .word 343627879, -926737287, 345812631, -37058086
    .word 82170291, -100557418, -126320757, -83591755
    .word 657844145, -805048976, -1011306755, -669224192
    .word -34172914, 30794409, -121446269, -43225933
    .word -273583690, 246535839, -972282269, -346060925
    .word -29053634, 57089553, 12287829, -8403776
    .word -232599432, 457051177, 98374683, -67279485
    .word 24918968, 56552422, -87733063, -33994516
    .word 199497860, 452750979, -702378939, -272155460
    .word 116740992, 73498899, -65143703, -51711293
    .word 934612463, 588422163, -521531603, -413993560
    .word 2752907, 44967152, -91913168, -27665242
    .word 22039398, 360000887, -735844290, -221484155
    .word -38583562, 107461509, -50809794, -23039635
    .word -308894736, 860322188, -406776282, -184452176
    .word -63557131, 38322680, 110195071, 124889591
    .word -508829724, 306806150, 882206712, 999849036
    .word -20769484, 13806275, -129604674, -51562949
    .word -166277657, 110531155, -1037597347, -412805939
    .word -22547680, -64572457, -20617646, 95006110
    .word -180513651, -516958286, -165062062, 760605962
    .word 105803468, 34277150, 27376993, 117221434
    .word 847048137, 274418189, 219176473, 938458816
    .word -45426582, -104780187, 102450150, 116554065
    .word -363679021, -838855889, 820201931, 933115951
    .word -20670559, -61673971, -16948437, -84106150
    .word -165485677, -493753402, -135686876, -673342368
    .word -24684128, 126457075, -63856509, -16161873
    .word -197617763, 1012398099, -511226504, -129389751
    .word -20183790, 49990984, 44036641, 23988789
    .word -161588670, 400221001, 352551343, 192050974
    .word 3127952, -88738402, 87767453, 26722040
    .word 25041957, -710427546, 702654261, 213933008
    .word -47518942, 79658739, 54232162, -38306966
    .word -380430170, 637737002, 434175294, -306680346
    .word 71697029, 111271018, -3270428, 47870358
    .word 573996638, 890820597, -26182601, 383243559
    .word 98853020, 8678943, -7807673, 45233027
    .word 791403799, 69482434, -62507165, 362129446
    .word -128837141, -31191534, -103683814, -76333752
    .word -1031452583, -249715168, -830078477, -611117610
    .word 21397169, -99590441, 65090038, 39784859
    .word 171302817, -797307490, 521101969, 318512156
    .word 102044759, 75771873, -41266142, 127740898
    .word 816956426, 606619283, -330371106, 1022676211
    .word 116672775, -54407935, 103853865, -133221806
    .word 934066327, -435582509, 831439882, -1066555613
    .word 131619706, -75380099, -7637510, -130648283
    .word 1053729419, -603482794, -61144864, -1045952338
    .word -83472765, 1472054, -8924983, -105208147
    .word -668271574, 11785064, -71452197, -842282079
    .word -5320944, -49723458, 50289814, -54977643
    .word -42598752, -398079224, 402613393, -440143513
    .word -102778035, 109556694, -82332204, -128373945
    .word -822826933, 877095953, -659140398, -1027744299
    .word -91967676, 64725650, 116779911, -107764495
    .word -736280673, 518184728, 934924043, -862747852
    .word 36181002, 8430047, -133822573, 53880047
    .word 289660168, 67489807, -1071365271, 431356309
    .word -41818375, -101201243, -71410868, 6229225
    .word -334792208, -810203352, -571705672, 49870326
    .word 14466423, -106787103, -57924486, 100940796
    .word 115816210, -854922985, -463735536, 808118248
    .word 57136779, -133713935, -31711367, 24091804
    .word 457429261, -1070495530, -253876880, 192875698
    .word 126813619, 75739539, 17083673, -66747065
    .word 1015252541, 606360421, 136769557, -534367901
    .word 58211006, -14815093, -49576719, 1365831
    .word 466029376, -118607614, -396904452, 10934657
    .word -28076412, -44942748, 111641318, -63108201
    .word -224775926, -359805512, 893785168, -505235652
    .word 129033063, 5926701, -47474119, -106874234
    .word 1033021107, 47448360, -380071323, -855620544
    .word 8764521, 36821954, 62253680, 55003905
    .word 70167560, 294791543, 498394473, 440353763
    .word -101852312, -96984596, 15496075, 130814760
    .word -815415721, -776445451, 124059463, 1047285131
    .word -72022934, 115891776, -118064278, 67861489
    .word -576605789, 927813756, -945206510, 543289827
    .word 13473107, -79824962, 51024702, 18402019
    .word 107863857, -639067761, 408496806, 147324055
    .word -82539638, -49234251, -17767129, -28739829
    .word -660801087, -394162700, -142241212, -230087152
    .word -127572623, -29247516, 115288331, -76299803
    .word -1021329024, -234151625, 922982657, -610845819
    .word -50219428, 55256091, 70309073, 98875704
    .word -402049893, 442372730, 562884851, 791585404
    .word -55250148, -27480761, 36369307, -19613074
    .word -442325151, -220007225, 291167713, -157019596
    .word -98010531, -80352293, 45063799, 77978256
    .word -784658946, -643289501, 360774630, 624283284
    .word -105971967, -71620498, -116228332, -6257511
    .word -848397117, -573383941, -930508177, -50096780
    .word -38511921, 30801462, -123156169, -122795069
    .word -308321188, 246592305, -985971495, -983080578
    .word -87872672, -99892079, 95839050, 9693497
    .word -703496630, -799722363, 767274366, 77604815
    .word -90562610, -26689801, 19330709, 32158610
    .word -725031907, -213674907, 154759020, 257457447
    .word -6031393, -47183404, 92098917, -121073735
    .word -48286510, -377743898, 737331371, -969299813
    .word 46464384, -71299910, 12349704, 91532030
    .word 371987522, -570817357, 98870046, 732792951
    .word -35195957, 23889010, 124116485, -124243873
    .word -281774032, 191252157, 993659654, -994679505
    .word -24694287, 115532759, -27934678, -11455276
    .word -197699094, 924939514, -223641223, -91709378
    .word -48854145, -58438625, 7888119, -98588829
    .word -391119623, -467851663, 63151205, -789288721
    .word -31038762, -120640390, 61737868, 129701013
    .word -248492096, -965830512, 494264953, 1038368624
    .word -58259282, -60650143, -459157, 77848060
    .word -466415867, -485556775, -3675948, 623240953
    .word -25903813, -37928749, 10584665, -130306600
    .word -207382395, -303652393, 84739385, -1043216871
    .word -111572117, -106556759, 71561223, 41794277
    .word -893231155, -853078882, 572909393, 334599283
    .word 20887735, 51580398, 18542437, -96355922
    .word 167224358, 412945633, 148448222, -771412372
    .word -11321651, 27283207, -119221994, 130102142
    .word -90639594, 218425635, -954475027, 1041580008
    .word 24210948, 49109725, 53585413, 85856820
    .word 193829548, 393165762, 428997510, 687357993
    .word -28640274, 46233451, 51833340, -15853199
    .word -229290128, 370138704, 414970652, -126918549
    .word -14673942, 91943235, -70834905, 56887308
    .word -117477579, 736085002, -567094590, 455432031
    .word -15249499, -22873030, 34727164, -34981350
    .word -122085410, -183118359, 278020940, -280055918
    .word 107131780, 114966287, 109968917, 85854747
    .word 857682422, 920404417, 880396154, 687341397
    .word -36239908, 36141659, 73547249, -51761540
    .word -290131762, 289345194, 588809247, -414395831
    .word -18935704, 120958642, -19777712, 128809029
    .word -151596664, 968378394, -158337665, 1031227522
    .word 11380972, -95098416, -76371261, 38369041
    .word 91114510, -761344951, -611417902, 307177310
    .word 115262638, 12331710, -68405061, 14872489
    .word 922776963, 98725989, -547641591, 119067119
    .word -123058121, 86037559, -113794986, 96867148
    .word -985186537, 688804965, -911027141, 775505178
    .word -15406360, -4240560, 115983194, 22825820
    .word -123341217, -33949345, 928545636, 182740402
    .word 45387332, 115084511, 2358701, -38495666
    .word 363364791, 921350902, 18883439, -308191053
    .word -88719717, -36068468, 121321310, -122039453
    .word -710277956, -288759237, 971281864, -977031219
    .word -30203570, 68151114, -49942973, 59505233
    .word -241805663, 545608526, -399836632, 476390781
    .word 6729992, 107713434, -70042133, -44818786
    .word 53879398, 862339065, -560747766, -358813089
    .word 99328078, 53546007, 72553087, 100641787
    .word 795207048, 428682030, 580850121, 805724423
    .word 51242278, -99570876, -51122379, 100548246
    .word 410238690, -797150856, -409278795, 804975547
    .word -6726563, 119672986, -123491764, 73734931
    .word -53851946, 958085607, -988658223, 590311803
    .word 93316167, -19924608, 122168466, 53582941
    .word 747076508, -159513695, 978064080, 428977719
    .word 40994991, 122070122, -312111, -23025835
    .word 328200308, 977276751, -2498718, -184341695
    .word 62861847, -5461299, -42574134, 28976819
    .word 503263375, -43722415, -340842711, 231984462
    .word -62895071, 48464651, -39286469, 4574271
    .word -503529362, 388001387, -314522114, 36620990
    .word 10959597, -16597842, 123095989, -36154610
    .word 87741039, -132880060, 985489703, -289448878
    .word 30119358, -86923890, -109222062, -16234804
    .word 241131473, -695900810, -874416935, -129973627
    .word -17186069, 99618078, -101457384, -128303294
    .word -137589325, 797528749, -812253982, -1027178676
    .word -34072545, -25561477, -56601823, 13909715
    .word -272780149, -204641699, -453146477, 111359282
    .word -47827327, -42562577, 119788763, -26075223
    .word -382899058, -340750188, 959012502, -208754680
    .word -121480377, 19428657, 133841644, -75275600
    .word -972555333, 155543179, 1071517951, -602646189
    .word 74805955, -131542965, -67116803, 38257311
    .word 598886275, -1053115041, -537327973, 306282815
    .word 99947178, 30300775, 110396805, 97837916
    .word 800163478, 242583873, 883821767, 783277014
    .word 44441293, -55751709, 11396264, 56402357
    .word 355790932, -446340580, 91236936, 451549579
    .word 115469997, -24318643, 86607281, 11797036
    .word 924437050, -194691740, 693366082, 94445462
    .word 94983846, -13894887, 20204272, 35402525
    .word 760427719, -111240571, 161752647, 283427788
    .word 34714216, 7520705, -107099875, -75693799
    .word 277917280, 60209739, -857426995, -605994233
    .word -54260458, -34129539, -32509495, -107205616
    .word -434401828, -273236435, -260266584, -858273543
    .word 83180857, -108241964, -30601498, -28358813
    .word 665934599, -866570404, -244991420, -227036790
    .word -111305820, -128254768, -46380005, -99745342
    .word -891099217, -1026790184, -371311996, -798547607
    .word -56561842, -27273509, -27909770, -7035101
    .word -452826394, -218347994, -223441813, -56322059
    .word 131613045, 7106802, -105272011, 103948789
    .word 1053676091, 56896088, -842793365, 832199830
    .word -38984848, -107303956, 97690615, 9888369
    .word -312107377, -859060840, 782097743, 79164934
    .word -17930061, -7684734, -22603673, -88002766
    .word -143545623, -61522933, -180961924, -704538145
    .word 123690118, 60106235, 36869878, 75048436
    .word 990246218, 481202321, 295175216, 600827545
    .word -124852217, 122911048, -116024817, 7878366
    .word -999549824, 984009090, -928878864, 63073124
    .word -78140656, -29476638, 28679382, -116185321
    .word -625583437, -235985944, 229603222, -930163837
    .word 108459410, 117687682, 280303, 58843299
    .word 868311247, 942191534, 2244068, 471091428
    .word -96904491, -69224986, -37285314, 120440370
    .word -775804141, -554205798, -298501140, 964229179
    .word 33973545, -98191228, 4000073, 39719119
    .word 271987569, -786105582, 32024039, 317985851
    .word -35371113, 115044689, 131576370, 18101932
    .word -283176307, 921032093, 1053382476, 144921599
    .word -5867666, 59355881, -76276687, 129954904
    .word -46975734, 475195090, -610660755, 1040401241
    .word 61413098, 99399502, 17974967, 12961459
    .word 491664888, 795778859, 143905135, 103767673
    .word -24936990, -53252522, -112014760, -87085736
    .word -199642142, -426332430, -896774894, -697196527
    .word 82259678, 125207380, 129126155, -64433242
    .word 658559765, 1002393211, 1033766389, -515843749
    .word -60560977, 58247139, 80518228, 38036311
    .word -484842924, 466318652, 644617954, 304513519
    .word -6906737, 19876764, -127774632, 30729474
    .word -55294395, 159130662, -1022946280, 246015979
    .word 33713482, -113488308, -73893407, -43634772
    .word 269905540, -908571919, -591580540, -349334035
    .word -98467925, -120066885, -45657776, -33641356
    .word -788320780, -961239109, -365529929, -269328109
    .word 50295188, -114049434, -77603679, -89043839
    .word 402656417, -913064217, -621284472, -712872833
    .word -95584845, 103510496, 9543039, -28581327
    .word -765239235, 828690916, 76400269, -228818207
    .word -6797791, 75638148, 46604072, 107491498
    .word -54422188, 605548699, 373105845, 860562275
    .word 80515247, -92600743, 89970380, 76485970
    .word 644594088, -741348921, 720290594, 612336246
    .word -48380745, -12355590, 71166630, -131237468
    .word -387329647, -98917169, 569750335, -1050669273
    .word 70657711, -68746301, -27754448, 25934480
    .word 565675999, -550373512, -222198326, 207627910
    .word 30970940, -25972478, -102184783, 126726593
    .word 247949122, -207932117, -818077439, 1014555823
    .word 68565592, -56146266, 102259006, 76390779
    .word 548926780, -449499349, 818671658, 611574160
    .word 3633928, 69802600, -104004075, 19830519
    .word 29092732, 558830097, -832642442, 158760431
    .word -34172914, -121446269, 116740992, -65143703
    .word -273583690, -972282269, 934612463, -521531603
    .word -69000614, -51443400, 79796610, -86898994
    .word -552409507, -411848846, 638840779, -695701496
    .word 10858468, -77157863, 36171865, -66217246
    .word 86931414, -617715330, 289587019, -530126242
    .word -63557131, 110195071, 105803468, 27376993
    .word -508829724, 882206712, 847048137, 219176473
    .word 126393206, -60770767, -107673961, -91913037
    .word 1011886772, -486522474, -862023049, -735843241
    .word 15085836, 27827701, 90330712, -94090181
    .word 120775146, 222784780, 723175363, -753273159
    .word -24684128, -63856509, -47518942, 54232162
    .word -197617763, -511226504, -380430170, 434175294
    .word 42922025, 17788208, -115757316, -129310100
    .word 343627879, 142409968, -926737287, -1035239028
    .word 18668997, -109391810, -121254563, 69689270
    .word 149461444, -875775914, -970747497, 557922793
    .word -128837141, -103683814, 116672775, 103853865
    .word -1031452583, -830078477, 934066327, 831439882
    .word 43194919, -129417015, -4628868, -55491678
    .word 345812631, -1036094975, -37058086, -444258807
    .word -78088128, 9740240, -116817806, -72979607
    .word -625162905, 77979033, -935227426, -584264782
    .word -5320944, 50289814, 36181002, -133822573
    .word -42598752, 402613393, 289660168, -1071365271
    .word -29053634, -112284148, 57089553, 111175019
    .word -232599432, -898931578, 457051177, 890052042
    .word 17556350, -32734151, -118383974, -91934513
    .word 140553744, -262065149, -947765953, -736015175
    .word 57136779, -31711367, -28076412, 111641318
    .word 457429261, -253876880, -224775926, 893785168
    .word 12287829, -75276150, -8403776, 48271167
    .word 98374683, -602650592, -67279485, 386452381
    .word -18008862, 68695464, 67614240, -86136915
    .word -144176493, 549966517, 541310386, -689600396
    .word -101852312, 15496075, -82539638, -17767129
    .word -815415721, 124059463, -660801087, -142241212
    .word 2752907, 61629777, 44967152, -46400075
    .word 22039398, 493399591, 360000887, -371472673
    .word -26605439, 91485964, 67499548, 14727778
    .word -212999517, 732424153, 540392177, 117908582
    .word -55250148, 36369307, -38511921, -123156169
    .word -442325151, 291167713, -308321188, -985971495
    .word -91913168, 133241467, -27665242, 20205074
    .word -735844290, 1066713016, -221484155, 161759067
    .word 80443134, -49791093, 30975027, -11661815
    .word 644016762, -398620701, 247981842, -93362901
    .word -6031393, 92098917, -24694287, -27934678
    .word -48286510, 737331371, -197699094, -223641223
    .word -20769484, 29054944, 13806275, 129206098
    .word -166277657, 232609920, 110531155, 1034406402
    .word 24292400, 114782443, -87381496, 55909849
    .word 194481642, 918932587, -699564342, 447606627
    .word -58259282, -459157, 20887735, 18542437
    .word -466415867, -3675948, 167224358, 148448222
    .word -129604674, -24738593, -51562949, -82634879
    .word -1037597347, -198053802, -412805939, -661563573
    .word 68962429, -64500136, -119729231, 98886573
    .word 552103803, -516379294, -958535897, 791672419
    .word -28640274, 51833340, 107131780, 109968917
    .word -229290128, 414970652, 857682422, 880396154
    .word -45426582, -66339494, -104780187, -115701444
    .word -363679021, -531104943, -838855889, -926289984
    .word -31706541, -51620676, -75637651, -2265295
    .word -253838244, -413268093, -605544720, -18135643
    .word 11380972, -76371261, -15406360, 115983194
    .word 91114510, -611417902, -123341217, 928545636
    .word 102450150, 48496084, 116554065, 54466763
    .word 820201931, 388253036, 933115951, 436053477
    .word -41522456, 121993693, 117670384, 71161878
    .word -332423121, 976664871, 942053049, 569712292
    .word -30203570, -49942973, 51242278, -51122379
    .word -241805663, -399836632, 410238690, -409278795
    .word -20183790, 15457352, 49990984, -26571457
    .word -161588670, 123749452, 400221001, -212727461
    .word -94259382, 66040708, 8659331, 93776145
    .word -754627759, 528712903, 69325423, 750759030
    .word 40994991, -312111, 10959597, 123095989
    .word 328200308, -2498718, 87741039, 985489703
    .word 44036641, -132558176, 23988789, 79351232
    .word 352551343, -1061242681, 192050974, 635275143
    .word -92533149, -52046225, -59714453, 71702689
    .word -740807773, -416674980, -478065768, 574041951
    .word -34072545, -56601823, 74805955, -67116803
    .word -272780149, -453146477, 598886275, -537327973
    .word 71697029, 75349761, 111271018, -112797112
    .word 573996638, 603239912, 890820597, -903038298
    .word 77818794, 35703334, 10290379, -57065332
    .word 623006653, 285836023, 82383371, -456857267
    .word 115469997, 86607281, -54260458, -32509495
    .word 924437050, 693366082, -434401828, -260266584
    .word -3270428, -63837158, 47870358, 132782919
    .word -26182601, -511071582, 383243559, 1063041943
    .word 20856539, 90671855, -57641592, -60858987
    .word 166974607, 725906507, -461470726, -487228751
    .word -56561842, -27909770, -17930061, -22603673
    .word -452826394, -223441813, -143545623, -180961924
    .word 21397169, 31255827, -99590441, -119134108
    .word 171302817, 250229889, -797307490, -953771424
    .word 106915679, 69843175, 51369577, 51549829
    .word 855952347, 559154935, 411257829, 412700902
    .word -78140656, 28679382, 33973545, 4000073
    .word -625583437, 229603222, 271987569, 32024039
    .word 65090038, -73828526, 39784859, 115682216
    .word 521101969, -591061112, 318512156, 926136047
    .word 26676064, 73678805, 11345311, -38760934
    .word 213564931, 589862466, 90829013, -310314752
    .word 61413098, 17974967, -60560977, 80518228
    .word 491664888, 143905135, -484842924, 644617954
    .word 131619706, 90309070, -75380099, -86307239
    .word 1053729419, 723002100, -603482794, -690963987
    .word 53025163, 98800497, -105652110, 185893
    .word 424512224, 790983307, -845836386, 1488234
    .word -98467925, -45657776, -6797791, 46604072
    .word -788320780, -365529929, -54422188, 373105845
    .word -7637510, 30791892, -130648283, -83173430
    .word -61144864, 246515689, -1045952338, -665875139
    .word -5209716, 118414432, -126336372, 57222744
    .word -41708276, 948009796, -1011431767, 458117486
    .word 70657711, -27754448, 3633928, -104004075
    .word 565675999, -222198326, 29092732, -832642442
    .word -102778035, 43773704, 109556694, 13660089
    .word -822826933, 350446305, 877095953, 109360810
    .word -1666775, 125730673, 60678143, -40405611
    .word -13343973, 1006582623, 485780939, -323481812
    .word 10858468, 36171865, 15085836, 90330712
    .word 86931414, 289587019, 120775146, 723175363
    .word -82332204, 102958041, -128373945, 103948564
    .word -659140398, 824268037, -1027744299, 832198029
    .word 15604219, -44183936, -49464749, 20352960
    .word 124925250, -353730567, -396008035, 162943022
    .word 18668997, -121254563, -78088128, -116817806
    .word 149461444, -970747497, -625162905, -935227426
    .word -41818375, -126379268, -101201243, 62244725
    .word -334792208, -1011775187, -810203352, 498322781
    .word -133598876, -12940676, 71001408, -42462895
    .word -1069574384, -103601287, 568427591, -339952147
    .word 17556350, -118383974, -18008862, 67614240
    .word 140553744, -947765953, -144176493, 541310386
    .word -71410868, 39196727, 6229225, -132102245
    .word -571705672, 313803651, 49870326, -1057592560
    .word 41741428, -20975177, 9514119, -115128507
    .word 334176181, -167924407, 76168739, -921703128
    .word -26605439, 67499548, 80443134, 30975027
    .word -212999517, 540392177, 644016762, 247981842
    .word 126813619, 96036932, 75739539, -73474791
    .word 1015252541, 768858582, 606360421, -588229158
    .word -55618382, 1359702, 77795029, 27469090
    .word -445273182, 10885589, 622816394, 219913789
    .word 24292400, -87381496, 68962429, -119729231
    .word 194481642, -699564342, 552103803, -958535897
    .word 17083673, 97034416, -66747065, -52863676
    .word 136769557, 776844303, -534367901, -423219382
    .word -133069268, 5960833, -21510244, -80818919
    .word -1065334414, 47721616, -172208080, -647025245
    .word -31706541, -75637651, -41522456, 117670384
    .word -253838244, -605544720, -332423121, 942053049
    .word 129033063, 112202741, 5926701, 133453537
    .word 1033021107, 898279844, 47448360, 1068410819
    .word 51025514, -109391796, -63335404, 60213517
    .word 408503307, -875775802, -507054608, 482061206
    .word -94259382, 8659331, -92533149, -59714453
    .word -754627759, 69325423, -740807773, -478065768
    .word -47474119, -9363476, -106874234, -108871221
    .word -380071323, -74962712, -855620544, -871608150
    .word 116239270, 116902718, -70258918, -86238288
    .word 930595745, 935907219, -562483317, -690411974
    .word 77818794, 10290379, 20856539, -57641592
    .word 623006653, 82383371, 166974607, -461470726
    .word -72022934, 46218966, 115891776, -2551030
    .word -576605789, 370022739, 927813756, -20423198
    .word 91301243, -98528171, -92226001, -41090307
    .word 730945302, -788803102, -738348788, -328963395
    .word 106915679, 51369577, 26676064, 11345311
    .word 855952347, 411257829, 213564931, 90829013
    .word -118064278, -15601328, 67861489, 104513122
    .word -945206510, -124902105, 543289827, 836717803
    .word -64505224, -131616716, 55540912, -70698063
    .word -516420027, -1053705481, 444652968, -565999052
    .word 53025163, -105652110, -5209716, -126336372
    .word 424512224, -845836386, -41708276, -1011431767
    .word -127572623, -1173884, -29247516, 7588880
    .word -1021329024, -9397955, -234151625, 60755538
    .word 50385481, -20780646, 64658589, 58001002
    .word 403379290, -166367018, 517647847, 464348113
    .word -1666775, 60678143, 15604219, -49464749
    .word -13343973, 485780939, 124925250, -396008035
    .word 115288331, 51974741, -76299803, 28499309
    .word 922982657, 416102689, -610845819, 228161582
    .word 83523158, -77164331, 101405307, 19759056
    .word 668675014, -617767112, 811837060, 158188308
    .word -133598876, 71001408, 41741428, 9514119
    .word -1069574384, 568427591, 334176181, 76168739
    .word -98010531, -64042, -80352293, -108538279
    .word -784658946, -512712, -643289501, -868942661
    .word 95842375, -125288919, 39232376, 130165763
    .word 767300985, -1003046001, 314089053, 1042089349
    .word -55618382, 77795029, -133069268, -21510244
    .word -445273182, 622816394, -1065334414, -172208080
    .word 45063799, 18555317, 77978256, 105548983
    .word 360774630, 148551338, 624283284, 845010765
    .word 14862254, -23544507, 132748965, -83554039
    .word 118985179, -188494113, 1062770112, -668922243
    .word 51025514, -63335404, 116239270, -70258918
    .word 408503307, -507054608, 930595745, -562483317
    .word -87872672, -70583332, -99892079, -20106535
    .word -703496630, -565080531, -799722363, -160970177
    .word -55876804, 11564495, 96282750, 36719692
    .word -447342073, 92583770, 770826567, 293972847
    .word 91301243, -92226001, -64505224, 55540912
    .word 730945302, -738348788, -516420027, 444652968
    .word 95839050, -66788458, 9693497, 114490766
    .word 767274366, -534699287, 77604815, 916597461
    .word 123518227, 64341812, 121183688, 33749674
    .word 988870082, 515111773, 970180082, 270195288
    .word 50385481, 64658589, 83523158, 101405307
    .word 403379290, 517647847, 668675014, 811837060
    .word 46464384, -83487598, -71299910, -28321517
    .word 371987522, -668390325, -570817357, -226738203
    .word -99785705, 107905517, -14274391, -117681471
    .word -798870747, 863876855, -114278828, -942141810
    .word 95842375, 39232376, 14862254, 132748965
    .word 767300985, 314089053, 118985179, 1062770112
    .word 12349704, 102658859, 91532030, 81812858
    .word 98870046, 821872827, 732792951, 654982585
    .word -89315462, -46428278, 47959766, 43068182
    .word -715047410, -371698463, 383959347, 344797992
    .word -55876804, 96282750, 123518227, 121183688
    .word -447342073, 770826567, 988870082, 970180082
    .word -48854145, -18870127, -58438625, -11352094
    .word -391119623, -151071664, -467851663, -90883317
    .word 128511027, 73666588, 69947790, 48902343
    .word 1028841758, 589764658, 559992469, 391505490
    .word -99785705, -14274391, -89315462, 47959766
    .word -798870747, -114278828, -715047410, 383959347
    .word 7888119, 112036157, -98588829, -44470624
    .word 63151205, 896946196, -789288721, -356025752
    .word -75077752, -106970867, -115907454, 16848738
    .word -601062245, -856394175, -927939272, 134888699
    .word 128511027, 69947790, -75077752, -115907454
    .word 1028841758, 559992469, -601062245, -927939272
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
.Lwntt_i3_pair2048:
    .word 48519336, -35686286, -31296939, 71211369
    .word 388439188, -285699540, -250559026, 570108510
    .word -2749822, 11708809, 20513649, -121622274
    .word -22014700, 93739128, 164229477, -973691341
    .word 1, 115907454, 75077752, -69947790
    .word 8, 927939272, 601062245, -559992469
    .word -56879282, -58225107, 91732377, 26222589
    .word -455367776, -466142267, 734396902, 209934472
    .word 112450404, 43568813, 86251742, 49165271
    .word 900262601, 348805976, 690519685, 393610455
    .word -128511027, -47959766, 89315462, 14274391
    .word -1028841758, -383959347, 715047410, 114278828
    .word 17639463, 52889628, 37622359, -97240894
    .word 141219135, 423427150, 301199476, -778497338
    .word 29554161, -31619537, 116595406, 121109279
    .word 236606583, -253141702, 933446921, 969584373
    .word 99785705, -121183688, -123518227, -96282750
    .word 798870747, -970180082, -988870082, -770826567
    .word 87008410, 4295559, 116888393, 59447020
    .word 696577466, 34389660, 935792535, 475924736
    .word 13707428, -18753411, -107156534, -21896544
    .word 109739799, -150137251, -857880599, -175300745
    .word 55876804, -132748965, -14862254, -39232376
    .word 447342073, -1062770112, -118985179, -314089053
    .word 84410277, 27539158, 39595294, -62784599
    .word 675777167, 220474744, 316994525, -502644938
    .word 126018097, 50842159, -87286862, 63029007
    .word 1008883701, 407035392, -698806715, 504601635
    .word -95842375, -101405307, -83523158, -64658589
    .word -767300985, -811837060, -668675014, -517647847
    .word 49171816, 730890, 3201921, -130714818
    .word 393662854, 5851406, 25634143, -1046485009
    .word -12719072, 3443452, 96564332, 50743242
    .word -101827156, 27567807, 773080874, 406243476
    .word -50385481, -55540912, 64505224, 92226001
    .word -403379290, -444652968, 516420027, 738348788
    .word 91424751, -43180650, 56676282, 38475508
    .word 731934090, -345698396, 453742585, 308029671
    .word -28638953, -89714353, -32093608, -1777718
    .word -229279553, -718240877, -256937049, -14232168
    .word -91301243, 70258918, -116239270, 63335404
    .word -730945302, 562483317, -930595745, 507054608
    .word 70462205, -104441643, -6372981, -128823269
    .word 564110805, -836145552, -51021217, -1031341525
    .word -49776003, 123415566, -127325691, -3510704
    .word -398499893, 988048192, -1019352120, -28106218
    .word -51025514, 21510244, 133069268, -77795029
    .word -408503307, 172208080, 1065334414, -622816394
    .word -127963023, 98773144, 82213095, 127844984
    .word -1024454513, 790764322, 658186828, 1023509509
    .word -26134532, -37887710, -78417200, 20591576
    .word -209229499, -303323840, -627797410, 164853350
    .word 55618382, -9514119, -41741428, -71001408
    .word 445273182, -76168739, -334176181, -568427591
    .word -13414848, 108556293, -54675820, -14260218
    .word -107397444, 869086879, -437727159, -114165361
    .word -64062545, 25855885, -96388851, 112696307
    .word -512876000, 206998690, -771675998, 902231267
    .word 133598876, 49464749, -15604219, -60678143
    .word 1069574384, 396008035, -124925250, -485780939
    .word 43317453, -38151439, 45873117, 94648801
    .word 346793622, -305435218, 367253919, 757745394
    .word 105610053, 89773360, -68215164, 66982943
    .word 845499683, 718713279, -546121301, 536256308
    .word 1666775, 126336372, 5209716, 105652110
    .word 13343973, 1011431767, 41708276, 845836386
    .word 100620289, -103962388, -54231724, 51281789
    .word 805552313, -832308702, -434171787, 410555010
    .word -116869596, 24905463, -7929017, -14564263
    .word -935642049, 199389741, -63478629, -116599504
    .word -53025163, -11345311, -26676064, -51369577
    .word -424512224, -90829013, -213564931, -411257829
    .word 117841333, -72396956, -45466542, -86575389
    .word 943421643, -579600158, -363998935, -693110759
    .word -7675539, 99978751, 49057352, -62646988
    .word -61449319, 800416247, 392746471, -501543243
    .word -106915679, 57641592, -20856539, -10290379
    .word -855952347, 461470726, -166974607, -82383371
    .word -33219106, 73713751, 14951471, -121421436
    .word -265947633, 590142239, 119699438, -972083460
    .word 134097654, 122944046, -40374764, -93692430
    .word 1073567532, 984273268, -323234855, -750088819
    .word -77818794, 59714453, 92533149, -8659331
    .word -623006653, 478065768, 740807773, -69325423
    .word 78688095, 92782498, 115344180, 4302610
    .word 629966159, 742804027, 923429777, 34446109
    .word -100892959, 122586025, 6416422, -41624117
    .word -807735272, 981407000, 51369000, -333237005
    .word 94259382, -117670384, 41522456, 75637651
    .word 754627759, -942053049, 332423121, 605544720
    .word -121991987, -867729, 48350106, -102719416
    .word -976651213, -6946920, 387084356, -822357638
    .word -116001191, 121078976, 122485395, -42843167
    .word -928689717, 969341772, 980601370, -342996553
    .word 31706541, 119729231, -68962429, 87381496
    .word 253838244, 958535897, -552103803, 699564342
    .word -83904234, 26591422, -63528508, -19688565
    .word -671725856, 212887299, -508600572, -157623967
    .word 21150930, 98901818, -5922699, 55337731
    .word 169331461, 791794469, -47416321, 443026329
    .word -24292400, -30975027, -80443134, -67499548
    .word -194481642, -247981842, -644016762, -540392177
    .word -24172293, -45836295, -62421700, -104675540
    .word -193520082, -366959128, -499739618, -838018100
    .word -52372076, 41070406, 100399689, 10148668
    .word -419283699, 328804070, 803786220, 81248852
    .word 26605439, -67614240, 18008862, 118383974
    .word 212999517, -541310386, 144176493, 947765953
    .word -102270503, 97638074, -45962398, -105936615
    .word -818763701, 781677107, -367968691, -848114094
    .word 93219103, 54284666, 105242789, 22678611
    .word 746299427, 434595634, 842559418, 181561867
    .word -17556350, 116817806, 78088128, 121254563
    .word -140553744, 935227426, 625162905, 970747497
    .word -47465292, 13965557, 58053073, -124941579
    .word -380000655, 111806345, 464764986, -1000265244
    .word -2781267, 48548444, -128136018, -105368629
    .word -22266444, 388672223, -1025839487, -843566876
    .word -18668997, -90330712, -15085836, -36171865
    .word -149461444, -723175363, -120775146, -289587019
    .word 22154088, -117537296, -10058997, 53032116
    .word 177362608, -940987564, -80530958, 424567889
    .word 62648813, -35576869, 35946492, -15675033
    .word 501557854, -284823562, 287782713, -125492177
    .word -10858468, 104004075, -3633928, 27754448
    .word -86931414, 832642442, -29092732, 222198326
    .word 32340765, 126370577, 15788779, 49485566
    .word 258915755, 1011705608, 126402812, 396174694
    .word 40537991, -90585148, -95610651, -60276173
    .word 324541628, -725212343, -765445834, -482562822
    .word -70657711, -46604072, 6797791, 45657776
    .word -565675999, -373105845, 54422188, 365529929
    .word -107819367, 21418944, -65980448, 73350967
    .word -863187150, 171477145, -528230470, 587237840
    .word -50246132, 110551798, 66451697, 113884520
    .word -402263681, 885062620, 532003225, 911743938
    .word 98467925, -80518228, 60560977, -17974967
    .word 788320780, -644617954, 484842924, -143905135
    .word 108865900, -101005283, -53085407, 58328390
    .word 871565550, -808634523, -424994530, 466969137
    .word -45658875, -111784404, -67306596, -34330660
    .word -365538727, -894930695, -538847430, -274846583
    .word -61413098, -4000073, -33973545, -28679382
    .word -491664888, -32024039, -271987569, -229603222
    .word 53713081, 11756872, 32704286, -46076704
    .word 430019602, 94123914, 261826054, -368883809
    .word -80604577, -114086553, 95749419, -35590727
    .word -645309252, -913361386, 766556792, -284934507
    .word 78140656, 22603673, 17930061, 27909770
    .word 625583437, 180961924, 143545623, 223441813
    .word 119212242, -111672408, 1735071, -13970982
    .word 954396954, -894034071, 13890742, -111849777
    .word -110279783, -46944753, -73857321, -19577093
    .word -882884905, -375833291, -591291641, -156731537
    .word 56561842, 32509495, 54260458, -86607281
    .word 452826394, 260266584, 434401828, -693366082
    .word -123096932, 78865685, 129761673, 7305478
    .word -985497252, 631387920, 1038854260, 58486661
    .word 21726069, 129236210, -95728922, -89593396
    .word 173935946, 1034647475, -766392696, -717272511
    .word -115469997, 67116803, -74805955, 56601823
    .word -924437050, 537327973, -598886275, 453146477
    .word 17048111, 123996148, -66985875, -106817653
    .word 136484852, 992696253, -536279781, -855167564
    .word 73878828, 44453926, 56263352, 76831335
    .word 591463823, 355892070, 450436724, 615101191
    .word 34072545, -123095989, -10959597, 312111
    .word 272780149, -985489703, -87741039, 2498718
    .word -6938908, -59438546, 110690428, -118439000
    .word -55551951, -475856894, 886172473, -948206484
    .word -4929794, 111429424, 110705683, 95119001
    .word -39467259, 892088774, 886294602, 761509752
    .word -40994991, 51122379, -51242278, 49942973
    .word -328200308, 409278795, -410238690, 399836632
    .word 52460893, 9105219, -18604693, 69552940
    .word 419994756, 72895142, -148946635, 556831353
    .word -9820945, -115476012, -87383163, 36549544
    .word -78625146, -924485206, -699577687, 292610665
    .word 30203570, -115983194, 15406360, 76371261
    .word 241805663, -928545636, 123341217, 611417902
    .word -62067010, -90239889, 21874470, 13979801
    .word -496900019, -722448246, 175124024, 111920381
    .word -61462138, 46737481, -124333923, -74195408
    .word -492057496, 374173900, -995400433, -593998319
    .word -11380972, -109968917, -107131780, -51833340
    .word -91114510, -880396154, -857682422, -414970652
    .word -129839993, 118956451, 118521316, 89910078
    .word -1039481279, 952349126, 948865494, 719807824
    .word -490251, -36462868, -27458794, -1866174
    .word -3924883, -291916749, -219831360, -14940335
    .word 28640274, -18542437, -20887735, 459157
    .word 229290128, -148448222, -167224358, 3675948
    .word 41258164, -44203458, 75838581, 77207565
    .word 330307235, -353886857, 607153338, 618113237
    .word -12852519, 38951020, 51300281, -23718074
    .word -102895515, 311836555, 410703054, -189883666
    .word 58259282, 27934678, 24694287, -92098917
    .word 466415867, 223641223, 197699094, -737331371
    .word 14852034, 114927065, 7809680, -26001135
    .word 118903359, 920090411, 62523233, -208161541
    .word 59838902, 66533496, 115171020, -102185883
    .word 479062090, 532658096, 922043481, -818086245
    .word 6031393, 123156169, 38511921, -36369307
    .word 48286510, 985971495, 308321188, -291167713
    .word -35674925, 72728829, 111286522, 117154735
    .word -285608585, 582257088, 890944720, 937924833
    .word 46910949, -110718603, 48869420, 63009232
    .word 375562661, -886398038, 391241913, 504443319
    .word 55250148, 17767129, 82539638, -15496075
    .word 442325151, 142241212, 660801087, -124059463
    .word -99424455, 34869833, -127148863, -3257925
    .word -795978629, 279163128, -1017936459, -26082503
    .word 18424420, 34505307, 79232621, 90226657
    .word 147503394, 276244783, 634325560, 722342313
    .word 101852312, -111641318, 28076412, 31711367
    .word 815415721, -893785168, 224775926, 253876880
    .word 63166988, 7667233, 93198748, -67141215
    .word 505706292, 61382822, 746136468, -537523412
    .word 14143227, 88327453, -80504827, 8925781
    .word 113228747, 707137544, -644510667, 71458586
    .word -57136779, 133822573, -36181002, -50289814
    .word -457429261, 1071365271, -289660168, -402613393
    .word -30306426, -74581841, -53700474, 21371570
    .word -242629114, -597092049, -429918672, 171097875
    .word -34822528, 35218152, -64943014, -132189938
    .word -278784411, 281951723, -519924914, -1058294618
    .word 5320944, -103853865, -116672775, 103683814
    .word 42598752, -831439882, -934066327, 830078477
    .word 115557789, -77135799, 39347950, 12709209
    .word 925139901, -617538689, 315014322, 101748194
    .word 63030367, -126700587, -86862320, -76751555
    .word 504612523, -1014347623, -695407889, -614462483
    .word 128837141, -54232162, 47518942, 63856509
    .word 1031452583, -434175294, 380430170, 511226504
    .word -132426938, -57808696, -121011346, -124005783
    .word -1060192008, -462808537, -968800335, -992773389
    .word -42515507, -12590881, 6082642, 102676238
    .word -340373352, -100800876, 48696802, 822011960
    .word 24684128, -27376993, -105803468, -110195071
    .word 197617763, -219176473, -847048137, -882206712
    .word 120072860, 16826750, -83706779, 125473779
    .word 961286944, 134712666, -670145058, 1004525965
    .word 114955110, 121804408, 80174113, -20997126
    .word 920314935, 975149481, 641863016, -168100128
    .word 63557131, 65143703, -116740992, 121446269
    .word 508829724, 521531603, -934612463, 972282269
    .word 35965533, -18831887, -34879967, 4112942
    .word 287935153, -150765519, -279244260, 32927653
    .word -46680981, -117926825, 62086922, -103269917
    .word -373721568, -944106080, 497059431, -826764874
    .word 34172914, -126726593, 102184783, 25972478
    .word 273583690, -1014555823, 818077439, 207932117
    .word 15038860, 115494492, -120230237, 45991111
    .word 120399062, 924633154, -962546883, 368198563
    .word 292782, -94776006, -85306509, 112850452
    .word 2343973, -758763780, -682952279, 903465330
    .word -30970940, -76485970, -89970380, 92600743
    .word -247949122, -612336246, -720290594, 741348921
    .word -37232832, 58792451, 105717564, 82049539
    .word -298080976, 470684346, 846360402, 656877421
    .word 45427061, 59254847, 45791672, 30163727
    .word 363682856, 474386225, 366601882, 241486685
    .word -80515247, 89043839, 77603679, 114049434
    .word -644594088, 712872833, 621284472, 913064217
    .word -45897314, -128785895, -7879583, -33452410
    .word -367447637, -1031042314, -63082867, -267815433
    .word -120396733, 51590317, 11058440, 92177472
    .word -963879827, 413025043, 88532363, 737960271
    .word -50295188, -30729474, 127774632, -19876764
    .word -402656417, -246015979, 1022946280, -159130662
    .word -88647992, 37148843, 89934956, -132563662
    .word -709703736, 297408571, 720006994, -1061286602
    .word -109316028, 4527121, 123478342, 110318077
    .word -875169214, 36243513, 988550769, 883191481
    .word 6906737, 87085736, 112014760, 53252522
    .word 55294395, 697196527, 896774894, 426332430
    .word -66189596, 99446878, 114416234, -114456905
    .word -529904880, 796158145, 916000768, -916326374
    .word -44196374, 85666394, 86494912, 21725437
    .word -353830144, 685833469, 692466471, 173930886
    .word 24936990, -18101932, -131576370, -115044689
    .word 199642142, -144921599, -1053382476, -921032093
    .word 19220908, -61750216, 15510390, 128295034
    .word 153879968, -494363809, 124174067, 1027112548
    .word 48084666, -120034073, -98991392, 103015837
    .word 384959279, -960976421, -792511586, 824730744
    .word 35371113, -58843299, -280303, -117687682
    .word 283176307, -471091428, -2244068, -942191534
    .word 56070633, 117502812, 16593255, 21413097
    .word 448893842, 940711490, 132843337, 171430335
    .word 103267067, 3856547, -39444775, -62331977
    .word 826742057, 30874989, -315789490, -499021308
    .word -108459410, -75048436, -36869878, -60106235
    .word -868311247, -600827545, -295175216, -481202321
    .word 4933055, -66199997, -85036430, 26374586
    .word 39493366, -529988149, -680790063, 211151339
    .word -29842150, 110287858, -9518154, -127034639
    .word -238912184, 882949552, -76201043, -1017021997
    .word -123690118, -103948789, 105272011, -7106802
    .word -990246218, -832199830, 842793365, -56896088
    .word -63698920, -21188205, -9338377, 78715692
    .word -509964868, -169629880, -74761773, 630187096
    .word 80234338, 11322591, 100168642, -89898183
    .word 642345169, 90647120, 801936489, -719712595
    .word -131613045, 28358813, 30601498, 108241964
    .word -1053676091, 227036790, 244991420, 866570404
    .word -23914771, 65077893, 110785964, -78139719
    .word -191458396, 521004737, 886937321, -625575935
    .word -82576471, 15684928, 85763577, 5524154
    .word -661095967, 125571395, 686611503, 44225624
    .word -83180857, -35402525, -20204272, 13894887
    .word -665934599, -283427788, -161752647, 111240571
    .word -49178181, -54053120, -97311881, 51345125
    .word -393713811, -432741908, -779065650, 411062069
    .word 101841462, -66979517, 64445743, 80535421
    .word 815328858, -536228880, 515943831, 644755599
    .word -94983846, -97837916, -110396805, -30300775
    .word -760427719, -783277014, -883821767, -242583873
    .word 40312687, -118709844, -115482272, -32150940
    .word 322737875, -950374824, -924535322, -257396042
    .word 75851625, -10113576, 117529046, 64423715
    .word 607257767, -80967910, 940921516, 515767477
    .word -99947178, 26075223, -119788763, 42562577
    .word -800163478, 208754680, -959012502, 340750188
    .word 41974049, 93316395, 14473409, -56193452
    .word 336038513, 747078334, 115872139, -449877114
    .word -18030931, -36180305, 113916613, -2687925
    .word -144353175, -289654588, 912000870, -21519161
    .word 47827327, 16234804, 109222062, 86923890
    .word 382899058, 129973627, 874416935, 695900810
    .word 33168424, 49769198, -5741999, -682719
    .word 265541880, 398445413, -45969661, -5465755
    .word 38017735, 27938533, 114622558, -37992977
    .word 304364802, 223672085, 917652569, -304166593
    .word -30119358, -28976819, 42574134, 5461299
    .word -241131473, -231984462, 340842711, 43722415
    .word 66996955, 117039517, -66079784, -50828825
    .word 536368486, 937002414, -529025740, -406928642
    .word -57583742, -97083028, 100561986, -62655812
    .word -461007586, -777233484, 805085547, -501613887
    .word -62861847, -73734931, 123491764, -119672986
    .word -503263375, -590311803, 988658223, -958085607
    .word -57869017, 122953540, -131939332, 15917248
    .word -463291459, 984349275, -1056288301, 127431317
    .word -65199429, -117937662, -18795541, -29819048
    .word -521977738, -944192840, -150474538, -238727232
    .word 6726563, 44818786, 70042133, -107713434
    .word 53851946, 358813089, 560747766, -862339065
    .word -71763975, -68097129, 49019599, 33447747
    .word -574532598, -545176329, 392444225, 267778102
    .word 85312481, 124293436, 97657807, 94063408
    .word 683000090, 995076300, 781835086, 753058818
    .word -6729992, 38495666, -2358701, -115084511
    .word -53879398, 308191053, -18883439, -921350902
    .word 60330529, -12326110, 29171363, 96704031
    .word 482997988, -98681156, 233541954, 774199286
    .word 91426593, 37150438, 40082746, -76741493
    .word 731948837, 297421341, 320896999, -614381928
    .word -45387332, -14872489, 68405061, -12331710
    .word -363364791, -119067119, 547641591, -98725989
    .word 94793355, -111342492, 47156890, 115787140
    .word 758902674, -891392808, 377531631, 926976054
    .word -47564695, -54304185, -95554641, -93820771
    .word -380796462, -434751900, -764997426, -751116299
    .word -115262638, 51761540, -73547249, -36141659
    .word -922776963, 414395831, -588809247, -289345194
    .word -103186143, -13060992, -41819561, -31361843
    .word -826094190, -104564521, -334801703, -251078639
    .word 9628910, -102357645, -9094556, 80540229
    .word 77087740, -819461348, -72809775, 644794091
    .word 36239908, -56887308, 70834905, -91943235
    .word 290131762, -455432031, 567094590, -736085002
    .word 11915148, 112485356, -69248208, 72247503
    .word 95391050, 900542422, -554391711, 578403657
    .word 75251719, -127402966, -48654800, -11235423
    .word 602455001, -1019970773, -389523694, -89949264
    .word 14673942, -130102142, 119221994, -27283207
    .word 117477579, -1041580008, 954475027, -218425635
    .word -86407556, -33517702, -48366245, 30309112
    .word -691767111, -268338152, -387213562, 242650618
    .word 104974498, 26362021, 242189, -129636494
    .word 840411517, 211050745, 1938932, -1037852094
    .word 11321651, 130306600, -10584665, 37928749
    .word 90639594, 1043216871, -84739385, 303652393
    .word -117001795, -44181771, 18569913, 95908484
    .word -936700416, -353713234, 148668191, 767830245
    .word 46590107, 122793745, -101178035, -59648930
    .word 372994044, 983069978, -810017552, -477541200
    .word 25903813, 98588829, -7888119, 58438625
    .word 207382395, 789288721, -63151205, 467851663
    .word -105760338, 116321259, 79105985, -93031770
    .word -846702845, 931252138, 633311729, -744799665
    .word 39196285, 133282405, 64770216, 95951816
    .word 313800113, 1067040760, 518541517, 768177155
    .word 48854145, -91532030, -12349704, 71299910
    .word 391119623, -732792951, -98870046, 570817357
    .word -12384237, 55727390, 99295706, -24272934
    .word -99146513, 446145885, 794947882, -194325800
    .word -49128376, 113909311, -94834740, -24642778
    .word -393315079, 911942411, -759233997, -197286720
    .word -46464384, -9693497, -95839050, 99892079
    .word -371987522, -77604815, -767274366, 799722363
    .word 90240234, 66565598, 6503328, 17827946
    .word 722451008, 532915101, 52064757, 142728105
    .word 38195987, -91154039, 21007590, -25589658
    .word 305791864, -729766806, 168183901, -204867313
    .word 87872672, -77978256, -45063799, 80352293
    .word 703496630, -624283284, -360774630, 643289501
    .word 31938485, -90782164, -80401218, 26459631
    .word 255695156, -726789626, -643681188, 211832198
    .word -2549697, -79651511, 45278124, 85313958
    .word -20412527, -637679136, 362490487, 683011914
    .word 98010531, 76299803, -115288331, 29247516
    .word 784658946, 610845819, -922982657, 234151625
    .word -32690772, 87014173, 7481803, -91427064
    .word -261717863, 696623604, 59898295, -731952607
    .word -83318482, -111657146, 97351906, -69617189
    .word -667036406, -893911885, 779386085, -557345722
    .word 127572623, -67861489, 118064278, -115891776
    .word 1021329024, -543289827, 945206510, -927813756
    .word 119678539, 88231616, 122366748, 93471571
    .word 958130064, 706370286, 979651499, 748320652
    .word -35359792, -846219, 22680725, 54753518
    .word -283085673, -6774714, 181578792, 438349199
    .word 72022934, 106874234, 47474119, -5926701
    .word 576605789, 855620544, 380071323, -47448360
    .word 18766724, 47585304, -80266651, -102915067
    .word 150243833, 380961455, -642603863, -823923993
    .word -93401786, -117072887, 79839340, -44947424
    .word -747761962, -937269569, 639182869, -359842948
    .word -129033063, 66747065, -17083673, -75739539
    .word -1033021107, 534367901, -136769557, -606360421
    .word 1318843, 66081026, 47326451, -29335028
    .word 10558477, 529035683, 378889113, -234852234
    .word -105599130, -116688120, 37967926, -72628946
    .word -845412235, -934189177, 303966038, -581457438
    .word -126813619, -6229225, 71410868, 101201243
    .word -1015252541, -49870326, 571705672, 810203352
    .word -43366981, 31387864, -130647380, 105995871
    .word -347190136, 251286959, -1045945109, 848588490
    .word -83245550, -121649693, -87539201, 70970539
    .word -666452522, -973910854, -700826906, 568180458
    .word 41818375, 128373945, 82332204, -109556694
    .word 334792208, 1027744299, 659140398, -877095953
    .word 43642342, -57599978, 123640009, -77335423
    .word 349394639, -461137570, 989845052, -619136851
    .word -24375565, -42789591, -43109273, -40935877
    .word -195147450, -342567631, -345126961, -327727049
    .word 102778035, 130648283, 7637510, 75380099
    .word 822826933, 1045952338, 61144864, 603482794
    .word 4894851, 117987804, -126489754, -69763767
    .word 39187510, 944594270, -1012659722, -558519206
    .word -126000041, -88800721, 112776388, 83232745
    .word -1008739147, -710926463, 902872384, 666350007
    .word -131619706, -39784859, -65090038, 99590441
    .word -1053729419, -318512156, -521101969, 797307490
    .word -56123971, -39659518, 80617045, 75039936
    .word -449320859, -317508693, 645409069, 600759495
    .word -62533662, 58142248, 62879369, 21796021
    .word -500635971, 465478909, 503403654, 174495972
    .word -21397169, -47870358, 3270428, -111271018
    .word -171302817, -383243559, 26182601, -890820597
    .word 35707490, 64803255, 26108709, 39436006
    .word 285869296, 518806023, 209022764, 315719287
    .word -100420709, 75043412, -54436716, 64362161
    .word -803954503, 600787324, -435812925, 515274685
    .word -71697029, -23988789, -44036641, -49990984
    .word -573996638, -192050974, -352551343, -400221001
    .word 9309700, -5623115, -106565628, -89153688
    .word 74532189, -45017892, -853149886, -713752269
    .word 77797687, 13301881, 88195698, -119743961
    .word 622837674, 106493045, 706082732, -958653823
    .word 20183790, -116554065, -102450150, 104780187
    .word 161588670, -933115951, -820201931, 838855889
    .word 37760855, 97927358, 51839189, -58377528
    .word 302308256, 783993075, 415017478, -467362529
    .word -3524721, 92438894, 10037965, -33894029
    .word -28218436, 740053180, 80362579, -271350974
    .word 45426582, 51562949, 129604674, -13806275
    .word 363679021, 412805939, 1037597347, -110531155
    .word 74486749, 43249293, 41318072, -35610775
    .word 596330755, 346247942, 330786850, -285095009
    .word -43253581, 49820091, 71035220, 36845344
    .word -346282271, 398852855, 568698285, 294978800
    .word 20769484, 27665242, 91913168, -44967152
    .word 166277657, 221484155, 735844290, -360000887
    .word -39491250, -6433658, -56201182, -90167450
    .word -316161562, -51506989, -449938999, -721868309
    .word -40348118, -13331952, -132981061, -105940216
    .word -323021531, -106733790, -1064628241, -848142923
    .word -2752907, 8403776, -12287829, -57089553
    .word -22039398, 67279485, -98374683, -457051177
    .word 2905438, 89827558, 117163557, 133570104
    .word 23260540, 719147180, 937995461, 1069344039
    .word 2860372, 10872747, 46948170, -95166739
    .word 22899748, 87045730, 375860647, -761891935
    .word 29053634, 4628868, -43194919, 115757316
    .word 232599432, 37058086, -345812631, 926737287
    .word 43936633, -94430971, 50952038, -25233766
    .word 351750693, -756001477, 407915068, -202018090
    .word -113432562, -111824717, -24897270, 109225818
    .word -908125624, -895253436, -199324149, 874447005
    .word -42922025, 107673961, -126393206, -79796610
    .word -343627879, 862023049, -1011886772, -638840779
    .word -122383447, -118948310, 54193314, 116641003
    .word -979785188, -952283950, 433864282, 933811965
    .word 78809425, 83669187, -59637372, 42886855
    .word 630937510, 669844102, -477448668, 343346313
    .word 69000614, -102259006, -68565592, -71166630
    .word 552409507, -818671658, -548926780, -569750335
    .word 105266229, -64154381, -123361028, -51089528
    .word 842747075, -513611226, -987611569, -409015795
    .word -61415018, 121195961, 91932917, -83153927
    .word -491680260, 970278337, 736002398, -665719001
    .word 48380745, -9543039, 95584845, 73893407
    .word 387329647, -76400269, 765239235, 591580540
    .word 47521422, 76552077, -37703699, -126928576
    .word 380450025, 612865490, -301850673, -1016172871
    .word 129243377, 125086731, -116585931, 107452175
    .word 1034704853, 1001427312, -933371066, 860247461
    .word -33713482, -129126155, -82259678, 76276687
    .word -269905540, -1033766389, -658559765, 610660755
    .word 59747882, 117166523, 52639110, -56759221
    .word 478333396, 938019206, 421421537, -454406584
    .word 39571416, -106892135, 99429186, -79311158
    .word 316803361, -855763857, 796016505, -634954316
    .word 5867666, 37285314, 96904491, 116024817
    .word 46975734, 298501140, 775804141, 928878864
    .word 122841033, 93319800, 47634205, 29340539
    .word 983448560, 747105594, 381352950, 234896354
    .word -63132468, -84278361, -18558352, 125474721
    .word -505429930, -674721066, -148575635, 1004533507
    .word 124852217, -97690615, 38984848, 46380005
    .word 999549824, -782097743, 312107377, 371311996
    .word 613617, 57891661, 58105315, 23190243
    .word 4912534, 463472744, 465183229, 185657923
    .word -9453572, -7221762, -126130477, -87700810
    .word -75684008, -57816442, -1009783400, -702120726
    .word 111305820, 107099875, -34714216, -11396264
    .word 891099217, 857426995, -277917280, -91236936
    .word 35588630, 34555301, 13410909, 3626986
    .word 284917719, 276645028, 107365909, 29037155
    .word 86113782, -56805683, -40294242, -35675424
    .word 689415196, -454778552, -322590207, -285612580
    .word -44441293, -133841644, 121480377, 101457384
    .word -355790932, -1071517951, 972555333, 812253982
    .word 37735512, 59246884, 92867866, 68986934
    .word 302105363, 474322474, 743487472, 552299987
    .word -103394077, -55180489, 118223053, -9783843
    .word -827758882, -441767471, 946477641, -78328113
    .word 17186069, 39286469, 62895071, -122168466
    .word 137589325, 314522114, 503529362, -978064080
    .word -2826230, 111845562, -62392999, -45660131
    .word -22626412, 895420318, -499509842, -365548783
    .word 27403731, -94252023, 7647174, 81084550
    .word 219390534, -754568844, 61222232, 649151851
    .word -93316167, -72553087, -99328078, -121321310
    .word -747076508, -580850121, -795207048, -971281864
    .word 127600302, 6626187, -2076263, 41813759
    .word 1021550618, 53048350, -16622278, 334755253
    .word 39582131, -116374428, 101927926, -71073030
    .word 316889143, -931677802, 816021077, -569000987
    .word 88719717, 113794986, 123058121, 19777712
    .word 710277956, 911027141, 985186537, 158337665
    .word -119440166, -32168813, -52759104, 88021880
    .word -956221682, -257539130, -422382192, 704691169
    .word -53327939, 65827340, -49784096, -53321941
    .word -426936208, 527004708, -398564684, -426888189
    .word 18935704, -34727164, 15249499, -53585413
    .word 151596664, -278020940, 122085410, -428997510
    .word 130683190, 78106599, -125664028, -34655321
    .word 1046231799, 625310781, -1006049073, -277445774
    .word 133142889, -111971612, -69388483, 76471914
    .word 1065923814, -896429457, -555514733, 612223716
    .word -24210948, -71561223, 111572117, -61737868
    .word -193829548, -572909393, 893231155, -494264953
    .word 120914433, -52361135, -20882789, 10575831
    .word 968024463, -419196107, -167184761, 84668661
    .word 25075880, -90673067, 13661393, -133850889
    .word 200754076, -725916210, 109371249, -1071591965
    .word 31038762, -124116485, 35195957, -19330709
    .word 248492096, -993659654, 281774032, -154759020
    .word 52306328, -96690752, -117985191, 91908596
    .word 418757329, -774092976, -944573351, 735807687
    .word -99617116, -96968947, -88964707, -58457493
    .word -797521047, -776320167, -712239313, -468002718
    .word 90562610, 116228332, 105971967, -70309073
    .word 725031907, 930508177, 848397117, -562884851
    .word 94280548, 66118784, -133011974, 87491669
    .word 754797211, 529337969, -1064875726, 700446372
    .word 20082392, -39360320, -15405822, 93868863
    .word 160776892, -315113355, -123336910, 751501317
    .word 50219428, -51024702, -13473107, -62253680
    .word 402049893, -408496806, -107863857, -498394473
    .word 90279812, 68991648, -29077858, 97048305
    .word 722767864, 552337726, -232793366, 776955496
    .word 50426023, 52114344, -100854651, 63801415
    .word 403703864, 417220332, -807428583, 510785429
    .word -8764521, 49576719, -58211006, 57924486
    .word -70167560, 396904452, -466029376, 463735536
    .word -90762081, 63820966, 19126691, -61710452
    .word -726628844, 510941951, 153125680, -494045464
    .word 31496757, -86547254, -94416553, -117994101
    .word 252158742, -692885514, -755886049, -944644683
    .word -14466423, -116779911, 91967676, 8924983
    .word -115816210, -934924043, 736280673, 71452197
    .word 102937360, -75846477, -86041421, 10843970
    .word 824102468, -607216552, -688835884, 86815345
    .word 408736, 78434058, 8324311, -88092888
    .word 3272285, 627932373, 66643299, -705259649
    .word 83472765, 41266142, -102044759, 7807673
    .word 668271574, 330371106, -816956426, 62507165
    .word -72757396, -13883182, -105041097, 39634674
    .word -582485791, -111146862, -840944699, 317309795
    .word -80761826, -61996364, 57827225, -107473669
    .word -646568166, -496334436, 462956878, -860419539
    .word -98853020, -87767453, -3127952, 16948437
    .word -791403799, -702654261, -25041957, 135686876
    .word 56825387, 132455752, 90588654, 36482003
    .word 454936300, 1060422689, 725240411, 292069941
    .word -15242994, -73733478, 12169144, 83025254
    .word -122033331, -590300171, 97424507, 664688862
    .word 20670559, 20617646, 22547680, 50809794
    .word 165485677, 165062062, 180513651, 406776282
    .word 49953662, 92194932, -30264155, -113441744
    .word 399922206, 738100054, -242290698, -908199134
    .word -57956321, 63327976, -5724823, 35111464
    .word -463990403, 506995140, -45832152, 281097593
    .word 38583562, 87733063, -24918968, 126320757
    .word 308894736, 702378939, -199497860, 1011306755
    .word 87710575, 84612934, -74848787, 88732491
    .word 702198903, 677399612, -599229182, 710380223
    .word 24689581, 12535459, 45241425, 126602875
    .word 197661419, 100357175, 362196679, 1013565354
    .word -82170291, -29675240, -86877441, -6488075
    .word -657844145, -237575925, -695528946, -51942644
    .word 73149387, 37165902, -48879307, -55861855
    .word 585624018, 297545143, -391321067, -447222394
    .word -39305386, 108288785, -99850663, 79568758
    .word -314673561, 866945246, -799390792, 637016627
    .word -57796382, 129706093, -95047625, 103331858
    .word -462709953, 1038409294, -760938325, 827260765
    .word -79059190, 10314271, 112167387, 40832686
    .word -632937095, 82574647, 897996805, 326900916
    .word -67199512, -90092278, 73417480, -117572421
    .word -537990130, -721266493, 587770334, -941268770
    .word 105590735, 89499916, -101426189, 124395790
    .word 845345026, 716524123, -812004239, 995895732
    .word 39903781, -15246932, 21601063, 111136290
    .word 319464229, -122064859, 172935165, 889741983
    .word 66962359, 132960488, -97804667, 76456096
    .word 536091515, 1064463536, -783010827, 612097079
    .word 17796552, 38832494, 50279506, -43523330
    .word 142476769, 310887652, 402530869, -348441845
    .word -33256062, -114932099, 45261128, -32625726
    .word -266243498, -920130712, 362354419, -261197114
    .word -91002342, -102247524, -853321, 47891347
    .word -728552341, -818579735, -6831572, 383411594
    .word 71465614, 112465983, 24546140, -123767920
    .word 572143961, 900387324, 196513050, -990869091
    .word -100299610, -65594156, 88083607, 70650237
    .word -802985001, -525137869, 705185347, 565616164
    .word 105042791, 120159997, -60435779, 14969871
    .word 840958261, 961984551, -483840606, 119846746
    .word -13820366, 75186731, 41082266, -51548017
    .word -110643966, 601934716, 328899020, -412686395
    .word -37299720, -102463703, -72851790, 17755869
    .word -298616472, -820310434, -583241497, 142151066
    .word -54091192, 8753296, 20061336, 115908630
    .word -433046707, 70077694, 160608320, 927948686
    .word -76555294, 104649168, 40908242, 26405340
    .word -612891245, 837806969, 327505807, 211397551
    .word 121157888, -53392017, 37893679, 97868453
    .word 969973530, -427449208, 303371627, 783521489
    .word -125709044, 116908364, -55182932, -29092759
    .word -1006409465, 935952421, -441787029, -232912661
    .word -29412250, 19888508, -101925636, -75062911
    .word -235470463, 159224683, -816002743, -600943430
    .word 43009779, -103531801, -113870876, 42171196
    .word 344330426, -828861481, -911634706, 337616845
    .word 88530579, -37785424, -33827443, 109783318
    .word 708763743, -302504952, -270817896, 878910274
    .word 36733967, 93249713, 37154006, 124988070
    .word 294087131, 746544487, 297449906, 1000637445
    .word 16833076, 90238535, -8985383, -32945852
    .word 134763311, 722437406, -71935751, -263759999
    .word 95388707, 18788936, -3388797, -100371105
    .word 763668981, 150421660, -27130247, -803557380
    .word 120743649, 62832928, 58729809, 96480803
    .word 966657189, 503031854, 470182842, 772412153
    .word -127974314, -111708888, 108494252, -68916115
    .word -1024544907, -894326125, 868590187, -551733019
    .word -125741705, -12577966, -53662089, 6428379
    .word -1006670944, -100697481, -429611367, 51464726
    .word -117587162, -45589645, 108804838, -112010690
    .word -941386785, -364984481, 871076696, -896742310
    .word -81549840, -38878985, 30649614, -53485859
    .word -652876899, -311259852, 245376630, -428200494
    .word -54608784, 67532353, -59335186, 31738456
    .word -437190478, 540654809, -475029408, 254093751
    .word 126188716, 17464639, -67984579, -110786819
    .word 1010249653, 139819518, -544275269, -886944166
    .word -110849780, -72341714, -14645108, 11672849
    .word -887448223, -579157898, -117246738, 93451237
    .word -7467598, 24157082, -104349631, 128093383
    .word -59784571, 193398304, -835408917, 1025498157
    .word -71559708, 14918832, -52215564, 14482267
    .word -572897264, 119438135, -418030685, 115943055
    .word -50427762, 9806497, -14832256, 71622078
    .word -403717786, 78509478, -118745019, 573396590
    .word 107675637, -12634976, -70426978, -81717895
    .word 862036467, -101153895, -563828782, -654222324
    .word -76918016, 68878546, 101214325, -11081794
    .word -615795148, 551432247, 810308084, -88719332
    .word 40611978, 96006598, -46814083, 6020811
    .word 325133958, 768615732, -374787165, 48201792
    .word -53504439, -96034523, 56881587, 116517122
    .word -428349243, -768839296, 455386229, 932820190
    .word 4860571, -11942637, 30293624, 103787034
    .word 38913069, -95611123, 242526623, 830904842
    .word 37306000, -21504431, -28573276, 89210995
    .word 298666749, -172161542, -228753751, 714211061
    .word -90944511, 30123615, 22521292, -112473663
    .word -728089354, 241165554, 180302393, -900448809
    .word 107095923, 50981668, -46505174, 103210317
    .word 857395356, 408152282, -372314082, 826287724
    .word 71466979, 80160082, 65219783, -12026568
    .word 572154889, 641750686, 522140689, -96283063
    .word -55730060, 90946971, 99002500, -28080939
    .word -446167261, 728109048, 792600515, -224812169
    .word -34404097, 13609366, 129076844, -65048873
    .word -275434509, 108954728, 1033371612, -520772407
    .word 38437302, 20108633, -109471026, -48214219
    .word 307723798, 160986974, -876410107, -385996463
    .word 118495614, -69566981, 48532450, 38775158
    .word 948659728, -556943764, 388544177, 310428628
    .word -2711661, -93754267, 95398307, 53423951
    .word -21709188, -750583877, 763745837, 427704867
    .word -3164975, -48629650, 60385297, -42368334
    .word -25338358, -389322347, 483436454, -339195105
    .word -130502466, -2019063, 76184616, -4463250
    .word -1044784947, -16164343, 609923647, -35732171
    .word 131129081, 117631807, -130001433, 93014947
    .word 1049801542, 941744207, -1040773746, 744664982
    .word -91988399, 72446878, 119798570, -29956651
    .word -736446579, 579999826, 959091016, -239828863
    .word -94960952, -109317194, 68719652, -100471975
    .word -760244433, -875178549, 550160163, -804364931
    .word 129606198, 127990979, -98724991, -81943665
    .word 1037609548, 1024678325, -790378816, -656029808
    .word 133835588, 124623365, -75953968, 121185338
    .word 1071469468, 997717667, -608077111, 970193291
    .word 113351940, 129248417, -29076505, 101007956
    .word 907480175, 1034745202, -232782534, 808655922
    .word 55467790, 93555241, 116914738, 35228891
    .word 444067563, 748990502, 936003450, 282037698
    .word -107474441, 116517990, 37487600, 48225312
    .word -860425719, 932827140, 300120614, 386085272
    .word 80535365, -53574443, -63198624, 28415172
    .word 644755150, -428909685, -505959566, 227487992
    .word -30300792, 75536896, 90947684, -3631729
    .word -242584009, 604738089, 728114756, -29075127
    .word 62592094, -127025234, -121225642, -1754875
    .word 501103769, -1016946702, -970515960, -14049290
    .word -116347662, 38111787, 125552049, -52576043
    .word -931463517, 305117770, 1005152584, -420916631
    .word 81339244, 58426802, 107305044, -133442585
    .word 651190896, 467757010, 859069550, -1068323139
.Lwntt_bottom3:
    .word -25903813, -207382395
    .word 25903813, 207382395
.Lwntt_constants4:
    .word 268189697, 268189697, 268189697, 268189697
    .word 245761, 245761, 245761, 245761
    .word -132779056, -132779056, -132779056, -132779056
    .word -1063205838, -1063205838, -1063205838, -1063205838
    .word 8, 8, 8, 8
    .word 2147483648, 2147483648, 2147483648, 2147483648
    .word 3932144, 3932144, 3932144, 3932144
    .word 31485978, 31485978, 31485978, 31485978
    .word 43978718, 43978718, 43978718, 43978718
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
.Lwntt_f4_pair2048:
    .word 1, 1671982, -85593204, 16944024
    .word 8, 13388113, -685373107, 135676407
    .word 78522975, -47103536, 53902971, -82228631
    .word 628759444, -377173599, 431618925, -658431858
    .word 1, -85593204, -115507027, -71412591
    .word 8, -685373107, -924902987, -571824247
    .word -115507027, -123690238, -71412591, -99913689
    .word -924902987, -990428665, -571824247, -800041969
    .word -24646562, 79866651, -70109473, -83172241
    .word -197353177, 639518702, -561389750, -665987655
    .word 131751217, 8656448, -79883552, 78687427
    .word 1054975591, 69315044, -639654034, 630076266
    .word 131751217, 9980234, 8656448, 31861937
    .word 1054975591, 79915036, 69315044, 255129073
    .word 36405869, 14893056, 44569936, -131234056
    .word 291513840, 119253628, 356886226, -1050834512
    .word 16565808, -46391650, 13307025, 10113020
    .word 132647906, -371473293, 106553752, 80978298
    .word -79883552, -28140124, 78687427, 19240903
    .word -639654034, -225327284, 630076266, 154068277
    .word 30319740, 38428649, -73625851, 118833894
    .word 242780191, 307710909, -589546552, 951542311
    .word 63844756, 24544084, 78238903, 72240245
    .word 511226088, 196532602, 626484786, 578451546
    .word 16565808, -94545613, -46391650, 88605737
    .word 132647906, -757058008, -371473293, 709495456
    .word 62925155, -18867102, 89983764, 31959612
    .word 503862538, -151075129, 720529774, 255911189
    .word 82668523, 110570302, -118524314, 21405473
    .word 661954219, 885372996, -949063402, 171400705
    .word 13307025, 89010430, 10113020, -36610816
    .word 106553752, 712735967, 80978298, -293154918
    .word -96567175, -66916243, 87611440, 74552074
    .word -773245324, -535820500, 701533791, 596963126
    .word 107681526, 106476961, 105328238, 85261681
    .word 862241611, 852596260, 843398055, 682718493
    .word 63844756, 5919179, 24544084, -48021664
    .word 511226088, 47396825, 196532602, -384525354
    .word -17960386, 26457735, 38919408, 74305364
    .word -143814754, 211855839, 311640578, 594987637
    .word -115993760, 109828264, 70962504, -120557731
    .word -928800419, 879431252, 568220251, -965345645
    .word 78238903, -46420853, 72240245, 63667397
    .word 626484786, -371707131, 578451546, 509805915
    .word -36885620, 5454189, 51565507, 48492102
    .word -295355365, 43673496, 412902078, 388292307
    .word -101968852, -40077087, 103400061, 88641232
    .word -816498340, -320910497, 827958504, 709779676
    .word 82668523, -128186365, 110570302, 82655857
    .word 661954219, -1026430641, 885372996, 661852798
    .word -114752088, 20014778, -93651967, 28832735
    .word -918857940, 160264950, -749902289, 230873250
    .word 11122066, 125553555, -123172019, 37679162
    .word 89058063, 1005348861, -986279114, 301709518
    .word -118524314, -56852805, 21405473, -81317467
    .word -949063402, -455239222, 171400705, -651135866
    .word -88674071, -17714091, -112110167, -88127087
    .word -710042629, -141842588, -897703204, -705662747
    .word -131191855, -101534159, -45469558, -53994704
    .word -1050496594, -813017609, -364089797, -432353462
    .word 107681526, -70564902, 106476961, 23061738
    .word 862241611, -565036520, 852596260, 184662967
    .word 2821427, -81611916, -77652397, -95826184
    .word 22592100, -653493617, -621788438, -767311964
    .word -43729975, -30521509, 53265412, -10263692
    .word -350160380, -244395822, 426513779, -82184778
    .word 105328238, -114697031, 85261681, 30671089
    .word 843398055, -918417081, 682718493, 245593559
    .word 88487476, -61149588, -125014894, 106306740
    .word 708548501, -489644986, -1001035624, 851233244
    .word -2571307, 16220639, 29028609, 109763871
    .word -20589306, 129884024, 232441678, 878915636
    .word -115993760, 23225351, 109828264, 54014863
    .word -928800419, 185973071, 879431252, 432514882
    .word -34117767, -75562597, 36784900, 15648487
    .word -273192250, -605054718, 294548866, 125302614
    .word 107684629, 18564979, -11541351, 16681530
    .word 862266457, 148655930, -92415416, 133574531
    .word 70962504, 102841037, -120557731, -52686430
    .word 568220251, 823482213, -965345645, -421877679
    .word -61868692, 108642326, -86544332, 112951538
    .word -495403089, 869935054, -692989104, 904440340
    .word -13065637, -116372989, -419324, -6096020
    .word -104620879, -931837031, -3357666, -48812849
    .word -101968852, -17393885, -40077087, 100477804
    .word -816498340, -139278593, -320910497, 804559025
    .word -77856053, -4077186, 132305391, -16470033
    .word -623419179, -32647377, 1059413046, -131881004
    .word 77501245, 24500252, 93885298, 91147743
    .word 620578114, 196181625, 751770648, 729850139
    .word 103400061, -83586208, 88641232, 90385078
    .word 827958504, -669302426, 709779676, 723743228
    .word 119372554, 111746749, -90563684, 126183300
    .word 955855540, 894793196, -725173385, 1010391437
    .word -70786149, 119972259, -59531795, -7427295
    .word -566808118, 960657577, -476690782, -59472809
    .word 11122066, -111245471, 125553555, -55813164
    .word 89058063, -890779297, 1005348861, -446914473
    .word -46258996, 90826546, 79625498, 83719569
    .word -370411088, 727278208, 637587711, 670370292
    .word -115318, -16509516, 129848384, 124332856
    .word -923389, -132197158, 1039738978, 995574320
    .word -123172019, 128706157, 37679162, 48054996
    .word -986279114, 1030592788, 301709518, 384792254
    .word 22912063, 72409689, -105524324, -9755687
    .word 183464470, 579808340, -844968180, -78117014
    .word -72317259, -42218230, -36452717, 121691209
    .word -579068223, -338055338, -291888967, 974421778
    .word -131191855, 55741811, -101534159, -12601229
    .word -1050496594, 446343126, -813017609, -100902210
    .word -35690094, 85594980, 2409341, -102654775
    .word -285782393, 685387328, 19292391, -821990752
    .word -20635213, -55781056, 41937284, -124437804
    .word -165232979, -446657373, 335805710, -996414673
    .word -45469558, -12735972, -53994704, 110810509
    .word -364089797, -101981142, -432353462, 887296413
    .word -89158899, 96050844, 73412844, -106786152
    .word -713924807, 769110891, 587840934, -855072055
    .word -106010364, 99383426, 83970320, -92204696
    .word -848860063, 795795978, 672378138, -738313511
    .word -43729975, 21463569, -30521509, -9925981
    .word -350160380, 171865899, -244395822, -79480614
    .word 84887516, 120089160, -7486355, -101267226
    .word 679722430, 961593642, -59945722, -810880188
    .word -97765752, 64868132, -32876056, -18364226
    .word -782842727, 519420598, -263249459, -147048434
    .word 53265412, -15354994, -10263692, -54135605
    .word 426513779, -122952518, -82184778, -433481703
    .word 26914169, -79526066, -112817485, 5472407
    .word 215510657, -636791526, -903366934, 43819374
    .word 101135226, 86898850, 69627446, -104047841
    .word 809823220, 695827847, 557530000, -833145492
    .word -2571307, -98177564, 16220639, -66672627
    .word -20589306, -786140242, 129884024, -533869786
    .word -61891875, -33600012, -114864103, -70640446
    .word -495588723, -269046414, -919754881, -565641426
    .word -60911892, 82692873, 18188289, 58910372
    .word -487741675, 662149197, 145639649, 471714842
    .word 29028609, -50491840, 109763871, -65853566
    .word 232441678, -404304871, 878915636, -527311294
    .word 115616040, 22470044, -112786734, -71830935
    .word 925775890, 179925078, -903120700, -575174065
    .word 66809971, -103529735, 93883919, 120709379
    .word 534969545, -828996846, 751759606, 966559940
    .word 107684629, 21991001, 18564979, 35187598
    .word 862266457, 176089222, 148655930, 281758741
    .word -124821721, -80499259, 101085385, 65323367
    .word -999488824, -644584204, 809424127, 523065815
    .word -91275934, -95873248, 88154528, 123867278
    .word -730876607, -767688821, 705882476, 991846283
    .word -11541351, 122140559, 16681530, 25783854
    .word -92415416, 978019872, 133574531, 206459851
    .word 44269235, -42211563, 95324351, 21331431
    .word 354478413, -338001953, 763293621, 170807827
    .word -66662577, 90355936, 81723397, 1080623
    .word -533789313, 723509878, 654386282, 8652906
    .word -13065637, -118113399, -116372989, -40392819
    .word -104620879, -945773070, -931837031, -323438668
    .word 25431303, 8962287, -48587344, -91667235
    .word 203636858, 71763998, -389054941, -734009883
    .word 82384359, -42208566, -112150625, 67301195
    .word 659678824, -337977955, -898027165, 538902938
    .word -419324, -54312210, -6096020, 113722845
    .word -3357666, -434895837, -48812849, 910616451
    .word -114299119, 8325008, -49938141, 93691245
    .word -915230867, 66661094, -399871220, 750216801
    .word -99824256, 91488373, 22665292, -946669
    .word -799325850, 732577676, 181488493, -7580292
    .word 77501245, 7097494, 24500252, -118549407
    .word 620578114, 56831983, 196181625, -949264330
    .word -63199504, -83340746, -101739191, -75981887
    .word -506059341, -667336931, -814659368, -608412112
    .word 11493169, 82102829, -99951593, 44020041
    .word 92029607, 657424520, -800345479, 352483035
    .word 93885298, -119609828, 91147743, -68735139
    .word 751770648, -957755472, 729850139, -550385002
    .word 39320078, 49470198, 91571575, 13560411
    .word 314848876, 396124245, 733243902, 108582698
    .word 13409820, -43902681, 81459572, 55638523
    .word 107376866, -351543294, 652273748, 445516064
    .word -70786149, 19067570, 119972259, 46434976
    .word -566808118, 152680342, 960657577, 371820218
    .word 6120222, 123130969, -107004825, 10124641
    .word 49006643, 985950413, -856823042, 81071351
    .word 133081615, 58397759, -114916571, -84822450
    .word 1065628528, 467610180, -920175010, -679201425
    .word -59531795, 102666587, -7427295, -47818802
    .word -476690782, 822085335, -59472809, -382900971
    .word 83833822, 100807245, 61184485, 6816802
    .word 671285153, 807196968, 489924417, 54584389
    .word 27322793, -127253920, -32327996, -97087408
    .word 218782645, -1018964246, -258860961, -777411002
    .word -115318, 18771867, -16509516, 79172710
    .word -923389, 150312551, -132197158, 633962087
    .word 44498458, -28558590, 117987288, 58152829
    .word 356313878, -228678080, 944763257, 465648945
    .word -111243726, -34292915, -20593511, -126896891
    .word -890765325, -274594718, -164899057, -1016105396
    .word 129848384, 41830739, 124332856, -118974412
    .word 1039738978, 334952569, 995574320, -952667486
    .word -82172090, 108114356, 37601652, -11646173
    .word -657979115, 865707424, 301088870, -93254761
    .word 123045147, 74277499, 49108228, 107245760
    .word 985263208, 594764513, 393225832, 858752288
    .word -72317259, -98634585, -42218230, -56002066
    .word -579068223, -789799760, -338055338, -448427074
    .word -10484504, 49387780, -128526340, -27542205
    .word -83952893, 395464297, -1029152934, -220539549
    .word -35688747, 29933263, -127100008, -107435707
    .word -285771607, 239685542, -1017731822, -860273256
    .word -36452717, -32514268, 121691209, -89088873
    .word -291888967, -260352503, 974421778, -713364086
    .word -22697531, 51607846, 36457992, 1959317
    .word -181746641, 413241100, 291931206, 15688900
    .word 12197401, 120592130, -32161878, -55783631
    .word 97668626, 965621089, -257530800, -446677992
    .word -20635213, 95247793, -55781056, -77113363
    .word -165232979, 762680596, -446657373, -617472214
    .word 5607439, -106543325, 48059372, -55720442
    .word 44900620, -853127659, 384827294, -446172017
    .word -7493350, -116217252, 71469016, 99966356
    .word -60001733, -930589993, 572276060, 800463691
    .word 41937284, -80493459, -124437804, 43869314
    .word 335805710, -644537762, -996414673, 351276114
    .word -107301881, 25158493, 66227464, -107142500
    .word -859201667, 201452378, 530305219, -857925451
    .word 53361571, -93555895, 33520655, 50074355
    .word 427283756, -749133009, 268410977, 400961930
    .word -106010364, -45105057, 99383426, -86804201
    .word -848860063, -361171117, 795795978, -695069961
    .word -73237183, -127091658, 46287551, -85146602
    .word -586434359, -1017664960, 370639737, -681797017
    .word 81207529, 44327615, 74509335, 86936411
    .word 650255556, 354945881, 596620901, 696128610
    .word 83970320, 93574134, -92204696, -35742174
    .word 672378138, 749279055, -738313511, -286199414
    .word 87332740, -61327637, -129174342, 11153711
    .word 699302148, -491070683, -1034341700, 89311455
    .word -106810059, 109429078, 44106951, -114324131
    .word -855263486, 876234838, 353178952, -915431147
    .word -97765752, 115519824, 64868132, 21903551
    .word -782842727, 925005456, 519420598, 175388981
    .word -34745390, -23637022, 26622013, 82528676
    .word -278217835, -189269457, 213171267, 660834418
    .word 117118853, 59143736, -73395119, -75312487
    .word 937809411, 473583465, -587699004, -603052004
    .word -32876056, -13565872, -18364226, 114903901
    .word -263249459, -108626426, -147048434, 920073557
    .word -88437335, -47376111, -32295476, 127230245
    .word -708147005, -379356198, -258600563, 1018774672
    .word 5579678, 40280196, 7257334, 92925991
    .word 44678328, 322536858, 58111875, 744089159
    .word 101135226, -8417538, 86898850, -64467232
    .word 809823220, -67402012, 695827847, -516210459
    .word -47216325, 10082164, 133324113, -4388676
    .word -378076738, 80731223, 1067570290, -35141581
    .word -47684634, 32603135, 74015319, 102436473
    .word -381826643, 261064090, 592665151, 820242736
    .word 69627446, 52744212, -104047841, -42917266
    .word 557530000, 422340359, -833145492, -343652750
    .word -117165912, -131703934, -69615943, -129593450
    .word -938186228, -1054596980, -557437892, -1037697637
    .word 27189077, 58292669, 60644106, 14769063
    .word 217711936, 466768690, 485597424, 118260775
    .word -60911892, 109477321, 82692873, 87931088
    .word -487741675, 876621135, 662149197, 704093318
    .word 49799916, -23884381, -4660751, 96247247
    .word 398764406, -191250142, -37320176, 770683555
    .word 24219832, -33161431, -38996092, -8503222
    .word 193936209, -265534551, -312254612, -68088112
    .word 18188289, -74303426, 58910372, 124338902
    .word 145639649, -594972119, 471714842, 995622732
    .word -76685235, 65945687, -23916885, 91744812
    .word -614044052, 528048937, -191510412, 734631068
    .word -11829858, -115732408, 125592923, 47115714
    .word -94725588, -926707687, 1005664093, 377271113
    .word 66809971, 37286567, -103529735, -31732484
    .word 534969545, 298565880, -828996846, -254092500
    .word 17833385, 36396307, 118782992, -28168660
    .word 142797815, 291437274, 951134722, -225555782
    .word -86647139, -69480692, -108363283, -127529581
    .word -693812314, -556354892, -867700664, -1021171555
    .word 93883919, -11565733, 120709379, -102040596
    .word 751759606, -92610651, 966559940, -817072817
    .word 104775141, 103339668, 47920635, -37399271
    .word 838969224, 827474917, 383716381, -299468338
    .word -117282818, 131895811, -105135269, 78624782
    .word -939122333, 1056133403, -841852888, 629574646
    .word -91275934, 19258480, -95873248, -22092151
    .word -730876607, 154209022, -767688821, -176899163
    .word -66362299, -55204990, 25667522, -80545336
    .word -531384887, -442044622, 205528342, -644953158
    .word 86218267, 133289705, -17265437, -6950770
    .word 690378194, 1067294774, -138250067, -55657115
    .word 88154528, 17598448, 123867278, -2319617
    .word 705882476, 140916596, 991846283, -18573941
    .word 31613810, -54300007, 14683354, -49465449
    .word 253142238, -434798124, 117574474, -396086218
    .word 60227130, -90086896, 31005348, -66864222
    .word 482258559, -721355586, 248270081, -535403951
    .word -66662577, -63503202, 90355936, 96747476
    .word -533789313, -508491152, 723509878, 774689054
    .word 71169730, 79894445, 4140654, 50117870
    .word 569879578, 639741258, 33155587, 401310369
    .word -84163616, 25567453, 83591797, -20382786
    .word -673925923, 204727056, 669347179, -163211712
    .word 81723397, 80038324, 1080623, -11783903
    .word 654386282, 640893345, 8652906, -94357611
    .word 37500993, 111447405, 121820807, -100840813
    .word 300282860, 892396250, 975459512, -807465758
    .word 75072247, -2888799, 48127391, 58687416
    .word 601128323, -23131569, 385371945, 469929560
    .word 82384359, -13136329, -42208566, 10650162
    .word 659678824, -105186933, -337977955, 85279371
    .word 133560109, 69631109, 8851247, -118198300
    .word 1069459988, 557559331, 70874864, -946452900
    .word 10931566, -34472348, 73591419, -54305360
    .word 87532666, -276031497, 589270843, -434840987
    .word -112150625, 118818498, 67301195, -110069376
    .word -898027165, 951419031, 538902938, -881361916
    .word 71222639, 40190073, 4533760, -16673385
    .word 570303238, 321815213, 36303317, -133509311
    .word 62953087, -56431306, -116790429, -82103783
    .word 504086199, -451864140, -935179611, -657432159
    .word -99824256, 12266497, 91488373, 91766790
    .word -799325850, 98221900, 732577676, 734807053
    .word -85165011, -118558440, 9494924, 121095150
    .word -681944424, -949336660, 76028998, 969648937
    .word -41989376, -76281750, -5981044, -133980141
    .word -336222828, -610813214, -47892198, -1072823323
    .word 22665292, -48506447, -946669, 42063736
    .word 181488493, -388407172, -7580292, 336818253
    .word -96093759, 48318422, -55143997, 92780788
    .word -769454526, 386901594, -441556231, 742926471
    .word -25830357, -12603863, -107771813, -38986468
    .word -206832216, -100923302, -862964568, -312177550
    .word 11493169, 43521514, 82102829, -53310554
    .word 92029607, 348491164, 657424520, -426875246
    .word -86195106, -104622596, -99247325, -47826370
    .word -690192736, -837747746, -794706172, -382961570
    .word 121250666, -5163641, -20314781, 98417915
    .word 970894205, -41346982, -162667174, 788064812
    .word -99951593, 49713981, 44020041, 76695067
    .word -800345479, 398076296, 352483035, 614122780
    .word -48759335, 110021484, -54207982, -62059174
    .word -390432130, 880978429, -434061249, -496928342
    .word -50224501, 13909712, 118802125, 16292891
    .word -402164199, 111379667, 951287927, 130462570
    .word 13409820, 50804343, -43902681, 100443946
    .word 107376866, 406807186, -351543294, 804287913
    .word -32662659, 90079972, -23814332, -82891222
    .word -261540719, 721300143, -190689236, -663737443
    .word -64923676, 23040313, 106740280, -85799352
    .word -519865357, 184491410, 854704742, -687023803
    .word 81459572, -126750958, 55638523, -83046107
    .word 652273748, -1014936863, 445516064, -664977659
    .word 26766383, 95842716, -70819843, 3142432
    .word 214327286, 767444341, -567077917, 25162493
    .word 15766141, -19248437, -42476736, 133958613
    .word 126244708, -154128604, -340125281, 1072650941
    .word 133081615, 46142152, 58397759, -89288149
    .word 1065628528, 369475480, 467610180, -714959755
    .word -14613703, 110355233, 133542776, 53654379
    .word -117016756, 883650867, 1069321197, 429628367
    .word -55082018, -6989465, -53502040, 73022364
    .word -441059945, -55966959, -428408538, 584714232
    .word -114916571, -98161103, -84822450, 52264367
    .word -920175010, -786008433, -679201425, 418498081
    .word -29547625, 126941620, 118433525, 54647509
    .word -236597611, 1016463556, 948336424, 437580687
    .word -85423795, 105933933, -76487423, -34835529
    .word -684016593, 848248055, -612460106, -278939608
    .word 27322793, 53288443, -127253920, -113072066
    .word 218782645, 426698196, -1018964246, -905405448
    .word 103521908, 86424523, -93739317, -123599797
    .word 828934173, 692029754, -750601730, -989704474
    .word 31234073, -60947516, -61862721, 5997066
    .word 250101558, -488026928, -495355277, 48020492
    .word -32327996, -71305601, -97087408, 120249019
    .word -258860961, -570967542, -777411002, 962873686
    .word -114677637, 60727252, 130297143, -35971129
    .word -918261786, 486263201, 1043332339, -288032733
    .word 13586414, -118846937, -62681737, 104665500
    .word 108790913, -951646751, -501913410, 838091292
    .word -111243726, 93075478, -34292915, -56716809
    .word -890765325, 745286151, -274594718, -454150257
    .word 68482754, -49997540, 9820317, 15438863
    .word 548364072, -400346847, 78634528, 123624085
    .word 78522975, 53902971, -24646562, -70109473
    .word 628759444, 431618925, -197353177, -561389750
    .word -20593511, 90919937, -126896891, 110913587
    .word -164899057, 728026021, -1016105396, 888121792
    .word -25489481, 71328928, -56284240, -80624562
    .word -204102709, 571154329, -450686534, -645587547
    .word 36405869, 44569936, 30319740, -73625851
    .word 291513840, 356886226, 242780191, -589546552
    .word 123045147, -118356134, 74277499, 38343228
    .word 985263208, -947716729, 594764513, 307026914
    .word 52878196, -23608548, -103128585, -58585381
    .word 423413213, -189041456, -825784705, -469112532
    .word 62925155, 89983764, -96567175, 87611440
    .word 503862538, 720529774, -773245324, 701533791
    .word 49108228, -79796533, 107245760, 7933635
    .word 393225832, -638957244, 858752288, 63527241
    .word -97562862, 83981099, -121031284, -128792932
    .word -781218120, 672464449, -969137540, -1031287624
    .word -17960386, 38919408, -36885620, 51565507
    .word -143814754, 311640578, -295355365, 412902078
    .word -35688747, -75952539, 29933263, -75178692
    .word -285771607, -608177113, 239685542, -601980664
    .word -33291135, 56753386, 29428209, 12980133
    .word -266573134, 454443141, 235641407, 103936220
    .word -114752088, -93651967, -88674071, -112110167
    .word -918857940, -749902289, -710042629, -897703204
    .word -127100008, 31102095, -107435707, -59297341
    .word -1017731822, 249044766, -860273256, -474813431
    .word 102072972, 49046372, 19307917, -40525790
    .word 817332063, 392730530, 154604880, -324503411
    .word 2821427, -77652397, 88487476, -125014894
    .word 22592100, -621788438, 708548501, -1001035624
    .word 12197401, -114210189, 120592130, -93589607
    .word 97668626, -914518776, 965621089, -749402952
    .word 3720967, -74744412, -8266827, -25337128
    .word 29795014, -598503240, -66195219, -202882768
    .word -34117767, 36784900, -61868692, -86544332
    .word -273192250, 294548866, -495403089, -692989104
    .word -32161878, 98663880, -55783631, -91431861
    .word -257530800, 790034335, -446677992, -732125166
    .word 22590424, 18133676, 66430285, 14141714
    .word 180889000, 145202344, 531929274, 113237383
    .word -77856053, 132305391, 119372554, -90563684
    .word -623419179, 1059413046, 955855540, -725173385
    .word -7493350, 3565352, -116217252, -63127872
    .word -60001733, 28548953, -930589993, -505485760
    .word 14810840, -105977312, -29833575, -62271226
    .word 118595297, -848595405, -238887307, -498626312
    .word -46258996, 79625498, 22912063, -105524324
    .word -370411088, 637587711, 183464470, -844968180
    .word 71469016, 38724695, 99966356, -39695839
    .word 572276060, 310081447, 800463691, -317857718
    .word -33010289, 26050711, -100620871, -83639131
    .word -264324307, 208596663, -805704610, -669726198
    .word -35690094, 2409341, -89158899, 73412844
    .word -285782393, 19292391, -713924807, 587840934
    .word 53361571, 115133641, -93555895, 13858936
    .word 427283756, 921913161, -749133009, 110973086
    .word 104937856, -52651657, 108886682, 19380729
    .word 840272137, -421599240, 871891693, 155187910
    .word 84887516, -7486355, 26914169, -112817485
    .word 679722430, -59945722, 215510657, -903366934
    .word 33520655, -82901153, 50074355, -39387850
    .word 268410977, -663816964, 400961930, -315391548
    .word -58294844, -16469795, -19075124, 122981169
    .word -466786106, -131879098, -152740830, 984750915
    .word -61891875, -114864103, 115616040, -112786734
    .word -495588723, -919754881, 925775890, -903120700
    .word 81207529, 56093500, 44327615, -52952111
    .word 650255556, 449159216, 354945881, -424005075
    .word -80731427, -9140032, 16331030, -9419201
    .word -646443250, -73187261, 130767961, -75422659
    .word -124821721, 101085385, 44269235, 95324351
    .word -999488824, 809424127, 354478413, 763293621
    .word 74509335, 129850015, 86936411, -19540428
    .word 596620901, 1039752038, 696128610, -156466673
    .word -99139148, 62314666, -15499518, -12873263
    .word -793839963, 498974151, -124109769, -103080477
    .word 25431303, -48587344, -114299119, -49938141
    .word 203636858, -389054941, -915230867, -399871220
    .word -106810059, 73078695, 109429078, -121825653
    .word -855263486, 585165293, 876234838, -975498316
    .word -31694834, 19427424, -28297181, 39923816
    .word -253791024, 155561813, -226584892, 319683206
    .word -63199504, -101739191, 39320078, 91571575
    .word -506059341, -814659368, 314848876, 733243902
    .word 44106951, 29834913, -114324131, 26303956
    .word 353178952, 238898021, -915431147, 210624480
    .word 22519406, 85351771, -63080245, 50615721
    .word 180320336, 683439873, -505104395, 405296827
    .word 6120222, -107004825, 83833822, 61184485
    .word 49006643, -856823042, 671285153, 489924417
    .word 117118853, 29484217, 59143736, 88737215
    .word 937809411, 236089882, 473583465, 710548244
    .word -25407813, 110199131, 82383793, 113280647
    .word -203448766, 882400907, 659674291, 907075625
    .word 44498458, 117987288, -82172090, 37601652
    .word 356313878, 944763257, -657979115, 301088870
    .word -73395119, -26389265, -75312487, 108465297
    .word -587699004, -211307577, -603052004, 868517524
    .word 129399438, 75161670, 94730286, 129982289
    .word 1036144118, 601844363, 758536746, 1040811199
    .word -10484504, -128526340, -22697531, 36457992
    .word -83952893, -1029152934, -181746641, 291931206
    .word 5579678, -125618046, 40280196, -34042168
    .word 44678328, -1005865261, 322536858, -272586904
    .word -9816546, 121242228, -114277312, -4562310
    .word -78604332, 970826639, -915056252, -36531926
    .word 5607439, 48059372, -107301881, 66227464
    .word 44900620, 384827294, -859201667, 530305219
    .word 7257334, -111024777, 92925991, -21068545
    .word 58111875, -889012128, 744089159, -168702811
    .word 19353351, 26620147, -87303069, 55611614
    .word 154968685, 213156326, -699064562, 445300595
    .word -73237183, 46287551, 87332740, -129174342
    .word -586434359, 370639737, 699302148, -1034341700
    .word -47684634, 119778966, 32603135, -114758953
    .word -381826643, 959109816, 261064090, -918912910
    .word -18540649, -120699482, 21885236, -81600928
    .word -148461112, -966480692, 175242326, -653405632
    .word -34745390, 26622013, -88437335, -32295476
    .word -278217835, 213171267, -708147005, -258600563
    .word 74015319, -99932634, 102436473, 98321952
    .word 592665151, -800193668, 820242736, 787296404
    .word 57186423, -52684357, -122416227, 89473637
    .word 457910612, -421861080, -980227237, 716445018
    .word -47216325, 133324113, -117165912, -69615943
    .word -378076738, 1067570290, -938186228, -557437892
    .word 27189077, -115439068, 58292669, -133624994
    .word 217711936, -924358816, 466768690, -1069979544
    .word -47965642, -120379443, 82887019, -81174607
    .word -384076767, -963918034, 663703788, -649991939
    .word 49799916, -4660751, -76685235, -23916885
    .word 398764406, -37320176, -614044052, -191510412
    .word 60644106, 33944817, 14769063, 41141591
    .word 485597424, 271807382, 118260775, 329434333
    .word 10010019, -74643324, 49540479, 133051231
    .word 80153534, -597693795, 396687008, 1065385233
    .word 17833385, 118782992, 104775141, 47920635
    .word 142797815, 951134722, 838969224, 383716381
    .word 24219832, 88038206, -33161431, -45958159
    .word 193936209, 704951047, -265534551, -368002187
    .word -67506203, 86816286, 7704875, -79783145
    .word -540544505, 695166730, 61695484, -638850042
    .word -66362299, 25667522, 31613810, 14683354
    .word -531384887, 205528342, 253142238, 117574474
    .word -38996092, -93897886, -8503222, 38091360
    .word -312254612, -751871444, -68088112, 305010124
    .word -36193772, 60693764, -77579097, -102237113
    .word -289815509, 485995052, -621201501, -818646394
    .word 71169730, 4140654, 37500993, 121820807
    .word 569879578, 33155587, 300282860, 975459512
    .word -11829858, -51295109, -115732408, 118048602
    .word -94725588, -410736911, -926707687, 945254219
    .word -131783803, -50677195, -41359704, 32758122
    .word -1055236518, -405789069, -331180836, 262305123
    .word 133560109, 8851247, 71222639, 4533760
    .word 1069459988, 70874864, 570303238, 36303317
    .word 125592923, 60298447, 47115714, -74923147
    .word 1005664093, 482829618, 377271113, -599934430
    .word -50532021, -24720621, -109997970, -54692729
    .word -404626613, -197946192, -880790144, -437942779
    .word -85165011, 9494924, -96093759, -55143997
    .word -681944424, 76028998, -769454526, -441556231
    .word -86647139, 131093841, -69480692, -76270539
    .word -693812314, 1049711764, -556354892, -610723444
    .word -81053394, -75446747, 102938366, 88821965
    .word -649021346, -604127069, 824261559, 711226865
    .word -86195106, -99247325, -48759335, -54207982
    .word -690192736, -794706172, -390432130, -434061249
    .word -108363283, -8655222, -127529581, 4786975
    .word -867700664, -69305227, -1021171555, 38330893
    .word 22919365, -55503809, 43083775, 80057244
    .word 183522940, -444437365, 344986043, 641044844
    .word -32662659, -23814332, 26766383, -70819843
    .word -261540719, -190689236, 214327286, -567077917
    .word -117282818, -86142513, 131895811, 129628545
    .word -939122333, -689771606, 1056133403, 1037978654
    .word -11404183, -105813097, -91559173, 71753684
    .word -91317067, -847280481, -733144595, 574555491
    .word -14613703, 133542776, -29547625, 118433525
    .word -117016756, 1069321197, -236597611, 948336424
    .word -105135269, 123186098, 78624782, -128089657
    .word -841852888, 986391849, 629574646, -1025656269
    .word -38215504, 24121928, -9972352, 28610523
    .word -306004186, 193152259, -79851922, 229093925
    .word 103521908, -93739317, -114677637, 130297143
    .word 828934173, -750601730, -918261786, 1043332339
    .word 86218267, -58108367, 133289705, 126839523
    .word 690378194, -465292923, 1067294774, 1015646032
    .word 87781787, 74211614, 105774625, 132594949
    .word 702897816, 594236950, 846972423, 1061731632
    .word 68482754, 9820317, -25489481, -56284240
    .word 548364072, 78634528, -204102709, -450686534
    .word -17265437, -97280448, -6950770, -98186039
    .word -138250067, -778956737, -55657115, -786208104
    .word 36890838, -131312114, 127131223, 131014817
    .word 295397147, -1051459548, 1017981770, 1049078993
    .word 52878196, -103128585, -97562862, -121031284
    .word 423413213, -825784705, -781218120, -969137540
    .word 60227130, -117399112, -90086896, -20832065
    .word 482258559, -940053537, -721355586, -166809238
    .word 21334361, 96924017, -21758738, -17690969
    .word 170831288, 776102676, -174229415, -141657443
    .word -33291135, 29428209, 102072972, 19307917
    .word -266573134, 235641407, 817332063, 154604880
    .word 31005348, 119898727, -66864222, -95864463
    .word 248270081, 960068782, -535403951, -767618477
    .word -71858731, 65773885, -42602962, 66102213
    .word -575396637, 526673262, -341136014, 529302293
    .word 3720967, -8266827, 22590424, 66430285
    .word 29795014, -66195219, 180889000, 531929274
    .word -84163616, -112421921, 25567453, -43741166
    .word -673925923, -900199522, 204727056, -350249990
    .word -68406625, -53790857, 70220376, -76278337
    .word -547754482, -430721191, 562277787, -610785885
    .word 14810840, -29833575, -33010289, -100620871
    .word 118595297, -238887307, -264324307, -805704610
    .word 83591797, -130573229, -20382786, 18065029
    .word 669347179, -1045543051, -163211712, 144652665
    .word -5183766, -77006263, -39508112, -120608702
    .word -41508130, -616614629, -316354526, -965753786
    .word 104937856, 108886682, -58294844, -19075124
    .word 840272137, 871891693, -466786106, -152740830
    .word 75072247, -37254871, -2888799, 76513352
    .word 601128323, -298312080, -23131569, 612667728
    .word 9042694, 27431133, -100416849, -99822111
    .word 72407843, 219650159, -804070938, -799308674
    .word -80731427, 16331030, -99139148, -15499518
    .word -646443250, 130767961, -793839963, -124109769
    .word 48127391, -41608312, 58687416, 129598940
    .word 385371945, -333171522, 469929560, 1037741597
    .word 112201826, -64181459, -37100522, 67372405
    .word 898437148, -513922180, -297076156, 539473140
    .word -31694834, -28297181, 22519406, -63080245
    .word -253791024, -226584892, 180320336, -505104395
    .word 10931566, -14456435, -34472348, 38807928
    .word 87532666, -115757459, -276031497, 310747921
    .word -124456624, -44637377, 10768734, -54087004
    .word -996565371, -357426248, 86228817, -433092538
    .word -25407813, 82383793, 129399438, 94730286
    .word -203448766, 659674291, 1036144118, 758536746
    .word 73591419, -27733263, -54305360, -85176291
    .word 589270843, -222069414, -434840987, -682034747
    .word -4052316, -123095001, -97828424, -76954250
    .word -32448235, -985662405, -783344562, -616198144
    .word -9816546, -114277312, 19353351, -87303069
    .word -78604332, -915056252, 154968685, -699064562
    .word 62953087, 17926844, -56431306, -42377225
    .word 504086199, 143546172, -451864140, -339328463
    .word 31829826, -130958154, 47218664, -122161721
    .word 254871949, -1048625273, 378095467, -978189323
    .word -18540649, 21885236, 57186423, -122416227
    .word -148461112, 175242326, 457910612, -980227237
    .word -116790429, 105222392, -82103783, 67377908
    .word -935179611, 842550511, -657432159, 539517205
    .word 1875390, -55614344, 13254638, -71269382
    .word 15016868, -445322455, 106134272, -570677525
    .word -47965642, 82887019, 10010019, 49540479
    .word -384076767, 663703788, 80153534, 396687008
    .word -41989376, -122931057, -76281750, -79674695
    .word -336222828, -984349651, -610813214, -637981647
    .word 117746825, 24700966, -33665206, 35148068
    .word 942837790, 197788808, -269568444, 281442211
    .word -67506203, 7704875, -36193772, -77579097
    .word -540544505, 61695484, -289815509, -621201501
    .word -5981044, 59512528, -133980141, 33241910
    .word -47892198, 476536504, -1072823323, 266178973
    .word -130324349, -127912370, -110913781, 88969739
    .word -1043550187, -1024236673, -888123346, 712410140
    .word -131783803, -41359704, -50532021, -109997970
    .word -1055236518, -331180836, -404626613, -880790144
    .word -25830357, 35898821, -12603863, 109754703
    .word -206832216, 287453739, -100923302, 878842225
    .word 95676496, 125047906, 110275159, 77914911
    .word 766113363, 1001299962, 883009688, 623890474
    .word -81053394, 102938366, 22919365, 43083775
    .word -649021346, 824261559, 183522940, 344986043
    .word -107771813, 103125479, -38986468, -94124938
    .word -862964568, 825759835, -312177550, -753689525
    .word -12025057, -33648278, -89648518, -23148770
    .word -96288610, -269432896, -717845348, -185359861
    .word -11404183, -91559173, -38215504, -9972352
    .word -91317067, -733144595, -306004186, -79851922
    .word 121250666, 48042560, -5163641, 47919362
    .word 970894205, 384692675, -41346982, 383706188
    .word 5739809, -42786010, 17585354, -45699573
    .word 45960550, -342601740, 140811748, -365931603
    .word 87781787, 105774625, 36890838, 127131223
    .word 702897816, 846972423, 295397147, 1017981770
    .word -20314781, 8769411, 98417915, 98158937
    .word -162667174, 70219576, 788064812, 785991089
    .word -9650204, 129356283, 63806953, 92752125
    .word -77272377, 1035798562, 510923386, 742696957
    .word 21334361, -21758738, -71858731, -42602962
    .word 170831288, -174229415, -575396637, -341136014
    .word -50224501, 23534870, 13909712, -86055262
    .word -402164199, 188451492, 111379667, -689072959
    .word -4259409, 122225197, -74265970, -71720934
    .word -34106497, 978697597, -594672196, -574293251
    .word -68406625, 70220376, -5183766, -39508112
    .word -547754482, 562277787, -41508130, -316354526
    .word 118802125, 47289003, 16292891, 52007187
    .word 951287927, 378658695, 130462570, 416438756
    .word 84927816, -82839884, 42275259, -68068588
    .word 680045125, -663326363, 338511988, -545047708
    .word 9042694, -100416849, 112201826, -37100522
    .word 72407843, -804070938, 898437148, -297076156
    .word -64923676, -96836597, 23040313, -47656411
    .word -519865357, -775402675, 184491410, -381600652
    .word 62296898, 45780673, -96596278, 83916465
    .word 498831876, 366580998, -773478362, 671946903
    .word -124456624, 10768734, -4052316, -97828424
    .word -996565371, 86228817, -32448235, -783344562
    .word 106740280, -79792478, -85799352, -35040667
    .word 854704742, -638924775, -687023803, -280582216
    .word -107467981, -114715312, 93384197, -126848582
    .word -860531685, -918563463, 747758166, -1015718570
    .word 31829826, 47218664, 1875390, 13254638
    .word 254871949, 378095467, 15016868, 106134272
    .word 15766141, 70453635, -19248437, -8362437
    .word 126244708, 564145569, -154128604, -66960800
    .word -110596469, -118488240, -84455962, 145938
    .word -885582524, -948774546, -676266834, 1168574
    .word 117746825, -33665206, -130324349, -110913781
    .word 942837790, -269568444, -1043550187, -888123346
    .word -42476736, 48410606, 133958613, -90251008
    .word -340125281, 387639741, 1072650941, -722669685
    .word -46915154, -97677880, 67968172, -69291088
    .word -375665162, -782139107, 544243644, -554836670
    .word 95676496, 110275159, -12025057, -89648518
    .word 766113363, 883009688, -96288610, -717845348
    .word -55082018, -68859573, -6989465, 106377145
    .word -441059945, -551381387, -55966959, 851797000
    .word -62017265, 40920062, 1690911, -83030172
    .word -496592762, 327660477, 13539684, -664850062
    .word 5739809, 17585354, -9650204, 63806953
    .word 45960550, 140811748, -77272377, 510923386
    .word -53502040, -42598627, 73022364, 59594683
    .word -428408538, -341101302, 584714232, 477194347
    .word -42854915, 131235354, -5604680, -107872883
    .word -343153485, 1050844905, -44878527, -863773869
    .word -4259409, -74265970, 84927816, 42275259
    .word -34106497, -594672196, 680045125, 338511988
    .word -85423795, 57422630, 105933933, -87855413
    .word -684016593, 459802000, 848248055, -703487363
    .word 75413849, -128914317, 32774424, 118959146
    .word 603863643, -1032259594, 262435658, 952545246
    .word 62296898, -96596278, -107467981, 93384197
    .word 498831876, -773478362, -860531685, 747758166
    .word -76487423, 126152670, -34835529, -11812806
    .word -612460106, 1010146173, -278939608, -94589047
    .word 25861262, -123906632, -90384246, 39018473
    .word 207079682, -992161403, -723736566, 312433825
    .word -110596469, -84455962, -46915154, 67968172
    .word -885582524, -676266834, -375665162, 544243644
    .word 31234073, 105473755, -60947516, 84903287
    .word 250101558, 844563258, -488026928, 679848714
    .word -32030552, 26010169, -34121774, -70452046
    .word -256479229, 208272030, -273224335, -564132845
    .word -62017265, 1690911, -42854915, -5604680
    .word -496592762, 13539684, -343153485, -44878527
    .word -61862721, -99161638, 5997066, -89986624
    .word -495355277, -794020048, 48020492, -720552675
    .word -5869135, -27062340, -120628525, 120865936
    .word -46996106, -216697111, -965912516, 967813544
    .word 75413849, 32774424, 25861262, -90384246
    .word 603863643, 262435658, 207079682, -723736566
    .word 13586414, 35937254, -118846937, 120968773
    .word 108790913, 287761484, -951646751, 968636994
    .word -94698894, 59885740, 60530821, -34609971
    .word -758285380, 479524936, 484690313, -277133490
    .word -32030552, -34121774, -5869135, -120628525
    .word -256479229, -273224335, -46996106, -965912516
    .word -62681737, -102578468, 104665500, -40875743
    .word -501913410, -821379737, 838091292, -327305600
    .word 42389168, -28955820, -5732800, -38638820
    .word 339424095, -231858832, -45904427, -309393817
    .word -94698894, 60530821, 42389168, -5732800
    .word -758285380, 484690313, 339424095, -45904427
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
.Lwntt_i4_pair2048:
    .word -132779056, -51295440, 71826178, 17862439
    .word -1063205838, -410739562, 575135975, 143030460
    .word 5091714, 27381311, 11397720, -118142997
    .word 40771039, 219251218, 91265316, -946010071
    .word 1, 5732800, -42389168, -60530821
    .word 8, 45904427, -339424095, -484690313
    .word 61949450, -8947522, 37260478, -124483683
    .word 496049745, -71645769, 298356977, -996782042
    .word -83991989, 110447655, 116592782, -102857240
    .word -672551649, 884390921, 933596986, -823611956
    .word 94698894, 120628525, 5869135, 34121774
    .word 758285380, 965912516, 46996106, 273224335
    .word -57019069, 120898841, 70579795, 73364669
    .word -456570553, 968077025, 565155773, 587455181
    .word 87179531, 119251596, 50990026, -25350264
    .word 698075352, 954886990, 408294011, -202987952
    .word 32030552, 90384246, -25861262, -32774424
    .word 256479229, 723736566, -207079682, -262435658
    .word -92605476, -31410989, 73520519, 104224783
    .word -741522690, -251518183, 588703124, 834562326
    .word 115290074, -19500355, -66940207, 21774086
    .word 923165772, -156145795, -536012388, 174352312
    .word -75413849, 5604680, 42854915, -1690911
    .word -603863643, 44878527, 343153485, -13539684
    .word 85588304, 10036100, 69198184, -49807107
    .word 685333871, 80362374, 554092757, -398821987
    .word -35734724, -540577, -107417386, -87876765
    .word -286139760, -4328579, -860126554, -703658336
    .word 62017265, -67968172, 46915154, 84455962
    .word 496592762, -544243644, 375665162, 676266834
    .word 122364922, -121925216, 25607186, 5987511
    .word 979816421, -976295550, 205045212, 47943982
    .word 41357265, -54821138, 95348847, 12882444
    .word 331161306, -438970992, 763489769, 103153992
    .word 110596469, -93384197, 107467981, 96596278
    .word 885582524, -747758166, 860531685, 773478362
    .word 4126031, -128068533, -84379206, 1110254
    .word 33038496, -1025487122, -675652224, 8890171
    .word -56463193, 5341522, -101656856, -22281860
    .word -452119470, 42771334, -814000084, -178418226
    .word -62296898, -42275259, -84927816, 74265970
    .word -498831876, -338511988, -680045125, 594672196
    .word 85097251, -81947701, -120380504, -10730021
    .word 681401847, -656182358, -963926530, -85918829
    .word -66978224, -35275385, 58631337, 104756668
    .word -536316803, -282461680, 469480517, 838821305
    .word 4259409, -63806953, 9650204, -17585354
    .word 34106497, -510923386, 77272377, -140811748
    .word -92853829, -2726092, -133646205, 77995681
    .word -743511334, -21828721, -1070149387, 624537227
    .word 117882894, -116490790, -94210735, -40981391
    .word 943927340, -932780302, -754376530, -328151559
    .word -5739809, 89648518, 12025057, -110275159
    .word -45960550, 717845348, 96288610, -883009688
    .word 44262570, -302813, -25089641, 25542281
    .word 354425044, -2424724, -200901058, 204525496
    .word 105988177, 79092655, 52720582, -47960566
    .word 848682405, 633321060, 422151145, -384036122
    .word -95676496, 110913781, 130324349, 33665206
    .word -766113363, 888123346, 1043550187, 269568444
    .word -4767942, -104148230, -32169057, 94658008
    .word -38178489, -833949340, -257588284, 757957992
    .word -94734247, 12789297, -40895993, -22093351
    .word -758568463, 102408133, -327467748, -176908772
    .word -117746825, -13254638, -1875390, -47218664
    .word -942837790, -106134272, -15016868, -378095467
    .word -2155429, 127162903, -71271622, 87569969
    .word -17259233, 1018235443, -570695461, 701201719
    .word -65639667, 112830602, 26400676, 77108271
    .word -525598534, 903471966, 211398949, 617431441
    .word -31829826, 97828424, 4052316, -10768734
    .word -254871949, 783344562, 32448235, -86228817
    .word -23980888, 42745264, -109578139, 27706057
    .word -192022906, 342275473, -877428418, 221851566
    .word -110042483, -53988420, 81933123, 42026244
    .word -881146575, -432303144, 656065628, 336518042
    .word 124456624, 37100522, -112201826, 100416849
    .word 996565371, 297076156, -898437148, 804070938
    .word 22283901, 81038926, -64426483, 38463943
    .word 178434569, 648905496, -515884168, 307993519
    .word 113157085, 105492947, 42955308, 54309024
    .word 906086223, 844716934, 343957365, 434870326
    .word -9042694, 39508112, 5183766, -70220376
    .word -72407843, 316354526, 41508130, -562277787
    .word 4223575, -12822394, -59654251, -106272470
    .word 33819563, -102673152, -477671327, -850958833
    .word -3790273, 12591415, 120386237, 2395359
    .word -30349970, 100823626, 963972436, 19180432
    .word 68406625, 42602962, 71858731, 21758738
    .word 547754482, 341136014, 575396637, 174229415
    .word -43347492, -58842313, -74414976, -65562224
    .word -347097712, -471169871, -595865337, -524978422
    .word -28336502, -2980291, 96411543, -119407718
    .word -226899748, -23864176, 771999127, -956137110
    .word -21334361, -127131223, -36890838, -105774625
    .word -170831288, -1017981770, -295397147, -846972423
    .word -41671264, -130507156, -99569783, 55701070
    .word -333675600, -1045013983, -797288200, 446016899
    .word -29991445, -41832447, 117902215, 52223679
    .word -240151424, -334966246, 944082049, 418172279
    .word -87781787, 9972352, 38215504, 91559173
    .word -702897816, 79851922, 306004186, 733144595
    .word -41836085, 81276283, 115093645, -35849035
    .word -334995376, 650806092, 921592900, -287055086
    .word -93126796, -29291113, -111981810, -86761972
    .word -745697071, -234543634, -896675408, -694731819
    .word 11404183, -43083775, -22919365, -102938366
    .word 91317067, -344986043, -183522940, -824261559
    .word -26573704, 26101282, -59376411, -61904883
    .word -212784441, 209001602, -475446571, -495692883
    .word 111996658, -129990248, -7516207, -110268380
    .word 896794300, -1040874930, -60184757, -882955407
    .word 81053394, 109997970, 50532021, 41359704
    .word 649021346, 880790144, 404626613, 331180836
    .word -20805975, -128344119, 69691659, 27194481
    .word -166600327, -1027693830, 558044175, 217755208
    .word 54368602, -120531361, -112324163, -14090604
    .word 435347387, -965134491, -899416741, -112828129
    .word 131783803, 77579097, 36193772, -7704875
    .word 1055236518, 621201501, 289815509, -61695484
    .word -17268731, -27517179, 22725295, 36952685
    .word -138276443, -220339158, 181968957, 295892376
    .word 82920904, 122125200, 38621730, -48666986
    .word 663975117, 977896888, 309256972, -389692661
    .word 67506203, -49540479, -10010019, -82887019
    .word 540544505, -396687008, -80153534, -663703788
    .word -10694478, 115476791, -65985412, -803334
    .word -85634224, 924660877, -528367028, -6432561
    .word -55356775, -87362003, 85119494, 81536371
    .word -443260015, -699536466, 681579955, 652888703
    .word 47965642, 122416227, -57186423, -21885236
    .word 384076767, 980227237, -457910612, -175242326
    .word 129515203, 321684, -29524282, 77678628
    .word 1037071087, 2575830, -236410696, 621998478
    .word 4183821, 130111742, -143001, 122428471
    .word 33501239, 1041847772, -1145056, 980325279
    .word 18540649, 87303069, -19353351, 114277312
    .word 148461112, 699064562, -154968685, 915056252
    .word 127634373, -80164644, 115019603, 116328121
    .word 1022010659, -641904831, 921000021, 931477758
    .word 59770929, -130483837, 69881574, -87794533
    .word 478605607, -1044827260, 559564887, -702999877
    .word 9816546, -94730286, -129399438, -82383793
    .word 78604332, -758536746, -1036144118, -659674291
    .word 49739047, -12285340, -104623346, -100822830
    .word 398277008, -98372783, -837753751, -807321762
    .word -122726551, -112698864, -65980576, -71688623
    .word -982712104, -902417096, -528328305, -574034526
    .word 25407813, 63080245, -22519406, 28297181
    .word 203448766, 505104395, -180320336, 226584892
    .word 84215940, -48643540, -74379521, -39171400
    .word 674344899, -389504921, -595581437, -313658362
    .word -38392485, 35645370, -126612222, 101127456
    .word -307421331, 285424273, -1013825958, 809761003
    .word 31694834, 15499518, 99139148, -16331030
    .word 253791024, 124109769, 793839963, -130767961
    .word -73037590, -132069172, -72459235, -83830597
    .word -584836151, -1057521562, -580205071, -671259330
    .word -4456556, -42730524, 10868511, -5988612
    .word -35685119, -342157445, 87027764, -47952798
    .word 80731427, 19075124, 58294844, -108886682
    .word 646443250, 152740830, 466786106, -871891693
    .word -108139246, 90195732, -70626025, 65558448
    .word -865906726, 722227072, -565525952, 524948186
    .word 96694972, -15381236, 118595329, 4356436
    .word 774268637, -123162646, 949632043, 34883425
    .word -104937856, 100620871, 33010289, 29833575
    .word -840272137, 805704610, 264324307, 238887307
    .word 36682112, -61369884, -84399858, -103451811
    .word 293725809, -491408969, -675817591, -828372883
    .word -107738348, -52852931, 79914782, 73039860
    .word -862696603, -423210908, 639904103, 584854328
    .word -14810840, -66430285, -22590424, 8266827
    .word -118595297, -531929274, -180889000, 66195219
    .word -37031972, -14518031, -70453976, -50308608
    .word -296527254, -116250678, -564148299, -402837671
    .word -124030044, -55379918, 107066232, -103360588
    .word -993149604, -443445329, 857314748, -827642430
    .word -3720967, -19307917, -102072972, -29428209
    .word -29795014, -154604880, -817332063, -235641407
    .word -42516254, -133306176, 52255128, -108393723
    .word -340441714, -1067426662, 418424101, -867944408
    .word -105142783, -21212781, -34011869, 109859971
    .word -841913055, -169857757, -272344290, 879685141
    .word 33291135, 121031284, 97562862, 103128585
    .word 266573134, 969137540, 781218120, 825784705
    .word 38059703, 15580055, -12722617, -21005486
    .word 304756636, 124754656, -101874204, -168197877
    .word 53755195, 89470971, 119522998, -49516428
    .word 430435634, 716423671, 957060195, -396494424
    .word -52878196, 56284240, 25489481, -9820317
    .word -423413213, 450686534, 204102709, -78634528
    .word 114879126, -126101133, 96853538, -5877081
    .word 919875175, -1009733499, 775538328, -47059732
    .word 99603039, 20058523, 8958318, 72461407
    .word 797554492, 160615231, 71732217, 580222463
    .word -68482754, -130297143, 114677637, 93739317
    .word -548364072, -1043332339, 918261786, 750601730
    .word -17312701, 5297916, 49824475, -53961056
    .word -138628526, 42422166, 398961058, -432084031
    .word 63972476, -45134913, 45456210, -9580800
    .word 512248784, -361410184, 363982915, -76716636
    .word -103521908, -118433525, 29547625, -133542776
    .word -828934173, -948336424, 236597611, -1069321197
    .word -77371668, 23392699, -40339070, 88739320
    .word -619540548, 187313082, -323008282, 710565099
    .word 14183404, -96673794, 61545649, 68900027
    .word 113571209, -774099058, 492816377, 551705315
    .word 14613703, 70819843, -26766383, 23814332
    .word 117016756, 567077917, -214327286, 190689236
    .word 132381645, 28491852, -78130963, 104274417
    .word 1060023637, 228143687, -625620474, 834959761
    .word -127837515, 20854303, 60376868, -54890260
    .word -1023637284, 166987305, 483457561, -439524475
    .word 32662659, 54207982, 48759335, 99247325
    .word 261540719, 434061249, 390432130, 794706172
    .word 60256937, 2562783, 33781841, -45598654
    .word 482497234, 20521052, 270502379, -365123511
    .word -64164467, -133536687, -40944522, 56972293
    .word -513786119, -1069272440, -327856336, 456196002
    .word 86195106, 55143997, 96093759, -9494924
    .word 690192736, 441556231, 769454526, -76028998
    .word -69533446, 20480761, 3199877, -1737315
    .word -556777311, 163996230, 25622474, -13911256
    .word 108214619, -38335595, 115358558, -106291774
    .word 866510263, -306965794, 923714146, -851113406
    .word 85165011, -4533760, -71222639, -8851247
    .word 681944424, -36303317, -570303238, -70874864
    .word 79590800, 81345489, 33801778, 55745902
    .word 637309872, 651360248, 270662021, 446375884
    .word -91581415, 37531348, -130235708, -31828699
    .word -733322694, 300525923, -1042840409, -254862925
    .word -133560109, -121820807, -37500993, -4140654
    .word -1069459988, -975459512, -300282860, -33155587
    .word -23510768, -99753540, -43907292, -34835869
    .word -188258499, -798759603, -351580216, -278942330
    .word -92016221, 122141296, 37161107, -30773954
    .word -736804330, 978025774, 297561280, -246417233
    .word -71169730, -14683354, -31613810, -25667522
    .word -569879578, -117574474, -253142238, -205528342
    .word 130249023, 119878153, -9815424, 36007415
    .word 1042947027, 959904039, -78595348, 288323287
    .word -96171441, -108820963, -130977656, 110610756
    .word -770076551, -871365460, -1048781432, 885696924
    .word 66362299, -47920635, -104775141, -118782992
    .word 531384887, -383716381, -838969224, -951134722
    .word 90379158, 112638373, 38329311, 58162044
    .word 723695825, 901932725, 306915476, 465722732
    .word -42916201, 13271818, -10186819, 65760591
    .word -343644222, 106271838, -81569231, 526566812
    .word -17833385, 23916885, 76685235, 4660751
    .word -142797815, 191510412, 614044052, 37320176
    .word 18795972, -34176899, 23631243, -125167486
    .word 150505567, -273665739, 189223182, -1002257478
    .word 115127641, -63660221, -108214623, -116219685
    .word 921865117, -509748455, -866510295, -930609475
    .word -49799916, 69615943, 117165912, -133324113
    .word -398764406, 557437892, 938186228, -1067570290
    .word 114517517, -124328207, -97053549, -28841187
    .word 916979653, -995537094, -777139882, -230940928
    .word 129899939, -9531506, -7051610, 92218465
    .word 1040151796, -76321923, -56464575, 738423764
    .word 47216325, 32295476, 88437335, -26622013
    .word 378076738, 258600563, 708147005, -213171267
    .word -94793424, 68694779, -30834888, -76679358
    .word -759042313, 550061827, -246905151, -613996993
    .word 104169295, 3181962, -18589658, 93132751
    .word 834118015, 25479023, -148853543, 745744755
    .word 34745390, 129174342, -87332740, -46287551
    .word 278217835, 1034341700, -699302148, -370639737
    .word 19919028, -104896973, 117201861, 76888093
    .word 159498248, -839944773, 938474083, 615668403
    .word 16704187, -77475406, 72694901, 95202476
    .word 133755953, -620371212, 582092127, 762317728
    .word 73237183, -66227464, 107301881, -48059372
    .word 586434359, -530305219, 859201667, -384827294
    .word -14584209, 78476959, 52874247, -65387149
    .word -116780587, 628390979, 423381592, -523576539
    .word -5509440, -6570080, -85206007, -125387623
    .word -44115909, -52608805, -682272693, -1004020188
    .word -5607439, -36457992, 22697531, 128526340
    .word -44900620, -291931206, 181746641, 1029152934
    .word 101012805, -26393330, 18964023, 117408854
    .word 808842955, -211340127, 151851207, 940131545
    .word -83160468, -25007725, -11682593, 3117411
    .word -665893385, -200245129, -93546388, 24962141
    .word 10484504, -37601652, 82172090, -117987288
    .word 83952893, -301088870, 657979115, -944763257
    .word 89012419, -104523034, -41012034, -114050525
    .word 712751893, -836950520, -328396927, -913240293
    .word -28877378, -131247886, -96434240, 114419368
    .word -231230721, -1050945253, -772180870, 916193741
    .word -44498458, -61184485, -83833822, 107004825
    .word -356313878, -489924417, -671285153, 856823042
    .word 73153790, -68954002, 40611887, 42176035
    .word 585766603, -552137511, 325192818, 337717468
    .word -15367110, -103656443, -7399258, -67112953
    .word -123049535, -830011439, -59248307, -537395622
    .word -6120222, -91571575, -39320078, 101739191
    .word -49006643, -733243902, -314848876, 814659368
    .word 58792748, 83927953, -67780653, -70478389
    .word 470772988, 672038891, -542742117, -564343782
    .word 25353302, 70547497, 3416450, 68500751
    .word 203012279, 564897153, 27356646, 548508180
    .word 63199504, 49938141, 114299119, 48587344
    .word 506059341, 399871220, 915230867, 389054941
    .word -116656919, -2340820, -83698544, -45027211
    .word -934110552, -18743720, -670201938, -360547778
    .word -69011910, 50465398, 86038521, 7153832
    .word -552601199, 404093141, 688938908, 57283100
    .word -25431303, -95324351, -44269235, -101085385
    .word -203636858, -763293621, -354478413, -809424127
    .word 24119501, 51762306, 104112328, -101633699
    .word 193132826, 414477912, 833661861, -813814659
    .word 15571856, -80375640, -91035711, 53992791
    .word 124689004, -643594346, -728953062, 432338144
    .word 124821721, 112786734, -115616040, 114864103
    .word 999488824, 903120700, -925775890, 919754881
    .word 56043688, -66428639, 20405855, 26958981
    .word 448760355, -531916094, 163396433, 215869482
    .word 117029684, 74400735, -132804849, -69465648
    .word 937095405, 595751304, -1063412371, -556234430
    .word 61891875, 112817485, -26914169, 7486355
    .word 495588723, 903366934, -215510657, 59945722
    .word -51149218, -34982481, -81648783, 129114951
    .word -409568714, -280116301, -653788823, 1033866137
    .word -21761175, 68703324, -3634995, 99571788
    .word -174248929, 550130249, -29106608, 797304255
    .word -84887516, -73412844, 89158899, -2409341
    .word -679722430, -587840934, 713924807, -19292391
    .word -105783451, 36857650, 2378146, -7896602
    .word -847043096, 295131400, 19042602, -63230705
    .word -91689403, 3943114, 46168265, -89241536
    .word -734187390, 31573819, 369684575, -714586509
    .word 35690094, 105524324, -22912063, -79625498
    .word 285782393, 844968180, -183464470, -637587711
    .word 12141805, -23661091, 49365226, -122105231
    .word 97223450, -189462185, 395283700, -977736989
    .word -32290633, -115979357, 51974274, 52353405
    .word -258561783, -928685089, 416175210, 419211038
    .word 46258996, 90563684, -119372554, -132305391
    .word 370411088, 725173385, -955855540, -1059413046
    .word -41783419, 9949567, 57139623, 24749943
    .word -334573662, 79669475, 457535869, 198180983
    .word -99000406, -26108094, -54172672, -102422652
    .word -792729010, -209056148, -433778510, -820132066
    .word 77856053, 86544332, 61868692, -36784900
    .word 623419179, 692989104, 495403089, -294548866
    .word -83457764, -90536541, -4666958, -93451003
    .word -668273933, -724956042, -37369877, -748293104
    .word -106812570, 43052866, -94070448, 101193882
    .word -855283592, 344738544, -753253205, 810292898
    .word 34117767, 125014894, -88487476, 77652397
    .word 273192250, 1001035624, -708548501, 621788438
    .word -132649680, 96918497, -54142924, 132343063
    .word -1062169882, 776058476, -433540308, 1059714698
    .word 42400474, -65127464, -26339053, -25233377
    .word 339514626, -521497155, -210905513, -202051999
    .word -2821427, 112110167, 88674071, 93651967
    .word -22592100, 897703204, 710042629, 749902289
    .word 132064235, -4520538, -59084818, 98364407
    .word 1057482030, -36197444, -473111689, 787636356
    .word -91643763, 132430139, -61984007, 83746145
    .word -733821935, 1060411944, -496326455, 670583095
    .word 114752088, -51565507, 36885620, -38919408
    .word 918857940, -412902078, 295355365, -311640578
    .word -2836976, 38036187, 11782371, 74170174
    .word -22716606, 304568336, 94345343, 593905126
    .word 46556005, 113971450, 47372631, -11618068
    .word 372789337, 912607113, 379328332, -93029715
    .word 17960386, -87611440, 96567175, -89983764
    .word 143814754, -701533791, 773245324, -720529774
    .word -12427923, 77450065, -58448774, -11271502
    .word -99514492, 620168299, -468018674, -90254646
    .word 81554599, 46450459, 33608312, 9220263
    .word 653034661, 371944196, 269112875, 73829697
    .word -62925155, 73625851, -30319740, -44569936
    .word -503862538, 589546552, -242780191, -356886226
    .word 3085812, 90739883, 14240086, -8144256
    .word 24709118, 726584269, 114025081, -65213753
    .word 107191224, -120034724, 114314130, 4679644
    .word 858315600, -961157755, 915351066, 37471458
    .word -36405869, 70109473, 24646562, -53902971
    .word -291513840, 561389750, 197353177, -431618925
    .word -37797515, 21743627, -119162668, -24403030
    .word -302657210, 174108416, -954174914, -195403136
    .word 14755407, -88647104, 84918830, 25500161
    .word 118151426, -709826695, 679973171, 204188227
    .word -78522975, -104665500, 62681737, 118846937
    .word -628759444, -838091292, 501913410, 951646751
    .word 3174667, -21410011, 109949483, 117478523
    .word 25420609, -171437043, 880401893, 940689407
    .word -96784946, 69232767, 75434499, -80588458
    .word -774989089, 554369675, 604028995, -645298450
    .word -13586414, -5997066, 61862721, 60947516
    .word -108790913, -48020492, 495355277, 488026928
    .word -71215487, -40538667, -40889288, -20052553
    .word -570245970, -324606521, -327414059, -160567427
    .word 105058943, 5894044, -8003107, -112671527
    .word 841241721, 47195561, -64083526, -902198200
    .word -31234073, 34835529, 76487423, -105933933
    .word -250101558, 278939608, 612460106, -848248055
    .word 21657662, 92263074, 88108056, -115313776
    .word 173420066, 738780963, 705510359, -923355562
    .word 72414978, 23081929, 99063008, 90640491
    .word 579850691, 184824643, 793230285, 725788404
    .word 85423795, -73022364, 53502040, 6989465
    .word 684016593, -584714232, 428408538, 55966959
    .word 70003970, -107898711, -35185103, 105189698
    .word 560544952, -863980683, -281738762, 842288719
    .word 101103686, 100504269, -71020448, -94210387
    .word 809570669, 804770939, -568684228, -754373743
    .word 55082018, -133958613, 42476736, 19248437
    .word 441059945, -1072650941, 340125281, 154128604
    .word 67291058, -5942222, -28379976, -114968660
    .word 538821768, -47581338, -227247859, -920592104
    .word -4156881, -44514999, -35490471, 51723453
    .word -33285522, -356446327, -284183945, 414166803
    .word -15766141, 85799352, -106740280, -23040313
    .word -126244708, 687023803, -854704742, -184491410
    .word 16892856, -62288680, 65290100, -131511531
    .word 135266688, -498766072, 522799435, -1053056346
    .word -72227023, 27526108, 91348143, -73013612
    .word -578345673, 220410655, 731454808, -584644152
    .word 64923676, -16292891, -118802125, -13909712
    .word 519865357, -130462570, -951287927, -111379667
    .word -110682292, -60694037, -52805905, 123866927
    .word -886269737, -485997238, -422834355, 991843472
    .word 22343350, 75494301, -124304170, -76657920
    .word 178910597, 604507849, -995344622, -613825332
    .word 50224501, -98417915, 20314781, 5163641
    .word 402164199, -788064812, 162667174, 41346982
    .word 133047175, -46730393, 5623515, 32291385
    .word 1065352756, -374185720, 45029345, 258567805
    .word -79031845, -36011799, 12922466, -35402055
    .word -632834135, -288358391, 103474461, -283475969
    .word -121250666, 38986468, 107771813, 12603863
    .word -970894205, 312177550, 862964568, 100923302
    .word -60304976, -31943826, -942222, -131269684
    .word -482881898, -255784785, -7544683, -1051119797
    .word -126917510, -79509553, 46459666, -106503867
    .word -1016270500, -636659301, 372017919, -852811705
    .word 25830357, 133980141, 5981044, 76281750
    .word 206832216, 1072823323, 47892198, 610813214
    .word 38405677, 127243770, 124215268, -18078544
    .word 307526964, 1018882971, 994632754, -144760884
    .word -42260446, 122867146, 87094332, -109232606
    .word -338393375, 983837895, 697393136, -874661621
    .word 41989376, 82103783, 116790429, 56431306
    .word 336222828, 657432159, 935179611, 451864140
    .word -17929455, -109586035, -132731174, 80153894
    .word -143567079, -877491644, -1062822431, 641818752
    .word -4398937, 44764259, -80634993, -8701069
    .word -35223744, 358442234, -645671071, -69672339
    .word -62953087, 54305360, -73591419, 34472348
    .word -504086199, 434840987, -589270843, 276031497
    .word -56493950, -60297811, 43434170, 41546137
    .word -452365752, -482824525, 347791772, 332673667
    .word 78794559, -82049079, -67960082, -23455022
    .word 630934107, -656994126, -544178865, -187812122
    .word -10931566, -58687416, -48127391, 2888799
    .word -87532666, -469929560, -385371945, 23131569
    .word 26544835, -89246039, 32216260, 83622852
    .word 212553278, -714622566, 257966254, 669595847
    .word 28449573, 122832381, -97480392, 123109962
    .word 227805145, 983559520, -780557755, 985782203
    .word -75072247, 20382786, -83591797, -25567453
    .word -601128323, 163211712, -669347179, -204727056
    .word 4109556, -20287355, -129485862, 63446717
    .word 32906575, -162447565, -1036836144, 508038858
    .word 130641301, 1804764, 70893631, 128928334
    .word 1046088126, 14451343, 567668762, 1032371833
    .word 84163616, 66864222, -31005348, 90086896
    .word 673925923, 535403951, -248270081, 721355586
    .word 80669063, -109924104, -4397975, -63058784
    .word 645943881, -880198675, -35216041, -504932550
    .word 49927848, 7621383, 108322059, 8165342
    .word 399788800, 61026936, 867370570, 65382595
    .word -60227130, 6950770, 17265437, -133289705
    .word -482258559, 55657115, 138250067, -1067294774
    .word 70524667, -44930717, 65248887, -42779405
    .word 564714345, -359775119, 522469429, -342548852
    .word 15656549, -93476174, 13643119, 82666683
    .word 125367169, -748494657, 109244968, 661939485
    .word -86218267, -78624782, 105135269, -131895811
    .word -690378194, -629574646, 841852888, -1056133403
    .word -101445635, 27247953, -55711379, -24059250
    .word -812308768, 218183376, -446099447, -192650376
    .word 38508302, -16713572, 44620050, 31106196
    .word 308348717, -133831102, 357287505, 249077604
    .word 117282818, 127529581, 108363283, 69480692
    .word 939122333, 1021171555, 867700664, 556354892
    .word 89211554, -125509264, -123424163, -75320325
    .word 714346433, -1004994208, -988298114, -603114766
    .word 98779582, 102530469, -30284688, -127006851
    .word 790960799, 820995393, -242499518, -1016985883
    .word 86647139, -47115714, -125592923, 115732408
    .word 693812314, -377271113, -1005664093, 926707687
    .word -91292512, 48787577, 21503717, 18407937
    .word -731009352, 390658273, 172187378, 147398443
    .word 27452611, 114696136, -90601225, -58313495
    .word 219822140, 918409914, -725473989, -466935450
    .word 11829858, 8503222, 38996092, 33161431
    .word 94725588, 68088112, 312254612, 265534551
    .word -103684814, 130119858, 78764326, -15174007
    .word -830238615, 1041912760, 630692021, -121503295
    .word -7535252, -74066712, 26399281, 82083468
    .word -60337256, -593076672, 211387779, 657269490
    .word -24219832, -14769063, -60644106, -58292669
    .word -193936209, -118260775, -485597424, -466768690
    .word 131031477, -73590074, -98396246, -32412865
    .word 1049212395, -589260074, -787891301, -259540535
    .word -61607573, 49286927, -55100554, 35262159
    .word -493312223, 394656734, -441208369, 282355775
    .word -27189077, -102436473, -74015319, -32603135
    .word -217711936, -820242736, -592665151, -261064090
    .word 72528270, 100042935, 23994474, 57026227
    .word 580757858, 801076885, 192131693, 456627870
    .word 73897825, -29085217, -112670898, -29029669
    .word 591724338, -232894957, -902193163, -232450166
    .word 47684634, -92925991, -7257334, -40280196
    .word 381826643, -744089159, -58111875, -322536858
    .word -47802888, -68221036, -118240890, -6511761
    .word -382773542, -546268410, -946793932, -52141825
    .word -125642629, 75374392, -21366178, -120779709
    .word -1006062106, 603547698, -171086057, -967123096
    .word -5579678, 75312487, 73395119, -59143736
    .word -44678328, 603052004, 587699004, -473583465
    .word -37696621, 41413115, 68973800, 53730629
    .word -301849318, 331608515, 552296040, 430238926
    .word 109554834, 75596369, -66718795, -131146374
    .word 877241808, 605325141, -534239469, -1050132413
    .word -117118853, 114324131, -44106951, -109429078
    .word -937809411, 915431147, -353178952, -876234838
    .word 11556534, 87149123, 129075593, 51310676
    .word 92536992, 697831866, 1033550984, 410861561
    .word -66857025, 90770478, -11246390, -9190094
    .word -535346322, 726829253, -90053566, -73588124
    .word 106810059, -86936411, -74509335, -44327615
    .word 855263486, -696128610, -596620901, -354945881
    .word -47149573, -102762861, -63127495, -31625750
    .word -377542233, -822856232, -505482741, -253237845
    .word 34946194, 90523359, -40023679, -115013740
    .word 279825739, 724850490, -320482842, -920953074
    .word -81207529, -50074355, -33520655, 93555895
    .word -650255556, -400961930, -268410977, 749133009
    .word 19313376, -86926787, 19233623, 119069980
    .word 154648592, -696051548, 154009984, 953432730
    .word 70969271, 37955228, 16179799, -79409216
    .word 568274437, 303920070, 129557004, -635855869
    .word -53361571, -99966356, -71469016, 116217252
    .word -427283756, -800463691, -572276060, 930589993
    .word 74668608, -81151310, -61336270, -121806949
    .word 597896252, -649805392, -491139810, -975348547
    .word -517826, 106739365, -1136707, -126867444
    .word -4146404, 854697416, -9101989, -1015869605
    .word 7493350, 55783631, 32161878, -120592130
    .word 60001733, 446677992, 257530800, -965621089
    .word 38684943, 23491095, 7848978, -97794368
    .word 309763139, 188100971, 62849364, -783071865
    .word -40631894, 101848676, 30267968, -113273173
    .word -325353020, 815536051, 242365635, -907015778
    .word -12197401, 107435707, 127100008, -29933263
    .word -97668626, 860273256, 1017731822, -239685542
    .word 21905437, -9914932, -68196953, 70402277
    .word 175404083, -79392141, -546075569, 563734328
    .word 132042915, 94586246, 12121014, 132964501
    .word 1057311313, 757383370, 97056970, 1064690758
    .word 35688747, -107245760, -49108228, -74277499
    .word 285771607, -858752288, -393225832, -594764513
    .word -61183316, 12104239, -86933047, 47327117
    .word -489915057, 96922647, -696101674, 378963886
    .word -65054106, -56689086, 64127, -13000443
    .word -520909753, -453928270, 513486, -104098849
    .word -123045147, 126896891, 20593511, 34292915
    .word -985263208, 1016105396, 164899057, 274594718
    .word -99028319, 107470580, 35430037, -22479554
    .word -792952519, 860552496, 283700030, -180001227
    .word -60808987, -95592888, 80592456, -104322055
    .word -486917681, -765443886, 645330463, -835341215
    .word 111243726, 97087408, 32327996, 127253920
    .word 890765325, 777411002, 258860961, 1018964246
    .word 117280347, -5779063, -92354975, 65473101
    .word 939102547, -46274870, -739516845, 524264785
    .word 117716111, -84577637, -131523330, -87634572
    .word 942591853, -677241126, -1053150824, -701719016
    .word -27322793, 84822450, 114916571, -58397759
    .word -218782645, 679201425, 920175010, -467610180
    .word -10174116, 107545541, -8711543, 74046652
    .word -81467513, 861152734, -69756207, 592916045
    .word -118197593, -28852107, 99875254, -45281820
    .word -946447239, -231028368, 799734208, -362586517
    .word -133081615, -55638523, -81459572, 43902681
    .word -1065628528, -445516064, -652273748, 351543294
    .word -52904151, -28671455, 106742075, 116083663
    .word -423621043, -229581828, 854719116, 929520302
    .word -32736525, -82381820, -41681219, 72254939
    .word -262132188, -659658493, -333755313, 578569206
    .word -13409820, -44020041, 99951593, -82102829
    .word -107376866, -352483035, 800345479, -657424520
    .word 122207827, 118248782, 12393712, -43104572
    .word 978558509, 946857126, 99240553, -345152571
    .word -45188322, 104437245, 79937974, -105414074
    .word -361837847, 836263579, 640089809, -844085372
    .word -11493169, 946669, -22665292, -91488373
    .word -92029607, 7580292, -181488493, -732577676
    .word -19703519, 96454200, 71048957, -74945509
    .word -157772597, 772340696, 568912509, -600113490
    .word 77167541, -59003766, -67278519, -120676277
    .word 617906036, -472462679, -538721364, -966294882
    .word 99824256, -67301195, 112150625, 42208566
    .word 799325850, -538902938, 898027165, 337977955
    .word 113026608, 58100013, 25474641, -25955477
    .word 905041451, 465226029, 203983880, -207834093
    .word 37120380, 63145902, 17309046, 105785303
    .word 297235166, 505630132, 138599259, 847057926
    .word -82384359, -1080623, -81723397, -90355936
    .word -659678824, -8652906, -654386282, -723509878
    .word -68438368, -14476666, 81930901, 7271244
    .word -548008659, -115919455, 656047835, 58223257
    .word -84412109, -112820426, -3864158, 62700280
    .word -675915689, -903390483, -30941592, 502061890
    .word 66662577, -123867278, -88154528, 95873248
    .word 533789313, -991846283, -705882476, 767688821
    .word -20208756, 131188187, 97102957, 121396501
    .word -161818196, 1050467224, 777535508, 972061954
    .word 23989800, -49152372, -23940388, 28073269
    .word 192094267, -393579307, -191698609, 224791954
    .word 91275934, -120709379, -93883919, 103529735
    .word 730876607, -966559940, -751759606, 828996846
    .word 132655792, 56615983, -39833783, 108618454
    .word 1062218822, 453342910, -318962282, 869743903
    .word 84733956, -55128924, -56769602, -42681793
    .word 678492824, -441435537, -454572988, -341767240
    .word -66809971, -58910372, -18188289, -82692873
    .word -534969545, -471714842, -145639649, -662149197
    .word 124777948, -61007643, -71700971, -41070882
    .word 999138319, -488508385, -574133401, -328868143
    .word -40656706, -94576086, -71426222, -84880750
    .word -325551698, -757302016, -571933395, -679668252
    .word 60911892, 104047841, -69627446, -86898850
    .word 487741675, 833145492, -557530000, -695827847
    .word 49110978, 91978216, 16285376, 125998554
    .word 393247852, 736500011, 130402394, 1008912115
    .word 52087697, 95395588, 40548466, -21165696
    .word 417083426, 763864040, 324684985, -169480732
    .word -101135226, 18364226, 32876056, -64868132
    .word -809823220, 147048434, 263249459, -519420598
    .word -52838355, 80991402, -40852804, 73608895
    .word -423094193, 648524956, -327121920, 589410779
    .word -124076617, -28276908, -37879653, 63220765
    .word -993522529, -226422559, -303314916, 506229585
    .word 97765752, 92204696, -83970320, -99383426
    .word 782842727, 738313511, -672378138, -795795978
    .word -10830798, 117183471, -56504354, -42225288
    .word -86725784, 938326828, -452449060, -338111853
    .word -58781136, -91313194, 126009397, -4419809
    .word -470680007, -731174960, 1008998938, -35390873
    .word 106010364, 124437804, -41937284, 55781056
    .word 848860063, 996414673, -335805710, 446657373
    .word -62504296, -37775412, -128602858, 7378748
    .word -500492581, -302480224, -1029765639, 59084077
    .word 21732098, -123031731, 125000929, 67698652
    .word 174016100, -985155781, 1000923801, 542085508
    .word 20635213, -121691209, 36452717, 42218230
    .word 165232979, -974421778, 291888967, 338055338
    .word 85469388, 130195681, 85763158, -72578444
    .word 684381672, 1042519900, 686733985, -581159617
    .word 41679927, -110326737, -120467459, 31200895
    .word 333744967, -883422690, -964622807, 249835891
    .word 72317259, -124332856, -129848384, 16509516
    .word 579068223, -995574320, -1039738978, 132197158
    .word -20878002, 106043207, -102750258, -130568787
    .word -167177071, 849123048, -822755316, -1045507483
    .word -23831106, -91178756, 85451364, -75442587
    .word -190823551, -730098470, 684237347, -604093758
    .word 115318, 7427295, 59531795, -119972259
    .word 923389, 59472809, 476690782, -960657577
    .word 75824157, -56664781, -83734667, 132250814
    .word 607149115, -453733652, -670491187, 1058976030
    .word 10809303, -75127762, -70960723, 105161125
    .word 86553666, -601572850, -568205990, 842059926
    .word 70786149, -91147743, -93885298, -24500252
    .word 566808118, -729850139, -751770648, -196181625
    .word -19368815, 20494746, -35141878, -17248718
    .word -155092511, 164108213, -281392646, -138116193
    .word -90919950, 54668245, -17809591, -73943048
    .word -728026125, 437746727, -142607288, -592086453
    .word -77501245, 6096020, 419324, 116372989
    .word -620578114, 48812849, 3357666, 931837031
    .word 60291030, -31938621, -28156872, -61102051
    .word 482770228, -255743107, -225461391, -489264341
    .word -78395688, -70496200, 130272260, 71032937
    .word -627740215, -564486401, 1043133093, 568784231
    .word 13065637, -16681530, 11541351, -18564979
    .word 104620879, -133574531, 92415416, -148655930
    .word 30839063, -56444736, 45637939, 41892126
    .word 246938582, -451971679, 365438079, 335444115
    .word -87021233, -5553018, -114150274, 43633197
    .word -696807808, -44464853, -914039016, 349385447
    .word -107684629, -109763871, -29028609, -16220639
    .word -862266457, -878915636, -232441678, -129884024
    .word -86778241, 133683846, -66898892, 119545842
    .word -694862091, 1070450791, -535681565, 957243115
    .word -129587198, 129559397, 40531965, -113424747
    .word -1037647575, 1037424963, 324552856, -908229482
    .word 2571307, 10263692, -53265412, 30521509
    .word 20589306, 82184778, -426513779, 244395822
    .word 3394825, -85075594, 131017801, 103800393
    .word 27183487, -681228433, 1049102886, 831164094
    .word -50046376, 85777326, -12948261, -60045793
    .word -400737893, 686847433, -103681010, -480806534
    .word 43729975, 53994704, 45469558, 101534159
    .word 350160380, 432353462, 364089797, 813017609
    .word 79412175, 83975284, -39335076, 128894744
    .word 635879563, 672417886, -314968970, 1032102867
    .word 21864557, 72438798, -27265775, -122386462
    .word 175076743, 580041426, -218326083, -979988899
    .word 131191855, -37679162, 123172019, -125553555
    .word 1050496594, -301709518, 986279114, -1005348861
    .word -58092169, 3071829, -61830419, 41217089
    .word -465163220, 24597151, -495096625, 330038870
    .word 34372207, 125331131, 94884911, -127365596
    .word 275229635, 1003567838, 759774880, -1019858473
    .word -11122066, -88641232, -103400061, 40077087
    .word -89058063, -709779676, -827958504, 320910497
    .word 69067154, -9291741, -115267478, -123376357
    .word 553043556, -74402045, -922984838, -987915316
    .word -71538844, -20043268, -54713224, -48438629
    .word -572835196, -160493079, -438106889, -387864131
    .word 101968852, 120557731, -70962504, -109828264
    .word 816498340, 965345645, -568220251, -879431252
    .word 69665356, -118926046, -84497417, 6288841
    .word 557833558, -952280203, -676598778, 50356831
    .word -51369335, 3736540, 132327699, -10966784
    .word -411331263, 29919712, 1059591673, -87814668
    .word 115993760, -85261681, -105328238, -106476961
    .word 928800419, -682718493, -843398055, -852596260
    .word 120440770, -73282910, -110740804, -56184167
    .word 964409099, -586800510, -886738262, -449885217
    .word -117039122, -9595975, -67232454, 69737731
    .word -937170978, -76838147, -538352506, 558413088
    .word -107681526, -21405473, 118524314, -110570302
    .word -862241611, -171400705, 949063402, -885372996
    .word 14911442, 15243036, -78462362, -44951498
    .word 119400850, 122056033, -628274096, -359941519
    .word -48299165, -62558676, 49468983, 26350753
    .word -386747396, -500928019, 396114516, 210999199
    .word -82668523, -72240245, -78238903, -24544084
    .word -661954219, -578451546, -626484786, -196532602
    .word 71883285, -99870737, -14660987, -86606484
    .word 575593249, -799698038, -117395374, -693486776
    .word -68401765, 117979513, -72923450, -8531840
    .word -547715567, 944701000, -583922195, -68317266
    .word -63844756, -10113020, -13307025, 46391650
    .word -511226088, -80978298, -106553752, 371473293
    .word -751376, 57253021, -93609283, -87228892
    .word -6016516, 458443884, -749560504, -698470602
    .word -113527915, 31828072, 2548811, 38048862
    .word -909055582, 254857904, 20409173, 304669828
    .word -16565808, -78687427, 79883552, -8656448
    .word -132647906, -630076266, 639654034, -69315044
    .word -4920552, -87600491, -79985443, 108605277
    .word -39400488, -701446118, -640469909, 869638390
    .word 44439149, 58002287, 119085081, -21291244
    .word 355838971, 464443505, 953553649, -170486036
    .word -131751217, 71412591, 115507027, 85593204
    .word -1054975591, 571824247, 924902987, 685373107
.Lwntt_bottom4:
    .word 78522975, 628759444
    .word -78522975, -628759444
.Lwntt_crt:
    .word 33554432, 33554432, 33554432, 33554432
    .word -1868267581, -1064189974, 277381099, 540229622
    .word 1075560442, 0, 0, 0
    .word 962068292, -322185521, -1313960213, 841492403
    .word -2079041576, 0, 0, 0
    .word -63921036, -23031379, -21985169, -10472645
    .word -6284354, 0, 0, 0
.section .note.GNU-stack,"",%progbits
