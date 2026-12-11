// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: tmp/mull-large-campaign/32768/trial-0039/__6.sym.s; SHA-256: 9a41879e92fa5592acca38afb4224a04960b28c09b5dd84a35649b0bed5b829d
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
// Effective configuration: {"allow_renaming": true, "allow_reordering": true, "allow_spills": false, "allow_useless_instructions": true, "architecture_input_binding": "static", "callee_saved_gpr_pool": ["x19", "x20", "x21", "x22", "x23", "x24", "x25", "x26", "x27", "x28"], "combined_regions": ["slothy_zone0_begin", "slothy_zone10_begin", "slothy_zone11_begin", "slothy_zone12_begin", "slothy_zone1_begin", "slothy_zone2_begin", "slothy_zone7_begin", "slothy_zone8_begin", "slothy_zone9_begin"], "fixed_vector_regs": ["v23", "v24", "v25", "v26", "v28", "v29", "v30", "v31"], "functional_only": false, "hints": {"order_hint_orig_order": true, "rename_hint_orig_rename": true}, "inputs_are_outputs": false, "memory_output_contract": {"kind": "explicit per-word reads/writes annotations", "meaning": "Metadata-only memory state; no allocated CPU registers or spills", "outputs": ["hint_ntt_x0_0", "hint_ntt_x0_16", "hint_ntt_x0_24", "hint_ntt_x0_8", "hint_ntt_x11_0", "hint_ntt_x11_16", "hint_ntt_x11_32", "hint_ntt_x11_48", "hint_ntt_x11_52", "hint_ntt_x11_56", "hint_ntt_x11_60", "hint_ntt_x5_0", "hint_ntt_x5_16", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x5_52", "hint_ntt_x5_56", "hint_ntt_x5_60", "hint_ntt_x6_0", "hint_ntt_x6_16", "hint_ntt_x6_32", "hint_ntt_x6_48", "hint_ntt_x6_52", "hint_ntt_x6_56", "hint_ntt_x6_60", "hint_ntt_x8_0", "hint_ntt_x8_1024", "hint_ntt_x8_16", "hint_ntt_x8_2048", "hint_ntt_x8_3072", "hint_ntt_x8_32", "hint_ntt_x8_48", "hint_ntt_x8_52", "hint_ntt_x8_56", "hint_ntt_x8_60"]}, "mode": "window", "outputs": ["hint_ntt_x0_0", "hint_ntt_x0_16", "hint_ntt_x0_24", "hint_ntt_x0_8", "hint_ntt_x11_0", "hint_ntt_x11_16", "hint_ntt_x11_32", "hint_ntt_x11_48", "hint_ntt_x11_52", "hint_ntt_x11_56", "hint_ntt_x11_60", "hint_ntt_x5_0", "hint_ntt_x5_16", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x5_52", "hint_ntt_x5_56", "hint_ntt_x5_60", "hint_ntt_x6_0", "hint_ntt_x6_16", "hint_ntt_x6_32", "hint_ntt_x6_48", "hint_ntt_x6_52", "hint_ntt_x6_56", "hint_ntt_x6_60", "hint_ntt_x8_0", "hint_ntt_x8_1024", "hint_ntt_x8_16", "hint_ntt_x8_2048", "hint_ntt_x8_3072", "hint_ntt_x8_32", "hint_ntt_x8_48", "hint_ntt_x8_52", "hint_ntt_x8_56", "hint_ntt_x8_60", "v23", "v24", "v25", "v26", "v28", "v29", "v30", "v31", "x0", "x1", "x10", "x11", "x12", "x13", "x14", "x15", "x2", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "pass_scopes": {"scheduling": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}, {"begin": "slothy_zone2_begin", "end": "slothy_zone2_end"}, {"begin": "slothy_zone3_begin", "end": "slothy_zone3_end"}, {"begin": "slothy_zone4_begin", "end": "slothy_zone4_end"}, {"begin": "slothy_zone5_begin", "end": "slothy_zone5_end"}, {"begin": "slothy_zone6_begin", "end": "slothy_zone6_end"}, {"begin": "slothy_zone7_begin", "end": "slothy_zone7_end"}, {"begin": "slothy_zone8_begin", "end": "slothy_zone8_end"}, {"begin": "slothy_zone9_begin", "end": "slothy_zone9_end"}, {"begin": "slothy_zone10_begin", "end": "slothy_zone10_end"}, {"begin": "slothy_zone11_begin", "end": "slothy_zone11_end"}, {"begin": "slothy_zone12_begin", "end": "slothy_zone12_end"}]}}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "region_boundary_contract": "Explicit shared register state is reserved and declared live in every region", "region_jobs": 3, "region_live_gprs": ["x10", "x11", "x12", "x13", "x14", "x15", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "region_stages": [{"allocation": null, "mode": "combined", "region": ["slothy_zone0_begin", "slothy_zone0_end"], "window": null}, {"allocation": null, "mode": "combined", "region": ["slothy_zone1_begin", "slothy_zone1_end"], "window": null}, {"allocation": null, "mode": "combined", "region": ["slothy_zone2_begin", "slothy_zone2_end"], "window": null}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 65.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "9f61a586ec8de8a2aeb73425abf52885387c9173d6c436ba0988044e3d70b2a6", "definitions": 102}]}}, "mode": "window", "region": ["slothy_zone3_begin", "slothy_zone3_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5, "target_window_instructions": 24}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 65.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "5506919758fb7875298983bbad763d211e0180bd2aea8935ccedc707fa25b120", "definitions": 104}]}}, "mode": "window", "region": ["slothy_zone4_begin", "slothy_zone4_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5, "target_window_instructions": 24}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 65.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "1d73d5f1f082d6354dbd1540c2416628392c2d3ade91a543acec6c1ec60d114a", "definitions": 132}]}}, "mode": "window", "region": ["slothy_zone5_begin", "slothy_zone5_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5, "target_window_instructions": 24}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 65.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "a0066778bf61bdd38bb1740d2839c2a609ca60249367dfd73e191f28ea0ec51f", "definitions": 134}]}}, "mode": "window", "region": ["slothy_zone6_begin", "slothy_zone6_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 7.5, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5, "target_window_instructions": 24}}, {"allocation": null, "mode": "combined", "region": ["slothy_zone7_begin", "slothy_zone7_end"], "window": null}, {"allocation": null, "mode": "combined", "region": ["slothy_zone8_begin", "slothy_zone8_end"], "window": null}, {"allocation": null, "mode": "combined", "region": ["slothy_zone9_begin", "slothy_zone9_end"], "window": null}, {"allocation": null, "mode": "combined", "region": ["slothy_zone10_begin", "slothy_zone10_end"], "window": null}, {"allocation": null, "mode": "combined", "region": ["slothy_zone11_begin", "slothy_zone11_end"], "window": null}, {"allocation": null, "mode": "combined", "region": ["slothy_zone12_begin", "slothy_zone12_end"], "window": null}], "region_vector_outputs": ["v23", "v24", "v25", "v26", "v28", "v29", "v30", "v31"], "regions": [["slothy_zone0_begin", "slothy_zone0_end"], ["slothy_zone1_begin", "slothy_zone1_end"], ["slothy_zone2_begin", "slothy_zone2_end"], ["slothy_zone3_begin", "slothy_zone3_end"], ["slothy_zone4_begin", "slothy_zone4_end"], ["slothy_zone5_begin", "slothy_zone5_end"], ["slothy_zone6_begin", "slothy_zone6_end"], ["slothy_zone7_begin", "slothy_zone7_end"], ["slothy_zone8_begin", "slothy_zone8_end"], ["slothy_zone9_begin", "slothy_zone9_end"], ["slothy_zone10_begin", "slothy_zone10_end"], ["slothy_zone11_begin", "slothy_zone11_end"], ["slothy_zone12_begin", "slothy_zone12_end"]], "reserved_regs": ["flags", "hint_ntt_x0_0", "hint_ntt_x0_16", "hint_ntt_x0_24", "hint_ntt_x0_8", "hint_ntt_x11_0", "hint_ntt_x11_16", "hint_ntt_x11_32", "hint_ntt_x11_48", "hint_ntt_x11_52", "hint_ntt_x11_56", "hint_ntt_x11_60", "hint_ntt_x5_0", "hint_ntt_x5_16", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x5_52", "hint_ntt_x5_56", "hint_ntt_x5_60", "hint_ntt_x6_0", "hint_ntt_x6_16", "hint_ntt_x6_32", "hint_ntt_x6_48", "hint_ntt_x6_52", "hint_ntt_x6_56", "hint_ntt_x6_60", "hint_ntt_x8_0", "hint_ntt_x8_1024", "hint_ntt_x8_16", "hint_ntt_x8_2048", "hint_ntt_x8_3072", "hint_ntt_x8_32", "hint_ntt_x8_48", "hint_ntt_x8_52", "hint_ntt_x8_56", "hint_ntt_x8_60", "sp", "t0", "t00", "t01", "t02", "t03", "t04", "t05", "t06", "t07", "t0_0", "t0_1", "t0_10", "t0_11", "t0_12", "t0_13", "t0_14", "t0_15", "t0_2", "t0_3", "t0_4", "t0_5", "t0_6", "t0_7", "t0_8", "t0_9", "t1", "t10", "t10_0", "t10_1", "t10_10", "t10_11", "t10_12", "t10_13", "t10_14", "t10_15", "t10_2", "t10_3", "t10_4", "t10_5", "t10_6", "t10_7", "t10_8", "t10_9", "t11", "t11_0", "t11_1", "t11_10", "t11_11", "t11_12", "t11_13", "t11_14", "t11_15", "t11_2", "t11_3", "t11_4", "t11_5", "t11_6", "t11_7", "t11_8", "t11_9", "t12", "t12_0", "t12_1", "t12_10", "t12_11", "t12_12", "t12_13", "t12_14", "t12_15", "t12_2", "t12_3", "t12_4", "t12_5", "t12_6", "t12_7", "t12_8", "t12_9", "t13", "t13_0", "t13_1", "t13_10", "t13_11", "t13_12", "t13_13", "t13_14", "t13_15", "t13_2", "t13_3", "t13_4", "t13_5", "t13_6", "t13_7", "t13_8", "t13_9", "t14", "t14_0", "t14_1", "t14_10", "t14_11", "t14_12", "t14_13", "t14_14", "t14_15", "t14_2", "t14_3", "t14_4", "t14_5", "t14_6", "t14_7", "t14_8", "t14_9", "t15", "t15_0", "t15_1", "t15_10", "t15_11", "t15_12", "t15_13", "t15_14", "t15_15", "t15_2", "t15_3", "t15_4", "t15_5", "t15_6", "t15_7", "t15_8", "t15_9", "t16", "t17", "t18", "t19", "t1_0", "t1_1", "t1_10", "t1_11", "t1_12", "t1_13", "t1_14", "t1_15", "t1_2", "t1_3", "t1_4", "t1_5", "t1_6", "t1_7", "t1_8", "t1_9", "t2", "t20", "t21", "t22", "t23", "t24", "t25", "t26", "t27", "t28", "t29", "t2_0", "t2_1", "t2_10", "t2_11", "t2_12", "t2_13", "t2_14", "t2_15", "t2_2", "t2_3", "t2_4", "t2_5", "t2_6", "t2_7", "t2_8", "t2_9", "t3", "t30", "t31", "t32", "t33", "t34", "t35", "t36", "t37", "t38", "t39", "t3_0", "t3_1", "t3_10", "t3_11", "t3_12", "t3_13", "t3_14", "t3_15", "t3_2", "t3_3", "t3_4", "t3_5", "t3_6", "t3_7", "t3_8", "t3_9", "t4", "t40", "t41", "t42", "t43", "t44", "t45", "t46", "t47", "t48", "t49", "t4_0", "t4_1", "t4_10", "t4_11", "t4_12", "t4_13", "t4_14", "t4_15", "t4_2", "t4_3", "t4_4", "t4_5", "t4_6", "t4_7", "t4_8", "t4_9", "t5", "t50", "t51", "t52", "t53", "t54", "t55", "t56", "t57", "t58", "t59", "t5_0", "t5_1", "t5_10", "t5_11", "t5_12", "t5_13", "t5_14", "t5_15", "t5_2", "t5_3", "t5_4", "t5_5", "t5_6", "t5_7", "t5_8", "t5_9", "t6", "t60", "t61", "t62", "t63", "t64", "t65", "t66", "t67", "t68", "t69", "t6_0", "t6_1", "t6_10", "t6_11", "t6_12", "t6_13", "t6_14", "t6_15", "t6_2", "t6_3", "t6_4", "t6_5", "t6_6", "t6_7", "t6_8", "t6_9", "t7", "t70", "t71", "t72", "t73", "t74", "t75", "t76", "t77", "t78", "t79", "t7_0", "t7_1", "t7_10", "t7_11", "t7_12", "t7_13", "t7_14", "t7_15", "t7_2", "t7_3", "t7_4", "t7_5", "t7_6", "t7_7", "t7_8", "t7_9", "t8", "t80", "t81", "t82", "t83", "t84", "t85", "t86", "t87", "t88", "t89", "t8_0", "t8_1", "t8_10", "t8_11", "t8_12", "t8_13", "t8_14", "t8_15", "t8_2", "t8_3", "t8_4", "t8_5", "t8_6", "t8_7", "t8_8", "t8_9", "t9", "t90", "t91", "t92", "t93", "t94", "t95", "t96", "t97", "t98", "t99", "t9_0", "t9_1", "t9_10", "t9_11", "t9_12", "t9_13", "t9_14", "t9_15", "t9_2", "t9_3", "t9_4", "t9_5", "t9_6", "t9_7", "t9_8", "t9_9", "v10", "v11", "v12", "v13", "v14", "v15", "v23", "v24", "v25", "v26", "v28", "v29", "v30", "v31", "v8", "v9", "x0", "x1", "x10", "x11", "x12", "x13", "x14", "x15", "x18", "x2", "x29", "x3", "x30", "x4", "x5", "x6", "x7", "x8", "x9"], "seed": 42, "selfcheck": true, "selftest": false, "software_pipelining": false, "source_metadata": {"id": "mull_32768bits__6", "note": "Full limb digits with half-length transforms and direct five-prime recovery.", "parent": "mull_32768bits__5", "tags": "ntt, neon, dif-dit, crt5"}, "stalls_first_attempt": 32, "timeout_seconds_per_solver_call": 30.0, "variable_size": true, "workers": 5}
// Selfcheck passed. Callable correctness and speed are recorded in README.md.
// @id: mull_32768bits__6
// @tags: ntt, neon, dif-dit, crt5
// @parent: mull_32768bits__5
// @note: Full limb digits with half-length transforms and direct five-prime recovery.
// @wide-recipe: wide-ntt crt5 b4 u4 l29 columns select-outer fused-input ld2-input join-scale scale-tail shift peel-units wide-points mixed-stage vec-crt signed-crt stream-crt factor-crt shifted-carry twin-forward
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15
// @region-live-vectors: v23, v24, v25, v26, v28, v29, v30, v31
// @wide-ntt-gpr-pool: x19-x28
// Digits: 512 unsigned radix-2^64; transform length: 1024.
// Modulus 268369921; root 28242170; maximum spectrum magnitude 1359028378; public runs select the forward and point reductions. Partition normalization: 1. First inverse join sum bound: 2089269634.
// Modulus 268361729; root 179478578; maximum spectrum magnitude 1296199058; public runs select the forward and point reductions. Partition normalization: 0. First inverse join sum bound: 2043202020.
// Modulus 268271617; root 135968734; maximum spectrum magnitude 1368080045; public runs select the forward and point reductions. Partition normalization: 0. First inverse join sum bound: 2133873035.
// Modulus 268238849; root 133442585; maximum spectrum magnitude 1296686099; public runs select the forward and point reductions. Partition normalization: 0. First inverse join sum bound: 2062464483.
// Modulus 268189697; root 182596493; maximum spectrum magnitude 1389780461; public runs select the forward and point reductions. Partition normalization: 0. First inverse join sum bound: 2071529734.

.text
.p2align 6
.global mul32768
.type mul32768, %function
mul32768:
    stp x19, x20, [sp, #-96]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    str x30, [sp, #80]
    sub sp, sp, #6, lsl #12
    add x3, sp, #0
    add x4, x3, #1, lsl #12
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
    adr x7, .Lwntt_f0_pair1024
    mov x9, #256
    bl .Lwntt_partition1
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f0_pair1024
    mov x9, #256
    bl .Lwntt_partition1
    mov x5, x3
    mov x11, x4
    mov x6, #2048
    adr x7, .Lwntt_f0_256
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #1024
    adr x7, .Lwntt_f0_128
    mov x9, #2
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
    mov x5, x3
    mov x8, x4
    mov x9, #128
    adr x7, .Lwntt_bottom0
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
    mov x9, #32
    adr x7, .Lwntt_i0_8
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #128
    mov x9, #16
    adr x7, .Lwntt_i0_16
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #256
    mov x9, #8
    adr x7, .Lwntt_i0_32
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #512
    mov x9, #4
    adr x7, .Lwntt_i0_64
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #1024
    mov x9, #2
    adr x7, .Lwntt_i0_128
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #2048
    mov x9, #1
    adr x7, .Lwntt_i0_256
    bl .Lwntt_inverse
    mov x5, x3
    add x8, x4, #1, lsl #12
    mov x9, #256
    adr x7, .Lwntt_i0_pair1024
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
    adr x7, .Lwntt_f1_pair1024
    mov x9, #256
    bl .Lwntt_partition0
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f1_pair1024
    mov x9, #256
    bl .Lwntt_partition0
    mov x5, x3
    mov x11, x4
    mov x6, #2048
    adr x7, .Lwntt_f1_256
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x5, x3
    mov x11, x4
    mov x6, #1024
    adr x7, .Lwntt_f1_128
    mov x9, #2
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #512
    adr x7, .Lwntt_f1_64
    mov x9, #4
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
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x5, x3
    mov x6, #64
    mov x9, #32
    adr x7, .Lwntt_i1_8
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #128
    mov x9, #16
    adr x7, .Lwntt_i1_16
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #256
    mov x9, #8
    adr x7, .Lwntt_i1_32
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #512
    mov x9, #4
    adr x7, .Lwntt_i1_64
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #1024
    mov x9, #2
    adr x7, .Lwntt_i1_128
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #2048
    mov x9, #1
    adr x7, .Lwntt_i1_256
    bl .Lwntt_inverse
    mov x5, x3
    add x8, x4, #2, lsl #12
    mov x9, #256
    adr x7, .Lwntt_i1_pair1024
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
    adr x7, .Lwntt_f2_pair1024
    mov x9, #256
    bl .Lwntt_partition0
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f2_pair1024
    mov x9, #256
    bl .Lwntt_partition0
    mov x5, x3
    mov x11, x4
    mov x6, #2048
    adr x7, .Lwntt_f2_256
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x5, x3
    mov x11, x4
    mov x6, #1024
    adr x7, .Lwntt_f2_128
    mov x9, #2
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #512
    adr x7, .Lwntt_f2_64
    mov x9, #4
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #256
    adr x7, .Lwntt_f2_32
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
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x5, x3
    mov x6, #64
    mov x9, #32
    adr x7, .Lwntt_i2_8
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #128
    mov x9, #16
    adr x7, .Lwntt_i2_16
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #256
    mov x9, #8
    adr x7, .Lwntt_i2_32
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #512
    mov x9, #4
    adr x7, .Lwntt_i2_64
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #1024
    mov x9, #2
    adr x7, .Lwntt_i2_128
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #2048
    mov x9, #1
    adr x7, .Lwntt_i2_256
    bl .Lwntt_inverse
    mov x5, x3
    add x8, x4, #3, lsl #12
    mov x9, #256
    adr x7, .Lwntt_i2_pair1024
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
    adr x7, .Lwntt_f3_pair1024
    mov x9, #256
    bl .Lwntt_partition0
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f3_pair1024
    mov x9, #256
    bl .Lwntt_partition0
    mov x5, x3
    mov x11, x4
    mov x6, #2048
    adr x7, .Lwntt_f3_256
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x5, x3
    mov x11, x4
    mov x6, #1024
    adr x7, .Lwntt_f3_128
    mov x9, #2
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #512
    adr x7, .Lwntt_f3_64
    mov x9, #4
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #256
    adr x7, .Lwntt_f3_32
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
    mov x5, x3
    mov x8, x4
    mov x9, #128
    adr x7, .Lwntt_bottom3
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
    mov x9, #32
    adr x7, .Lwntt_i3_8
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #128
    mov x9, #16
    adr x7, .Lwntt_i3_16
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #256
    mov x9, #8
    adr x7, .Lwntt_i3_32
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #512
    mov x9, #4
    adr x7, .Lwntt_i3_64
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #1024
    mov x9, #2
    adr x7, .Lwntt_i3_128
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #2048
    mov x9, #1
    adr x7, .Lwntt_i3_256
    bl .Lwntt_inverse
    mov x5, x3
    add x8, x4, #4, lsl #12
    mov x9, #256
    adr x7, .Lwntt_i3_pair1024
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
    adr x7, .Lwntt_f4_pair1024
    mov x9, #256
    bl .Lwntt_partition0
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f4_pair1024
    mov x9, #256
    bl .Lwntt_partition0
    mov x5, x3
    mov x11, x4
    mov x6, #2048
    adr x7, .Lwntt_f4_256
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x5, x3
    mov x11, x4
    mov x6, #1024
    adr x7, .Lwntt_f4_128
    mov x9, #2
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #512
    adr x7, .Lwntt_f4_64
    mov x9, #4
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
    mov x9, #64
    bl .Lwntt_spectral_0000
    mov x5, x3
    mov x6, #64
    mov x9, #32
    adr x7, .Lwntt_i4_8
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #128
    mov x9, #16
    adr x7, .Lwntt_i4_16
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #256
    mov x9, #8
    adr x7, .Lwntt_i4_32
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #512
    mov x9, #4
    adr x7, .Lwntt_i4_64
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #1024
    mov x9, #2
    adr x7, .Lwntt_i4_128
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #2048
    mov x9, #1
    adr x7, .Lwntt_i4_256
    bl .Lwntt_inverse
    mov x5, x3
    mov x8, x4
    mov x9, #256
    adr x7, .Lwntt_i4_pair1024
    bl .Lwntt_join_fused
    mov x5, x4
    adr x7, .Lwntt_crt
    mov x11, #0
    mov x3, #0
    add x8, x4, #1, lsl #12
    add x6, x4, #2, lsl #12
    add x10, x4, #3, lsl #12
    add x12, x4, #4, lsl #12
    mov x9, #4096
    bl .Lwntt_pack
    b .Lwntt_restore_gprs
.Lwntt_partition0:
    add x8, x5, #2048
.Lwntt_partition0_loop:

    // Fuse the first two DIF layers and put the four quadrants in different lanes.
        slothy_zone0_begin:
                                               // Instructions:    47
                                               // Expected cycles: 59
                                               // Expected IPC:    0.80
                                               //
                                               // Cycle bound:     59.0
                                               // IPC bound:       0.80
                                               //
                                               // Wall time:     0.48s
                                               // User time:     0.48s
                                               //
                                               // -------------------- cycle (expected) -------------------->
                                               // 0                        25                       50
                                               // |------------------------|------------------------|--------
        ld2 {v4.4S, v5.4S}, [x5]               // *.......................................................... // @slothy:reads=["ntt_x5_0", "ntt_x5_16"]
        ldp q27, q6, [x7, #0]                  // ..*........................................................
        ldp q16, q17, [x7, #32]                // ...*.......................................................
        ld2 {v1.4S, v2.4S}, [x8]               // ....*...................................................... // @slothy:reads=["ntt_x8_0", "ntt_x8_16"]
        ldp q21, q22, [x7, #64]                // ......*....................................................
        eor v0.16B, v5.16B, v26.16B            // .........*.................................................
        urshr v3.4S, v4.4S, #28                // .........*.................................................
        sqrdmulh v7.4S, v0.4S, v24.4S          // ...........*...............................................
        mla v4.4S, v0.4S, v25.4S               // .............*.............................................
        eor v19.16B, v2.16B, v26.16B           // .............*.............................................
        urshr v2.4S, v1.4S, #28                // ..............*............................................
        sqrdmulh v0.4S, v19.4S, v24.4S         // ...............*...........................................
        add v20.4S, v3.4S, v7.4S               // ................*..........................................
        mls v4.4S, v20.4S, v28.4S              // ..................*........................................
        add v0.4S, v2.4S, v0.4S                // ....................*......................................
        mla v1.4S, v19.4S, v25.4S              // ....................*......................................
        mls v1.4S, v0.4S, v28.4S               // ......................*....................................
        add v0.4S, v4.4S, v23.4S               // .......................*...................................
        mul v3.4S, v0.4S, v27.4S               // .........................*.................................
        sqrdmulh v4.4S, v0.4S, v6.4S           // ...........................*...............................
        add v19.4S, v1.4S, v23.4S              // ...........................*...............................
        sqrdmulh v18.4S, v19.4S, v17.4S        // .............................*.............................
        add v27.4S, v0.4S, v19.4S              // .............................*.............................
        sub v1.4S, v0.4S, v19.4S               // ..............................*............................
        mul v5.4S, v19.4S, v16.4S              // ...............................*...........................
        mls v3.4S, v4.4S, v28.4S               // .................................*.........................
        mls v5.4S, v18.4S, v28.4S              // ...................................*.......................
        mul v17.4S, v1.4S, v21.4S              // .....................................*.....................
        sqrdmulh v7.4S, v1.4S, v22.4S          // .......................................*...................
        sub v1.4S, v3.4S, v5.4S                // ........................................*..................
        add v6.4S, v3.4S, v5.4S                // .........................................*.................
        sqrdmulh v19.4S, v1.4S, v22.4S         // ..........................................*................
        mls v17.4S, v7.4S, v28.4S              // ............................................*..............
        mul v18.4S, v1.4S, v21.4S              // ..............................................*............
        mls v18.4S, v19.4S, v28.4S             // ................................................*..........
        zip1 v16.4S, v27.4S, v17.4S            // .................................................*.........
        zip2 v22.4S, v27.4S, v17.4S            // ..................................................*........
        zip1 v27.4S, v6.4S, v18.4S             // .....................................................*.....
        zip2 v5.4S, v6.4S, v18.4S              // .....................................................*.....
        zip1 v21.2D, v16.2D, v27.2D            // .......................................................*...
        zip2 v20.2D, v16.2D, v27.2D            // .......................................................*...
        zip1 v1.2D, v22.2D, v5.2D              // ........................................................*..
        zip2 v22.2D, v22.2D, v5.2D             // ........................................................*..
        str q21, [x6]                          // .........................................................*. // @slothy:writes=["ntt_x6_0"]
        str q20, [x6, #16]                     // .........................................................*. // @slothy:writes=["ntt_x6_16"]
        str q1, [x6, #32]                      // ..........................................................* // @slothy:writes=["ntt_x6_32"]
        str q22, [x6, #48]                     // ..........................................................* // @slothy:writes=["ntt_x6_48"]

                                                                           // -------------------- cycle (expected) -------------------->
                                                                           // 0                        25                       50
                                                                           // |------------------------|------------------------|--------
        // ldp q<load_lo_1>, q<load_hi_2>, [x7, #0]                        // ..*........................................................
        // ldp q<load_lo_3>, q<load_hi_4>, [x7, #32]                       // ...*.......................................................
        // ldp q<load_lo_5>, q<load_hi_6>, [x7, #64]                       // ......*....................................................
        // ld2 {v<limbs_low_7>.4s, v<limbs_high_8>.4s}, [x5]               // *..........................................................
        // eor v<eor_9>.16b, v<limbs_high_8>.16b, v26.16b                  // .........*.................................................
        // urshr v<low_quotient_10>.4s, v<limbs_low_7>.4s, #28             // .........*.................................................
        // sqrdmulh v<sqrdmulh_11>.4s, v<eor_9>.4s, v24.4s                 // ...........*...............................................
        // add v<add_12>.4s, v<low_quotient_10>.4s, v<sqrdmulh_11>.4s      // ................*..........................................
        // mla v<limbs_low_7>.4s, v<eor_9>.4s, v25.4s                      // .............*.............................................
        // mls v<limbs_low_7>.4s, v<add_12>.4s, v28.4s                     // ..................*........................................
        // add v<add_13>.4s, v<limbs_low_7>.4s, v23.4s                     // .......................*...................................
        // mul v<mul_14>.4s, v<add_13>.4s, v<load_lo_1>.4s                 // .........................*.................................
        // sqrdmulh v<sqrdmulh_15>.4s, v<add_13>.4s, v<load_hi_2>.4s       // ...........................*...............................
        // mls v<mul_14>.4s, v<sqrdmulh_15>.4s, v28.4s                     // .................................*.........................
        // ld2 {v<limbs_low_16>.4s, v<limbs_high_17>.4s}, [x8]             // ....*......................................................
        // eor v<eor_18>.16b, v<limbs_high_17>.16b, v26.16b                // .............*.............................................
        // urshr v<low_quotient_19>.4s, v<limbs_low_16>.4s, #28            // ..............*............................................
        // sqrdmulh v<sqrdmulh_20>.4s, v<eor_18>.4s, v24.4s                // ...............*...........................................
        // add v<add_21>.4s, v<low_quotient_19>.4s, v<sqrdmulh_20>.4s      // ....................*......................................
        // mla v<limbs_low_16>.4s, v<eor_18>.4s, v25.4s                    // ....................*......................................
        // mls v<limbs_low_16>.4s, v<add_21>.4s, v28.4s                    // ......................*....................................
        // add v<add_22>.4s, v<limbs_low_16>.4s, v23.4s                    // ...........................*...............................
        // mul v<mul_23>.4s, v<add_22>.4s, v<load_lo_3>.4s                 // ...............................*...........................
        // sqrdmulh v<sqrdmulh_24>.4s, v<add_22>.4s, v<load_hi_4>.4s       // .............................*.............................
        // mls v<mul_23>.4s, v<sqrdmulh_24>.4s, v28.4s                     // ...................................*.......................
        // add v<add_25>.4s, v<add_13>.4s, v<add_22>.4s                    // .............................*.............................
        // sub v<sub_26>.4s, v<add_13>.4s, v<add_22>.4s                    // ..............................*............................
        // mul v<mul_27>.4s, v<sub_26>.4s, v<load_lo_5>.4s                 // .....................................*.....................
        // sqrdmulh v<sqrdmulh_28>.4s, v<sub_26>.4s, v<load_hi_6>.4s       // .......................................*...................
        // mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s                     // ............................................*..............
        // add v<add_29>.4s, v<mul_14>.4s, v<mul_23>.4s                    // .........................................*.................
        // sub v<sub_30>.4s, v<mul_14>.4s, v<mul_23>.4s                    // ........................................*..................
        // mul v<mul_31>.4s, v<sub_30>.4s, v<load_lo_5>.4s                 // ..............................................*............
        // sqrdmulh v<sqrdmulh_32>.4s, v<sub_30>.4s, v<load_hi_6>.4s       // ..........................................*................
        // mls v<mul_31>.4s, v<sqrdmulh_32>.4s, v28.4s                     // ................................................*..........
        // zip1 v<zip1_33>.4s, v<add_25>.4s, v<mul_27>.4s                  // .................................................*.........
        // zip2 v<zip2_34>.4s, v<add_25>.4s, v<mul_27>.4s                  // ..................................................*........
        // zip1 v<zip1_35>.4s, v<add_29>.4s, v<mul_31>.4s                  // .....................................................*.....
        // zip2 v<zip2_36>.4s, v<add_29>.4s, v<mul_31>.4s                  // .....................................................*.....
        // zip1 v<zip1_37>.2d, v<zip1_33>.2d, v<zip1_35>.2d                // .......................................................*...
        // zip2 v<zip2_38>.2d, v<zip1_33>.2d, v<zip1_35>.2d                // .......................................................*...
        // zip1 v<zip1_39>.2d, v<zip2_34>.2d, v<zip2_36>.2d                // ........................................................*..
        // zip2 v<zip2_40>.2d, v<zip2_34>.2d, v<zip2_36>.2d                // ........................................................*..
        // str q<zip1_37>, [x6]                                            // .........................................................*.
        // str q<zip2_38>, [x6, #16]                                       // .........................................................*.
        // str q<zip1_39>, [x6, #32]                                       // ..........................................................*
        // str q<zip2_40>, [x6, #48]                                       // ..........................................................*

        slothy_zone0_end:
    add x5, x5, #32
    add x8, x8, #32
    add x6, x6, #64
    add x7, x7, #96
    subs x9, x9, #4
    b.ne .Lwntt_partition0_loop
    ret
.Lwntt_partition1:
    add x8, x5, #2048
.Lwntt_partition1_loop:

    // Fuse the first two DIF layers and put the four quadrants in different lanes.
        slothy_zone1_begin:
                                              // Instructions:    51
                                              // Expected cycles: 62
                                              // Expected IPC:    0.82
                                              //
                                              // Cycle bound:     62.0
                                              // IPC bound:       0.82
                                              //
                                              // Wall time:     0.35s
                                              // User time:     0.35s
                                              //
                                              // --------------------- cycle (expected) ---------------------->
                                              // 0                        25                       50
                                              // |------------------------|------------------------|-----------
        ld2 {v6.4S, v7.4S}, [x5]              // *............................................................. // @slothy:reads=["ntt_x5_0", "ntt_x5_16"]
        ldp q0, q17, [x7, #0]                 // ..*...........................................................
        ldp q18, q2, [x7, #32]                // ...*..........................................................
        ld2 {v21.4S, v22.4S}, [x8]            // ....*......................................................... // @slothy:reads=["ntt_x8_0", "ntt_x8_16"]
        ldp q20, q3, [x7, #64]                // ......*.......................................................
        eor v4.16B, v7.16B, v26.16B           // .........*....................................................
        urshr v1.4S, v6.4S, #28               // .........*....................................................
        sqrdmulh v5.4S, v4.4S, v24.4S         // ...........*..................................................
        mla v6.4S, v4.4S, v25.4S              // .............*................................................
        eor v27.16B, v22.16B, v26.16B         // .............*................................................
        urshr v16.4S, v21.4S, #28             // ..............*...............................................
        sqrdmulh v4.4S, v27.4S, v24.4S        // ...............*..............................................
        add v7.4S, v1.4S, v5.4S               // ................*.............................................
        mls v6.4S, v7.4S, v28.4S              // ..................*...........................................
        add v7.4S, v16.4S, v4.4S              // ....................*.........................................
        mla v21.4S, v27.4S, v25.4S            // ....................*.........................................
        mls v21.4S, v7.4S, v28.4S             // ......................*.......................................
        add v1.4S, v6.4S, v23.4S              // .......................*......................................
        mul v22.4S, v1.4S, v0.4S              // .........................*....................................
        sqrdmulh v6.4S, v1.4S, v17.4S         // ...........................*..................................
        add v19.4S, v21.4S, v23.4S            // ...........................*..................................
        mul v27.4S, v19.4S, v18.4S            // .............................*................................
        add v18.4S, v1.4S, v19.4S             // .............................*................................
        sub v17.4S, v1.4S, v19.4S             // ..............................*...............................
        sqrdmulh v0.4S, v19.4S, v2.4S         // ...............................*..............................
        srshr v1.4S, v18.4S, #28              // ...............................*..............................
        mls v22.4S, v6.4S, v28.4S             // .................................*............................
        sqrdmulh v5.4S, v17.4S, v3.4S         // ...................................*..........................
        mls v27.4S, v0.4S, v28.4S             // .....................................*........................
        mul v4.4S, v17.4S, v20.4S             // .......................................*......................
        mls v4.4S, v5.4S, v28.4S              // .........................................*....................
        add v19.4S, v22.4S, v27.4S            // ..........................................*...................
        sub v7.4S, v22.4S, v27.4S             // ...........................................*..................
        mls v18.4S, v1.4S, v28.4S             // ...........................................*..................
        srshr v21.4S, v19.4S, #28             // ............................................*.................
        sqrdmulh v5.4S, v7.4S, v3.4S          // .............................................*................
        mul v7.4S, v7.4S, v20.4S              // ...............................................*..............
        zip1 v20.4S, v18.4S, v4.4S            // ................................................*.............
        mls v19.4S, v21.4S, v28.4S            // .................................................*............
        zip2 v2.4S, v18.4S, v4.4S             // .................................................*............
        mls v7.4S, v5.4S, v28.4S              // ...................................................*..........
        zip1 v6.4S, v19.4S, v7.4S             // ........................................................*.....
        zip2 v17.4S, v19.4S, v7.4S            // ........................................................*.....
        zip1 v1.2D, v20.2D, v6.2D             // ..........................................................*...
        zip2 v7.2D, v20.2D, v6.2D             // ..........................................................*...
        zip1 v27.2D, v2.2D, v17.2D            // ...........................................................*..
        zip2 v17.2D, v2.2D, v17.2D            // ...........................................................*..
        str q1, [x6]                          // ............................................................*. // @slothy:writes=["ntt_x6_0"]
        str q7, [x6, #16]                     // ............................................................*. // @slothy:writes=["ntt_x6_16"]
        str q27, [x6, #32]                    // .............................................................* // @slothy:writes=["ntt_x6_32"]
        str q17, [x6, #48]                    // .............................................................* // @slothy:writes=["ntt_x6_48"]

                                                                           // --------------------- cycle (expected) ---------------------->
                                                                           // 0                        25                       50
                                                                           // |------------------------|------------------------|-----------
        // ldp q<load_lo_1>, q<load_hi_2>, [x7, #0]                        // ..*...........................................................
        // ldp q<load_lo_3>, q<load_hi_4>, [x7, #32]                       // ...*..........................................................
        // ldp q<load_lo_5>, q<load_hi_6>, [x7, #64]                       // ......*.......................................................
        // ld2 {v<limbs_low_7>.4s, v<limbs_high_8>.4s}, [x5]               // *.............................................................
        // eor v<eor_9>.16b, v<limbs_high_8>.16b, v26.16b                  // .........*....................................................
        // urshr v<low_quotient_10>.4s, v<limbs_low_7>.4s, #28             // .........*....................................................
        // sqrdmulh v<sqrdmulh_11>.4s, v<eor_9>.4s, v24.4s                 // ...........*..................................................
        // add v<add_12>.4s, v<low_quotient_10>.4s, v<sqrdmulh_11>.4s      // ................*.............................................
        // mla v<limbs_low_7>.4s, v<eor_9>.4s, v25.4s                      // .............*................................................
        // mls v<limbs_low_7>.4s, v<add_12>.4s, v28.4s                     // ..................*...........................................
        // add v<add_13>.4s, v<limbs_low_7>.4s, v23.4s                     // .......................*......................................
        // mul v<mul_14>.4s, v<add_13>.4s, v<load_lo_1>.4s                 // .........................*....................................
        // sqrdmulh v<sqrdmulh_15>.4s, v<add_13>.4s, v<load_hi_2>.4s       // ...........................*..................................
        // mls v<mul_14>.4s, v<sqrdmulh_15>.4s, v28.4s                     // .................................*............................
        // ld2 {v<limbs_low_16>.4s, v<limbs_high_17>.4s}, [x8]             // ....*.........................................................
        // eor v<eor_18>.16b, v<limbs_high_17>.16b, v26.16b                // .............*................................................
        // urshr v<low_quotient_19>.4s, v<limbs_low_16>.4s, #28            // ..............*...............................................
        // sqrdmulh v<sqrdmulh_20>.4s, v<eor_18>.4s, v24.4s                // ...............*..............................................
        // add v<add_21>.4s, v<low_quotient_19>.4s, v<sqrdmulh_20>.4s      // ....................*.........................................
        // mla v<limbs_low_16>.4s, v<eor_18>.4s, v25.4s                    // ....................*.........................................
        // mls v<limbs_low_16>.4s, v<add_21>.4s, v28.4s                    // ......................*.......................................
        // add v<add_22>.4s, v<limbs_low_16>.4s, v23.4s                    // ...........................*..................................
        // mul v<mul_23>.4s, v<add_22>.4s, v<load_lo_3>.4s                 // .............................*................................
        // sqrdmulh v<sqrdmulh_24>.4s, v<add_22>.4s, v<load_hi_4>.4s       // ...............................*..............................
        // mls v<mul_23>.4s, v<sqrdmulh_24>.4s, v28.4s                     // .....................................*........................
        // add v<add_25>.4s, v<add_13>.4s, v<add_22>.4s                    // .............................*................................
        // sub v<sub_26>.4s, v<add_13>.4s, v<add_22>.4s                    // ..............................*...............................
        // mul v<mul_27>.4s, v<sub_26>.4s, v<load_lo_5>.4s                 // .......................................*......................
        // sqrdmulh v<sqrdmulh_28>.4s, v<sub_26>.4s, v<load_hi_6>.4s       // ...................................*..........................
        // mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s                     // .........................................*....................
        // add v<add_29>.4s, v<mul_14>.4s, v<mul_23>.4s                    // ..........................................*...................
        // sub v<sub_30>.4s, v<mul_14>.4s, v<mul_23>.4s                    // ...........................................*..................
        // mul v<mul_31>.4s, v<sub_30>.4s, v<load_lo_5>.4s                 // ...............................................*..............
        // sqrdmulh v<sqrdmulh_32>.4s, v<sub_30>.4s, v<load_hi_6>.4s       // .............................................*................
        // mls v<mul_31>.4s, v<sqrdmulh_32>.4s, v28.4s                     // ...................................................*..........
        // srshr v<reduce_quotient_33>.4s, v<add_25>.4s, #28               // ...............................*..............................
        // mls v<add_25>.4s, v<reduce_quotient_33>.4s, v28.4s              // ...........................................*..................
        // srshr v<reduce_quotient_34>.4s, v<add_29>.4s, #28               // ............................................*.................
        // mls v<add_29>.4s, v<reduce_quotient_34>.4s, v28.4s              // .................................................*............
        // zip1 v<zip1_35>.4s, v<add_25>.4s, v<mul_27>.4s                  // ................................................*.............
        // zip2 v<zip2_36>.4s, v<add_25>.4s, v<mul_27>.4s                  // .................................................*............
        // zip1 v<zip1_37>.4s, v<add_29>.4s, v<mul_31>.4s                  // ........................................................*.....
        // zip2 v<zip2_38>.4s, v<add_29>.4s, v<mul_31>.4s                  // ........................................................*.....
        // zip1 v<zip1_39>.2d, v<zip1_35>.2d, v<zip1_37>.2d                // ..........................................................*...
        // zip2 v<zip2_40>.2d, v<zip1_35>.2d, v<zip1_37>.2d                // ..........................................................*...
        // zip1 v<zip1_41>.2d, v<zip2_36>.2d, v<zip2_38>.2d                // ...........................................................*..
        // zip2 v<zip2_42>.2d, v<zip2_36>.2d, v<zip2_38>.2d                // ...........................................................*..
        // str q<zip1_39>, [x6]                                            // ............................................................*.
        // str q<zip2_40>, [x6, #16]                                       // ............................................................*.
        // str q<zip1_41>, [x6, #32]                                       // .............................................................*
        // str q<zip2_42>, [x6, #48]                                       // .............................................................*

        slothy_zone1_end:
    add x5, x5, #32
    add x8, x8, #32
    add x6, x6, #64
    add x7, x7, #96
    subs x9, x9, #4
    b.ne .Lwntt_partition1_loop
    ret
.Lwntt_join_fused:

    // Return to natural coefficient order while performing the final two inverse layers.
        slothy_zone2_begin:
                                              // Instructions:    45
                                              // Expected cycles: 52
                                              // Expected IPC:    0.87
                                              //
                                              // Cycle bound:     52.0
                                              // IPC bound:       0.87
                                              //
                                              // Wall time:     0.43s
                                              // User time:     0.43s
                                              //
                                              // ---------------- cycle (expected) ----------------->
                                              // 0                        25                       50
                                              // |------------------------|------------------------|-
        ldr q21, [x5]                         // *................................................... // @slothy:reads=["ntt_x5_0"]
        ldr q0, [x5, #16]                     // *................................................... // @slothy:reads=["ntt_x5_16"]
        ldr q6, [x5, #32]                     // .*.................................................. // @slothy:reads=["ntt_x5_32"]
        ldr q20, [x5, #48]                    // .*.................................................. // @slothy:reads=["ntt_x5_48"]
        ldp q3, q7, [x7, #0]                  // ..*.................................................
        ldp q22, q16, [x7, #32]               // ...*................................................
        zip1 v2.4S, v21.4S, v0.4S             // ....*...............................................
        zip2 v0.4S, v21.4S, v0.4S             // ....*...............................................
        ldp q4, q17, [x7, #64]                // ....*...............................................
        zip1 v1.4S, v6.4S, v20.4S             // .....*..............................................
        zip2 v27.4S, v6.4S, v20.4S            // .....*..............................................
        zip1 v20.2D, v2.2D, v1.2D             // .......*............................................
        zip2 v1.2D, v2.2D, v1.2D              // .......*............................................
        zip1 v2.2D, v0.2D, v27.2D             // ........*...........................................
        zip2 v5.2D, v0.2D, v27.2D             // ........*...........................................
        sqrdmulh v6.4S, v1.4S, v17.4S         // .........*..........................................
        mul v19.4S, v1.4S, v4.4S              // ...........*........................................
        sqrdmulh v17.4S, v5.4S, v17.4S        // .............*......................................
        mls v19.4S, v6.4S, v28.4S             // ...............*....................................
        mul v27.4S, v5.4S, v4.4S              // .................*..................................
        mls v27.4S, v17.4S, v28.4S            // ...................*................................
        add v1.4S, v20.4S, v19.4S             // ....................*...............................
        sub v4.4S, v20.4S, v19.4S             // .....................*..............................
        mul v19.4S, v1.4S, v30.4S             // ......................*.............................
        add v17.4S, v2.4S, v27.4S             // ........................*...........................
        sqrdmulh v6.4S, v1.4S, v31.4S         // ........................*...........................
        sub v2.4S, v2.4S, v27.4S              // .........................*..........................
        mul v27.4S, v4.4S, v30.4S             // ..........................*.........................
        sqrdmulh v20.4S, v4.4S, v31.4S        // ............................*.......................
        mls v19.4S, v6.4S, v28.4S             // ..............................*.....................
        mul v21.4S, v17.4S, v3.4S             // ................................*...................
        mls v27.4S, v20.4S, v28.4S            // ..................................*.................
        sqrdmulh v4.4S, v17.4S, v7.4S         // ....................................*...............
        sqrdmulh v20.4S, v2.4S, v16.4S        // ......................................*.............
        mul v16.4S, v2.4S, v22.4S             // ........................................*...........
        mls v21.4S, v4.4S, v28.4S             // ..........................................*.........
        mls v16.4S, v20.4S, v28.4S            // ............................................*.......
        add v6.4S, v19.4S, v21.4S             // ...............................................*....
        sub v4.4S, v19.4S, v21.4S             // ...............................................*....
        add v22.4S, v27.4S, v16.4S            // .................................................*..
        sub v18.4S, v27.4S, v16.4S            // .................................................*..
        str q6, [x8]                          // .................................................*.. // @slothy:writes=["ntt_x8_0"]
        str q4, [x8, #2048]                   // .................................................*.. // @slothy:writes=["ntt_x8_2048"]
        str q22, [x8, #1024]                  // ...................................................* // @slothy:writes=["ntt_x8_1024"]
        str q18, [x8, #3072]                  // ...................................................* // @slothy:writes=["ntt_x8_3072"]

                                                                            // ---------------- cycle (expected) ----------------->
                                                                            // 0                        25                       50
                                                                            // |------------------------|------------------------|-
        // ldr q<input_1>, [x5]                                             // *...................................................
        // ldr q<input_2>, [x5, #16]                                        // *...................................................
        // ldr q<input_3>, [x5, #32]                                        // .*..................................................
        // ldr q<input_4>, [x5, #48]                                        // .*..................................................
        // zip1 v<zip1_5>.4s, v<input_1>.4s, v<input_2>.4s                  // ....*...............................................
        // zip2 v<zip2_6>.4s, v<input_1>.4s, v<input_2>.4s                  // ....*...............................................
        // zip1 v<zip1_7>.4s, v<input_3>.4s, v<input_4>.4s                  // .....*..............................................
        // zip2 v<zip2_8>.4s, v<input_3>.4s, v<input_4>.4s                  // .....*..............................................
        // zip1 v<zip1_9>.2d, v<zip1_5>.2d, v<zip1_7>.2d                    // .......*............................................
        // zip2 v<zip2_10>.2d, v<zip1_5>.2d, v<zip1_7>.2d                   // .......*............................................
        // zip1 v<zip1_11>.2d, v<zip2_6>.2d, v<zip2_8>.2d                   // ........*...........................................
        // zip2 v<zip2_12>.2d, v<zip2_6>.2d, v<zip2_8>.2d                   // ........*...........................................
        // ldp q<load_lo_13>, q<load_hi_14>, [x7, #0]                       // ..*.................................................
        // ldp q<load_lo_15>, q<load_hi_16>, [x7, #32]                      // ...*................................................
        // ldp q<load_lo_17>, q<load_hi_18>, [x7, #64]                      // ....*...............................................
        // mul v<mul_19>.4s, v<zip2_10>.4s, v<load_lo_17>.4s                // ...........*........................................
        // sqrdmulh v<sqrdmulh_20>.4s, v<zip2_10>.4s, v<load_hi_18>.4s      // .........*..........................................
        // mls v<mul_19>.4s, v<sqrdmulh_20>.4s, v28.4s                      // ...............*....................................
        // add v<add_21>.4s, v<zip1_9>.4s, v<mul_19>.4s                     // ....................*...............................
        // sub v<sub_22>.4s, v<zip1_9>.4s, v<mul_19>.4s                     // .....................*..............................
        // mul v<mul_23>.4s, v<zip2_12>.4s, v<load_lo_17>.4s                // .................*..................................
        // sqrdmulh v<sqrdmulh_24>.4s, v<zip2_12>.4s, v<load_hi_18>.4s      // .............*......................................
        // mls v<mul_23>.4s, v<sqrdmulh_24>.4s, v28.4s                      // ...................*................................
        // add v<add_25>.4s, v<zip1_11>.4s, v<mul_23>.4s                    // ........................*...........................
        // sub v<sub_26>.4s, v<zip1_11>.4s, v<mul_23>.4s                    // .........................*..........................
        // mul v<mul_27>.4s, v<add_21>.4s, v30.4s                           // ......................*.............................
        // sqrdmulh v<sqrdmulh_28>.4s, v<add_21>.4s, v31.4s                 // ........................*...........................
        // mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s                      // ..............................*.....................
        // mul v<mul_29>.4s, v<sub_22>.4s, v30.4s                           // ..........................*.........................
        // sqrdmulh v<sqrdmulh_30>.4s, v<sub_22>.4s, v31.4s                 // ............................*.......................
        // mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s                      // ..................................*.................
        // mul v<mul_31>.4s, v<add_25>.4s, v<load_lo_13>.4s                 // ................................*...................
        // sqrdmulh v<sqrdmulh_32>.4s, v<add_25>.4s, v<load_hi_14>.4s       // ....................................*...............
        // mls v<mul_31>.4s, v<sqrdmulh_32>.4s, v28.4s                      // ..........................................*.........
        // add v<add_33>.4s, v<mul_27>.4s, v<mul_31>.4s                     // ...............................................*....
        // sub v<sub_34>.4s, v<mul_27>.4s, v<mul_31>.4s                     // ...............................................*....
        // mul v<mul_35>.4s, v<sub_26>.4s, v<load_lo_15>.4s                 // ........................................*...........
        // sqrdmulh v<sqrdmulh_36>.4s, v<sub_26>.4s, v<load_hi_16>.4s       // ......................................*.............
        // mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s                      // ............................................*.......
        // add v<add_37>.4s, v<mul_29>.4s, v<mul_35>.4s                     // .................................................*..
        // sub v<sub_38>.4s, v<mul_29>.4s, v<mul_35>.4s                     // .................................................*..
        // str q<add_33>, [x8]                                              // .................................................*..
        // str q<add_37>, [x8, #1024]                                       // ...................................................*
        // str q<sub_34>, [x8, #2048]                                       // .................................................*..
        // str q<sub_38>, [x8, #3072]                                       // ...................................................*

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
        ldp w19, w20, [x11, #48]              // ...................*.................. // @slothy:reads=["ntt_x11_48", "ntt_x11_52"]
        ldp w21, w22, [x6, #48]               // ....................*................. // @slothy:reads=["ntt_x6_48", "ntt_x6_52"]
        add v3.4S, v1.4S, v2.4S               // ....................*.................
        sub v1.4S, v1.4S, v2.4S               // ....................*.................
        add w23, w19, w21                     // ....................*.................
        mul v2.4S, v1.4S, v0.S[2]             // .....................*................
        sub w19, w19, w21                     // .....................*................
        smaddl x21, w19, w17, x13             // .....................*................
        sqrdmulh v0.4S, v1.4S, v0.S[3]        // .....................*................
        mul w19, w19, w16                     // ......................*...............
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
        // ldp w19, w20, [x11, #48]            // ...................*...................
        // ldp w21, w22, [x6, #48]             // ....................*..................
        // add v3.4S, v1.4S, v2.4S             // ....................*..................
        // add w23, w19, w21                   // ....................*..................
        // sub v1.4S, v1.4S, v2.4S             // ....................*..................
        // sub w19, w19, w21                   // .....................*.................
        // mul v2.4S, v1.4S, v0.S[2]           // .....................*.................
        // smaddl x21, w19, w17, x13           // .....................*.................
        // mul w19, w19, w16                   // ......................*................
        // sqrdmulh v0.4S, v1.4S, v0.S[3]      // .....................*.................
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
        ldr q16, [x7]                           // *............................. // @slothy:reads=["ntt_x7_0"]
        ldr q18, [x8, #16]                      // *............................. // @slothy:reads=["ntt_x8_16"]
        ldp w25, w23, [x7, #24]                 // .*............................ // @slothy:reads=["ntt_x7_24", "ntt_x7_28"]
        ldr q3, [x8, #32]                       // .*............................ // @slothy:reads=["ntt_x8_32"]
        ldr q21, [x7, #16]                      // ..*........................... // @slothy:reads=["ntt_x7_16"]
        ldp w21, w20, [x8, #48]                 // ..*........................... // @slothy:reads=["ntt_x8_48", "ntt_x8_52"]
        ldr q1, [x5, #16]                       // ...*.......................... // @slothy:reads=["ntt_x5_16"]
        ldr q27, [x8]                           // ...*.......................... // @slothy:reads=["ntt_x8_0"]
        ldp w28, w26, [x5, #56]                 // ....*......................... // @slothy:reads=["ntt_x5_56", "ntt_x5_60"]
        ldp w24, w16, [x8, #56]                 // ....*......................... // @slothy:reads=["ntt_x8_56", "ntt_x8_60"]
        sqrdmulh v7.4S, v18.4S, v16.S[3]        // ....*.........................
        ldr q17, [x5]                           // .....*........................ // @slothy:reads=["ntt_x5_0"]
        ldr q20, [x5, #32]                      // .....*........................ // @slothy:reads=["ntt_x5_32"]
        smaddl x22, w21, w23, x13               // ......*.......................
        ldp w27, w17, [x5, #48]                 // ......*....................... // @slothy:reads=["ntt_x5_48", "ntt_x5_52"]
        sqrdmulh v0.4S, v3.4S, v21.S[1]         // ......*.......................
        mul w21, w21, w25                       // .......*......................
        srshr v2.4S, v27.4S, #28                // .......*......................
        mul v19.4S, v18.4S, v16.S[2]            // ........*.....................
        smaddl x19, w20, w23, x13               // ........*.....................
        asr x22, x22, #31                       // ........*.....................
        msub w21, w22, w14, w21                 // .........*....................
        mul w20, w20, w25                       // ..........*...................
        asr x19, x19, #31                       // ..........*...................
        mls v27.4S, v2.4S, v28.4S               // ..........*...................
        add w22, w27, w21                       // ...........*..................
        sub w27, w27, w21                       // ...........*..................
        mul w21, w24, w25                       // ...........*..................
        mul v16.4S, v3.4S, v21.S[0]             // ............*.................
        msub w20, w19, w14, w20                 // ............*.................
        smaddl x24, w24, w23, x13               // .............*................
        mls v19.4S, v7.4S, v28.4S               // ..............*...............
        add w19, w17, w20                       // ..............*...............
        sub w17, w17, w20                       // ..............*...............
        smaddl x20, w16, w23, x13               // ..............*...............
        sub v4.4S, v17.4S, v27.4S               // ...............*..............
        stp w27, w17, [x8, #48]                 // ...............*.............. // @slothy:writes=["ntt_x8_48", "ntt_x8_52"]
        asr x24, x24, #31                       // ...............*..............
        mul w27, w16, w25                       // ...............*..............
        stp w22, w19, [x5, #48]                 // ................*............. // @slothy:writes=["ntt_x5_48", "ntt_x5_52"]
        msub w21, w24, w14, w21                 // ................*.............
        mls v16.4S, v0.4S, v28.4S               // ................*.............
        asr x23, x20, #31                       // ................*.............
        str q4, [x8]                            // .................*............ // @slothy:writes=["ntt_x8_0"]
        add v0.4S, v17.4S, v27.4S               // .................*............
        msub w22, w23, w14, w27                 // .................*............
        add w19, w28, w21                       // ..................*...........
        sub w24, w28, w21                       // ..................*...........
        str q0, [x5]                            // ...................*.......... // @slothy:writes=["ntt_x5_0"]
        add v7.4S, v1.4S, v19.4S                // ...................*..........
        sub w28, w26, w22                       // ...................*..........
        stp w24, w28, [x8, #56]                 // ....................*......... // @slothy:writes=["ntt_x8_56", "ntt_x8_60"]
        sub v18.4S, v1.4S, v19.4S               // ....................*.........
        str q7, [x5, #16]                       // .....................*........ // @slothy:writes=["ntt_x5_16"]
        add v6.4S, v20.4S, v16.4S               // .....................*........
        sub v1.4S, v20.4S, v16.4S               // .....................*........
        add w17, w26, w22                       // .....................*........
        str q18, [x8, #16]                      // ......................*....... // @slothy:writes=["ntt_x8_16"]
        stp w19, w17, [x5, #56]                 // ......................*....... // @slothy:writes=["ntt_x5_56", "ntt_x5_60"]
        str q1, [x8, #32]                       // .......................*...... // @slothy:writes=["ntt_x8_32"]
        str q6, [x5, #32]                       // .......................*...... // @slothy:writes=["ntt_x5_32"]

                                                                                        // ------ cycle (expected) ------>
                                                                                        // 0                        25
                                                                                        // |------------------------|-----
        // ldp w<column_word_20>, w<column_word_21>, [x7, #24]                          // .*.............................
        // ldr q<input_1>, [x7]                                                         // *..............................
        // ldp w<column_word_22>, w<column_word_23>, [x5, #48]                          // ......*........................
        // ldr q<input_2>, [x5]                                                         // .....*.........................
        // ldp w<column_word_24>, w<column_word_25>, [x8, #48]                          // ..*............................
        // ldr q<input_3>, [x8]                                                         // ...*...........................
        // smaddl x<rounded_product_26>, w<column_word_24>, w<column_word_21>, x13      // ......*........................
        // srshr v<reduce_quotient_4>.4s, v<input_3>.4s, #28                            // .......*.......................
        // mul w<mul_28>, w<column_word_24>, w<column_word_20>                          // .......*.......................
        // mls v<input_3>.4s, v<reduce_quotient_4>.4s, v28.4s                           // ..........*....................
        // asr x<quotient_27>, x<rounded_product_26>, #31                               // ........*......................
        // msub w<msub_29>, w<quotient_27>, w14, w<mul_28>                              // .........*.....................
        // add v<add_5>.4s, v<input_2>.4s, v<input_3>.4s                                // .................*.............
        // add w<add_30>, w<column_word_22>, w<msub_29>                                 // ...........*...................
        // sub v<sub_6>.4s, v<input_2>.4s, v<input_3>.4s                                // ...............*...............
        // sub w<sub_31>, w<column_word_22>, w<msub_29>                                 // ...........*...................
        // str q<add_5>, [x5]                                                           // ...................*...........
        // smaddl x<rounded_product_32>, w<column_word_25>, w<column_word_21>, x13      // ........*......................
        // str q<sub_6>, [x8]                                                           // .................*.............
        // mul w<mul_34>, w<column_word_25>, w<column_word_20>                          // ..........*....................
        // ldr q<input_7>, [x5, #16]                                                    // ...*...........................
        // asr x<quotient_33>, x<rounded_product_32>, #31                               // ..........*....................
        // ldr q<input_8>, [x8, #16]                                                    // *..............................
        // msub w<msub_35>, w<quotient_33>, w14, w<mul_34>                              // ............*..................
        // add w<add_36>, w<column_word_23>, w<msub_35>                                 // ..............*................
        // mul v<column_product_9>.4s, v<input_8>.4s, v<input_1>.s[2]                   // ........*......................
        // sub w<sub_37>, w<column_word_23>, w<msub_35>                                 // ..............*................
        // sqrdmulh v<column_quotient_10>.4s, v<input_8>.4s, v<input_1>.s[3]            // ....*..........................
        // stp w<add_30>, w<add_36>, [x5, #48]                                          // ................*..............
        // mls v<column_product_9>.4s, v<column_quotient_10>.4s, v28.4s                 // ..............*................
        // stp w<sub_31>, w<sub_37>, [x8, #48]                                          // ...............*...............
        // add v<add_11>.4s, v<input_7>.4s, v<column_product_9>.4s                      // ...................*...........
        // ldp w<column_word_38>, w<column_word_39>, [x5, #56]                          // ....*..........................
        // sub v<sub_12>.4s, v<input_7>.4s, v<column_product_9>.4s                      // ....................*..........
        // ldp w<column_word_40>, w<column_word_41>, [x8, #56]                          // ....*..........................
        // smaddl x<rounded_product_42>, w<column_word_40>, w<column_word_21>, x13      // .............*.................
        // str q<add_11>, [x5, #16]                                                     // .....................*.........
        // mul w<mul_44>, w<column_word_40>, w<column_word_20>                          // ...........*...................
        // str q<sub_12>, [x8, #16]                                                     // ......................*........
        // asr x<quotient_43>, x<rounded_product_42>, #31                               // ...............*...............
        // ldr q<input_13>, [x7, #16]                                                   // ..*............................
        // msub w<msub_45>, w<quotient_43>, w14, w<mul_44>                              // ................*..............
        // ldr q<input_14>, [x5, #32]                                                   // .....*.........................
        // add w<add_46>, w<column_word_38>, w<msub_45>                                 // ..................*............
        // ldr q<input_15>, [x8, #32]                                                   // .*.............................
        // sub w<sub_47>, w<column_word_38>, w<msub_45>                                 // ..................*............
        // mul v<column_product_16>.4s, v<input_15>.4s, v<input_13>.s[0]                // ............*..................
        // smaddl x<rounded_product_48>, w<column_word_41>, w<column_word_21>, x13      // ..............*................
        // mul w<mul_50>, w<column_word_41>, w<column_word_20>                          // ...............*...............
        // sqrdmulh v<column_quotient_17>.4s, v<input_15>.4s, v<input_13>.s[1]          // ......*........................
        // asr x<quotient_49>, x<rounded_product_48>, #31                               // ................*..............
        // mls v<column_product_16>.4s, v<column_quotient_17>.4s, v28.4s                // ................*..............
        // msub w<msub_51>, w<quotient_49>, w14, w<mul_50>                              // .................*.............
        // add v<add_18>.4s, v<input_14>.4s, v<column_product_16>.4s                    // .....................*.........
        // add w<add_52>, w<column_word_39>, w<msub_51>                                 // .....................*.........
        // sub v<sub_19>.4s, v<input_14>.4s, v<column_product_16>.4s                    // .....................*.........
        // sub w<sub_53>, w<column_word_39>, w<msub_51>                                 // ...................*...........
        // str q<add_18>, [x5, #32]                                                     // .......................*.......
        // stp w<add_46>, w<add_52>, [x5, #56]                                          // ......................*........
        // str q<sub_19>, [x8, #32]                                                     // .......................*.......
        // stp w<sub_47>, w<sub_53>, [x8, #56]                                          // ....................*..........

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
                                                // Wall time:     0.35s
                                                // User time:     0.35s
                                                //
                                                // ----- cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|----
        ldr q22, [x7]                           // *............................. // @slothy:reads=["ntt_x7_0"]
        ldr q27, [x8, #16]                      // *............................. // @slothy:reads=["ntt_x8_16"]
        ldp w25, w23, [x7, #24]                 // .*............................ // @slothy:reads=["ntt_x7_24", "ntt_x7_28"]
        ldr q3, [x5]                            // .*............................ // @slothy:reads=["ntt_x5_0"]
        ldp w28, w22, [x8, #48]                 // ..*........................... // @slothy:reads=["ntt_x8_48", "ntt_x8_52"]
        ldr q6, [x8]                            // ..*........................... // @slothy:reads=["ntt_x8_0"]
        ldr q7, [x5, #16]                       // ...*.......................... // @slothy:reads=["ntt_x5_16"]
        ldp w27, w16, [x8, #56]                 // ...*.......................... // @slothy:reads=["ntt_x8_56", "ntt_x8_60"]
        ldp w21, w26, [x5, #56]                 // ....*......................... // @slothy:reads=["ntt_x5_56", "ntt_x5_60"]
        mul v16.4S, v27.4S, v22.S[2]            // ....*.........................
        ldr q2, [x7, #16]                       // .....*........................ // @slothy:reads=["ntt_x7_16"]
        ldr q21, [x5, #32]                      // .....*........................ // @slothy:reads=["ntt_x5_32"]
        smaddl x20, w28, w23, x13               // ......*.......................
        ldp w19, w17, [x5, #48]                 // ......*....................... // @slothy:reads=["ntt_x5_48", "ntt_x5_52"]
        ldr q0, [x8, #32]                       // ......*....................... // @slothy:reads=["ntt_x8_32"]
        mul v19.4S, v6.4S, v22.S[0]             // ......*.......................
        mul w24, w28, w25                       // .......*......................
        asr x28, x20, #31                       // ........*.....................
        sqrdmulh v6.4S, v6.4S, v22.S[1]         // ........*.....................
        smaddl x20, w22, w23, x13               // ........*.....................
        msub w24, w28, w14, w24                 // .........*....................
        sqrdmulh v20.4S, v0.4S, v2.S[1]         // ..........*...................
        mul w22, w22, w25                       // ..........*...................
        asr x20, x20, #31                       // ..........*...................
        add w28, w19, w24                       // ...........*..................
        sub w19, w19, w24                       // ...........*..................
        smaddl x24, w27, w23, x13               // ...........*..................
        msub w20, w20, w14, w22                 // ............*.................
        sqrdmulh v5.4S, v27.4S, v22.S[3]        // ............*.................
        mul w22, w27, w25                       // .............*................
        asr x24, x24, #31                       // .............*................
        add w27, w17, w20                       // ..............*...............
        mls v19.4S, v6.4S, v28.4S               // ..............*...............
        sub w17, w17, w20                       // ..............*...............
        smaddl x20, w16, w23, x13               // ..............*...............
        stp w28, w27, [x5, #48]                 // ...............*.............. // @slothy:writes=["ntt_x5_48", "ntt_x5_52"]
        stp w19, w17, [x8, #48]                 // ...............*.............. // @slothy:writes=["ntt_x8_48", "ntt_x8_52"]
        msub w28, w24, w14, w22                 // ...............*..............
        mul w25, w16, w25                       // ................*.............
        mul v27.4S, v0.4S, v2.S[0]              // ................*.............
        asr x20, x20, #31                       // ................*.............
        add w24, w21, w28                       // .................*............
        sub w19, w21, w28                       // .................*............
        msub w23, w20, w14, w25                 // ..................*...........
        mls v16.4S, v5.4S, v28.4S               // ..................*...........
        sub v18.4S, v3.4S, v19.4S               // ....................*.........
        mls v27.4S, v20.4S, v28.4S              // ....................*.........
        add w16, w26, w23                       // ....................*.........
        sub w22, w26, w23                       // ....................*.........
        add v22.4S, v3.4S, v19.4S               // .....................*........
        stp w24, w16, [x5, #56]                 // .....................*........ // @slothy:writes=["ntt_x5_56", "ntt_x5_60"]
        stp w19, w22, [x8, #56]                 // .....................*........ // @slothy:writes=["ntt_x8_56", "ntt_x8_60"]
        str q18, [x8]                           // ......................*....... // @slothy:writes=["ntt_x8_0"]
        str q22, [x5]                           // .......................*...... // @slothy:writes=["ntt_x5_0"]
        add v5.4S, v7.4S, v16.4S                // .......................*......
        sub v17.4S, v7.4S, v16.4S               // .......................*......
        str q5, [x5, #16]                       // .........................*.... // @slothy:writes=["ntt_x5_16"]
        str q17, [x8, #16]                      // .........................*.... // @slothy:writes=["ntt_x8_16"]
        sub v20.4S, v21.4S, v27.4S              // .........................*....
        add v2.4S, v21.4S, v27.4S               // .........................*....
        str q20, [x8, #32]                      // ...........................*.. // @slothy:writes=["ntt_x8_32"]
        str q2, [x5, #32]                       // ...........................*.. // @slothy:writes=["ntt_x5_32"]

                                                                                        // ------ cycle (expected) ------>
                                                                                        // 0                        25
                                                                                        // |------------------------|-----
        // ldp w<column_word_21>, w<column_word_22>, [x7, #24]                          // .*.............................
        // ldr q<input_1>, [x7]                                                         // *..............................
        // ldp w<column_word_23>, w<column_word_24>, [x5, #48]                          // ......*........................
        // ldr q<input_2>, [x5]                                                         // .*.............................
        // ldp w<column_word_25>, w<column_word_26>, [x8, #48]                          // ..*............................
        // ldr q<input_3>, [x8]                                                         // ..*............................
        // smaddl x<rounded_product_27>, w<column_word_25>, w<column_word_22>, x13      // ......*........................
        // mul v<column_product_4>.4s, v<input_3>.4s, v<input_1>.s[0]                   // ......*........................
        // mul w<mul_29>, w<column_word_25>, w<column_word_21>                          // .......*.......................
        // sqrdmulh v<column_quotient_5>.4s, v<input_3>.4s, v<input_1>.s[1]             // ........*......................
        // asr x<quotient_28>, x<rounded_product_27>, #31                               // ........*......................
        // mls v<column_product_4>.4s, v<column_quotient_5>.4s, v28.4s                  // ..............*................
        // msub w<msub_30>, w<quotient_28>, w14, w<mul_29>                              // .........*.....................
        // add v<add_6>.4s, v<input_2>.4s, v<column_product_4>.4s                       // .....................*.........
        // add w<add_31>, w<column_word_23>, w<msub_30>                                 // ...........*...................
        // sub w<sub_32>, w<column_word_23>, w<msub_30>                                 // ...........*...................
        // sub v<sub_7>.4s, v<input_2>.4s, v<column_product_4>.4s                       // ....................*..........
        // smaddl x<rounded_product_33>, w<column_word_26>, w<column_word_22>, x13      // ........*......................
        // str q<add_6>, [x5]                                                           // .......................*.......
        // mul w<mul_35>, w<column_word_26>, w<column_word_21>                          // ..........*....................
        // str q<sub_7>, [x8]                                                           // ......................*........
        // asr x<quotient_34>, x<rounded_product_33>, #31                               // ..........*....................
        // ldr q<input_8>, [x5, #16]                                                    // ...*...........................
        // msub w<msub_36>, w<quotient_34>, w14, w<mul_35>                              // ............*..................
        // ldr q<input_9>, [x8, #16]                                                    // *..............................
        // add w<add_37>, w<column_word_24>, w<msub_36>                                 // ..............*................
        // mul v<column_product_10>.4s, v<input_9>.4s, v<input_1>.s[2]                  // ....*..........................
        // sub w<sub_38>, w<column_word_24>, w<msub_36>                                 // ..............*................
        // sqrdmulh v<column_quotient_11>.4s, v<input_9>.4s, v<input_1>.s[3]            // ............*..................
        // stp w<add_31>, w<add_37>, [x5, #48]                                          // ...............*...............
        // stp w<sub_32>, w<sub_38>, [x8, #48]                                          // ...............*...............
        // mls v<column_product_10>.4s, v<column_quotient_11>.4s, v28.4s                // ..................*............
        // ldp w<column_word_39>, w<column_word_40>, [x5, #56]                          // ....*..........................
        // add v<add_12>.4s, v<input_8>.4s, v<column_product_10>.4s                     // .......................*.......
        // ldp w<column_word_41>, w<column_word_42>, [x8, #56]                          // ...*...........................
        // sub v<sub_13>.4s, v<input_8>.4s, v<column_product_10>.4s                     // .......................*.......
        // smaddl x<rounded_product_43>, w<column_word_41>, w<column_word_22>, x13      // ...........*...................
        // str q<add_12>, [x5, #16]                                                     // .........................*.....
        // mul w<mul_45>, w<column_word_41>, w<column_word_21>                          // .............*.................
        // str q<sub_13>, [x8, #16]                                                     // .........................*.....
        // asr x<quotient_44>, x<rounded_product_43>, #31                               // .............*.................
        // ldr q<input_14>, [x7, #16]                                                   // .....*.........................
        // msub w<msub_46>, w<quotient_44>, w14, w<mul_45>                              // ...............*...............
        // ldr q<input_15>, [x5, #32]                                                   // .....*.........................
        // add w<add_47>, w<column_word_39>, w<msub_46>                                 // .................*.............
        // sub w<sub_48>, w<column_word_39>, w<msub_46>                                 // .................*.............
        // ldr q<input_16>, [x8, #32]                                                   // ......*........................
        // smaddl x<rounded_product_49>, w<column_word_42>, w<column_word_22>, x13      // ..............*................
        // mul v<column_product_17>.4s, v<input_16>.4s, v<input_14>.s[0]                // ................*..............
        // mul w<mul_51>, w<column_word_42>, w<column_word_21>                          // ................*..............
        // sqrdmulh v<column_quotient_18>.4s, v<input_16>.4s, v<input_14>.s[1]          // ..........*....................
        // asr x<quotient_50>, x<rounded_product_49>, #31                               // ................*..............
        // mls v<column_product_17>.4s, v<column_quotient_18>.4s, v28.4s                // ....................*..........
        // msub w<msub_52>, w<quotient_50>, w14, w<mul_51>                              // ..................*............
        // add v<add_19>.4s, v<input_15>.4s, v<column_product_17>.4s                    // .........................*.....
        // add w<add_53>, w<column_word_40>, w<msub_52>                                 // ....................*..........
        // sub v<sub_20>.4s, v<input_15>.4s, v<column_product_17>.4s                    // .........................*.....
        // sub w<sub_54>, w<column_word_40>, w<msub_52>                                 // ....................*..........
        // str q<add_19>, [x5, #32]                                                     // ...........................*...
        // stp w<add_47>, w<add_53>, [x5, #56]                                          // .....................*.........
        // str q<sub_20>, [x8, #32]                                                     // ...........................*...
        // stp w<sub_48>, w<sub_54>, [x8, #56]                                          // .....................*.........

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
.Lwntt_spectral_0000:

    // Keep the smallest transforms and the point products in quadrant lanes.
        slothy_zone9_begin:
                                               // Instructions:    75
                                               // Expected cycles: 59
                                               // Expected IPC:    1.27
                                               //
                                               // Cycle bound:     59.0
                                               // IPC bound:       1.27
                                               //
                                               // Wall time:     1.80s
                                               // User time:     1.80s
                                               //
                                               // -------------------- cycle (expected) -------------------->
                                               // 0                        25                       50
                                               // |------------------------|------------------------|--------
        ldr q6, [x5, #16]                      // *.......................................................... // @slothy:reads=["ntt_x5_16"]
        ldr q17, [x5, #48]                     // *.......................................................... // @slothy:reads=["ntt_x5_48"]
        ldr q22, [x5]                          // .*......................................................... // @slothy:reads=["ntt_x5_0"]
        ldr q7, [x5, #32]                      // .*......................................................... // @slothy:reads=["ntt_x5_32"]
        ldr d27, [x7]                          // ..*........................................................ // @slothy:reads=["ntt_x7_0"]
        ldr d3, [x7, #8]                       // ..*........................................................ // @slothy:reads=["ntt_x7_8"]
        ldr q0, [x8]                           // ...*....................................................... // @slothy:reads=["ntt_x8_0"]
        ldr q20, [x8, #32]                     // ...*....................................................... // @slothy:reads=["ntt_x8_32"]
        ldr q4, [x8, #48]                      // ....*...................................................... // @slothy:reads=["ntt_x8_48"]
        ldr q16, [x8, #16]                     // ....*...................................................... // @slothy:reads=["ntt_x8_16"]
        sub v1.4S, v6.4S, v17.4S               // ....*......................................................
        add v2.4S, v22.4S, v7.4S               // .....*.....................................................
        sub v19.4S, v22.4S, v7.4S              // .....*.....................................................
        add v22.4S, v6.4S, v17.4S              // ......*....................................................
        mul v21.4S, v1.4S, v27.S[0]            // ......*....................................................
        add v18.4S, v0.4S, v20.4S              // .......*...................................................
        sqrdmulh v6.4S, v1.4S, v27.S[1]        // ........*..................................................
        sub v1.4S, v16.4S, v4.4S               // ........*..................................................
        add v7.4S, v2.4S, v22.4S               // .........*.................................................
        sub v20.4S, v0.4S, v20.4S              // ..........*................................................
        sqrdmulh v0.4S, v1.4S, v27.S[1]        // ..........*................................................
        sub v17.4S, v2.4S, v22.4S              // ...........*...............................................
        mul v27.4S, v1.4S, v27.S[0]            // ............*..............................................
        add v4.4S, v16.4S, v4.4S               // .............*.............................................
        mls v21.4S, v6.4S, v28.4S              // ..............*............................................
        add v5.4S, v18.4S, v4.4S               // ...............*...........................................
        mls v27.4S, v0.4S, v28.4S              // ................*..........................................
        sub v6.4S, v18.4S, v4.4S               // ................*..........................................
        smull v0.2D, v7.2S, v5.2S              // ..................*........................................
        smull2 v16.2D, v17.4S, v6.4S           // ...................*.......................................
        add v2.4S, v19.4S, v21.4S              // ....................*......................................
        sub v1.4S, v19.4S, v21.4S              // ....................*......................................
        add v22.4S, v20.4S, v27.4S             // .....................*.....................................
        smull2 v19.2D, v7.4S, v5.4S            // ......................*....................................
        sub v7.4S, v20.4S, v27.4S              // .......................*...................................
        smull2 v20.2D, v2.4S, v22.4S           // .......................*...................................
        smull v5.2D, v2.2S, v22.2S             // ........................*..................................
        smull2 v21.2D, v1.4S, v7.4S            // .........................*.................................
        uzp1 v18.4S, v0.4S, v19.4S             // ..........................*................................
        smull v22.2D, v1.2S, v7.2S             // ..........................*................................
        smull v27.2D, v17.2S, v6.2S            // ...........................*...............................
        mul v4.4S, v18.4S, v29.4S              // ............................*..............................
        uzp1 v7.4S, v5.4S, v20.4S              // ............................*..............................
        mul v17.4S, v7.4S, v29.4S              // ..............................*............................
        uzp1 v2.4S, v22.4S, v21.4S             // ..............................*............................
        mul v18.4S, v2.4S, v29.4S              // ................................*..........................
        uzp1 v7.4S, v27.4S, v16.4S             // ...................................*.......................
        smlsl v5.2D, v17.2S, v28.2S            // ...................................*.......................
        smlsl2 v20.2D, v17.4S, v28.4S          // ....................................*......................
        smlsl2 v21.2D, v18.4S, v28.4S          // .....................................*.....................
        smlsl v22.2D, v18.2S, v28.2S           // ......................................*....................
        mul v6.4S, v7.4S, v29.4S               // .......................................*...................
        smlsl v0.2D, v4.2S, v28.2S             // .........................................*.................
        uzp2 v1.4S, v5.4S, v20.4S              // ..........................................*................
        uzp2 v18.4S, v22.4S, v21.4S            // ..........................................*................
        smlsl2 v19.2D, v4.4S, v28.4S           // ...........................................*...............
        smlsl v27.2D, v6.2S, v28.2S            // ............................................*..............
        sub v2.4S, v1.4S, v18.4S               // ............................................*..............
        smlsl2 v16.2D, v6.4S, v28.4S           // .............................................*.............
        sqrdmulh v7.4S, v2.4S, v3.S[1]         // ..............................................*............
        uzp2 v4.4S, v0.4S, v19.4S              // ...............................................*...........
        add v21.4S, v1.4S, v18.4S              // ................................................*..........
        mul v22.4S, v2.4S, v3.S[0]             // .................................................*.........
        uzp2 v3.4S, v27.4S, v16.4S             // ..................................................*........
        mls v22.4S, v7.4S, v28.4S              // ...................................................*.......
        add v5.4S, v4.4S, v3.4S                // ....................................................*......
        sub v18.4S, v4.4S, v3.4S               // .....................................................*.....
        add v4.4S, v5.4S, v21.4S               // ......................................................*....
        sub v5.4S, v5.4S, v21.4S               // ......................................................*....
        add v7.4S, v18.4S, v22.4S              // ........................................................*..
        str q4, [x5]                           // ........................................................*.. // @slothy:writes=["ntt_x5_0"]
        sub v1.4S, v18.4S, v22.4S              // ........................................................*..
        str q5, [x5, #32]                      // ........................................................*.. // @slothy:writes=["ntt_x5_32"]
        str q7, [x5, #16]                      // ..........................................................* // @slothy:writes=["ntt_x5_16"]
        str q1, [x5, #48]                      // ..........................................................* // @slothy:writes=["ntt_x5_48"]

                                                                                   // -------------------- cycle (expected) -------------------->
                                                                                   // 0                        25                       50
                                                                                   // |------------------------|------------------------|--------
        // ldr d<input_1>, [x7]                                                    // ..*........................................................
        // ldr d<input_2>, [x7, #8]                                                // ..*........................................................
        // ldr q<input_3>, [x5]                                                    // .*.........................................................
        // ldr q<input_4>, [x5, #16]                                               // *..........................................................
        // ldr q<input_5>, [x5, #32]                                               // .*.........................................................
        // ldr q<input_6>, [x5, #48]                                               // *..........................................................
        // add v<add_7>.4s, v<input_3>.4s, v<input_5>.4s                           // .....*.....................................................
        // sub v<sub_8>.4s, v<input_3>.4s, v<input_5>.4s                           // .....*.....................................................
        // add v<add_9>.4s, v<input_4>.4s, v<input_6>.4s                           // ......*....................................................
        // sub v<sub_10>.4s, v<input_4>.4s, v<input_6>.4s                          // ....*......................................................
        // mul v<column_product_11>.4s, v<sub_10>.4s, v<input_1>.s[0]              // ......*....................................................
        // sqrdmulh v<column_quotient_12>.4s, v<sub_10>.4s, v<input_1>.s[1]        // ........*..................................................
        // mls v<column_product_11>.4s, v<column_quotient_12>.4s, v28.4s           // ..............*............................................
        // add v<add_13>.4s, v<add_7>.4s, v<add_9>.4s                              // .........*.................................................
        // sub v<sub_14>.4s, v<add_7>.4s, v<add_9>.4s                              // ...........*...............................................
        // add v<add_15>.4s, v<sub_8>.4s, v<column_product_11>.4s                  // ....................*......................................
        // sub v<sub_16>.4s, v<sub_8>.4s, v<column_product_11>.4s                  // ....................*......................................
        // ldr q<input_17>, [x8]                                                   // ...*.......................................................
        // ldr q<input_18>, [x8, #16]                                              // ....*......................................................
        // ldr q<input_19>, [x8, #32]                                              // ...*.......................................................
        // ldr q<input_20>, [x8, #48]                                              // ....*......................................................
        // add v<add_21>.4s, v<input_17>.4s, v<input_19>.4s                        // .......*...................................................
        // sub v<sub_22>.4s, v<input_17>.4s, v<input_19>.4s                        // ..........*................................................
        // add v<add_23>.4s, v<input_18>.4s, v<input_20>.4s                        // .............*.............................................
        // sub v<sub_24>.4s, v<input_18>.4s, v<input_20>.4s                        // ........*..................................................
        // mul v<column_product_25>.4s, v<sub_24>.4s, v<input_1>.s[0]              // ............*..............................................
        // sqrdmulh v<column_quotient_26>.4s, v<sub_24>.4s, v<input_1>.s[1]        // ..........*................................................
        // mls v<column_product_25>.4s, v<column_quotient_26>.4s, v28.4s           // ................*..........................................
        // add v<add_27>.4s, v<add_21>.4s, v<add_23>.4s                            // ...............*...........................................
        // sub v<sub_28>.4s, v<add_21>.4s, v<add_23>.4s                            // ................*..........................................
        // add v<add_29>.4s, v<sub_22>.4s, v<column_product_25>.4s                 // .....................*.....................................
        // sub v<sub_30>.4s, v<sub_22>.4s, v<column_product_25>.4s                 // .......................*...................................
        // smull v<point_product_31>.2d, v<add_13>.2s, v<add_27>.2s                // ..................*........................................
        // smull2 v<point_product_32>.2d, v<add_13>.4s, v<add_27>.4s               // ......................*....................................
        // uzp1 v<uzp1_33>.4s, v<point_product_31>.4s, v<point_product_32>.4s      // ..........................*................................
        // mul v<mul_34>.4s, v<uzp1_33>.4s, v29.4s                                 // ............................*..............................
        // smlsl v<point_product_31>.2d, v<mul_34>.2s, v28.2s                      // .........................................*.................
        // smlsl2 v<point_product_32>.2d, v<mul_34>.4s, v28.4s                     // ...........................................*...............
        // uzp2 v<uzp2_35>.4s, v<point_product_31>.4s, v<point_product_32>.4s      // ...............................................*...........
        // smull v<point_product_36>.2d, v<sub_14>.2s, v<sub_28>.2s                // ...........................*...............................
        // smull2 v<point_product_37>.2d, v<sub_14>.4s, v<sub_28>.4s               // ...................*.......................................
        // uzp1 v<uzp1_38>.4s, v<point_product_36>.4s, v<point_product_37>.4s      // ...................................*.......................
        // mul v<mul_39>.4s, v<uzp1_38>.4s, v29.4s                                 // .......................................*...................
        // smlsl v<point_product_36>.2d, v<mul_39>.2s, v28.2s                      // ............................................*..............
        // smlsl2 v<point_product_37>.2d, v<mul_39>.4s, v28.4s                     // .............................................*.............
        // uzp2 v<uzp2_40>.4s, v<point_product_36>.4s, v<point_product_37>.4s      // ..................................................*........
        // smull v<point_product_41>.2d, v<add_15>.2s, v<add_29>.2s                // ........................*..................................
        // smull2 v<point_product_42>.2d, v<add_15>.4s, v<add_29>.4s               // .......................*...................................
        // uzp1 v<uzp1_43>.4s, v<point_product_41>.4s, v<point_product_42>.4s      // ............................*..............................
        // mul v<mul_44>.4s, v<uzp1_43>.4s, v29.4s                                 // ..............................*............................
        // smlsl v<point_product_41>.2d, v<mul_44>.2s, v28.2s                      // ...................................*.......................
        // smlsl2 v<point_product_42>.2d, v<mul_44>.4s, v28.4s                     // ....................................*......................
        // uzp2 v<uzp2_45>.4s, v<point_product_41>.4s, v<point_product_42>.4s      // ..........................................*................
        // smull v<point_product_46>.2d, v<sub_16>.2s, v<sub_30>.2s                // ..........................*................................
        // smull2 v<point_product_47>.2d, v<sub_16>.4s, v<sub_30>.4s               // .........................*.................................
        // uzp1 v<uzp1_48>.4s, v<point_product_46>.4s, v<point_product_47>.4s      // ..............................*............................
        // mul v<mul_49>.4s, v<uzp1_48>.4s, v29.4s                                 // ................................*..........................
        // smlsl v<point_product_46>.2d, v<mul_49>.2s, v28.2s                      // ......................................*....................
        // smlsl2 v<point_product_47>.2d, v<mul_49>.4s, v28.4s                     // .....................................*.....................
        // uzp2 v<uzp2_50>.4s, v<point_product_46>.4s, v<point_product_47>.4s      // ..........................................*................
        // add v<add_51>.4s, v<uzp2_35>.4s, v<uzp2_40>.4s                          // ....................................................*......
        // sub v<sub_52>.4s, v<uzp2_35>.4s, v<uzp2_40>.4s                          // .....................................................*.....
        // add v<add_53>.4s, v<uzp2_45>.4s, v<uzp2_50>.4s                          // ................................................*..........
        // sub v<sub_54>.4s, v<uzp2_45>.4s, v<uzp2_50>.4s                          // ............................................*..............
        // add v<add_55>.4s, v<add_51>.4s, v<add_53>.4s                            // ......................................................*....
        // sub v<sub_56>.4s, v<add_51>.4s, v<add_53>.4s                            // ......................................................*....
        // mul v<column_product_57>.4s, v<sub_54>.4s, v<input_2>.s[0]              // .................................................*.........
        // sqrdmulh v<column_quotient_58>.4s, v<sub_54>.4s, v<input_2>.s[1]        // ..............................................*............
        // mls v<column_product_57>.4s, v<column_quotient_58>.4s, v28.4s           // ...................................................*.......
        // add v<add_59>.4s, v<sub_52>.4s, v<column_product_57>.4s                 // ........................................................*..
        // sub v<sub_60>.4s, v<sub_52>.4s, v<column_product_57>.4s                 // ........................................................*..
        // str q<add_55>, [x5]                                                     // ........................................................*..
        // str q<add_59>, [x5, #16]                                                // ..........................................................*
        // str q<sub_56>, [x5, #32]                                                // ........................................................*..
        // str q<sub_60>, [x5, #48]                                                // ..........................................................*

        slothy_zone9_end:
    add x5, x5, #64
    add x8, x8, #64
    subs x9, x9, #64
    b.ne .Lwntt_spectral_0000
    ret
.Lwntt_spectral_1100:

    // Keep the smallest transforms and the point products in quadrant lanes.
        slothy_zone10_begin:
                                                 // Instructions:    79
                                                 // Expected cycles: 61
                                                 // Expected IPC:    1.30
                                                 //
                                                 // Cycle bound:     61.0
                                                 // IPC bound:       1.30
                                                 //
                                                 // Wall time:     3.47s
                                                 // User time:     3.47s
                                                 //
                                                 // --------------------- cycle (expected) --------------------->
                                                 // 0                        25                       50
                                                 // |------------------------|------------------------|----------
        ldr q4, [x5, #16]                        // *............................................................ // @slothy:reads=["ntt_x5_16"]
        ldr q1, [x5, #48]                        // *............................................................ // @slothy:reads=["ntt_x5_48"]
        ldr d22, [x7]                            // .*........................................................... // @slothy:reads=["ntt_x7_0"]
        ldr q2, [x5, #32]                        // .*........................................................... // @slothy:reads=["ntt_x5_32"]
        ldr q7, [x8, #16]                        // ..*.......................................................... // @slothy:reads=["ntt_x8_16"]
        ldr q6, [x8, #48]                        // ..*.......................................................... // @slothy:reads=["ntt_x8_48"]
        ldr q0, [x5]                             // ...*......................................................... // @slothy:reads=["ntt_x5_0"]
        ldr q17, [x8]                            // ...*......................................................... // @slothy:reads=["ntt_x8_0"]
        add v5.4S, v4.4S, v1.4S                  // ....*........................................................
        sub v20.4S, v4.4S, v1.4S                 // ....*........................................................
        mul v21.4S, v20.4S, v22.S[0]             // ......*......................................................
        sub v16.4S, v7.4S, v6.4S                 // ......*......................................................
        add v4.4S, v0.4S, v2.4S                  // .......*.....................................................
        sub v3.4S, v0.4S, v2.4S                  // ........*....................................................
        ldr q0, [x8, #32]                        // ........*.................................................... // @slothy:reads=["ntt_x8_32"]
        sqrdmulh v18.4S, v16.4S, v22.S[1]        // ........*....................................................
        sub v2.4S, v4.4S, v5.4S                  // .........*...................................................
        sqrdmulh v20.4S, v20.4S, v22.S[1]        // ..........*..................................................
        add v5.4S, v4.4S, v5.4S                  // ..........*..................................................
        add v1.4S, v17.4S, v0.4S                 // ............*................................................
        mul v27.4S, v16.4S, v22.S[0]             // ............*................................................
        add v7.4S, v7.4S, v6.4S                  // .............*...............................................
        sub v17.4S, v17.4S, v0.4S                // ..............*..............................................
        mls v27.4S, v18.4S, v28.4S               // ..............*..............................................
        add v6.4S, v1.4S, v7.4S                  // ...............*.............................................
        mls v21.4S, v20.4S, v28.4S               // ................*............................................
        sub v16.4S, v1.4S, v7.4S                 // ................*............................................
        srshr v18.4S, v6.4S, #28                 // .................*...........................................
        srshr v19.4S, v16.4S, #28                // ..................*..........................................
        add v0.4S, v17.4S, v27.4S                // ...................*.........................................
        mls v6.4S, v18.4S, v28.4S                // ...................*.........................................
        sub v18.4S, v17.4S, v27.4S               // ....................*........................................
        ldr d17, [x7, #8]                        // ....................*........................................ // @slothy:reads=["ntt_x7_8"]
        sub v7.4S, v3.4S, v21.4S                 // .....................*.......................................
        mls v16.4S, v19.4S, v28.4S               // .....................*.......................................
        add v22.4S, v3.4S, v21.4S                // ......................*......................................
        smull2 v21.2D, v7.4S, v18.4S             // .......................*.....................................
        smull2 v3.2D, v22.4S, v0.4S              // ........................*....................................
        smull v4.2D, v22.2S, v0.2S               // .........................*...................................
        smull2 v20.2D, v5.4S, v6.4S              // ..........................*..................................
        smull v22.2D, v7.2S, v18.2S              // ...........................*.................................
        smull v5.2D, v5.2S, v6.2S                // ............................*................................
        smull v19.2D, v2.2S, v16.2S              // .............................*...............................
        uzp1 v18.4S, v4.4S, v3.4S                // .............................*...............................
        smull2 v2.2D, v2.4S, v16.4S              // ..............................*..............................
        mul v7.4S, v18.4S, v29.4S                // ...............................*.............................
        uzp1 v6.4S, v22.4S, v21.4S               // ...............................*.............................
        uzp1 v1.4S, v5.4S, v20.4S                // ................................*............................
        mul v18.4S, v6.4S, v29.4S                // .................................*...........................
        mul v1.4S, v1.4S, v29.4S                 // ...................................*.........................
        smlsl v4.2D, v7.2S, v28.2S               // .....................................*.......................
        smlsl v22.2D, v18.2S, v28.2S             // ......................................*......................
        smlsl2 v21.2D, v18.4S, v28.4S            // .......................................*.....................
        uzp1 v18.4S, v19.4S, v2.4S               // .......................................*.....................
        smlsl2 v3.2D, v7.4S, v28.4S              // ........................................*....................
        mul v0.4S, v18.4S, v29.4S                // .........................................*...................
        smlsl v5.2D, v1.2S, v28.2S               // ...........................................*.................
        uzp2 v7.4S, v22.4S, v21.4S               // ...........................................*.................
        smlsl2 v20.2D, v1.4S, v28.4S             // ............................................*................
        uzp2 v1.4S, v4.4S, v3.4S                 // ............................................*................
        smlsl v19.2D, v0.2S, v28.2S              // ..............................................*..............
        sub v3.4S, v1.4S, v7.4S                  // ..............................................*..............
        smlsl2 v2.2D, v0.4S, v28.4S              // ...............................................*.............
        sqrdmulh v18.4S, v3.4S, v17.S[1]         // ................................................*............
        mul v22.4S, v3.4S, v17.S[0]              // ..................................................*..........
        uzp2 v17.4S, v5.4S, v20.4S               // ..................................................*..........
        uzp2 v3.4S, v19.4S, v2.4S                // ...................................................*.........
        add v4.4S, v17.4S, v3.4S                 // .....................................................*.......
        mls v22.4S, v18.4S, v28.4S               // .....................................................*.......
        add v18.4S, v1.4S, v7.4S                 // ......................................................*......
        sub v1.4S, v17.4S, v3.4S                 // .......................................................*.....
        add v7.4S, v4.4S, v18.4S                 // ........................................................*....
        sub v17.4S, v4.4S, v18.4S                // .........................................................*...
        sub v18.4S, v1.4S, v22.4S                // ..........................................................*..
        str q7, [x5]                             // ..........................................................*.. // @slothy:writes=["ntt_x5_0"]
        add v7.4S, v1.4S, v22.4S                 // ..........................................................*..
        str q17, [x5, #32]                       // ...........................................................*. // @slothy:writes=["ntt_x5_32"]
        str q7, [x5, #16]                        // ............................................................* // @slothy:writes=["ntt_x5_16"]
        str q18, [x5, #48]                       // ............................................................* // @slothy:writes=["ntt_x5_48"]

                                                                                   // --------------------- cycle (expected) --------------------->
                                                                                   // 0                        25                       50
                                                                                   // |------------------------|------------------------|----------
        // ldr d<input_1>, [x7]                                                    // .*...........................................................
        // ldr d<input_2>, [x7, #8]                                                // ....................*........................................
        // ldr q<input_3>, [x5]                                                    // ...*.........................................................
        // ldr q<input_4>, [x5, #16]                                               // *............................................................
        // ldr q<input_5>, [x5, #32]                                               // .*...........................................................
        // ldr q<input_6>, [x5, #48]                                               // *............................................................
        // add v<add_7>.4s, v<input_3>.4s, v<input_5>.4s                           // .......*.....................................................
        // sub v<sub_8>.4s, v<input_3>.4s, v<input_5>.4s                           // ........*....................................................
        // add v<add_9>.4s, v<input_4>.4s, v<input_6>.4s                           // ....*........................................................
        // sub v<sub_10>.4s, v<input_4>.4s, v<input_6>.4s                          // ....*........................................................
        // mul v<column_product_11>.4s, v<sub_10>.4s, v<input_1>.s[0]              // ......*......................................................
        // sqrdmulh v<column_quotient_12>.4s, v<sub_10>.4s, v<input_1>.s[1]        // ..........*..................................................
        // mls v<column_product_11>.4s, v<column_quotient_12>.4s, v28.4s           // ................*............................................
        // add v<add_13>.4s, v<add_7>.4s, v<add_9>.4s                              // ..........*..................................................
        // sub v<sub_14>.4s, v<add_7>.4s, v<add_9>.4s                              // .........*...................................................
        // add v<add_15>.4s, v<sub_8>.4s, v<column_product_11>.4s                  // ......................*......................................
        // sub v<sub_16>.4s, v<sub_8>.4s, v<column_product_11>.4s                  // .....................*.......................................
        // ldr q<input_17>, [x8]                                                   // ...*.........................................................
        // ldr q<input_18>, [x8, #16]                                              // ..*..........................................................
        // ldr q<input_19>, [x8, #32]                                              // ........*....................................................
        // ldr q<input_20>, [x8, #48]                                              // ..*..........................................................
        // add v<add_21>.4s, v<input_17>.4s, v<input_19>.4s                        // ............*................................................
        // sub v<sub_22>.4s, v<input_17>.4s, v<input_19>.4s                        // ..............*..............................................
        // add v<add_23>.4s, v<input_18>.4s, v<input_20>.4s                        // .............*...............................................
        // sub v<sub_24>.4s, v<input_18>.4s, v<input_20>.4s                        // ......*......................................................
        // mul v<column_product_25>.4s, v<sub_24>.4s, v<input_1>.s[0]              // ............*................................................
        // sqrdmulh v<column_quotient_26>.4s, v<sub_24>.4s, v<input_1>.s[1]        // ........*....................................................
        // mls v<column_product_25>.4s, v<column_quotient_26>.4s, v28.4s           // ..............*..............................................
        // add v<add_27>.4s, v<add_21>.4s, v<add_23>.4s                            // ...............*.............................................
        // sub v<sub_28>.4s, v<add_21>.4s, v<add_23>.4s                            // ................*............................................
        // add v<add_29>.4s, v<sub_22>.4s, v<column_product_25>.4s                 // ...................*.........................................
        // sub v<sub_30>.4s, v<sub_22>.4s, v<column_product_25>.4s                 // ....................*........................................
        // srshr v<reduce_quotient_31>.4s, v<add_27>.4s, #28                       // .................*...........................................
        // mls v<add_27>.4s, v<reduce_quotient_31>.4s, v28.4s                      // ...................*.........................................
        // srshr v<reduce_quotient_32>.4s, v<sub_28>.4s, #28                       // ..................*..........................................
        // mls v<sub_28>.4s, v<reduce_quotient_32>.4s, v28.4s                      // .....................*.......................................
        // smull v<point_product_33>.2d, v<add_13>.2s, v<add_27>.2s                // ............................*................................
        // smull2 v<point_product_34>.2d, v<add_13>.4s, v<add_27>.4s               // ..........................*..................................
        // uzp1 v<uzp1_35>.4s, v<point_product_33>.4s, v<point_product_34>.4s      // ................................*............................
        // mul v<mul_36>.4s, v<uzp1_35>.4s, v29.4s                                 // ...................................*.........................
        // smlsl v<point_product_33>.2d, v<mul_36>.2s, v28.2s                      // ...........................................*.................
        // smlsl2 v<point_product_34>.2d, v<mul_36>.4s, v28.4s                     // ............................................*................
        // uzp2 v<uzp2_37>.4s, v<point_product_33>.4s, v<point_product_34>.4s      // ..................................................*..........
        // smull v<point_product_38>.2d, v<sub_14>.2s, v<sub_28>.2s                // .............................*...............................
        // smull2 v<point_product_39>.2d, v<sub_14>.4s, v<sub_28>.4s               // ..............................*..............................
        // uzp1 v<uzp1_40>.4s, v<point_product_38>.4s, v<point_product_39>.4s      // .......................................*.....................
        // mul v<mul_41>.4s, v<uzp1_40>.4s, v29.4s                                 // .........................................*...................
        // smlsl v<point_product_38>.2d, v<mul_41>.2s, v28.2s                      // ..............................................*..............
        // smlsl2 v<point_product_39>.2d, v<mul_41>.4s, v28.4s                     // ...............................................*.............
        // uzp2 v<uzp2_42>.4s, v<point_product_38>.4s, v<point_product_39>.4s      // ...................................................*.........
        // smull v<point_product_43>.2d, v<add_15>.2s, v<add_29>.2s                // .........................*...................................
        // smull2 v<point_product_44>.2d, v<add_15>.4s, v<add_29>.4s               // ........................*....................................
        // uzp1 v<uzp1_45>.4s, v<point_product_43>.4s, v<point_product_44>.4s      // .............................*...............................
        // mul v<mul_46>.4s, v<uzp1_45>.4s, v29.4s                                 // ...............................*.............................
        // smlsl v<point_product_43>.2d, v<mul_46>.2s, v28.2s                      // .....................................*.......................
        // smlsl2 v<point_product_44>.2d, v<mul_46>.4s, v28.4s                     // ........................................*....................
        // uzp2 v<uzp2_47>.4s, v<point_product_43>.4s, v<point_product_44>.4s      // ............................................*................
        // smull v<point_product_48>.2d, v<sub_16>.2s, v<sub_30>.2s                // ...........................*.................................
        // smull2 v<point_product_49>.2d, v<sub_16>.4s, v<sub_30>.4s               // .......................*.....................................
        // uzp1 v<uzp1_50>.4s, v<point_product_48>.4s, v<point_product_49>.4s      // ...............................*.............................
        // mul v<mul_51>.4s, v<uzp1_50>.4s, v29.4s                                 // .................................*...........................
        // smlsl v<point_product_48>.2d, v<mul_51>.2s, v28.2s                      // ......................................*......................
        // smlsl2 v<point_product_49>.2d, v<mul_51>.4s, v28.4s                     // .......................................*.....................
        // uzp2 v<uzp2_52>.4s, v<point_product_48>.4s, v<point_product_49>.4s      // ...........................................*.................
        // add v<add_53>.4s, v<uzp2_37>.4s, v<uzp2_42>.4s                          // .....................................................*.......
        // sub v<sub_54>.4s, v<uzp2_37>.4s, v<uzp2_42>.4s                          // .......................................................*.....
        // add v<add_55>.4s, v<uzp2_47>.4s, v<uzp2_52>.4s                          // ......................................................*......
        // sub v<sub_56>.4s, v<uzp2_47>.4s, v<uzp2_52>.4s                          // ..............................................*..............
        // add v<add_57>.4s, v<add_53>.4s, v<add_55>.4s                            // ........................................................*....
        // sub v<sub_58>.4s, v<add_53>.4s, v<add_55>.4s                            // .........................................................*...
        // mul v<column_product_59>.4s, v<sub_56>.4s, v<input_2>.s[0]              // ..................................................*..........
        // sqrdmulh v<column_quotient_60>.4s, v<sub_56>.4s, v<input_2>.s[1]        // ................................................*............
        // mls v<column_product_59>.4s, v<column_quotient_60>.4s, v28.4s           // .....................................................*.......
        // add v<add_61>.4s, v<sub_54>.4s, v<column_product_59>.4s                 // ..........................................................*..
        // sub v<sub_62>.4s, v<sub_54>.4s, v<column_product_59>.4s                 // ..........................................................*..
        // str q<add_57>, [x5]                                                     // ..........................................................*..
        // str q<add_61>, [x5, #16]                                                // ............................................................*
        // str q<sub_58>, [x5, #32]                                                // ...........................................................*.
        // str q<sub_62>, [x5, #48]                                                // ............................................................*

        slothy_zone10_end:
    add x5, x5, #64
    add x8, x8, #64
    subs x9, x9, #64
    b.ne .Lwntt_spectral_1100
    ret
.Lwntt_spectral_1111:

    // Keep the smallest transforms and the point products in quadrant lanes.
        slothy_zone11_begin:
                                               // Instructions:    83
                                               // Expected cycles: 64
                                               // Expected IPC:    1.30
                                               //
                                               // Cycle bound:     64.0
                                               // IPC bound:       1.30
                                               //
                                               // Wall time:     3.11s
                                               // User time:     3.11s
                                               //
                                               // ---------------------- cycle (expected) ----------------------->
                                               // 0                        25                       50
                                               // |------------------------|------------------------|-------------
        ldr q27, [x8, #16]                     // *............................................................... // @slothy:reads=["ntt_x8_16"]
        ldr q21, [x8, #48]                     // *............................................................... // @slothy:reads=["ntt_x8_48"]
        ldr q20, [x5, #16]                     // .*.............................................................. // @slothy:reads=["ntt_x5_16"]
        ldr q3, [x5, #48]                      // .*.............................................................. // @slothy:reads=["ntt_x5_48"]
        ldr q19, [x5]                          // ..*............................................................. // @slothy:reads=["ntt_x5_0"]
        ldr d4, [x7]                           // ..*............................................................. // @slothy:reads=["ntt_x7_0"]
        ldr q7, [x5, #32]                      // ...*............................................................ // @slothy:reads=["ntt_x5_32"]
        ldr q5, [x8, #32]                      // ...*............................................................ // @slothy:reads=["ntt_x8_32"]
        sub v16.4S, v27.4S, v21.4S             // ....*...........................................................
        ldr q17, [x8]                          // ....*........................................................... // @slothy:reads=["ntt_x8_0"]
        add v22.4S, v20.4S, v3.4S              // .....*..........................................................
        sub v0.4S, v20.4S, v3.4S               // .....*..........................................................
        sqrdmulh v1.4S, v16.4S, v4.S[1]        // ......*.........................................................
        add v18.4S, v27.4S, v21.4S             // ......*.........................................................
        add v6.4S, v19.4S, v7.4S               // .......*........................................................
        add v21.4S, v17.4S, v5.4S              // ........*.......................................................
        mul v27.4S, v0.4S, v4.S[0]             // ........*.......................................................
        sub v2.4S, v19.4S, v7.4S               // .........*......................................................
        add v3.4S, v21.4S, v18.4S              // ..........*.....................................................
        mul v16.4S, v16.4S, v4.S[0]            // ..........*.....................................................
        sub v19.4S, v21.4S, v18.4S             // ...........*....................................................
        add v21.4S, v6.4S, v22.4S              // ............*...................................................
        mls v16.4S, v1.4S, v28.4S              // ............*...................................................
        sub v6.4S, v6.4S, v22.4S               // .............*..................................................
        srshr v18.4S, v19.4S, #28              // ..............*.................................................
        sqrdmulh v20.4S, v0.4S, v4.S[1]        // ..............*.................................................
        srshr v7.4S, v3.4S, #28                // ...............*................................................
        sub v0.4S, v17.4S, v5.4S               // ................*...............................................
        mls v19.4S, v18.4S, v28.4S             // ................*...............................................
        add v4.4S, v0.4S, v16.4S               // ..................*.............................................
        mls v3.4S, v7.4S, v28.4S               // ..................*.............................................
        sub v22.4S, v0.4S, v16.4S              // ...................*............................................
        mls v27.4S, v20.4S, v28.4S             // ....................*...........................................
        srshr v18.4S, v4.4S, #28               // ....................*...........................................
        srshr v16.4S, v22.4S, #28              // .....................*..........................................
        mls v4.4S, v18.4S, v28.4S              // ......................*.........................................
        mls v22.4S, v16.4S, v28.4S             // ........................*.......................................
        add v5.4S, v2.4S, v27.4S               // .........................*......................................
        sub v17.4S, v2.4S, v27.4S              // ..........................*.....................................
        smull2 v2.2D, v21.4S, v3.4S            // ..........................*.....................................
        smull2 v1.2D, v5.4S, v4.4S             // ...........................*....................................
        smull v20.2D, v5.2S, v4.2S             // ............................*...................................
        smull v16.2D, v17.2S, v22.2S           // .............................*..................................
        smull2 v5.2D, v17.4S, v22.4S           // ..............................*.................................
        smull2 v0.2D, v6.4S, v19.4S            // ...............................*................................
        uzp1 v18.4S, v20.4S, v1.4S             // ................................*...............................
        smull v22.2D, v6.2S, v19.2S            // ................................*...............................
        smull v21.2D, v21.2S, v3.2S            // .................................*..............................
        mul v18.4S, v18.4S, v29.4S             // ..................................*.............................
        uzp1 v19.4S, v16.4S, v5.4S             // ..................................*.............................
        uzp1 v27.4S, v22.4S, v0.4S             // ....................................*...........................
        ldr d7, [x7, #8]                       // ....................................*........................... // @slothy:reads=["ntt_x7_8"]
        mul v19.4S, v19.4S, v29.4S             // ....................................*...........................
        mul v17.4S, v27.4S, v29.4S             // ......................................*.........................
        smlsl2 v1.2D, v18.4S, v28.4S           // ........................................*.......................
        smlsl v20.2D, v18.2S, v28.2S           // .........................................*......................
        uzp1 v18.4S, v21.4S, v2.4S             // ..........................................*.....................
        smlsl v16.2D, v19.2S, v28.2S           // ..........................................*.....................
        smlsl2 v5.2D, v19.4S, v28.4S           // ...........................................*....................
        mul v18.4S, v18.4S, v29.4S             // ............................................*...................
        uzp2 v1.4S, v20.4S, v1.4S              // ..............................................*.................
        smlsl v22.2D, v17.2S, v28.2S           // ...............................................*................
        uzp2 v27.4S, v16.4S, v5.4S             // ...............................................*................
        smlsl2 v0.2D, v17.4S, v28.4S           // ................................................*...............
        smlsl2 v2.2D, v18.4S, v28.4S           // .................................................*..............
        sub v4.4S, v1.4S, v27.4S               // .................................................*..............
        smlsl v21.2D, v18.2S, v28.2S           // ..................................................*.............
        sqrdmulh v20.4S, v4.4S, v7.S[1]        // ...................................................*............
        mul v16.4S, v4.4S, v7.S[0]             // ......................................................*.........
        uzp2 v18.4S, v21.4S, v2.4S             // ......................................................*.........
        uzp2 v7.4S, v22.4S, v0.4S              // .......................................................*........
        mls v16.4S, v20.4S, v28.4S             // ........................................................*.......
        sub v5.4S, v18.4S, v7.4S               // .........................................................*......
        add v7.4S, v18.4S, v7.4S               // ..........................................................*.....
        add v18.4S, v1.4S, v27.4S              // ..........................................................*.....
        add v4.4S, v7.4S, v18.4S               // ............................................................*...
        sub v18.4S, v7.4S, v18.4S              // ............................................................*...
        sub v27.4S, v5.4S, v16.4S              // .............................................................*..
        add v1.4S, v5.4S, v16.4S               // .............................................................*..
        str q4, [x5]                           // ..............................................................*. // @slothy:writes=["ntt_x5_0"]
        str q18, [x5, #32]                     // ..............................................................*. // @slothy:writes=["ntt_x5_32"]
        str q27, [x5, #48]                     // ...............................................................* // @slothy:writes=["ntt_x5_48"]
        str q1, [x5, #16]                      // ...............................................................* // @slothy:writes=["ntt_x5_16"]

                                                                                   // ---------------------- cycle (expected) ----------------------->
                                                                                   // 0                        25                       50
                                                                                   // |------------------------|------------------------|-------------
        // ldr d<input_1>, [x7]                                                    // ..*.............................................................
        // ldr d<input_2>, [x7, #8]                                                // ....................................*...........................
        // ldr q<input_3>, [x5]                                                    // ..*.............................................................
        // ldr q<input_4>, [x5, #16]                                               // .*..............................................................
        // ldr q<input_5>, [x5, #32]                                               // ...*............................................................
        // ldr q<input_6>, [x5, #48]                                               // .*..............................................................
        // add v<add_7>.4s, v<input_3>.4s, v<input_5>.4s                           // .......*........................................................
        // sub v<sub_8>.4s, v<input_3>.4s, v<input_5>.4s                           // .........*......................................................
        // add v<add_9>.4s, v<input_4>.4s, v<input_6>.4s                           // .....*..........................................................
        // sub v<sub_10>.4s, v<input_4>.4s, v<input_6>.4s                          // .....*..........................................................
        // mul v<column_product_11>.4s, v<sub_10>.4s, v<input_1>.s[0]              // ........*.......................................................
        // sqrdmulh v<column_quotient_12>.4s, v<sub_10>.4s, v<input_1>.s[1]        // ..............*.................................................
        // mls v<column_product_11>.4s, v<column_quotient_12>.4s, v28.4s           // ....................*...........................................
        // add v<add_13>.4s, v<add_7>.4s, v<add_9>.4s                              // ............*...................................................
        // sub v<sub_14>.4s, v<add_7>.4s, v<add_9>.4s                              // .............*..................................................
        // add v<add_15>.4s, v<sub_8>.4s, v<column_product_11>.4s                  // .........................*......................................
        // sub v<sub_16>.4s, v<sub_8>.4s, v<column_product_11>.4s                  // ..........................*.....................................
        // ldr q<input_17>, [x8]                                                   // ....*...........................................................
        // ldr q<input_18>, [x8, #16]                                              // *...............................................................
        // ldr q<input_19>, [x8, #32]                                              // ...*............................................................
        // ldr q<input_20>, [x8, #48]                                              // *...............................................................
        // add v<add_21>.4s, v<input_17>.4s, v<input_19>.4s                        // ........*.......................................................
        // sub v<sub_22>.4s, v<input_17>.4s, v<input_19>.4s                        // ................*...............................................
        // add v<add_23>.4s, v<input_18>.4s, v<input_20>.4s                        // ......*.........................................................
        // sub v<sub_24>.4s, v<input_18>.4s, v<input_20>.4s                        // ....*...........................................................
        // mul v<column_product_25>.4s, v<sub_24>.4s, v<input_1>.s[0]              // ..........*.....................................................
        // sqrdmulh v<column_quotient_26>.4s, v<sub_24>.4s, v<input_1>.s[1]        // ......*.........................................................
        // mls v<column_product_25>.4s, v<column_quotient_26>.4s, v28.4s           // ............*...................................................
        // add v<add_27>.4s, v<add_21>.4s, v<add_23>.4s                            // ..........*.....................................................
        // sub v<sub_28>.4s, v<add_21>.4s, v<add_23>.4s                            // ...........*....................................................
        // add v<add_29>.4s, v<sub_22>.4s, v<column_product_25>.4s                 // ..................*.............................................
        // sub v<sub_30>.4s, v<sub_22>.4s, v<column_product_25>.4s                 // ...................*............................................
        // srshr v<reduce_quotient_31>.4s, v<add_27>.4s, #28                       // ...............*................................................
        // mls v<add_27>.4s, v<reduce_quotient_31>.4s, v28.4s                      // ..................*.............................................
        // srshr v<reduce_quotient_32>.4s, v<sub_28>.4s, #28                       // ..............*.................................................
        // mls v<sub_28>.4s, v<reduce_quotient_32>.4s, v28.4s                      // ................*...............................................
        // srshr v<reduce_quotient_33>.4s, v<add_29>.4s, #28                       // ....................*...........................................
        // mls v<add_29>.4s, v<reduce_quotient_33>.4s, v28.4s                      // ......................*.........................................
        // srshr v<reduce_quotient_34>.4s, v<sub_30>.4s, #28                       // .....................*..........................................
        // mls v<sub_30>.4s, v<reduce_quotient_34>.4s, v28.4s                      // ........................*.......................................
        // smull v<point_product_35>.2d, v<add_13>.2s, v<add_27>.2s                // .................................*..............................
        // smull2 v<point_product_36>.2d, v<add_13>.4s, v<add_27>.4s               // ..........................*.....................................
        // uzp1 v<uzp1_37>.4s, v<point_product_35>.4s, v<point_product_36>.4s      // ..........................................*.....................
        // mul v<mul_38>.4s, v<uzp1_37>.4s, v29.4s                                 // ............................................*...................
        // smlsl v<point_product_35>.2d, v<mul_38>.2s, v28.2s                      // ..................................................*.............
        // smlsl2 v<point_product_36>.2d, v<mul_38>.4s, v28.4s                     // .................................................*..............
        // uzp2 v<uzp2_39>.4s, v<point_product_35>.4s, v<point_product_36>.4s      // ......................................................*.........
        // smull v<point_product_40>.2d, v<sub_14>.2s, v<sub_28>.2s                // ................................*...............................
        // smull2 v<point_product_41>.2d, v<sub_14>.4s, v<sub_28>.4s               // ...............................*................................
        // uzp1 v<uzp1_42>.4s, v<point_product_40>.4s, v<point_product_41>.4s      // ....................................*...........................
        // mul v<mul_43>.4s, v<uzp1_42>.4s, v29.4s                                 // ......................................*.........................
        // smlsl v<point_product_40>.2d, v<mul_43>.2s, v28.2s                      // ...............................................*................
        // smlsl2 v<point_product_41>.2d, v<mul_43>.4s, v28.4s                     // ................................................*...............
        // uzp2 v<uzp2_44>.4s, v<point_product_40>.4s, v<point_product_41>.4s      // .......................................................*........
        // smull v<point_product_45>.2d, v<add_15>.2s, v<add_29>.2s                // ............................*...................................
        // smull2 v<point_product_46>.2d, v<add_15>.4s, v<add_29>.4s               // ...........................*....................................
        // uzp1 v<uzp1_47>.4s, v<point_product_45>.4s, v<point_product_46>.4s      // ................................*...............................
        // mul v<mul_48>.4s, v<uzp1_47>.4s, v29.4s                                 // ..................................*.............................
        // smlsl v<point_product_45>.2d, v<mul_48>.2s, v28.2s                      // .........................................*......................
        // smlsl2 v<point_product_46>.2d, v<mul_48>.4s, v28.4s                     // ........................................*.......................
        // uzp2 v<uzp2_49>.4s, v<point_product_45>.4s, v<point_product_46>.4s      // ..............................................*.................
        // smull v<point_product_50>.2d, v<sub_16>.2s, v<sub_30>.2s                // .............................*..................................
        // smull2 v<point_product_51>.2d, v<sub_16>.4s, v<sub_30>.4s               // ..............................*.................................
        // uzp1 v<uzp1_52>.4s, v<point_product_50>.4s, v<point_product_51>.4s      // ..................................*.............................
        // mul v<mul_53>.4s, v<uzp1_52>.4s, v29.4s                                 // ....................................*...........................
        // smlsl v<point_product_50>.2d, v<mul_53>.2s, v28.2s                      // ..........................................*.....................
        // smlsl2 v<point_product_51>.2d, v<mul_53>.4s, v28.4s                     // ...........................................*....................
        // uzp2 v<uzp2_54>.4s, v<point_product_50>.4s, v<point_product_51>.4s      // ...............................................*................
        // add v<add_55>.4s, v<uzp2_39>.4s, v<uzp2_44>.4s                          // ..........................................................*.....
        // sub v<sub_56>.4s, v<uzp2_39>.4s, v<uzp2_44>.4s                          // .........................................................*......
        // add v<add_57>.4s, v<uzp2_49>.4s, v<uzp2_54>.4s                          // ..........................................................*.....
        // sub v<sub_58>.4s, v<uzp2_49>.4s, v<uzp2_54>.4s                          // .................................................*..............
        // add v<add_59>.4s, v<add_55>.4s, v<add_57>.4s                            // ............................................................*...
        // sub v<sub_60>.4s, v<add_55>.4s, v<add_57>.4s                            // ............................................................*...
        // mul v<column_product_61>.4s, v<sub_58>.4s, v<input_2>.s[0]              // ......................................................*.........
        // sqrdmulh v<column_quotient_62>.4s, v<sub_58>.4s, v<input_2>.s[1]        // ...................................................*............
        // mls v<column_product_61>.4s, v<column_quotient_62>.4s, v28.4s           // ........................................................*.......
        // add v<add_63>.4s, v<sub_56>.4s, v<column_product_61>.4s                 // .............................................................*..
        // sub v<sub_64>.4s, v<sub_56>.4s, v<column_product_61>.4s                 // .............................................................*..
        // str q<add_59>, [x5]                                                     // ..............................................................*.
        // str q<add_63>, [x5, #16]                                                // ...............................................................*
        // str q<sub_60>, [x5, #32]                                                // ..............................................................*.
        // str q<sub_64>, [x5, #48]                                                // ...............................................................*

        slothy_zone11_end:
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
        slothy_zone12_begin:
                                                 // Instructions:    109
                                                 // Expected cycles: 69
                                                 // Expected IPC:    1.58
                                                 //
                                                 // Cycle bound:     69.0
                                                 // IPC bound:       1.58
                                                 //
                                                 // Wall time:     5.19s
                                                 // User time:     5.19s
                                                 //
                                                 // ------------------------- cycle (expected) ------------------------->
                                                 // 0                        25                       50
                                                 // |------------------------|------------------------|------------------
        ldr q0, [x12]                            // *.................................................................... // @slothy:reads=["ntt_x12_0"]
        ldr q6, [x10]                            // *.................................................................... // @slothy:reads=["ntt_x10_0"]
        ldr q20, [x8]                            // .*................................................................... // @slothy:reads=["ntt_x8_0"]
        ldr q5, [x6]                             // .*................................................................... // @slothy:reads=["ntt_x6_0"]
        ldr q4, [x7]                             // ..*.................................................................. // @slothy:reads=["ntt_x7_0"]
        ldr q2, [x5]                             // ..*.................................................................. // @slothy:reads=["ntt_x5_0"]
        shadd v18.4S, v6.4S, v0.4S               // ....*................................................................
        shadd v1.4S, v20.4S, v5.4S               // .....*...............................................................
        add v17.4S, v20.4S, v5.4S                // .....*...............................................................
        sshr v7.4S, v2.4S, #1                    // ......*..............................................................
        add v17.4S, v17.4S, v6.4S                // .......*.............................................................
        ldr q3, [x7, #80]                        // .......*............................................................. // @slothy:reads=["ntt_x7_80"]
        add v18.4S, v1.4S, v18.4S                // .......*.............................................................
        add v18.4S, v18.4S, v7.4S                // .........*...........................................................
        add v17.4S, v17.4S, v0.4S                // .........*...........................................................
        add v18.4S, v18.4S, v4.4S                // ...........*.........................................................
        add v2.4S, v17.4S, v2.4S                 // ...........*.........................................................
        ldr q17, [x7, #96]                       // ...........*......................................................... // @slothy:reads=["ntt_x7_96"]
        sshr v18.4S, v18.4S, #27                 // .............*.......................................................
        mls v2.4S, v18.4S, v28.4S                // ...............*.....................................................
        sshr v7.4S, v2.4S, #31                   // ....................*................................................
        smull v21.2D, v2.2S, v3.S[0]             // ....................*................................................
        smull2 v22.2D, v2.4S, v3.S[0]            // .....................*...............................................
        zip1 v18.4S, v2.4S, v7.4S                // ......................*..............................................
        smlal v21.2D, v20.2S, v3.S[1]            // .......................*.............................................
        zip2 v7.4S, v2.4S, v7.4S                 // .......................*.............................................
        shl v16.2D, v18.2D, #3                   // ........................*............................................
        smlal v21.2D, v5.2S, v3.S[2]             // ........................*............................................
        ldr q1, [x7, #48]                        // ........................*............................................ // @slothy:reads=["ntt_x7_48"]
        smlal v21.2D, v6.2S, v3.S[3]             // .........................*...........................................
        umov x22, v18.d[0]                       // .........................*...........................................
        ext v19.16B, v24.16B, v16.16B, #8        // ..........................*..........................................
        smlal2 v22.2D, v20.4S, v3.S[1]           // ..........................*..........................................
        add x23, x11, x22                        // ...........................*.........................................
        smlal v21.2D, v0.2S, v17.S[0]            // ...........................*.........................................
        ldr q4, [x7, #16]                        // ...........................*......................................... // @slothy:reads=["ntt_x7_16"]
        shl v27.2D, v7.2D, #3                    // ...........................*.........................................
        smlal v19.2D, v2.2S, v1.S[0]             // ............................*........................................
        umov x24, v18.d[1]                       // ............................*........................................
        ldr q18, [x7, #64]                       // ............................*........................................ // @slothy:reads=["ntt_x7_64"]
        smlal v19.2D, v20.2S, v1.S[1]            // .............................*.......................................
        umov x21, v7.d[1]                        // .............................*.......................................
        smlal v19.2D, v5.2S, v1.S[2]             // ..............................*......................................
        mov v24.16B, v27.16B                     // ..............................*......................................
        smlal v19.2D, v6.2S, v1.S[3]             // ...............................*.....................................
        ext v16.16B, v16.16B, v27.16B, #8        // ...............................*.....................................
        smlal v19.2D, v0.2S, v18.S[0]            // ................................*....................................
        ext v27.16B, v23.16B, v21.16B, #8        // ................................*....................................
        smlal2 v22.2D, v5.4S, v3.S[2]            // .................................*...................................
        umov x28, v7.d[0]                        // .................................*...................................
        ldr q7, [x7, #32]                        // .................................*................................... // @slothy:reads=["ntt_x7_32"]
        smlal v27.2D, v2.2S, v4.S[0]             // ..................................*..................................
        smlal v27.2D, v20.2S, v4.S[1]            // ...................................*.................................
        smlal v27.2D, v5.2S, v4.S[2]             // ....................................*................................
        umov x27, v19.d[0]                       // ....................................*................................
        umov x17, v19.d[1]                       // .....................................*...............................
        smlal v27.2D, v6.2S, v4.S[3]             // .....................................*...............................
        smlal v27.2D, v0.2S, v7.S[0]             // ......................................*..............................
        smlal2 v22.2D, v6.4S, v3.S[3]            // .......................................*.............................
        smlal2 v22.2D, v0.4S, v17.S[0]           // ........................................*............................
        smlal2 v16.2D, v2.4S, v1.S[0]            // .........................................*...........................
        smlal2 v16.2D, v20.4S, v1.S[1]           // ..........................................*..........................
        umov x20, v27.d[0]                       // ..........................................*..........................
        umov x22, v27.d[1]                       // ...........................................*.........................
        ext v27.16B, v21.16B, v22.16B, #8        // ............................................*........................
        add x25, x20, x23, asr   #13             // ............................................*........................
        smlal2 v16.2D, v5.4S, v1.S[2]            // .............................................*.......................
        smlal2 v27.2D, v2.4S, v4.S[0]            // ..............................................*......................
        add x19, x27, x25, asr   #32             // ..............................................*......................
        smlal2 v27.2D, v20.4S, v4.S[1]           // ...............................................*.....................
        smlal2 v27.2D, v5.4S, v4.S[2]            // ................................................*....................
        asr x11, x19, #19                        // ................................................*....................
        smlal2 v27.2D, v6.4S, v4.S[3]            // .................................................*...................
        add x24, x11, x24                        // .................................................*...................
        bfi x25, x19, #32, #32                   // ..................................................*..................
        add x26, x22, x24, asr   #13             // ..................................................*..................
        smlal2 v27.2D, v0.4S, v7.S[0]            // ..................................................*..................
        smlal2 v16.2D, v6.4S, v1.S[3]            // ...................................................*.................
        add x19, x17, x26, asr   #32             // ....................................................*................
        and x27, x24, #8191                      // ....................................................*................
        smlal2 v16.2D, v0.4S, v18.S[0]           // ....................................................*................
        mov v23.16B, v22.16B                     // .....................................................*...............
        asr x11, x19, #19                        // ......................................................*..............
        umov x24, v27.d[0]                       // ......................................................*..............
        add x17, x11, x28                        // .......................................................*.............
        bfi x26, x19, #32, #32                   // .......................................................*.............
        add x16, x24, x17, asr   #13             // ........................................................*............
        umov x24, v16.d[0]                       // ........................................................*............
        orr x27, x27, x26, lsl   #13             // ........................................................*............
        and x19, x23, #8191                      // .........................................................*...........
        str x27, [x0, #8]                        // .........................................................*........... // @slothy:writes=["ntt_x0_8"]
        orr x28, x19, x25, lsl   #13             // ..........................................................*..........
        add x24, x24, x16, asr   #32             // ..........................................................*..........
        umov x19, v27.d[1]                       // ..........................................................*..........
        str x28, [x0, #0]                        // ...........................................................*......... // @slothy:writes=["ntt_x0_0"]
        umov x28, v16.d[1]                       // ...........................................................*.........
        asr x11, x24, #19                        // ............................................................*........
        bfi x16, x24, #32, #32                   // ............................................................*........
        add x24, x11, x21                        // .............................................................*.......
        add x20, x19, x24, asr   #13             // ..............................................................*......
        and x24, x24, #8191                      // ..............................................................*......
        add x21, x28, x20, asr   #32             // ................................................................*....
        and x19, x17, #8191                      // ................................................................*....
        bfi x20, x21, #32, #32                   // ..................................................................*..
        orr x28, x19, x16, lsl   #13             // ..................................................................*..
        str x28, [x0, #16]                       // ...................................................................*. // @slothy:writes=["ntt_x0_16"]
        orr x24, x24, x20, lsl   #13             // ...................................................................*.
        asr x11, x21, #19                        // ....................................................................*
        str x24, [x0, #24]                       // ....................................................................* // @slothy:writes=["ntt_x0_24"]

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
        // ldr q<input_10>, [x7]                                                               // ..*..................................................................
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
        // ldr q<input_21>, [x7, #80]                                                          // .......*.............................................................
        // ldr q<input_22>, [x7, #96]                                                          // ...........*.........................................................
        // smull v<crt_chunk_23>.2d, v<add_9>.2s, v<input_21>.s[0]                             // ....................*................................................
        // smlal v<crt_chunk_23>.2d, v<input_1>.2s, v<input_21>.s[1]                           // .......................*.............................................
        // smlal v<crt_chunk_23>.2d, v<input_2>.2s, v<input_21>.s[2]                           // ........................*............................................
        // smlal v<crt_chunk_23>.2d, v<input_3>.2s, v<input_21>.s[3]                           // .........................*...........................................
        // smlal v<crt_chunk_23>.2d, v<input_4>.2s, v<input_22>.s[0]                           // ...........................*.........................................
        // smull2 v<crt_chunk_24>.2d, v<add_9>.4s, v<input_21>.s[0]                            // .....................*...............................................
        // smlal2 v<crt_chunk_24>.2d, v<input_1>.4s, v<input_21>.s[1]                          // ..........................*..........................................
        // smlal2 v<crt_chunk_24>.2d, v<input_2>.4s, v<input_21>.s[2]                          // .................................*...................................
        // smlal2 v<crt_chunk_24>.2d, v<input_3>.4s, v<input_21>.s[3]                          // .......................................*.............................
        // smlal2 v<crt_chunk_24>.2d, v<input_4>.4s, v<input_22>.s[0]                          // ........................................*............................
        // shl v<crt_upper_25>.2d, v<zip1_19>.2d, #3                                           // ........................*............................................
        // shl v<crt_upper_26>.2d, v<zip2_20>.2d, #3                                           // ...........................*.........................................
        // ext v<previous_crt_upper_27>.16b, v23.16b, v<crt_chunk_23>.16b, #8                  // ................................*....................................
        // ext v<previous_crt_upper_28>.16b, v<crt_chunk_23>.16b, v<crt_chunk_24>.16b, #8      // ............................................*........................
        // mov v23.16b, v<crt_chunk_24>.16b                                                    // .....................................................*...............
        // ldr q<input_29>, [x7, #16]                                                          // ...........................*.........................................
        // ldr q<input_30>, [x7, #32]                                                          // .................................*...................................
        // smlal v<previous_crt_upper_27>.2d, v<add_9>.2s, v<input_29>.s[0]                    // ..................................*..................................
        // smlal v<previous_crt_upper_27>.2d, v<input_1>.2s, v<input_29>.s[1]                  // ...................................*.................................
        // smlal v<previous_crt_upper_27>.2d, v<input_2>.2s, v<input_29>.s[2]                  // ....................................*................................
        // smlal v<previous_crt_upper_27>.2d, v<input_3>.2s, v<input_29>.s[3]                  // .....................................*...............................
        // smlal v<previous_crt_upper_27>.2d, v<input_4>.2s, v<input_30>.s[0]                  // ......................................*..............................
        // smlal2 v<previous_crt_upper_28>.2d, v<add_9>.4s, v<input_29>.s[0]                   // ..............................................*......................
        // smlal2 v<previous_crt_upper_28>.2d, v<input_1>.4s, v<input_29>.s[1]                 // ...............................................*.....................
        // smlal2 v<previous_crt_upper_28>.2d, v<input_2>.4s, v<input_29>.s[2]                 // ................................................*....................
        // smlal2 v<previous_crt_upper_28>.2d, v<input_3>.4s, v<input_29>.s[3]                 // .................................................*...................
        // smlal2 v<previous_crt_upper_28>.2d, v<input_4>.4s, v<input_30>.s[0]                 // ..................................................*..................
        // ext v<previous_crt_upper_31>.16b, v24.16b, v<crt_upper_25>.16b, #8                  // ..........................*..........................................
        // ext v<previous_crt_upper_32>.16b, v<crt_upper_25>.16b, v<crt_upper_26>.16b, #8      // ...............................*.....................................
        // mov v24.16b, v<crt_upper_26>.16b                                                    // ..............................*......................................
        // ldr q<input_33>, [x7, #48]                                                          // ........................*............................................
        // ldr q<input_34>, [x7, #64]                                                          // ............................*........................................
        // smlal v<previous_crt_upper_31>.2d, v<add_9>.2s, v<input_33>.s[0]                    // ............................*........................................
        // smlal v<previous_crt_upper_31>.2d, v<input_1>.2s, v<input_33>.s[1]                  // .............................*.......................................
        // smlal v<previous_crt_upper_31>.2d, v<input_2>.2s, v<input_33>.s[2]                  // ..............................*......................................
        // smlal v<previous_crt_upper_31>.2d, v<input_3>.2s, v<input_33>.s[3]                  // ...............................*.....................................
        // smlal v<previous_crt_upper_31>.2d, v<input_4>.2s, v<input_34>.s[0]                  // ................................*....................................
        // smlal2 v<previous_crt_upper_32>.2d, v<add_9>.4s, v<input_33>.s[0]                   // .........................................*...........................
        // smlal2 v<previous_crt_upper_32>.2d, v<input_1>.4s, v<input_33>.s[1]                 // ..........................................*..........................
        // smlal2 v<previous_crt_upper_32>.2d, v<input_2>.4s, v<input_33>.s[2]                 // .............................................*.......................
        // smlal2 v<previous_crt_upper_32>.2d, v<input_3>.4s, v<input_33>.s[3]                 // ...................................................*.................
        // smlal2 v<previous_crt_upper_32>.2d, v<input_4>.4s, v<input_34>.s[0]                 // ....................................................*................
        // umov x<umov_35>, v<previous_crt_upper_27>.d[0]                                      // ..........................................*..........................
        // umov x<umov_36>, v<previous_crt_upper_31>.d[0]                                      // ....................................*................................
        // umov x<umov_37>, v<zip1_19>.d[0]                                                    // .........................*...........................................
        // add x<add_38>, x11, x<umov_37>                                                      // ...........................*.........................................
        // add x<umov_35>, x<umov_35>, x<add_38>, asr #13                                      // ............................................*........................
        // add x<umov_36>, x<umov_36>, x<umov_35>, asr #32                                     // ..............................................*......................
        // asr x11, x<umov_36>, #19                                                            // ................................................*....................
        // bfi x<umov_35>, x<umov_36>, #32, #32                                                // ..................................................*..................
        // and x<and_39>, x<add_38>, #8191                                                     // .........................................................*...........
        // orr x<orr_40>, x<and_39>, x<umov_35>, lsl #13                                       // ..........................................................*..........
        // str x<orr_40>, [x0, #0]                                                             // ...........................................................*.........
        // umov x<umov_41>, v<previous_crt_upper_27>.d[1]                                      // ...........................................*.........................
        // umov x<umov_42>, v<previous_crt_upper_31>.d[1]                                      // .....................................*...............................
        // umov x<umov_43>, v<zip1_19>.d[1]                                                    // ............................*........................................
        // add x<add_44>, x11, x<umov_43>                                                      // .................................................*...................
        // add x<umov_41>, x<umov_41>, x<add_44>, asr #13                                      // ..................................................*..................
        // add x<umov_42>, x<umov_42>, x<umov_41>, asr #32                                     // ....................................................*................
        // asr x11, x<umov_42>, #19                                                            // ......................................................*..............
        // bfi x<umov_41>, x<umov_42>, #32, #32                                                // .......................................................*.............
        // and x<and_45>, x<add_44>, #8191                                                     // ....................................................*................
        // orr x<orr_46>, x<and_45>, x<umov_41>, lsl #13                                       // ........................................................*............
        // str x<orr_46>, [x0, #8]                                                             // .........................................................*...........
        // umov x<umov_47>, v<previous_crt_upper_28>.d[0]                                      // ......................................................*..............
        // umov x<umov_48>, v<previous_crt_upper_32>.d[0]                                      // ........................................................*............
        // umov x<umov_49>, v<zip2_20>.d[0]                                                    // .................................*...................................
        // add x<add_50>, x11, x<umov_49>                                                      // .......................................................*.............
        // add x<umov_47>, x<umov_47>, x<add_50>, asr #13                                      // ........................................................*............
        // add x<umov_48>, x<umov_48>, x<umov_47>, asr #32                                     // ..........................................................*..........
        // asr x11, x<umov_48>, #19                                                            // ............................................................*........
        // bfi x<umov_47>, x<umov_48>, #32, #32                                                // ............................................................*........
        // and x<and_51>, x<add_50>, #8191                                                     // ................................................................*....
        // orr x<orr_52>, x<and_51>, x<umov_47>, lsl #13                                       // ..................................................................*..
        // str x<orr_52>, [x0, #16]                                                            // ...................................................................*.
        // umov x<umov_53>, v<previous_crt_upper_28>.d[1]                                      // ..........................................................*..........
        // umov x<umov_54>, v<previous_crt_upper_32>.d[1]                                      // ...........................................................*.........
        // umov x<umov_55>, v<zip2_20>.d[1]                                                    // .............................*.......................................
        // add x<add_56>, x11, x<umov_55>                                                      // .............................................................*.......
        // add x<umov_53>, x<umov_53>, x<add_56>, asr #13                                      // ..............................................................*......
        // add x<umov_54>, x<umov_54>, x<umov_53>, asr #32                                     // ................................................................*....
        // asr x11, x<umov_54>, #19                                                            // ....................................................................*
        // bfi x<umov_53>, x<umov_54>, #32, #32                                                // ..................................................................*..
        // and x<and_57>, x<add_56>, #8191                                                     // ..............................................................*......
        // orr x<orr_58>, x<and_57>, x<umov_53>, lsl #13                                       // ...................................................................*.
        // str x<orr_58>, [x0, #24]                                                            // ....................................................................*

        slothy_zone12_end:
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
    add sp, sp, #6, lsl #12
    ldr x30, [sp, #80]
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #96
    ret
.size mul32768, .-mul32768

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
.Lwntt_f0_pair1024:
    .word 1, 28242170, 71064168, -19223387
    .word 8, 225992533, 568652173, -153824650
    .word -75074761, 110403916, -101483624, -1562592
    .word -600744752, 883447010, -812067248, -12503789
    .word 1, 71064168, 39593842, -64217206
    .word 8, 568652173, 316828085, -513863101
    .word 39593842, -128003797, -64217206, -57455860
    .word 316828085, -1024280441, -513863101, -459759124
    .word 29274521, -73081523, -66148505, -92650808
    .word 234253358, -584794954, -529317266, -741387464
    .word -102773617, -37051834, 49823188, 120936039
    .word -822389712, -296487055, 398682837, 967724569
    .word -102773617, 87088032, -37051834, 44144526
    .word -822389712, 696874389, -296487055, 353242448
    .word -3179002, -99693395, 130557622, -134100899
    .word -25438226, -797741918, 1044716030, -1073069168
    .word -47600907, 2419351, 122985686, -21625356
    .word -380900248, 19359534, 984125749, -173045095
    .word 49823188, -77389872, 120936039, -42156432
    .word 398682837, -619270163, 967724569, -337333812
    .word 78852289, 114486793, 42733001, -6010959
    .word 630972356, 916118002, 341947490, -48099415
    .word -51997749, 83853696, 66112528, 87844233
    .word -416083573, 670993382, 529029380, 702925474
    .word -47600907, 51974898, 2419351, -64764693
    .word -380900248, 415900721, 19359534, -518244066
    .word -33383981, 66298746, 27692847, -74093574
    .word -267137066, 530519487, 221596876, -592893339
    .word -90670588, -133081916, 111284191, 53818192
    .word -725541836, -1064915313, 890490930, 430650674
    .word 122985686, 118377542, -21625356, -107197955
    .word 984125749, 947251595, -173045095, -857793059
    .word -112472991, 68559335, 104174682, 30930936
    .word -900003652, 548608616, 833600969, 247507914
    .word -73825164, 9757140, -34809444, 132703565
    .word -590745535, 78076181, -278543555, 1061887766
    .word -51997749, 65413984, 83853696, 97439895
    .word -416083573, 523439663, 670993382, 779709516
    .word 46529833, 78049958, 91898237, 126063290
    .word 372329563, 624552140, 735365426, 1008752594
    .word -133035932, -14542514, 115504656, 104784816
    .word -1064547351, -116368522, 924262895, 838483233
    .word 66112528, 72621624, 87844233, 110201077
    .word 529029380, 581114864, 702925474, 881823902
    .word 25574347, 84058929, 69161747, -53222994
    .word 204644737, 672635647, 553429088, -425887927
    .word 62061822, 54284329, 128164980, 96648403
    .word 496615818, 434380680, 1025570220, 773376034
    .word -90670588, 98861208, -133081916, -10143115
    .word -725541836, 791082797, -1064915313, -81164735
    .word 105446074, 77981460, -29871855, 66310724
    .word 843774589, 624004022, -239033197, 530615335
    .word -69574326, -6576175, 119224607, -47751177
    .word -556730526, -52622247, 954029770, -382102701
    .word 111284191, 58711370, 53818192, -40718170
    .word 890490930, 469805657, 430650674, -325824906
    .word -102065274, 131491239, -108810259, 113948404
    .word -816721584, 1052186790, -870694641, 911809838
    .word -102579498, 117496916, 120670867, 123954975
    .word -820836380, 940204867, 965602675, 991881955
    .word -73825164, -8411857, 9757140, 34971158
    .word -590745535, -67311289, 78076181, 279837583
    .word 72052889, -14568946, -59283803, 68493159
    .word 576563873, -116580029, -474386239, 548079078
    .word -7802111, 119707826, -33165861, 34119889
    .word -62432130, 957896466, -265391680, 273025768
    .word -34809444, 69773246, 132703565, -26344019
    .word -278543555, 558322275, 1061887766, -210803617
    .word 78462606, -65324949, 99962405, 11500489
    .word 627854130, -522727209, 799894524, 92026379
    .word -47713731, 78488715, 4690923, 37667151
    .word -381803060, 628063053, 37536548, 301410793
    .word -133035932, 35754446, -14542514, 101003336
    .word -1064547351, 286105417, -116368522, 808224005
    .word 42982065, 126188511, -40475021, -67970382
    .word 343940489, 1009754606, -323879239, -543895841
    .word 87759933, 21713495, 91114882, 63703579
    .word 702250909, 173750379, 729097055, 509753082
    .word 115504656, -9842125, 104784816, 43194148
    .word 924262895, -78756227, 838483233, 345637567
    .word -92760331, 61345534, 3883583, -96828143
    .word -742263862, 490884115, 31076251, -774814305
    .word 83571649, 106640438, -95727610, -106338196
    .word 668736455, 853331834, -766007891, -850913307
    .word 62061822, 75073484, 54284329, 61574386
    .word 496615818, 600734533, 434380680, 492715378
    .word 19095174, 62408001, -63350037, 42980173
    .word 152798696, 499385927, -506924055, 343925349
    .word -46265048, -123185272, -41084242, 96142103
    .word -370210766, -985722827, -328754197, 769324645
    .word 128164980, 131304314, 96648403, -49675259
    .word 1025570220, 1050691024, 773376034, -397499116
    .word 97617150, -40550456, 72738487, -129101436
    .word 781127902, -324482866, 582049996, -1033063697
    .word -39264098, 59208162, 6323336, -9446767
    .word -314189489, 473780963, 50599041, -75592591
    .word -69574326, 12196542, -6576175, -48471700
    .word -556730526, 97596163, -52622247, -387868293
    .word -93509205, -68736878, -80159028, -101414187
    .word -748256317, -550029306, -641428820, -811511616
    .word -84873119, 68136911, -124918999, 39153512
    .word -679150758, 545228398, -999596030, 313304585
    .word 119224607, -99392088, -47751177, 103019692
    .word 954029770, -795330874, -382102701, 824358792
    .word 70982951, -5829490, -15417588, 29987725
    .word 568002278, -46647308, -123370823, 239960383
    .word -84893967, -75673633, -71460019, -58071669
    .word -679317582, -605536898, -571819754, -464686799
    .word -102579498, -100229847, 117496916, 103234978
    .word -820836380, -802034582, 940204867, 826081501
    .word 119480423, -87074609, -74998629, 63483304
    .word 956076798, -696766979, -600135547, 507990451
    .word -125976015, 12328961, 74680748, 2795054
    .word -1008054223, 98655774, 597591878, 22365892
    .word 120670867, 56155754, 123954975, -130696933
    .word 965602675, 449355736, 991881955, -1045830790
    .word 86517113, -95282463, 56700993, 58786546
    .word 692305921, -762445845, 453718713, 470407212
    .word 94135184, 27244461, 75324254, -13250338
    .word 753265372, 218008912, 602741183, -106028589
    .word -7802111, 67225153, 119707826, -93469550
    .word -62432130, 537932553, 957896466, -747939000
    .word 112745081, 107527972, -39141691, 7460524
    .word 902180904, 860433840, -313209994, 59698767
    .word -71274504, 7055647, 109254766, -33479018
    .word -570335272, 56458960, 874251565, -267897548
    .word -33165861, 85252512, 34119889, -67620310
    .word -265391680, 682186643, 273025768, -541094581
    .word -131798756, -119568150, 77337691, 61997323
    .word -1054647526, -956778785, 618852613, 496099700
    .word 99790517, 90597117, 114407843, 19493867
    .word 798519084, 724953924, 915486248, 155989019
    .word -47713731, 13458851, 78488715, 97318594
    .word -381803060, 107697101, 628063053, 778738871
    .word -89995519, -23606744, 81777479, -95251863
    .word -720139965, -188900069, 654379590, -762200985
    .word 105312654, 98142515, -118939950, 41086336
    .word 842706968, 785331848, -951751958, 328770953
    .word 4690923, -40158424, 37667151, 85678851
    .word 37536548, -321345844, 301410793, 685598188
    .word 115957373, 20857483, -124400208, -11100143
    .word 927885515, 166900611, -995444689, -88822829
    .word 35289455, 22463657, -76707105, 18399308
    .word 282384580, 179753140, -613806693, 147230408
    .word 87759933, 4839268, 21713495, -55567611
    .word 702250909, 38723598, 173750379, -444649443
    .word -96332896, -34481514, 78607636, 34855849
    .word -770851361, -275919474, 629014654, 278914885
    .word -18186460, 18729522, 99093252, 13860432
    .word -145527209, 149872765, 792939602, 110910533
    .word 91114882, 92160417, 63703579, 47375162
    .word 729097055, 737463378, 509753082, 379093847
    .word 57801361, -129576773, 26687688, -43575145
    .word 462523807, -1036867322, 213553640, -348686287
    .word -72061017, -18203709, -121675103, -122008382
    .word -576628912, -145665234, -973638525, -976305408
    .word 83571649, -34256894, 106640438, 93740850
    .word 668736455, -274122075, 853331834, 750109930
    .word 47877183, -5299132, -85021501, -123335450
    .word 383110996, -42403408, -680338104, -986924545
    .word 133782759, 86730411, 100099056, 67012048
    .word 1070523426, 694012722, 800987999, 536227297
    .word -95727610, -71598752, -106338196, 102496964
    .word -766007891, -572929889, -850913307, 820175947
    .word -52673254, -49057739, 15927889, -23892097
    .word -421488933, -392557750, 127454228, -191183451
    .word -108349160, -10130658, -47317233, -84143174
    .word -867004948, -81065055, -378630302, -673309772
    .word -46265048, -102915173, -123185272, -18298478
    .word -370210766, -823522436, -985722827, -146423571
    .word -25800822, 99187435, 85922744, -95434564
    .word -206456980, 793693250, 687549808, -763662950
    .word 48587502, -91452641, 111341228, -118518376
    .word 388794935, -731799787, 890947337, -948378542
    .word -41084242, -58644800, 96142103, -42585458
    .word -328754197, -469272967, 769324645, -340766858
    .word -76642651, -5292226, 118841873, 65593170
    .word -613290935, -42348147, 950967150, 524873501
    .word -92744225, -34339674, 70582130, -47994339
    .word -742134983, -274784477, 564794927, -384048472
    .word -39264098, 109479656, 59208162, -109902969
    .word -314189489, 876051124, 473780963, -879438455
    .word 33727019, -82934386, 32225581, 107562680
    .word 269882040, -663637106, 257867603, 860711571
    .word 131414476, -97765534, -67307067, -113201512
    .word 1051572536, -782315264, -538588025, -905833243
    .word 6323336, 113309038, -9446767, 73698550
    .word 50599041, 906693661, -75592591, 589732375
    .word 103143177, -85340443, 98878775, 49504466
    .word 825346914, -682890263, 791223367, 396132439
    .word -124730815, 37011073, 88552238, -28824907
    .word -998090191, 296160888, 708590897, -230655568
    .word -84873119, -89982925, 68136911, 50222736
    .word -679150758, -720039188, 545228398, 401880002
    .word -82776351, 23405380, -11101448, 82684352
    .word -662372518, 187288764, -88833271, 661636346
    .word -75074761, -101483624, 29274521, -66148505
    .word -600744752, -812067248, 234253358, -529317266
    .word -124918999, 129490303, 39153512, -8950678
    .word -999596030, 1036175393, 313304585, -71622910
    .word 82771912, -61644903, -108083129, -91704337
    .word 662336997, -493279652, -864876180, -733813847
    .word -3179002, 130557622, 78852289, 42733001
    .word -25438226, 1044716030, 630972356, 341947490
    .word -84893967, -79136411, -75673633, -125267062
    .word -679317582, -633245887, -605536898, -1002381214
    .word -57538295, 131377029, -108965460, -81527994
    .word -460418765, 1051272887, -871936552, -652383223
    .word -33383981, 27692847, -112472991, 104174682
    .word -267137066, 221596876, -900003652, 833600969
    .word -71460019, 82155735, -58071669, 95861179
    .word -571819754, 657406377, -464686799, 767076704
    .word 40758458, 5905084, 71295013, 34019410
    .word 326147289, 47252208, 570499384, 272221739
    .word 46529833, 91898237, 25574347, 69161747
    .word 372329563, 735365426, 204644737, 553429088
    .word -125976015, 100457939, 12328961, 58483920
    .word -1008054223, 803859764, 98655774, 467985613
    .word -69075086, 14237844, 101839787, 44547301
    .word -552735631, 113930567, 814917247, 356465434
    .word 105446074, -29871855, -102065274, -108810259
    .word 843774589, -239033197, -816721584, -870694641
    .word 74680748, 66242139, 2795054, 61664240
    .word 597591878, 530066521, 22365892, 493434386
    .word -105996489, 67321994, -106542036, 21739535
    .word -848178984, 538707470, -852544426, 173958750
    .word 72052889, -59283803, 78462606, 99962405
    .word 576563873, -474386239, 627854130, 799894524
    .word 94135184, -62844488, 27244461, 103731033
    .word 753265372, -502878675, 218008912, 830050910
    .word 36955649, -76925614, 25065602, 10112777
    .word 295717388, -615555192, 200573783, 80921972
    .word 42982065, -40475021, -92760331, 3883583
    .word 343940489, -323879239, -742263862, 31076251
    .word 75324254, 61040039, -13250338, -60072008
    .word 602741183, 488439558, -106028589, -480693419
    .word -17079898, 80505160, -22541719, 66505970
    .word -136672551, 644198553, -180377789, 532177684
    .word 19095174, -63350037, 97617150, 72738487
    .word 152798696, -506924055, 781127902, 582049996
    .word -71274504, 42355602, 7055647, -31267878
    .word -570335272, 338927561, 56458960, -250204108
    .word -128108241, 132750946, 23486645, -10720790
    .word -1025116197, 1062266907, 187939043, -85787264
    .word -93509205, -80159028, 70982951, -15417588
    .word -748256317, -641428820, 568002278, -123370823
    .word 109254766, -79852752, -33479018, -17231623
    .word 874251565, -638978014, -267897548, -137886647
    .word 59966873, 75537498, 44942358, -50138453
    .word 479852134, 604447552, 359626662, -401205573
    .word 119480423, -74998629, 86517113, 56700993
    .word 956076798, -600135547, 692305921, 453718713
    .word 99790517, 64884498, 90597117, -43104106
    .word 798519084, 519202741, 724953924, -344917055
    .word 18533839, -108115637, -94666956, -83231671
    .word 148306919, -865136308, -757520587, -666015967
    .word 112745081, -39141691, -131798756, 77337691
    .word 902180904, -313209994, -1054647526, 618852613
    .word 114407843, -59284831, 19493867, 21116414
    .word 915486248, -474394465, 155989019, 168972564
    .word 11695616, -123440080, -9720223, -35924353
    .word 93587776, -987761789, -77780773, -287465005
    .word -89995519, 81777479, 115957373, -124400208
    .word -720139965, 654379590, 927885515, -995444689
    .word 105312654, -78649100, 98142515, 39269267
    .word 842706968, -629346447, 785331848, 314230851
    .word -73648196, 98889920, 10571783, -32260862
    .word -589329445, 791312549, 84594917, -258149920
    .word -96332896, 78607636, 57801361, 26687688
    .word -770851361, 629014654, 462523807, 213553640
    .word -118939950, -126945619, 41086336, -112003761
    .word -951751958, -1015812949, 328770953, -896248895
    .word -62045777, 62117518, -133503098, 124590349
    .word -496487427, 497061495, -1068285592, 996966188
    .word 47877183, -85021501, -52673254, 15927889
    .word 383110996, -680338104, -421488933, 127454228
    .word 35289455, 44301230, 22463657, -47879495
    .word 282384580, 354496386, 179753140, -383129496
    .word -76573097, -117221766, 78777967, 21080194
    .word -612734367, -938003129, 630377634, 168682734
    .word -25800822, 85922744, -76642651, 118841873
    .word -206456980, 687549808, -613290935, 950967150
    .word -76707105, 27056737, 18399308, 25853611
    .word -613806693, 216506753, 147230408, 206879395
    .word -68315815, -86901749, -50725340, 119169851
    .word -546659980, -695383761, -405901816, 953591615
    .word 33727019, 32225581, 103143177, 98878775
    .word 269882040, 257867603, 825346914, 791223367
    .word -18186460, 45686070, 18729522, 131023241
    .word -145527209, 365577811, 149872765, 1048441891
    .word 88202115, 126520315, -116401819, 57599709
    .word 705789229, 1012409687, -931441951, 460910197
    .word -82776351, -11101448, 82771912, -108083129
    .word -662372518, -88833271, 662336997, -864876180
    .word 99093252, -32087335, 13860432, 16128104
    .word 792939602, -256761365, 110910533, 129056339
    .word 126821849, -56246211, 55721255, -124400051
    .word 1014822548, -450079569, 445878895, -995443432
    .word -57538295, -108965460, 40758458, 71295013
    .word -460418765, -871936552, 326147289, 570499384
    .word -72061017, -81506359, -18203709, -12097645
    .word -576628912, -652210101, -145665234, -96804794
    .word 129001811, 57574719, -100484142, 122332647
    .word 1032266502, 460710228, -804069439, 978900162
    .word -69075086, 101839787, -105996489, -106542036
    .word -552735631, 814917247, -848178984, -852544426
    .word -121675103, 10003248, -122008382, 26067051
    .word -973638525, 80045526, -976305408, 208587332
    .word 66003795, -94612904, -25569479, -6574921
    .word 528159303, -757088065, -204605784, -52612213
    .word 36955649, 25065602, -17079898, -22541719
    .word 295717388, 200573783, -136672551, -180377789
    .word 133782759, -17861009, 86730411, 71847431
    .word 1070523426, -142922965, 694012722, 574919807
    .word -57620092, -133492414, -52226496, -45508694
    .word -461073301, -1068200099, -417913996, -364158457
    .word -128108241, 23486645, 59966873, 44942358
    .word -1025116197, 187939043, 479852134, 359626662
    .word 100099056, -95560742, 67012048, 35918322
    .word 800987999, -764672621, 536227297, 287416745
    .word 71471012, -119979522, 41630462, 56943278
    .word 571907720, -960070565, 333125024, 455657467
    .word 18533839, -94666956, 11695616, -9720223
    .word 148306919, -757520587, 93587776, -77780773
    .word -108349160, -100123291, -10130658, 91029450
    .word -867004948, -801181926, -81065055, 728413433
    .word 85069259, 85667364, 129187632, 72041134
    .word 680720261, 685506269, 1033753433, 576469810
    .word -73648196, 10571783, -62045777, -133503098
    .word -589329445, 84594917, -496487427, -1068285592
    .word -47317233, -25944135, -84143174, 36946189
    .word -378630302, -207603764, -673309772, 295641689
    .word -27685019, 16985430, 71933862, 6292910
    .word -221534237, 135916622, 575611424, 50355574
    .word -76573097, 78777967, -68315815, -50725340
    .word -612734367, 630377634, -546659980, -405901816
    .word 48587502, 24688427, -91452641, 69584498
    .word 388794935, 197555647, -731799787, 556811922
    .word -130838261, 48631162, -81956368, -54534442
    .word -1046961690, 389144300, -655811052, -436382073
    .word 88202115, -116401819, 126821849, 55721255
    .word 705789229, -931441951, 1014822548, 445878895
    .word 111341228, -117274103, -118518376, 74454717
    .word 890947337, -938421927, -948378542, 595783189
    .word -30748955, -60548134, 40553702, 87202272
    .word -246051710, -484503357, 324508841, 697788532
    .word 129001811, -100484142, 66003795, -25569479
    .word 1032266502, -804069439, 528159303, -204605784
    .word -92744225, 42719459, -34339674, -9810331
    .word -742134983, 341839128, -274784477, -78501813
    .word 5258704, -43783325, 41155851, 16471674
    .word 42079905, -350352134, 329327209, 131805571
    .word -57620092, -52226496, 71471012, 41630462
    .word -461073301, -417913996, 571907720, 333125024
    .word 70582130, 50986641, -47994339, -1613379
    .word 564794927, 407992734, -384048472, -12910184
    .word -92577793, -55609416, -13519489, 109642647
    .word -740803201, -444983965, -108182323, 877355371
    .word 85069259, 129187632, -27685019, 71933862
    .word 680720261, 1033753433, -221534237, 575611424
    .word 131414476, 98085790, -97765534, -49286409
    .word 1051572536, 784877938, -782315264, -394387557
    .word -70516281, 132483080, -13919506, 61720173
    .word -564268007, 1060123455, -111383241, 493881959
    .word -130838261, -81956368, -30748955, 40553702
    .word -1046961690, -655811052, -246051710, 324508841
    .word -67307067, 68267735, -113201512, -97007849
    .word -538588025, 546275246, -905833243, -776252304
    .word -130295133, -57635675, -104557084, 117507527
    .word -1042615605, -461197995, -836660932, 940289775
    .word 5258704, 41155851, -92577793, -13519489
    .word 42079905, 329327209, -740803201, -108182323
    .word -124730815, 56094099, 37011073, 83725194
    .word -998090191, 448862376, 296160888, 669965115
    .word 11699091, 63079505, 37936257, -13083849
    .word 93615583, 504759270, 303564167, -104696352
    .word -70516281, -13919506, -130295133, -104557084
    .word -564268007, -111383241, -1042615605, -836660932
    .word 88552238, 1698059, -28824907, -43078133
    .word 708590897, 13587789, -230655568, -344709220
    .word 109553202, -25345558, -128814716, -24153138
    .word 876639636, -202813978, -1030769377, -193272289
    .word 11699091, 37936257, 109553202, -128814716
    .word 93615583, 303564167, 876639636, -1030769377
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
.Lwntt_i0_pair1024:
    .word -130357008, -129973449, -106188227, -38469767
    .word -1043110726, -1040041505, -849713262, -307833289
    .word -103181353, -58710412, -52391193, -35522617
    .word -825652396, -469797991, -419231894, -284250332
    .word 1, 128814716, -109553202, -37936257
    .word 8, 1030769377, -876639636, -303564167
    .word 46392851, -49832492, 129053320, 85001356
    .word 371233440, -398757287, 1032678675, 680176904
    .word -7536331, -118189613, 11611643, 45173973
    .word -60305371, -945747796, 92915828, 361480035
    .word -11699091, 104557084, 130295133, 13919506
    .word -93615583, 836660932, 1042615605, 111383241
    .word -4999105, 116805067, -103101023, 116706219
    .word -40002606, 934668723, -825009599, 933877746
    .word 133592123, -8814120, 77043426, -33733956
    .word 1068997966, -70530179, 616497918, -269937550
    .word 70516281, 13519489, 92577793, -41155851
    .word 564268007, 108182323, 740803201, -329327209
    .word 94701090, 118930817, -29803559, -29210079
    .word 757793725, 951678876, -238486695, -233737696
    .word 115289149, -34689835, -34545365, 23588653
    .word 922538418, -277586449, -276430407, 188755306
    .word -5258704, -40553702, 30748955, 81956368
    .word -42079905, -324508841, 246051710, 655811052
    .word -67460212, -38984276, -91294486, -13226697
    .word -539813484, -311950367, -730534238, -105839415
    .word 41807349, 75369485, 40367520, -133690974
    .word 334540466, 603103120, 323019021, -1069788967
    .word 130838261, -71933862, 27685019, -129187632
    .word 1046961690, -575611424, 221534237, -1033753433
    .word -25816391, -77838298, 28034118, 118103550
    .word -206581562, -622858447, 224327711, 945059124
    .word 134156819, 75476866, 101562554, 65229561
    .word 1073516637, 603962378, 812698842, 521963919
    .word -85069259, -41630462, -71471012, 52226496
    .word -680720261, -333125024, -571907720, 417913996
    .word 90280729, -133010492, 130737532, 113973274
    .word 722422202, -1064343782, 1046155661, 912008847
    .word -42218365, -129789982, -126554333, 19047503
    .word -337829397, -1038573410, -1012681897, 152417235
    .word 57620092, 25569479, -66003795, 100484142
    .word 461073301, 204605784, -528159303, 804069439
    .word -32151397, -46638739, 109387678, -30385024
    .word -257273986, -373201024, 875315121, -243139551
    .word 74261270, 118089469, 14634458, -60730449
    .word 594235235, 944946448, 117104253, -485962233
    .word -129001811, -55721255, -126821849, 116401819
    .word -1032266502, -445878895, -1014822548, 931441951
    .word 101108523, -76457815, -59655031, -96621800
    .word 809065707, -611811886, -477356788, -773163158
    .word -96439657, -126065193, 104306561, 77653288
    .word -771705658, -1008767821, 834656258, 621378005
    .word -88202115, 50725340, 68315815, -78777967
    .word -705789229, 405901816, 546659980, -630377634
    .word -62964974, -85796481, 61063536, -775075
    .word -503842799, -686539458, 488627580, -6202114
    .word 27459073, -74616147, -44336676, -67371013
    .word 219726227, -597074944, -354780023, -539099718
    .word 76573097, 133503098, 62045777, -10571783
    .word 612734367, 1068285592, 496487427, -84594917
    .word -81226074, 58966088, -30149650, -26594329
    .word -649967273, 471843899, -241256100, -212806586
    .word -76953602, 62760304, 36986841, 92051784
    .word -615779150, 502205039, 295966984, 736594102
    .word 73648196, 9720223, -11695616, 94666956
    .word 589329445, 77780773, -93587776, 757520587
    .word -70058848, 30739752, -16499984, -9933923
    .word -560607649, 245978068, -132032106, -79490791
    .word 115992145, 28179864, 133100741, -34684532
    .word 928163759, 225493963, 1065065950, -277544015
    .word -18533839, -44942358, -59966873, -23486645
    .word -148306919, -359626662, -479852134, -187939043
    .word -90340087, 83163070, 81139272, -93827912
    .word -722897182, 665467025, 649272687, -750806596
    .word 37093132, 126578656, -4028998, -132751677
    .word 296817520, 1012876529, -32239855, -1062272756
    .word 128108241, 22541719, 17079898, -25065602
    .word 1025116197, 180377789, 136672551, -200573783
    .word 19559962, 78081171, 87318138, 6505022
    .word 156517908, 624801905, 698715686, 52052884
    .word -83790772, -32221095, 12463370, 28649044
    .word -670489867, -257831706, 99731308, 229248320
    .word -36955649, 106542036, 105996489, -101839787
    .word -295717388, 852544426, 848178984, -814917247
    .word 60549428, -114371230, 83056005, -130391863
    .word 484513712, -915193272, 664610296, -1043389634
    .word 114103435, 79189227, -73573859, 41123663
    .word 913050389, 633668518, -588734604, 329069642
    .word 69075086, -71295013, -40758458, 108965460
    .word 552735631, -570499384, -326147289, 871936552
    .word -111156262, -114336077, 15886075, -112357348
    .word -889467248, -914911980, 127119635, -899078282
    .word -17328132, 32459546, 108941208, -41742262
    .word -138658908, 259739780, 871742489, -334019643
    .word 57538295, 108083129, -82771912, 11101448
    .word 460418765, 864876180, -662336997, 88833271
    .word -126893608, -129679633, -33614622, 112907701
    .word -1015396760, -1037690403, -268982645, 903482181
    .word -131073697, -21649189, 130120133, -34614423
    .word -1048845638, -173235805, 1041215263, -276983006
    .word 82776351, -98878775, -103143177, -32225581
    .word 662372518, -791223367, -825346914, -257867603
    .word -20075650, 23263337, -25887221, 13643537
    .word -160644419, 186152143, -207148341, 109174950
    .word -24756336, 12921208, 70449883, -51051675
    .word -198099051, 103394907, 563736693, -408513133
    .word -33727019, -118841873, 76642651, -85922744
    .word -269882040, -950967150, 613290935, -687549808
    .word 122273996, 18631979, 95682595, 87671972
    .word 978430839, 149092231, 765647683, 701547050
    .word -76611209, 109023923, 39375484, -44443299
    .word -613039338, 872404370, 315080795, -355633215
    .word 25800822, -15927889, 52673254, 85021501
    .word 206456980, -127454228, 421488933, 680338104
    .word -32198131, -55502305, -111851915, 55138698
    .word -257647949, -444126868, -895033831, 441217301
    .word -69642071, -52600732, 128434140, 127232162
    .word -557272619, -420908615, 1027724025, 1018105853
    .word -47877183, -26687688, -57801361, -78607636
    .word -383110996, -213553640, -462523807, -629014654
    .word -902047, 77992978, 1681481, 85752606
    .word -7218138, 624096189, 13455133, 686188372
    .word 39669215, 122072944, -132718623, -126482295
    .word 317431217, 976822030, -1062008259, -1012105452
    .word 96332896, 124400208, -115957373, -81777479
    .word 770851361, 995444689, -927885515, -654379590
    .word 12824743, 125646835, -98548473, 82486552
    .word 102622998, 1005420140, -788580306, 660053559
    .word 120604904, -66355860, -27545811, -24664371
    .word 965074842, -530976511, -220420301, -197363152
    .word 89995519, -77337691, 131798756, 39141691
    .word 720139965, -618852613, 1054647526, 313209994
    .word 19535794, 49620162, -15654550, -124781000
    .word 156324517, 397058233, -125266982, -998491769
    .word -41578739, 130754041, 60425910, 6741043
    .word -332711139, 1046287765, 483525326, 53941513
    .word -112745081, -56700993, -86517113, 74998629
    .word -902180904, -453718713, -692305921, 600135547
    .word 4694778, 83302997, -93504876, 33933697
    .word 37567396, 666586714, -748221677, 271535868
    .word -5528556, 40473479, -66908288, -81532597
    .word -44239248, 323866900, -535397014, -652420056
    .word -119480423, 15417588, -70982951, 80159028
    .word -956076798, 123370823, -568002278, 641428820
    .word 38948213, -82927563, 51456099, 56909163
    .word 311661792, -663582509, 411749315, 455384480
    .word 87657541, 26394770, 17773866, -85397090
    .word 701431573, 211209724, 142225651, -683343549
    .word 93509205, -72738487, -97617150, 63350037
    .word 748256317, -582049996, -781127902, 506924055
    .word -47014938, -76559487, 95645304, 42457690
    .word -376211351, -612625460, 765349282, 339744464
    .word 50192149, 118497418, 61478905, -8753896
    .word 401635246, 948210837, 491951343, -70048269
    .word -19095174, -3883583, 92760331, 40475021
    .word -152798696, -31076251, 742263862, 323879239
    .word -108556508, -17843921, 109666405, 41842017
    .word -868664137, -142786227, 877545481, 334817877
    .word 110654518, -65583919, 38063493, 107780702
    .word 885452316, -524799475, 304582304, 862456173
    .word -42982065, -99962405, -78462606, 59283803
    .word -343940489, -799894524, -627854130, 474386239
    .word 102204149, 113456368, -97007584, 114871875
    .word 817832855, 907872589, -776250183, 919199410
    .word -6911245, -16415442, -82070016, -19644274
    .word -55303462, -131355605, -656720458, -157192569
    .word -72052889, 108810259, 102065274, 29871855
    .word -576563873, 870694641, 816721584, 239033197
    .word 121187508, -59982222, -96933471, -119354522
    .word 969736813, -479974956, -775657135, -955069344
    .word -86491679, -51320581, 88489805, 101446539
    .word -692102400, -410664906, 708091311, 811770495
    .word -105446074, -69161747, -25574347, -91898237
    .word -843774589, -553429088, -204644737, -735365426
    .word -25335238, 54280753, 118566558, -56578158
    .word -202731398, 434352065, 948764092, -452735794
    .word -10730348, -34074299, -65476955, -42912942
    .word -85863747, -272660959, -523943554, -343387370
    .word -46529833, -104174682, 112472991, -27692847
    .word -372329563, -833600969, 900003652, -221596876
    .word 116512038, 46950508, -101319895, -19620338
    .word 932323919, 375695785, -810757096, -157001034
    .word -3421056, -17587275, 107486295, -130383595
    .word -27375131, -140732558, 860100342, -1043323474
    .word 33383981, -42733001, -78852289, -130557622
    .word 267137066, -341947490, -630972356, -1044716030
    .word -25790345, -44300774, -24625288, 78501558
    .word -206373143, -354492737, -197050411, 628165822
    .word -80232502, 33889283, -23948682, 118621812
    .word -642016756, 271180469, -191636241, 949206232
    .word 3179002, 66148505, -29274521, 101483624
    .word 25438226, 529317266, -234253358, 812067248
    .word -23418491, 87490813, -87333089, 105842406
    .word -187393678, 700097424, -698835323, 846946019
    .word -102708239, -62214860, -132205459, -2005127
    .word -821866560, -497840421, -1057901945, -16044933
    .word 75074761, 28824907, -88552238, -37011073
    .word 600744752, 230655568, -708590897, -296160888
    .word 121554673, 111262024, -14760766, -112932048
    .word 972674850, 890313550, -118114964, -903677005
    .word -73194866, 81718308, -119106017, 56940287
    .word -585701919, 653906107, -953080818, 455633533
    .word 124730815, 113201512, 67307067, 97765534
    .word 998090191, 905833243, 538588025, 782315264
    .word -37878325, -104256983, -79965026, -50479262
    .word -303100598, -834259538, -639876425, -403932711
    .word -8896547, -25588522, -56775244, -51555053
    .word -71189756, -204758165, -454312867, -412541141
    .word -131414476, 47994339, -70582130, 34339674
    .word -1051572536, 384048472, -564794927, 274784477
    .word -119649372, -113850882, 88337678, 9610424
    .word -957428720, -911029472, 706873998, 76902167
    .word -4010389, 81745611, -50875100, 97316530
    .word -32090947, 654124584, -407100188, 778722355
    .word 92744225, 118518376, -111341228, 91452641
    .word 742134983, 948378542, -890947337, 731799787
    .word -103769781, -107121158, -105980322, 50094292
    .word -830360970, -857178533, -848049616, 400852199
    .word -125152732, 94476738, -28810848, 82715136
    .word -1001466351, 755998471, -230543068, 661882678
    .word -48587502, 84143174, 47317233, 10130658
    .word -388794935, 673309772, 378630302, 81065055
    .word 98766399, -24995337, 25786780, 85108445
    .word 790324139, -200011526, 206344616, 681033825
    .word -133952347, 21670028, 3520774, -99838616
    .word -1071880462, 173402558, 28173070, -798903970
    .word 108349160, -67012048, -100099056, -86730411
    .word 867004948, -536227297, -800987999, -694012722
    .word -18902421, 5247549, 102348566, -35046244
    .word -151256295, 41990643, 818988473, -280438417
    .word 48834970, 30820261, -79960308, 115179318
    .word 390775163, 246622298, -639838672, 921659555
    .word -133782759, 122008382, 121675103, 18203709
    .word -1070523426, 976305408, 973638525, 145665234
    .word 71649110, -121400879, -11633013, -122374950
    .word 573332852, -971444197, -93086830, -979238668
    .word 38679572, 41876917, 96798488, 14128176
    .word 309512139, 335097146, 774577007, 113053008
    .word 72061017, -13860432, -99093252, -18729522
    .word 576628912, -110910533, -792939602, -149872765
    .word 34576575, -55259762, 84062431, 73338508
    .word 276680148, -442186050, 672663670, 586851336
    .word -84293000, -93983359, -18087934, 101838692
    .word -674508672, -752050475, -144738808, 814908485
    .word 18186460, -18399308, 76707105, -22463657
    .word 145527209, -147230408, 613806693, -179753140
    .word 105361521, 21598502, -76646337, -25087460
    .word 843097999, 172830210, -613320430, -200748690
    .word -133196008, 41389340, -77264737, 70696516
    .word -1065828272, 331195577, -618268838, 565710239
    .word -35289455, -41086336, 118939950, -98142515
    .word -282384580, -328770953, 951751958, -785331848
    .word 21269817, 68193155, -109429355, 55626269
    .word 170200088, 545678460, -875648618, 445118822
    .word -97303758, -16377882, 19460284, 88152898
    .word -778620154, -131055051, 155720289, 705395397
    .word -105312654, -19493867, -114407843, -90597117
    .word -842706968, -155989019, -915486248, -724953924
    .word 28242350, 53646105, 130988812, 128726499
    .word 225993973, 429273642, 1048166392, 1030063469
    .word -15442986, 46410992, 132532894, -8455792
    .word -123574057, 371378603, 1060522065, -67662855
    .word -99790517, 33479018, -109254766, -7055647
    .word -798519084, 267897548, -874251565, -56458960
    .word -103226569, 98580250, -106194386, -120710475
    .word -826014213, 788834584, -849762546, -965919617
    .word -107275560, -130371582, -36470309, 64108105
    .word -858414051, -1043227346, -291833719, 512990080
    .word 71274504, 13250338, -75324254, -27244461
    .word 570335272, 106028589, -602741183, -218008912
    .word -21956517, 38169808, -83126877, 12551665
    .word -175695030, 305433031, -665177410, 100437841
    .word 120749158, -126271151, 77166013, -98344343
    .word 966229156, -1010415888, 617478853, -786946867
    .word -94135184, -2795054, -74680748, -12328961
    .word -753265372, -22365892, -597591878, -98655774
    .word -105793433, 23830754, 28461618, 51888075
    .word -846554139, 190692587, 227748546, 415205967
    .word -29642120, 82653294, -65332257, -113631801
    .word -237194868, 661387821, -522785687, -909276396
    .word 125976015, 58071669, 71460019, 75673633
    .word 1008054223, 464686799, 571819754, 605536898
    .word -52938787, -74155946, -91463916, 93527292
    .word -423613716, -593392437, -731890009, 748401048
    .word 132231499, -109376177, 52756927, -5023727
    .word 1058110316, -875223090, 422158480, -40199630
    .word 84893967, -39153512, 124918999, -68136911
    .word 679317582, -313304585, 999596030, -545228398
    .word 80677054, 79745604, 89832934, 57114940
    .word 645574040, 638120621, 718838967, 457031098
    .word 125986167, 85057924, 18443468, 127564763
    .word 1008135459, 680629559, 147583775, 1020767311
    .word 84873119, 9446767, -6323336, -59208162
    .word 679150758, 75592591, -50599041, -473780963
    .word -97673632, 132157675, 127489156, 123313578
    .word -781579868, 1057519580, 1020162307, 986749526
    .word 12305939, 109391215, 57629204, 26633157
    .word 98471553, 875343424, 461146215, 213117286
    .word 39264098, -96142103, 41084242, 123185272
    .word 314189489, -769324645, 328754197, 985722827
    .word -40408307, -82738562, 46335027, -83815320
    .word -323345397, -662070132, 370770735, -670686299
    .word -64772783, -23164581, 21325701, -58545483
    .word -518308802, -185361902, 170647269, -468478237
    .word 46265048, 106338196, 95727610, -106640438
    .word 370210766, 850913307, 766007891, -853331834
    .word -114297230, 71594145, -72631862, 91127790
    .word -914601128, 572893024, -581196788, 729200345
    .word 85768606, 10346503, 80109555, -76571104
    .word 686316403, 82792237, 641032940, -612718419
    .word -83571649, -63703579, -91114882, -21713495
    .word -668736455, -509753082, -729097055, -173750379
    .word -132710509, -57962893, 22368233, 16142266
    .word -1061943332, -463816379, 178989562, 129169663
    .word -44791397, 32581414, 122269464, 51538331
    .word -358418679, 260714962, 978394574, 412407332
    .word -87759933, -37667151, -4690923, -78488715
    .word -702250909, -301410793, -37536548, -628063053
    .word -101048487, 131567620, -36068650, 85089818
    .word -808585302, 1052797987, -288619663, 680884773
    .word 11967858, 83929304, -21440517, -41753432
    .word 95766244, 671598394, -171566022, -334109024
    .word 47713731, -34119889, 33165861, -119707826
    .word 381803060, -273025768, 265391680, -957896466
    .word -131416351, 68996278, 53330739, -72431874
    .word -1051587539, 552105013, 426750097, -579596493
    .word 58515369, 117489493, -117865993, -92187843
    .word 468237266, 940145468, -943158204, -737682840
    .word 7802111, -123954975, -120670867, -117496916
    .word 62432130, -991881955, -965602675, -940204867
    .word 38682055, -100743733, 46792484, -119782745
    .word 309532008, -806146674, 374431284, -958495964
    .word 90257279, 4806639, -70891813, -68356732
    .word 722234556, 38462502, -567272996, -546987396
    .word 102579498, 47751177, -119224607, 6576175
    .word 820836380, 382102701, -954029770, 52622247
    .word 22206328, -79546733, -15971794, -64908280
    .word 177694006, -636529264, -127805554, -519393043
    .word -114818230, -116078086, 68326213, -70997326
    .word -918770146, -928851455, 546743184, -568117306
    .word 69574326, -96648403, -128164980, -54284329
    .word 556730526, -773376034, -1025570220, -434380680
    .word 70282428, -11696074, 24261228, -129460273
    .word 562396726, -93591441, 194137220, -1035935094
    .word -97636710, 121071428, -95676575, 126091527
    .word -781284420, 968807946, -765599511, 1008978545
    .word -62061822, -104784816, -115504656, 14542514
    .word -496615818, -838483233, -924262895, 116368522
    .word 39756676, -28342550, -38126127, -114181517
    .word 318131076, -226795769, -305083498, -913675198
    .word -92283239, -66723584, -13528228, 77245429
    .word -738446194, -533919021, -108252252, 618114337
    .word 133035932, -132703565, 34809444, -9757140
    .word 1064547351, -1061887766, 278543555, -78076181
    .word 99294245, -69181615, -113185965, 127584742
    .word 794547938, -553588071, -905708837, 1020927182
    .word 7437678, -73174863, -117289999, -57953390
    .word 59515954, -585541856, -938549126, -463740336
    .word 73825164, -53818192, -111284191, 133081916
    .word 590745535, -430650674, -890490930, 1064915313
    .word 38732083, 31059789, 22491559, 88286075
    .word 309932330, 248538990, 179976411, 706461073
    .word 93356192, 107178733, 29970050, 54412573
    .word 747031914, 857639245, 239818949, 435406883
    .word 90670588, -87844233, -66112528, -83853696
    .word 725541836, -702925474, -529029380, -670993382
    .word -54856666, -74986280, 21044322, -44483381
    .word -438960494, -600036731, 168395688, -355953949
    .word 44474974, -2356550, -37548852, -2318201
    .word 355886677, -18857004, -300464170, -18550137
    .word 51997749, 21625356, -122985686, -2419351
    .word 416083573, 173045095, -984125749, -19359534
    .word 102955581, -35137325, 7929369, -98342597
    .word 823845779, -281167243, 63450443, -786932895
    .word 66542939, 28089836, 7492819, 103459593
    .word 532473508, 224773564, 59957190, 827878860
    .word 47600907, -120936039, -49823188, 37051834
    .word 380900248, -967724569, -398682837, 296487055
    .word 7659231, 99153632, -93024954, -45768820
    .word 61288811, 793422760, -744381363, -366239973
    .word -91734150, 119281641, -41203501, -83021127
    .word -734052409, 954486153, -329708502, -664331204
    .word 102773617, 64217206, -39593842, -71064168
    .word 822389712, 513863101, -316828085, -568652173
.Lwntt_bottom0:
    .word -75074761, -600744752
    .word 75074761, 600744752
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
.Lwntt_f1_pair1024:
    .word 1, -88883151, 4134539, -59623995
    .word 8, -711260559, 33085399, -477123004
    .word 101426887, -1760332, 111022075, 77145261
    .word 811638016, -14086525, 888420609, 617331641
    .word 1, 4134539, 38966950, -52795642
    .word 8, 33085399, 311821243, -422481172
    .word 38966950, -111680447, -52795642, 52684402
    .word 311821243, -893689032, -422481172, 421591008
    .word -124377663, 99075374, 107729687, -102467220
    .word -995294666, 792820744, 862074269, -819962967
    .word 57851291, 25037710, -75049144, -95266637
    .word 462937476, 200356709, -600558098, -762342477
    .word 57851291, -11966145, 25037710, -129908902
    .word 462937476, -95755460, 200356709, -1039556735
    .word 17736730, -106591150, -129234257, -25195676
    .word 141932822, -852963470, -1034158092, -201620784
    .word 7876743, -68134589, 95419867, -74507942
    .word 63031256, -545226461, 763568654, -596227292
    .word -75049144, -34173941, -95266637, 31917217
    .word -600558098, -273466637, -762342477, 255407885
    .word -39921512, -117451873, -93434602, 55021010
    .word -319459837, -939873124, -747682170, 440289007
    .word -74587161, 61038907, 103195544, 103612677
    .word -596861219, 488445410, 825791159, 829129140
    .word 7876743, 123648148, -68134589, 69885688
    .word 63031256, 989456943, -545226461, 559239102
    .word 118232583, 31055296, -33954732, 53058120
    .word 946120520, 248510623, -271712483, 424581573
    .word -4562919, -5372370, 27021900, 86195465
    .word -36513381, -42990768, 216234590, 689753164
    .word 95419867, 28963532, -74507942, 66661807
    .word 763568654, 231771913, -596227292, 533440968
    .word 102518035, -87155725, 75956628, -128512987
    .word 820369598, -697437354, 607819964, -1028386347
    .word 39511673, 34062287, -87560843, 9228829
    .word 316180224, 272573159, -700679189, 73850915
    .word -74587161, 25955374, 61038907, -55576850
    .word -596861219, 207700038, 488445410, -444736949
    .word -110438365, 43490370, 119108456, 74713728
    .word -883749646, 348018545, 953129429, 597874033
    .word -59013034, 109808184, -103003154, -83819223
    .word -472233973, 878706813, -824251616, -670738005
    .word 103195544, 76634100, 103612677, 32601470
    .word 825791159, 613241229, 829129140, 260883413
    .word 23951689, -70212844, -42778835, -125090456
    .word 191666154, -561857069, -342324701, -1000998577
    .word -97187925, -125111089, -51494956, 94157614
    .word -777717003, -1001163686, -412072826, 753467855
    .word -4562919, 125015397, -5372370, -25622486
    .word -36513381, 1000397940, -42990768, -205036202
    .word 13220339, -82581591, 90226001, 87496880
    .word 105791768, -660834229, 722006310, 700167344
    .word -78220446, -81349204, 55462950, -25791805
    .word -625935484, -650972424, 443825499, -206391126
    .word 27021900, -33312559, 86195465, 20884556
    .word 216234590, -266573688, 689753164, 167122349
    .word -10491136, -130443821, 100397153, -108632593
    .word -83952146, -1043837263, 803397881, -869299501
    .word 66429461, 117346700, 117471452, 118237642
    .word 531581689, 939031509, 940029799, 946161003
    .word 39511673, -58643356, 34062287, -30491758
    .word 316180224, -469275737, 272573159, -244001080
    .word -73891695, 62205055, -3587154, -67603627
    .word -591295962, 497777157, -28705116, -540977598
    .word -49536793, -9552730, 2724105, 44958194
    .word -396403218, -76442835, 21798827, 359764363
    .word -87560843, 249684, 9228829, -59335787
    .word -700679189, 1998021, 73850915, -474816707
    .word 51202908, -88788564, 49777014, 10977245
    .word 409735800, -710503655, 398325514, 87842086
    .word 118147258, 82178728, -19030134, -124234445
    .word 945437733, 657610440, -152282897, -994148607
    .word -59013034, -30541095, 109808184, -30586919
    .word -472233973, -244395884, 878706813, -244762577
    .word 5886820, -24766883, -48497404, -53652220
    .word 47107498, -198189498, -388085822, -429335679
    .word -26199714, -64134454, -55413909, -93748220
    .word -209655295, -513216589, -443433063, -750191804
    .word -103003154, -28321381, -83819223, 29106585
    .word -824251616, -226633294, -670738005, 232916652
    .word 108437464, 72441362, 133053517, 88070172
    .word 867738040, 579690110, 1064720566, 704754940
    .word -92106720, -114464630, 115853220, 1188293
    .word -737056196, -915968615, 927080387, 9508956
    .word -97187925, 55618658, -125111089, -44781064
    .word -777717003, 445071505, -1001163686, -358346934
    .word -21515166, -3101961, -88798199, 96659660
    .word -172168615, -24822506, -710580756, 773489722
    .word -122782605, -52252226, 108101327, -61449564
    .word -982530696, -418132650, 865048205, -491731568
    .word -51494956, -126412629, 94157614, -129995108
    .word -412072826, -1011578867, 753467855, -1040246572
    .word -107770128, -79383144, -33271262, 130437880
    .word -862397885, -635239623, -266243221, 1043789722
    .word -55918284, -12860286, -39566197, -41814363
    .word -447469171, -102910553, -316616536, -334606805
    .word -78220446, -71866863, -81349204, -69212590
    .word -625935484, -575092856, -650972424, -553852838
    .word 86881995, -33746267, 62563710, 31317122
    .word 695246913, -270044305, 500647185, 250605806
    .word 73387536, -95911404, 98985216, -109792801
    .word 587261582, -767502030, 792099282, -878583715
    .word 55462950, 9838560, -25791805, -92496251
    .word 443825499, 78730104, -206391126, -740173300
    .word 106928693, 11651548, 128902553, -102718147
    .word 855664556, 93237992, 1031503731, -821970934
    .word 102886818, -7691513, 4418993, -104334551
    .word 823320673, -61549009, 35361656, -834905719
    .word 66429461, 61521619, 117346700, 88606739
    .word 531581689, 492308167, 939031509, 709048655
    .word -74767754, -87614489, -25432642, -125462211
    .word -598306360, -701108475, -203517033, -1003973434
    .word 107506771, -82981608, 114945544, -50214735
    .word 860290451, -664035244, 919816984, -401828244
    .word 117471452, -92327991, 118237642, -122909538
    .word 940029799, -738826850, 946161003, -983546439
    .word -73947968, 57856176, 3118742, 95131050
    .word -591746270, 462976567, 24956790, 761257483
    .word 51067937, -69051764, -49156688, 23108841
    .word 408655735, -552565877, -393361543, 184921518
    .word -49536793, 53850811, -9552730, 91264176
    .word -396403218, 430924843, -76442835, 730313992
    .word 47713217, 10035745, -13762479, -106356238
    .word 381810602, 80308017, -110130080, -851083658
    .word 114706887, -20811325, 123038553, 128942751
    .word 917907203, -166536340, 984578843, 1031825403
    .word 2724105, -81320166, 44958194, -111848160
    .word 21798827, -650740057, 359764363, -895031104
    .word 36322876, 26532641, -96474984, -131869663
    .word 290662840, 212319442, -772011909, -1055247132
    .word 9520717, -59388715, 119749577, -113429154
    .word 76186661, -475240247, 958259806, -907682531
    .word 118147258, 83452831, 82178728, -131226887
    .word 945437733, 667806064, 657610440, -1050103512
    .word -127973226, 62473241, 10257185, -112791601
    .word -1024067073, 499923234, 82080024, -902580706
    .word -111265682, 83304427, 29921580, -134000090
    .word -890370000, 666618506, 239438403, -1072295231
    .word -19030134, 58711218, -124234445, -97791158
    .word -152282897, 469818782, -994148607, -782544193
    .word 64102303, 27575147, -35093625, -7884398
    .word 512959311, 220661782, -280826130, -63092513
    .word -102375674, 3878254, -89254573, 115806614
    .word -819230397, 31034556, -714232751, 926707436
    .word -26199714, -61566350, -64134454, -129439467
    .word -209655295, -492666113, -513216589, -1035800223
    .word -20110258, 84922566, -131504992, 30820531
    .word -160926263, 679567174, -1052328963, 246631987
    .word -9414919, 55727567, -67254375, 121124244
    .word -75340044, 445943016, -538182814, 969260164
    .word -55413909, 71117396, -93748220, -126805089
    .word -443433063, 569095473, -750191804, -1014719409
    .word -115610341, 72383578, -18080430, 19807406
    .word -925136821, 579227711, -144683178, 158502781
    .word -132164132, 126072923, -60782569, -24205183
    .word -1057603532, 1008860472, -486394142, -193694663
    .word -92106720, 12204215, -114464630, 88786660
    .word -737056196, 97660543, -915968615, 710488419
    .word 63535012, -114434451, -40346014, 103901716
    .word 508419736, -915727117, -322856786, 831442087
    .word -85498686, -42722607, 88821917, -49626684
    .word -684177400, -341874753, 710770552, -397122543
    .word 115853220, -100649360, 1188293, -100468713
    .word 927080387, -805416091, 9508956, -803970518
    .word -127801520, 23675865, 118637514, 89484279
    .word -1022693047, 189458956, 949360858, 716070904
    .word 13596686, -118091437, -79164149, 121332539
    .word 108803371, -944991042, -633487182, 970926981
    .word -122782605, -59093787, -52252226, 75371193
    .word -982530696, -472880175, -418132650, 603135198
    .word 128591575, -119550011, -104393257, 14522553
    .word 1029015224, -956662840, -835375496, 116212342
    .word -101151488, -121932161, 66259732, 132098104
    .word -809434219, -975725275, 530223484, 1057075162
    .word 108101327, 8517750, -61449564, 128232309
    .word 865048205, 68160721, -491731568, 1026140306
    .word -15736747, 3426420, 106991417, 119808199
    .word -125928563, 27418891, 856166486, 958728911
    .word 70826107, -65096108, -4004551, -127054605
    .word 566764520, -520911935, -32045209, -1016716086
    .word -55918284, -121511616, -12860286, 110321296
    .word -447469171, -972359991, -102910553, 882812836
    .word -42065154, -69125183, 117938043, -85760030
    .word -336613684, -553153390, 943763553, -686268727
    .word -38942633, -43267870, -83793240, -14152688
    .word -311626654, -346238056, -670530084, -113252609
    .word -39566197, -20895531, -41814363, 35210032
    .word -316616536, -167210173, -334606805, 281757642
    .word 4454410, 112999660, 71490907, 101133209
    .word 35645070, 904245635, 572084382, 809287947
    .word 92708973, 24497606, -118154191, -32232612
    .word 741875543, 196034690, -945493212, -257931738
    .word 73387536, -131550195, -95911404, 38948355
    .word 587261582, -1052690686, -767502030, 311672442
    .word 15602674, -43660371, -1706650, -111110016
    .word 124855684, -349378926, -13656951, -889124330
    .word 101426887, 111022075, -124377663, 107729687
    .word 811638016, 888420609, -995294666, 862074269
    .word 98985216, 85267876, -109792801, 44084341
    .word 792099282, 682330413, -878583715, 352771618
    .word 92317976, -109335470, 43207719, 78999693
    .word 738746708, -874924062, 345756716, 632171173
    .word 17736730, -129234257, -39921512, -93434602
    .word 141932822, -1034158092, -319459837, -747682170
    .word 102886818, 92796018, -7691513, 42366272
    .word 823320673, 742572095, -61549009, 339023290
    .word -109901095, -42457037, -15515676, -37850921
    .word -879450305, -339749610, -124159509, -302890558
    .word 118232583, -33954732, 102518035, 75956628
    .word 946120520, -271712483, 820369598, 607819964
    .word 4418993, -63884272, -104334551, 65718623
    .word 35361656, -511214583, -834905719, 525893423
    .word 93613712, 106652847, 9037396, -98155920
    .word 749115444, 853457182, 72319031, -785463091
    .word -110438365, 119108456, 23951689, -42778835
    .word -883749646, 953129429, 191666154, -342324701
    .word 107506771, -40792703, -82981608, -115473913
    .word 860290451, -326431280, -664035244, -924045097
    .word 120883129, 8635912, -67711882, -13078882
    .word 967330714, 69106276, -541843876, -104659801
    .word 13220339, 90226001, -10491136, 100397153
    .word 105791768, 722006310, -83952146, 803397881
    .word 114945544, -47548096, -50214735, 738122
    .word 919816984, -380489271, -401828244, 5906598
    .word -45944037, 9049831, 21823146, 8423626
    .word -367653274, 72418538, 174633132, 67407522
    .word -73891695, -3587154, 51202908, 49777014
    .word -591295962, -28705116, 409735800, 398325514
    .word 51067937, -15386430, -69051764, -110322862
    .word 408655735, -123125257, -552565877, -882825368
    .word 67715314, 93390523, 12510248, 121398556
    .word 541871339, 747329441, 100109480, 971455263
    .word 5886820, -48497404, 108437464, 133053517
    .word 47107498, -388085822, 867738040, 1064720566
    .word -49156688, -13111047, 23108841, 129020480
    .word -393361543, -104917192, 184921518, 1032447406
    .word 68608212, -75168718, -118191583, 112033524
    .word 549016486, -601514953, -945792430, 896514424
    .word -21515166, -88798199, -107770128, -33271262
    .word -172168615, -710580756, -862397885, -266243221
    .word 114706887, -114248694, -20811325, 72194341
    .word 917907203, -914240652, -166536340, 577713400
    .word -54558996, -129863659, -14940772, -23351077
    .word -436591880, -1039194691, -119559013, -186859938
    .word 86881995, 62563710, 106928693, 128902553
    .word 695246913, 500647185, 855664556, 1031503731
    .word 123038553, -113509302, 128942751, -59562139
    .word 984578843, -908323891, 1031825403, -476628020
    .word -91572514, -122923463, -35953266, -90194758
    .word -732781374, -983657870, -287705148, -721756298
    .word -74767754, -25432642, -73947968, 3118742
    .word -598306360, -203517033, -591746270, 24956790
    .word 9520717, -114363800, -59388715, -32706276
    .word 76186661, -915161753, -475240247, -261722091
    .word -56611881, 103901464, -3270975, 55218953
    .word -453019472, 831440071, -26174989, 441872986
    .word 47713217, -13762479, 36322876, -96474984
    .word 381810602, -110130080, 290662840, -772011909
    .word 119749577, -45317496, -113429154, -15747292
    .word 958259806, -362639569, -907682531, -126012946
    .word 115627430, -69164877, 94082674, 35227052
    .word 925273571, -553471029, 752868171, 281893839
    .word -127973226, 10257185, 64102303, -35093625
    .word -1024067073, 82080024, 512959311, -280826130
    .word -111265682, -17122240, 83304427, -86745805
    .word -890370000, -137015552, 666618506, -694157093
    .word 37223889, -72469413, 47752774, -133756733
    .word 297872924, -579914580, 382127145, -1070347840
    .word -20110258, -131504992, -115610341, -18080430
    .word -160926263, -1052328963, -925136821, -144683178
    .word 29921580, -2604742, -134000090, -51199168
    .word 239438403, -20843661, -1072295231, -409705872
    .word 103903783, -21490272, -17807350, 53873460
    .word 831458628, -171969408, -142497938, 431106085
    .word 63535012, -40346014, -127801520, 118637514
    .word 508419736, -322856786, -1022693047, 949360858
    .word -102375674, 116780293, 3878254, 10087333
    .word -819230397, 934499008, 31034556, 80720834
    .word 125651229, 76194566, -24918322, 107765432
    .word 1005485993, 609723991, -199401342, 862360307
    .word 128591575, -104393257, -15736747, 106991417
    .word 1029015224, -835375496, -125928563, 856166486
    .word -89254573, 107028868, 115806614, -44162698
    .word -714232751, 856466176, 926707436, -353398647
    .word -96190084, -60479394, -37440707, -52980017
    .word -769732082, -483968076, -299607945, -423956578
    .word -42065154, 117938043, 4454410, 71490907
    .word -336613684, 943763553, 35645070, 572084382
    .word -9414919, 118100191, 55727567, 44085140
    .word -75340044, 945061093, 445943016, 352778012
    .word 106306913, -100466474, -7754776, 73840248
    .word 850688950, -803952601, -62055252, 590884273
    .word 15602674, -1706650, 92317976, 43207719
    .word 124855684, -13656951, 738746708, 345756716
    .word -67254375, -92409798, 121124244, 46998758
    .word -538182814, -739481486, 969260164, 376093360
    .word 93764011, 104810318, -99649807, -121763928
    .word 750318166, 838712900, -797417470, -974379042
    .word -109901095, -15515676, 93613712, 9037396
    .word -879450305, -124159509, 749115444, 72319031
    .word -132164132, -114810777, 126072923, 130682744
    .word -1057603532, -918738552, 1008860472, 1045749172
    .word 88127483, 38557751, -11944039, 118681442
    .word 705213554, 308546752, -95578563, 949712379
    .word 120883129, -67711882, -45944037, 21823146
    .word 967330714, -541843876, -367653274, 174633132
    .word -60782569, 105569641, -24205183, 33287327
    .word -486394142, 844789153, -193694663, 266371776
    .word 25222372, 69730234, -71927331, 24678781
    .word 201834411, 557995128, -575576733, 197484488
    .word 67715314, 12510248, 68608212, -118191583
    .word 541871339, 100109480, 549016486, -945792430
    .word -85498686, 49139977, -42722607, 121936012
    .word -684177400, 393227818, -341874753, 975756092
    .word 36614586, -40636505, -27713420, 12928835
    .word 292997161, -325181353, -221768270, 103459096
    .word -54558996, -14940772, -91572514, -35953266
    .word -436591880, -119559013, -732781374, -287705148
    .word 88821917, 22507946, -49626684, -84580165
    .word 710770552, 180113037, -397122543, -676827214
    .word -76743979, 68094284, 4794946, -85380553
    .word -614120503, 544903932, 38370107, -683232077
    .word -56611881, -3270975, 115627430, 94082674
    .word -453019472, -26174989, 925273571, 752868171
    .word 13596686, 31347133, -118091437, 110182679
    .word 108803371, 250845960, -944991042, 881703596
    .word -63128252, -35573700, -17525989, -105572999
    .word -505164762, -284667785, -140246431, -844816025
    .word 37223889, 47752774, 103903783, -17807350
    .word 297872924, 382127145, 831458628, -142497938
    .word -79164149, 82365050, 121332539, -129978535
    .word -633487182, 659101425, 970926981, -1040113952
    .word 75583593, 37740619, 105024062, 60365675
    .word 604834865, 302007900, 840423322, 483058074
    .word 125651229, -24918322, -96190084, -37440707
    .word 1005485993, -199401342, -769732082, -299607945
    .word -101151488, 17607089, -121932161, 51729786
    .word -809434219, 140895410, -975725275, 413951982
    .word -104033509, 47088684, 115697307, 6748672
    .word -832496721, 376812965, 925832740, 54004208
    .word 106306913, -7754776, 93764011, -99649807
    .word 850688950, -62055252, 750318166, -797417470
    .word 66259732, -113099766, 132098104, 88853504
    .word 530223484, -905046703, 1057075162, 711023318
    .word -22317756, 5171162, 132686605, -7985112
    .word -178591099, 41380661, 1061784464, -63898446
    .word 88127483, -11944039, 25222372, -71927331
    .word 705213554, -95578563, 201834411, -575576733
    .word 70826107, 124256415, -65096108, -112604587
    .word 566764520, 994324416, -520911935, -901084183
    .word 15365303, -91996601, -22520666, 35343127
    .word 122956194, -736175002, -180214825, 282822695
    .word 36614586, -27713420, -76743979, 4794946
    .word 292997161, -221768270, -614120503, 38370107
    .word -4004551, 94110444, -127054605, -5448093
    .word -32045209, 753090392, -1016716086, -43596718
    .word 92142969, 13373560, -26837670, -13616049
    .word 737346267, 107017873, -214760345, -108958318
    .word -63128252, -17525989, 75583593, 105024062
    .word -505164762, -140246431, 604834865, 840423322
    .word -38942633, 125462946, -43267870, 29050970
    .word -311626654, 1003979315, -346238056, 232471609
    .word 9337603, 32808022, -102925652, -73068482
    .word 74721347, 262536283, -823631430, -584708449
    .word -104033509, 115697307, -22317756, 132686605
    .word -832496721, 925832740, -178591099, 1061784464
    .word -83793240, 99233926, -14152688, 97618090
    .word -670530084, 794089508, -113252609, 781159269
    .word -72682071, -29142254, 44834538, 68460701
    .word -581616312, -233202082, 358774843, 547836074
    .word 15365303, -22520666, 92142969, -26837670
    .word 122956194, -180214825, 737346267, -214760345
    .word 92708973, -42459788, 24497606, 127586637
    .word 741875543, -339771624, 196034690, 1020973511
    .word 86686419, -21963995, 19853723, -68446995
    .word 693681875, -175760233, 158873419, -547726396
    .word 9337603, -102925652, -72682071, 44834538
    .word 74721347, -823631430, -581616312, 358774843
    .word -118154191, -15096732, -32232612, -41040167
    .word -945493212, -120807036, -257931738, -328411536
    .word 43095635, 65630710, -64864388, 109622985
    .word 344859797, 525189926, -519057666, 877224814
    .word 86686419, 19853723, 43095635, -64864388
    .word 693681875, 158873419, 344859797, -519057666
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
.Lwntt_i1_pair1024:
    .word 106710581, -105147271, 123159405, 128686664
    .word 853919181, -841409265, 985545925, 1029776145
    .word 77510179, 51715230, -128603135, -51862017
    .word 620251787, 413835502, -1029107729, -415010120
    .word 1, 64864388, -43095635, -19853723
    .word 8, 519057666, -344859797, -158873419
    .word 124103161, -17551290, 17100570, 103325524
    .word 993098047, -140448895, 136842144, 826831285
    .word 120069761, 8723852, -34388633, 47574905
    .word 960821982, 69809990, -275184645, 380703802
    .word -86686419, -44834538, 72682071, 102925652
    .word -693681875, -358774843, 581616312, 823631430
    .word 83195834, 13751154, 28911026, -130855044
    .word 665749523, 110039455, 231351750, -1047127950
    .word 100105599, 80847885, -31227458, -12842667
    .word 801064808, 646960771, -249888297, -102769562
    .word -9337603, 26837670, -92142969, 22520666
    .word -74721347, 214760345, -737346267, 180214825
    .word 79032099, -95037418, 76960530, 30232041
    .word 632430492, -760508221, 615853387, 241922773
    .word 98841011, 105491806, -116918649, 100250441
    .word 790945325, 844166302, -935606160, 802223862
    .word -15365303, -132686605, 22317756, -115697307
    .word -122956194, -1061784464, 178591099, -925832740
    .word -113820110, 81923135, 108018233, 85519336
    .word -910811038, 655565134, 864383271, 684342646
    .word -41487471, -19311323, 81385880, -133668848
    .word -331990951, -154533027, 651265913, -1069644567
    .word 104033509, -105024062, -75583593, 17525989
    .word 832496721, -840423322, -604834865, 140246431
    .word -116743462, 80427944, 115362038, 23413183
    .word -934204279, 643600320, 923149851, 187356922
    .word 17787149, -5577451, -19083064, -35573546
    .word 142336285, -44631866, -152706454, -284666553
    .word 63128252, -4794946, 76743979, 27713420
    .word 505164762, -38370107, 614120503, 221768270
    .word 106899092, -48730961, -128376212, 30344212
    .word 855427683, -389954791, -1027291846, 242820388
    .word -38279015, -25648774, 95411308, -127952010
    .word -306316251, -205246564, 763500163, -1023897298
    .word -36614586, 71927331, -25222372, 11944039
    .word -292997161, 575576733, -201834411, 95578563
    .word -30886036, -106368894, -55403249, 4870228
    .word -247156171, -851184934, -443347759, 38972528
    .word -2014180, -92565488, -133960667, 27741419
    .word -16117867, -740727348, -1071979760, 221992323
    .word -88127483, 99649807, -93764011, 7754776
    .word -705213554, 797417470, -750318166, 62055252
    .word 90427722, -65907447, 9611234, -128365609
    .word 723620522, -527404430, 76910996, -1027206999
    .word -40225937, 97564883, 122192121, -8423450
    .word -321895906, 780733496, 977805527, -67406113
    .word -106306913, 37440707, 96190084, 24918322
    .word -850688950, 299607945, 769732082, 199401342
    .word -27517444, -84891499, -126823727, 21603333
    .word -220200031, -679318570, -1014868554, 172874145
    .word 6575982, -132471890, 34493424, -57624466
    .word 52622309, -1060066272, 276023203, -461122377
    .word -125651229, 17807350, -103903783, -47752774
    .word -1005485993, 142497938, -831458628, -382127145
    .word 98242997, -23001711, -119649234, 12432402
    .word 786159898, -184064242, -957456842, 99486540
    .word 38105197, -14188683, -12284215, -130397000
    .word 304925325, -113540648, -98300719, -1043462592
    .word -37223889, -94082674, -115627430, 3270975
    .word -297872924, -752868171, -925273571, 26174989
    .word -98701367, 128859930, 26077584, 54651127
    .word -789827866, 1031162653, 208677986, 437329130
    .word 18157033, 53320335, -63449859, -51467575
    .word 145296170, 426679870, -507738325, -411853717
    .word 56611881, 35953266, 91572514, 14940772
    .word 453019472, 287705148, 732781374, 119559013
    .word 6406356, -8220690, -89658193, -100775842
    .word 51264928, -65783588, -717462598, -806428225
    .word -5794484, -91225783, -28714468, -112247447
    .word -46368607, -730006764, -229778854, -898226278
    .word 54558996, 118191583, -68608212, -12510248
    .word 436591880, 945792430, -549016486, -100109480
    .word 4789747, -2319097, 23996162, -129129163
    .word 38328503, -18557873, 192022036, -1033317109
    .word -62038656, 2254268, -30808975, -4348788
    .word -496445599, 18039099, -246539513, -34799862
    .word -67715314, -21823146, 45944037, 67711882
    .word -541871339, -174633132, 367653274, 541843876
    .word -55550770, -48910856, -63145202, -112396399
    .word -444528252, -391394346, -505300399, -899418221
    .word -46363935, -18128348, 74095362, -121809247
    .word -371013380, -145066627, 592925746, -974741693
    .word -120883129, -9037396, -93613712, 15515676
    .word -967330714, -72319031, -749115444, 124159509
    .word 31422059, -119099650, -86357067, -35881948
    .word 251445533, -953058962, -691046335, -287134447
    .word -7919840, -118371717, -109493735, -11740849
    .word -63376127, -947233898, -876190530, -93952597
    .word 109901095, -43207719, -92317976, 1706650
    .word 879450305, -345756716, -738746708, 13656951
    .word -32716736, -112633632, 90950361, 37444535
    .word -261805794, -901316607, 727802782, 299638577
    .word 36104330, 101890555, 73670369, -58508187
    .word 288913992, 815348379, 589524868, -468194088
    .word -15602674, -71490907, -4454410, -117938043
    .word -124855684, -572084382, -35645070, -943763553
    .word -126924759, -105893706, 112816761, 97290877
    .word -1015677032, -847382385, 902782041, 778540846
    .word 3118943, 29297969, 82431028, 100851529
    .word 24958399, 234448144, 659629394, 807033887
    .word 42065154, -106991417, 15736747, 104393257
    .word 336613684, -856166486, 125928563, 835375496
    .word 17854790, 89028163, 27078223, -122707538
    .word 142877562, 712420974, 216685298, -981929995
    .word -100079949, -16216673, -39940142, 18257184
    .word -800859552, -129769026, -319608918, 146097598
    .word -128591575, -118637514, 127801520, 40346014
    .word -1029015224, -949360858, 1022693047, 322856786
    .word -125025652, 20991313, 51825781, -111897959
    .word -1000480002, 167976640, 414720153, -895429606
    .word -119917010, -62501174, -48876388, -15047862
    .word -959599638, -500146760, -391118526, -120415969
    .word -63535012, 18080430, 115610341, 131504992
    .word -508419736, 144683178, 925136821, 1052328963
    .word -122664838, 7153795, -31046096, 122044728
    .word -981588302, 57246083, -248437002, 976626059
    .word -88235114, -106876480, 111084914, -23293046
    .word -706074839, -855246737, 888923459, -186395562
    .word 20110258, 35093625, -64102303, -10257185
    .word 160926263, 280826130, -512959311, -82080024
    .word 129225023, 104792852, 7883606, -92702451
    .word 1034084200, 838573134, 63086175, -741823353
    .word -31597362, -26174585, -80633038, 92191390
    .word -252848342, -209454208, -645241522, 737733742
    .word 127973226, 96474984, -36322876, 13762479
    .word 1024067073, 772011909, -290662840, 110130080
    .word 125281525, 121606320, -105766791, -11207967
    .word 1002527549, 973117831, -846366786, -89688369
    .word -92575667, -129665534, -57010693, 62427672
    .word -740808802, -1037609256, -456210844, 499558582
    .word -47713217, -3118742, 73947968, 25432642
    .word -381810602, -24956790, 591746270, 203517033
    .word 96695093, -92360158, 86910887, 108280918
    .word 773773264, -739084257, 695478112, 866485328
    .word -3393367, 67278500, 6241030, -19608866
    .word -27154394, 538375867, 49941957, -156914025
    .word 74767754, -128902553, -106928693, -62563710
    .word 598306360, -1031503731, -855664556, -500647185
    .word 58673227, -37879350, -28433988, 109658199
    .word 469514770, -303118053, -227534397, 877506603
    .word -124777841, -39441310, 98198536, -61187724
    .word -998496970, -315617166, 785804113, -489636273
    .word -86881995, 33271262, 107770128, 88798199
    .word -695246913, 266243221, 862397885, 710580756
    .word 54813487, -94847506, 54483843, -52560390
    .word 438628367, -758988508, 435990491, -420598639
    .word 28297461, 122350295, -126418692, 129022095
    .word 226441881, 979071266, -1011627384, 1032460330
    .word 21515166, -133053517, -108437464, 48497404
    .word 172168615, -1064720566, -867738040, 388085822
    .word -112714225, -68661672, 108303371, 107569410
    .word -901961528, -549444283, 866665001, 860791700
    .word 100729206, 81801263, -39870383, 64276153
    .word 806055035, 654589890, -319050693, 514350493
    .word -5886820, -49777014, -51202908, 3587154
    .word -47107498, -398325514, -409735800, 28705116
    .word -36878869, -60511679, -72601411, -12429761
    .word -295112006, -484226427, -580970854, -99465407
    .word -92187187, 124258405, 99171634, 86993975
    .word -737700109, 994340340, 793591035, 696142999
    .word 73891695, -100397153, 10491136, -90226001
    .word 591295962, -803397881, 83952146, -722006310
    .word -121658156, -36794324, 4894240, -84850066
    .word -973532633, -294435460, 39164677, -678987015
    .word -49214502, 2339864, -51978550, -8004821
    .word -393824182, 18724055, -415942641, -64056161
    .word -13220339, 42778835, -23951689, -119108456
    .word -105791768, 342324701, -191666154, -953129429
    .word -113697907, -94924598, 130435524, 74498100
    .word -909833146, -759605413, 1043770868, 596148535
    .word 111817791, 68225026, -10188146, 13746602
    .word 894788086, 545950156, -81527560, 110003029
    .word 110438365, -75956628, -102518035, 33954732
    .word 883749646, -607819964, -820369598, 271712483
    .word 66304258, -58173272, -79119571, -64519290
    .word 530579790, -465514032, -633130460, -516296123
    .word -120077194, 72714409, -124942087, -96130797
    .word -960881462, 581875087, -999811299, -769257656
    .word -118232583, 93434602, 39921512, 129234257
    .word -946120520, 747682170, 319459837, 1034158092
    .word 77328581, 25126311, 97997567, -127295785
    .word 618798604, 201065712, 784195919, -1018646056
    .word 74206659, -33523536, 4999567, -81600936
    .word 593816366, -268261967, 40007524, -652986834
    .word -17736730, -107729687, 124377663, -111022075
    .word -141932822, -862074269, 995294666, -888420609
    .word -31908336, -118472065, -77828394, 90389022
    .word -255336817, -948036903, -622798206, 723310837
    .word -95199913, -50939457, 66772185, 121652609
    .word -761808538, -407627613, 534324235, 973488245
    .word -101426887, 32232612, 118154191, -24497606
    .word -811638016, 257931738, 945493212, -196034690
    .word 81400021, 13408700, 4708135, -94588679
    .word 651379072, 107299070, 37675428, -756917323
    .word 7814205, 65424113, -28467817, 54884713
    .word 62530814, 523536696, -227805104, 439198332
    .word -92708973, 14152688, 83793240, 43267870
    .word -741875543, 113252609, 670530084, 346238056
    .word 15028960, -107373754, -83407424, 72684068
    .word 120264711, -859226022, -667442708, 581632292
    .word -117071861, -30142933, -72553399, -120956433
    .word -936832193, -241209713, -580586653, -967917307
    .word 38942633, 127054605, 4004551, 65096108
    .word 311626654, 1016716086, 32045209, 520911935
    .word -129223428, 18393381, 131549589, 72794311
    .word -1034071436, 147187474, 1052685837, 582514478
    .word 77835184, 4979074, -33802790, 102902269
    .word 622852541, 39843535, -270496613, 823444315
    .word -70826107, -132098104, -66259732, 121932161
    .word -566764520, -1057075162, -530223484, 975725275
    .word 106145003, 96488731, 105762628, -111606507
    .word 849393314, 772121915, 846333473, -893097349
    .word -109785175, 47170101, -104220172, 33778480
    .word -878522690, 377464480, -833990435, 270302080
    .word 101151488, -121332539, 79164149, 118091437
    .word 809434219, -970926981, 633487182, 944991042
    .word 113118766, 120765766, 54582646, -52964905
    .word 905198745, 966391552, 436781132, -423835648
    .word -105889, -118329230, 24911094, 74917006
    .word -847345, -946893909, 199343503, 599500704
    .word -13596686, 49626684, -88821917, 42722607
    .word -108803371, 397122543, -710770552, 341874753
    .word -63036910, 113117754, -42529220, -107916134
    .word -504433825, 905190647, -340327232, -863566254
    .word 130854599, 129723277, -54910239, -122723041
    .word 1047124389, 1038071327, -439402596, -982054054
    .word 85498686, 24205183, 60782569, -126072923
    .word 684177400, 193694663, 486394142, -1008860472
    .word 79966552, 75145612, 82084896, -77691219
    .word 639908170, 601330054, 656859577, -621700505
    .word 93642775, -20217288, -102953457, 47387965
    .word 749348012, -161782738, -823853931, 379207871
    .word 132164132, -121124244, 67254375, -55727567
    .word 1057603532, -969260164, 538182814, -445943016
    .word -61455567, 52337197, 120048942, 101505151
    .word -491779605, 418812605, 960655384, 812264300
    .word 114209872, -11481699, 12173520, 66059653
    .word 913929991, -91878827, 97414915, 528622413
    .word 9414919, -115806614, 89254573, -3878254
    .word 75340044, -926707436, 714232751, -31034556
    .word -49862077, -84597673, -93491112, 83639970
    .word -399006205, -676967316, -748134374, 669303587
    .word 104834431, 117757356, -131690249, -31949093
    .word 838905857, 942317660, -1053811426, -255662963
    .word 102375674, 134000090, -29921580, -83304427
    .word 819230397, 1072295231, -239438403, -666618506
    .word 26369019, 7131644, 90770647, 119683206
    .word 211010107, 57068826, 726364675, 957728692
    .word 99463188, -124297731, -28478180, 102679411
    .word 795924108, -994655034, -227888030, 821660961
    .word 111265682, 113429154, -119749577, 59388715
    .word 890370000, 907682531, -958259806, 475240247
    .word -68765489, -114828045, 82266211, 110603620
    .word -550275048, -918876734, 658310496, 885072049
    .word -60593560, 72283511, -26404950, 111245858
    .word -484881655, 578426956, -211297634, 890211365
    .word -9520717, -128942751, -123038553, 20811325
    .word -76186661, -1031825403, -984578843, 166536340
    .word -127718772, -84059135, 123452210, -88115758
    .word -1022030881, -672657828, 987889008, -705119728
    .word -11479510, -37154919, 90850344, 12735256
    .word -91861310, -297321013, 727002426, 101910038
    .word -114706887, -23108841, 49156688, 69051764
    .word -917907203, -184921518, 393361543, 552565877
    .word -23415016, 97459121, 36553704, -64948679
    .word -187371590, 779887168, 292509971, -519732179
    .word -23620780, -47062976, -17148642, -126462977
    .word -189018155, -376607245, -137226826, -1011981761
    .word -51067937, 50214735, -114945544, 82981608
    .word -408655735, 401828244, -919816984, 664035244
    .word 65606417, -107528356, 1048009, 49659764
    .word 524995528, -860463178, 8386375, 397387256
    .word 119235210, 125253842, -88093186, 130070673
    .word 954143740, 1002306024, -704939103, 1040851258
    .word -107506771, 104334551, -4418993, 7691513
    .word -860290451, 834905719, -35361656, 61549009
    .word 21192231, 73109768, 128926527, -23378745
    .word 169584425, 585038828, 1031695576, -187081343
    .word 34831633, -23088336, -8354274, 92703704
    .word 278729618, -184757432, -66852553, 741833380
    .word -102886818, 109792801, -98985216, 95911404
    .word -823320673, 878583715, -792099282, 767502030
    .word 9547050, 5492709, 80466870, -117460972
    .word 76397383, 43953744, 643911813, -939945936
    .word -81676482, 108229686, -10823765, -46915159
    .word -653591368, 866075359, -86613909, -375424384
    .word -73387536, 41814363, 39566197, 12860286
    .word -587261582, 334606805, 316616536, 102910553
    .word -80927690, -98820017, -60250992, -55894354
    .word -647599386, -790777327, -482140358, -447277679
    .word 59998091, -95075693, 61078490, -39863680
    .word 480116594, -760814505, 488762161, -318997054
    .word 55918284, 61449564, -108101327, 52252226
    .word 447469171, 491731568, -865048205, 418132650
    .word 86102234, -60885260, -81534442, -124681405
    .word 689007111, -487215896, -652454736, -997725270
    .word 35821700, -52195403, 46483106, -13649367
    .word 286652330, -417677941, 371967010, -109224935
    .word 122782605, -1188293, -115853220, 114464630
    .word 982530696, -9508956, -927080387, 915968615
    .word -68032273, 116778443, 87041181, -92624105
    .word -544407708, 934484204, 696520751, -741196413
    .word -11355130, -21302187, -103590872, -107901822
    .word -90865997, -170464315, -828954652, -863451727
    .word 92106720, 93748220, 55413909, 64134454
    .word 737056196, 750191804, 443433063, 513216589
    .word -16688098, 20886495, 69716918, -122915128
    .word -133541462, 167137865, 557888571, -983591172
    .word -1527034, -117315672, 41414876, 101195632
    .word -12219628, -938783217, 331410031, 809787468
    .word 26199714, 124234445, 19030134, -82178728
    .word 209655295, 994148607, 152282897, -657610440
    .word -27465244, -127561032, -125704920, 4373747
    .word -219782316, -1020768615, -1005915639, 34999589
    .word 31626023, 100924632, -51201006, 81749590
    .word 253077693, 807618872, -409720580, 654176392
    .word -118147258, -44958194, -2724105, 9552730
    .word -945437733, -359764363, -21798827, 76442835
    .word -85891525, -57922617, -70992436, 91665114
    .word -687320976, -463508241, -568095518, 733522377
    .word -70742210, -103611490, -43678730, -128983211
    .word -566093160, -829119641, -349525839, -1032149172
    .word 49536793, -118237642, -117471452, -117346700
    .word 396403218, -946161003, -940029799, -939031509
    .word -14298769, -14948906, 45832593, -62331774
    .word -114421578, -119624103, 366761477, -498791187
    .word -23174510, 41532587, -92976196, 124050112
    .word -185447014, 332351978, -744013915, 992673538
    .word -66429461, 25791805, -55462950, 81349204
    .word -531581689, 206391126, -443825499, 650972424
    .word -87612046, -58714567, 27561627, 5030236
    .word -701088925, -469845581, 220553592, 40252944
    .word -26487455, -39729204, 21788268, 89967598
    .word -211957855, -317920950, 174354031, 719938518
    .word 78220446, -94157614, 51494956, 125111089
    .word 625935484, -753467855, 412072826, 1001163686
    .word -73186989, 133580311, 102144782, 48257695
    .word -585656765, 1068936076, 817382754, 386167623
    .word -96693231, -70723872, -72198481, 60285486
    .word -773758364, -565946416, -577746529, 482416386
    .word 97187925, 83819223, 103003154, -109808184
    .word 777717003, 670738005, 824251616, -878706813
    .word -71263703, 26746619, 91246978, 45397075
    .word -570266250, 214031737, 730176370, 363276375
    .word -62588626, 14362765, 94720364, -3682317
    .word -500846568, 114933687, 757971092, -29466629
    .word 59013034, -9228829, 87560843, -34062287
    .word 472233973, -73850915, 700679189, -272573159
    .word 95813440, -62018387, 89087423, 1361026
    .word 766718103, -496283402, 712895184, 10891199
    .word 88835193, 92843519, -75895880, 106368080
    .word 710876789, 742952207, -607333847, 851178420
    .word -39511673, -86195465, -27021900, 5372370
    .word -316180224, -689753164, -216234590, 42990768
    .word -4119125, -34361855, -96125623, -66784354
    .word -32962053, -274970362, -769216253, -534421613
    .word -75942718, 62778553, -71013853, -9632162
    .word -607708654, 502366401, -568266901, -77078466
    .word 4562919, -103612677, -103195544, -61038907
    .word 36513381, -829129140, -825791159, -488445410
    .word 122658726, -90706788, -49819627, 80431666
    .word 981539392, -725853663, -398666512, 643630104
    .word 93774468, -80769338, 129061357, 68501838
    .word 750401845, -646332222, 1032774512, 548165260
    .word 74587161, 74507942, -95419867, 68134589
    .word 596861219, 596227292, -763568654, 545226461
    .word 8439948, -76890781, 38569862, 29629511
    .word 67538134, -615295242, 308643666, 237101209
    .word 34594709, -23484545, 64156128, -100623703
    .word 276833706, -187927975, 513390029, -805210779
    .word -7876743, 95266637, 75049144, -25037710
    .word -63031256, 762342477, 600558098, -200356709
    .word -43941643, -65737319, -131223991, 85939575
    .word -351629721, -526043032, -1050080337, 687705481
    .word -50153005, -65053682, -31741625, -42179500
    .word -401334268, -520572434, -254002763, -337528704
    .word -57851291, 52795642, -38966950, -4134539
    .word -462937476, 422481172, -311821243, -33085399
.Lwntt_bottom1:
    .word 101426887, 811638016
    .word -101426887, -811638016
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
.Lwntt_f2_pair1024:
    .word 1, -132302883, -16639045, -73504928
    .word 8, -1059069465, -133193654, -588398552
    .word -12582931, -130045342, -67729266, -7980933
    .word -100724925, -1040998107, -542165037, -63886457
    .word 1, -16639045, -99861677, -98069413
    .word 8, -133193654, -799381317, -785034448
    .word -99861677, -106818942, -98069413, -6380775
    .word -799381317, -855073428, -785034448, -51077375
    .word -6741907, 116370751, 44223797, -14527469
    .word -53968195, 931534568, 354006443, -116290730
    .word -49928339, -56227049, 131649596, 47646620
    .word -399670650, -450091104, 1053839977, 381405750
    .word -49928339, -99697577, -56227049, -96836087
    .word -399670650, -798067715, -450091104, -775161814
    .word -66627799, 20917042, -121933950, -103506110
    .word -533347920, 167438532, -976067341, -828554586
    .word -117892436, -75494166, 98216542, -57618341
    .word -943715483, -604322175, 786212199, -461228238
    .word 131649596, 20600406, 47646620, 99131864
    .word 1053839977, 164903897, 381405750, 793539247
    .word 16401425, -61417991, 82643231, -12357717
    .word 131291534, -491644002, 661549623, -98922113
    .word -60800045, 2605472, 127452960, -88018073
    .word -486697415, 20856506, 1020246385, -704574620
    .word -117892436, -93597124, -75494166, 122900818
    .word -943715483, -749234286, -604322175, 983807008
    .word 68691269, 72607977, -110165306, 28273793
    .word 549865761, 581218561, -881860690, 226328483
    .word 69885033, -104286389, 31070849, -70590718
    .word 559421706, -834800631, 248718597, -565070634
    .word 98216542, -64234229, -57618341, -41429631
    .word 786212199, -514187665, -461228238, -331639463
    .word -15849979, -26599592, 76663950, -22740790
    .word -126877271, -212926695, 613686162, -182037426
    .word 48352741, -73248749, -113005484, -89535838
    .word 387058168, -586347868, -904595990, -716724155
    .word -60800045, 88857280, 2605472, 133014119
    .word -486697415, 711292376, 20856506, 1064762828
    .word -7933004, -15410185, -73171330, -30595871
    .word -63502791, -123356771, -585728138, -244916452
    .word -55190071, -34637442, -128925401, -73617224
    .word -441790214, -277268766, -1032033107, -589297468
    .word 127452960, 51536029, -88018073, 65988537
    .word 1020246385, 412540025, -704574620, 528230700
    .word -50925505, -96160089, 39022822, -116455545
    .word -407652850, -769750528, 312373232, -932213334
    .word -120434027, 38637400, -115044796, 47396574
    .word -964060628, 309287973, -920920450, 379404161
    .word 69885033, 129776307, -104286389, 113251246
    .word 559421706, 1038844513, -834800631, 906563287
    .word 132229216, 65275396, 89014870, -75196492
    .word 1058479769, 522522088, 712553866, -601939328
    .word 52517198, 20097467, 58964421, 35866541
    .word 420394171, 160877927, 472003454, 287107563
    .word 31070849, 108816479, -70590718, -126206409
    .word 248718597, 871063484, -565070634, -1010267887
    .word 72697127, -82271734, -68817564, 90607280
    .word 581932197, -658575832, -550876738, 725300926
    .word -22737910, 84759658, -45052207, -46056828
    .word -182014372, 678491380, -360637770, -368679647
    .word 48352741, 89902633, -73248749, 115966046
    .word 387058168, 719660307, -586347868, 928294951
    .word -101493997, 5573299, 61088290, -118196214
    .word -812447852, 44613622, 489004783, -946147191
    .word -116485153, -100840673, 7845167, 53197579
    .word -932450343, -807218068, 62799666, 425840543
    .word -113005484, 4320939, -89535838, -41650489
    .word -904595990, 34588623, -716724155, -333407406
    .word 35837229, -5218053, -16850576, -7446495
    .word 286872924, -41769918, -134886936, -59608342
    .word -76012895, -117615011, -12839572, 114090790
    .word -608474541, -941494727, -102779307, 913283741
    .word -55190071, -97823393, -34637442, -31175436
    .word -441790214, -783065086, -277268766, -249555804
    .word 118622795, -22272260, 35205494, 66025985
    .word 949561923, -178286897, 281815958, 528530467
    .word 69789806, -30118176, -133292888, -17858354
    .word 558659425, -241092558, -1066994342, -142954084
    .word -128925401, 20410654, -73617224, 102538231
    .word -1032033107, 163384954, -589297468, 820806826
    .word 31745205, -42486179, 18231904, -68759687
    .word 254116740, -340097009, 145944309, -550413440
    .word -3577397, 95014288, -108149749, -56360257
    .word -28636654, 760578521, -865726386, -451157419
    .word -120434027, 30213419, 38637400, 61171572
    .word -964060628, 241854968, 309287973, 489671446
    .word 73411920, -24396432, 12157829, 10525209
    .word 587654033, -195290651, 97322032, 84253096
    .word 125456302, -94484126, 26084653, 57030299
    .word 1004263366, -756334635, 208804667, 456521029
    .word -115044796, -74206656, 47396574, -8635873
    .word -920920450, -594015804, 379404161, -69129177
    .word 109583034, -104978103, 104683881, 102531445
    .word 877199669, -840337722, 837982509, 820752505
    .word 115684711, 78600981, 66429598, -133967403
    .word 926042896, 629191874, 531761343, -1072393757
    .word 52517198, -37122723, 20097467, 113340396
    .word 420394171, -297163157, 160877927, 907276923
    .word 50099529, 422032, 126142805, 68407152
    .word 401041007, 3378318, 1009758744, 547591437
    .word 124482626, 21344664, 42890591, 96262358
    .word 996469201, 170861597, 343334281, 770569179
    .word 58964421, 11725122, 35866541, 67170803
    .word 472003454, 93858262, 287107563, 537694605
    .word -111613518, 111219802, -112666230, -21979690
    .word -893453461, 890301810, -901880301, -175944908
    .word 104829071, 13067064, -51200060, -25343096
    .word 839144738, 104600355, -409850631, -202868588
    .word -22737910, -94539904, 84759658, -101058157
    .word -182014372, -756781132, 678491380, -808959002
    .word 19256646, 37392417, -115677801, 83666550
    .word 154147251, 299322027, -925987583, 669741175
    .word 27428934, -80682354, 4725806, -73308017
    .word 219565483, -645853027, 37829537, -586822302
    .word -45052207, 18066234, -46056828, -95139222
    .word -360637770, 144618139, -368679647, -761578604
    .word 34121762, -50939713, -116018744, 99279605
    .word 273140807, -407766583, -928716792, 794721897
    .word -116550516, -96077656, -50074309, 82222900
    .word -932973566, -769090661, -400839123, 658184922
    .word -116485153, 53837646, -100840673, -64705627
    .word -932450343, 430964206, -807218068, -517961152
    .word 128428115, 78353719, -132005654, 56456076
    .word 1028052390, 627212570, -1056690181, 451924439
    .word 134059974, -1892507, 55003972, -115002134
    .word 1073134777, -15149302, 440300512, -920578945
    .word 7845167, 113839050, 53197579, -10049732
    .word 62799666, 911268591, 425840543, -80446957
    .word -92951838, -123889326, -53235478, -107780798
    .word -744068845, -991719902, -426143920, -862772976
    .word 39157366, -93069016, -121332824, 92804983
    .word 313450242, -745006841, -971255396, 742893287
    .word -76012895, -48236032, -117615011, -103090310
    .word -608474541, -386123926, -941494727, -825226155
    .word -27392217, 79031376, -661002, -52798979
    .word -219271568, 632637137, -5291246, -422649795
    .word -105970300, -122246870, 90820089, -15881323
    .word -848280146, -978572229, 727004438, -127128176
    .word -12839572, -119598178, 114090790, 46681709
    .word -102779307, -957369753, 913283741, 373681748
    .word 110540941, -36408631, 314270, 54335186
    .word 884867605, -291446932, 2515695, 434946957
    .word 90866982, 131515345, -41677844, 74590150
    .word 727379811, 1052765313, -333626380, 597085630
    .word 69789806, 96466577, -30118176, 23999138
    .word 558659425, 772203929, -241092558, 192110358
    .word -2313586, -61325924, -42387662, -88380662
    .word -18519992, -490907016, -339308392, -707477103
    .word -124877012, -6966731, 121449429, 119958553
    .word -999626216, -55767886, 972188805, 960254513
    .word -133292888, 101304524, -17858354, 128913628
    .word -1066994342, 810931142, -142954084, 1031938866
    .word 110295535, 44177825, -40490817, 21168874
    .word 882903158, 353638442, -324124365, 169454418
    .word 64659600, 84290247, 45842950, -49119459
    .word 517592712, 674733798, 366967578, -393195658
    .word -3577397, 126813599, 95014288, -42539963
    .word -28636654, 1015128373, 760578521, -340527544
    .word 40179326, 55170990, 133217946, -109339441
    .word 321630915, 441637472, 1066394440, -875249735
    .word -128193376, 65693302, -31623622, -6976342
    .word -1026173331, 525867378, -253143482, -55844821
    .word -108149749, -108477719, -56360257, -130004621
    .word -865726386, -868351749, -451157419, -1040672140
    .word 54692928, 56288687, 132347299, -126713515
    .word 437810641, 450584509, 1059425010, -1014327212
    .word -118844425, 14690574, -96674195, 7633563
    .word -951336046, 117596367, -773865887, 61105800
    .word 125456302, 87572164, -94484126, 110192120
    .word 1004263366, 701005169, -756334635, 882075333
    .word 121987043, -97713098, -14782829, 11488186
    .word 976492344, -782182187, -118334857, 91961617
    .word -123297366, 103830774, -120207977, -49414510
    .word -986981330, 831153485, -962251124, -395557508
    .word 26084653, -7803580, 57030299, 119609866
    .word 208804667, -62466766, 456521029, 957463314
    .word 81578196, -63746509, 15778675, -20042781
    .word 653024140, -510283522, 126306491, -160440172
    .word -131918181, 81658719, -61586562, 68341243
    .word -1055989969, 653668717, -492993393, 547063843
    .word 115684711, -26917344, 78600981, -29941786
    .word 926042896, -215470264, 629191874, -239680577
    .word 56710356, -4454427, 79691398, 133772306
    .word 453959921, -35657179, 637920537, 1070832028
    .word 79666411, -14561775, -42006164, -77364038
    .word 637720519, -116565345, -336254544, -619290286
    .word 66429598, 65321159, -133967403, 95307836
    .word 531761343, 522888416, -1072393757, 762928340
    .word 46627160, 16714039, -91419646, 2611614
    .word 373245089, 133793973, -731803823, 20905672
    .word -86484410, -85034528, 124824741, 9905612
    .word -692297822, -680691683, 999207792, 79293292
    .word 124482626, -45200690, 21344664, 55940954
    .word 996469201, -361826360, 170861597, 447800946
    .word 123434626, -126346970, 85399664, 98749872
    .word 988080081, -1011393062, 683614555, 790481445
    .word -12582931, -67729266, -6741907, 44223797
    .word -100724925, -542165037, -53968195, 354006443
    .word 42890591, 4357631, 96262358, 24710663
    .word 343334281, 34882338, 770569179, 197806034
    .word -91849662, -2669448, 106712339, -129686296
    .word -735246052, -21368626, 854220083, -1038123985
    .word -66627799, -121933950, 16401425, 82643231
    .word -533347920, -976067341, 131291534, 661549623
    .word 104829071, 99540726, 13067064, -66878411
    .word 839144738, 796812141, 104600355, -535354040
    .word -33436694, -49893030, 99745014, -49425724
    .word -267656916, -399388006, 798447443, -395647274
    .word 68691269, -110165306, -15849979, 76663950
    .word 549865761, -881860690, -126877271, 613686162
    .word -51200060, 76668559, -25343096, 28391053
    .word -409850631, 613723057, -202868588, 227267136
    .word 45555636, 9558634, -18759269, -103496378
    .word 364667662, 76515773, -150165805, -828476683
    .word -7933004, -73171330, -50925505, 39022822
    .word -63502791, -585728138, -407652850, 312373232
    .word 27428934, 18454149, -80682354, -15175377
    .word 219565483, 147723355, -645853027, -121477159
    .word -119765948, 43452737, -55185143, 81870110
    .word -958712732, 347834196, -441750766, 655360878
    .word 132229216, 89014870, 72697127, -68817564
    .word 1058479769, 712553866, 581932197, -550876738
    .word 4725806, 96355757, -73308017, 132142397
    .word 37829537, 771316828, -586822302, 1057784793
    .word 59263600, -96777670, 31147538, -34422968
    .word 474398348, -774694193, 249332484, -275551927
    .word -101493997, 61088290, 35837229, -16850576
    .word -812447852, 489004783, 286872924, -134886936
    .word -116550516, 31605180, -96077656, -38485616
    .word -932973566, 252995855, -769090661, -308072960
    .word 65769346, 45858220, 106055787, -74115310
    .word 526476102, 367089812, 848964460, -593284590
    .word 118622795, 35205494, 31745205, 18231904
    .word 949561923, 281815958, 254116740, 145944309
    .word -50074309, 83240954, 82222900, -105817842
    .word -400839123, 666334328, 658184922, -847059737
    .word 76320289, 108141479, -26605614, 37922886
    .word 610935195, 865660186, -212974901, 303568370
    .word 73411920, 12157829, 109583034, 104683881
    .word 587654033, 97322032, 877199669, 837982509
    .word 134059974, -101359128, -1892507, 61804390
    .word 1073134777, -811368241, -15149302, 494737082
    .word 112275059, -9424638, -113356605, -124840172
    .word 898749022, -75443151, -907406674, -999331316
    .word 50099529, 126142805, -111613518, -112666230
    .word 401041007, 1009758744, -893453461, -901880301
    .word 55003972, 99581784, -115002134, 55020478
    .word 440300512, 797140805, -920578945, 440432641
    .word 77580198, 11260314, 108086329, 25952670
    .word 621020623, 90137527, 865218716, 207748159
    .word 19256646, -115677801, 34121762, -116018744
    .word 154147251, -925987583, 273140807, -928716792
    .word 39157366, -48943096, -93069016, -16868348
    .word 313450242, -391783892, -745006841, -135029199
    .word -75947121, 56649772, 14036519, -25143008
    .word -607948028, 453474953, 112360731, -201266907
    .word 128428115, -132005654, -92951838, -53235478
    .word 1028052390, -1056690181, -744068845, -426143920
    .word -121332824, -75863016, 92804983, -108088934
    .word -971255396, -607274777, 742893287, -865239569
    .word 47488058, 4959944, 19279276, -65604153
    .word 380136479, 39703785, 154328402, -525153750
    .word -27392217, -661002, 110540941, 314270
    .word -219271568, -5291246, 884867605, 2515695
    .word -105970300, -39342608, -122246870, -97836424
    .word -848280146, -314933083, -978572229, -783169398
    .word -3915883, -48828690, 84472860, 31943614
    .word -31346196, -390868085, 676195595, 255704981
    .word -2313586, -42387662, 110295535, -40490817
    .word -18519992, -339308392, 882903158, -324124365
    .word 90820089, 28753423, -15881323, -67690426
    .word 727004438, 230167866, -127128176, -541854127
    .word -15747493, 32471301, -58104268, 86485179
    .word -126056883, 259929055, -465118028, 692303978
    .word 40179326, 133217946, 54692928, 132347299
    .word 321630915, 1066394440, 437810641, 1059425010
    .word 90866982, -924354, 131515345, 87727703
    .word 727379811, -7399348, 1052765313, 702250241
    .word 130426524, -101625078, -18901143, 75499725
    .word 1044049425, -813497140, -151301491, 604366674
    .word 121987043, -14782829, 81578196, 15778675
    .word 976492344, -118334857, 653024140, 126306491
    .word -41677844, 106061064, 74590150, -3101417
    .word -333626380, 849006701, 597085630, -24826489
    .word 6146399, -40959832, 28012168, -19468529
    .word 49201222, -327878776, 224234205, -155843351
    .word 56710356, 79691398, 46627160, -91419646
    .word 453959921, 637920537, 373245089, -731803823
    .word -124877012, -111219355, -6966731, 95931851
    .word -999626216, -890298232, -55767886, 767923508
    .word -79980526, 20858922, 120539556, 106881622
    .word -640234974, 166973288, 964905376, 855575174
    .word 123434626, 85399664, -91849662, 106712339
    .word 988080081, 683614555, -735246052, 854220083
    .word 121449429, 125798003, 119958553, 75851027
    .word 972188805, 1006998643, 960254513, 607178806
    .word -102683940, 111087071, 57791657, 83151061
    .word -821973210, 889239313, 462615612, 665614745
    .word -33436694, 99745014, 45555636, -18759269
    .word -267656916, 798447443, 364667662, -150165805
    .word 64659600, -483609, 84290247, -15238510
    .word 517592712, -3871235, 674733798, -121982532
    .word -100312042, 13589568, -85645649, 127794996
    .word -802986437, 108782939, -685583636, 1022984344
    .word -119765948, -55185143, 59263600, 31147538
    .word -958712732, -441750766, 474398348, 249332484
    .word 45842950, 17531570, -49119459, 48125321
    .word 366967578, 140338215, -393195658, 385237697
    .word 27273418, -126330655, 77293901, 123607101
    .word 218320596, -1011262462, 618728848, 989460723
    .word 65769346, 106055787, 76320289, -26605614
    .word 526476102, 848964460, 610935195, -212974901
    .word -128193376, 7207366, 65693302, -104159279
    .word -1026173331, 57694141, 525867378, -833783130
    .word 117649625, -32399662, 48097641, 108036014
    .word 941771808, -259355593, 385016122, 864815951
    .word 112275059, -113356605, 77580198, 108086329
    .word 898749022, -907406674, 621020623, 865218716
    .word -31623622, 95489327, -6976342, 51475784
    .word -253143482, 764381154, -55844821, 412057771
    .word -46393423, 110157014, 64590130, 95199981
    .word -371374051, 881794313, 517036612, 762064973
    .word -75947121, 14036519, 47488058, 19279276
    .word -607948028, 112360731, 380136479, 154328402
    .word -118844425, -45778167, 14690574, 37224330
    .word -951336046, -366448997, 117596367, 297976509
    .word 16348744, 90151672, -67471480, 68234473
    .word 130869828, 721653836, -540101490, 546209162
    .word -3915883, 84472860, -15747493, -58104268
    .word -31346196, 676195595, -126056883, -465118028
    .word -96674195, -109055377, 7633563, -88041887
    .word -773865887, -872975835, 61105800, -704765248
    .word 75287936, -132418330, -90219239, 29545467
    .word 602671327, -1059993605, -722194702, 236508088
    .word 130426524, -18901143, 6146399, 28012168
    .word 1044049425, -151301491, 49201222, 224234205
    .word -123297366, 74924354, 103830774, 42076601
    .word -986981330, 599760895, 831153485, 336818384
    .word 124043812, -80263281, -81362595, -53910415
    .word 992956545, -642498396, -651298278, -431546714
    .word -79980526, 120539556, -102683940, 57791657
    .word -640234974, 964905376, -821973210, 462615612
    .word -120207977, -116625571, -49414510, -56932316
    .word -962251124, -933574373, -395557508, -455736686
    .word -82457196, -106707906, 72760719, 47244884
    .word -660060434, -854184598, 582441244, 378189899
    .word -100312042, -85645649, 27273418, 77293901
    .word -802986437, -685583636, 218320596, 618728848
    .word -131918181, 95657180, 81658719, 113659986
    .word -1055989969, 765724798, 653668717, 909835204
    .word -115709756, 129880512, 20459843, 81027692
    .word -926243379, 1039678662, 163778706, 648617418
    .word 117649625, 48097641, -46393423, 64590130
    .word 941771808, 385016122, -371374051, 517036612
    .word -61586562, 19325746, 68341243, -61536839
    .word -492993393, 154700389, 547063843, -492595367
    .word -127014424, 10516507, -12509264, 89589924
    .word -1016735955, 84183437, -100135229, 717157107
    .word 16348744, -67471480, 75287936, -90219239
    .word 130869828, -540101490, 602671327, -722194702
    .word 79666411, 74773536, -14561775, 96859993
    .word 637720519, 598553614, -116565345, 775353179
    .word -83239208, -101194381, 27379908, 28440281
    .word -666320351, -810049460, 219173036, 227661201
    .word 124043812, -81362595, -82457196, 72760719
    .word 992956545, -651298278, -660060434, 582441244
    .word -42006164, 53197835, -77364038, -43262543
    .word -336254544, 425842592, -619290286, -346311715
    .word 119422136, -55206410, -133707842, 71570792
    .word 955960556, -441921006, -1070316001, 572916014
    .word -115709756, 20459843, -127014424, -12509264
    .word -926243379, 163778706, -1016735955, -100135229
    .word -86484410, 71870909, -85034528, 98922698
    .word -692297822, 575318416, -680691683, 791864897
    .word -86186153, -116959492, -40036210, -103846558
    .word -689910309, -936247373, -320485288, -831279834
    .word -83239208, 27379908, 119422136, -133707842
    .word -666320351, 219173036, 955960556, -1070316001
    .word 124824741, -58797995, 9905612, -105939037
    .word 999207792, -470671233, 79293292, -848029889
    .word 361943, 112981214, 43665598, -97897214
    .word 2897312, 904401712, 349538124, -783656015
    .word -86186153, -40036210, 361943, 43665598
    .word -689910309, -320485288, 2897312, 349538124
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
.Lwntt_i2_pair1024:
    .word -76048406, 93868617, 52301897, -80574448
    .word -608758803, 751407556, 418670711, -644989252
    .word -132828219, 79523082, 107333323, 106283992
    .word -1063274719, 636573187, 859190989, 850791215
    .word 1, -43665598, -361943, 40036210
    .word 8, -349538124, -2897312, 320485288
    .word -16234576, -98179483, 12876117, 86491628
    .word -129955926, -785915546, 103071846, 692355602
    .word 92401798, 38919604, -132068819, 61603259
    .word 739665837, 311546984, -1057195809, 493127051
    .word 86186153, 133707842, -119422136, -27379908
    .word 689910309, 1070316001, -955960556, -219173036
    .word 37914017, 118227649, -5884807, 112217760
    .word 303497375, 946398824, -47107208, 898290350
    .word -102840209, -3893519, -56976594, -9468516
    .word -823224125, -31167175, -456091126, -75794389
    .word 83239208, 12509264, 127014424, -20459843
    .word 666320351, 100135229, 1016735955, -163778706
    .word -83302247, 67394046, -111938979, -109893880
    .word -666824971, 539481639, -896058740, -879687956
    .word -124821046, 1143316, -28108265, -106820587
    .word -999178214, 9152114, -225003450, -855086596
    .word 115709756, -72760719, 82457196, 81362595
    .word 926243379, -582441244, 660060434, 651298278
    .word -113577092, 61855964, 77190389, 29314335
    .word -909171647, 495149926, 617900246, 234657903
    .word 90463110, 127882043, -74772596, -73449882
    .word 724146861, 1023681146, -598546089, -587957915
    .word -124043812, 90219239, -75287936, 67471480
    .word -992956545, 722194702, -602671327, 540101490
    .word 100450378, 6347066, 90043404, 24099445
    .word 804093801, 50807538, 720787163, 192913304
    .word 61432120, -35122071, -91280549, 26482494
    .word 491757103, -281148166, -730690367, 211989339
    .word -16348744, -64590130, 46393423, -48097641
    .word -130869828, -517036612, 371374051, -385016122
    .word -68542146, -66252867, 129345656, -42066497
    .word -548672049, -530346632, 1035397200, -336737503
    .word -37648966, -131099209, -98701694, -76722049
    .word -301375672, -1049434192, -790095785, -614151238
    .word -117649625, -77293901, -27273418, 85645649
    .word -941771808, -618728848, -218320596, 685583636
    .word -67832397, 34683419, 56841445, -81499164
    .word -542990589, 277636807, 455009274, -652391498
    .word -77084577, -101253788, -2646363, -54766080
    .word -617053233, -810525006, -21183834, -438396214
    .word 100312042, -57791657, 102683940, -120539556
    .word 802986437, -462615612, 821973210, -964905376
    .word 47694382, 81322781, 118908478, -22003200
    .word 381788080, 650979572, 951848783, -176133102
    .word -25114889, 50734948, 102890619, -122215073
    .word -201041817, 406127463, 823627651, -978317698
    .word 79980526, -28012168, -6146399, 18901143
    .word 640234974, -224234205, -49201222, 151301491
    .word 94306490, 13950523, -80552295, -7004662
    .word 754912679, 111672343, -644811920, -56071519
    .word 42798899, 32899686, 121744372, 119782943
    .word 342600297, 263358228, 974549790, 958848775
    .word -130426524, 58104268, 15747493, -84472860
    .word -1044049425, 465118028, 126056883, -676195595
    .word -34721075, 114228985, 116516859, 121597616
    .word -277938239, 914389976, 932704146, 973375025
    .word 46079674, -38786119, -105327695, -26529730
    .word 368862526, -310478452, -843136166, -212367458
    .word 3915883, -19279276, -47488058, -14036519
    .word 31346196, -154328402, -380136479, -112360731
    .word -133849640, 30464483, 104966980, -105800953
    .word -1071451078, 243864706, 840248684, -846924543
    .word -37289309, -21176776, -116222400, 4078109
    .word -298496659, -169517673, -930347035, 32644797
    .word 75947121, -108086329, -77580198, 113356605
    .word 607948028, -865218716, -621020623, 907406674
    .word 110294575, 93631465, 26214166, 18906248
    .word 882895473, 749509181, 209841404, 151342355
    .word 127587734, -2533539, 89762749, -12569053
    .word 1021325236, -20280690, 718540552, -100613833
    .word -112275059, 26605614, -76320289, -106055787
    .word -898749022, 212974901, -610935195, -848964460
    .word 76880077, -109590587, -71606099, 88286572
    .word 615416234, -877260130, -573198643, 706723923
    .word -15871633, 44319371, 35515478, -69331107
    .word -127050609, 354771502, 284297344, -554987591
    .word -65769346, -31147538, -59263600, 55185143
    .word -526476102, -249332484, -474398348, 441750766
    .word -507903, -22372611, -126356396, -69613675
    .word -4065705, -179090195, -1011468516, -557249516
    .word 126328098, -53030955, -75853582, 50078338
    .word 1011241993, -424506737, -607199259, 400871375
    .word 119765948, 18759269, -45555636, -99745014
    .word 958712732, 150165805, -364667662, -798447443
    .word 65877884, 99455645, -59142264, 112101885
    .word 527344936, 796131077, -473427067, 897362783
    .word 107083832, -114707551, 24017663, -359746
    .word 857193842, -918220842, 192258649, -2879726
    .word 33436694, -106712339, 91849662, -85399664
    .word 267656916, -854220083, 735246052, -683614555
    .word -57649652, -52405941, -68676329, -20121007
    .word -461478879, -419503571, -549746168, -161066363
    .word 30188882, -120315327, 48478059, 95812233
    .word 241658552, -963110448, 388061324, 766965980
    .word -123434626, 91419646, -46627160, -79691398
    .word -988080081, 731803823, -373245089, -637920537
    .word -10104807, 87094995, -58397505, -111950098
    .word -80887826, 697185486, -467465356, -896147746
    .word 48442684, 100170836, 11001248, 100066020
    .word 387778152, 801856099, 88063734, 801017059
    .word -56710356, -15778675, -81578196, 14782829
    .word -453959921, -126306491, -653024140, 118334857
    .word 17205440, 100851917, -16007981, 77560351
    .word 137727582, 807308075, -128142059, 620861750
    .word -62302743, -28671649, 130906267, 82447842
    .word -498726341, -229513275, 1047889713, 659985557
    .word -121987043, -132347299, -54692928, -133217946
    .word -976492344, -1059425010, -437810641, -1066394440
    .word 475501, 443991, 114554734, 52424121
    .word 3806331, 3554097, 916997559, 419649100
    .word -65600520, -48306404, -83631943, 42311606
    .word -525124669, -386687246, -669464150, 338699573
    .word -40179326, 40490817, -110295535, 42387662
    .word -321630915, 324124365, -882903158, 339308392
    .word 126119671, -4735930, -100865961, 39571690
    .word 1009573559, -37910579, -807420495, 316766858
    .word 1276158, 98688231, 104984288, -104354013
    .word 10215499, 789988015, 840387233, -835341953
    .word 2313586, -314270, -110540941, 661002
    .word 18519992, -2515695, -884867605, 5291246
    .word -106818501, -118920640, -14477222, 57166343
    .word -855069898, -951946138, -115888508, 457610045
    .word 67269480, 46595866, -68048087, -24701788
    .word 538484503, 372994584, -544717163, -197734991
    .word 27392217, 53235478, 92951838, 132005654
    .word 219271568, 426143920, 744068845, 1056690181
    .word -23648129, -78114428, 47939102, 27319910
    .word -189300571, -625297073, 383747035, 218692759
    .word 78016046, 115946684, 48139505, -48925675
    .word 624509536, 928139960, 385351238, -391644439
    .word -128428115, 116018744, -34121762, 115677801
    .word -1028052390, 928716792, -273140807, 925987583
    .word 68814262, 92969591, 49249140, -26654127
    .word 550850306, 744210956, 394233740, -213363242
    .word 103853191, -93328085, -51877299, -35580028
    .word 831332930, -747080659, -415271852, -284814060
    .word -19256646, 112666230, 111613518, -126142805
    .word -154147251, 901880301, 893453461, -1009758744
    .word 33034448, -115483386, -73887455, -40930176
    .word 264436983, -924431313, -591460637, -327641383
    .word -57894158, 26414600, 26486510, 99643553
    .word -463436121, 211445856, 212021487, 797635259
    .word -50099529, -104683881, -109583034, -12157829
    .word -401041007, -837982509, -877199669, -97322032
    .word 10485609, 75620696, 122712803, -104542006
    .word 83936102, 605335033, 982301970, -836846816
    .word -42503259, 84318846, 79344565, 76599533
    .word -340233733, 674962730, 635144179, 613170511
    .word -73411920, -18231904, -31745205, -35205494
    .word -587654033, -145944309, -254116740, -281815958
    .word 45787412, 30152097, 8854291, -122942107
    .word 366523003, 241364092, 70877588, -984137522
    .word -10533011, -36927858, -1561562, 133757863
    .word -84315550, -295603285, -12500125, 1070716413
    .word -118622795, 16850576, -35837229, -61088290
    .word -949561923, 134886936, -286872924, -489004783
    .word 45878659, -51064911, 24089269, 90193728
    .word 367253424, -408768779, 192831847, 721990489
    .word -58348814, -48794080, -51862053, 110339245
    .word -467075591, -390591036, -415149810, 883253052
    .word 101493997, 68817564, -72697127, -89014870
    .word 812447852, 550876738, -581932197, -712553866
    .word 17074629, 14028858, -114737167, -88507242
    .word 136680455, 112299406, -918457915, -708490362
    .word 66552128, 86878713, -126264128, 5183287
    .word 532742182, 695454173, -1010729921, 41491620
    .word -132229216, -39022822, 50925505, 73171330
    .word -1058479769, -312373232, 407652850, 585728138
    .word 130796682, -70056135, -131876119, -5366381
    .word 1047012498, -560791358, -1055653268, -42957267
    .word 31625726, 47295679, 79053137, -31028960
    .word 253160324, 378596508, 632811331, -248383280
    .word 7933004, -76663950, 15849979, 110165306
    .word 63502791, -613686162, 126877271, 881860690
    .word -124307604, 99246316, -52772274, 37531203
    .word -995068170, 794455422, -422436025, 300432993
    .word -96791462, 71936473, 48017561, 60166809
    .word -774804596, 575843249, 384375091, 481628433
    .word -68691269, -82643231, -16401425, 121933950
    .word -549865761, -661549623, -131291534, 976067341
    .word -102315732, 60164312, -115690401, 45390983
    .word -819025747, 481608445, -926088444, 363349634
    .word -61790130, -69330721, 88354705, -6839912
    .word -494622932, -554984502, 707269320, -54752714
    .word 66627799, -44223797, 6741907, 67729266
    .word 533347920, -354006443, 53968195, 542165037
    .word -19295021, 92116908, -112801919, 5265111
    .word -154454439, 737385326, -902966476, 42146612
    .word 41671385, -89631660, -48887330, 47787340
    .word 333574677, -717491199, -391337492, 382532198
    .word 12582931, -9905612, -124824741, 85034528
    .word 100724925, -79293292, -999207792, 680691683
    .word 51052059, -5199867, -124150996, 131496495
    .word 408665900, -41624341, -993814541, 1052614421
    .word 100749919, 1814804, 35839721, -17238779
    .word 806491592, 14527299, 286892872, -137994457
    .word 86484410, 77364038, 42006164, 14561775
    .word 692297822, 619290286, 336254544, 116565345
    .word 77045089, 130068326, 88097728, 99953802
    .word 616737136, 1041182091, 705212249, 800118767
    .word -103577041, -126685756, 69630515, -5880589
    .word -829122381, -1014105005, 557384318, -47073443
    .word -79666411, -68341243, 61586562, -81658719
    .word -637720519, -547063843, 492993393, -653668717
    .word 99124372, 56320210, -128112118, -78318368
    .word 793479274, 450836847, -1025522870, -626929589
    .word -95623768, 37806268, -36974814, -28984851
    .word -765457339, 302634857, -295979162, -232020421
    .word 131918181, 49414510, 120207977, -103830774
    .word 1055989969, 395557508, 962251124, -831153485
    .word -67875301, -86950285, -123315091, 132930336
    .word -543334031, -696027099, -987123217, 1064092154
    .word 95608820, 16309595, 45489557, 102342708
    .word 765337682, 130556445, 364138707, 819241686
    .word 123297366, -7633563, 96674195, -14690574
    .word 986981330, -61105800, 773865887, -117596367
    .word 16743068, 103613485, -119753328, -31451983
    .word 134026347, 829414111, -958611711, -251769531
    .word -50717196, -95082617, 7220890, -86701135
    .word -405985360, -761125487, 57802400, -694032681
    .word 118844425, 6976342, 31623622, -65693302
    .word 951336046, 55844821, 253143482, -525867378
    .word -48704711, 50282309, 38452465, -12712809
    .word -389875648, 402504140, 307807590, -101764584
    .word -19593014, 68072837, -48496456, 64778347
    .word -156839839, 544915284, -388208590, 518543268
    .word 128193376, 49119459, -45842950, -84290247
    .word 1026173331, 393195658, -366967578, -674733798
    .word -67011214, -51540724, 62678848, -82546897
    .word -536417113, -412577608, 501737018, -660778481
    .word 62342424, 115006223, -59126302, 65262728
    .word 499043982, 920611677, -473299293, 522420682
    .word -64659600, -119958553, -121449429, 6966731
    .word -517592712, -960254513, -972188805, 55767886
    .word 71207449, 835403, -49261676, 129827198
    .word 570007495, 6687306, -394334089, 1039251889
    .word -78263962, 131537282, 55965079, -71683654
    .word -626494075, 1052940916, 447994064, -573819461
    .word 124877012, -74590150, 41677844, -131515345
    .word 999626216, -597085630, 333626380, -1052765313
    .word 84803400, -26155670, 50587414, -125635228
    .word 678841529, -209373150, 404946470, -1005695648
    .word 24887519, 92323596, -51875295, 43884801
    .word 199221747, 739039839, -415255810, 351292819
    .word -90866982, 15881323, -90820089, 122246870
    .word -727379811, 127128176, -727004438, 978572229
    .word 31781238, 92846114, 45746465, -52568347
    .word 254405180, 743222536, 366195226, -420803613
    .word -107205408, 33306492, 105967589, 29370993
    .word -858167044, 266614664, 848258445, 235111444
    .word 105970300, -92804983, 121332824, 93069016
    .word 848280146, -742893287, 971255396, 745006841
    .word -46231708, 43064003, 111419745, 117325730
    .word -370079541, 344722425, 891902331, 939179066
    .word -23151902, 1747556, 29473829, -94224157
    .word -185328331, 13988986, 235934634, -754253613
    .word -39157366, 115002134, -55003972, 1892507
    .word -313450242, 920578945, -440300512, 15149302
    .word 69249886, -133490129, 65789373, 24104774
    .word 554337427, -1068573233, 526636415, 192955962
    .word -63363026, 68811578, -25239742, 13017543
    .word -507213785, 550828821, -202041251, 104203945
    .word -134059974, -82222900, 50074309, 96077656
    .word -1073134777, -658184922, 400839123, 769090661
    .word 105687812, 99538947, 53964798, -92959425
    .word 846018862, 796797900, 431982043, -744129578
    .word 67997039, -68597008, -105434995, 45843322
    .word 544308530, -549111213, -843995091, 366970556
    .word 116550516, 73308017, -4725806, 80682354
    .word 932973566, 586822302, -37829537, 645853027
    .word -113870686, 111710994, -129263595, -76498131
    .word -911521833, 894233746, -1034740312, -612358800
    .word -82414814, -63015189, 89148652, -69983196
    .word -659721171, -504429389, 713624775, -560207489
    .word -27428934, 25343096, 51200060, -13067064
    .word -219565483, 202868588, 409850631, -104600355
    .word 129183188, 80998047, 19903519, -82290420
    .word 1034096663, 648380113, 159325396, -658725412
    .word 75657755, -9781879, -93544544, -9895695
    .word 605631686, -78302824, -748813389, -79213908
    .word -104829071, -96262358, -42890591, -21344664
    .word -839144738, -770569179, -343334281, -170861597
    .word 109512646, 46180439, -41646116, 121751869
    .word 876636221, 369669139, -333372401, 974609803
    .word 30487310, 102101348, 36922273, -16823182
    .word 244047434, 817309627, 295558578, -134667650
    .word -124482626, 133967403, -66429598, -78600981
    .word -996469201, 1072393757, -531761343, -629191874
    .word 64052189, -23535792, -125452608, 132173421
    .word 512730456, -188401326, -1004233796, 1058033136
    .word -120292886, 83585820, -75927201, 72071577
    .word -962930811, 669094941, -607788570, 576924741
    .word -115684711, -57030299, -26084653, 94484126
    .word -926042896, -456521029, -208804667, 756334635
    .word -13116938, -81762362, 112490392, 23312905
    .word -104999590, -654498368, 900472738, 186617141
    .word 25956483, -43927553, 111009297, 124428118
    .word 207778681, -351635044, 888616741, 996032871
    .word -125456302, 56360257, 108149749, -95014288
    .word -1004263366, 451157419, 865726386, -760578521
    .word -18915515, 4246479, -63182800, 4395086
    .word -151416537, 33992579, -505771096, 35182161
    .word 104700871, -115337643, 2094019, -56881016
    .word 838118512, -923264657, 16762383, -455326035
    .word 3577397, 17858354, 133292888, 30118176
    .word 28636654, 142954084, 1066994342, 241092558
    .word 46579805, -55254904, 26460852, 80076712
    .word 372866018, -442309194, 211816097, 641004932
    .word 32993450, -93801021, -48200892, -14857726
    .word 264108798, -750866458, -385842634, -118934399
    .word -69789806, -114090790, 12839572, 117615011
    .word -558659425, -913283741, 102779307, 941494727
    .word 27137633, 13214356, -23428536, 55314413
    .word 217233652, 105779410, -187542754, 442785557
    .word 94485788, 44997602, 3928029, -122912764
    .word 756347939, 360200664, 31443423, -983902635
    .word 76012895, -53197579, -7845167, 100840673
    .word 608474541, -425840543, -62799666, 807218068
    .word -47587698, -97265832, -2936305, -90350983
    .word -380934086, -778601874, -23504786, -723249298
    .word -8645775, -65464233, 116969753, -67706658
    .word -69208441, -524033707, 936329511, -541984063
    .word 116485153, 46056828, 45052207, -84759658
    .word 932450343, 368679647, 360637770, -678491380
    .word -76720654, -60724100, -117105939, 132270903
    .word -614140071, -486089484, -937419664, 1058813469
    .word -110671480, 35128045, 97111925, -124753222
    .word -885912555, 281195987, 777369866, -998635291
    .word 22737910, -35866541, -58964421, -20097467
    .word 182014372, -287107563, -472003454, -160877927
    .word -23133331, -25839659, 100751562, -116032794
    .word -185179672, -206843518, 806504744, -928829261
    .word 59264902, 115024663, -34210935, -45241775
    .word 474408770, 920759287, -273854627, -362155241
    .word -52517198, -47396574, 115044796, -38637400
    .word -420394171, -379404161, 920920450, -309287973
    .word -78216054, -1414417, 106565461, -127539374
    .word -626110577, -11322247, 853044342, -1020938119
    .word -54472500, -104172830, 63692453, -87461238
    .word -436046140, -833891604, 509850810, -700117219
    .word 120434027, 73617224, 128925401, 34637442
    .word 964060628, 589297468, 1032033107, 277268766
    .word 122577380, 76086995, 129083452, -50036742
    .word 981217924, 609067703, 1033298287, -400538404
    .word 122390936, 123925808, 79075865, -67940566
    .word 979725461, 992011936, 632993266, -543856470
    .word 55190071, 89535838, 113005484, 73248749
    .word 441790214, 716724155, 904595990, 586347868
    .word -69444731, -659767, -8408601, -31810730
    .word -555897139, -5281359, -67309890, -254641260
    .word 76480094, 130822605, -130074433, 31050667
    .word 612214416, 1047220008, -1041230977, 248557042
    .word -48352741, 70590718, -31070849, 104286389
    .word -387058168, 565070634, -248718597, 834800631
    .word 129932369, 36308151, -107223122, -10210016
    .word 1040093771, 290642601, -858308843, -81730012
    .word -96134114, -117449398, 7892755, 131285000
    .word -769542601, -940169014, 63180602, 1050921428
    .word -69885033, 88018073, -127452960, -2605472
    .word -559421706, 704574620, -1020246385, -20856506
    .word -96972867, 72332969, -50212408, 2296913
    .word -776256723, 579017154, -401944590, 18386526
    .word -27373015, -64697889, 97026468, -76593875
    .word -219117858, -517899211, 776685792, -613125220
    .word 60800045, 57618341, -98216542, 75494166
    .word 486697415, 461228238, -786212199, 604322175
    .word -130066380, -52967354, -31104921, 22159124
    .word -1041166514, -423997618, -248991339, 177381256
    .word -67919282, 55133631, 45116061, -35458421
    .word -543686094, 441338418, 361148914, -283840610
    .word 117892436, -47646620, -131649596, 56227049
    .word 943715483, -381405750, -1053839977, 450091104
    .word 44153563, -63285232, -78257519, -91556100
    .word 353444228, -506591053, -626442500, -732896122
    .word 107332748, -115846105, -17411350, 81386340
    .word 859186387, -927334837, -139375868, 651488355
    .word 49928339, 98069413, 99861677, 16639045
    .word 399670650, 785034448, 799381317, 133193654
.Lwntt_bottom2:
    .word -12582931, -100724925
    .word 12582931, 100724925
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
.Lwntt_f3_pair1024:
    .word 1, 133442585, -107305044, -58426802
    .word 8, 1068323139, -859069550, -467757010
    .word -25903813, -37928749, 10584665, -130306600
    .word -207382395, -303652393, 84739385, -1043216871
    .word 1, -107305044, -81339244, -90947684
    .word 8, -859069550, -651190896, -728114756
    .word -81339244, 3631729, -90947684, -75536896
    .word -651190896, 29075127, -728114756, -604738089
    .word -11321651, 27283207, -119221994, 130102142
    .word -90639594, 218425635, -954475027, 1041580008
    .word 30300792, -116914738, -55467790, 98724991
    .word 242584009, -936003450, -444067563, 790378816
    .word 30300792, -35228891, -116914738, -93555241
    .word 242584009, -282037698, -936003450, -748990502
    .word -14673942, 91943235, -70834905, 56887308
    .word -117477579, 736085002, -567094590, 455432031
    .word -129606198, 130001433, -131129081, -95398307
    .word -1037609548, 1040773746, -1049801542, -763745837
    .word -55467790, 81943665, 98724991, -127990979
    .word -444067563, 656029808, 790378816, -1024678325
    .word -36239908, 36141659, 73547249, -51761540
    .word -290131762, 289345194, 588809247, -414395831
    .word 2711661, -129076844, 34404097, 46505174
    .word 21709188, -1033371612, 275434509, 372314082
    .word -129606198, -93014947, 130001433, -117631807
    .word -1037609548, -744664982, 1040773746, -941744207
    .word 115262638, 12331710, -68405061, 14872489
    .word 922776963, 98725989, -547641591, 119067119
    .word -107095923, -30293624, -4860571, -101214325
    .word -857395356, -242526623, -38913069, -810308084
    .word -131129081, -53423951, -95398307, 93754267
    .word -1049801542, -427704867, -763745837, 750583877
    .word 45387332, 115084511, 2358701, -38495666
    .word 363364791, 921350902, 18883439, -308191053
    .word 76918016, 52215564, 71559708, 67984579
    .word 615795148, 418030685, 572897264, 544275269
    .word 2711661, 65048873, -129076844, -13609366
    .word 21709188, 520772407, -1033371612, -108954728
    .word 6729992, 107713434, -70042133, -44818786
    .word 53879398, 862339065, -560747766, -358813089
    .word -126188716, -108804838, 117587162, -58729809
    .word -1010249653, -871076696, 941386785, -470182842
    .word 34404097, -103210317, 46505174, -50981668
    .word 275434509, -826287724, 372314082, -408152282
    .word -6726563, 119672986, -123491764, 73734931
    .word -53851946, 958085607, -988658223, 590311803
    .word -120743649, -37154006, -36733967, 101925636
    .word -966657189, -297449906, -294087131, 816002743
    .word -107095923, -103787034, -30293624, 11942637
    .word -857395356, -830904842, -242526623, 95611123
    .word 62861847, -5461299, -42574134, 28976819
    .word 503263375, -43722415, -340842711, 231984462
    .word 29412250, -40908242, 76555294, -41082266
    .word 235470463, -327505807, 612891245, -328899020
    .word -4860571, 11081794, -101214325, -68878546
    .word -38913069, 88719332, -810308084, -551432247
    .word 30119358, -86923890, -109222062, -16234804
    .word 241131473, -695900810, -874416935, -129973627
    .word 13820366, -24546140, -71465614, -50279506
    .word 110643966, -196513050, -572143961, -402530869
    .word 76918016, -14482267, 52215564, -14918832
    .word 615795148, -115943055, 418030685, -119438135
    .word -47827327, -42562577, 119788763, -26075223
    .word -382899058, -340750188, 959012502, -208754680
    .word -17796552, 101426189, -105590735, 95047625
    .word -142476769, 812004239, -845345026, 760938325
    .word 71559708, 110786819, 67984579, -17464639
    .word 572897264, 886944166, 544275269, -139819518
    .word 99947178, 30300775, 110396805, 97837916
    .word 800163478, 242583873, 883821767, 783277014
    .word 57796382, 86877441, 82170291, 24918968
    .word 462709953, 695528946, 657844145, 199497860
    .word -126188716, 112010690, -108804838, 45589645
    .word -1010249653, 896742310, -871076696, 364984481
    .word 94983846, -13894887, 20204272, 35402525
    .word 760427719, -111240571, 161752647, 283427788
    .word -38583562, -22547680, -20670559, 3127952
    .word -308894736, -180513651, -165485677, 25041957
    .word 117587162, -96480803, -58729809, -62832928
    .word 941386785, -772412153, -470182842, -503031854
    .word 83180857, -108241964, -30601498, -28358813
    .word 665934599, -866570404, -244991420, -227036790
    .word 98853020, 102044759, -83472765, -91967676
    .word 791403799, 816956426, -668271574, -736280673
    .word -120743649, -124988070, -37154006, -93249713
    .word -966657189, -1000637445, -297449906, -746544487
    .word 131613045, 7106802, -105272011, 103948789
    .word 1053676091, 56896088, -842793365, 832199830
    .word 14466423, 58211006, 8764521, 13473107
    .word 115816210, 466029376, 70167560, 107863857
    .word -36733967, 75062911, 101925636, -19888508
    .word -294087131, 600943430, 816002743, -159224683
    .word 123690118, 60106235, 36869878, 75048436
    .word 990246218, 481202321, 295175216, 600827545
    .word -50219428, -105971967, -90562610, -35195957
    .word -402049893, -848397117, -725031907, -281774032
    .word 29412250, -26405340, -40908242, -104649168
    .word 235470463, -211397551, -327505807, -837806969
    .word 108459410, 117687682, 280303, 58843299
    .word 868311247, 942191534, 2244068, 471091428
    .word -31038762, -111572117, 24210948, -15249499
    .word -248492096, -893231155, 193829548, -122085410
    .word 76555294, 51548017, -41082266, -75186731
    .word 612891245, 412686395, -328899020, -601934716
    .word -35371113, 115044689, 131576370, 18101932
    .word -283176307, 921032093, 1053382476, 144921599
    .word -18935704, -123058121, -88719717, 99328078
    .word -151596664, -985186537, -710277956, 795207048
    .word 13820366, 123767920, -24546140, -112465983
    .word 110643966, 990869091, -196513050, -900387324
    .word -24936990, -53252522, -112014760, -87085736
    .word -199642142, -426332430, -896774894, -697196527
    .word 93316167, -62895071, -17186069, -121480377
    .word 747076508, -503529362, -137589325, -972555333
    .word -71465614, 43523330, -50279506, -38832494
    .word -572143961, 348441845, -402530869, -310887652
    .word -6906737, 19876764, -127774632, 30729474
    .word -55294395, 159130662, -1022946280, 246015979
    .word 44441293, 34714216, -111305820, -38984848
    .word 355790932, 277917280, -891099217, -312107377
    .word -17796552, -124395790, 101426189, -89499916
    .word -142476769, -995895732, 812004239, -716524123
    .word 50295188, -114049434, -77603679, -89043839
    .word 402656417, -913064217, -621284472, -712872833
    .word -124852217, -96904491, -5867666, 82259678
    .word -999549824, -775804141, -46975734, 658559765
    .word -105590735, -103331858, 95047625, -129706093
    .word -845345026, -827260765, 760938325, -1038409294
    .word 80515247, -92600743, 89970380, 76485970
    .word 644594088, -741348921, 720290594, 612336246
    .word 33713482, -95584845, -48380745, 68565592
    .word 269905540, -765239235, -387329647, 548926780
    .word 57796382, 6488075, 86877441, 29675240
    .word 462709953, 51942644, 695528946, 237575925
    .word 30970940, -25972478, -102184783, 126726593
    .word 247949122, -207932117, -818077439, 1014555823
    .word -69000614, 126393206, 42922025, 43194919
    .word -552409507, 1011886772, 343627879, 345812631
    .word 82170291, -126320757, 24918968, -87733063
    .word 657844145, -1011306755, 199497860, -702378939
    .word -34172914, -121446269, 116740992, -65143703
    .word -273583690, -972282269, 934612463, -521531603
    .word -29053634, 12287829, 2752907, -91913168
    .word -232599432, 98374683, 22039398, -735844290
    .word -38583562, -50809794, -22547680, -20617646
    .word -308894736, -406776282, -180513651, -165062062
    .word -63557131, 110195071, 105803468, 27376993
    .word -508829724, 882206712, 847048137, 219176473
    .word -20769484, -129604674, -45426582, 102450150
    .word -166277657, -1037597347, -363679021, 820201931
    .word -20670559, -16948437, 3127952, 87767453
    .word -165485677, -135686876, 25041957, 702654261
    .word -24684128, -63856509, -47518942, 54232162
    .word -197617763, -511226504, -380430170, 434175294
    .word -20183790, 44036641, 71697029, -3270428
    .word -161588670, 352551343, 573996638, -26182601
    .word 98853020, -7807673, 102044759, -41266142
    .word 791403799, -62507165, 816956426, -330371106
    .word -128837141, -103683814, 116672775, 103853865
    .word -1031452583, -830078477, 934066327, 831439882
    .word 21397169, 65090038, 131619706, -7637510
    .word 171302817, 521101969, 1053729419, -61144864
    .word -83472765, -8924983, -91967676, 116779911
    .word -668271574, -71452197, -736280673, 934924043
    .word -5320944, 50289814, 36181002, -133822573
    .word -42598752, 402613393, 289660168, -1071365271
    .word -102778035, -82332204, -41818375, -71410868
    .word -822826933, -659140398, -334792208, -571705672
    .word 14466423, -57924486, 58211006, -49576719
    .word 115816210, -463735536, 466029376, -396904452
    .word 57136779, -31711367, -28076412, 111641318
    .word 457429261, -253876880, -224775926, 893785168
    .word 126813619, 17083673, 129033063, -47474119
    .word 1015252541, 136769557, 1033021107, -380071323
    .word 8764521, 62253680, 13473107, 51024702
    .word 70167560, 498394473, 107863857, 408496806
    .word -101852312, 15496075, -82539638, -17767129
    .word -815415721, 124059463, -660801087, -142241212
    .word -72022934, -118064278, -127572623, 115288331
    .word -576605789, -945206510, -1021329024, 922982657
    .word -50219428, 70309073, -105971967, -116228332
    .word -402049893, 562884851, -848397117, -930508177
    .word -55250148, 36369307, -38511921, -123156169
    .word -442325151, 291167713, -308321188, -985971495
    .word -98010531, 45063799, -87872672, 95839050
    .word -784658946, 360774630, -703496630, 767274366
    .word -90562610, 19330709, -35195957, 124116485
    .word -725031907, 154759020, -281774032, 993659654
    .word -6031393, 92098917, -24694287, -27934678
    .word -48286510, 737331371, -197699094, -223641223
    .word 46464384, 12349704, -48854145, 7888119
    .word 371987522, 98870046, -391119623, 63151205
    .word -31038762, 61737868, -111572117, 71561223
    .word -248492096, 494264953, -893231155, 572909393
    .word -58259282, -459157, 20887735, 18542437
    .word -466415867, -3675948, 167224358, 148448222
    .word -25903813, 10584665, -11321651, -119221994
    .word -207382395, 84739385, -90639594, -954475027
    .word 24210948, 53585413, -15249499, 34727164
    .word 193829548, 428997510, -122085410, 278020940
    .word -28640274, 51833340, 107131780, 109968917
    .word -229290128, 414970652, 857682422, 880396154
    .word -14673942, -70834905, -36239908, 73547249
    .word -117477579, -567094590, -290131762, 588809247
    .word -18935704, -19777712, -123058121, -113794986
    .word -151596664, -158337665, -985186537, -911027141
    .word 11380972, -76371261, -15406360, 115983194
    .word 91114510, -611417902, -123341217, 928545636
    .word 115262638, -68405061, 45387332, 2358701
    .word 922776963, -547641591, 363364791, 18883439
    .word -88719717, 121321310, 99328078, 72553087
    .word -710277956, 971281864, 795207048, 580850121
    .word -30203570, -49942973, 51242278, -51122379
    .word -241805663, -399836632, 410238690, -409278795
    .word 6729992, -70042133, -6726563, -123491764
    .word 53879398, -560747766, -53851946, -988658223
    .word 93316167, 122168466, -62895071, -39286469
    .word 747076508, 978064080, -503529362, -314522114
    .word 40994991, -312111, 10959597, 123095989
    .word 328200308, -2498718, 87741039, 985489703
    .word 62861847, -42574134, 30119358, -109222062
    .word 503263375, -340842711, 241131473, -874416935
    .word -17186069, -101457384, -121480377, 133841644
    .word -137589325, -812253982, -972555333, 1071517951
    .word -34072545, -56601823, 74805955, -67116803
    .word -272780149, -453146477, 598886275, -537327973
    .word -47827327, 119788763, 99947178, 110396805
    .word -382899058, 959012502, 800163478, 883821767
    .word 44441293, 11396264, 34714216, -107099875
    .word 355790932, 91236936, 277917280, -857426995
    .word 115469997, 86607281, -54260458, -32509495
    .word 924437050, 693366082, -434401828, -260266584
    .word 94983846, 20204272, 83180857, -30601498
    .word 760427719, 161752647, 665934599, -244991420
    .word -111305820, -46380005, -38984848, 97690615
    .word -891099217, -371311996, -312107377, 782097743
    .word -56561842, -27909770, -17930061, -22603673
    .word -452826394, -223441813, -143545623, -180961924
    .word 131613045, -105272011, 123690118, 36869878
    .word 1053676091, -842793365, 990246218, 295175216
    .word -124852217, -116024817, -96904491, -37285314
    .word -999549824, -928878864, -775804141, -298501140
    .word -78140656, 28679382, 33973545, 4000073
    .word -625583437, 229603222, 271987569, 32024039
    .word 108459410, 280303, -35371113, 131576370
    .word 868311247, 2244068, -283176307, 1053382476
    .word -5867666, -76276687, 82259678, 129126155
    .word -46975734, -610660755, 658559765, 1033766389
    .word 61413098, 17974967, -60560977, 80518228
    .word 491664888, 143905135, -484842924, 644617954
    .word -24936990, -112014760, -6906737, -127774632
    .word -199642142, -896774894, -55294395, -1022946280
    .word 33713482, -73893407, -95584845, 9543039
    .word 269905540, -591580540, -765239235, 76400269
    .word -98467925, -45657776, -6797791, 46604072
    .word -788320780, -365529929, -54422188, 373105845
    .word 50295188, -77603679, 80515247, 89970380
    .word 402656417, -621284472, 644594088, 720290594
    .word -48380745, 71166630, 68565592, 102259006
    .word -387329647, 569750335, 548926780, 818671658
    .word 70657711, -27754448, 3633928, -104004075
    .word 565675999, -222198326, 29092732, -832642442
    .word 30970940, -102184783, -34172914, 116740992
    .word 247949122, -818077439, -273583690, 934612463
    .word -69000614, 79796610, 126393206, -107673961
    .word -552409507, 638840779, 1011886772, -862023049
    .word 10858468, 36171865, 15085836, 90330712
    .word 86931414, 289587019, 120775146, 723175363
    .word -63557131, 105803468, -24684128, -47518942
    .word -508829724, 847048137, -197617763, -380430170
    .word 42922025, -115757316, 43194919, -4628868
    .word 343627879, -926737287, 345812631, -37058086
    .word 18668997, -121254563, -78088128, -116817806
    .word 149461444, -970747497, -625162905, -935227426
    .word -128837141, 116672775, -5320944, 36181002
    .word -1031452583, 934066327, -42598752, 289660168
    .word -29053634, 57089553, 12287829, -8403776
    .word -232599432, 457051177, 98374683, -67279485
    .word 17556350, -118383974, -18008862, 67614240
    .word 140553744, -947765953, -144176493, 541310386
    .word 57136779, -28076412, -101852312, -82539638
    .word 457429261, -224775926, -815415721, -660801087
    .word 2752907, 44967152, -91913168, -27665242
    .word 22039398, 360000887, -735844290, -221484155
    .word -26605439, 67499548, 80443134, 30975027
    .word -212999517, 540392177, 644016762, 247981842
    .word -55250148, -38511921, -6031393, -24694287
    .word -442325151, -308321188, -48286510, -197699094
    .word -20769484, 13806275, -129604674, -51562949
    .word -166277657, 110531155, -1037597347, -412805939
    .word 24292400, -87381496, 68962429, -119729231
    .word 194481642, -699564342, 552103803, -958535897
    .word -58259282, 20887735, -28640274, 107131780
    .word -466415867, 167224358, -229290128, 857682422
    .word -45426582, -104780187, 102450150, 116554065
    .word -363679021, -838855889, 820201931, 933115951
    .word -31706541, -75637651, -41522456, 117670384
    .word -253838244, -605544720, -332423121, 942053049
    .word 11380972, -15406360, -30203570, 51242278
    .word 91114510, -123341217, -241805663, 410238690
    .word -20183790, 49990984, 44036641, 23988789
    .word -161588670, 400221001, 352551343, 192050974
    .word -94259382, 8659331, -92533149, -59714453
    .word -754627759, 69325423, -740807773, -478065768
    .word 40994991, 10959597, -34072545, 74805955
    .word 328200308, 87741039, -272780149, 598886275
    .word 71697029, 111271018, -3270428, 47870358
    .word 573996638, 890820597, -26182601, 383243559
    .word 77818794, 10290379, 20856539, -57641592
    .word 623006653, 82383371, 166974607, -461470726
    .word 115469997, -54260458, -56561842, -17930061
    .word 924437050, -434401828, -452826394, -143545623
    .word 21397169, -99590441, 65090038, 39784859
    .word 171302817, -797307490, 521101969, 318512156
    .word 106915679, 51369577, 26676064, 11345311
    .word 855952347, 411257829, 213564931, 90829013
    .word -78140656, 33973545, 61413098, -60560977
    .word -625583437, 271987569, 491664888, -484842924
    .word 131619706, -75380099, -7637510, -130648283
    .word 1053729419, -603482794, -61144864, -1045952338
    .word 53025163, -105652110, -5209716, -126336372
    .word 424512224, -845836386, -41708276, -1011431767
    .word -98467925, -6797791, 70657711, 3633928
    .word -788320780, -54422188, 565675999, 29092732
    .word -102778035, 109556694, -82332204, -128373945
    .word -822826933, 877095953, -659140398, -1027744299
    .word -1666775, 60678143, 15604219, -49464749
    .word -13343973, 485780939, 124925250, -396008035
    .word 10858468, 15085836, 18668997, -78088128
    .word 86931414, 120775146, 149461444, -625162905
    .word -41818375, -101201243, -71410868, 6229225
    .word -334792208, -810203352, -571705672, 49870326
    .word -133598876, 71001408, 41741428, 9514119
    .word -1069574384, 568427591, 334176181, 76168739
    .word 17556350, -18008862, -26605439, 80443134
    .word 140553744, -144176493, -212999517, 644016762
    .word 126813619, 75739539, 17083673, -66747065
    .word 1015252541, 606360421, 136769557, -534367901
    .word -55618382, 77795029, -133069268, -21510244
    .word -445273182, 622816394, -1065334414, -172208080
    .word 24292400, 68962429, -31706541, -41522456
    .word 194481642, 552103803, -253838244, -332423121
    .word 129033063, 5926701, -47474119, -106874234
    .word 1033021107, 47448360, -380071323, -855620544
    .word 51025514, -63335404, 116239270, -70258918
    .word 408503307, -507054608, 930595745, -562483317
    .word -94259382, -92533149, 77818794, 20856539
    .word -754627759, -740807773, 623006653, 166974607
    .word -72022934, 115891776, -118064278, 67861489
    .word -576605789, 927813756, -945206510, 543289827
    .word 91301243, -92226001, -64505224, 55540912
    .word 730945302, -738348788, -516420027, 444652968
    .word 106915679, 26676064, 53025163, -5209716
    .word 855952347, 213564931, 424512224, -41708276
    .word -127572623, -29247516, 115288331, -76299803
    .word -1021329024, -234151625, 922982657, -610845819
    .word 50385481, 64658589, 83523158, 101405307
    .word 403379290, 517647847, 668675014, 811837060
    .word -1666775, 15604219, -133598876, 41741428
    .word -13343973, 124925250, -1069574384, 334176181
    .word -98010531, -80352293, 45063799, 77978256
    .word -784658946, -643289501, 360774630, 624283284
    .word 95842375, 39232376, 14862254, 132748965
    .word 767300985, 314089053, 118985179, 1062770112
    .word -55618382, -133069268, 51025514, 116239270
    .word -445273182, -1065334414, 408503307, 930595745
    .word -87872672, -99892079, 95839050, 9693497
    .word -703496630, -799722363, 767274366, 77604815
    .word -55876804, 96282750, 123518227, 121183688
    .word -447342073, 770826567, 988870082, 970180082
    .word 91301243, -64505224, 50385481, 83523158
    .word 730945302, -516420027, 403379290, 668675014
    .word 46464384, -71299910, 12349704, 91532030
    .word 371987522, -570817357, 98870046, 732792951
    .word -99785705, -14274391, -89315462, 47959766
    .word -798870747, -114278828, -715047410, 383959347
    .word 95842375, 14862254, -55876804, 123518227
    .word 767300985, 118985179, -447342073, 988870082
    .word -48854145, -58438625, 7888119, -98588829
    .word -391119623, -467851663, 63151205, -789288721
    .word 128511027, 69947790, -75077752, -115907454
    .word 1028841758, 559992469, -601062245, -927939272
    .word -99785705, -89315462, 128511027, -75077752
    .word -798870747, -715047410, 1028841758, -601062245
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
.Lwntt_i3_pair1024:
    .word 97038672, -62593878, -113758564, -84774095
    .word 776878376, -501118052, -910735551, -678689845
    .word -5499644, 41027298, -43338041, -95735365
    .word -44029400, 328458953, -346958447, -766444278
    .word 1, 75077752, -128511027, 89315462
    .word 8, 601062245, -1028841758, 715047410
    .word 35278926, 75244718, -94222029, -34462063
    .word 282438271, 602398952, -754328716, -275898577
    .word 59108322, -35048037, 27414856, 53925781
    .word 473213166, -280589805, 219479599, 431722449
    .word 99785705, -123518227, 55876804, -14862254
    .word 798870747, -988870082, 447342073, -118985179
    .word -99418295, 79190588, 98343632, 6403842
    .word -795929313, 633989049, 787325708, 51268286
    .word -16202655, 93665125, -25438144, -75110185
    .word -129716247, 749870219, -203654312, -601321899
    .word -95842375, -83523158, -50385481, 64505224
    .word -767300985, -668675014, -403379290, 516420027
    .word -85389347, 113352564, -127314439, -12745962
    .word -683615468, 907485171, -1019262038, -102042434
    .word -57277906, -64187216, -99552006, 13587467
    .word -458559105, -513874099, -796999785, 108779408
    .word -91301243, -116239270, -51025514, 133069268
    .word -730945302, -930595745, -408503307, 1065334414
    .word 12312803, -103812659, -26829696, -109351640
    .word 98574622, -831109992, -214794888, -875454319
    .word -52269064, 111404449, -128125090, 75461147
    .word -418458999, 891888828, -1025751999, 604131653
    .word 55618382, -41741428, 133598876, -15604219
    .word 445273182, -334176181, 1069574384, -124925250
    .word 86634906, 91746234, -66998271, -108463448
    .word 693587244, 734507839, -536379022, -868343575
    .word -57018743, 131808521, 34499657, -15858034
    .word -456484281, 1055241046, 276199550, -126957258
    .word 1666775, 5209716, -53025163, -26676064
    .word 13343973, 41708276, -424512224, -213564931
    .word -32556183, -90933084, -66438212, 29902942
    .word -260640362, -727997871, -531895266, 239398876
    .word -15351078, 98114704, -43541, -80749528
    .word -122898637, 785492941, -348583, -646469710
    .word -106915679, -20856539, -77818794, 92533149
    .word -855952347, -166974607, -623006653, 740807773
    .word -110862659, -37550489, 24254875, 96700212
    .word -887551331, -300624095, 194181222, 774168711
    .word 66452931, 12832844, 36236467, -23268059
    .word 532013104, 102737999, 290104214, -186280908
    .word 94259382, 41522456, 31706541, -68962429
    .word 754627759, 332423121, 253838244, -552103803
    .word 100430381, -127057016, -48344586, -124843400
    .word 804031936, -1017201145, -387040163, -999479237
    .word 42301860, -11845398, -104744152, -67439471
    .word 338662923, -94832641, -838567398, -539911209
    .word -24292400, -80443134, 26605439, 18008862
    .word -194481642, -644016762, 212999517, 144176493
    .word 63697843, -91924796, -94930584, 116106146
    .word 509956245, -735937382, -760001311, 929529973
    .word -81800643, -57753271, -5562534, 11966813
    .word -654884794, -462364812, -44532889, 95804673
    .word -17556350, 78088128, -18668997, -15085836
    .word -140553744, 625162905, -149461444, -120775146
    .word 44308176, -20117994, 64681530, 31577558
    .word 354725215, -161061917, 517831509, 252805623
    .word 125297626, 71892984, 81075982, 77017547
    .word 1003115708, 575565427, 649083256, 616591979
    .word -10858468, -3633928, -70657711, 6797791
    .word -86931414, -29092732, -565675999, 54422188
    .word 52600115, -131960896, -50507049, -106170814
    .word 421109348, -1056460939, -404352547, -849989059
    .word -100492264, 132903394, -91317750, 133625657
    .word -804527362, 1064006450, -731077454, 1069788789
    .word 98467925, 60560977, -61413098, -33973545
    .word 788320780, 484842924, -491664888, -271987569
    .word 107426162, 65408572, -29814365, 3470142
    .word 860039204, 523652108, -238689741, 27781484
    .word 107029695, -76740011, 47679283, 120524207
    .word 856865144, -614370064, 381713838, 964900367
    .word 78140656, 17930061, 56561842, 54260458
    .word 625583437, 143545623, 452826394, 434401828
    .word 22044985, -8715503, 34096222, -133971750
    .word 176489144, -69775129, 272969704, -1072559562
    .word 43452138, 76781005, -120481193, 112526704
    .word 347871892, 614698256, -964556002, 900873448
    .word -115469997, -74805955, 34072545, -10959597
    .word -924437050, -598886275, 272780149, -87741039
    .word -13877816, -46857993, 104921786, -37209386
    .word -111103903, -375138702, 839989512, -297893270
    .word -9859588, -46827483, -19641890, 93472523
    .word -78934517, -374894443, -157250293, 748328273
    .word -40994991, -51242278, 30203570, 15406360
    .word -328200308, -410238690, 241805663, 123341217
    .word -124134020, 43748940, 8558863, -31196217
    .word -993800037, 350248048, 68521090, -249752659
    .word -122924276, 19571003, -980502, -54917588
    .word -984114992, 156682781, -7849765, -439662721
    .word -11380972, -107131780, 28640274, -20887735
    .word -91114510, -857682422, 229290128, -167224358
    .word 82516328, -116561687, 29704068, 15619360
    .word 660614470, -933176972, 237806718, 125046466
    .word -25705038, 102600562, 119677804, -37896809
    .word -205791029, 821406109, 958124180, -303396685
    .word 58259282, 24694287, 6031393, 38511921
    .word 466415867, 197699094, 48286510, 308321188
    .word -71349850, -45665805, 69389939, 13941123
    .word -571217170, -365594208, 555526390, 111610730
    .word 93821898, 97738840, 36848840, -109773607
    .word 751125322, 782483825, 295006788, -878832529
    .word 55250148, 82539638, 101852312, 28076412
    .word 442325151, 660801087, 815415721, 224775926
    .word 126333976, -81841353, -60612852, -107400948
    .word 1011412585, -655210712, -485258228, -859837344
    .word 28286454, 107229195, -69645056, -129886028
    .word 226457494, 858462313, -557568822, -1039849829
    .word -57136779, -36181002, 5320944, -116672775
    .word -457429261, -289660168, 42598752, -934066327
    .word -37123271, 78695900, 3384973, 26216157
    .word -297203845, 630028644, 27099632, 209882978
    .word 126060734, 94514209, -85031014, 12165284
    .word 1009225047, 756667869, -680746703, 97393605
    .word 128837141, 47518942, 24684128, -105803468
    .word 1031452583, 380430170, 197617763, -847048137
    .word -28093129, 100825291, 71931066, -69759934
    .word -224909760, 807193531, 575870306, -558488519
    .word -38328629, -107890623, -93361962, 124173844
    .word -306853777, -863757616, -747443137, 994118863
    .word 63557131, -116740992, 34172914, 102184783
    .word 508829724, -934612463, 273583690, 818077439
    .word 30077720, 27778375, -74465664, -56803721
    .word 240798125, 222389882, -596161952, -454762845
    .word 585564, 97625831, 90854122, 91583344
    .word 4687946, 781579091, 727365712, 733203764
    .word -30970940, -89970380, -80515247, 77603679
    .word -247949122, -720290594, -644594088, 621284472
    .word -91794628, -15759166, 90942865, -88368937
    .word -734895275, -126165734, 728076176, -707469660
    .word 27445383, 22116880, 49606793, -21282165
    .word 219723994, 177064725, 397145220, -170382111
    .word -50295188, 127774632, 6906737, 112014760
    .word -402656417, 1022946280, 55294395, 896774894
    .word -132379192, -39406381, 38441816, 31020780
    .word -1059809760, -315482113, 307759937, 248348135
    .word -88392748, -95249025, 96169332, 70256065
    .word -707660287, -762550706, 769918558, 562460476
    .word 24936990, -131576370, 35371113, -280303
    .word 199642142, -1053382476, 283176307, -2244068
    .word 112141266, 33186510, 9866110, 98165989
    .word 897787684, 265686674, 78986731, 785903522
    .word -61704715, -78889550, -59684300, -19036308
    .word -493999534, -631578980, -477824367, -152402086
    .word -108459410, -36869878, -123690118, 105272011
    .word -868311247, -295175216, -990246218, 842793365
    .word -127397840, -18676754, -47829542, -46666921
    .word -1019929735, -149523546, -382916791, -373609006
    .word -107770173, -67901565, 103085907, -96711695
    .word -862793309, -543610670, 825291715, -774260643
    .word -131613045, 30601498, -83180857, -20204272
    .word -1053676091, 244991420, -665934599, -161752647
    .word -98356362, 73615087, 80625374, 37274305
    .word -787427622, 589352348, 645475750, 298413003
    .word -64555925, 128891486, -116535599, -33180757
    .word -516825933, 1031887661, -932968115, -265640616
    .word -94983846, -110396805, -99947178, -119788763
    .word -760427719, -883821767, -800163478, -959012502
    .word 83948098, 28946818, 66336848, -11483998
    .word 672077025, 231744278, 531083759, -91939322
    .word -36061862, -40405623, 76035470, -38993733
    .word -288706350, -323481908, 608729605, -312178509
    .word 47827327, 109222062, -30119358, 42574134
    .word 382899058, 874416935, -241131473, 340842711
    .word 133993910, -132159568, -115738034, 4360185
    .word 1072736972, -1058051480, -926582918, 34907047
    .word -115167484, -67114877, -130398858, -37591082
    .word -922015173, -537312553, -1043955476, -300949077
    .word -62861847, 123491764, 6726563, 70042133
    .word -503263375, 988658223, 53851946, 560747766
    .word 124710899, 98039198, 120661058, 58342726
    .word 998418452, 784888451, 965995977, 467083909
    .word -97613887, -72923235, -85385663, 80165492
    .word -781483469, -583813476, -683585975, 641793998
    .word -6729992, -2358701, -45387332, 68405061
    .word -53879398, -18883439, -363364791, 547641591
    .word -78652139, 94313780, 61866563, -83639122
    .word -629678300, 755063262, 495295267, -669603406
    .word -95129390, 77129567, 19257820, -18189112
    .word -761592924, 617488796, 154175481, -145619550
    .word -115262638, -73547249, 36239908, 70834905
    .word -922776963, -588809247, 290131762, 567094590
    .word 23830296, 129742433, 95423737, -96732490
    .word 190782100, 1038700227, 763949426, -774427124
    .word -117735411, -97309600, -58289853, 484378
    .word -942573646, -779047388, -466660615, 3877864
    .word 14673942, 119221994, 11321651, -10584665
    .word 117477579, 954475027, 90639594, -84739385
    .word 34235259, 37139826, 56718173, -110026879
    .word 274082815, 297336383, 454077959, -880860190
    .word 93180214, 65882779, 78392570, 129540432
    .word 745988087, 527448545, 627600226, 1037083034
    .word 25903813, -7888119, 48854145, -12349704
    .word 207382395, -63151205, 391119623, -98870046
    .word -24768474, -69647437, -87758381, 13006656
    .word -198293025, -557587883, -702581632, 104129514
    .word -98256752, 78569369, 76391974, 42015180
    .word -786630158, 629015654, 611583727, 336367802
    .word -46464384, -95839050, 87872672, -45063799
    .word -371987522, -767274366, 703496630, -360774630
    .word 63876970, 107436413, -65381544, 14963606
    .word 511390312, 860121272, -523435726, 119796589
    .word -5099394, 90556248, 101601885, -73535037
    .word -40825053, 724980973, 813410837, -588711479
    .word 98010531, -115288331, 127572623, 118064278
    .word 784658946, -922982657, 1021329024, 945206510
    .word -28881771, -23505353, 37533448, 107705547
    .word -231223520, -188180651, 300487667, 862275923
    .word -70719584, 45361450, 81435277, -108560169
    .word -566171346, 363157583, 651959723, -869117910
    .word 72022934, 47474119, -129033063, -17083673
    .word 576605789, 380071323, -1033021107, -136769557
    .word 2637686, 94652902, -86733962, 6944089
    .word 21116954, 757778227, -694380273, 55593430
    .word 57040589, 75935852, 101747749, 93160447
    .word 456659177, 607932076, 814578604, 745829835
    .word -126813619, 71410868, 41818375, 82332204
    .word -1015252541, 571705672, 334792208, 659140398
    .word 87284684, -20958831, 9789702, 15259341
    .word 698789278, -167793543, 78375019, 122164203
    .word -48751130, -86218546, 16238767, -42686073
    .word -390294899, -690253923, 130005354, -341738880
    .word 102778035, 7637510, -131619706, -65090038
    .word 822826933, 61144864, -1053729419, -521101969
    .word -112247942, -107004759, 71414980, 52217418
    .word -898641718, -856665509, 571738592, 418045528
    .word -125067324, 125758738, 67397431, -108873432
    .word -1001271942, 1006807308, 539574642, -871625851
    .word -21397169, 3270428, -71697029, -44036641
    .word -171302817, 26182601, -573996638, -352551343
    .word 18619400, 55107593, 75521710, 103678378
    .word 149064377, 441183875, 604616512, 830034957
    .word -112643475, -91847453, -7049442, 20075930
    .word -901808301, -735318184, -56436871, 160725158
    .word 20183790, -102450150, 45426582, 129604674
    .word 161588670, -820201931, 363679021, 1037597347
    .word -119265351, 82636144, -78982500, -112402364
    .word -954822137, 661573701, -632323125, -899877999
    .word -86507162, -126168409, -80696236, 2276727
    .word -692564543, -1010087078, -646043062, 18227166
    .word 20769484, 91913168, -2752907, -12287829
    .word 166277657, 735844290, -22039398, -98374683
    .word 5810876, -33911735, 87873266, 101904076
    .word 46521081, -271492726, 703501385, 815830137
    .word 5720744, 93896340, 41373725, -49794540
    .word 45799496, 751721294, 331232401, -398648297
    .word 29053634, -43194919, -42922025, -126393206
    .word 232599432, -345812631, -343627879, -1011886772
    .word 23471955, 108386628, -57706391, 21516793
    .word 187913271, 867728564, -461989497, 172260511
    .word -110619999, -119274744, -122830036, -84373015
    .word -885608628, -954897336, -983360519, -675478853
    .word 69000614, -68565592, 48380745, 95584845
    .word 552409507, -548926780, 387329647, 765239235
    .word 95042844, -75407398, 119495764, 105278220
    .word 760900049, -603701346, 956666792, 842843074
    .word -9752095, 35066987, 79142832, -69380477
    .word -78073943, 280741516, 633606721, -555450638
    .word -33713482, -82259678, 5867666, 96904491
    .word -269905540, -658559765, 46975734, 775804141
    .word -22556783, 95268410, 1227234, 116210630
    .word -180586529, 762705900, 9825068, 930366457
    .word -126264936, -37116704, -18907144, 15977895
    .word -1010859860, -297151271, -151368017, 127916849
    .word 124852217, 38984848, 111305820, -34714216
    .word 999549824, 312107377, 891099217, -277917280
    .word 71177260, 26821818, 75471024, -82503117
    .word 569835438, 214731817, 604210727, -660508705
    .word -96011285, -80588484, 61450695, -31792743
    .word -768653256, -645180414, 491965885, -254528365
    .word -44441293, 121480377, 17186069, 62895071
    .word -355790932, 972555333, 137589325, 503529362
    .word -5652460, -124785998, -13038245, -4152526
    .word -45252824, -999019684, -104382412, -33244557
    .word 54807462, 15294348, 79164262, -64382997
    .word 438781067, 122444465, 633778287, -515441495
    .word -93316167, -99328078, 88719717, 123058121
    .word -747076508, -795207048, 710277956, 985186537
    .word 29358517, -105518208, -6872469, 16910793
    .word 235040284, -844764385, -55020050, 135385503
    .word -106655878, -99568192, -1953071, 129461883
    .word -853872416, -797129368, -15636020, 1036454182
    .word 18935704, 15249499, -24210948, 111572117
    .word 151596664, 122085410, -193829548, 893231155
    .word -26409983, -41765578, 104612656, 32268467
    .word -211434723, -334369522, 837514659, 258336947
    .word 50151760, 27322786, 69004617, 90309435
    .word 401508152, 218742499, 552441554, 723005022
    .word 31038762, 35195957, 90562610, 105971967
    .word 248492096, 281774032, 725031907, 848397117
    .word -79677753, 2214901, -87679225, -58155716
    .word -637889226, 17732195, -701947919, -465586732
    .word 40164784, -30811644, 100852046, 66529547
    .word 321553784, -246673820, 807407728, 532626481
    .word 50219428, -13473107, -8764521, -58211006
    .word 402049893, -107863857, -70167560, -466029376
    .word 86714687, 38253382, -62364129, 96156007
    .word 694225960, 306251360, -499278713, 769811880
    .word 62993514, 79405743, 817472, 16648622
    .word 504317483, 635711551, 6544569, 133286598
    .word -14466423, 91967676, 83472765, -102044759
    .word -115816210, 736280673, 668271574, -816956426
    .word 122724057, 58156655, 113650774, -87061541
    .word 982512066, 465594250, 909872599, -697002826
    .word 106715197, 115654450, -30485988, 24338288
    .word 854347315, 925913756, -244066663, 194849015
    .word -98853020, -3127952, 20670559, 22547680
    .word -791403799, -25041957, 165485677, 180513651
    .word 99907324, -60528310, -92817699, 118541275
    .word 799844413, -484581396, -743085842, 949025283
    .word -115912642, -11449646, 49379162, 90482850
    .word -927980806, -91664305, 395322838, 724393359
    .word 38583562, -24918968, -82170291, -86877441
    .word 308894736, -199497860, -657844145, -695528946
    .word -121940075, -97758614, 110120469, -43904075
    .word -976235613, -782642133, 881609459, -351490038
    .word -78610772, 68537523, 133839825, -121403889
    .word -629347121, 548702063, 1071503389, -971942981
    .word -57796382, -95047625, 105590735, -101426189
    .word -462709953, -760938325, 845345026, -812004239
    .word 79807562, 43202126, -66512124, 90522256
    .word 638928459, 345870330, -532486995, 724708838
    .word 133924718, 72629515, 86234165, -1706642
    .word 1072183030, 581461993, 690378966, -13663143
    .word 17796552, 50279506, 71465614, 24546140
    .word 142476769, 402530869, 572143961, 196513050
    .word 67639629, -92071635, -74599440, 122535269
    .word 541513646, -737112955, -597232944, 981000655
    .word -58153267, -120871558, -108182384, 40122672
    .word -465567126, -967681211, -866093415, 321216641
    .word -13820366, 41082266, -76555294, 40908242
    .word -110643966, 328899020, -612891245, 327505807
    .word -25923073, 75787358, 86019558, 40497097
    .word -207536588, 606743254, 688660852, 324214236
    .word 16820761, -110365864, -91177691, -67654886
    .word 134664719, -883574058, -729956161, -541635792
    .word -29412250, -101925636, 36733967, 37154006
    .word -235470463, -816002743, 294087131, 297449906
    .word 33666152, -17970766, 12290221, -51250345
    .word 269526622, -143871502, 98393833, -410303274
    .word -77461435, -6777594, 16755439, -107324178
    .word -620145686, -54260493, 134141760, -859222734
    .word 120743649, 58729809, -117587162, 108804838
    .word 966657189, 470182842, -941386785, 871076696
    .word 105139169, 61299228, 46539289, -29290216
    .word 841729850, 490753261, 372587202, -234493475
    .word -109217568, -118670372, -14935196, 59539587
    .word -874380956, -950058816, -119569143, 476665815
    .word 126188716, -67984579, -71559708, -52215564
    .word 1010249653, -544275269, -572897264, -418030685
    .word -100855524, -29664512, 81223956, -93628166
    .word -807435572, -237490038, 650267916, -749574330
    .word -52887575, 127384893, -107008878, 113763174
    .word -423410714, 1019826083, -856698486, 910772458
    .word -76918016, 101214325, 4860571, 30293624
    .word -615795148, 810308084, 38913069, 242526623
    .word 74612000, -57146552, -125304891, 130439566
    .word 597333498, -457507503, -1003173871, 1044281379
    .word 86349827, 45042584, -111460120, -70233849
    .word 691304940, 360604785, -892334522, -562282618
    .word 107095923, -46505174, -34404097, 129076844
    .word 857395356, -372314082, -275434509, 1033371612
    .word 76874604, 49296797, -6329950, 120770594
    .word 615447597, 394663435, -50676717, 966872907
    .word -31247621, 97064900, 7233917, -115869617
    .word -250164193, 777088354, 57913753, -927636354
    .word -2711661, 95398307, 131129081, -130001433
    .word -21709188, 763745837, 1049801542, -1040773746
    .word 84262051, -28641709, -567673, 116330913
    .word 674590490, -229301617, -4544713, 931329427
    .word 78316945, -130799545, -41534969, -58153010
    .word 626994782, -1047163321, -332523298, -465565068
    .word 129606198, -98724991, 55467790, 116914738
    .word 1037609548, -790378816, 444067563, 936003450
    .word 53289967, 74975200, 125184188, 25787565
    .word 426632209, 600241228, 1002207539, 206451729
    .word -107168119, -126397248, 35543525, -17134751
    .word -857973347, -1011919132, 284556614, -137178480
    .word -30300792, 90947684, 81339244, 107305044
    .word -242584009, 728114756, 651190896, 859069550
.Lwntt_bottom3:
    .word -25903813, -207382395
    .word 25903813, 207382395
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
.Lwntt_f4_pair1024:
    .word 1, -85593204, -115507027, -71412591
    .word 8, -685373107, -924902987, -571824247
    .word 78522975, 53902971, -24646562, -70109473
    .word 628759444, 431618925, -197353177, -561389750
    .word 1, -115507027, 131751217, -79883552
    .word 8, -924902987, 1054975591, -639654034
    .word 131751217, 8656448, -79883552, 78687427
    .word 1054975591, 69315044, -639654034, 630076266
    .word 36405869, 44569936, 30319740, -73625851
    .word 291513840, 356886226, 242780191, -589546552
    .word 16565808, 13307025, 63844756, 78238903
    .word 132647906, 106553752, 511226088, 626484786
    .word 16565808, -46391650, 13307025, 10113020
    .word 132647906, -371473293, 106553752, 80978298
    .word 62925155, 89983764, -96567175, 87611440
    .word 503862538, 720529774, -773245324, 701533791
    .word 82668523, -118524314, 107681526, 105328238
    .word 661954219, -949063402, 862241611, 843398055
    .word 63844756, 24544084, 78238903, 72240245
    .word 511226088, 196532602, 626484786, 578451546
    .word -17960386, 38919408, -36885620, 51565507
    .word -143814754, 311640578, -295355365, 412902078
    .word -115993760, 70962504, -101968852, 103400061
    .word -928800419, 568220251, -816498340, 827958504
    .word 82668523, 110570302, -118524314, 21405473
    .word 661954219, 885372996, -949063402, 171400705
    .word -114752088, -93651967, -88674071, -112110167
    .word -918857940, -749902289, -710042629, -897703204
    .word 11122066, -123172019, -131191855, -45469558
    .word 89058063, -986279114, -1050496594, -364089797
    .word 107681526, 106476961, 105328238, 85261681
    .word 862241611, 852596260, 843398055, 682718493
    .word 2821427, -77652397, 88487476, -125014894
    .word 22592100, -621788438, 708548501, -1001035624
    .word -43729975, 53265412, -2571307, 29028609
    .word -350160380, 426513779, -20589306, 232441678
    .word -115993760, 109828264, 70962504, -120557731
    .word -928800419, 879431252, 568220251, -965345645
    .word -34117767, 36784900, -61868692, -86544332
    .word -273192250, 294548866, -495403089, -692989104
    .word 107684629, -11541351, -13065637, -419324
    .word 862266457, -92415416, -104620879, -3357666
    .word -101968852, -40077087, 103400061, 88641232
    .word -816498340, -320910497, 827958504, 709779676
    .word -77856053, 132305391, 119372554, -90563684
    .word -623419179, 1059413046, 955855540, -725173385
    .word 77501245, 93885298, -70786149, -59531795
    .word 620578114, 751770648, -566808118, -476690782
    .word 11122066, 125553555, -123172019, 37679162
    .word 89058063, 1005348861, -986279114, 301709518
    .word -46258996, 79625498, 22912063, -105524324
    .word -370411088, 637587711, 183464470, -844968180
    .word -115318, 129848384, -72317259, -36452717
    .word -923389, 1039738978, -579068223, -291888967
    .word -131191855, -101534159, -45469558, -53994704
    .word -1050496594, -813017609, -364089797, -432353462
    .word -35690094, 2409341, -89158899, 73412844
    .word -285782393, 19292391, -713924807, 587840934
    .word -20635213, 41937284, -106010364, 83970320
    .word -165232979, 335805710, -848860063, 672378138
    .word -43729975, -30521509, 53265412, -10263692
    .word -350160380, -244395822, 426513779, -82184778
    .word 84887516, -7486355, 26914169, -112817485
    .word 679722430, -59945722, 215510657, -903366934
    .word -97765752, -32876056, 101135226, 69627446
    .word -782842727, -263249459, 809823220, 557530000
    .word -2571307, 16220639, 29028609, 109763871
    .word -20589306, 129884024, 232441678, 878915636
    .word -61891875, -114864103, 115616040, -112786734
    .word -495588723, -919754881, 925775890, -903120700
    .word -60911892, 18188289, 66809971, 93883919
    .word -487741675, 145639649, 534969545, 751759606
    .word 107684629, 18564979, -11541351, 16681530
    .word 862266457, 148655930, -92415416, 133574531
    .word -124821721, 101085385, 44269235, 95324351
    .word -999488824, 809424127, 354478413, 763293621
    .word -91275934, 88154528, -66662577, 81723397
    .word -730876607, 705882476, -533789313, 654386282
    .word -13065637, -116372989, -419324, -6096020
    .word -104620879, -931837031, -3357666, -48812849
    .word 25431303, -48587344, -114299119, -49938141
    .word 203636858, -389054941, -915230867, -399871220
    .word 82384359, -112150625, -99824256, 22665292
    .word 659678824, -898027165, -799325850, 181488493
    .word 77501245, 24500252, 93885298, 91147743
    .word 620578114, 196181625, 751770648, 729850139
    .word -63199504, -101739191, 39320078, 91571575
    .word -506059341, -814659368, 314848876, 733243902
    .word 11493169, -99951593, 13409820, 81459572
    .word 92029607, -800345479, 107376866, 652273748
    .word -70786149, 119972259, -59531795, -7427295
    .word -566808118, 960657577, -476690782, -59472809
    .word 6120222, -107004825, 83833822, 61184485
    .word 49006643, -856823042, 671285153, 489924417
    .word 133081615, -114916571, 27322793, -32327996
    .word 1065628528, -920175010, 218782645, -258860961
    .word -115318, -16509516, 129848384, 124332856
    .word -923389, -132197158, 1039738978, 995574320
    .word 44498458, 117987288, -82172090, 37601652
    .word 356313878, 944763257, -657979115, 301088870
    .word -111243726, -20593511, 123045147, 49108228
    .word -890765325, -164899057, 985263208, 393225832
    .word -72317259, -42218230, -36452717, 121691209
    .word -579068223, -338055338, -291888967, 974421778
    .word -10484504, -128526340, -22697531, 36457992
    .word -83952893, -1029152934, -181746641, 291931206
    .word -35688747, -127100008, 12197401, -32161878
    .word -285771607, -1017731822, 97668626, -257530800
    .word -20635213, -55781056, 41937284, -124437804
    .word -165232979, -446657373, 335805710, -996414673
    .word 5607439, 48059372, -107301881, 66227464
    .word 44900620, 384827294, -859201667, 530305219
    .word -7493350, 71469016, 53361571, 33520655
    .word -60001733, 572276060, 427283756, 268410977
    .word -106010364, 99383426, 83970320, -92204696
    .word -848860063, 795795978, 672378138, -738313511
    .word -73237183, 46287551, 87332740, -129174342
    .word -586434359, 370639737, 699302148, -1034341700
    .word 81207529, 74509335, -106810059, 44106951
    .word 650255556, 596620901, -855263486, 353178952
    .word -97765752, 64868132, -32876056, -18364226
    .word -782842727, 519420598, -263249459, -147048434
    .word -34745390, 26622013, -88437335, -32295476
    .word -278217835, 213171267, -708147005, -258600563
    .word 117118853, -73395119, 5579678, 7257334
    .word 937809411, -587699004, 44678328, 58111875
    .word 101135226, 86898850, 69627446, -104047841
    .word 809823220, 695827847, 557530000, -833145492
    .word -47216325, 133324113, -117165912, -69615943
    .word -378076738, 1067570290, -938186228, -557437892
    .word -47684634, 74015319, 27189077, 60644106
    .word -381826643, 592665151, 217711936, 485597424
    .word -60911892, 82692873, 18188289, 58910372
    .word -487741675, 662149197, 145639649, 471714842
    .word 49799916, -4660751, -76685235, -23916885
    .word 398764406, -37320176, -614044052, -191510412
    .word 24219832, -38996092, -11829858, 125592923
    .word 193936209, -312254612, -94725588, 1005664093
    .word 66809971, -103529735, 93883919, 120709379
    .word 534969545, -828996846, 751759606, 966559940
    .word 17833385, 118782992, 104775141, 47920635
    .word 142797815, 951134722, 838969224, 383716381
    .word -86647139, -108363283, -117282818, -105135269
    .word -693812314, -867700664, -939122333, -841852888
    .word -91275934, -95873248, 88154528, 123867278
    .word -730876607, -767688821, 705882476, 991846283
    .word -66362299, 25667522, 31613810, 14683354
    .word -531384887, 205528342, 253142238, 117574474
    .word 86218267, -17265437, 60227130, 31005348
    .word 690378194, -138250067, 482258559, 248270081
    .word -66662577, 90355936, 81723397, 1080623
    .word -533789313, 723509878, 654386282, 8652906
    .word 71169730, 4140654, 37500993, 121820807
    .word 569879578, 33155587, 300282860, 975459512
    .word -84163616, 83591797, 75072247, 48127391
    .word -673925923, 669347179, 601128323, 385371945
    .word 82384359, -42208566, -112150625, 67301195
    .word 659678824, -337977955, -898027165, 538902938
    .word 133560109, 8851247, 71222639, 4533760
    .word 1069459988, 70874864, 570303238, 36303317
    .word 10931566, 73591419, 62953087, -116790429
    .word 87532666, 589270843, 504086199, -935179611
    .word -99824256, 91488373, 22665292, -946669
    .word -799325850, 732577676, 181488493, -7580292
    .word -85165011, 9494924, -96093759, -55143997
    .word -681944424, 76028998, -769454526, -441556231
    .word -41989376, -5981044, -25830357, -107771813
    .word -336222828, -47892198, -206832216, -862964568
    .word 11493169, 82102829, -99951593, 44020041
    .word 92029607, 657424520, -800345479, 352483035
    .word -86195106, -99247325, -48759335, -54207982
    .word -690192736, -794706172, -390432130, -434061249
    .word 121250666, -20314781, -50224501, 118802125
    .word 970894205, -162667174, -402164199, 951287927
    .word 13409820, -43902681, 81459572, 55638523
    .word 107376866, -351543294, 652273748, 445516064
    .word -32662659, -23814332, 26766383, -70819843
    .word -261540719, -190689236, 214327286, -567077917
    .word -64923676, 106740280, 15766141, -42476736
    .word -519865357, 854704742, 126244708, -340125281
    .word 133081615, 58397759, -114916571, -84822450
    .word 1065628528, 467610180, -920175010, -679201425
    .word -14613703, 133542776, -29547625, 118433525
    .word -117016756, 1069321197, -236597611, 948336424
    .word -55082018, -53502040, -85423795, -76487423
    .word -441059945, -428408538, -684016593, -612460106
    .word 27322793, -127253920, -32327996, -97087408
    .word 218782645, -1018964246, -258860961, -777411002
    .word 103521908, -93739317, -114677637, 130297143
    .word 828934173, -750601730, -918261786, 1043332339
    .word 31234073, -61862721, 13586414, -62681737
    .word 250101558, -495355277, 108790913, -501913410
    .word -111243726, -34292915, -20593511, -126896891
    .word -890765325, -274594718, -164899057, -1016105396
    .word 68482754, 9820317, -25489481, -56284240
    .word 548364072, 78634528, -204102709, -450686534
    .word 78522975, -24646562, 36405869, 30319740
    .word 628759444, -197353177, 291513840, 242780191
    .word 123045147, 74277499, 49108228, 107245760
    .word 985263208, 594764513, 393225832, 858752288
    .word 52878196, -103128585, -97562862, -121031284
    .word 423413213, -825784705, -781218120, -969137540
    .word 62925155, -96567175, -17960386, -36885620
    .word 503862538, -773245324, -143814754, -295355365
    .word -35688747, 29933263, -127100008, -107435707
    .word -285771607, 239685542, -1017731822, -860273256
    .word -33291135, 29428209, 102072972, 19307917
    .word -266573134, 235641407, 817332063, 154604880
    .word -114752088, -88674071, 2821427, 88487476
    .word -918857940, -710042629, 22592100, 708548501
    .word 12197401, 120592130, -32161878, -55783631
    .word 97668626, 965621089, -257530800, -446677992
    .word 3720967, -8266827, 22590424, 66430285
    .word 29795014, -66195219, 180889000, 531929274
    .word -34117767, -61868692, -77856053, 119372554
    .word -273192250, -495403089, -623419179, 955855540
    .word -7493350, -116217252, 71469016, 99966356
    .word -60001733, -930589993, 572276060, 800463691
    .word 14810840, -29833575, -33010289, -100620871
    .word 118595297, -238887307, -264324307, -805704610
    .word -46258996, 22912063, -35690094, -89158899
    .word -370411088, 183464470, -285782393, -713924807
    .word 53361571, -93555895, 33520655, 50074355
    .word 427283756, -749133009, 268410977, 400961930
    .word 104937856, 108886682, -58294844, -19075124
    .word 840272137, 871891693, -466786106, -152740830
    .word 84887516, 26914169, -61891875, 115616040
    .word 679722430, 215510657, -495588723, 925775890
    .word 81207529, 44327615, 74509335, 86936411
    .word 650255556, 354945881, 596620901, 696128610
    .word -80731427, 16331030, -99139148, -15499518
    .word -646443250, 130767961, -793839963, -124109769
    .word -124821721, 44269235, 25431303, -114299119
    .word -999488824, 354478413, 203636858, -915230867
    .word -106810059, 109429078, 44106951, -114324131
    .word -855263486, 876234838, 353178952, -915431147
    .word -31694834, -28297181, 22519406, -63080245
    .word -253791024, -226584892, 180320336, -505104395
    .word -63199504, 39320078, 6120222, 83833822
    .word -506059341, 314848876, 49006643, 671285153
    .word 117118853, 59143736, -73395119, -75312487
    .word 937809411, 473583465, -587699004, -603052004
    .word -25407813, 82383793, 129399438, 94730286
    .word -203448766, 659674291, 1036144118, 758536746
    .word 44498458, -82172090, -10484504, -22697531
    .word 356313878, -657979115, -83952893, -181746641
    .word 5579678, 40280196, 7257334, 92925991
    .word 44678328, 322536858, 58111875, 744089159
    .word -9816546, -114277312, 19353351, -87303069
    .word -78604332, -915056252, 154968685, -699064562
    .word 5607439, -107301881, -73237183, 87332740
    .word 44900620, -859201667, -586434359, 699302148
    .word -47684634, 32603135, 74015319, 102436473
    .word -381826643, 261064090, 592665151, 820242736
    .word -18540649, 21885236, 57186423, -122416227
    .word -148461112, 175242326, 457910612, -980227237
    .word -34745390, -88437335, -47216325, -117165912
    .word -278217835, -708147005, -378076738, -938186228
    .word 27189077, 58292669, 60644106, 14769063
    .word 217711936, 466768690, 485597424, 118260775
    .word -47965642, 82887019, 10010019, 49540479
    .word -384076767, 663703788, 80153534, 396687008
    .word 49799916, -76685235, 17833385, 104775141
    .word 398764406, -614044052, 142797815, 838969224
    .word 24219832, -33161431, -38996092, -8503222
    .word 193936209, -265534551, -312254612, -68088112
    .word -67506203, 7704875, -36193772, -77579097
    .word -540544505, 61695484, -289815509, -621201501
    .word -66362299, 31613810, 71169730, 37500993
    .word -531384887, 253142238, 569879578, 300282860
    .word -11829858, -115732408, 125592923, 47115714
    .word -94725588, -926707687, 1005664093, 377271113
    .word -131783803, -41359704, -50532021, -109997970
    .word -1055236518, -331180836, -404626613, -880790144
    .word 133560109, 71222639, -85165011, -96093759
    .word 1069459988, 570303238, -681944424, -769454526
    .word -86647139, -69480692, -108363283, -127529581
    .word -693812314, -556354892, -867700664, -1021171555
    .word -81053394, 102938366, 22919365, 43083775
    .word -649021346, 824261559, 183522940, 344986043
    .word -86195106, -48759335, -32662659, 26766383
    .word -690192736, -390432130, -261540719, 214327286
    .word -117282818, 131895811, -105135269, 78624782
    .word -939122333, 1056133403, -841852888, 629574646
    .word -11404183, -91559173, -38215504, -9972352
    .word -91317067, -733144595, -306004186, -79851922
    .word -14613703, -29547625, 103521908, -114677637
    .word -117016756, -236597611, 828934173, -918261786
    .word 86218267, 133289705, -17265437, -6950770
    .word 690378194, 1067294774, -138250067, -55657115
    .word 87781787, 105774625, 36890838, 127131223
    .word 702897816, 846972423, 295397147, 1017981770
    .word 68482754, -25489481, 52878196, -97562862
    .word 548364072, -204102709, 423413213, -781218120
    .word 60227130, -90086896, 31005348, -66864222
    .word 482258559, -721355586, 248270081, -535403951
    .word 21334361, -21758738, -71858731, -42602962
    .word 170831288, -174229415, -575396637, -341136014
    .word -33291135, 102072972, 3720967, 22590424
    .word -266573134, 817332063, 29795014, 180889000
    .word -84163616, 25567453, 83591797, -20382786
    .word -673925923, 204727056, 669347179, -163211712
    .word -68406625, 70220376, -5183766, -39508112
    .word -547754482, 562277787, -41508130, -316354526
    .word 14810840, -33010289, 104937856, -58294844
    .word 118595297, -264324307, 840272137, -466786106
    .word 75072247, -2888799, 48127391, 58687416
    .word 601128323, -23131569, 385371945, 469929560
    .word 9042694, -100416849, 112201826, -37100522
    .word 72407843, -804070938, 898437148, -297076156
    .word -80731427, -99139148, -31694834, 22519406
    .word -646443250, -793839963, -253791024, 180320336
    .word 10931566, -34472348, 73591419, -54305360
    .word 87532666, -276031497, 589270843, -434840987
    .word -124456624, 10768734, -4052316, -97828424
    .word -996565371, 86228817, -32448235, -783344562
    .word -25407813, 129399438, -9816546, 19353351
    .word -203448766, 1036144118, -78604332, 154968685
    .word 62953087, -56431306, -116790429, -82103783
    .word 504086199, -451864140, -935179611, -657432159
    .word 31829826, 47218664, 1875390, 13254638
    .word 254871949, 378095467, 15016868, 106134272
    .word -18540649, 57186423, -47965642, 10010019
    .word -148461112, 457910612, -384076767, 80153534
    .word -41989376, -76281750, -5981044, -133980141
    .word -336222828, -610813214, -47892198, -1072823323
    .word 117746825, -33665206, -130324349, -110913781
    .word 942837790, -269568444, -1043550187, -888123346
    .word -67506203, -36193772, -131783803, -50532021
    .word -540544505, -289815509, -1055236518, -404626613
    .word -25830357, -12603863, -107771813, -38986468
    .word -206832216, -100923302, -862964568, -312177550
    .word 95676496, 110275159, -12025057, -89648518
    .word 766113363, 883009688, -96288610, -717845348
    .word -81053394, 22919365, -11404183, -38215504
    .word -649021346, 183522940, -91317067, -306004186
    .word 121250666, -5163641, -20314781, 98417915
    .word 970894205, -41346982, -162667174, 788064812
    .word 5739809, 17585354, -9650204, 63806953
    .word 45960550, 140811748, -77272377, 510923386
    .word 87781787, 36890838, 21334361, -71858731
    .word 702897816, 295397147, 170831288, -575396637
    .word -50224501, 13909712, 118802125, 16292891
    .word -402164199, 111379667, 951287927, 130462570
    .word -4259409, -74265970, 84927816, 42275259
    .word -34106497, -594672196, 680045125, 338511988
    .word -68406625, -5183766, 9042694, 112201826
    .word -547754482, -41508130, 72407843, 898437148
    .word -64923676, 23040313, 106740280, -85799352
    .word -519865357, 184491410, 854704742, -687023803
    .word 62296898, -96596278, -107467981, 93384197
    .word 498831876, -773478362, -860531685, 747758166
    .word -124456624, -4052316, 31829826, 1875390
    .word -996565371, -32448235, 254871949, 15016868
    .word 15766141, -19248437, -42476736, 133958613
    .word 126244708, -154128604, -340125281, 1072650941
    .word -110596469, -84455962, -46915154, 67968172
    .word -885582524, -676266834, -375665162, 544243644
    .word 117746825, -130324349, 95676496, -12025057
    .word 942837790, -1043550187, 766113363, -96288610
    .word -55082018, -6989465, -53502040, 73022364
    .word -441059945, -55966959, -428408538, 584714232
    .word -62017265, 1690911, -42854915, -5604680
    .word -496592762, 13539684, -343153485, -44878527
    .word 5739809, -9650204, -4259409, 84927816
    .word 45960550, -77272377, -34106497, 680045125
    .word -85423795, 105933933, -76487423, -34835529
    .word -684016593, 848248055, -612460106, -278939608
    .word 75413849, 32774424, 25861262, -90384246
    .word 603863643, 262435658, 207079682, -723736566
    .word 62296898, -107467981, -110596469, -46915154
    .word 498831876, -860531685, -885582524, -375665162
    .word 31234073, -60947516, -61862721, 5997066
    .word 250101558, -488026928, -495355277, 48020492
    .word -32030552, -34121774, -5869135, -120628525
    .word -256479229, -273224335, -46996106, -965912516
    .word -62017265, -42854915, 75413849, 25861262
    .word -496592762, -343153485, 603863643, 207079682
    .word 13586414, -118846937, -62681737, 104665500
    .word 108790913, -951646751, -501913410, 838091292
    .word -94698894, 60530821, 42389168, -5732800
    .word -758285380, 484690313, 339424095, -45904427
    .word -32030552, -5869135, -94698894, 42389168
    .word -256479229, -46996106, -758285380, 339424095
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
.Lwntt_i4_pair1024:
    .word 2631585, -124537341, 123898900, 74520956
    .word 21071972, -997211699, 992099491, 596713954
    .word 10183428, 22795440, 100205719, -35004133
    .word 81542078, 182530631, 802380350, -280289676
    .word 1, -42389168, 94698894, 5869135
    .word 8, -339424095, 758285380, 46996106
    .word -114038138, -127030107, 82978745, -121148659
    .word -913141106, -1017172101, 664438269, -970077401
    .word -93830635, 101980052, -37609549, -133880414
    .word -751332943, 816588022, -301152104, -1072024776
    .word 32030552, -25861262, -75413849, 42854915
    .word 256479229, -207079682, -603863643, 343153485
    .word -97013089, -129793329, -23459853, 51214372
    .word -776815905, -1039298134, -187850806, 410090423
    .word -71469448, 53354925, 82714530, -77492003
    .word -572279519, 427230540, 662322612, -620504110
    .word 62017265, 46915154, 110596469, 107467981
    .word 496592762, 375665162, 885582524, 860531685
    .word 8252062, 99431285, -97995195, 27428689
    .word 66076991, 796179201, -784679953, 219630589
    .word -112926386, 64875985, -133956448, 117262674
    .word -904238940, 519483479, -1072633605, 938961033
    .word -62296898, -84927816, 4259409, 9650204
    .word -498831876, -680045125, 34106497, 77272377
    .word 82482039, 897287, 88525140, -50179282
    .word 660460980, 7184874, 708850089, -401802115
    .word -32423909, 79768227, -56213343, 105441164
    .word -259628968, 638730589, -450118838, 844302291
    .word -5739809, 12025057, -95676496, 130324349
    .word -45960550, 96288610, -766113363, 1043550187
    .word -9535884, -64338114, -4310858, 125646453
    .word -76356979, -515176568, -34518466, 1006092726
    .word 78721203, -81791986, -131279334, 52801352
    .word 630346721, -654935497, -1051197068, 422797897
    .word -117746825, -1875390, -31829826, 4052316
    .word -942837790, -15016868, -254871949, 32448235
    .word -47961776, 49033419, 44567802, -128852966
    .word -384045811, 392626811, 356869138, -1031768336
    .word 48104731, -104323451, -41875527, 85910616
    .word 385190499, -835352393, -335311201, 687914730
    .word 124456624, -112201826, -9042694, 5183766
    .word 996565371, -898437148, -72407843, 41508130
    .word 8447150, -119308502, -86694984, 119359745
    .word 67639125, -955342655, -694195424, 955752974
    .word -7580546, -27417223, -56673004, -75366611
    .word -60699940, -219538777, -453799496, -603485393
    .word 68406625, 71858731, -21334361, -36890838
    .word 547754482, 575396637, -170831288, -295397147
    .word -83342528, 69050131, -83672170, -38002407
    .word -667351200, 552907248, -669990752, -304297848
    .word -59982890, -32385267, 81936105, 44226077
    .word -480302849, -259319549, 656089505, 354132833
    .word -87781787, 38215504, 11404183, -22919365
    .word -702897816, 306004186, 91317067, -183522940
    .word -53147408, -118752822, -41611950, -128806379
    .word -425568882, -950893141, -333200653, -1031395299
    .word -44196381, -15032414, 108737204, 43541371
    .word -353895047, -120369513, 870694774, 348650165
    .word 81053394, 50532021, 131783803, 36193772
    .word 649021346, 404626613, 1055236518, 289815509
    .word -34537462, 45450590, -21388956, -131970824
    .word -276552887, 363937914, -171268448, -1056734057
    .word -102347889, 77243460, -110713550, -97950709
    .word -819533414, 618513944, -886520030, -784323739
    .word 67506203, -10010019, 47965642, -57186423
    .word 540544505, -80153534, 384076767, -457910612
    .word -9159291, -59048564, -12920951, -38150491
    .word -73341474, -472821391, -103462330, -305483605
    .word 8367642, -286002, 119541858, -128426549
    .word 67002478, -2290113, 957211213, -1028353874
    .word 18540649, -19353351, 9816546, -129399438
    .word 148461112, -154968685, 78604332, -1036144118
    .word 99478094, 58943005, -99757817, 119430655
    .word 796554016, 471976145, -798793851, 956320774
    .word 22736595, -131961152, -76784970, 14965253
    .word 182059440, -1056656610, -614842663, 119831733
    .word 25407813, -22519406, 31694834, 99139148
    .word 203448766, -180320336, 253791024, 793839963
    .word 122114517, 123271227, 51911205, 126937647
    .word 977811345, 987073505, 415670196, 1016431743
    .word -8913112, 21737022, -74799753, -30999039
    .word -71370237, 174055528, -598946374, -248219563
    .word 80731427, 58294844, -104937856, 33010289
    .word 646443250, 466786106, -840272137, 264324307
    .word 73364224, 99389981, -74063944, 127281745
    .word 587451618, 795848466, -593054507, 1019187050
    .word 52713001, -108360133, 20129609, -54057233
    .word 422090442, -867675441, 161184440, -432854152
    .word -14810840, -22590424, -3720967, -102072972
    .word -118595297, -180889000, -29795014, -817332063
    .word -85032508, 104510256, 76119406, -25445234
    .word -680883429, 836848202, 609513272, -203748408
    .word 57904131, -68023738, 107510390, -29143701
    .word 463657537, -544688579, 860871268, -233363258
    .word 33291135, 97562862, -52878196, 25489481
    .word 266573134, 781218120, -423413213, 204102709
    .word -38431445, -74482621, -34625402, 99648950
    .word -307733297, -596406993, -277257051, 797922117
    .word -68983619, 17916636, 127944952, 90912420
    .word -552374664, 143464433, 1024497568, 727965830
    .word -68482754, 114677637, -103521908, 29547625
    .word -548364072, 918261786, -828934173, 236597611
    .word 113446361, -80678140, -3426407, 111927771
    .word 908402552, -646016563, -27436375, 896242699
    .word 28366808, 123091298, 12514667, 120753736
    .word 227142418, 985632754, 100209080, 966915122
    .word 14613703, -26766383, 32662659, 48759335
    .word 117016756, -214327286, 261540719, 390432130
    .word 120513874, 67563682, 129122805, 6399754
    .word 964994467, 541004759, 1033929026, 51244948
    .word -128328934, -81889044, -51760459, -37472581
    .word -1027572239, -655712672, -414463123, -300055356
    .word 86195106, 96093759, 85165011, -71222639
    .word 690192736, 769454526, 681944424, -570303238
    .word -109008097, 67603556, -47021536, -87814584
    .word -872863904, 541324043, -376516998, -703160432
    .word 85026867, 7718281, 84157255, 74322214
    .word 680838260, 61802830, 673874988, 595122561
    .word -133560109, -37500993, -71169730, -31613810
    .word -1069459988, -300282860, -569879578, -253142238
    .word -7691651, -19630848, -87431381, 76658622
    .word -61589595, -157190696, -700091999, 613830953
    .word 75846815, 6234385, -85832402, -20373638
    .word 607330545, 49920784, -687288445, -163138461
    .word 66362299, -104775141, -17833385, 76685235
    .word 531384887, -838969224, -142797815, 614044052
    .word 37591944, 47262486, -39154663, 74082599
    .word 301011135, 378446365, -313524343, 593203884
    .word -37934415, 51760451, -8389819, -14103220
    .word -303753413, 414463059, -67180057, -112929149
    .word -49799916, 117165912, 47216325, 88437335
    .word -398764406, 938186228, 378076738, 708147005
    .word 78602849, -61669776, 39838056, -33785975
    .word 629399022, -493810303, 318996497, -270535482
    .word -59851107, -37179316, 33408374, -122799895
    .word -479247619, -297707086, 267511905, -983299394
    .word 34745390, -87332740, 73237183, 107301881
    .word 278217835, -699302148, 586434359, 859201667
    .word -29168418, 105748494, -66164087, 37928046
    .word -233561175, 846763184, -529797738, 303702415
    .word -11018880, 97777683, 101868761, -23365186
    .word -88231818, 782938262, 815696878, -187092776
    .word -5607439, 22697531, 10484504, 82172090
    .word -44900620, 181746641, 83952893, 657979115
    .word -90164859, -82024068, -121882117, 81223774
    .word -721979862, -656793854, -975950442, 650385635
    .word -57754756, 75321217, -30734220, -14798516
    .word -462461442, 603121908, -246099070, -118496614
    .word -44498458, -83833822, -6120222, -39320078
    .word -356313878, -671285153, -49006643, -314848876
    .word 117585496, 132628391, 34875859, 100792609
    .word 941545976, 1061999414, 279262543, 807079773
    .word 50706604, 6832900, 130165877, -96112655
    .word 406024557, 54713291, 1042281249, -769605832
    .word 63199504, 114299119, -25431303, -44269235
    .word 506059341, 915230867, -203636858, -354478413
    .word 48239002, -59965041, 112087376, 40811710
    .word 386265651, -480159926, 897520709, 326792867
    .word 31143712, 86118275, -34130329, 2579999
    .word 249378007, 689577525, -273292838, 20658906
    .word 124821721, -115616040, 61891875, -26914169
    .word 999488824, -925775890, 495588723, -215510657
    .word -102298436, 104892131, 56622795, 4756292
    .word -819137428, 839906002, 453397456, 38085204
    .word -43522350, -7269990, 84810891, 92336530
    .word -348497858, -58213216, 679108868, 739369150
    .word -84887516, 89158899, 35690094, -22912063
    .word -679722430, 713924807, 285782393, -183464470
    .word 24283610, 98730452, -83566838, 114279246
    .word 194446901, 790567399, -669147324, 915071738
    .word -64581266, 103948548, 70188885, -108345344
    .word -517123567, 832350420, 562025628, -867557021
    .word 46258996, -119372554, 77856053, 61868692
    .word 370411088, -955855540, 623419179, 495403089
    .word 101274169, -9333916, 2890337, -108285848
    .word 810935783, -74739754, 23143885, -867080617
    .word 54564557, 80048801, 84800948, -52678106
    .word 436916463, 640977238, 679029251, -421811026
    .word 34117767, -88487476, -2821427, 88674071
    .word 273192250, -708548501, -22592100, 710042629
    .word -4061227, -118169636, -5673952, 23564742
    .word -32519588, -946223378, -45433211, 188690687
    .word 84902171, -123968014, 93112010, 94745262
    .word 679839777, -992652909, 745578675, 758656664
    .word 114752088, 36885620, 17960386, 96567175
    .word 918857940, 295355365, 143814754, 773245324
    .word -24855846, -116897548, 6171624, 28480172
    .word -199028984, -936037348, 49418236, 228050161
    .word -105080499, 67216624, -53807249, -39561437
    .word -841414327, 538225750, -430852448, -316781517
    .word -62925155, -30319740, -36405869, 24646562
    .word -503862538, -242780191, -291513840, 197353177
    .word -75595030, 29864361, 6349334, -48290731
    .word -605314420, 239133821, 50841218, -386679863
    .word 29510814, -98352037, 74619805, -117320699
    .word 236302853, -787537305, 597505470, -939425658
    .word -78522975, 62681737, -13586414, 61862721
    .word -628759444, 501913410, -108790913, 495355277
    .word 125758723, -81778576, 43315324, -91973585
    .word 1006991709, -654828119, 346840132, -736462929
    .word -58071811, -16006214, -123359741, -70063681
    .word -465000207, -128167052, -987782266, -561023078
    .word -31234073, 76487423, 85423795, 53502040
    .word -250101558, 612460106, 684016593, 428408538
    .word -128181757, -70370206, -133607581, -56759952
    .word -1026393744, -563477525, -1069840112, -454495718
    .word -65982325, 126148801, -8313762, -70980942
    .word -528342310, 1010115192, -66571043, -568367890
    .word 55082018, 42476736, -15766141, -106740280
    .word 441059945, 340125281, -126244708, -854704742
    .word 33785712, 130580200, 46825113, -105611810
    .word 270533376, 1045598870, 374944174, -845668710
    .word 123735651, -85493411, 44686700, 19581357
    .word 990792302, -684574032, 357821194, 156794405
    .word 64923676, -118802125, 50224501, 20314781
    .word 519865357, -951287927, 402164199, 162667174
    .word -2095347, 11247030, -120609952, -1884444
    .word -16778137, 90058691, -965763796, -15089367
    .word 110126007, 25844932, 14354677, 92919332
    .word 881815379, 206948923, 114942649, 744035838
    .word -121250666, 107771813, 25830357, 5981044
    .word -970894205, 862964568, 206832216, 47892198
    .word 76811354, -19759161, -35858910, 2727349
    .word 615053928, -158218140, -287134158, 21838786
    .word -84520892, -94001033, -8797874, 106919711
    .word -676786750, -752697376, -70447488, 856141506
    .word 41989376, 116790429, -62953087, -73591419
    .word 336222828, 935179611, -504086199, -589270843
    .word -112987900, 86868340, 53089670, 64432520
    .word -904731503, 695583543, 425106555, 515932508
    .word -110600579, 132269533, 56899146, 73228913
    .word -885615434, 1059125919, 455610290, 586368138
    .word -10931566, -48127391, -75072247, -83591797
    .word -87532666, -385371945, -601128323, -669347179
    .word 8219112, 9217973, -106851571, -8795950
    .word 65813149, 73811360, -855595886, -70432082
    .word -6907095, -126402435, 99855696, -51545579
    .word -55307395, -1012146124, 799577600, -412742508
    .word 84163616, -31005348, -60227130, 17265437
    .word 673925923, -248270081, -482258559, 138250067
    .word -127140363, 130497774, 65298427, -111422758
    .word -1018054957, 1044938858, 522866112, -892198893
    .word 31313098, 27286238, 77016604, 89240100
    .word 250734337, 218489937, 616697433, 714575010
    .word -86218267, 105135269, 117282818, 108363283
    .word -690378194, 841852888, 939122333, 867700664
    .word -89766589, 21341371, 85604673, 43007434
    .word -718790782, 170887419, 685464943, 344374755
    .word -70630533, -60569376, 54905222, 86987247
    .word -565562049, -484999036, 439644281, 696535671
    .word 86647139, -125592923, 11829858, 38996092
    .word 693812314, -1005664093, 94725588, 312254612
    .word 60820069, -110661045, -6126743, 71397205
    .word 487006418, -886099605, -49058859, 571701046
    .word -15070504, 52798562, -123215146, -110201108
    .word -120674512, 422775557, -986624446, -882416737
    .word -24219832, -60644106, -27189077, -74015319
    .word -193936209, -485597424, -217711936, -592665151
    .word -123133157, 47988948, -95605776, 31707917
    .word -985967933, 384263386, -765547084, 253895784
    .word -120394047, 42847901, 16904439, -42732356
    .word -964034973, 343097322, 135359437, -342172115
    .word 47684634, -7257334, -5579678, 73395119
    .word 381826643, -58111875, -44678328, 587699004
    .word -75393242, -130242097, 23113068, -10038511
    .word -603698636, -1042891568, 185073984, -80381679
    .word -49080029, -133437590, -133714050, -22492780
    .word -393000033, -1068478938, -1070692644, -180107132
    .word -117118853, -44106951, 106810059, -74509335
    .word -937809411, -353178952, 855263486, -596620901
    .word -94299146, -126254990, 38626752, 38467246
    .word -755084466, -1010965483, 309297185, 308019968
    .word 69892388, -80047358, -126251155, 32359598
    .word 559651478, -640965683, -1010934775, 259114009
    .word -81207529, -33520655, -53361571, -71469016
    .word -650255556, -268410977, -427283756, -572276060
    .word -118852481, -122672540, 77369886, 15697956
    .word -951691144, -982279620, 619526279, 125698728
    .word -1035652, -2273414, -81263788, 60535936
    .word -8292808, -18203978, -650706041, 484731271
    .word 7493350, 32161878, -12197401, 127100008
    .word 60001733, 257530800, -97668626, 1017731822
    .word 43810874, 131795791, -122366632, 94323603
    .word 350808165, 1055332510, -979830114, 755280301
    .word -4103867, 24242028, -130108212, 128254
    .word -32861021, 194113940, -1041819506, 1026972
    .word 35688747, -49108228, -123045147, 20593511
    .word 285771607, -393225832, -985263208, 164899057
    .word 70133059, 70860074, -33629003, 83479747
    .word 561578610, 567400060, -269278555, 668449958
    .word -121617974, -107004785, -32757475, 5143037
    .word -973835361, -856822721, -262299942, 41181999
    .word 111243726, 32327996, -27322793, 114916571
    .word 890765325, 258860961, -218782645, 920175010
    .word -20348232, -17423086, -105808302, -54705547
    .word -162935027, -139512415, -847242086, -438045417
    .word 31794511, -68439189, -65473050, -83362438
    .word 254589170, -548015233, -524264376, -667510626
    .word -133081615, -81459572, -13409820, 99951593
    .word -1065628528, -652273748, -107376866, 800345479
    .word -23774043, 24787424, -39407038, -126091783
    .word -190366629, 198481106, -315545193, -1009658630
    .word -90376644, -108313749, -113854615, 133632659
    .word -723675694, -867304029, -911671577, 1070040920
    .word -11493169, -22665292, 99824256, 112150625
    .word -92029607, -181488493, 799325850, 898027165
    .word -42136481, 50949282, 131312961, -104327895
    .word -337400746, 407967760, 1051466330, -835387977
    .word 74240760, 34618092, 99365479, -7728316
    .word 594470332, 277198518, 795652270, -61883184
    .word -82384359, -81723397, 66662577, -88154528
    .word -659678824, -654386282, 533789313, -705882476
    .word -40417512, -73983783, -2878113, -79667566
    .word -323636393, -592412632, -23046003, -637924563
    .word 47979600, -47880776, -98721785, -113539204
    .word 384188534, -383397217, -790498000, -909145977
    .word 91275934, -93883919, -66809971, -18188289
    .word 730876607, -751759606, -534969545, -145639649
    .word -18633801, 124787755, 98221956, 32570752
    .word -149207011, 999216847, 786495703, 260804789
    .word -81313412, 125337253, 104175394, 81096932
    .word -651103397, 1003616859, 834166851, 649369970
    .word 60911892, -69627446, -101135226, 32876056
    .word 487741675, -557530000, -809823220, 263249459
    .word -105676710, -81705608, -21661596, -113008708
    .word -846188385, -654243840, -173451567, -904898120
    .word 20036463, -75759306, -117562272, -16170903
    .word 160438589, -606629832, -941360013, -129485771
    .word 97765752, -83970320, 106010364, -41937284
    .word 782842727, -672378138, 848860063, -335805710
    .word -125008592, 10983981, -97250921, -96663381
    .word -1000985162, 87952370, -778720305, -774015678
    .word 43464196, -18187839, 83359854, 27254779
    .word 348032200, -145636045, 667489935, 218238034
    .word 20635213, 36452717, 72317259, -129848384
    .word 165232979, 291888967, 579068223, -1039738978
    .word -41756004, 62689181, -116541383, 100720363
    .word -334354141, 501973016, -933185417, 806501275
    .word -47662212, -97286969, 21618606, 126268251
    .word -381647103, -779008953, 173107332, 1011071668
    .word 115318, 59531795, 70786149, -93885298
    .word 923389, 476690782, 566808118, -751770648
    .word -38737630, -70283756, 120582060, -56313744
    .word -310185022, -562785291, 965540455, -450922782
    .word 86349797, -35619182, 111398321, -7645177
    .word 691431398, -285214577, 892003218, -61217462
    .word -77501245, 419324, 13065637, 11541351
    .word -620578114, 3357666, 104620879, 92415416
    .word 61678126, 91275878, 94633215, -133797784
    .word 493877164, 730876158, 757759467, -1071363130
    .word 94147231, 39889149, 9015301, 81063930
    .word 753868032, 319405615, 72188498, 649105712
    .word -107684629, -29028609, 2571307, -53265412
    .word -862266457, -232441678, 20589306, -426513779
    .word 6789650, -6154095, -109365347, -78670152
    .word 54366974, -49277875, -875724522, -629937939
    .word -100092752, -25896522, 43729114, -54531550
    .word -801475786, -207362021, 350153486, -436652165
    .word 43729975, 45469558, 131191855, 123172019
    .word 350160380, 364089797, 1050496594, 986279114
    .word -116184338, -123660838, -130055389, 37654741
    .word -930326440, -990193249, -1041396535, 301513971
    .word 68744414, -78419875, 125112009, -109426448
    .word 550459270, -627933888, 1001813256, -876213778
    .word -11122066, -103400061, 101968852, -70962504
    .word -89058063, -827958504, 816498340, -568220251
    .word -128858985, 99194863, -27308157, 46708089
    .word -1031816532, 794286092, -218665449, 374007124
    .word -102738670, -3534299, 34111453, 133724789
    .word -822662527, -28300302, 273141692, 1070778635
    .word 115993760, -105328238, -107681526, 118524314
    .word 928800419, -843398055, -862241611, 949063402
    .word 29822884, 111264973, -124423127, -29321974
    .word 238801701, 890935456, -996297150, -234790748
    .word -96598330, 98937966, 131386167, 122342797
    .word -773494793, 792229032, 1052052515, 979639259
    .word -82668523, -78238903, -63844756, -13307025
    .word -661954219, -626484786, -511226088, -106553752
    .word -1502752, 80971131, -9841104, 108218811
    .word -12033033, 648362639, -78800976, 866543829
    .word 41133867, 5097622, 88878298, -30019535
    .word 329372484, 40818346, 711677942, -240376350
    .word -16565808, 79883552, -131751217, 115507027
    .word -132647906, 639654034, -1054975591, 924902987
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
