// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: tmp/wide-mul/ntt/16384/trial-0049/__7.sym.s; SHA-256: 99502e1d772c0ea980d79ae92f0b67843c944a0bbb999e64e0a1b6cab5c65647
// SLOTHY version: 0.1.12; revision unavailable for the runtime snapshot.
// SLOTHY Python source tree SHA-256: a30eb1429baf7b59b69f3ddfb1526c4d5fed01478e121f4a3dc5a7b7f5254b44
// CPU timing model: slothy-related/my_cortex_a76_frontend.py; SHA-256: 7b4ee9e926e9712e410138aee331e0f4e0de7780ffa3cfbc8e986593430857d7
// CPU model revision: repository-local file; version unavailable.
// Architecture model: slothy-related/my_aarch64_neon.py; SHA-256: d20e6ce9134322a433b535ea96321ca6d776953567b8e3942ba27d824872f8a7
// Architecture runtime path: /work/slothy-related/my_aarch64_neon.py; version unavailable.
// CPU timing extension: slothy-related/neon_shsub.py; SHA-256: 5a1f34a70ca2e45dc5c2cbed43c2b6f20bd2bc2fa0f14a313d4e05b0684112ad
// Architecture extension: slothy-related/neon_shsub.py; SHA-256: 5a1f34a70ca2e45dc5c2cbed43c2b6f20bd2bc2fa0f14a313d4e05b0684112ad
// Solver: OR-Tools 9.14.6206; execution host: hydra4.
// Effective configuration: {"allocation_stage": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "allow_renaming": false, "allow_reordering": true, "allow_spills": false, "allow_useless_instructions": true, "architecture_input_binding": "static", "callee_saved_gpr_pool": [], "callee_saved_vector_pool": ["v10", "v11", "v12", "v13", "v14", "v15", "v8", "v9"], "fixed_vector_regs": ["v25", "v26", "v28", "v29", "v30", "v31"], "functional_only": false, "hints": {"order_hint_orig_order": true, "rename_hint_orig_rename": true}, "inputs_are_outputs": false, "memory_output_contract": {"kind": "explicit per-word reads/writes annotations", "meaning": "Metadata-only memory state; no allocated CPU registers or spills", "outputs": ["hint_ntt_x0_0", "hint_ntt_x0_8", "hint_ntt_x5_0", "hint_ntt_x5_112", "hint_ntt_x5_16", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x5_64", "hint_ntt_x5_80", "hint_ntt_x5_96", "hint_ntt_x6_0", "hint_ntt_x6_16", "hint_ntt_x6_32", "hint_ntt_x6_48", "hint_ntt_x8_0", "hint_ntt_x8_1024", "hint_ntt_x8_16", "hint_ntt_x8_2048", "hint_ntt_x8_3072", "hint_ntt_x8_32", "hint_ntt_x8_48"]}, "mode": "window", "outputs": ["hint_ntt_x0_0", "hint_ntt_x0_8", "hint_ntt_x5_0", "hint_ntt_x5_112", "hint_ntt_x5_16", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x5_64", "hint_ntt_x5_80", "hint_ntt_x5_96", "hint_ntt_x6_0", "hint_ntt_x6_16", "hint_ntt_x6_32", "hint_ntt_x6_48", "hint_ntt_x8_0", "hint_ntt_x8_1024", "hint_ntt_x8_16", "hint_ntt_x8_2048", "hint_ntt_x8_3072", "hint_ntt_x8_32", "hint_ntt_x8_48", "v25", "v26", "v28", "v29", "v30", "v31", "x0", "x1", "x10", "x11", "x12", "x2", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "pass_scopes": {"allocation": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}, {"begin": "slothy_zone2_begin", "end": "slothy_zone2_end"}, {"begin": "slothy_zone3_begin", "end": "slothy_zone3_end"}, {"begin": "slothy_zone4_begin", "end": "slothy_zone4_end"}, {"begin": "slothy_zone5_begin", "end": "slothy_zone5_end"}, {"begin": "slothy_zone6_begin", "end": "slothy_zone6_end"}, {"begin": "slothy_zone7_begin", "end": "slothy_zone7_end"}, {"begin": "slothy_zone8_begin", "end": "slothy_zone8_end"}, {"begin": "slothy_zone9_begin", "end": "slothy_zone9_end"}]}, "scheduling": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}, {"begin": "slothy_zone2_begin", "end": "slothy_zone2_end"}, {"begin": "slothy_zone3_begin", "end": "slothy_zone3_end"}, {"begin": "slothy_zone4_begin", "end": "slothy_zone4_end"}, {"begin": "slothy_zone5_begin", "end": "slothy_zone5_end"}, {"begin": "slothy_zone6_begin", "end": "slothy_zone6_end"}, {"begin": "slothy_zone7_begin", "end": "slothy_zone7_end"}, {"begin": "slothy_zone8_begin", "end": "slothy_zone8_end"}, {"begin": "slothy_zone9_begin", "end": "slothy_zone9_end"}]}}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "region_boundary_contract": "Explicit shared register state is reserved and declared live in every region", "region_jobs": 6, "region_live_gprs": ["x10", "x11", "x12", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "region_stages": [{"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone1_begin", "slothy_zone1_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone2_begin", "slothy_zone2_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone3_begin", "slothy_zone3_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone4_begin", "slothy_zone4_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone5_begin", "slothy_zone5_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone6_begin", "slothy_zone6_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone7_begin", "slothy_zone7_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone8_begin", "slothy_zone8_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone9_begin", "slothy_zone9_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}], "region_vector_outputs": ["v25", "v26", "v28", "v29", "v30", "v31"], "regions": [["slothy_zone0_begin", "slothy_zone0_end"], ["slothy_zone1_begin", "slothy_zone1_end"], ["slothy_zone2_begin", "slothy_zone2_end"], ["slothy_zone3_begin", "slothy_zone3_end"], ["slothy_zone4_begin", "slothy_zone4_end"], ["slothy_zone5_begin", "slothy_zone5_end"], ["slothy_zone6_begin", "slothy_zone6_end"], ["slothy_zone7_begin", "slothy_zone7_end"], ["slothy_zone8_begin", "slothy_zone8_end"], ["slothy_zone9_begin", "slothy_zone9_end"]], "reserved_regs": ["flags", "hint_ntt_x0_0", "hint_ntt_x0_8", "hint_ntt_x5_0", "hint_ntt_x5_112", "hint_ntt_x5_16", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x5_64", "hint_ntt_x5_80", "hint_ntt_x5_96", "hint_ntt_x6_0", "hint_ntt_x6_16", "hint_ntt_x6_32", "hint_ntt_x6_48", "hint_ntt_x8_0", "hint_ntt_x8_1024", "hint_ntt_x8_16", "hint_ntt_x8_2048", "hint_ntt_x8_3072", "hint_ntt_x8_32", "hint_ntt_x8_48", "sp", "t0", "t00", "t01", "t02", "t03", "t04", "t05", "t06", "t07", "t0_0", "t0_1", "t0_10", "t0_11", "t0_12", "t0_13", "t0_14", "t0_15", "t0_2", "t0_3", "t0_4", "t0_5", "t0_6", "t0_7", "t0_8", "t0_9", "t1", "t10", "t10_0", "t10_1", "t10_10", "t10_11", "t10_12", "t10_13", "t10_14", "t10_15", "t10_2", "t10_3", "t10_4", "t10_5", "t10_6", "t10_7", "t10_8", "t10_9", "t11", "t11_0", "t11_1", "t11_10", "t11_11", "t11_12", "t11_13", "t11_14", "t11_15", "t11_2", "t11_3", "t11_4", "t11_5", "t11_6", "t11_7", "t11_8", "t11_9", "t12", "t12_0", "t12_1", "t12_10", "t12_11", "t12_12", "t12_13", "t12_14", "t12_15", "t12_2", "t12_3", "t12_4", "t12_5", "t12_6", "t12_7", "t12_8", "t12_9", "t13", "t13_0", "t13_1", "t13_10", "t13_11", "t13_12", "t13_13", "t13_14", "t13_15", "t13_2", "t13_3", "t13_4", "t13_5", "t13_6", "t13_7", "t13_8", "t13_9", "t14", "t14_0", "t14_1", "t14_10", "t14_11", "t14_12", "t14_13", "t14_14", "t14_15", "t14_2", "t14_3", "t14_4", "t14_5", "t14_6", "t14_7", "t14_8", "t14_9", "t15", "t15_0", "t15_1", "t15_10", "t15_11", "t15_12", "t15_13", "t15_14", "t15_15", "t15_2", "t15_3", "t15_4", "t15_5", "t15_6", "t15_7", "t15_8", "t15_9", "t16", "t17", "t18", "t19", "t1_0", "t1_1", "t1_10", "t1_11", "t1_12", "t1_13", "t1_14", "t1_15", "t1_2", "t1_3", "t1_4", "t1_5", "t1_6", "t1_7", "t1_8", "t1_9", "t2", "t20", "t21", "t22", "t23", "t24", "t25", "t26", "t27", "t28", "t29", "t2_0", "t2_1", "t2_10", "t2_11", "t2_12", "t2_13", "t2_14", "t2_15", "t2_2", "t2_3", "t2_4", "t2_5", "t2_6", "t2_7", "t2_8", "t2_9", "t3", "t30", "t31", "t32", "t33", "t34", "t35", "t36", "t37", "t38", "t39", "t3_0", "t3_1", "t3_10", "t3_11", "t3_12", "t3_13", "t3_14", "t3_15", "t3_2", "t3_3", "t3_4", "t3_5", "t3_6", "t3_7", "t3_8", "t3_9", "t4", "t40", "t41", "t42", "t43", "t44", "t45", "t46", "t47", "t48", "t49", "t4_0", "t4_1", "t4_10", "t4_11", "t4_12", "t4_13", "t4_14", "t4_15", "t4_2", "t4_3", "t4_4", "t4_5", "t4_6", "t4_7", "t4_8", "t4_9", "t5", "t50", "t51", "t52", "t53", "t54", "t55", "t56", "t57", "t58", "t59", "t5_0", "t5_1", "t5_10", "t5_11", "t5_12", "t5_13", "t5_14", "t5_15", "t5_2", "t5_3", "t5_4", "t5_5", "t5_6", "t5_7", "t5_8", "t5_9", "t6", "t60", "t61", "t62", "t63", "t64", "t65", "t66", "t67", "t68", "t69", "t6_0", "t6_1", "t6_10", "t6_11", "t6_12", "t6_13", "t6_14", "t6_15", "t6_2", "t6_3", "t6_4", "t6_5", "t6_6", "t6_7", "t6_8", "t6_9", "t7", "t70", "t71", "t72", "t73", "t74", "t75", "t76", "t77", "t78", "t79", "t7_0", "t7_1", "t7_10", "t7_11", "t7_12", "t7_13", "t7_14", "t7_15", "t7_2", "t7_3", "t7_4", "t7_5", "t7_6", "t7_7", "t7_8", "t7_9", "t8", "t80", "t81", "t82", "t83", "t84", "t85", "t86", "t87", "t88", "t89", "t8_0", "t8_1", "t8_10", "t8_11", "t8_12", "t8_13", "t8_14", "t8_15", "t8_2", "t8_3", "t8_4", "t8_5", "t8_6", "t8_7", "t8_8", "t8_9", "t9", "t90", "t91", "t92", "t93", "t94", "t95", "t96", "t97", "t98", "t99", "t9_0", "t9_1", "t9_10", "t9_11", "t9_12", "t9_13", "t9_14", "t9_15", "t9_2", "t9_3", "t9_4", "t9_5", "t9_6", "t9_7", "t9_8", "t9_9", "v25", "v26", "v28", "v29", "v30", "v31", "x0", "x1", "x10", "x11", "x12", "x18", "x19", "x2", "x20", "x21", "x22", "x23", "x24", "x25", "x26", "x27", "x28", "x29", "x3", "x30", "x4", "x5", "x6", "x7", "x8", "x9"], "seed": 42, "selfcheck": true, "selftest": false, "software_pipelining": false, "source_metadata": {"id": "mull_16384bits__7", "note": "Exact integer convolution with fixed public NTT loops and signed lane bounds.", "parent": "mull_16384bits__5", "tags": "ntt, neon, dif-dit, tri32"}, "stalls_first_attempt": 32, "timeout_seconds_per_solver_call": 9.0, "variable_size": true, "vector_abi_preservation": "D8-D15 low 64 bits saved outside computation; upper halves are caller-saved under AAPCS64", "window_stage": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}, "workers": 3}
// Selfcheck passed. Callable correctness and speed are recorded in README.md.
// @id: mull_16384bits__7
// @tags: ntt, neon, dif-dit, tri32
// @parent: mull_16384bits__5
// @note: Exact integer convolution with fixed public NTT loops and signed lane bounds.
// @wide-recipe: wide-ntt tri32 b8 u4 l29 columns tile-ranges select-outer ld4 join-scale scale-tail pack4 paircarry direct-crt shift vec-save
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11, x12
// @region-live-vectors: v25, v26, v28, v29, v30, v31
// Digits: 512 unsigned radix-2^32; transform length: 1024.
// @wide-ntt-neon-pool: d8-d15
// Modulus 33538049; root 909892; maximum spectrum magnitude 679079488; normalize sum after spans 64.
// Modulus 33540097; root 24874460; maximum spectrum magnitude 678081024; normalize sum after spans 64.
// Modulus 33550337; root 26573729; maximum spectrum magnitude 673086752; normalize sum after spans 64.

.text
.p2align 6
.global mul16384
.type mul16384, %function
mul16384:
    str x30, [sp, #-16]!
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
    sub sp, sp, #4, lsl #12
    add x3, sp, #0
    add x4, x3, #1, lsl #12
    adr x7, .Lwntt_constants0
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldr q26, [x7, #80]
    ldr q25, [x7, #96]
    mov x5, x1
    mov x6, x3
    adr x7, .Lwntt_f0_pair1024
    mov x9, #256
    bl .Lwntt_partition0
    mov x5, x3
    mov x6, #2048
    adr x7, .Lwntt_f0_256
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #1024
    adr x7, .Lwntt_f0_128
    mov x9, #2
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_f0_64
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #256
    adr x7, .Lwntt_f0_32
    mov x9, #8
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
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f0_pair1024
    mov x9, #256
    bl .Lwntt_partition0
    mov x5, x4
    mov x6, #2048
    adr x7, .Lwntt_f0_256
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #1024
    adr x7, .Lwntt_f0_128
    mov x9, #2
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #512
    adr x7, .Lwntt_f0_64
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #256
    adr x7, .Lwntt_f0_32
    mov x9, #8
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
    mov x5, x3
    mov x8, x4
    mov x9, #128
    adr x7, .Lwntt_bottom0
    bl .Lwntt_spectral_11110000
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
    mov x9, #128
    bl .Lwntt_spectral_00000000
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
    ldr q25, [x7, #96]
    mov x5, x1
    mov x6, x3
    adr x7, .Lwntt_f1_pair1024
    mov x9, #256
    bl .Lwntt_partition0
    mov x5, x3
    mov x6, #2048
    adr x7, .Lwntt_f1_256
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #1024
    adr x7, .Lwntt_f1_128
    mov x9, #2
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_f1_64
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #256
    adr x7, .Lwntt_f1_32
    mov x9, #8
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
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f1_pair1024
    mov x9, #256
    bl .Lwntt_partition0
    mov x5, x4
    mov x6, #2048
    adr x7, .Lwntt_f1_256
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #1024
    adr x7, .Lwntt_f1_128
    mov x9, #2
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #512
    adr x7, .Lwntt_f1_64
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #256
    adr x7, .Lwntt_f1_32
    mov x9, #8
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
    mov x5, x3
    mov x8, x4
    mov x9, #128
    adr x7, .Lwntt_bottom1
    bl .Lwntt_spectral_11110000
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
    mov x9, #128
    bl .Lwntt_spectral_00000000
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
    ldr q25, [x7, #96]
    mov x5, x1
    mov x6, x3
    adr x7, .Lwntt_f2_pair1024
    mov x9, #256
    bl .Lwntt_partition0
    mov x5, x3
    mov x6, #2048
    adr x7, .Lwntt_f2_256
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #1024
    adr x7, .Lwntt_f2_128
    mov x9, #2
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_f2_64
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #256
    adr x7, .Lwntt_f2_32
    mov x9, #8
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
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f2_pair1024
    mov x9, #256
    bl .Lwntt_partition0
    mov x5, x4
    mov x6, #2048
    adr x7, .Lwntt_f2_256
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #1024
    adr x7, .Lwntt_f2_128
    mov x9, #2
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #512
    adr x7, .Lwntt_f2_64
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #256
    adr x7, .Lwntt_f2_32
    mov x9, #8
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
    mov x5, x3
    mov x8, x4
    mov x9, #128
    adr x7, .Lwntt_bottom2
    bl .Lwntt_spectral_11110000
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
    mov x9, #128
    bl .Lwntt_spectral_00000000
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
    mov x8, x4
    mov x9, #256
    adr x7, .Lwntt_i2_pair1024
    bl .Lwntt_join_fused
    mov x5, x4
    adr x7, .Lwntt_crt
    mov x11, #0
    add x8, x4, #1, lsl #12
    add x6, x4, #2, lsl #12
    mov x9, #4096
    bl .Lwntt_pack
    b .Lwntt_restore
.Lwntt_partition0:

    // Fuse the first two DIF layers and put the four quadrants in different lanes.
        slothy_zone0_begin:
                                               // Instructions:    39
                                               // Expected cycles: 9
                                               // Expected IPC:    4.33
                                               //
                                               // ----- cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|----
        ldr q3, [x5]                           // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q22, [x5, #1024]                   // *............................. // @slothy:reads=["ntt_x5_1024"]
        ldp q17, q12, [x7, #32]                // *.............................
        ldp q4, q23, [x7, #64]                 // *.............................
        ushr v2.4S, v3.4S, #25                 // .*............................
        and v9.16B, v3.16B, v26.16B            // .*............................
        and v20.16B, v22.16B, v26.16B          // .*............................
        mla v9.4S, v2.4S, v25.4S               // .*............................
        ushr v2.4S, v22.4S, #25                // ..*...........................
        mla v20.4S, v2.4S, v25.4S              // ..*...........................
        ldp q7, q2, [x7, #0]                   // ..*...........................
        mul v1.4S, v9.4S, v7.4S                // ..*...........................
        sqrdmulh v24.4S, v9.4S, v2.4S          // ...*..........................
        sub v19.4S, v9.4S, v20.4S              // ...*..........................
        add v2.4S, v9.4S, v20.4S               // ...*..........................
        sqrdmulh v22.4S, v19.4S, v23.4S        // ...*..........................
        sqrdmulh v7.4S, v20.4S, v12.4S         // ....*.........................
        mls v1.4S, v24.4S, v28.4S              // ....*.........................
        mul v24.4S, v20.4S, v17.4S             // ....*.........................
        mls v24.4S, v7.4S, v28.4S              // ....*.........................
        mul v9.4S, v19.4S, v4.4S               // .....*........................
        mls v9.4S, v22.4S, v28.4S              // .....*........................
        sub v18.4S, v1.4S, v24.4S              // .....*........................
        add v22.4S, v1.4S, v24.4S              // .....*........................
        sqrdmulh v23.4S, v18.4S, v23.4S        // ......*.......................
        zip1 v10.4S, v2.4S, v9.4S              // ......*.......................
        mul v1.4S, v18.4S, v4.4S               // ......*.......................
        zip2 v18.4S, v2.4S, v9.4S              // ......*.......................
        mls v1.4S, v23.4S, v28.4S              // .......*......................
        zip1 v19.4S, v22.4S, v1.4S             // .......*......................
        zip2 v20.4S, v22.4S, v1.4S             // .......*......................
        zip1 v3.2D, v10.2D, v19.2D             // .......*......................
        zip2 v5.2D, v10.2D, v19.2D             // ........*.....................
        zip1 v15.2D, v18.2D, v20.2D            // ........*.....................
        zip2 v19.2D, v18.2D, v20.2D            // ........*.....................
        str q5, [x6, #16]                      // ........*..................... // @slothy:writes=["ntt_x6_16"]
        str q15, [x6, #32]                     // .........*.................... // @slothy:writes=["ntt_x6_32"]
        str q19, [x6, #48]                     // .........*.................... // @slothy:writes=["ntt_x6_48"]
        str q3, [x6]                           // .........*.................... // @slothy:writes=["ntt_x6_0"]

                                                // ------ cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|-----
        // ldr q3, [x5]                         // *..............................
        // ushr v2.4S, v3.4S, #25               // .*.............................
        // and v9.16B, v3.16B, v26.16B          // .*.............................
        // mla v9.4S, v2.4S, v25.4S             // .*.............................
        // ldr q22, [x5, #1024]                 // *..............................
        // ushr v2.4S, v22.4S, #25              // ..*............................
        // and v20.16B, v22.16B, v26.16B        // .*.............................
        // mla v20.4S, v2.4S, v25.4S            // ..*............................
        // ldp q7, q2, [x7, #0]                 // ..*............................
        // ldp q17, q12, [x7, #32]              // *..............................
        // ldp q4, q23, [x7, #64]               // *..............................
        // mul v1.4S, v9.4S, v7.4S              // ..*............................
        // sqrdmulh v24.4S, v9.4S, v2.4S        // ...*...........................
        // mls v1.4S, v24.4S, v28.4S            // ....*..........................
        // mul v24.4S, v20.4S, v17.4S           // ....*..........................
        // sqrdmulh v7.4S, v20.4S, v12.4S       // ....*..........................
        // mls v24.4S, v7.4S, v28.4S            // ....*..........................
        // add v2.4S, v9.4S, v20.4S             // ...*...........................
        // sub v19.4S, v9.4S, v20.4S            // ...*...........................
        // mul v9.4S, v19.4S, v4.4S             // .....*.........................
        // sqrdmulh v22.4S, v19.4S, v23.4S      // ...*...........................
        // mls v9.4S, v22.4S, v28.4S            // .....*.........................
        // add v22.4S, v1.4S, v24.4S            // .....*.........................
        // sub v18.4S, v1.4S, v24.4S            // .....*.........................
        // mul v1.4S, v18.4S, v4.4S             // ......*........................
        // sqrdmulh v23.4S, v18.4S, v23.4S      // ......*........................
        // mls v1.4S, v23.4S, v28.4S            // .......*.......................
        // zip1 v10.4S, v2.4S, v9.4S            // ......*........................
        // zip2 v18.4S, v2.4S, v9.4S            // ......*........................
        // zip1 v19.4S, v22.4S, v1.4S           // .......*.......................
        // zip2 v20.4S, v22.4S, v1.4S           // .......*.......................
        // zip1 v3.2D, v10.2D, v19.2D           // .......*.......................
        // zip2 v5.2D, v10.2D, v19.2D           // ........*......................
        // zip1 v15.2D, v18.2D, v20.2D          // ........*......................
        // zip2 v19.2D, v18.2D, v20.2D          // ........*......................
        // str q3, [x6]                         // .........*.....................
        // str q5, [x6, #16]                    // ........*......................
        // str q15, [x6, #32]                   // .........*.....................
        // str q19, [x6, #48]                   // .........*.....................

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
        ldp q3, q2, [x7, #64]                             // *.............................
        ld4 {v13.4S, v14.4S, v15.4S, v16.4S}, [x5]        // *............................. // @slothy:reads=["ntt_x5_0", "ntt_x5_16", "ntt_x5_32", "ntt_x5_48"]
        ldp q24, q19, [x7, #0]                            // *.............................
        sqrdmulh v11.4S, v14.4S, v2.4S                    // *.............................
        ldp q23, q6, [x7, #32]                            // .*............................
        mul v22.4S, v14.4S, v3.4S                         // .*............................
        mls v22.4S, v11.4S, v28.4S                        // .*............................
        sqrdmulh v14.4S, v16.4S, v2.4S                    // .*............................
        mul v10.4S, v16.4S, v3.4S                         // ..*...........................
        sub v8.4S, v13.4S, v22.4S                         // ..*...........................
        add v7.4S, v13.4S, v22.4S                         // ..*...........................
        mls v10.4S, v14.4S, v28.4S                        // ..*...........................
        mul v5.4S, v7.4S, v30.4S                          // ...*..........................
        sqrdmulh v1.4S, v7.4S, v31.4S                     // ...*..........................
        add v4.4S, v15.4S, v10.4S                         // ...*..........................
        sub v11.4S, v15.4S, v10.4S                        // ...*..........................
        mul v15.4S, v8.4S, v30.4S                         // ....*.........................
        sqrdmulh v12.4S, v8.4S, v31.4S                    // ....*.........................
        mls v5.4S, v1.4S, v28.4S                          // ....*.........................
        mul v18.4S, v4.4S, v24.4S                         // ....*.........................
        mls v15.4S, v12.4S, v28.4S                        // .....*........................
        sqrdmulh v12.4S, v4.4S, v19.4S                    // .....*........................
        sqrdmulh v13.4S, v11.4S, v6.4S                    // .....*........................
        mul v1.4S, v11.4S, v23.4S                         // .....*........................
        mls v18.4S, v12.4S, v28.4S                        // ......*.......................
        mls v1.4S, v13.4S, v28.4S                         // ......*.......................
        add v10.4S, v5.4S, v18.4S                         // ......*.......................
        sub v12.4S, v5.4S, v18.4S                         // ......*.......................
        add v11.4S, v15.4S, v1.4S                         // .......*......................
        str q10, [x8]                                     // .......*...................... // @slothy:writes=["ntt_x8_0"]
        sub v14.4S, v15.4S, v1.4S                         // .......*......................
        str q11, [x8, #1024]                              // .......*...................... // @slothy:writes=["ntt_x8_1024"]
        str q12, [x8, #2048]                              // ........*..................... // @slothy:writes=["ntt_x8_2048"]
        str q14, [x8, #3072]                              // ........*..................... // @slothy:writes=["ntt_x8_3072"]

                                                           // ------ cycle (expected) ------>
                                                           // 0                        25
                                                           // |------------------------|-----
        // ld4 {v13.4S, v14.4S, v15.4S, v16.4S}, [x5]      // *..............................
        // ldp q24, q19, [x7, #0]                          // *..............................
        // ldp q23, q6, [x7, #32]                          // .*.............................
        // ldp q3, q2, [x7, #64]                           // *..............................
        // mul v22.4S, v14.4S, v3.4S                       // .*.............................
        // sqrdmulh v11.4S, v14.4S, v2.4S                  // *..............................
        // mls v22.4S, v11.4S, v28.4S                      // .*.............................
        // add v7.4S, v13.4S, v22.4S                       // ..*............................
        // sub v8.4S, v13.4S, v22.4S                       // ..*............................
        // mul v10.4S, v16.4S, v3.4S                       // ..*............................
        // sqrdmulh v14.4S, v16.4S, v2.4S                  // .*.............................
        // mls v10.4S, v14.4S, v28.4S                      // ..*............................
        // add v4.4S, v15.4S, v10.4S                       // ...*...........................
        // sub v11.4S, v15.4S, v10.4S                      // ...*...........................
        // mul v5.4S, v7.4S, v30.4S                        // ...*...........................
        // sqrdmulh v1.4S, v7.4S, v31.4S                   // ...*...........................
        // mls v5.4S, v1.4S, v28.4S                        // ....*..........................
        // mul v15.4S, v8.4S, v30.4S                       // ....*..........................
        // sqrdmulh v12.4S, v8.4S, v31.4S                  // ....*..........................
        // mls v15.4S, v12.4S, v28.4S                      // .....*.........................
        // mul v18.4S, v4.4S, v24.4S                       // ....*..........................
        // sqrdmulh v12.4S, v4.4S, v19.4S                  // .....*.........................
        // mls v18.4S, v12.4S, v28.4S                      // ......*........................
        // add v10.4S, v5.4S, v18.4S                       // ......*........................
        // sub v12.4S, v5.4S, v18.4S                       // ......*........................
        // mul v1.4S, v11.4S, v23.4S                       // .....*.........................
        // sqrdmulh v13.4S, v11.4S, v6.4S                  // .....*.........................
        // mls v1.4S, v13.4S, v28.4S                       // ......*........................
        // add v11.4S, v15.4S, v1.4S                       // .......*.......................
        // sub v14.4S, v15.4S, v1.4S                       // .......*.......................
        // str q10, [x8]                                   // .......*.......................
        // str q11, [x8, #1024]                            // .......*.......................
        // str q12, [x8, #2048]                            // ........*......................
        // str q14, [x8, #3072]                            // ........*......................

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
.Lwntt_forward_loop:

    // Reuse one twiddle across the four parallel quadrants.
        slothy_zone2_begin:
                                                // Instructions:    38
                                                // Expected cycles: 9
                                                // Expected IPC:    4.22
                                                //
                                                // ----- cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|----
        ldr q20, [x5]                           // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q24, [x8]                           // *............................. // @slothy:reads=["ntt_x8_0"]
        ldr q18, [x8, #16]                      // *............................. // @slothy:reads=["ntt_x8_16"]
        ldr q22, [x7]                           // *............................. // @slothy:reads=["ntt_x7_0"]
        sub v3.4S, v20.4S, v24.4S               // .*............................
        add v2.4S, v20.4S, v24.4S               // .*............................
        ldr q20, [x5, #16]                      // .*............................ // @slothy:reads=["ntt_x5_16"]
        mul v9.4S, v3.4S, v22.S[0]              // .*............................
        str q2, [x5]                            // ..*........................... // @slothy:writes=["ntt_x5_0"]
        sqrdmulh v3.4S, v3.4S, v22.S[1]         // ..*...........................
        mls v9.4S, v3.4S, v28.4S                // ..*...........................
        add v3.4S, v20.4S, v18.4S               // ..*...........................
        str q9, [x8]                            // ...*.......................... // @slothy:writes=["ntt_x8_0"]
        sub v18.4S, v20.4S, v18.4S              // ...*..........................
        ldr q19, [x8, #32]                      // ...*.......................... // @slothy:reads=["ntt_x8_32"]
        sqrdmulh v2.4S, v18.4S, v22.S[3]        // ...*..........................
        str q3, [x5, #16]                       // ....*......................... // @slothy:writes=["ntt_x5_16"]
        ldr q3, [x7, #16]                       // ....*......................... // @slothy:reads=["ntt_x7_16"]
        mul v1.4S, v18.4S, v22.S[2]             // ....*.........................
        ldr q18, [x5, #32]                      // ....*......................... // @slothy:reads=["ntt_x5_32"]
        mls v1.4S, v2.4S, v28.4S                // .....*........................
        add v20.4S, v18.4S, v19.4S              // .....*........................
        sub v14.4S, v18.4S, v19.4S              // .....*........................
        ldr q27, [x5, #48]                      // .....*........................ // @slothy:reads=["ntt_x5_48"]
        str q20, [x5, #32]                      // ......*....................... // @slothy:writes=["ntt_x5_32"]
        sqrdmulh v24.4S, v14.4S, v3.S[1]        // ......*.......................
        ldr q23, [x8, #48]                      // ......*....................... // @slothy:reads=["ntt_x8_48"]
        str q1, [x8, #16]                       // ......*....................... // @slothy:writes=["ntt_x8_16"]
        mul v9.4S, v14.4S, v3.S[0]              // .......*......................
        add v22.4S, v27.4S, v23.4S              // .......*......................
        mls v9.4S, v24.4S, v28.4S               // .......*......................
        sub v27.4S, v27.4S, v23.4S              // .......*......................
        sqrdmulh v6.4S, v27.4S, v3.S[3]         // ........*.....................
        str q9, [x8, #32]                       // ........*..................... // @slothy:writes=["ntt_x8_32"]
        mul v9.4S, v27.4S, v3.S[2]              // ........*.....................
        str q22, [x5, #48]                      // ........*..................... // @slothy:writes=["ntt_x5_48"]
        mls v9.4S, v6.4S, v28.4S                // .........*....................
        str q9, [x8, #48]                       // .........*.................... // @slothy:writes=["ntt_x8_48"]

                                                 // ------ cycle (expected) ------>
                                                 // 0                        25
                                                 // |------------------------|-----
        // ldr q22, [x7]                         // *..............................
        // ldr q20, [x5]                         // *..............................
        // ldr q24, [x8]                         // *..............................
        // add v2.4S, v20.4S, v24.4S             // .*.............................
        // sub v3.4S, v20.4S, v24.4S             // .*.............................
        // mul v9.4S, v3.4S, v22.S[0]            // .*.............................
        // sqrdmulh v3.4S, v3.4S, v22.S[1]       // ..*............................
        // mls v9.4S, v3.4S, v28.4S              // ..*............................
        // str q2, [x5]                          // ..*............................
        // str q9, [x8]                          // ...*...........................
        // ldr q20, [x5, #16]                    // .*.............................
        // ldr q18, [x8, #16]                    // *..............................
        // add v3.4S, v20.4S, v18.4S             // ..*............................
        // sub v18.4S, v20.4S, v18.4S            // ...*...........................
        // mul v1.4S, v18.4S, v22.S[2]           // ....*..........................
        // sqrdmulh v2.4S, v18.4S, v22.S[3]      // ...*...........................
        // mls v1.4S, v2.4S, v28.4S              // .....*.........................
        // str q3, [x5, #16]                     // ....*..........................
        // str q1, [x8, #16]                     // ......*........................
        // ldr q3, [x7, #16]                     // ....*..........................
        // ldr q18, [x5, #32]                    // ....*..........................
        // ldr q19, [x8, #32]                    // ...*...........................
        // add v20.4S, v18.4S, v19.4S            // .....*.........................
        // sub v14.4S, v18.4S, v19.4S            // .....*.........................
        // mul v9.4S, v14.4S, v3.S[0]            // .......*.......................
        // sqrdmulh v24.4S, v14.4S, v3.S[1]      // ......*........................
        // mls v9.4S, v24.4S, v28.4S             // .......*.......................
        // str q20, [x5, #32]                    // ......*........................
        // str q9, [x8, #32]                     // ........*......................
        // ldr q27, [x5, #48]                    // .....*.........................
        // ldr q23, [x8, #48]                    // ......*........................
        // add v22.4S, v27.4S, v23.4S            // .......*.......................
        // sub v27.4S, v27.4S, v23.4S            // .......*.......................
        // mul v9.4S, v27.4S, v3.S[2]            // ........*......................
        // sqrdmulh v6.4S, v27.4S, v3.S[3]       // ........*......................
        // mls v9.4S, v6.4S, v28.4S              // .........*.....................
        // str q22, [x5, #48]                    // ........*......................
        // str q9, [x8, #48]                     // .........*.....................

        slothy_zone2_end:
    add x5, x5, #64
    add x8, x8, #64
    add x7, x7, #32
    subs x10, x10, #64
    b.ne .Lwntt_forward_loop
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
.Lwntt_forward_reduced_loop:

    // Reuse one twiddle across the four parallel quadrants.
        slothy_zone3_begin:
                                                 // Instructions:    46
                                                 // Expected cycles: 11
                                                 // Expected IPC:    4.18
                                                 //
                                                 // ----- cycle (expected) ------>
                                                 // 0                        25
                                                 // |------------------------|----
        ldr q2, [x5]                             // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q10, [x8]                            // *............................. // @slothy:reads=["ntt_x8_0"]
        ldr q7, [x7]                             // *............................. // @slothy:reads=["ntt_x7_0"]
        ldr q11, [x8, #16]                       // *............................. // @slothy:reads=["ntt_x8_16"]
        add v9.4S, v2.4S, v10.4S                 // .*............................
        sub v20.4S, v2.4S, v10.4S                // .*............................
        sqrdmulh v12.4S, v20.4S, v7.S[1]         // .*............................
        srshr v3.4S, v9.4S, #25                  // .*............................
        mul v1.4S, v20.4S, v7.S[0]               // ..*...........................
        mls v1.4S, v12.4S, v28.4S                // ..*...........................
        mls v9.4S, v3.4S, v28.4S                 // ..*...........................
        str q1, [x8]                             // ..*........................... // @slothy:writes=["ntt_x8_0"]
        ldr q1, [x5, #16]                        // ...*.......................... // @slothy:reads=["ntt_x5_16"]
        str q9, [x5]                             // ...*.......................... // @slothy:writes=["ntt_x5_0"]
        add v24.4S, v1.4S, v11.4S                // ...*..........................
        sub v3.4S, v1.4S, v11.4S                 // ...*..........................
        ldr q27, [x7, #16]                       // ....*......................... // @slothy:reads=["ntt_x7_16"]
        ldr q0, [x5, #32]                        // ....*......................... // @slothy:reads=["ntt_x5_32"]
        ldr q9, [x8, #32]                        // ....*......................... // @slothy:reads=["ntt_x8_32"]
        sqrdmulh v23.4S, v3.4S, v7.S[3]          // ....*.........................
        mul v20.4S, v3.4S, v7.S[2]               // .....*........................
        add v1.4S, v0.4S, v9.4S                  // .....*........................
        mls v20.4S, v23.4S, v28.4S               // .....*........................
        srshr v23.4S, v24.4S, #25                // .....*........................
        mls v24.4S, v23.4S, v28.4S               // ......*.......................
        sub v23.4S, v0.4S, v9.4S                 // ......*.......................
        mul v2.4S, v23.4S, v27.S[0]              // ......*.......................
        str q20, [x8, #16]                       // ......*....................... // @slothy:writes=["ntt_x8_16"]
        str q24, [x5, #16]                       // .......*...................... // @slothy:writes=["ntt_x5_16"]
        sqrdmulh v15.4S, v23.4S, v27.S[1]        // .......*......................
        srshr v23.4S, v1.4S, #25                 // .......*......................
        ldr q8, [x5, #48]                        // .......*...................... // @slothy:reads=["ntt_x5_48"]
        ldr q6, [x8, #48]                        // ........*..................... // @slothy:reads=["ntt_x8_48"]
        mls v1.4S, v23.4S, v28.4S                // ........*.....................
        mls v2.4S, v15.4S, v28.4S                // ........*.....................
        sub v22.4S, v8.4S, v6.4S                 // ........*.....................
        add v9.4S, v8.4S, v6.4S                  // .........*....................
        str q1, [x5, #32]                        // .........*.................... // @slothy:writes=["ntt_x5_32"]
        sqrdmulh v18.4S, v22.4S, v27.S[3]        // .........*....................
        mul v20.4S, v22.4S, v27.S[2]             // .........*....................
        str q2, [x8, #32]                        // ..........*................... // @slothy:writes=["ntt_x8_32"]
        srshr v2.4S, v9.4S, #25                  // ..........*...................
        mls v20.4S, v18.4S, v28.4S               // ..........*...................
        mls v9.4S, v2.4S, v28.4S                 // ..........*...................
        str q20, [x8, #48]                       // ...........*.................. // @slothy:writes=["ntt_x8_48"]
        str q9, [x5, #48]                        // ...........*.................. // @slothy:writes=["ntt_x5_48"]

                                                  // ------ cycle (expected) ------>
                                                  // 0                        25
                                                  // |------------------------|-----
        // ldr q7, [x7]                           // *..............................
        // ldr q2, [x5]                           // *..............................
        // ldr q10, [x8]                          // *..............................
        // add v9.4S, v2.4S, v10.4S               // .*.............................
        // sub v20.4S, v2.4S, v10.4S              // .*.............................
        // mul v1.4S, v20.4S, v7.S[0]             // ..*............................
        // sqrdmulh v12.4S, v20.4S, v7.S[1]       // .*.............................
        // mls v1.4S, v12.4S, v28.4S              // ..*............................
        // srshr v3.4S, v9.4S, #25                // .*.............................
        // mls v9.4S, v3.4S, v28.4S               // ..*............................
        // str q9, [x5]                           // ...*...........................
        // str q1, [x8]                           // ..*............................
        // ldr q1, [x5, #16]                      // ...*...........................
        // ldr q11, [x8, #16]                     // *..............................
        // add v24.4S, v1.4S, v11.4S              // ...*...........................
        // sub v3.4S, v1.4S, v11.4S               // ...*...........................
        // mul v20.4S, v3.4S, v7.S[2]             // .....*.........................
        // sqrdmulh v23.4S, v3.4S, v7.S[3]        // ....*..........................
        // mls v20.4S, v23.4S, v28.4S             // .....*.........................
        // srshr v23.4S, v24.4S, #25              // .....*.........................
        // mls v24.4S, v23.4S, v28.4S             // ......*........................
        // str q24, [x5, #16]                     // .......*.......................
        // str q20, [x8, #16]                     // ......*........................
        // ldr q27, [x7, #16]                     // ....*..........................
        // ldr q0, [x5, #32]                      // ....*..........................
        // ldr q9, [x8, #32]                      // ....*..........................
        // add v1.4S, v0.4S, v9.4S                // .....*.........................
        // sub v23.4S, v0.4S, v9.4S               // ......*........................
        // mul v2.4S, v23.4S, v27.S[0]            // ......*........................
        // sqrdmulh v15.4S, v23.4S, v27.S[1]      // .......*.......................
        // mls v2.4S, v15.4S, v28.4S              // ........*......................
        // srshr v23.4S, v1.4S, #25               // .......*.......................
        // mls v1.4S, v23.4S, v28.4S              // ........*......................
        // str q1, [x5, #32]                      // .........*.....................
        // str q2, [x8, #32]                      // ..........*....................
        // ldr q8, [x5, #48]                      // .......*.......................
        // ldr q6, [x8, #48]                      // ........*......................
        // add v9.4S, v8.4S, v6.4S                // .........*.....................
        // sub v22.4S, v8.4S, v6.4S               // ........*......................
        // mul v20.4S, v22.4S, v27.S[2]           // .........*.....................
        // sqrdmulh v18.4S, v22.4S, v27.S[3]      // .........*.....................
        // mls v20.4S, v18.4S, v28.4S             // ..........*....................
        // srshr v2.4S, v9.4S, #25                // ..........*....................
        // mls v9.4S, v2.4S, v28.4S               // ..........*....................
        // str q9, [x5, #48]                      // ...........*...................
        // str q20, [x8, #48]                     // ...........*...................

        slothy_zone3_end:
    add x5, x5, #64
    add x8, x8, #64
    add x7, x7, #32
    subs x10, x10, #64
    b.ne .Lwntt_forward_reduced_loop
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
.Lwntt_inverse_loop:

    // Reuse one twiddle across the four parallel quadrants.
        slothy_zone4_begin:
                                                // Instructions:    38
                                                // Expected cycles: 9
                                                // Expected IPC:    4.22
                                                //
                                                // ----- cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|----
        ldr q22, [x7]                           // *............................. // @slothy:reads=["ntt_x7_0"]
        ldr q24, [x8]                           // *............................. // @slothy:reads=["ntt_x8_0"]
        ldr q20, [x5, #16]                      // *............................. // @slothy:reads=["ntt_x5_16"]
        ldr q2, [x5]                            // *............................. // @slothy:reads=["ntt_x5_0"]
        sqrdmulh v3.4S, v24.4S, v22.S[1]        // .*............................
        mul v9.4S, v24.4S, v22.S[0]             // .*............................
        mls v9.4S, v3.4S, v28.4S                // .*............................
        ldr q3, [x8, #16]                       // .*............................ // @slothy:reads=["ntt_x8_16"]
        add v1.4S, v2.4S, v9.4S                 // ..*...........................
        sub v7.4S, v2.4S, v9.4S                 // ..*...........................
        str q1, [x5]                            // ..*........................... // @slothy:writes=["ntt_x5_0"]
        str q7, [x8]                            // ..*........................... // @slothy:writes=["ntt_x8_0"]
        ldr q7, [x7, #16]                       // ...*.......................... // @slothy:reads=["ntt_x7_16"]
        ldr q23, [x8, #32]                      // ...*.......................... // @slothy:reads=["ntt_x8_32"]
        sqrdmulh v12.4S, v3.4S, v22.S[3]        // ...*..........................
        mul v9.4S, v3.4S, v22.S[2]              // ...*..........................
        ldr q22, [x5, #32]                      // ....*......................... // @slothy:reads=["ntt_x5_32"]
        mls v9.4S, v12.4S, v28.4S               // ....*.........................
        sqrdmulh v27.4S, v23.4S, v7.S[1]        // ....*.........................
        add v24.4S, v20.4S, v9.4S               // ....*.........................
        sub v10.4S, v20.4S, v9.4S               // .....*........................
        mul v1.4S, v23.4S, v7.S[0]              // .....*........................
        str q24, [x5, #16]                      // .....*........................ // @slothy:writes=["ntt_x5_16"]
        ldr q16, [x8, #48]                      // .....*........................ // @slothy:reads=["ntt_x8_48"]
        mls v1.4S, v27.4S, v28.4S               // ......*.......................
        str q10, [x8, #16]                      // ......*....................... // @slothy:writes=["ntt_x8_16"]
        sqrdmulh v3.4S, v16.4S, v7.S[3]         // ......*.......................
        add v5.4S, v22.4S, v1.4S                // ......*.......................
        mul v20.4S, v16.4S, v7.S[2]             // .......*......................
        str q5, [x5, #32]                       // .......*...................... // @slothy:writes=["ntt_x5_32"]
        mls v20.4S, v3.4S, v28.4S               // .......*......................
        sub v3.4S, v22.4S, v1.4S                // .......*......................
        ldr q1, [x5, #48]                       // ........*..................... // @slothy:reads=["ntt_x5_48"]
        str q3, [x8, #32]                       // ........*..................... // @slothy:writes=["ntt_x8_32"]
        add v6.4S, v1.4S, v20.4S                // ........*.....................
        sub v22.4S, v1.4S, v20.4S               // ........*.....................
        str q6, [x5, #48]                       // .........*.................... // @slothy:writes=["ntt_x5_48"]
        str q22, [x8, #48]                      // .........*.................... // @slothy:writes=["ntt_x8_48"]

                                                 // ------ cycle (expected) ------>
                                                 // 0                        25
                                                 // |------------------------|-----
        // ldr q22, [x7]                         // *..............................
        // ldr q2, [x5]                          // *..............................
        // ldr q24, [x8]                         // *..............................
        // mul v9.4S, v24.4S, v22.S[0]           // .*.............................
        // sqrdmulh v3.4S, v24.4S, v22.S[1]      // .*.............................
        // mls v9.4S, v3.4S, v28.4S              // .*.............................
        // add v1.4S, v2.4S, v9.4S               // ..*............................
        // sub v7.4S, v2.4S, v9.4S               // ..*............................
        // str q1, [x5]                          // ..*............................
        // str q7, [x8]                          // ..*............................
        // ldr q20, [x5, #16]                    // *..............................
        // ldr q3, [x8, #16]                     // .*.............................
        // mul v9.4S, v3.4S, v22.S[2]            // ...*...........................
        // sqrdmulh v12.4S, v3.4S, v22.S[3]      // ...*...........................
        // mls v9.4S, v12.4S, v28.4S             // ....*..........................
        // add v24.4S, v20.4S, v9.4S             // ....*..........................
        // sub v10.4S, v20.4S, v9.4S             // .....*.........................
        // str q24, [x5, #16]                    // .....*.........................
        // str q10, [x8, #16]                    // ......*........................
        // ldr q7, [x7, #16]                     // ...*...........................
        // ldr q22, [x5, #32]                    // ....*..........................
        // ldr q23, [x8, #32]                    // ...*...........................
        // mul v1.4S, v23.4S, v7.S[0]            // .....*.........................
        // sqrdmulh v27.4S, v23.4S, v7.S[1]      // ....*..........................
        // mls v1.4S, v27.4S, v28.4S             // ......*........................
        // add v5.4S, v22.4S, v1.4S              // ......*........................
        // sub v3.4S, v22.4S, v1.4S              // .......*.......................
        // str q5, [x5, #32]                     // .......*.......................
        // str q3, [x8, #32]                     // ........*......................
        // ldr q1, [x5, #48]                     // ........*......................
        // ldr q16, [x8, #48]                    // .....*.........................
        // mul v20.4S, v16.4S, v7.S[2]           // .......*.......................
        // sqrdmulh v3.4S, v16.4S, v7.S[3]       // ......*........................
        // mls v20.4S, v3.4S, v28.4S             // .......*.......................
        // add v6.4S, v1.4S, v20.4S              // ........*......................
        // sub v22.4S, v1.4S, v20.4S             // ........*......................
        // str q6, [x5, #48]                     // .........*.....................
        // str q22, [x8, #48]                    // .........*.....................

        slothy_zone4_end:
    add x5, x5, #64
    add x8, x8, #64
    add x7, x7, #32
    subs x10, x10, #64
    b.ne .Lwntt_inverse_loop
    mov x5, x8
    subs x9, x9, #1
    b.ne .Lwntt_inverse_group
    ret
.Lwntt_spectral_00000000:

    // Keep the smallest transforms and the point products in quadrant lanes.
        slothy_zone5_begin:
                                                // Instructions:    189
                                                // Expected cycles: 47
                                                // Expected IPC:    4.02
                                                //
                                                // -------------- cycle (expected) -------------->
                                                // 0                        25
                                                // |------------------------|---------------------
        ldr q17, [x5]                           // *.............................................. // @slothy:reads=["ntt_x5_0"]
        ldr q14, [x5, #64]                      // *.............................................. // @slothy:reads=["ntt_x5_64"]
        ldr q6, [x5, #80]                       // *.............................................. // @slothy:reads=["ntt_x5_80"]
        ldr q23, [x5, #16]                      // *.............................................. // @slothy:reads=["ntt_x5_16"]
        ldr q0, [x5, #112]                      // .*............................................. // @slothy:reads=["ntt_x5_112"]
        ldr q24, [x5, #48]                      // .*............................................. // @slothy:reads=["ntt_x5_48"]
        ldr q21, [x5, #96]                      // .*............................................. // @slothy:reads=["ntt_x5_96"]
        ldr d22, [x7]                           // .*............................................. // @slothy:reads=["ntt_x7_0"]
        add v15.4S, v17.4S, v14.4S              // ..*............................................
        sub v5.4S, v17.4S, v14.4S               // ..*............................................
        ldr d18, [x7, #40]                      // ..*............................................ // @slothy:reads=["ntt_x7_40"]
        ldr d4, [x7, #16]                       // ..*............................................ // @slothy:reads=["ntt_x7_16"]
        add v17.4S, v23.4S, v6.4S               // ...*...........................................
        sub v6.4S, v23.4S, v6.4S                // ...*...........................................
        ldr d19, [x7, #32]                      // ...*........................................... // @slothy:reads=["ntt_x7_32"]
        ldr d7, [x7, #8]                        // ...*........................................... // @slothy:reads=["ntt_x7_8"]
        sub v13.4S, v24.4S, v0.4S               // ....*..........................................
        ldr q2, [x8, #16]                       // ....*.......................................... // @slothy:reads=["ntt_x8_16"]
        mul v9.4S, v6.4S, v22.S[0]              // ....*..........................................
        ldr d27, [x7, #48]                      // ....*.......................................... // @slothy:reads=["ntt_x7_48"]
        ldr d16, [x7, #56]                      // .....*......................................... // @slothy:reads=["ntt_x7_56"]
        sqrdmulh v20.4S, v6.4S, v22.S[1]        // .....*.........................................
        ldr d8, [x7, #24]                       // .....*......................................... // @slothy:reads=["ntt_x7_24"]
        sqrdmulh v6.4S, v13.4S, v4.S[1]         // .....*.........................................
        mul v1.4S, v13.4S, v4.S[0]              // ......*........................................
        ldr q13, [x5, #32]                      // ......*........................................ // @slothy:reads=["ntt_x5_32"]
        mls v9.4S, v20.4S, v28.4S               // ......*........................................
        mls v1.4S, v6.4S, v28.4S                // ......*........................................
        sub v6.4S, v13.4S, v21.4S               // .......*.......................................
        add v12.4S, v13.4S, v21.4S              // .......*.......................................
        mul v20.4S, v6.4S, v7.S[0]              // .......*.......................................
        add v21.4S, v24.4S, v0.4S               // .......*.......................................
        add v13.4S, v17.4S, v21.4S              // ........*......................................
        sqrdmulh v6.4S, v6.4S, v7.S[1]          // ........*......................................
        sub v17.4S, v17.4S, v21.4S              // ........*......................................
        add v0.4S, v15.4S, v12.4S               // ........*......................................
        sub v15.4S, v15.4S, v12.4S              // .........*.....................................
        sqrdmulh v3.4S, v17.4S, v8.S[1]         // .........*.....................................
        sub v12.4S, v9.4S, v1.4S                // .........*.....................................
        sub v11.4S, v0.4S, v13.4S               // .........*.....................................
        mls v20.4S, v6.4S, v28.4S               // ..........*....................................
        add v6.4S, v9.4S, v1.4S                 // ..........*....................................
        mul v24.4S, v17.4S, v8.S[0]             // ..........*....................................
        mls v24.4S, v3.4S, v28.4S               // ..........*....................................
        add v3.4S, v0.4S, v13.4S                // ...........*...................................
        ldr q13, [x8]                           // ...........*................................... // @slothy:reads=["ntt_x8_0"]
        add v14.4S, v5.4S, v20.4S               // ...........*...................................
        sub v21.4S, v5.4S, v20.4S               // ...........*...................................
        sqrdmulh v5.4S, v12.4S, v8.S[1]         // ............*..................................
        mul v1.4S, v12.4S, v8.S[0]              // ............*..................................
        sub v23.4S, v14.4S, v6.4S               // ............*..................................
        add v9.4S, v15.4S, v24.4S               // ............*..................................
        sub v20.4S, v15.4S, v24.4S              // .............*.................................
        add v24.4S, v14.4S, v6.4S               // .............*.................................
        mls v1.4S, v5.4S, v28.4S                // .............*.................................
        ldr q5, [x8, #112]                      // .............*................................. // @slothy:reads=["ntt_x8_112"]
        ldr q0, [x8, #48]                       // ..............*................................ // @slothy:reads=["ntt_x8_48"]
        ldr q17, [x8, #64]                      // ..............*................................ // @slothy:reads=["ntt_x8_64"]
        ldr q6, [x8, #80]                       // ..............*................................ // @slothy:reads=["ntt_x8_80"]
        add v12.4S, v21.4S, v1.4S               // ..............*................................
        sub v10.4S, v21.4S, v1.4S               // ...............*...............................
        ldr q21, [x8, #96]                      // ...............*............................... // @slothy:reads=["ntt_x8_96"]
        ldr q1, [x8, #32]                       // ...............*............................... // @slothy:reads=["ntt_x8_32"]
        add v15.4S, v13.4S, v17.4S              // ...............*...............................
        sub v14.4S, v13.4S, v17.4S              // ................*..............................
        add v13.4S, v2.4S, v6.4S                // ................*..............................
        sub v6.4S, v2.4S, v6.4S                 // ................*..............................
        add v17.4S, v1.4S, v21.4S               // ................*..............................
        mul v2.4S, v6.4S, v22.S[0]              // .................*.............................
        sqrdmulh v6.4S, v6.4S, v22.S[1]         // .................*.............................
        mls v2.4S, v6.4S, v28.4S                // .................*.............................
        sub v6.4S, v1.4S, v21.4S                // .................*.............................
        add v21.4S, v0.4S, v5.4S                // ..................*............................
        mul v22.4S, v6.4S, v7.S[0]              // ..................*............................
        sqrdmulh v6.4S, v6.4S, v7.S[1]          // ..................*............................
        mls v22.4S, v6.4S, v28.4S               // ..................*............................
        sub v6.4S, v0.4S, v5.4S                 // ...................*...........................
        add v0.4S, v15.4S, v17.4S               // ...................*...........................
        mul v7.4S, v6.4S, v4.S[0]               // ...................*...........................
        sub v5.4S, v15.4S, v17.4S               // ...................*...........................
        add v17.4S, v13.4S, v21.4S              // ....................*..........................
        sqrdmulh v6.4S, v6.4S, v4.S[1]          // ....................*..........................
        add v15.4S, v14.4S, v22.4S              // ....................*..........................
        mls v7.4S, v6.4S, v28.4S                // ....................*..........................
        sub v6.4S, v13.4S, v21.4S               // .....................*.........................
        sub v13.4S, v14.4S, v22.4S              // .....................*.........................
        mul v1.4S, v6.4S, v8.S[0]               // .....................*.........................
        sqrdmulh v6.4S, v6.4S, v8.S[1]          // .....................*.........................
        add v21.4S, v2.4S, v7.4S                // ......................*........................
        mls v1.4S, v6.4S, v28.4S                // ......................*........................
        sub v6.4S, v2.4S, v7.4S                 // ......................*........................
        mul v7.4S, v6.4S, v8.S[0]               // ......................*........................
        sqrdmulh v6.4S, v6.4S, v8.S[1]          // .......................*.......................
        add v4.4S, v5.4S, v1.4S                 // .......................*.......................
        sub v14.4S, v5.4S, v1.4S                // .......................*.......................
        sub v5.4S, v15.4S, v21.4S               // .......................*.......................
        mls v7.4S, v6.4S, v28.4S                // ........................*......................
        add v6.4S, v0.4S, v17.4S                // ........................*......................
        sub v17.4S, v0.4S, v17.4S               // ........................*......................
        add v0.4S, v15.4S, v21.4S               // ........................*......................
        sqdmulh v21.4S, v3.4S, v6.4S            // .........................*.....................
        mul v6.4S, v6.4S, v29.4S                // .........................*.....................
        add v15.4S, v13.4S, v7.4S               // .........................*.....................
        sub v13.4S, v13.4S, v7.4S               // .........................*.....................
        mul v6.4S, v6.4S, v3.4S                 // ..........................*....................
        sqdmulh v6.4S, v6.4S, v28.4S            // ..........................*....................
        shsub v8.4S, v21.4S, v6.4S              // ..........................*....................
        mul v6.4S, v17.4S, v29.4S               // ..........................*....................
        sqdmulh v21.4S, v11.4S, v17.4S          // ...........................*...................
        mul v6.4S, v6.4S, v11.4S                // ...........................*...................
        sqdmulh v6.4S, v6.4S, v28.4S            // ...........................*...................
        shsub v17.4S, v21.4S, v6.4S             // ...........................*...................
        mul v6.4S, v4.4S, v29.4S                // ............................*..................
        mul v6.4S, v6.4S, v9.4S                 // ............................*..................
        sqdmulh v21.4S, v9.4S, v4.4S            // ............................*..................
        sqdmulh v6.4S, v6.4S, v28.4S            // ............................*..................
        shsub v11.4S, v21.4S, v6.4S             // .............................*.................
        mul v6.4S, v0.4S, v29.4S                // .............................*.................
        sqdmulh v21.4S, v24.4S, v0.4S           // .............................*.................
        mul v6.4S, v6.4S, v24.4S                // .............................*.................
        sqdmulh v6.4S, v6.4S, v28.4S            // ..............................*................
        shsub v4.4S, v21.4S, v6.4S              // ..............................*................
        mul v6.4S, v5.4S, v29.4S                // ..............................*................
        sqdmulh v21.4S, v23.4S, v5.4S           // ..............................*................
        mul v6.4S, v6.4S, v23.4S                // ...............................*...............
        sqdmulh v6.4S, v6.4S, v28.4S            // ...............................*...............
        shsub v0.4S, v21.4S, v6.4S              // ...............................*...............
        mul v6.4S, v15.4S, v29.4S               // ...............................*...............
        sqdmulh v21.4S, v12.4S, v15.4S          // ................................*..............
        mul v6.4S, v6.4S, v12.4S                // ................................*..............
        sqdmulh v6.4S, v6.4S, v28.4S            // ................................*..............
        shsub v5.4S, v21.4S, v6.4S              // ................................*..............
        mul v6.4S, v13.4S, v29.4S               // .................................*.............
        sqdmulh v21.4S, v10.4S, v13.4S          // .................................*.............
        mul v6.4S, v6.4S, v10.4S                // .................................*.............
        sqdmulh v6.4S, v6.4S, v28.4S            // .................................*.............
        shsub v15.4S, v21.4S, v6.4S             // ..................................*............
        mul v6.4S, v14.4S, v29.4S               // ..................................*............
        sqdmulh v21.4S, v20.4S, v14.4S          // ..................................*............
        mul v6.4S, v6.4S, v20.4S                // ..................................*............
        add v13.4S, v8.4S, v17.4S               // ...................................*...........
        sub v8.4S, v8.4S, v17.4S                // ...................................*...........
        sqdmulh v6.4S, v6.4S, v28.4S            // ...................................*...........
        shsub v14.4S, v21.4S, v6.4S             // ...................................*...........
        add v21.4S, v5.4S, v15.4S               // ....................................*..........
        sub v5.4S, v5.4S, v15.4S                // ....................................*..........
        sqrdmulh v6.4S, v5.4S, v16.S[1]         // ....................................*..........
        add v17.4S, v11.4S, v14.4S              // ....................................*..........
        mul v23.4S, v5.4S, v16.S[0]             // .....................................*.........
        add v15.4S, v13.4S, v17.4S              // .....................................*.........
        mls v23.4S, v6.4S, v28.4S               // .....................................*.........
        sub v6.4S, v11.4S, v14.4S               // .....................................*.........
        mul v10.4S, v6.4S, v16.S[0]             // ......................................*........
        add v14.4S, v4.4S, v0.4S                // ......................................*........
        sub v0.4S, v4.4S, v0.4S                 // ......................................*........
        sqrdmulh v6.4S, v6.4S, v16.S[1]         // ......................................*........
        mls v10.4S, v6.4S, v28.4S               // .......................................*.......
        add v6.4S, v0.4S, v23.4S                // .......................................*.......
        mul v16.4S, v6.4S, v19.S[0]             // .......................................*.......
        sqrdmulh v6.4S, v6.4S, v19.S[1]         // .......................................*.......
        sub v4.4S, v13.4S, v17.4S               // ........................................*......
        add v13.4S, v8.4S, v10.4S               // ........................................*......
        sub v8.4S, v8.4S, v10.4S                // ........................................*......
        add v17.4S, v14.4S, v21.4S              // ........................................*......
        sub v21.4S, v14.4S, v21.4S              // .........................................*.....
        mls v16.4S, v6.4S, v28.4S               // .........................................*.....
        sqrdmulh v6.4S, v21.4S, v18.S[1]        // .........................................*.....
        mul v19.4S, v21.4S, v18.S[0]            // .........................................*.....
        sub v14.4S, v0.4S, v23.4S               // ..........................................*....
        sub v5.4S, v15.4S, v17.4S               // ..........................................*....
        add v0.4S, v15.4S, v17.4S               // ..........................................*....
        mls v19.4S, v6.4S, v28.4S               // ..........................................*....
        str q5, [x5, #64]                       // ...........................................*... // @slothy:writes=["ntt_x5_64"]
        add v15.4S, v13.4S, v16.4S              // ...........................................*...
        sub v13.4S, v13.4S, v16.4S              // ...........................................*...
        sqrdmulh v6.4S, v14.4S, v27.S[1]        // ...........................................*...
        str q0, [x5]                            // ............................................*.. // @slothy:writes=["ntt_x5_0"]
        str q15, [x5, #16]                      // ............................................*.. // @slothy:writes=["ntt_x5_16"]
        mul v7.4S, v14.4S, v27.S[0]             // ............................................*..
        str q13, [x5, #80]                      // ............................................*.. // @slothy:writes=["ntt_x5_80"]
        sub v21.4S, v4.4S, v19.4S               // .............................................*.
        add v17.4S, v4.4S, v19.4S               // .............................................*.
        mls v7.4S, v6.4S, v28.4S                // .............................................*.
        str q21, [x5, #96]                      // .............................................*. // @slothy:writes=["ntt_x5_96"]
        str q17, [x5, #32]                      // ..............................................* // @slothy:writes=["ntt_x5_32"]
        add v6.4S, v8.4S, v7.4S                 // ..............................................*
        sub v4.4S, v8.4S, v7.4S                 // ..............................................*
        str q6, [x5, #48]                       // ..............................................* // @slothy:writes=["ntt_x5_48"]
        str q4, [x5, #112]                      // ...............................................* // @slothy:writes=["ntt_x5_112"]

                                                 // -------------- cycle (expected) --------------->
                                                 // 0                        25
                                                 // |------------------------|----------------------
        // ldr d22, [x7]                         // .*..............................................
        // ldr d7, [x7, #8]                      // ...*............................................
        // ldr d4, [x7, #16]                     // ..*.............................................
        // ldr d8, [x7, #24]                     // .....*..........................................
        // ldr d19, [x7, #32]                    // ...*............................................
        // ldr d18, [x7, #40]                    // ..*.............................................
        // ldr d27, [x7, #48]                    // ....*...........................................
        // ldr d16, [x7, #56]                    // .....*..........................................
        // ldr q17, [x5]                         // *...............................................
        // ldr q23, [x5, #16]                    // *...............................................
        // ldr q13, [x5, #32]                    // ......*.........................................
        // ldr q24, [x5, #48]                    // .*..............................................
        // ldr q14, [x5, #64]                    // *...............................................
        // ldr q6, [x5, #80]                     // *...............................................
        // ldr q21, [x5, #96]                    // .*..............................................
        // ldr q0, [x5, #112]                    // .*..............................................
        // add v15.4S, v17.4S, v14.4S            // ..*.............................................
        // sub v5.4S, v17.4S, v14.4S             // ..*.............................................
        // add v17.4S, v23.4S, v6.4S             // ...*............................................
        // sub v6.4S, v23.4S, v6.4S              // ...*............................................
        // mul v9.4S, v6.4S, v22.S[0]            // ....*...........................................
        // sqrdmulh v20.4S, v6.4S, v22.S[1]      // .....*..........................................
        // mls v9.4S, v20.4S, v28.4S             // ......*.........................................
        // add v12.4S, v13.4S, v21.4S            // .......*........................................
        // sub v6.4S, v13.4S, v21.4S             // .......*........................................
        // mul v20.4S, v6.4S, v7.S[0]            // .......*........................................
        // sqrdmulh v6.4S, v6.4S, v7.S[1]        // ........*.......................................
        // mls v20.4S, v6.4S, v28.4S             // ..........*.....................................
        // add v21.4S, v24.4S, v0.4S             // .......*........................................
        // sub v13.4S, v24.4S, v0.4S             // ....*...........................................
        // mul v1.4S, v13.4S, v4.S[0]            // ......*.........................................
        // sqrdmulh v6.4S, v13.4S, v4.S[1]       // .....*..........................................
        // mls v1.4S, v6.4S, v28.4S              // ......*.........................................
        // add v0.4S, v15.4S, v12.4S             // ........*.......................................
        // sub v15.4S, v15.4S, v12.4S            // .........*......................................
        // add v13.4S, v17.4S, v21.4S            // ........*.......................................
        // sub v17.4S, v17.4S, v21.4S            // ........*.......................................
        // mul v24.4S, v17.4S, v8.S[0]           // ..........*.....................................
        // sqrdmulh v3.4S, v17.4S, v8.S[1]       // .........*......................................
        // mls v24.4S, v3.4S, v28.4S             // ..........*.....................................
        // add v14.4S, v5.4S, v20.4S             // ...........*....................................
        // sub v21.4S, v5.4S, v20.4S             // ...........*....................................
        // add v6.4S, v9.4S, v1.4S               // ..........*.....................................
        // sub v12.4S, v9.4S, v1.4S              // .........*......................................
        // mul v1.4S, v12.4S, v8.S[0]            // ............*...................................
        // sqrdmulh v5.4S, v12.4S, v8.S[1]       // ............*...................................
        // mls v1.4S, v5.4S, v28.4S              // .............*..................................
        // add v3.4S, v0.4S, v13.4S              // ...........*....................................
        // sub v11.4S, v0.4S, v13.4S             // .........*......................................
        // add v9.4S, v15.4S, v24.4S             // ............*...................................
        // sub v20.4S, v15.4S, v24.4S            // .............*..................................
        // add v24.4S, v14.4S, v6.4S             // .............*..................................
        // sub v23.4S, v14.4S, v6.4S             // ............*...................................
        // add v12.4S, v21.4S, v1.4S             // ..............*.................................
        // sub v10.4S, v21.4S, v1.4S             // ...............*................................
        // ldr q13, [x8]                         // ...........*....................................
        // ldr q2, [x8, #16]                     // ....*...........................................
        // ldr q1, [x8, #32]                     // ...............*................................
        // ldr q0, [x8, #48]                     // ..............*.................................
        // ldr q17, [x8, #64]                    // ..............*.................................
        // ldr q6, [x8, #80]                     // ..............*.................................
        // ldr q21, [x8, #96]                    // ...............*................................
        // ldr q5, [x8, #112]                    // .............*..................................
        // add v15.4S, v13.4S, v17.4S            // ...............*................................
        // sub v14.4S, v13.4S, v17.4S            // ................*...............................
        // add v13.4S, v2.4S, v6.4S              // ................*...............................
        // sub v6.4S, v2.4S, v6.4S               // ................*...............................
        // mul v2.4S, v6.4S, v22.S[0]            // .................*..............................
        // sqrdmulh v6.4S, v6.4S, v22.S[1]       // .................*..............................
        // mls v2.4S, v6.4S, v28.4S              // .................*..............................
        // add v17.4S, v1.4S, v21.4S             // ................*...............................
        // sub v6.4S, v1.4S, v21.4S              // .................*..............................
        // mul v22.4S, v6.4S, v7.S[0]            // ..................*.............................
        // sqrdmulh v6.4S, v6.4S, v7.S[1]        // ..................*.............................
        // mls v22.4S, v6.4S, v28.4S             // ..................*.............................
        // add v21.4S, v0.4S, v5.4S              // ..................*.............................
        // sub v6.4S, v0.4S, v5.4S               // ...................*............................
        // mul v7.4S, v6.4S, v4.S[0]             // ...................*............................
        // sqrdmulh v6.4S, v6.4S, v4.S[1]        // ....................*...........................
        // mls v7.4S, v6.4S, v28.4S              // ....................*...........................
        // add v0.4S, v15.4S, v17.4S             // ...................*............................
        // sub v5.4S, v15.4S, v17.4S             // ...................*............................
        // add v17.4S, v13.4S, v21.4S            // ....................*...........................
        // sub v6.4S, v13.4S, v21.4S             // .....................*..........................
        // mul v1.4S, v6.4S, v8.S[0]             // .....................*..........................
        // sqrdmulh v6.4S, v6.4S, v8.S[1]        // .....................*..........................
        // mls v1.4S, v6.4S, v28.4S              // ......................*.........................
        // add v15.4S, v14.4S, v22.4S            // ....................*...........................
        // sub v13.4S, v14.4S, v22.4S            // .....................*..........................
        // add v21.4S, v2.4S, v7.4S              // ......................*.........................
        // sub v6.4S, v2.4S, v7.4S               // ......................*.........................
        // mul v7.4S, v6.4S, v8.S[0]             // ......................*.........................
        // sqrdmulh v6.4S, v6.4S, v8.S[1]        // .......................*........................
        // mls v7.4S, v6.4S, v28.4S              // ........................*.......................
        // add v6.4S, v0.4S, v17.4S              // ........................*.......................
        // sub v17.4S, v0.4S, v17.4S             // ........................*.......................
        // add v4.4S, v5.4S, v1.4S               // .......................*........................
        // sub v14.4S, v5.4S, v1.4S              // .......................*........................
        // add v0.4S, v15.4S, v21.4S             // ........................*.......................
        // sub v5.4S, v15.4S, v21.4S             // .......................*........................
        // add v15.4S, v13.4S, v7.4S             // .........................*......................
        // sub v13.4S, v13.4S, v7.4S             // .........................*......................
        // sqdmulh v21.4S, v3.4S, v6.4S          // .........................*......................
        // mul v6.4S, v6.4S, v29.4S              // .........................*......................
        // mul v6.4S, v6.4S, v3.4S               // ..........................*.....................
        // sqdmulh v6.4S, v6.4S, v28.4S          // ..........................*.....................
        // shsub v8.4S, v21.4S, v6.4S            // ..........................*.....................
        // sqdmulh v21.4S, v11.4S, v17.4S        // ...........................*....................
        // mul v6.4S, v17.4S, v29.4S             // ..........................*.....................
        // mul v6.4S, v6.4S, v11.4S              // ...........................*....................
        // sqdmulh v6.4S, v6.4S, v28.4S          // ...........................*....................
        // shsub v17.4S, v21.4S, v6.4S           // ...........................*....................
        // sqdmulh v21.4S, v9.4S, v4.4S          // ............................*...................
        // mul v6.4S, v4.4S, v29.4S              // ............................*...................
        // mul v6.4S, v6.4S, v9.4S               // ............................*...................
        // sqdmulh v6.4S, v6.4S, v28.4S          // ............................*...................
        // shsub v11.4S, v21.4S, v6.4S           // .............................*..................
        // sqdmulh v21.4S, v20.4S, v14.4S        // ..................................*.............
        // mul v6.4S, v14.4S, v29.4S             // ..................................*.............
        // mul v6.4S, v6.4S, v20.4S              // ..................................*.............
        // sqdmulh v6.4S, v6.4S, v28.4S          // ...................................*............
        // shsub v14.4S, v21.4S, v6.4S           // ...................................*............
        // sqdmulh v21.4S, v24.4S, v0.4S         // .............................*..................
        // mul v6.4S, v0.4S, v29.4S              // .............................*..................
        // mul v6.4S, v6.4S, v24.4S              // .............................*..................
        // sqdmulh v6.4S, v6.4S, v28.4S          // ..............................*.................
        // shsub v4.4S, v21.4S, v6.4S            // ..............................*.................
        // sqdmulh v21.4S, v23.4S, v5.4S         // ..............................*.................
        // mul v6.4S, v5.4S, v29.4S              // ..............................*.................
        // mul v6.4S, v6.4S, v23.4S              // ...............................*................
        // sqdmulh v6.4S, v6.4S, v28.4S          // ...............................*................
        // shsub v0.4S, v21.4S, v6.4S            // ...............................*................
        // sqdmulh v21.4S, v12.4S, v15.4S        // ................................*...............
        // mul v6.4S, v15.4S, v29.4S             // ...............................*................
        // mul v6.4S, v6.4S, v12.4S              // ................................*...............
        // sqdmulh v6.4S, v6.4S, v28.4S          // ................................*...............
        // shsub v5.4S, v21.4S, v6.4S            // ................................*...............
        // sqdmulh v21.4S, v10.4S, v13.4S        // .................................*..............
        // mul v6.4S, v13.4S, v29.4S             // .................................*..............
        // mul v6.4S, v6.4S, v10.4S              // .................................*..............
        // sqdmulh v6.4S, v6.4S, v28.4S          // .................................*..............
        // shsub v15.4S, v21.4S, v6.4S           // ..................................*.............
        // add v13.4S, v8.4S, v17.4S             // ...................................*............
        // sub v8.4S, v8.4S, v17.4S              // ...................................*............
        // add v17.4S, v11.4S, v14.4S            // ....................................*...........
        // sub v6.4S, v11.4S, v14.4S             // .....................................*..........
        // add v14.4S, v4.4S, v0.4S              // ......................................*.........
        // sub v0.4S, v4.4S, v0.4S               // ......................................*.........
        // add v21.4S, v5.4S, v15.4S             // ....................................*...........
        // sub v5.4S, v5.4S, v15.4S              // ....................................*...........
        // add v15.4S, v13.4S, v17.4S            // .....................................*..........
        // sub v4.4S, v13.4S, v17.4S             // ........................................*.......
        // mul v10.4S, v6.4S, v16.S[0]           // ......................................*.........
        // sqrdmulh v6.4S, v6.4S, v16.S[1]       // ......................................*.........
        // mls v10.4S, v6.4S, v28.4S             // .......................................*........
        // add v13.4S, v8.4S, v10.4S             // ........................................*.......
        // sub v8.4S, v8.4S, v10.4S              // ........................................*.......
        // add v17.4S, v14.4S, v21.4S            // ........................................*.......
        // sub v21.4S, v14.4S, v21.4S            // .........................................*......
        // mul v23.4S, v5.4S, v16.S[0]           // .....................................*..........
        // sqrdmulh v6.4S, v5.4S, v16.S[1]       // ....................................*...........
        // mls v23.4S, v6.4S, v28.4S             // .....................................*..........
        // add v6.4S, v0.4S, v23.4S              // .......................................*........
        // sub v14.4S, v0.4S, v23.4S             // ..........................................*.....
        // add v0.4S, v15.4S, v17.4S             // ..........................................*.....
        // sub v5.4S, v15.4S, v17.4S             // ..........................................*.....
        // mul v16.4S, v6.4S, v19.S[0]           // .......................................*........
        // sqrdmulh v6.4S, v6.4S, v19.S[1]       // .......................................*........
        // mls v16.4S, v6.4S, v28.4S             // .........................................*......
        // add v15.4S, v13.4S, v16.4S            // ...........................................*....
        // sub v13.4S, v13.4S, v16.4S            // ...........................................*....
        // mul v19.4S, v21.4S, v18.S[0]          // .........................................*......
        // sqrdmulh v6.4S, v21.4S, v18.S[1]      // .........................................*......
        // mls v19.4S, v6.4S, v28.4S             // ..........................................*.....
        // add v17.4S, v4.4S, v19.4S             // .............................................*..
        // sub v21.4S, v4.4S, v19.4S             // .............................................*..
        // mul v7.4S, v14.4S, v27.S[0]           // ............................................*...
        // sqrdmulh v6.4S, v14.4S, v27.S[1]      // ...........................................*....
        // mls v7.4S, v6.4S, v28.4S              // .............................................*..
        // add v6.4S, v8.4S, v7.4S               // ..............................................*.
        // sub v4.4S, v8.4S, v7.4S               // ..............................................*.
        // str q0, [x5]                          // ............................................*...
        // str q15, [x5, #16]                    // ............................................*...
        // str q17, [x5, #32]                    // ..............................................*.
        // str q6, [x5, #48]                     // ..............................................*.
        // str q5, [x5, #64]                     // ...........................................*....
        // str q13, [x5, #80]                    // ............................................*...
        // str q21, [x5, #96]                    // .............................................*..
        // str q4, [x5, #112]                    // ...............................................*

        slothy_zone5_end:
    add x5, x5, #128
    add x8, x8, #128
    subs x9, x9, #128
    b.ne .Lwntt_spectral_00000000
    ret
.Lwntt_spectral_11000000:

    // Keep the smallest transforms and the point products in quadrant lanes.
        slothy_zone6_begin:
                                                 // Instructions:    193
                                                 // Expected cycles: 48
                                                 // Expected IPC:    4.02
                                                 //
                                                 // -------------- cycle (expected) --------------->
                                                 // 0                        25
                                                 // |------------------------|----------------------
        ldr q6, [x5, #48]                        // *............................................... // @slothy:reads=["ntt_x5_48"]
        ldr q5, [x5, #112]                       // *............................................... // @slothy:reads=["ntt_x5_112"]
        ldr q11, [x5]                            // *............................................... // @slothy:reads=["ntt_x5_0"]
        ldr q22, [x5, #64]                       // *............................................... // @slothy:reads=["ntt_x5_64"]
        ldr d23, [x7, #24]                       // .*.............................................. // @slothy:reads=["ntt_x7_24"]
        ldr d12, [x7, #16]                       // .*.............................................. // @slothy:reads=["ntt_x7_16"]
        ldr d13, [x7, #40]                       // .*.............................................. // @slothy:reads=["ntt_x7_40"]
        ldr q19, [x5, #80]                       // .*.............................................. // @slothy:reads=["ntt_x5_80"]
        add v8.4S, v6.4S, v5.4S                  // ..*.............................................
        sub v6.4S, v6.4S, v5.4S                  // ..*.............................................
        ldr q15, [x5, #16]                       // ..*............................................. // @slothy:reads=["ntt_x5_16"]
        add v0.4S, v11.4S, v22.4S                // ..*.............................................
        sub v11.4S, v11.4S, v22.4S               // ...*............................................
        ldr d2, [x7, #32]                        // ...*............................................ // @slothy:reads=["ntt_x7_32"]
        mul v1.4S, v6.4S, v12.S[0]               // ...*............................................
        ldr d3, [x7]                             // ...*............................................ // @slothy:reads=["ntt_x7_0"]
        ldr d7, [x7, #48]                        // ....*........................................... // @slothy:reads=["ntt_x7_48"]
        sqrdmulh v6.4S, v6.4S, v12.S[1]          // ....*...........................................
        ldr d27, [x7, #56]                       // ....*........................................... // @slothy:reads=["ntt_x7_56"]
        sub v21.4S, v15.4S, v19.4S               // ....*...........................................
        ldr q4, [x5, #32]                        // .....*.......................................... // @slothy:reads=["ntt_x5_32"]
        add v17.4S, v15.4S, v19.4S               // .....*..........................................
        sqrdmulh v24.4S, v21.4S, v3.S[1]         // .....*..........................................
        ldr d14, [x7, #8]                        // .....*.......................................... // @slothy:reads=["ntt_x7_8"]
        add v15.4S, v17.4S, v8.4S                // ......*.........................................
        mul v9.4S, v21.4S, v3.S[0]               // ......*.........................................
        mls v1.4S, v6.4S, v28.4S                 // ......*.........................................
        sub v6.4S, v17.4S, v8.4S                 // ......*.........................................
        ldr q8, [x5, #96]                        // .......*........................................ // @slothy:reads=["ntt_x5_96"]
        mls v9.4S, v24.4S, v28.4S                // .......*........................................
        mul v24.4S, v6.4S, v23.S[0]              // .......*........................................
        add v22.4S, v4.4S, v8.4S                 // .......*........................................
        sub v4.4S, v4.4S, v8.4S                  // ........*.......................................
        sqrdmulh v6.4S, v6.4S, v23.S[1]          // ........*.......................................
        sub v5.4S, v0.4S, v22.4S                 // ........*.......................................
        sub v21.4S, v9.4S, v1.4S                 // ........*.......................................
        sqrdmulh v16.4S, v4.4S, v14.S[1]         // .........*......................................
        mul v20.4S, v4.4S, v14.S[0]              // .........*......................................
        add v4.4S, v0.4S, v22.4S                 // .........*......................................
        mls v24.4S, v6.4S, v28.4S                // .........*......................................
        add v6.4S, v9.4S, v1.4S                  // ..........*.....................................
        add v8.4S, v4.4S, v15.4S                 // ..........*.....................................
        sub v10.4S, v4.4S, v15.4S                // ..........*.....................................
        ldr q15, [x8]                            // ..........*..................................... // @slothy:reads=["ntt_x8_0"]
        mul v1.4S, v21.4S, v23.S[0]              // ...........*....................................
        ldr q4, [x8, #64]                        // ...........*.................................... // @slothy:reads=["ntt_x8_64"]
        sqrdmulh v21.4S, v21.4S, v23.S[1]        // ...........*....................................
        sub v19.4S, v5.4S, v24.4S                // ...........*....................................
        mls v20.4S, v16.4S, v28.4S               // ............*...................................
        add v18.4S, v15.4S, v4.4S                // ............*...................................
        mls v1.4S, v21.4S, v28.4S                // ............*...................................
        ldr q21, [x8, #32]                       // ............*................................... // @slothy:reads=["ntt_x8_32"]
        add v0.4S, v11.4S, v20.4S                // .............*..................................
        sub v17.4S, v11.4S, v20.4S               // .............*..................................
        add v11.4S, v5.4S, v24.4S                // .............*..................................
        ldr q24, [x8, #16]                       // .............*.................................. // @slothy:reads=["ntt_x8_16"]
        add v20.4S, v0.4S, v6.4S                 // ..............*.................................
        sub v16.4S, v0.4S, v6.4S                 // ..............*.................................
        ldr q6, [x8, #112]                       // ..............*................................. // @slothy:reads=["ntt_x8_112"]
        ldr q0, [x8, #80]                        // ..............*................................. // @slothy:reads=["ntt_x8_80"]
        add v9.4S, v17.4S, v1.4S                 // ...............*................................
        sub v17.4S, v17.4S, v1.4S                // ...............*................................
        ldr q22, [x8, #48]                       // ...............*................................ // @slothy:reads=["ntt_x8_48"]
        ldr q5, [x8, #96]                        // ...............*................................ // @slothy:reads=["ntt_x8_96"]
        sub v4.4S, v15.4S, v4.4S                 // ................*...............................
        add v15.4S, v24.4S, v0.4S                // ................*...............................
        sub v0.4S, v24.4S, v0.4S                 // ................*...............................
        mul v24.4S, v0.4S, v3.S[0]               // ................*...............................
        sqrdmulh v0.4S, v0.4S, v3.S[1]           // .................*..............................
        mls v24.4S, v0.4S, v28.4S                // .................*..............................
        add v0.4S, v21.4S, v5.4S                 // .................*..............................
        sub v21.4S, v21.4S, v5.4S                // .................*..............................
        sqrdmulh v3.4S, v21.4S, v14.S[1]         // ..................*.............................
        mul v1.4S, v21.4S, v14.S[0]              // ..................*.............................
        add v21.4S, v22.4S, v6.4S                // ..................*.............................
        sub v6.4S, v22.4S, v6.4S                 // ..................*.............................
        add v14.4S, v18.4S, v0.4S                // ...................*............................
        sub v0.4S, v18.4S, v0.4S                 // ...................*............................
        add v5.4S, v15.4S, v21.4S                // ...................*............................
        mls v1.4S, v3.4S, v28.4S                 // ...................*............................
        add v22.4S, v14.4S, v5.4S                // ....................*...........................
        mul v3.4S, v6.4S, v12.S[0]               // ....................*...........................
        sqrdmulh v6.4S, v6.4S, v12.S[1]          // ....................*...........................
        mls v3.4S, v6.4S, v28.4S                 // ....................*...........................
        sub v6.4S, v15.4S, v21.4S                // .....................*..........................
        add v15.4S, v4.4S, v1.4S                 // .....................*..........................
        mul v18.4S, v6.4S, v23.S[0]              // .....................*..........................
        sub v1.4S, v4.4S, v1.4S                  // .....................*..........................
        sqrdmulh v6.4S, v6.4S, v23.S[1]          // ......................*.........................
        add v21.4S, v24.4S, v3.4S                // ......................*.........................
        add v4.4S, v15.4S, v21.4S                // ......................*.........................
        mls v18.4S, v6.4S, v28.4S                // ......................*.........................
        sub v6.4S, v24.4S, v3.4S                 // .......................*........................
        mul v12.4S, v6.4S, v23.S[0]              // .......................*........................
        sqrdmulh v6.4S, v6.4S, v23.S[1]          // .......................*........................
        sub v23.4S, v14.4S, v5.4S                // .......................*........................
        add v24.4S, v0.4S, v18.4S                // ........................*.......................
        sub v14.4S, v0.4S, v18.4S                // ........................*.......................
        sub v0.4S, v15.4S, v21.4S                // ........................*.......................
        mls v12.4S, v6.4S, v28.4S                // ........................*.......................
        srshr v6.4S, v22.4S, #25                 // .........................*......................
        mls v22.4S, v6.4S, v28.4S                // .........................*......................
        srshr v6.4S, v23.4S, #25                 // .........................*......................
        mls v23.4S, v6.4S, v28.4S                // .........................*......................
        add v5.4S, v1.4S, v12.4S                 // ..........................*.....................
        mul v6.4S, v24.4S, v29.4S                // ..........................*.....................
        sub v15.4S, v1.4S, v12.4S                // ..........................*.....................
        sqdmulh v21.4S, v11.4S, v24.4S           // ..........................*.....................
        mul v6.4S, v6.4S, v11.4S                 // ...........................*....................
        sqdmulh v6.4S, v6.4S, v28.4S             // ...........................*....................
        shsub v11.4S, v21.4S, v6.4S              // ...........................*....................
        mul v6.4S, v22.4S, v29.4S                // ...........................*....................
        sqdmulh v21.4S, v8.4S, v22.4S            // ............................*...................
        mul v6.4S, v6.4S, v8.4S                  // ............................*...................
        sqdmulh v6.4S, v6.4S, v28.4S             // ............................*...................
        shsub v22.4S, v21.4S, v6.4S              // ............................*...................
        mul v6.4S, v4.4S, v29.4S                 // .............................*..................
        sqdmulh v21.4S, v20.4S, v4.4S            // .............................*..................
        mul v6.4S, v6.4S, v20.4S                 // .............................*..................
        sqdmulh v6.4S, v6.4S, v28.4S             // .............................*..................
        shsub v4.4S, v21.4S, v6.4S               // ..............................*.................
        mul v6.4S, v23.4S, v29.4S                // ..............................*.................
        sqdmulh v21.4S, v10.4S, v23.4S           // ..............................*.................
        mul v6.4S, v6.4S, v10.4S                 // ..............................*.................
        sqdmulh v6.4S, v6.4S, v28.4S             // ...............................*................
        shsub v8.4S, v21.4S, v6.4S               // ...............................*................
        mul v6.4S, v14.4S, v29.4S                // ...............................*................
        sqdmulh v21.4S, v19.4S, v14.4S           // ...............................*................
        mul v6.4S, v6.4S, v19.4S                 // ................................*...............
        sqdmulh v6.4S, v6.4S, v28.4S             // ................................*...............
        shsub v14.4S, v21.4S, v6.4S              // ................................*...............
        mul v6.4S, v5.4S, v29.4S                 // ................................*...............
        sqdmulh v21.4S, v9.4S, v5.4S             // .................................*..............
        mul v6.4S, v6.4S, v9.4S                  // .................................*..............
        sqdmulh v6.4S, v6.4S, v28.4S             // .................................*..............
        shsub v5.4S, v21.4S, v6.4S               // .................................*..............
        mul v6.4S, v15.4S, v29.4S                // ..................................*.............
        sqdmulh v21.4S, v17.4S, v15.4S           // ..................................*.............
        mul v6.4S, v6.4S, v17.4S                 // ..................................*.............
        add v17.4S, v11.4S, v14.4S               // ..................................*.............
        sqdmulh v6.4S, v6.4S, v28.4S             // ...................................*............
        shsub v15.4S, v21.4S, v6.4S              // ...................................*............
        mul v6.4S, v0.4S, v29.4S                 // ...................................*............
        sqdmulh v21.4S, v16.4S, v0.4S            // ...................................*............
        mul v6.4S, v6.4S, v16.4S                 // ....................................*...........
        sqdmulh v6.4S, v6.4S, v28.4S             // ....................................*...........
        shsub v0.4S, v21.4S, v6.4S               // ....................................*...........
        sub v6.4S, v11.4S, v14.4S                // ....................................*...........
        add v21.4S, v5.4S, v15.4S                // .....................................*..........
        sub v5.4S, v5.4S, v15.4S                 // .....................................*..........
        mul v16.4S, v6.4S, v27.S[0]              // .....................................*..........
        add v14.4S, v4.4S, v0.4S                 // .....................................*..........
        sub v0.4S, v4.4S, v0.4S                  // ......................................*.........
        sqrdmulh v6.4S, v6.4S, v27.S[1]          // ......................................*.........
        add v3.4S, v22.4S, v8.4S                 // ......................................*.........
        add v15.4S, v3.4S, v17.4S                // ......................................*.........
        sub v4.4S, v3.4S, v17.4S                 // .......................................*........
        sub v8.4S, v22.4S, v8.4S                 // .......................................*........
        mls v16.4S, v6.4S, v28.4S                // .......................................*........
        add v17.4S, v14.4S, v21.4S               // .......................................*........
        sqrdmulh v6.4S, v5.4S, v27.S[1]          // ........................................*.......
        sub v21.4S, v14.4S, v21.4S               // ........................................*.......
        add v3.4S, v8.4S, v16.4S                 // ........................................*.......
        mul v19.4S, v5.4S, v27.S[0]              // ........................................*.......
        sub v5.4S, v15.4S, v17.4S                // .........................................*......
        mls v19.4S, v6.4S, v28.4S                // .........................................*......
        sqrdmulh v6.4S, v21.4S, v13.S[1]         // .........................................*......
        sub v8.4S, v8.4S, v16.4S                 // .........................................*......
        mul v11.4S, v21.4S, v13.S[0]             // ..........................................*.....
        sub v14.4S, v0.4S, v19.4S                // ..........................................*.....
        mls v11.4S, v6.4S, v28.4S                // ..........................................*.....
        add v6.4S, v0.4S, v19.4S                 // ..........................................*.....
        add v0.4S, v15.4S, v17.4S                // ...........................................*....
        mul v27.4S, v6.4S, v2.S[0]               // ...........................................*....
        sqrdmulh v6.4S, v6.4S, v2.S[1]           // ...........................................*....
        sub v21.4S, v4.4S, v11.4S                // ...........................................*....
        str q0, [x5]                             // ............................................*... // @slothy:writes=["ntt_x5_0"]
        str q5, [x5, #64]                        // ............................................*... // @slothy:writes=["ntt_x5_64"]
        add v17.4S, v4.4S, v11.4S                // ............................................*...
        mul v4.4S, v14.4S, v7.S[0]               // ............................................*...
        str q21, [x5, #96]                       // .............................................*.. // @slothy:writes=["ntt_x5_96"]
        str q17, [x5, #32]                       // .............................................*.. // @slothy:writes=["ntt_x5_32"]
        mls v27.4S, v6.4S, v28.4S                // .............................................*..
        sqrdmulh v6.4S, v14.4S, v7.S[1]          // .............................................*..
        add v15.4S, v3.4S, v27.4S                // ..............................................*.
        sub v3.4S, v3.4S, v27.4S                 // ..............................................*.
        mls v4.4S, v6.4S, v28.4S                 // ..............................................*.
        str q15, [x5, #16]                       // ..............................................*. // @slothy:writes=["ntt_x5_16"]
        str q3, [x5, #80]                        // ...............................................* // @slothy:writes=["ntt_x5_80"]
        add v6.4S, v8.4S, v4.4S                  // ...............................................*
        sub v14.4S, v8.4S, v4.4S                 // ...............................................*
        str q6, [x5, #48]                        // ...............................................* // @slothy:writes=["ntt_x5_48"]
        str q14, [x5, #112]                      // ................................................* // @slothy:writes=["ntt_x5_112"]

                                                  // --------------- cycle (expected) --------------->
                                                  // 0                        25
                                                  // |------------------------|-----------------------
        // ldr d3, [x7]                           // ...*.............................................
        // ldr d14, [x7, #8]                      // .....*...........................................
        // ldr d12, [x7, #16]                     // .*...............................................
        // ldr d23, [x7, #24]                     // .*...............................................
        // ldr d2, [x7, #32]                      // ...*.............................................
        // ldr d13, [x7, #40]                     // .*...............................................
        // ldr d7, [x7, #48]                      // ....*............................................
        // ldr d27, [x7, #56]                     // ....*............................................
        // ldr q11, [x5]                          // *................................................
        // ldr q15, [x5, #16]                     // ..*..............................................
        // ldr q4, [x5, #32]                      // .....*...........................................
        // ldr q6, [x5, #48]                      // *................................................
        // ldr q22, [x5, #64]                     // *................................................
        // ldr q19, [x5, #80]                     // .*...............................................
        // ldr q8, [x5, #96]                      // .......*.........................................
        // ldr q5, [x5, #112]                     // *................................................
        // add v0.4S, v11.4S, v22.4S              // ..*..............................................
        // sub v11.4S, v11.4S, v22.4S             // ...*.............................................
        // add v17.4S, v15.4S, v19.4S             // .....*...........................................
        // sub v21.4S, v15.4S, v19.4S             // ....*............................................
        // mul v9.4S, v21.4S, v3.S[0]             // ......*..........................................
        // sqrdmulh v24.4S, v21.4S, v3.S[1]       // .....*...........................................
        // mls v9.4S, v24.4S, v28.4S              // .......*.........................................
        // add v22.4S, v4.4S, v8.4S               // .......*.........................................
        // sub v4.4S, v4.4S, v8.4S                // ........*........................................
        // mul v20.4S, v4.4S, v14.S[0]            // .........*.......................................
        // sqrdmulh v16.4S, v4.4S, v14.S[1]       // .........*.......................................
        // mls v20.4S, v16.4S, v28.4S             // ............*....................................
        // add v8.4S, v6.4S, v5.4S                // ..*..............................................
        // sub v6.4S, v6.4S, v5.4S                // ..*..............................................
        // mul v1.4S, v6.4S, v12.S[0]             // ...*.............................................
        // sqrdmulh v6.4S, v6.4S, v12.S[1]        // ....*............................................
        // mls v1.4S, v6.4S, v28.4S               // ......*..........................................
        // add v4.4S, v0.4S, v22.4S               // .........*.......................................
        // sub v5.4S, v0.4S, v22.4S               // ........*........................................
        // add v15.4S, v17.4S, v8.4S              // ......*..........................................
        // sub v6.4S, v17.4S, v8.4S               // ......*..........................................
        // mul v24.4S, v6.4S, v23.S[0]            // .......*.........................................
        // sqrdmulh v6.4S, v6.4S, v23.S[1]        // ........*........................................
        // mls v24.4S, v6.4S, v28.4S              // .........*.......................................
        // add v0.4S, v11.4S, v20.4S              // .............*...................................
        // sub v17.4S, v11.4S, v20.4S             // .............*...................................
        // add v6.4S, v9.4S, v1.4S                // ..........*......................................
        // sub v21.4S, v9.4S, v1.4S               // ........*........................................
        // mul v1.4S, v21.4S, v23.S[0]            // ...........*.....................................
        // sqrdmulh v21.4S, v21.4S, v23.S[1]      // ...........*.....................................
        // mls v1.4S, v21.4S, v28.4S              // ............*....................................
        // add v8.4S, v4.4S, v15.4S               // ..........*......................................
        // sub v10.4S, v4.4S, v15.4S              // ..........*......................................
        // add v11.4S, v5.4S, v24.4S              // .............*...................................
        // sub v19.4S, v5.4S, v24.4S              // ...........*.....................................
        // add v20.4S, v0.4S, v6.4S               // ..............*..................................
        // sub v16.4S, v0.4S, v6.4S               // ..............*..................................
        // add v9.4S, v17.4S, v1.4S               // ...............*.................................
        // sub v17.4S, v17.4S, v1.4S              // ...............*.................................
        // ldr q15, [x8]                          // ..........*......................................
        // ldr q24, [x8, #16]                     // .............*...................................
        // ldr q21, [x8, #32]                     // ............*....................................
        // ldr q22, [x8, #48]                     // ...............*.................................
        // ldr q4, [x8, #64]                      // ...........*.....................................
        // ldr q0, [x8, #80]                      // ..............*..................................
        // ldr q5, [x8, #96]                      // ...............*.................................
        // ldr q6, [x8, #112]                     // ..............*..................................
        // add v18.4S, v15.4S, v4.4S              // ............*....................................
        // sub v4.4S, v15.4S, v4.4S               // ................*................................
        // add v15.4S, v24.4S, v0.4S              // ................*................................
        // sub v0.4S, v24.4S, v0.4S               // ................*................................
        // mul v24.4S, v0.4S, v3.S[0]             // ................*................................
        // sqrdmulh v0.4S, v0.4S, v3.S[1]         // .................*...............................
        // mls v24.4S, v0.4S, v28.4S              // .................*...............................
        // add v0.4S, v21.4S, v5.4S               // .................*...............................
        // sub v21.4S, v21.4S, v5.4S              // .................*...............................
        // mul v1.4S, v21.4S, v14.S[0]            // ..................*..............................
        // sqrdmulh v3.4S, v21.4S, v14.S[1]       // ..................*..............................
        // mls v1.4S, v3.4S, v28.4S               // ...................*.............................
        // add v21.4S, v22.4S, v6.4S              // ..................*..............................
        // sub v6.4S, v22.4S, v6.4S               // ..................*..............................
        // mul v3.4S, v6.4S, v12.S[0]             // ....................*............................
        // sqrdmulh v6.4S, v6.4S, v12.S[1]        // ....................*............................
        // mls v3.4S, v6.4S, v28.4S               // ....................*............................
        // add v14.4S, v18.4S, v0.4S              // ...................*.............................
        // sub v0.4S, v18.4S, v0.4S               // ...................*.............................
        // add v5.4S, v15.4S, v21.4S              // ...................*.............................
        // sub v6.4S, v15.4S, v21.4S              // .....................*...........................
        // mul v18.4S, v6.4S, v23.S[0]            // .....................*...........................
        // sqrdmulh v6.4S, v6.4S, v23.S[1]        // ......................*..........................
        // mls v18.4S, v6.4S, v28.4S              // ......................*..........................
        // add v15.4S, v4.4S, v1.4S               // .....................*...........................
        // sub v1.4S, v4.4S, v1.4S                // .....................*...........................
        // add v21.4S, v24.4S, v3.4S              // ......................*..........................
        // sub v6.4S, v24.4S, v3.4S               // .......................*.........................
        // mul v12.4S, v6.4S, v23.S[0]            // .......................*.........................
        // sqrdmulh v6.4S, v6.4S, v23.S[1]        // .......................*.........................
        // mls v12.4S, v6.4S, v28.4S              // ........................*........................
        // add v22.4S, v14.4S, v5.4S              // ....................*............................
        // sub v23.4S, v14.4S, v5.4S              // .......................*.........................
        // add v24.4S, v0.4S, v18.4S              // ........................*........................
        // sub v14.4S, v0.4S, v18.4S              // ........................*........................
        // add v4.4S, v15.4S, v21.4S              // ......................*..........................
        // sub v0.4S, v15.4S, v21.4S              // ........................*........................
        // add v5.4S, v1.4S, v12.4S               // ..........................*......................
        // sub v15.4S, v1.4S, v12.4S              // ..........................*......................
        // srshr v6.4S, v22.4S, #25               // .........................*.......................
        // mls v22.4S, v6.4S, v28.4S              // .........................*.......................
        // srshr v6.4S, v23.4S, #25               // .........................*.......................
        // mls v23.4S, v6.4S, v28.4S              // .........................*.......................
        // sqdmulh v21.4S, v8.4S, v22.4S          // ............................*....................
        // mul v6.4S, v22.4S, v29.4S              // ...........................*.....................
        // mul v6.4S, v6.4S, v8.4S                // ............................*....................
        // sqdmulh v6.4S, v6.4S, v28.4S           // ............................*....................
        // shsub v22.4S, v21.4S, v6.4S            // ............................*....................
        // sqdmulh v21.4S, v10.4S, v23.4S         // ..............................*..................
        // mul v6.4S, v23.4S, v29.4S              // ..............................*..................
        // mul v6.4S, v6.4S, v10.4S               // ..............................*..................
        // sqdmulh v6.4S, v6.4S, v28.4S           // ...............................*.................
        // shsub v8.4S, v21.4S, v6.4S             // ...............................*.................
        // sqdmulh v21.4S, v11.4S, v24.4S         // ..........................*......................
        // mul v6.4S, v24.4S, v29.4S              // ..........................*......................
        // mul v6.4S, v6.4S, v11.4S               // ...........................*.....................
        // sqdmulh v6.4S, v6.4S, v28.4S           // ...........................*.....................
        // shsub v11.4S, v21.4S, v6.4S            // ...........................*.....................
        // sqdmulh v21.4S, v19.4S, v14.4S         // ...............................*.................
        // mul v6.4S, v14.4S, v29.4S              // ...............................*.................
        // mul v6.4S, v6.4S, v19.4S               // ................................*................
        // sqdmulh v6.4S, v6.4S, v28.4S           // ................................*................
        // shsub v14.4S, v21.4S, v6.4S            // ................................*................
        // sqdmulh v21.4S, v20.4S, v4.4S          // .............................*...................
        // mul v6.4S, v4.4S, v29.4S               // .............................*...................
        // mul v6.4S, v6.4S, v20.4S               // .............................*...................
        // sqdmulh v6.4S, v6.4S, v28.4S           // .............................*...................
        // shsub v4.4S, v21.4S, v6.4S             // ..............................*..................
        // sqdmulh v21.4S, v16.4S, v0.4S          // ...................................*.............
        // mul v6.4S, v0.4S, v29.4S               // ...................................*.............
        // mul v6.4S, v6.4S, v16.4S               // ....................................*............
        // sqdmulh v6.4S, v6.4S, v28.4S           // ....................................*............
        // shsub v0.4S, v21.4S, v6.4S             // ....................................*............
        // sqdmulh v21.4S, v9.4S, v5.4S           // .................................*...............
        // mul v6.4S, v5.4S, v29.4S               // ................................*................
        // mul v6.4S, v6.4S, v9.4S                // .................................*...............
        // sqdmulh v6.4S, v6.4S, v28.4S           // .................................*...............
        // shsub v5.4S, v21.4S, v6.4S             // .................................*...............
        // sqdmulh v21.4S, v17.4S, v15.4S         // ..................................*..............
        // mul v6.4S, v15.4S, v29.4S              // ..................................*..............
        // mul v6.4S, v6.4S, v17.4S               // ..................................*..............
        // sqdmulh v6.4S, v6.4S, v28.4S           // ...................................*.............
        // shsub v15.4S, v21.4S, v6.4S            // ...................................*.............
        // add v3.4S, v22.4S, v8.4S               // ......................................*..........
        // sub v8.4S, v22.4S, v8.4S               // .......................................*.........
        // add v17.4S, v11.4S, v14.4S             // ..................................*..............
        // sub v6.4S, v11.4S, v14.4S              // ....................................*............
        // add v14.4S, v4.4S, v0.4S               // .....................................*...........
        // sub v0.4S, v4.4S, v0.4S                // ......................................*..........
        // add v21.4S, v5.4S, v15.4S              // .....................................*...........
        // sub v5.4S, v5.4S, v15.4S               // .....................................*...........
        // add v15.4S, v3.4S, v17.4S              // ......................................*..........
        // sub v4.4S, v3.4S, v17.4S               // .......................................*.........
        // mul v16.4S, v6.4S, v27.S[0]            // .....................................*...........
        // sqrdmulh v6.4S, v6.4S, v27.S[1]        // ......................................*..........
        // mls v16.4S, v6.4S, v28.4S              // .......................................*.........
        // add v3.4S, v8.4S, v16.4S               // ........................................*........
        // sub v8.4S, v8.4S, v16.4S               // .........................................*.......
        // add v17.4S, v14.4S, v21.4S             // .......................................*.........
        // sub v21.4S, v14.4S, v21.4S             // ........................................*........
        // mul v19.4S, v5.4S, v27.S[0]            // ........................................*........
        // sqrdmulh v6.4S, v5.4S, v27.S[1]        // ........................................*........
        // mls v19.4S, v6.4S, v28.4S              // .........................................*.......
        // add v6.4S, v0.4S, v19.4S               // ..........................................*......
        // sub v14.4S, v0.4S, v19.4S              // ..........................................*......
        // add v0.4S, v15.4S, v17.4S              // ...........................................*.....
        // sub v5.4S, v15.4S, v17.4S              // .........................................*.......
        // mul v27.4S, v6.4S, v2.S[0]             // ...........................................*.....
        // sqrdmulh v6.4S, v6.4S, v2.S[1]         // ...........................................*.....
        // mls v27.4S, v6.4S, v28.4S              // .............................................*...
        // add v15.4S, v3.4S, v27.4S              // ..............................................*..
        // sub v3.4S, v3.4S, v27.4S               // ..............................................*..
        // mul v11.4S, v21.4S, v13.S[0]           // ..........................................*......
        // sqrdmulh v6.4S, v21.4S, v13.S[1]       // .........................................*.......
        // mls v11.4S, v6.4S, v28.4S              // ..........................................*......
        // add v17.4S, v4.4S, v11.4S              // ............................................*....
        // sub v21.4S, v4.4S, v11.4S              // ...........................................*.....
        // mul v4.4S, v14.4S, v7.S[0]             // ............................................*....
        // sqrdmulh v6.4S, v14.4S, v7.S[1]        // .............................................*...
        // mls v4.4S, v6.4S, v28.4S               // ..............................................*..
        // add v6.4S, v8.4S, v4.4S                // ...............................................*.
        // sub v14.4S, v8.4S, v4.4S               // ...............................................*.
        // str q0, [x5]                           // ............................................*....
        // str q15, [x5, #16]                     // ..............................................*..
        // str q17, [x5, #32]                     // .............................................*...
        // str q6, [x5, #48]                      // ...............................................*.
        // str q5, [x5, #64]                      // ............................................*....
        // str q3, [x5, #80]                      // ...............................................*.
        // str q21, [x5, #96]                     // .............................................*...
        // str q14, [x5, #112]                    // ................................................*

        slothy_zone6_end:
    add x5, x5, #128
    add x8, x8, #128
    subs x9, x9, #128
    b.ne .Lwntt_spectral_11000000
    ret
.Lwntt_spectral_11110000:

    // Keep the smallest transforms and the point products in quadrant lanes.
        slothy_zone7_begin:
                                                // Instructions:    197
                                                // Expected cycles: 49
                                                // Expected IPC:    4.02
                                                //
                                                // --------------- cycle (expected) --------------->
                                                // 0                        25
                                                // |------------------------|-----------------------
        ldr q14, [x5, #112]                     // *................................................ // @slothy:reads=["ntt_x5_112"]
        ldr q4, [x5, #48]                       // *................................................ // @slothy:reads=["ntt_x5_48"]
        ldr q19, [x5]                           // *................................................ // @slothy:reads=["ntt_x5_0"]
        ldr q1, [x5, #64]                       // *................................................ // @slothy:reads=["ntt_x5_64"]
        ldr q21, [x5, #96]                      // .*............................................... // @slothy:reads=["ntt_x5_96"]
        ldr d0, [x7, #16]                       // .*............................................... // @slothy:reads=["ntt_x7_16"]
        ldr d12, [x7, #56]                      // .*............................................... // @slothy:reads=["ntt_x7_56"]
        ldr q6, [x5, #32]                       // .*............................................... // @slothy:reads=["ntt_x5_32"]
        sub v23.4S, v4.4S, v14.4S               // ..*..............................................
        add v24.4S, v4.4S, v14.4S               // ..*..............................................
        ldr d13, [x7, #32]                      // ..*.............................................. // @slothy:reads=["ntt_x7_32"]
        ldr d18, [x7]                           // ..*.............................................. // @slothy:reads=["ntt_x7_0"]
        add v8.4S, v19.4S, v1.4S                // ...*.............................................
        sub v3.4S, v19.4S, v1.4S                // ...*.............................................
        ldr d15, [x7, #40]                      // ...*............................................. // @slothy:reads=["ntt_x7_40"]
        ldr q17, [x5, #16]                      // ...*............................................. // @slothy:reads=["ntt_x5_16"]
        ldr d5, [x7, #8]                        // ....*............................................ // @slothy:reads=["ntt_x7_8"]
        mul v1.4S, v23.4S, v0.S[0]              // ....*............................................
        ldr d7, [x7, #48]                       // ....*............................................ // @slothy:reads=["ntt_x7_48"]
        add v19.4S, v6.4S, v21.4S               // ....*............................................
        sub v6.4S, v6.4S, v21.4S                // .....*...........................................
        sqrdmulh v21.4S, v23.4S, v0.S[1]        // .....*...........................................
        ldr q23, [x5, #80]                      // .....*........................................... // @slothy:reads=["ntt_x5_80"]
        ldr d27, [x7, #24]                      // .....*........................................... // @slothy:reads=["ntt_x7_24"]
        mul v20.4S, v6.4S, v5.S[0]              // ......*..........................................
        sub v14.4S, v8.4S, v19.4S               // ......*..........................................
        add v16.4S, v17.4S, v23.4S              // ......*..........................................
        sub v23.4S, v17.4S, v23.4S              // ......*..........................................
        mls v1.4S, v21.4S, v28.4S               // .......*.........................................
        add v17.4S, v8.4S, v19.4S               // .......*.........................................
        add v11.4S, v16.4S, v24.4S              // .......*.........................................
        sqrdmulh v2.4S, v23.4S, v18.S[1]        // .......*.........................................
        add v4.4S, v17.4S, v11.4S               // ........*........................................
        sub v17.4S, v17.4S, v11.4S              // ........*........................................
        sqrdmulh v21.4S, v6.4S, v5.S[1]         // ........*........................................
        sub v6.4S, v16.4S, v24.4S               // ........*........................................
        mul v9.4S, v23.4S, v18.S[0]             // .........*.......................................
        ldr q23, [x8]                           // .........*....................................... // @slothy:reads=["ntt_x8_0"]
        mls v9.4S, v2.4S, v28.4S                // .........*.......................................
        mls v20.4S, v21.4S, v28.4S              // .........*.......................................
        mul v24.4S, v6.4S, v27.S[0]             // ..........*......................................
        add v21.4S, v9.4S, v1.4S                // ..........*......................................
        sqrdmulh v8.4S, v6.4S, v27.S[1]         // ..........*......................................
        sub v6.4S, v9.4S, v1.4S                 // ..........*......................................
        add v16.4S, v3.4S, v20.4S               // ...........*.....................................
        sub v2.4S, v3.4S, v20.4S                // ...........*.....................................
        mul v20.4S, v6.4S, v27.S[0]             // ...........*.....................................
        ldr q3, [x8, #64]                       // ...........*..................................... // @slothy:reads=["ntt_x8_64"]
        sqrdmulh v6.4S, v6.4S, v27.S[1]         // ............*....................................
        mls v24.4S, v8.4S, v28.4S               // ............*....................................
        sub v22.4S, v16.4S, v21.4S              // ............*....................................
        mls v20.4S, v6.4S, v28.4S               // ............*....................................
        add v19.4S, v14.4S, v24.4S              // .............*...................................
        sub v8.4S, v14.4S, v24.4S               // .............*...................................
        add v24.4S, v23.4S, v3.4S               // .............*...................................
        sub v23.4S, v23.4S, v3.4S               // .............*...................................
        add v11.4S, v16.4S, v21.4S              // ..............*..................................
        ldr q21, [x8, #32]                      // ..............*.................................. // @slothy:reads=["ntt_x8_32"]
        sub v9.4S, v2.4S, v20.4S                // ..............*..................................
        add v1.4S, v2.4S, v20.4S                // ..............*..................................
        ldr q20, [x8, #16]                      // ...............*................................. // @slothy:reads=["ntt_x8_16"]
        ldr q6, [x8, #80]                       // ...............*................................. // @slothy:reads=["ntt_x8_80"]
        ldr q14, [x8, #112]                     // ...............*................................. // @slothy:reads=["ntt_x8_112"]
        ldr q16, [x8, #48]                      // ...............*................................. // @slothy:reads=["ntt_x8_48"]
        ldr q2, [x8, #96]                       // ................*................................ // @slothy:reads=["ntt_x8_96"]
        add v10.4S, v20.4S, v6.4S               // ................*................................
        sub v6.4S, v20.4S, v6.4S                // ................*................................
        mul v20.4S, v6.4S, v18.S[0]             // ................*................................
        sqrdmulh v6.4S, v6.4S, v18.S[1]         // .................*...............................
        add v18.4S, v21.4S, v2.4S               // .................*...............................
        mls v20.4S, v6.4S, v28.4S               // .................*...............................
        sub v6.4S, v21.4S, v2.4S                // .................*...............................
        add v21.4S, v16.4S, v14.4S              // ..................*..............................
        mul v2.4S, v6.4S, v5.S[0]               // ..................*..............................
        sqrdmulh v6.4S, v6.4S, v5.S[1]          // ..................*..............................
        mls v2.4S, v6.4S, v28.4S                // ..................*..............................
        sub v6.4S, v16.4S, v14.4S               // ...................*.............................
        add v16.4S, v24.4S, v18.4S              // ...................*.............................
        mul v3.4S, v6.4S, v0.S[0]               // ...................*.............................
        sub v14.4S, v24.4S, v18.4S              // ...................*.............................
        sqrdmulh v6.4S, v6.4S, v0.S[1]          // ....................*............................
        add v0.4S, v10.4S, v21.4S               // ....................*............................
        add v24.4S, v23.4S, v2.4S               // ....................*............................
        mls v3.4S, v6.4S, v28.4S                // ....................*............................
        sub v6.4S, v10.4S, v21.4S               // .....................*...........................
        sub v21.4S, v23.4S, v2.4S               // .....................*...........................
        mul v18.4S, v6.4S, v27.S[0]             // .....................*...........................
        sub v10.4S, v16.4S, v0.4S               // .....................*...........................
        sqrdmulh v6.4S, v6.4S, v27.S[1]         // ......................*..........................
        add v5.4S, v20.4S, v3.4S                // ......................*..........................
        mls v18.4S, v6.4S, v28.4S               // ......................*..........................
        sub v6.4S, v20.4S, v3.4S                // ......................*..........................
        add v3.4S, v16.4S, v0.4S                // .......................*.........................
        mul v20.4S, v6.4S, v27.S[0]             // .......................*.........................
        sub v0.4S, v24.4S, v5.4S                // .......................*.........................
        sqrdmulh v6.4S, v6.4S, v27.S[1]         // .......................*.........................
        add v23.4S, v14.4S, v18.4S              // ........................*........................
        sub v16.4S, v14.4S, v18.4S              // ........................*........................
        add v14.4S, v24.4S, v5.4S               // ........................*........................
        mls v20.4S, v6.4S, v28.4S               // ........................*........................
        srshr v6.4S, v3.4S, #25                 // .........................*.......................
        mls v3.4S, v6.4S, v28.4S                // .........................*.......................
        srshr v6.4S, v10.4S, #25                // .........................*.......................
        mls v10.4S, v6.4S, v28.4S               // .........................*.......................
        srshr v6.4S, v23.4S, #25                // ..........................*......................
        sub v27.4S, v21.4S, v20.4S              // ..........................*......................
        mls v23.4S, v6.4S, v28.4S               // ..........................*......................
        srshr v6.4S, v16.4S, #25                // ..........................*......................
        add v5.4S, v21.4S, v20.4S               // ...........................*.....................
        mls v16.4S, v6.4S, v28.4S               // ...........................*.....................
        mul v6.4S, v3.4S, v29.4S                // ...........................*.....................
        sqdmulh v21.4S, v4.4S, v3.4S            // ...........................*.....................
        mul v6.4S, v6.4S, v4.4S                 // ............................*....................
        sqdmulh v6.4S, v6.4S, v28.4S            // ............................*....................
        shsub v4.4S, v21.4S, v6.4S              // ............................*....................
        mul v6.4S, v10.4S, v29.4S               // ............................*....................
        sqdmulh v21.4S, v17.4S, v10.4S          // .............................*...................
        mul v6.4S, v6.4S, v17.4S                // .............................*...................
        sqdmulh v6.4S, v6.4S, v28.4S            // .............................*...................
        shsub v17.4S, v21.4S, v6.4S             // .............................*...................
        mul v6.4S, v23.4S, v29.4S               // ..............................*..................
        sqdmulh v21.4S, v19.4S, v23.4S          // ..............................*..................
        mul v6.4S, v6.4S, v19.4S                // ..............................*..................
        sqdmulh v6.4S, v6.4S, v28.4S            // ..............................*..................
        shsub v19.4S, v21.4S, v6.4S             // ...............................*.................
        mul v6.4S, v16.4S, v29.4S               // ...............................*.................
        sqdmulh v21.4S, v8.4S, v16.4S           // ...............................*.................
        mul v6.4S, v6.4S, v8.4S                 // ...............................*.................
        sqdmulh v6.4S, v6.4S, v28.4S            // ................................*................
        shsub v8.4S, v21.4S, v6.4S              // ................................*................
        mul v6.4S, v14.4S, v29.4S               // ................................*................
        sqdmulh v21.4S, v11.4S, v14.4S          // ................................*................
        add v14.4S, v4.4S, v17.4S               // .................................*...............
        sub v4.4S, v4.4S, v17.4S                // .................................*...............
        add v17.4S, v19.4S, v8.4S               // .................................*...............
        mul v6.4S, v6.4S, v11.4S                // .................................*...............
        sqdmulh v6.4S, v6.4S, v28.4S            // ..................................*..............
        shsub v11.4S, v21.4S, v6.4S             // ..................................*..............
        mul v6.4S, v0.4S, v29.4S                // ..................................*..............
        sqdmulh v21.4S, v22.4S, v0.4S           // ..................................*..............
        mul v6.4S, v6.4S, v22.4S                // ...................................*.............
        add v22.4S, v14.4S, v17.4S              // ...................................*.............
        sqdmulh v6.4S, v6.4S, v28.4S            // ...................................*.............
        shsub v0.4S, v21.4S, v6.4S              // ...................................*.............
        mul v6.4S, v5.4S, v29.4S                // ....................................*............
        sqdmulh v21.4S, v1.4S, v5.4S            // ....................................*............
        mul v6.4S, v6.4S, v1.4S                 // ....................................*............
        sqdmulh v6.4S, v6.4S, v28.4S            // ....................................*............
        shsub v5.4S, v21.4S, v6.4S              // .....................................*...........
        mul v6.4S, v27.4S, v29.4S               // .....................................*...........
        sqdmulh v21.4S, v9.4S, v27.4S           // .....................................*...........
        mul v6.4S, v6.4S, v9.4S                 // .....................................*...........
        sqdmulh v6.4S, v6.4S, v28.4S            // ......................................*..........
        shsub v3.4S, v21.4S, v6.4S              // ......................................*..........
        sub v6.4S, v19.4S, v8.4S                // ......................................*..........
        add v8.4S, v11.4S, v0.4S                // ......................................*..........
        sub v0.4S, v11.4S, v0.4S                // .......................................*.........
        add v21.4S, v5.4S, v3.4S                // .......................................*.........
        mul v27.4S, v6.4S, v12.S[0]             // .......................................*.........
        sub v19.4S, v14.4S, v17.4S              // .......................................*.........
        sqrdmulh v6.4S, v6.4S, v12.S[1]         // ........................................*........
        add v17.4S, v8.4S, v21.4S               // ........................................*........
        sub v21.4S, v8.4S, v21.4S               // ........................................*........
        sub v5.4S, v5.4S, v3.4S                 // ........................................*........
        mul v8.4S, v21.4S, v15.S[0]             // .........................................*.......
        mls v27.4S, v6.4S, v28.4S               // .........................................*.......
        sqrdmulh v6.4S, v5.4S, v12.S[1]         // .........................................*.......
        mul v11.4S, v5.4S, v12.S[0]             // .........................................*.......
        mls v11.4S, v6.4S, v28.4S               // ..........................................*......
        sqrdmulh v6.4S, v21.4S, v15.S[1]        // ..........................................*......
        add v14.4S, v4.4S, v27.4S               // ..........................................*......
        sub v27.4S, v4.4S, v27.4S               // ..........................................*......
        mls v8.4S, v6.4S, v28.4S                // ...........................................*.....
        add v6.4S, v0.4S, v11.4S                // ...........................................*.....
        mul v4.4S, v6.4S, v13.S[0]              // ...........................................*.....
        sub v5.4S, v0.4S, v11.4S                // ...........................................*.....
        sub v0.4S, v22.4S, v17.4S               // ............................................*....
        sqrdmulh v6.4S, v6.4S, v13.S[1]         // ............................................*....
        add v11.4S, v22.4S, v17.4S              // ............................................*....
        str q0, [x5, #64]                       // ............................................*.... // @slothy:writes=["ntt_x5_64"]
        sub v21.4S, v19.4S, v8.4S               // .............................................*...
        add v17.4S, v19.4S, v8.4S               // .............................................*...
        str q11, [x5]                           // .............................................*... // @slothy:writes=["ntt_x5_0"]
        str q21, [x5, #96]                      // .............................................*... // @slothy:writes=["ntt_x5_96"]
        str q17, [x5, #32]                      // ..............................................*.. // @slothy:writes=["ntt_x5_32"]
        mls v4.4S, v6.4S, v28.4S                // ..............................................*..
        sqrdmulh v6.4S, v5.4S, v7.S[1]          // ..............................................*..
        add v3.4S, v14.4S, v4.4S                // ..............................................*..
        sub v13.4S, v14.4S, v4.4S               // ...............................................*.
        mul v14.4S, v5.4S, v7.S[0]              // ...............................................*.
        str q3, [x5, #16]                       // ...............................................*. // @slothy:writes=["ntt_x5_16"]
        str q13, [x5, #80]                      // ...............................................*. // @slothy:writes=["ntt_x5_80"]
        mls v14.4S, v6.4S, v28.4S               // ................................................*
        add v6.4S, v27.4S, v14.4S               // ................................................*
        sub v5.4S, v27.4S, v14.4S               // ................................................*
        str q6, [x5, #48]                       // ................................................* // @slothy:writes=["ntt_x5_48"]
        str q5, [x5, #112]                      // .................................................* // @slothy:writes=["ntt_x5_112"]

                                                 // --------------- cycle (expected) ---------------->
                                                 // 0                        25
                                                 // |------------------------|------------------------
        // ldr d18, [x7]                         // ..*...............................................
        // ldr d5, [x7, #8]                      // ....*.............................................
        // ldr d0, [x7, #16]                     // .*................................................
        // ldr d27, [x7, #24]                    // .....*............................................
        // ldr d13, [x7, #32]                    // ..*...............................................
        // ldr d15, [x7, #40]                    // ...*..............................................
        // ldr d7, [x7, #48]                     // ....*.............................................
        // ldr d12, [x7, #56]                    // .*................................................
        // ldr q19, [x5]                         // *.................................................
        // ldr q17, [x5, #16]                    // ...*..............................................
        // ldr q6, [x5, #32]                     // .*................................................
        // ldr q4, [x5, #48]                     // *.................................................
        // ldr q1, [x5, #64]                     // *.................................................
        // ldr q23, [x5, #80]                    // .....*............................................
        // ldr q21, [x5, #96]                    // .*................................................
        // ldr q14, [x5, #112]                   // *.................................................
        // add v8.4S, v19.4S, v1.4S              // ...*..............................................
        // sub v3.4S, v19.4S, v1.4S              // ...*..............................................
        // add v16.4S, v17.4S, v23.4S            // ......*...........................................
        // sub v23.4S, v17.4S, v23.4S            // ......*...........................................
        // mul v9.4S, v23.4S, v18.S[0]           // .........*........................................
        // sqrdmulh v2.4S, v23.4S, v18.S[1]      // .......*..........................................
        // mls v9.4S, v2.4S, v28.4S              // .........*........................................
        // add v19.4S, v6.4S, v21.4S             // ....*.............................................
        // sub v6.4S, v6.4S, v21.4S              // .....*............................................
        // mul v20.4S, v6.4S, v5.S[0]            // ......*...........................................
        // sqrdmulh v21.4S, v6.4S, v5.S[1]       // ........*.........................................
        // mls v20.4S, v21.4S, v28.4S            // .........*........................................
        // add v24.4S, v4.4S, v14.4S             // ..*...............................................
        // sub v23.4S, v4.4S, v14.4S             // ..*...............................................
        // mul v1.4S, v23.4S, v0.S[0]            // ....*.............................................
        // sqrdmulh v21.4S, v23.4S, v0.S[1]      // .....*............................................
        // mls v1.4S, v21.4S, v28.4S             // .......*..........................................
        // add v17.4S, v8.4S, v19.4S             // .......*..........................................
        // sub v14.4S, v8.4S, v19.4S             // ......*...........................................
        // add v11.4S, v16.4S, v24.4S            // .......*..........................................
        // sub v6.4S, v16.4S, v24.4S             // ........*.........................................
        // mul v24.4S, v6.4S, v27.S[0]           // ..........*.......................................
        // sqrdmulh v8.4S, v6.4S, v27.S[1]       // ..........*.......................................
        // mls v24.4S, v8.4S, v28.4S             // ............*.....................................
        // add v16.4S, v3.4S, v20.4S             // ...........*......................................
        // sub v2.4S, v3.4S, v20.4S              // ...........*......................................
        // add v21.4S, v9.4S, v1.4S              // ..........*.......................................
        // sub v6.4S, v9.4S, v1.4S               // ..........*.......................................
        // mul v20.4S, v6.4S, v27.S[0]           // ...........*......................................
        // sqrdmulh v6.4S, v6.4S, v27.S[1]       // ............*.....................................
        // mls v20.4S, v6.4S, v28.4S             // ............*.....................................
        // add v4.4S, v17.4S, v11.4S             // ........*.........................................
        // sub v17.4S, v17.4S, v11.4S            // ........*.........................................
        // add v19.4S, v14.4S, v24.4S            // .............*....................................
        // sub v8.4S, v14.4S, v24.4S             // .............*....................................
        // add v11.4S, v16.4S, v21.4S            // ..............*...................................
        // sub v22.4S, v16.4S, v21.4S            // ............*.....................................
        // add v1.4S, v2.4S, v20.4S              // ..............*...................................
        // sub v9.4S, v2.4S, v20.4S              // ..............*...................................
        // ldr q23, [x8]                         // .........*........................................
        // ldr q20, [x8, #16]                    // ...............*..................................
        // ldr q21, [x8, #32]                    // ..............*...................................
        // ldr q16, [x8, #48]                    // ...............*..................................
        // ldr q3, [x8, #64]                     // ...........*......................................
        // ldr q6, [x8, #80]                     // ...............*..................................
        // ldr q2, [x8, #96]                     // ................*.................................
        // ldr q14, [x8, #112]                   // ...............*..................................
        // add v24.4S, v23.4S, v3.4S             // .............*....................................
        // sub v23.4S, v23.4S, v3.4S             // .............*....................................
        // add v10.4S, v20.4S, v6.4S             // ................*.................................
        // sub v6.4S, v20.4S, v6.4S              // ................*.................................
        // mul v20.4S, v6.4S, v18.S[0]           // ................*.................................
        // sqrdmulh v6.4S, v6.4S, v18.S[1]       // .................*................................
        // mls v20.4S, v6.4S, v28.4S             // .................*................................
        // add v18.4S, v21.4S, v2.4S             // .................*................................
        // sub v6.4S, v21.4S, v2.4S              // .................*................................
        // mul v2.4S, v6.4S, v5.S[0]             // ..................*...............................
        // sqrdmulh v6.4S, v6.4S, v5.S[1]        // ..................*...............................
        // mls v2.4S, v6.4S, v28.4S              // ..................*...............................
        // add v21.4S, v16.4S, v14.4S            // ..................*...............................
        // sub v6.4S, v16.4S, v14.4S             // ...................*..............................
        // mul v3.4S, v6.4S, v0.S[0]             // ...................*..............................
        // sqrdmulh v6.4S, v6.4S, v0.S[1]        // ....................*.............................
        // mls v3.4S, v6.4S, v28.4S              // ....................*.............................
        // add v16.4S, v24.4S, v18.4S            // ...................*..............................
        // sub v14.4S, v24.4S, v18.4S            // ...................*..............................
        // add v0.4S, v10.4S, v21.4S             // ....................*.............................
        // sub v6.4S, v10.4S, v21.4S             // .....................*............................
        // mul v18.4S, v6.4S, v27.S[0]           // .....................*............................
        // sqrdmulh v6.4S, v6.4S, v27.S[1]       // ......................*...........................
        // mls v18.4S, v6.4S, v28.4S             // ......................*...........................
        // add v24.4S, v23.4S, v2.4S             // ....................*.............................
        // sub v21.4S, v23.4S, v2.4S             // .....................*............................
        // add v5.4S, v20.4S, v3.4S              // ......................*...........................
        // sub v6.4S, v20.4S, v3.4S              // ......................*...........................
        // mul v20.4S, v6.4S, v27.S[0]           // .......................*..........................
        // sqrdmulh v6.4S, v6.4S, v27.S[1]       // .......................*..........................
        // mls v20.4S, v6.4S, v28.4S             // ........................*.........................
        // add v3.4S, v16.4S, v0.4S              // .......................*..........................
        // sub v10.4S, v16.4S, v0.4S             // .....................*............................
        // add v23.4S, v14.4S, v18.4S            // ........................*.........................
        // sub v16.4S, v14.4S, v18.4S            // ........................*.........................
        // add v14.4S, v24.4S, v5.4S             // ........................*.........................
        // sub v0.4S, v24.4S, v5.4S              // .......................*..........................
        // add v5.4S, v21.4S, v20.4S             // ...........................*......................
        // sub v27.4S, v21.4S, v20.4S            // ..........................*.......................
        // srshr v6.4S, v3.4S, #25               // .........................*........................
        // mls v3.4S, v6.4S, v28.4S              // .........................*........................
        // srshr v6.4S, v10.4S, #25              // .........................*........................
        // mls v10.4S, v6.4S, v28.4S             // .........................*........................
        // srshr v6.4S, v23.4S, #25              // ..........................*.......................
        // mls v23.4S, v6.4S, v28.4S             // ..........................*.......................
        // srshr v6.4S, v16.4S, #25              // ..........................*.......................
        // mls v16.4S, v6.4S, v28.4S             // ...........................*......................
        // sqdmulh v21.4S, v4.4S, v3.4S          // ...........................*......................
        // mul v6.4S, v3.4S, v29.4S              // ...........................*......................
        // mul v6.4S, v6.4S, v4.4S               // ............................*.....................
        // sqdmulh v6.4S, v6.4S, v28.4S          // ............................*.....................
        // shsub v4.4S, v21.4S, v6.4S            // ............................*.....................
        // sqdmulh v21.4S, v17.4S, v10.4S        // .............................*....................
        // mul v6.4S, v10.4S, v29.4S             // ............................*.....................
        // mul v6.4S, v6.4S, v17.4S              // .............................*....................
        // sqdmulh v6.4S, v6.4S, v28.4S          // .............................*....................
        // shsub v17.4S, v21.4S, v6.4S           // .............................*....................
        // sqdmulh v21.4S, v19.4S, v23.4S        // ..............................*...................
        // mul v6.4S, v23.4S, v29.4S             // ..............................*...................
        // mul v6.4S, v6.4S, v19.4S              // ..............................*...................
        // sqdmulh v6.4S, v6.4S, v28.4S          // ..............................*...................
        // shsub v19.4S, v21.4S, v6.4S           // ...............................*..................
        // sqdmulh v21.4S, v8.4S, v16.4S         // ...............................*..................
        // mul v6.4S, v16.4S, v29.4S             // ...............................*..................
        // mul v6.4S, v6.4S, v8.4S               // ...............................*..................
        // sqdmulh v6.4S, v6.4S, v28.4S          // ................................*.................
        // shsub v8.4S, v21.4S, v6.4S            // ................................*.................
        // sqdmulh v21.4S, v11.4S, v14.4S        // ................................*.................
        // mul v6.4S, v14.4S, v29.4S             // ................................*.................
        // mul v6.4S, v6.4S, v11.4S              // .................................*................
        // sqdmulh v6.4S, v6.4S, v28.4S          // ..................................*...............
        // shsub v11.4S, v21.4S, v6.4S           // ..................................*...............
        // sqdmulh v21.4S, v22.4S, v0.4S         // ..................................*...............
        // mul v6.4S, v0.4S, v29.4S              // ..................................*...............
        // mul v6.4S, v6.4S, v22.4S              // ...................................*..............
        // sqdmulh v6.4S, v6.4S, v28.4S          // ...................................*..............
        // shsub v0.4S, v21.4S, v6.4S            // ...................................*..............
        // sqdmulh v21.4S, v1.4S, v5.4S          // ....................................*.............
        // mul v6.4S, v5.4S, v29.4S              // ....................................*.............
        // mul v6.4S, v6.4S, v1.4S               // ....................................*.............
        // sqdmulh v6.4S, v6.4S, v28.4S          // ....................................*.............
        // shsub v5.4S, v21.4S, v6.4S            // .....................................*............
        // sqdmulh v21.4S, v9.4S, v27.4S         // .....................................*............
        // mul v6.4S, v27.4S, v29.4S             // .....................................*............
        // mul v6.4S, v6.4S, v9.4S               // .....................................*............
        // sqdmulh v6.4S, v6.4S, v28.4S          // ......................................*...........
        // shsub v3.4S, v21.4S, v6.4S            // ......................................*...........
        // add v14.4S, v4.4S, v17.4S             // .................................*................
        // sub v4.4S, v4.4S, v17.4S              // .................................*................
        // add v17.4S, v19.4S, v8.4S             // .................................*................
        // sub v6.4S, v19.4S, v8.4S              // ......................................*...........
        // add v8.4S, v11.4S, v0.4S              // ......................................*...........
        // sub v0.4S, v11.4S, v0.4S              // .......................................*..........
        // add v21.4S, v5.4S, v3.4S              // .......................................*..........
        // sub v5.4S, v5.4S, v3.4S               // ........................................*.........
        // add v22.4S, v14.4S, v17.4S            // ...................................*..............
        // sub v19.4S, v14.4S, v17.4S            // .......................................*..........
        // mul v27.4S, v6.4S, v12.S[0]           // .......................................*..........
        // sqrdmulh v6.4S, v6.4S, v12.S[1]       // ........................................*.........
        // mls v27.4S, v6.4S, v28.4S             // .........................................*........
        // add v14.4S, v4.4S, v27.4S             // ..........................................*.......
        // sub v27.4S, v4.4S, v27.4S             // ..........................................*.......
        // add v17.4S, v8.4S, v21.4S             // ........................................*.........
        // sub v21.4S, v8.4S, v21.4S             // ........................................*.........
        // mul v11.4S, v5.4S, v12.S[0]           // .........................................*........
        // sqrdmulh v6.4S, v5.4S, v12.S[1]       // .........................................*........
        // mls v11.4S, v6.4S, v28.4S             // ..........................................*.......
        // add v6.4S, v0.4S, v11.4S              // ...........................................*......
        // sub v5.4S, v0.4S, v11.4S              // ...........................................*......
        // add v11.4S, v22.4S, v17.4S            // ............................................*.....
        // sub v0.4S, v22.4S, v17.4S             // ............................................*.....
        // mul v4.4S, v6.4S, v13.S[0]            // ...........................................*......
        // sqrdmulh v6.4S, v6.4S, v13.S[1]       // ............................................*.....
        // mls v4.4S, v6.4S, v28.4S              // ..............................................*...
        // add v3.4S, v14.4S, v4.4S              // ..............................................*...
        // sub v13.4S, v14.4S, v4.4S             // ...............................................*..
        // mul v8.4S, v21.4S, v15.S[0]           // .........................................*........
        // sqrdmulh v6.4S, v21.4S, v15.S[1]      // ..........................................*.......
        // mls v8.4S, v6.4S, v28.4S              // ...........................................*......
        // add v17.4S, v19.4S, v8.4S             // .............................................*....
        // sub v21.4S, v19.4S, v8.4S             // .............................................*....
        // mul v14.4S, v5.4S, v7.S[0]            // ...............................................*..
        // sqrdmulh v6.4S, v5.4S, v7.S[1]        // ..............................................*...
        // mls v14.4S, v6.4S, v28.4S             // ................................................*.
        // add v6.4S, v27.4S, v14.4S             // ................................................*.
        // sub v5.4S, v27.4S, v14.4S             // ................................................*.
        // str q11, [x5]                         // .............................................*....
        // str q3, [x5, #16]                     // ...............................................*..
        // str q17, [x5, #32]                    // ..............................................*...
        // str q6, [x5, #48]                     // ................................................*.
        // str q0, [x5, #64]                     // ............................................*.....
        // str q13, [x5, #80]                    // ...............................................*..
        // str q21, [x5, #96]                    // .............................................*....
        // str q5, [x5, #112]                    // .................................................*

        slothy_zone7_end:
    add x5, x5, #128
    add x8, x8, #128
    subs x9, x9, #128
    b.ne .Lwntt_spectral_11110000
    ret
.Lwntt_spectral_11111111:

    // Keep the smallest transforms and the point products in quadrant lanes.
        slothy_zone8_begin:
                                                 // Instructions:    205
                                                 // Expected cycles: 51
                                                 // Expected IPC:    4.02
                                                 //
                                                 // ---------------- cycle (expected) ---------------->
                                                 // 0                        25                       50
                                                 // |------------------------|------------------------|
        ldr q14, [x5, #32]                       // *.................................................. // @slothy:reads=["ntt_x5_32"]
        ldr q21, [x5, #96]                       // *.................................................. // @slothy:reads=["ntt_x5_96"]
        ldr q15, [x5, #64]                       // *.................................................. // @slothy:reads=["ntt_x5_64"]
        ldr q4, [x5]                             // *.................................................. // @slothy:reads=["ntt_x5_0"]
        ldr q1, [x5, #48]                        // .*................................................. // @slothy:reads=["ntt_x5_48"]
        ldr d7, [x7, #8]                         // .*................................................. // @slothy:reads=["ntt_x7_8"]
        ldr q13, [x5, #80]                       // .*................................................. // @slothy:reads=["ntt_x5_80"]
        ldr q0, [x5, #16]                        // .*................................................. // @slothy:reads=["ntt_x5_16"]
        add v16.4S, v14.4S, v21.4S               // ..*................................................
        ldr q5, [x5, #112]                       // ..*................................................ // @slothy:reads=["ntt_x5_112"]
        ldr q27, [x8, #112]                      // ..*................................................ // @slothy:reads=["ntt_x8_112"]
        sub v24.4S, v14.4S, v21.4S               // ..*................................................
        add v17.4S, v4.4S, v15.4S                // ...*...............................................
        sub v19.4S, v4.4S, v15.4S                // ...*...............................................
        ldr d2, [x7]                             // ...*............................................... // @slothy:reads=["ntt_x7_0"]
        sqrdmulh v21.4S, v24.4S, v7.S[1]         // ...*...............................................
        ldr d12, [x7, #24]                       // ....*.............................................. // @slothy:reads=["ntt_x7_24"]
        ldr d3, [x7, #48]                        // ....*.............................................. // @slothy:reads=["ntt_x7_48"]
        add v15.4S, v0.4S, v13.4S                // ....*..............................................
        ldr d22, [x7, #56]                       // ....*.............................................. // @slothy:reads=["ntt_x7_56"]
        sub v23.4S, v0.4S, v13.4S                // .....*.............................................
        ldr d18, [x7, #16]                       // .....*............................................. // @slothy:reads=["ntt_x7_16"]
        mul v20.4S, v24.4S, v7.S[0]              // .....*.............................................
        add v13.4S, v1.4S, v5.4S                 // .....*.............................................
        sqrdmulh v8.4S, v23.4S, v2.S[1]          // ......*............................................
        ldr d6, [x7, #32]                        // ......*............................................ // @slothy:reads=["ntt_x7_32"]
        add v0.4S, v17.4S, v16.4S                // ......*............................................
        ldr d10, [x7, #40]                       // ......*............................................ // @slothy:reads=["ntt_x7_40"]
        mls v20.4S, v21.4S, v28.4S               // .......*...........................................
        sub v21.4S, v1.4S, v5.4S                 // .......*...........................................
        sub v5.4S, v17.4S, v16.4S                // .......*...........................................
        mul v1.4S, v21.4S, v18.S[0]              // .......*...........................................
        add v17.4S, v15.4S, v13.4S               // ........*..........................................
        sqrdmulh v21.4S, v21.4S, v18.S[1]        // ........*..........................................
        mul v9.4S, v23.4S, v2.S[0]               // ........*..........................................
        mls v9.4S, v8.4S, v28.4S                 // ........*..........................................
        mls v1.4S, v21.4S, v28.4S                // .........*.........................................
        sub v21.4S, v15.4S, v13.4S               // .........*.........................................
        ldr q23, [x8, #48]                       // .........*......................................... // @slothy:reads=["ntt_x8_48"]
        mul v24.4S, v21.4S, v12.S[0]             // .........*.........................................
        sqrdmulh v21.4S, v21.4S, v12.S[1]        // ..........*........................................
        add v13.4S, v9.4S, v1.4S                 // ..........*........................................
        sub v15.4S, v19.4S, v20.4S               // ..........*........................................
        sub v1.4S, v9.4S, v1.4S                  // ..........*........................................
        add v4.4S, v0.4S, v17.4S                 // ...........*.......................................
        mls v24.4S, v21.4S, v28.4S               // ...........*.......................................
        sqrdmulh v21.4S, v1.4S, v12.S[1]         // ...........*.......................................
        mul v9.4S, v1.4S, v12.S[0]               // ...........*.......................................
        add v8.4S, v19.4S, v20.4S                // ............*......................................
        sub v14.4S, v5.4S, v24.4S                // ............*......................................
        mls v9.4S, v21.4S, v28.4S                // ............*......................................
        sub v0.4S, v0.4S, v17.4S                 // ............*......................................
        sub v20.4S, v8.4S, v13.4S                // .............*.....................................
        ldr q21, [x8, #80]                       // .............*..................................... // @slothy:reads=["ntt_x8_80"]
        add v17.4S, v5.4S, v24.4S                // .............*.....................................
        add v5.4S, v8.4S, v13.4S                 // .............*.....................................
        ldr q13, [x8, #64]                       // ..............*.................................... // @slothy:reads=["ntt_x8_64"]
        ldr q8, [x8]                             // ..............*.................................... // @slothy:reads=["ntt_x8_0"]
        add v1.4S, v15.4S, v9.4S                 // ..............*....................................
        sub v15.4S, v15.4S, v9.4S                // ..............*....................................
        ldr q9, [x8, #16]                        // ...............*................................... // @slothy:reads=["ntt_x8_16"]
        add v11.4S, v8.4S, v13.4S                // ...............*...................................
        sub v16.4S, v8.4S, v13.4S                // ...............*...................................
        add v8.4S, v9.4S, v21.4S                 // ...............*...................................
        ldr q24, [x8, #32]                       // ................*.................................. // @slothy:reads=["ntt_x8_32"]
        ldr q19, [x8, #96]                       // ................*.................................. // @slothy:reads=["ntt_x8_96"]
        sub v21.4S, v9.4S, v21.4S                // ................*..................................
        mul v9.4S, v21.4S, v2.S[0]               // ................*..................................
        sqrdmulh v2.4S, v21.4S, v2.S[1]          // .................*.................................
        add v13.4S, v24.4S, v19.4S               // .................*.................................
        add v21.4S, v23.4S, v27.4S               // .................*.................................
        mls v9.4S, v2.4S, v28.4S                 // .................*.................................
        sub v2.4S, v24.4S, v19.4S                // ..................*................................
        add v19.4S, v11.4S, v13.4S               // ..................*................................
        mul v24.4S, v2.4S, v7.S[0]               // ..................*................................
        sqrdmulh v2.4S, v2.4S, v7.S[1]           // ..................*................................
        mls v24.4S, v2.4S, v28.4S                // ...................*...............................
        sub v2.4S, v23.4S, v27.4S                // ...................*...............................
        sub v23.4S, v11.4S, v13.4S               // ...................*...............................
        mul v7.4S, v2.4S, v18.S[0]               // ...................*...............................
        add v27.4S, v8.4S, v21.4S                // ....................*..............................
        sqrdmulh v2.4S, v2.4S, v18.S[1]          // ....................*..............................
        sub v18.4S, v8.4S, v21.4S                // ....................*..............................
        sub v8.4S, v16.4S, v24.4S                // ....................*..............................
        add v11.4S, v16.4S, v24.4S               // .....................*.............................
        mls v7.4S, v2.4S, v28.4S                 // .....................*.............................
        mul v2.4S, v18.4S, v12.S[0]              // .....................*.............................
        sqrdmulh v18.4S, v18.4S, v12.S[1]        // .....................*.............................
        add v13.4S, v9.4S, v7.4S                 // ......................*............................
        sub v9.4S, v9.4S, v7.4S                  // ......................*............................
        add v7.4S, v19.4S, v27.4S                // ......................*............................
        mls v2.4S, v18.4S, v28.4S                // ......................*............................
        srshr v21.4S, v7.4S, #25                 // .......................*...........................
        add v16.4S, v11.4S, v13.4S               // .......................*...........................
        mls v7.4S, v21.4S, v28.4S                // .......................*...........................
        sqrdmulh v21.4S, v9.4S, v12.S[1]         // .......................*...........................
        sub v18.4S, v19.4S, v27.4S               // ........................*..........................
        mul v24.4S, v9.4S, v12.S[0]              // ........................*..........................
        add v12.4S, v23.4S, v2.4S                // ........................*..........................
        sub v23.4S, v23.4S, v2.4S                // ........................*..........................
        mul v2.4S, v7.4S, v29.4S                 // .........................*.........................
        sub v19.4S, v11.4S, v13.4S               // .........................*.........................
        mls v24.4S, v21.4S, v28.4S               // .........................*.........................
        srshr v9.4S, v18.4S, #25                 // .........................*.........................
        mul v2.4S, v2.4S, v4.4S                  // ..........................*........................
        sqdmulh v21.4S, v4.4S, v7.4S             // ..........................*........................
        add v27.4S, v8.4S, v24.4S                // ..........................*........................
        sqdmulh v2.4S, v2.4S, v28.4S             // ..........................*........................
        sub v11.4S, v8.4S, v24.4S                // ...........................*.......................
        mls v18.4S, v9.4S, v28.4S                // ...........................*.......................
        srshr v24.4S, v16.4S, #25                // ...........................*.......................
        shsub v4.4S, v21.4S, v2.4S               // ...........................*.......................
        srshr v2.4S, v12.4S, #25                 // ............................*......................
        srshr v9.4S, v11.4S, #25                 // ............................*......................
        mls v12.4S, v2.4S, v28.4S                // ............................*......................
        srshr v2.4S, v27.4S, #25                 // ............................*......................
        mls v27.4S, v2.4S, v28.4S                // .............................*.....................
        srshr v2.4S, v19.4S, #25                 // .............................*.....................
        mls v19.4S, v2.4S, v28.4S                // .............................*.....................
        srshr v2.4S, v23.4S, #25                 // .............................*.....................
        mls v23.4S, v2.4S, v28.4S                // ..............................*....................
        mul v2.4S, v18.4S, v29.4S                // ..............................*....................
        sqdmulh v21.4S, v0.4S, v18.4S            // ..............................*....................
        mul v2.4S, v2.4S, v0.4S                  // ..............................*....................
        mls v11.4S, v9.4S, v28.4S                // ...............................*...................
        sqdmulh v2.4S, v2.4S, v28.4S             // ...............................*...................
        mls v16.4S, v24.4S, v28.4S               // ...............................*...................
        shsub v13.4S, v21.4S, v2.4S              // ...............................*...................
        mul v2.4S, v12.4S, v29.4S                // ................................*..................
        sqdmulh v21.4S, v17.4S, v12.4S           // ................................*..................
        mul v2.4S, v2.4S, v17.4S                 // ................................*..................
        sqdmulh v2.4S, v2.4S, v28.4S             // ................................*..................
        shsub v8.4S, v21.4S, v2.4S               // .................................*.................
        mul v2.4S, v23.4S, v29.4S                // .................................*.................
        sqdmulh v21.4S, v14.4S, v23.4S           // .................................*.................
        mul v2.4S, v2.4S, v14.4S                 // .................................*.................
        sqdmulh v2.4S, v2.4S, v28.4S             // ..................................*................
        shsub v0.4S, v21.4S, v2.4S               // ..................................*................
        mul v2.4S, v16.4S, v29.4S                // ..................................*................
        sqdmulh v21.4S, v5.4S, v16.4S            // ..................................*................
        mul v2.4S, v2.4S, v5.4S                  // ...................................*...............
        sqdmulh v2.4S, v2.4S, v28.4S             // ...................................*...............
        shsub v14.4S, v21.4S, v2.4S              // ...................................*...............
        mul v2.4S, v19.4S, v29.4S                // ...................................*...............
        sqdmulh v21.4S, v20.4S, v19.4S           // ....................................*..............
        mul v2.4S, v2.4S, v20.4S                 // ....................................*..............
        sqdmulh v2.4S, v2.4S, v28.4S             // ....................................*..............
        shsub v17.4S, v21.4S, v2.4S              // ....................................*..............
        mul v2.4S, v27.4S, v29.4S                // .....................................*.............
        mul v2.4S, v2.4S, v1.4S                  // .....................................*.............
        sqdmulh v21.4S, v1.4S, v27.4S            // .....................................*.............
        sqdmulh v2.4S, v2.4S, v28.4S             // .....................................*.............
        shsub v5.4S, v21.4S, v2.4S               // ......................................*............
        mul v2.4S, v11.4S, v29.4S                // ......................................*............
        sqdmulh v21.4S, v15.4S, v11.4S           // ......................................*............
        mul v2.4S, v2.4S, v15.4S                 // ......................................*............
        add v15.4S, v4.4S, v13.4S                // .......................................*...........
        sub v4.4S, v4.4S, v13.4S                 // .......................................*...........
        add v13.4S, v8.4S, v0.4S                 // .......................................*...........
        sqdmulh v2.4S, v2.4S, v28.4S             // .......................................*...........
        sub v27.4S, v15.4S, v13.4S               // ........................................*..........
        shsub v21.4S, v21.4S, v2.4S              // ........................................*..........
        sub v2.4S, v8.4S, v0.4S                  // ........................................*..........
        add v0.4S, v14.4S, v17.4S                // ........................................*..........
        sub v8.4S, v14.4S, v17.4S                // .........................................*.........
        add v17.4S, v5.4S, v21.4S                // .........................................*.........
        mul v14.4S, v2.4S, v22.S[0]              // .........................................*.........
        sqrdmulh v2.4S, v2.4S, v22.S[1]          // .........................................*.........
        sub v21.4S, v5.4S, v21.4S                // ..........................................*........
        add v5.4S, v15.4S, v13.4S                // ..........................................*........
        add v13.4S, v0.4S, v17.4S                // ..........................................*........
        mls v14.4S, v2.4S, v28.4S                // ..........................................*........
        sub v2.4S, v0.4S, v17.4S                 // ...........................................*.......
        mul v0.4S, v21.4S, v22.S[0]              // ...........................................*.......
        sqrdmulh v21.4S, v21.4S, v22.S[1]        // ...........................................*.......
        add v15.4S, v4.4S, v14.4S                // ...........................................*.......
        sub v11.4S, v4.4S, v14.4S                // ............................................*......
        add v4.4S, v5.4S, v13.4S                 // ............................................*......
        mls v0.4S, v21.4S, v28.4S                // ............................................*......
        add v17.4S, v8.4S, v0.4S                 // ............................................*......
        sub v21.4S, v8.4S, v0.4S                 // .............................................*.....
        sub v8.4S, v5.4S, v13.4S                 // .............................................*.....
        mul v5.4S, v17.4S, v6.S[0]               // .............................................*.....
        sqrdmulh v6.4S, v17.4S, v6.S[1]          // .............................................*.....
        str q8, [x5, #64]                        // ..............................................*.... // @slothy:writes=["ntt_x5_64"]
        str q4, [x5]                             // ..............................................*.... // @slothy:writes=["ntt_x5_0"]
        mls v5.4S, v6.4S, v28.4S                 // ..............................................*....
        sqrdmulh v6.4S, v21.4S, v3.S[1]          // ..............................................*....
        mul v13.4S, v21.4S, v3.S[0]              // ...............................................*...
        sub v0.4S, v15.4S, v5.4S                 // ...............................................*...
        add v14.4S, v15.4S, v5.4S                // ...............................................*...
        str q0, [x5, #80]                        // ...............................................*... // @slothy:writes=["ntt_x5_80"]
        mls v13.4S, v6.4S, v28.4S                // ................................................*..
        str q14, [x5, #16]                       // ................................................*.. // @slothy:writes=["ntt_x5_16"]
        sqrdmulh v6.4S, v2.4S, v10.S[1]          // ................................................*..
        mul v5.4S, v2.4S, v10.S[0]               // ................................................*..
        sub v21.4S, v11.4S, v13.4S               // .................................................*.
        str q21, [x5, #112]                      // .................................................*. // @slothy:writes=["ntt_x5_112"]
        mls v5.4S, v6.4S, v28.4S                 // .................................................*.
        add v6.4S, v11.4S, v13.4S                // .................................................*.
        str q6, [x5, #48]                        // ..................................................* // @slothy:writes=["ntt_x5_48"]
        add v15.4S, v27.4S, v5.4S                // ..................................................*
        sub v17.4S, v27.4S, v5.4S                // ..................................................*
        str q15, [x5, #32]                       // ..................................................* // @slothy:writes=["ntt_x5_32"]
        str q17, [x5, #96]                       // ...................................................* // @slothy:writes=["ntt_x5_96"]

                                                  // ---------------- cycle (expected) ----------------->
                                                  // 0                        25                       50
                                                  // |------------------------|------------------------|-
        // ldr d2, [x7]                           // ...*................................................
        // ldr d7, [x7, #8]                       // .*..................................................
        // ldr d18, [x7, #16]                     // .....*..............................................
        // ldr d12, [x7, #24]                     // ....*...............................................
        // ldr d6, [x7, #32]                      // ......*.............................................
        // ldr d10, [x7, #40]                     // ......*.............................................
        // ldr d3, [x7, #48]                      // ....*...............................................
        // ldr d22, [x7, #56]                     // ....*...............................................
        // ldr q4, [x5]                           // *...................................................
        // ldr q0, [x5, #16]                      // .*..................................................
        // ldr q14, [x5, #32]                     // *...................................................
        // ldr q1, [x5, #48]                      // .*..................................................
        // ldr q15, [x5, #64]                     // *...................................................
        // ldr q13, [x5, #80]                     // .*..................................................
        // ldr q21, [x5, #96]                     // *...................................................
        // ldr q5, [x5, #112]                     // ..*.................................................
        // add v17.4S, v4.4S, v15.4S              // ...*................................................
        // sub v19.4S, v4.4S, v15.4S              // ...*................................................
        // add v15.4S, v0.4S, v13.4S              // ....*...............................................
        // sub v23.4S, v0.4S, v13.4S              // .....*..............................................
        // mul v9.4S, v23.4S, v2.S[0]             // ........*...........................................
        // sqrdmulh v8.4S, v23.4S, v2.S[1]        // ......*.............................................
        // mls v9.4S, v8.4S, v28.4S               // ........*...........................................
        // add v16.4S, v14.4S, v21.4S             // ..*.................................................
        // sub v24.4S, v14.4S, v21.4S             // ..*.................................................
        // mul v20.4S, v24.4S, v7.S[0]            // .....*..............................................
        // sqrdmulh v21.4S, v24.4S, v7.S[1]       // ...*................................................
        // mls v20.4S, v21.4S, v28.4S             // .......*............................................
        // add v13.4S, v1.4S, v5.4S               // .....*..............................................
        // sub v21.4S, v1.4S, v5.4S               // .......*............................................
        // mul v1.4S, v21.4S, v18.S[0]            // .......*............................................
        // sqrdmulh v21.4S, v21.4S, v18.S[1]      // ........*...........................................
        // mls v1.4S, v21.4S, v28.4S              // .........*..........................................
        // add v0.4S, v17.4S, v16.4S              // ......*.............................................
        // sub v5.4S, v17.4S, v16.4S              // .......*............................................
        // add v17.4S, v15.4S, v13.4S             // ........*...........................................
        // sub v21.4S, v15.4S, v13.4S             // .........*..........................................
        // mul v24.4S, v21.4S, v12.S[0]           // .........*..........................................
        // sqrdmulh v21.4S, v21.4S, v12.S[1]      // ..........*.........................................
        // mls v24.4S, v21.4S, v28.4S             // ...........*........................................
        // add v8.4S, v19.4S, v20.4S              // ............*.......................................
        // sub v15.4S, v19.4S, v20.4S             // ..........*.........................................
        // add v13.4S, v9.4S, v1.4S               // ..........*.........................................
        // sub v1.4S, v9.4S, v1.4S                // ..........*.........................................
        // mul v9.4S, v1.4S, v12.S[0]             // ...........*........................................
        // sqrdmulh v21.4S, v1.4S, v12.S[1]       // ...........*........................................
        // mls v9.4S, v21.4S, v28.4S              // ............*.......................................
        // add v4.4S, v0.4S, v17.4S               // ...........*........................................
        // sub v0.4S, v0.4S, v17.4S               // ............*.......................................
        // add v17.4S, v5.4S, v24.4S              // .............*......................................
        // sub v14.4S, v5.4S, v24.4S              // ............*.......................................
        // add v5.4S, v8.4S, v13.4S               // .............*......................................
        // sub v20.4S, v8.4S, v13.4S              // .............*......................................
        // add v1.4S, v15.4S, v9.4S               // ..............*.....................................
        // sub v15.4S, v15.4S, v9.4S              // ..............*.....................................
        // ldr q8, [x8]                           // ..............*.....................................
        // ldr q9, [x8, #16]                      // ...............*....................................
        // ldr q24, [x8, #32]                     // ................*...................................
        // ldr q23, [x8, #48]                     // .........*..........................................
        // ldr q13, [x8, #64]                     // ..............*.....................................
        // ldr q21, [x8, #80]                     // .............*......................................
        // ldr q19, [x8, #96]                     // ................*...................................
        // ldr q27, [x8, #112]                    // ..*.................................................
        // add v11.4S, v8.4S, v13.4S              // ...............*....................................
        // sub v16.4S, v8.4S, v13.4S              // ...............*....................................
        // add v8.4S, v9.4S, v21.4S               // ...............*....................................
        // sub v21.4S, v9.4S, v21.4S              // ................*...................................
        // mul v9.4S, v21.4S, v2.S[0]             // ................*...................................
        // sqrdmulh v2.4S, v21.4S, v2.S[1]        // .................*..................................
        // mls v9.4S, v2.4S, v28.4S               // .................*..................................
        // add v13.4S, v24.4S, v19.4S             // .................*..................................
        // sub v2.4S, v24.4S, v19.4S              // ..................*.................................
        // mul v24.4S, v2.4S, v7.S[0]             // ..................*.................................
        // sqrdmulh v2.4S, v2.4S, v7.S[1]         // ..................*.................................
        // mls v24.4S, v2.4S, v28.4S              // ...................*................................
        // add v21.4S, v23.4S, v27.4S             // .................*..................................
        // sub v2.4S, v23.4S, v27.4S              // ...................*................................
        // mul v7.4S, v2.4S, v18.S[0]             // ...................*................................
        // sqrdmulh v2.4S, v2.4S, v18.S[1]        // ....................*...............................
        // mls v7.4S, v2.4S, v28.4S               // .....................*..............................
        // add v19.4S, v11.4S, v13.4S             // ..................*.................................
        // sub v23.4S, v11.4S, v13.4S             // ...................*................................
        // add v27.4S, v8.4S, v21.4S              // ....................*...............................
        // sub v18.4S, v8.4S, v21.4S              // ....................*...............................
        // mul v2.4S, v18.4S, v12.S[0]            // .....................*..............................
        // sqrdmulh v18.4S, v18.4S, v12.S[1]      // .....................*..............................
        // mls v2.4S, v18.4S, v28.4S              // ......................*.............................
        // add v11.4S, v16.4S, v24.4S             // .....................*..............................
        // sub v8.4S, v16.4S, v24.4S              // ....................*...............................
        // add v13.4S, v9.4S, v7.4S               // ......................*.............................
        // sub v9.4S, v9.4S, v7.4S                // ......................*.............................
        // mul v24.4S, v9.4S, v12.S[0]            // ........................*...........................
        // sqrdmulh v21.4S, v9.4S, v12.S[1]       // .......................*............................
        // mls v24.4S, v21.4S, v28.4S             // .........................*..........................
        // add v7.4S, v19.4S, v27.4S              // ......................*.............................
        // sub v18.4S, v19.4S, v27.4S             // ........................*...........................
        // add v12.4S, v23.4S, v2.4S              // ........................*...........................
        // sub v23.4S, v23.4S, v2.4S              // ........................*...........................
        // add v16.4S, v11.4S, v13.4S             // .......................*............................
        // sub v19.4S, v11.4S, v13.4S             // .........................*..........................
        // add v27.4S, v8.4S, v24.4S              // ..........................*.........................
        // sub v11.4S, v8.4S, v24.4S              // ...........................*........................
        // srshr v21.4S, v7.4S, #25               // .......................*............................
        // mls v7.4S, v21.4S, v28.4S              // .......................*............................
        // srshr v9.4S, v18.4S, #25               // .........................*..........................
        // mls v18.4S, v9.4S, v28.4S              // ...........................*........................
        // srshr v2.4S, v12.4S, #25               // ............................*.......................
        // mls v12.4S, v2.4S, v28.4S              // ............................*.......................
        // srshr v2.4S, v23.4S, #25               // .............................*......................
        // mls v23.4S, v2.4S, v28.4S              // ..............................*.....................
        // srshr v24.4S, v16.4S, #25              // ...........................*........................
        // mls v16.4S, v24.4S, v28.4S             // ...............................*....................
        // srshr v2.4S, v19.4S, #25               // .............................*......................
        // mls v19.4S, v2.4S, v28.4S              // .............................*......................
        // srshr v2.4S, v27.4S, #25               // ............................*.......................
        // mls v27.4S, v2.4S, v28.4S              // .............................*......................
        // srshr v9.4S, v11.4S, #25               // ............................*.......................
        // mls v11.4S, v9.4S, v28.4S              // ...............................*....................
        // sqdmulh v21.4S, v4.4S, v7.4S           // ..........................*.........................
        // mul v2.4S, v7.4S, v29.4S               // .........................*..........................
        // mul v2.4S, v2.4S, v4.4S                // ..........................*.........................
        // sqdmulh v2.4S, v2.4S, v28.4S           // ..........................*.........................
        // shsub v4.4S, v21.4S, v2.4S             // ...........................*........................
        // sqdmulh v21.4S, v0.4S, v18.4S          // ..............................*.....................
        // mul v2.4S, v18.4S, v29.4S              // ..............................*.....................
        // mul v2.4S, v2.4S, v0.4S                // ..............................*.....................
        // sqdmulh v2.4S, v2.4S, v28.4S           // ...............................*....................
        // shsub v13.4S, v21.4S, v2.4S            // ...............................*....................
        // sqdmulh v21.4S, v17.4S, v12.4S         // ................................*...................
        // mul v2.4S, v12.4S, v29.4S              // ................................*...................
        // mul v2.4S, v2.4S, v17.4S               // ................................*...................
        // sqdmulh v2.4S, v2.4S, v28.4S           // ................................*...................
        // shsub v8.4S, v21.4S, v2.4S             // .................................*..................
        // sqdmulh v21.4S, v14.4S, v23.4S         // .................................*..................
        // mul v2.4S, v23.4S, v29.4S              // .................................*..................
        // mul v2.4S, v2.4S, v14.4S               // .................................*..................
        // sqdmulh v2.4S, v2.4S, v28.4S           // ..................................*.................
        // shsub v0.4S, v21.4S, v2.4S             // ..................................*.................
        // sqdmulh v21.4S, v5.4S, v16.4S          // ..................................*.................
        // mul v2.4S, v16.4S, v29.4S              // ..................................*.................
        // mul v2.4S, v2.4S, v5.4S                // ...................................*................
        // sqdmulh v2.4S, v2.4S, v28.4S           // ...................................*................
        // shsub v14.4S, v21.4S, v2.4S            // ...................................*................
        // sqdmulh v21.4S, v20.4S, v19.4S         // ....................................*...............
        // mul v2.4S, v19.4S, v29.4S              // ...................................*................
        // mul v2.4S, v2.4S, v20.4S               // ....................................*...............
        // sqdmulh v2.4S, v2.4S, v28.4S           // ....................................*...............
        // shsub v17.4S, v21.4S, v2.4S            // ....................................*...............
        // sqdmulh v21.4S, v1.4S, v27.4S          // .....................................*..............
        // mul v2.4S, v27.4S, v29.4S              // .....................................*..............
        // mul v2.4S, v2.4S, v1.4S                // .....................................*..............
        // sqdmulh v2.4S, v2.4S, v28.4S           // .....................................*..............
        // shsub v5.4S, v21.4S, v2.4S             // ......................................*.............
        // sqdmulh v21.4S, v15.4S, v11.4S         // ......................................*.............
        // mul v2.4S, v11.4S, v29.4S              // ......................................*.............
        // mul v2.4S, v2.4S, v15.4S               // ......................................*.............
        // sqdmulh v2.4S, v2.4S, v28.4S           // .......................................*............
        // shsub v21.4S, v21.4S, v2.4S            // ........................................*...........
        // add v15.4S, v4.4S, v13.4S              // .......................................*............
        // sub v4.4S, v4.4S, v13.4S               // .......................................*............
        // add v13.4S, v8.4S, v0.4S               // .......................................*............
        // sub v2.4S, v8.4S, v0.4S                // ........................................*...........
        // add v0.4S, v14.4S, v17.4S              // ........................................*...........
        // sub v8.4S, v14.4S, v17.4S              // .........................................*..........
        // add v17.4S, v5.4S, v21.4S              // .........................................*..........
        // sub v21.4S, v5.4S, v21.4S              // ..........................................*.........
        // add v5.4S, v15.4S, v13.4S              // ..........................................*.........
        // sub v27.4S, v15.4S, v13.4S             // ........................................*...........
        // mul v14.4S, v2.4S, v22.S[0]            // .........................................*..........
        // sqrdmulh v2.4S, v2.4S, v22.S[1]        // .........................................*..........
        // mls v14.4S, v2.4S, v28.4S              // ..........................................*.........
        // add v15.4S, v4.4S, v14.4S              // ...........................................*........
        // sub v11.4S, v4.4S, v14.4S              // ............................................*.......
        // add v13.4S, v0.4S, v17.4S              // ..........................................*.........
        // sub v2.4S, v0.4S, v17.4S               // ...........................................*........
        // mul v0.4S, v21.4S, v22.S[0]            // ...........................................*........
        // sqrdmulh v21.4S, v21.4S, v22.S[1]      // ...........................................*........
        // mls v0.4S, v21.4S, v28.4S              // ............................................*.......
        // add v17.4S, v8.4S, v0.4S               // ............................................*.......
        // sub v21.4S, v8.4S, v0.4S               // .............................................*......
        // add v4.4S, v5.4S, v13.4S               // ............................................*.......
        // sub v8.4S, v5.4S, v13.4S               // .............................................*......
        // mul v5.4S, v17.4S, v6.S[0]             // .............................................*......
        // sqrdmulh v6.4S, v17.4S, v6.S[1]        // .............................................*......
        // mls v5.4S, v6.4S, v28.4S               // ..............................................*.....
        // add v14.4S, v15.4S, v5.4S              // ...............................................*....
        // sub v0.4S, v15.4S, v5.4S               // ...............................................*....
        // mul v5.4S, v2.4S, v10.S[0]             // ................................................*...
        // sqrdmulh v6.4S, v2.4S, v10.S[1]        // ................................................*...
        // mls v5.4S, v6.4S, v28.4S               // .................................................*..
        // add v15.4S, v27.4S, v5.4S              // ..................................................*.
        // sub v17.4S, v27.4S, v5.4S              // ..................................................*.
        // mul v13.4S, v21.4S, v3.S[0]            // ...............................................*....
        // sqrdmulh v6.4S, v21.4S, v3.S[1]        // ..............................................*.....
        // mls v13.4S, v6.4S, v28.4S              // ................................................*...
        // add v6.4S, v11.4S, v13.4S              // .................................................*..
        // sub v21.4S, v11.4S, v13.4S             // .................................................*..
        // str q4, [x5]                           // ..............................................*.....
        // str q14, [x5, #16]                     // ................................................*...
        // str q15, [x5, #32]                     // ..................................................*.
        // str q6, [x5, #48]                      // ..................................................*.
        // str q8, [x5, #64]                      // ..............................................*.....
        // str q0, [x5, #80]                      // ...............................................*....
        // str q17, [x5, #96]                     // ...................................................*
        // str q21, [x5, #112]                    // .................................................*..

        slothy_zone8_end:
    add x5, x5, #128
    add x8, x8, #128
    subs x9, x9, #128
    b.ne .Lwntt_spectral_11111111
    ret
.Lwntt_pack:
.Lwntt_pack_loop:

    // Reconstruct signed CRT representatives with a shared rounded quotient.
        slothy_zone9_begin:
                                               // Instructions:    51
                                               // Expected cycles: 12
                                               // Expected IPC:    4.25
                                               //
                                               // ----- cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|----
        ldr q18, [x7, #32]                     // *............................. // @slothy:reads=["ntt_x7_32"]
        ldr q16, [x7, #16]                     // *............................. // @slothy:reads=["ntt_x7_16"]
        ldr q24, [x8]                          // *............................. // @slothy:reads=["ntt_x8_0"]
        ldr q1, [x6]                           // *............................. // @slothy:reads=["ntt_x6_0"]
        ldr q22, [x5]                          // .*............................ // @slothy:reads=["ntt_x5_0"]
        ldr q2, [x7]                           // .*............................ // @slothy:reads=["ntt_x7_0"]
        smull v20.2D, v24.2S, v16.S[0]         // .*............................
        add v7.4S, v24.4S, v1.4S               // .*............................
        add v9.4S, v7.4S, v22.4S               // ..*...........................
        smlal v20.2D, v1.2S, v16.S[1]          // ..*...........................
        srshr v7.4S, v9.4S, #25                // ..*...........................
        smull v9.2D, v24.2S, v2.S[0]           // ..*...........................
        smlal v20.2D, v22.2S, v16.S[2]         // ...*..........................
        smlal v20.2D, v7.2S, v16.S[3]          // ...*..........................
        smlal v9.2D, v1.2S, v2.S[1]            // ...*..........................
        smull v12.2D, v7.2S, v18.S[0]          // ...*..........................
        smlal v9.2D, v22.2S, v2.S[2]           // ....*.........................
        smlal v9.2D, v7.2S, v2.S[3]            // ....*.........................
        smull2 v10.2D, v7.4S, v18.S[0]         // ....*.........................
        shl v11.2D, v12.2D, #32                // ....*.........................
        add v12.2D, v20.2D, v11.2D             // .....*........................
        smull2 v20.2D, v24.4S, v2.S[0]         // .....*........................
        smull2 v24.2D, v24.4S, v16.S[0]        // .....*........................
        shl v18.2D, v10.2D, #32                // .....*........................
        smlal2 v20.2D, v1.4S, v2.S[1]          // ......*.......................
        smlal2 v20.2D, v22.4S, v2.S[2]         // ......*.......................
        smlal2 v20.2D, v7.4S, v2.S[3]          // ......*.......................
        smlal2 v24.2D, v1.4S, v16.S[1]         // ......*.......................
        smlal2 v24.2D, v22.4S, v16.S[2]        // .......*......................
        smlal2 v24.2D, v7.4S, v16.S[3]         // .......*......................
        add v3.2D, v24.2D, v18.2D              // .......*......................
        uzp1 v24.2D, v9.2D, v20.2D             // .......*......................
        uzp2 v9.2D, v9.2D, v20.2D              // ........*.....................
        uzp1 v11.2D, v12.2D, v3.2D             // ........*.....................
        uzp2 v0.2D, v12.2D, v3.2D              // ........*.....................
        sshr v10.2D, v24.2D, #32               // ........*.....................
        add v12.2D, v11.2D, v9.2D              // .........*....................
        add v8.2D, v12.2D, v10.2D              // .........*....................
        sshr v7.2D, v8.2D, #32                 // .........*....................
        sli v24.2D, v8.2D, #32                 // .........*....................
        add v27.2D, v0.2D, v7.2D               // ..........*...................
        umov x13, v24.d[0]                     // ..........*...................
        umov x17, v27.d[0]                     // ..........*...................
        adds x14, x13, x11                     // ..........*...................
        umov x13, v24.d[1]                     // ...........*..................
        adc x11, x17, xzr                      // ...........*..................
        str x14, [x0, #0]                      // ...........*.................. // @slothy:writes=["ntt_x0_0"]
        umov x16, v27.d[1]                     // ...........*..................
        adds x13, x13, x11                     // ............*.................
        str x13, [x0, #8]                      // ............*................. // @slothy:writes=["ntt_x0_8"]
        adc x11, x16, xzr                      // ............*.................

                                                // ------ cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|-----
        // ldr q24, [x8]                        // *..............................
        // ldr q1, [x6]                         // *..............................
        // ldr q22, [x5]                        // .*.............................
        // add v7.4S, v24.4S, v1.4S             // .*.............................
        // add v9.4S, v7.4S, v22.4S             // ..*............................
        // srshr v7.4S, v9.4S, #25              // ..*............................
        // ldr q2, [x7]                         // .*.............................
        // ldr q16, [x7, #16]                   // *..............................
        // ldr q18, [x7, #32]                   // *..............................
        // smull v9.2D, v24.2S, v2.S[0]         // ..*............................
        // smlal v9.2D, v1.2S, v2.S[1]          // ...*...........................
        // smlal v9.2D, v22.2S, v2.S[2]         // ....*..........................
        // smlal v9.2D, v7.2S, v2.S[3]          // ....*..........................
        // smull v20.2D, v24.2S, v16.S[0]       // .*.............................
        // smlal v20.2D, v1.2S, v16.S[1]        // ..*............................
        // smlal v20.2D, v22.2S, v16.S[2]       // ...*...........................
        // smlal v20.2D, v7.2S, v16.S[3]        // ...*...........................
        // smull v12.2D, v7.2S, v18.S[0]        // ...*...........................
        // shl v11.2D, v12.2D, #32              // ....*..........................
        // add v12.2D, v20.2D, v11.2D           // .....*.........................
        // smull2 v20.2D, v24.4S, v2.S[0]       // .....*.........................
        // smlal2 v20.2D, v1.4S, v2.S[1]        // ......*........................
        // smlal2 v20.2D, v22.4S, v2.S[2]       // ......*........................
        // smlal2 v20.2D, v7.4S, v2.S[3]        // ......*........................
        // smull2 v24.2D, v24.4S, v16.S[0]      // .....*.........................
        // smlal2 v24.2D, v1.4S, v16.S[1]       // ......*........................
        // smlal2 v24.2D, v22.4S, v16.S[2]      // .......*.......................
        // smlal2 v24.2D, v7.4S, v16.S[3]       // .......*.......................
        // smull2 v10.2D, v7.4S, v18.S[0]       // ....*..........................
        // shl v18.2D, v10.2D, #32              // .....*.........................
        // add v3.2D, v24.2D, v18.2D            // .......*.......................
        // uzp1 v24.2D, v9.2D, v20.2D           // .......*.......................
        // uzp2 v9.2D, v9.2D, v20.2D            // ........*......................
        // uzp1 v11.2D, v12.2D, v3.2D           // ........*......................
        // uzp2 v0.2D, v12.2D, v3.2D            // ........*......................
        // add v12.2D, v11.2D, v9.2D            // .........*.....................
        // sshr v10.2D, v24.2D, #32             // ........*......................
        // add v8.2D, v12.2D, v10.2D            // .........*.....................
        // sshr v7.2D, v8.2D, #32               // .........*.....................
        // add v27.2D, v0.2D, v7.2D             // ..........*....................
        // sli v24.2D, v8.2D, #32               // .........*.....................
        // umov x13, v24.d[0]                   // ..........*....................
        // umov x17, v27.d[0]                   // ..........*....................
        // adds x14, x13, x11                   // ..........*....................
        // adc x11, x17, xzr                    // ...........*...................
        // str x14, [x0, #0]                    // ...........*...................
        // umov x13, v24.d[1]                   // ...........*...................
        // umov x16, v27.d[1]                   // ...........*...................
        // adds x13, x13, x11                   // ............*..................
        // adc x11, x16, xzr                    // ............*..................
        // str x13, [x0, #8]                    // ............*..................

        slothy_zone9_end:
    add x5, x5, #16
    add x6, x6, #16
    add x8, x8, #16
    add x0, x0, #16
    subs x9, x9, #16
    b.ne .Lwntt_pack_loop
    ret
.Lwntt_restore:
    add sp, sp, #4, lsl #12
    ldp d14, d15, [sp, #48]
    ldp d12, d13, [sp, #32]
    ldp d10, d11, [sp, #16]
    ldp d8, d9, [sp], #64
    ldr x30, [sp], #16
    ret
.size mul16384, .-mul16384

.section .rodata
.p2align 4
.Lwntt_constants0:
    .word 33538049, 33538049, 33538049, 33538049
    .word 234897409, 234897409, 234897409, 234897409
    .word 5589675, 5589675, 5589675, 5589675
    .word 357913952, 357913952, 357913952, 357913952
    .word 64, 64, 64, 64
    .word 33554431, 33554431, 33554431, 33554431
    .word 16383, 16383, 16383, 16383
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
.Lwntt_f0_pair1024:
    .word 1, 909892, 16712099, -13309390
    .word 64, 58261534, 1070096812, -852217056
    .word 12389077, 13633951, 460633, 1283283
    .word 793288252, 872999107, 29494913, 82170232
    .word 1, 16712099, 12475334, 3561958
    .word 64, 1070096812, 798811397, 228076671
    .word 12475334, -14384514, 3561958, 14185372
    .word 798811397, -921058604, 228076671, 908307290
    .word -11778548, 11113330, 7058566, -3648628
    .word -754195309, 711600560, 451968898, -233626260
    .word 4804125, 8802883, 242917, 6273529
    .word 307614193, 563659720, 15554282, 401701988
    .word 4804125, -13788013, 8802883, 15342309
    .word 307614193, -882863892, 563659720, 982387428
    .word 6966236, -1164243, -2576042, -12838952
    .word 446056892, -74547950, -164947224, -822094317
    .word 6139687, 12025335, 13679621, -16074529
    .word 393131915, 769997392, 875923415, -1029272400
    .word 242917, 12492054, 6273529, -9167030
    .word 15554282, 799882000, 401701988, -586976512
    .word 14128643, 2598268, 12654997, -4908944
    .word 904674861, 166370383, 810315446, -314325886
    .word 15240698, 11435582, -2692051, -5765705
    .word 975881147, 732234763, -172375427, -369185375
    .word 6139687, -14276175, 12025335, 1165619
    .word 393131915, -914121521, 769997392, 74636057
    .word -11508228, 5067404, 12921897, -3746953
    .word -736886378, 324472280, 827405390, -239922134
    .word -4476561, -8392121, -7054995, 7750122
    .word -286639856, -537358110, -451740243, 496250103
    .word 13679621, 1585562, -16074529, -8019772
    .word 875923415, 101525538, -1029272400, -513516133
    .word -12187981, 11950386, -11476272, 4087673
    .word -780411821, 765198313, -734840195, 261738866
    .word 13464684, -5297196, 4932339, -12086541
    .word 862160727, -339186152, 315823897, -773916490
    .word 15240698, 9607998, 11435582, -1587057
    .word 975881147, 615212250, 732234763, -101621265
    .word 4865265, 10923625, 16334909, 12920596
    .word 311529065, 699453509, 1045944860, 827322085
    .word 16083485, 11543308, 2414503, 8903300
    .word 1029845864, 739132595, 154603677, 570089547
    .word -2692051, 9278272, -5765705, -13077084
    .word -172375427, 594099478, -369185375, -837342210
    .word -13684730, 11565021, -11704557, -9470090
    .word -876250551, 740522905, -749457572, -606381827
    .word 2192338, -4856490, 3983588, 16548644
    .word 140378172, -310967190, 255074172, 1059630582
    .word -4476561, 9009638, -8392121, -14302661
    .word -286639856, 576898504, -537358110, -915817453
    .word 4109045, -991331, 1681603, 4245398
    .word 263107343, -63476176, 107675165, 271838197
    .word 10424339, -5239763, 5489875, 10430294
    .word 667483596, -335508645, 351523632, 667864902
    .word -7054995, -317793, 7750122, -3252014
    .word -451740243, -20348687, 496250103, -208230565
    .word 8269294, 3777245, 6360167, 7640916
    .word 529493342, 241861769, 407249528, 489257505
    .word 7918399, 9325310, -7694833, 8526977
    .word 507025092, 597111380, -492709878, 545993110
    .word 13464684, -7507523, -5297196, 10911154
    .word 862160727, -480716182, -339186152, 698654975
    .word 4321421, -8006277, -14230745, -3995522
    .word 276706046, -512652031, -911212581, -255838321
    .word 10522988, -3260205, 6005586, 15885663
    .word 673800216, -208755045, 384545259, 1017179071
    .word 4932339, 1770453, -12086541, 14684018
    .word 315823897, 113364342, -773916490, 940236224
    .word -2530073, -7960707, -3480869, -15660784
    .word -162003771, -509734126, -222884440, -1002779785
    .word 3875105, 4227620, 9657314, 8271101
    .word 248127869, 270699850, 618370016, 529609046
    .word 16083485, 7266617, 11543308, -14278692
    .word 1029845864, 465290667, 739132595, -914282688
    .word -9354257, -10458926, -4616144, 12146165
    .word -598964893, -669698245, -295577532, 777734290
    .word -12659089, 9681031, 16460002, -7830889
    .word -810577462, 619888646, 1053954723, -501421716
    .word 2414503, -6474118, 8903300, -7216252
    .word 154603677, -414545955, 570089547, -462065732
    .word 5691357, 10671501, 10979461, 10920386
    .word 364424779, 683309691, 703028759, 699246112
    .word 6293486, -6397875, -4209803, -988453
    .word 402979859, -409664019, -269559005, -63291894
    .word 2192338, 14729074, -4856490, -8676987
    .word 140378172, 943121216, -310967190, -555598440
    .word -12995016, 12843021, -963485, -16230809
    .word -832087292, 822354860, -61693162, -1039279206
    .word 8104054, -11461982, -3686954, 589285
    .word 518912816, -733925188, -236080323, 37732663
    .word 3983588, 10206821, 16548644, 1541065
    .word 255074172, 653555643, 1059630582, 98676339
    .word -4613772, -9563196, 4816267, 102530
    .word -295425650, -612343522, 308391661, 6565125
    .word 9474757, -13144610, -3914684, -14991563
    .word 606680661, -841665985, -250662162, -959928719
    .word 10424339, -7128498, -5239763, 16458048
    .word 667483596, -456446733, -335508645, 1053829606
    .word -11625558, -950989, -15618988, -11655791
    .word -744399166, -60893027, -1000103534, -746335023
    .word 9793727, 6951213, -2604505, 7803773
    .word 627104713, 445094950, -166769746, 499685444
    .word 5489875, 2787391, 10430294, 11652473
    .word 351523632, 178480167, 667864902, 746122567
    .word -8515645, 11738179, 15158226, -6389413
    .word -545267508, 751610431, 970600361, -409122186
    .word -5451882, -9996655, 7737795, -5882731
    .word -349090892, -640098449, 495460789, -376678698
    .word 7918399, 9450385, 9325310, -816333
    .word 507025092, 605120091, 597111380, -52270833
    .word 10868558, -16380698, 11829523, -12490397
    .word 695927500, -1048876788, 757459303, -799775900
    .word 16753300, -2017786, -4340882, -1466741
    .word 1072734964, -129201387, -277952159, -93917279
    .word -7694833, 3197302, 8526977, 2976922
    .word -492709878, 204727286, 545993110, 190616077
    .word -7794690, -1313401, 8237325, -7071620
    .word -499103848, -84098725, 527446326, -452804763
    .word 1991810, 7363514, -13179805, 4064373
    .word 127538111, 471495104, -843919565, 260246938
    .word 10522988, 4988286, -3260205, 5986190
    .word 673800216, 319406255, -208755045, 383303308
    .word -1612194, -1697837, 14847483, 10331950
    .word -103230819, -108714648, 950703094, 661567811
    .word -4234185, 11909079, -8923153, 4424972
    .word -271120215, 762553374, -571360760, 283336547
    .word 6005586, 13257044, 15885663, 9320376
    .word 384545259, 848865276, 1017179071, 596795450
    .word 8748357, 5345588, -14875827, -9551117
    .word 560168351, 342284753, -952517996, -611570088
    .word 10542453, 12209579, -10630913, -7287199
    .word 675046584, 781794768, -680710790, -466608558
    .word 3875105, 4871192, 4227620, -2451064
    .word 248127869, 311908578, 270699850, -156944724
    .word -5078337, 29420, 5659538, 2154240
    .word -325172334, 1883800, 362387368, 137938709
    .word 12087618, 6452874, 9171810, 10476677
    .word 773985452, 413185675, 587282582, 670834864
    .word 9657314, 9759892, 8271101, 4587688
    .word 618370016, 624938215, 529609046, 293755459
    .word -5531725, -16081976, -9299598, -13598765
    .word -354203340, -1029749241, -595465009, -870746103
    .word 279779, -12755214, -1826293, 11459296
    .word 17914603, -816732467, -116939848, 733753200
    .word -12659089, 4354319, 9681031, -8835100
    .word -810577462, 278812547, 619888646, -565722615
    .word -13837516, 8019014, -639805, 3482
    .word -886033631, 513467597, -40967522, 222957
    .word -11101398, -4825458, 14988069, -12124324
    .word -710836539, -308980172, 959704993, -776335783
    .word 16460002, 5902246, -7830889, -4129791
    .word 1053954723, 377928268, -501421716, -264435735
    .word 15667338, 3013703, 6287738, 7339533
    .word 1003199446, 192971210, 402611808, 469959570
    .word 3695491, -260568, 9146026, 2569613
    .word 236626957, -16684498, 585631599, 164535567
    .word 6293486, 5463105, -6397875, -8424325
    .word 402979859, 349809515, -409664019, -539420173
    .word -14570591, -6340374, -8080873, -7523201
    .word -932973350, -405982157, -517428507, -481720065
    .word -304118, 6435925, -15370336, -10098393
    .word -19473060, 412100409, -984182032, -646612862
    .word -4209803, 15119161, -988453, 4382957
    .word -269559005, 968098980, -63291894, 280646274
    .word 16624902, -2138180, -4192119, 7385769
    .word 1064513478, -136910367, -268426676, 472920120
    .word -2858163, -7486867, 8889741, -14098959
    .word -183011788, -479393553, 569221347, -902774157
    .word 8104054, 4296832, -11461982, -6318659
    .word 518912816, 275131581, -733925188, -404591718
    .word -1517525, 11158079, 8624188, 14652921
    .word -97169043, 714465895, 552217653, 938245044
    .word 8008960, 2185626, 8308927, 14050133
    .word 512823827, 139948394, 532031093, 899647766
    .word -3686954, 14016404, 589285, 12917857
    .word -236080323, 897488056, 37732663, 827146704
    .word -6252732, 16731318, 581429, 8410742
    .word -400370329, 1071327429, 37229633, 538550436
    .word -12222564, -4797572, 3851879, -15142677
    .word -782626214, -307194596, 246640679, -969604739
    .word 9474757, 16562745, -13144610, -4137985
    .word 606680661, 1060533487, -841665985, -264960407
    .word -12851201, 3493803, 12348713, 10916918
    .word -822878636, 223712620, 790703694, 699024052
    .word -7244859, 16601476, -12177316, 1867177
    .word -463897475, 1063013482, -779728928, 119557702
    .word -3914684, 2377966, -14991563, -7337769
    .word -250662162, 152264167, -959928719, -469846619
    .word -15923866, 9032361, 7645611, -16605911
    .word -1019625258, 578353486, 489558131, -1063297461
    .word 8861992, 6007462, 9707572, -1956513
    .word 567444544, 384665381, 621588099, -125277999
    .word 9793727, 6537939, 6951213, 13052233
    .word 627104713, 418632494, 445094950, 835750969
    .word 9801917, 13106541, 10264054, 7807383
    .word 627629129, 839228378, 657220345, 499916597
    .word 12389077, 460633, -11778548, 7058566
    .word 793288252, 29494913, -754195309, 451968898
    .word -2604505, 13816929, 7803773, 15502383
    .word -166769746, 884715420, 499685444, 992637169
    .word 13483701, -9724643, 2137163, -15640722
    .word 863378410, -622681177, 136845247, -1001495189
    .word 6966236, -2576042, 14128643, 12654997
    .word 446056892, -164947224, 904674861, 810315446
    .word -5451882, -10989154, -9996655, 11396079
    .word -349090892, -703649414, -640098449, 729705336
    .word 200391, -12204641, 12347814, -2162814
    .word 12831289, -781478582, 790646130, -138487713
    .word -11508228, 12921897, -12187981, -11476272
    .word -736886378, 827405390, -780411821, -734840195
    .word 7737795, 15755717, -5882731, -10792701
    .word 495460789, 1008858465, -376678698, -691070280
    .word -15054915, 1090478, -5971289, 2923310
    .word -963985227, 69824684, -382349179, 187183232
    .word 4865265, 16334909, -13684730, -11704557
    .word 311529065, 1045944860, -876250551, -749457572
    .word 16753300, 13150169, -2017786, 6077295
    .word 1072734964, 842021934, -129201387, 389136877
    .word -6283670, 4915733, -15774049, -5847060
    .word -402351329, 314760594, -1010032286, -374394639
    .word 4109045, 1681603, 8269294, 6360167
    .word 263107343, 107675165, 529493342, 407249528
    .word -4340882, 8687937, -1466741, 3681885
    .word -277952159, 556299582, -93917279, 235755748
    .word 14671448, 15215754, -15016926, -10750853
    .word 939431351, 974283952, -961552744, -688390700
    .word 4321421, -14230745, -2530073, -3480869
    .word 276706046, -911212581, -162003771, -222884440
    .word 1991810, 2892658, 7363514, 5817611
    .word 127538111, 185220546, 471495104, 372508982
    .word -5309948, 12133324, -6990763, -12954256
    .word -340002679, 776912064, -447627387, -829477378
    .word -9354257, -4616144, 5691357, 10979461
    .word -598964893, -295577532, 364424779, 703028759
    .word -13179805, 1049870, 4064373, 428633
    .word -843919565, 67224502, 260246938, 27445913
    .word 6958747, -7121484, 4513415, -13898870
    .word 445577362, -455997617, 288999665, -889962205
    .word -12995016, -963485, -4613772, 4816267
    .word -832087292, -61693162, -295425650, 308391661
    .word -4234185, -1217194, 11909079, -232187
    .word -271120215, -77938470, 762553374, -14867227
    .word -10181218, 4010226, -99510, 9379380
    .word -651916251, 256779837, -6371751, 600573551
    .word -11625558, -15618988, -8515645, 15158226
    .word -744399166, -1000103534, -545267508, 970600361
    .word -8923153, -13399262, 4424972, 3840574
    .word -571360760, -857971674, 283336547, 245916805
    .word -3273776, -156110, -9602605, -943180
    .word -209624013, -9995921, -614866930, -60393007
    .word 10868558, 11829523, -7794690, 8237325
    .word 695927500, 757459303, -499103848, 527446326
    .word 10542453, 7946194, 12209579, -13399684
    .word 675046584, 508804841, 781794768, -857998695
    .word 13199301, -3423359, -7128304, 3589040
    .word 845167918, -219202002, -456434311, 229810765
    .word -1612194, 14847483, 8748357, -14875827
    .word -103230819, 950703094, 560168351, -952517996
    .word -10630913, -5674914, -7287199, 8828939
    .word -680710790, -363371913, -466608558, 565328118
    .word 5414501, 5897988, 8262659, 3492645
    .word 346697339, 377655623, 529068494, 223638472
    .word -5078337, 5659538, -5531725, -9299598
    .word -325172334, 362387368, -354203340, -595465009
    .word 12087618, -7333755, 6452874, 12805325
    .word 773985452, -469589598, 413185675, 819941137
    .word -1626704, 9760549, 2385263, -16043341
    .word -104159912, 624980284, 152731403, -1027275393
    .word -13837516, -639805, 15667338, 6287738
    .word -886033631, -40967522, 1003199446, 402611808
    .word 9171810, 16735752, 10476677, -9230582
    .word 587282582, 1071611344, 670834864, -591045827
    .word -3497530, -16173248, -16752898, -16292124
    .word -223951265, -1035593502, -1072709224, -1043205282
    .word -14570591, -8080873, 16624902, -4192119
    .word -932973350, -517428507, 1064513478, -268426676
    .word 279779, 14881958, -12755214, 8217611
    .word 17914603, 952910572, -816732467, 526184014
    .word 12671784, 9635765, -11282200, 10819912
    .word 811390339, 616990206, -722413519, 692812635
    .word -1517525, 8624188, -6252732, 581429
    .word -97169043, 552217653, -400370329, 37229633
    .word -1826293, 13861496, 11459296, 10626324
    .word -116939848, 887569101, 733753200, 680416951
    .word -8762250, -2630671, -15940402, -11895799
    .word -561057937, -168445188, -1020684078, -761703039
    .word -12851201, 12348713, -15923866, 7645611
    .word -822878636, 790703694, -1019625258, 489558131
    .word -11101398, -16555098, -4825458, -11945701
    .word -710836539, -1060043840, -308980172, -764898327
    .word 9900307, -9210409, 10218292, -9951512
    .word 633929165, -589754124, 654290146, -637207886
    .word 9801917, 10264054, 13483701, 2137163
    .word 627629129, 657220345, 863378410, 136845247
    .word 14988069, 14289776, -12124324, 12734807
    .word 959704993, 914992410, -776335783, 815425781
    .word 2540610, 3610697, -9427267, -2798777
    .word 162678468, 231197491, -603639816, -179209227
    .word 200391, 12347814, -15054915, -5971289
    .word 12831289, 790646130, -963985227, -382349179
    .word 3695491, 6442281, -260568, -8270275
    .word 236626957, 412507391, -16684498, -529556157
    .word -7203465, -721661, 7890759, 13572255
    .word -461246964, -46208866, 505255268, 869048634
    .word -6283670, -15774049, 14671448, -15016926
    .word -402351329, -1010032286, 939431351, -961552744
    .word 9146026, -823325, 2569613, -1236190
    .word 585631599, -52718540, 164535567, -79154807
    .word 6457827, -8136214, 12293225, -2406633
    .word 413502821, -520972061, 787150727, -154099751
    .word -5309948, -6990763, 6958747, 4513415
    .word -340002679, -447627387, 445577362, 288999665
    .word -304118, 7907043, 6435925, -14989692
    .word -19473060, 506297953, 412100409, -959808916
    .word -9818328, 12625701, 1643979, 12816819
    .word -628679946, 808439586, 105266052, 820677113
    .word -10181218, -99510, -3273776, -9602605
    .word -651916251, -6371751, -209624013, -614866930
    .word -15370336, -12868761, -10098393, 5819023
    .word -984182032, -824003025, -646612862, 372599394
    .word 3599170, -343014, -610494, 7098939
    .word 230459402, -21963620, -39090702, 454554033
    .word 13199301, -7128304, 5414501, 8262659
    .word 845167918, -456434311, 346697339, 529068494
    .word -2858163, -12252838, -7486867, 8124516
    .word -183011788, -784564697, -479393553, 520223024
    .word 7257433, 6069381, 5454365, -10336342
    .word 464702604, 388630133, 349249882, -661849037
    .word -1626704, 2385263, -3497530, -16752898
    .word -104159912, 152731403, -223951265, -1072709224
    .word 8889741, -2439848, -14098959, 8506415
    .word 569221347, -156226550, -902774157, 544676499
    .word -13966190, 9904865, 12897300, -14481794
    .word -894272790, 634221019, 825830413, -927287565
    .word 12671784, -11282200, -8762250, -15940402
    .word 811390339, -722413519, -561057937, -1020684078
    .word 8008960, 7193404, 2185626, 11458888
    .word 512823827, 460602746, 139948394, 733727075
    .word -3820491, -15418122, 5881680, -6438419
    .word -244630865, -987241830, 376611401, -412260103
    .word 9900307, 10218292, 2540610, -9427267
    .word 633929165, 654290146, 162678468, -603639816
    .word 8308927, 12124206, 14050133, 3021718
    .word 532031093, 776328227, 899647766, 193484421
    .word -7231673, -10347712, 3818911, -13613180
    .word -463053158, -662577072, 244529696, -871669114
    .word -7203465, 7890759, 6457827, 12293225
    .word -461246964, 505255268, 413502821, 787150727
    .word -12222564, 3845312, -4797572, 6537567
    .word -782626214, 246220185, -307194596, 418608674
    .word -16553537, 6917896, 16576765, -917390
    .word -1059943887, 442961621, 1061431205, -58741641
    .word -9818328, 1643979, 3599170, -610494
    .word -628679946, 105266052, 230459402, -39090702
    .word 3851879, 690470, -15142677, 1243443
    .word 246640679, 44211666, -969604739, 79619226
    .word 2679681, 4142152, 5635111, 11948843
    .word 171583360, 265227226, 360823276, 765099513
    .word 7257433, 5454365, -13966190, 12897300
    .word 464702604, 349249882, -894272790, 825830413
    .word -7244859, -1562082, 16601476, 12930992
    .word -463897475, -100022084, 1063013482, 827987754
    .word -6841570, 8078597, 15968047, 12323389
    .word -438074370, 517282772, 1022454223, 789082167
    .word -3820491, 5881680, -7231673, 3818911
    .word -244630865, 376611401, -463053158, 244529696
    .word -12177316, -10085644, 1867177, -7533309
    .word -779728928, -645796527, 119557702, -482367293
    .word 9451573, -16478611, -1367729, 10708975
    .word 605196160, -1055146281, -87577416, 685709199
    .word -16553537, 16576765, 2679681, 5635111
    .word -1059943887, 1061431205, 171583360, 360823276
    .word 8861992, 3117941, 6007462, 9773937
    .word 567444544, 199645701, 384665381, 625837534
    .word 76436, -9408714, 8788852, -6893723
    .word 4894294, -602451844, 562761297, -441413793
    .word -6841570, 15968047, 9451573, -1367729
    .word -438074370, 1022454223, 605196160, -87577416
    .word 9707572, -6786808, -1956513, -15885676
    .word 621588099, -434567890, -125277999, -1017179904
    .word 10820456, 16686312, -60094, -12029978
    .word 692847468, 1068445638, -3847895, -770294689
    .word 76436, 8788852, 10820456, -60094
    .word 4894294, 562761297, 692847468, -3847895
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
.Lwntt_i0_pair1024:
    .word 5589675, 13184346, -11169334, -2781052
    .word 357913952, 844210331, -715186567, -178074273
    .word -7654521, -8531737, -16442939, -10048215
    .word -490128650, -546297899, -1052862157, -643399901
    .word 1, 60094, -10820456, -8788852
    .word 64, 3847895, -692847468, -562761297
    .word -12982759, -4440721, 9714541, 1568119
    .word -831302461, -284344976, 622034333, 100408641
    .word 9561421, 15140035, 10178106, 5070018
    .word 612229866, 969435568, 651716986, 324639658
    .word -76436, 1367729, -9451573, -15968047
    .word -4894294, 87577416, -605196160, -1022454223
    .word -11192089, -7374504, -5361720, 8336110
    .word -716643598, -472198808, -343317705, 533771655
    .word 9702351, -15513473, -5900871, -9498409
    .word 621253792, -993347275, -377840225, -608195128
    .word 6841570, -5635111, -2679681, -16576765
    .word 438074370, -360823276, -171583360, -1061431205
    .word -7164937, -7643573, -8251016, 4243242
    .word -458779968, -489427636, -528322978, 271700146
    .word -9149797, -13334515, 8412437, 260347
    .word -585873061, -853825842, 538658969, 16670347
    .word 16553537, -3818911, 7231673, -5881680
    .word 1059943887, -244529696, 463053158, -376611401
    .word -10039088, 3598201, -6528860, 10488991
    .word -642815488, 230397356, -418051154, 671623345
    .word -15561548, 16561784, -14245245, -11294428
    .word -996425578, 1060471953, -912141034, -723196494
    .word 3820491, -12897300, 13966190, -5454365
    .word 244630865, -825830413, 894272790, -349249882
    .word 16322411, 11332248, -8352469, 10026367
    .word 1045144597, 725618156, -534819142, 642000946
    .word 4947695, 15679430, 11978945, -11820235
    .word 316807162, 1003973712, 767026982, -756864580
    .word -7257433, 610494, -3599170, -1643979
    .word -464702604, 39090702, -230459402, -105266052
    .word -2830752, 13448213, -6226160, -9454731
    .word -181256627, 861106068, -398668891, -605398371
    .word 2037094, 10675730, 3247986, -2020701
    .word 130437702, 683580479, 207972647, -129388038
    .word 9818328, -12293225, -6457827, -7890759
    .word 628679946, -787150727, -413502821, -505255268
    .word -4384396, -4516605, -980280, 2569687
    .word -280738415, -289203924, -62768567, 164540305
    .word -6974496, 9269535, -364271, 9980449
    .word -446585790, 593540037, -23324732, 639060758
    .word 7203465, 9427267, -2540610, -10218292
    .word 461246964, 603639816, -162678468, -654290146
    .word -16132276, 13592982, -2149550, 3938864
    .word -1032970013, 870375810, -137638402, 252210438
    .word 9844523, 4171939, -14419198, 11585991
    .word 630357245, 267134525, -923279465, 741865641
    .word -9900307, 15940402, 8762250, 11282200
    .word -633929165, 1020684078, 561057937, 722413519
    .word 13507048, -9456626, 4680614, 15757461
    .word 864873348, -605519710, 299705628, 1008970135
    .word 15287401, -1354086, 6837486, -9137210
    .word 978871599, -86703837, 437812867, -585067100
    .word -12671784, 16752898, 3497530, -2385263
    .word -811390339, 1072709224, 223951265, -152731403
    .word -6799247, 15585868, 101749, 57169
    .word -435364375, 997982819, 6515117, 3660603
    .word -16292664, -6559512, -15085959, -14624231
    .word -1043239859, -420013840, -965973014, -936407987
    .word 1626704, -8262659, -5414501, 7128304
    .word 104159912, -529068494, -346697339, 456434311
    .word 10579488, 14632888, 16495028, 14664741
    .word 677417982, 936962305, 1056197482, 939001893
    .word -8617627, 2498282, -6662329, 15451184
    .word -551797544, 159968153, -426597343, 989358832
    .word -13199301, 9602605, 3273776, 99510
    .word -845167918, 614866930, 209624013, 6371751
    .word 1636388, -16367919, 3540804, -9823314
    .word 104779991, -1048058532, 226722153, -628999206
    .word 11230036, -10973318, 5161406, -5452454
    .word 719073393, -702635415, 330491347, -349127518
    .word 10181218, -4513415, -6958747, 6990763
    .word 651916251, -288999665, -445577362, 447627387
    .word 15692720, 14506982, 15453898, -5469398
    .word 1004824687, 928900385, 989532613, -350212464
    .word 9655012, 6968054, 43428, 15695311
    .word 618222616, 446173301, 2780750, 1004990592
    .word 5309948, 15016926, -14671448, 15774049
    .word 340002679, 961552744, -939431351, 1010032286
    .word -15568447, -5123212, 7160886, 4987892
    .word -996867330, -328045737, 458520577, 319381026
    .word -6205590, 3467207, -9158629, -13560979
    .word -397351768, 222009645, -586438585, -868326618
    .word 6283670, 5971289, 15054915, -12347814
    .word 402351329, 382349179, 963985227, -790646130
    .word -423435, 12837935, 9476301, 7124743
    .word -27113078, 822029197, 606779525, 456206295
    .word 14271013, 7580625, 804243, 2759183
    .word 913790992, 485396996, 51496695, 176673973
    .word -200391, -2137163, -13483701, -10264054
    .word -12831289, -136845247, -863378410, -657220345
    .word -7239726, 7572308, -8522616, 6028120
    .word -463568802, 484864448, -545713870, 385988139
    .word 1850233, -1771054, 9269467, -13489599
    .word 118472756, -113402825, 593535683, -863756066
    .word -9801917, -7645611, 15923866, -12348713
    .word -627629129, -489558131, 1019625258, -790703694
    .word 1460375, 9376031, -9298983, 3983714
    .word 93509656, 600359110, -595425629, 255082240
    .word 5894057, 4220073, 2125869, -13659676
    .word 377403916, 270216606, 136122078, -874646311
    .word 12851201, -581429, 6252732, -8624188
    .word 822878636, -37229633, 400370329, -552217653
    .word -2111964, 2715354, -8387200, 13874891
    .word -135231723, 173867547, -537043012, 888426800
    .word 5543045, 12717780, 3843562, -2789292
    .word 354928174, 814335520, 246108131, -178601891
    .word 1517525, 4192119, -16624902, 8080873
    .word 97169043, 268426676, -1064513478, 517428507
    .word -10596428, 8263565, 5192131, -7216433
    .word -678502672, 529126507, 332458707, -462077322
    .word -1528635, 3455454, -1075479, -15546732
    .word -97880430, 221257085, -68864279, -995476891
    .word 14570591, -6287738, -15667338, 639805
    .word 932973350, -402611808, -1003199446, 40967522
    .word 11450467, 16186917, 4212565, -982998
    .word 733187868, 1036468745, 269735859, -62942604
    .word -2014603, 4118185, 6804208, 945819
    .word -128997575, 263692588, 435682034, 60561985
    .word 13837516, 9299598, 5531725, -5659538
    .word 886033631, 595465009, 354203340, -362387368
    .word 4687258, -11777523, -9991299, -5019115
    .word 300131051, -754129677, -639755498, -321380274
    .word -3817856, -8946069, 3554745, 9854984
    .word -244462143, -572828100, 227614813, 631027076
    .word 5078337, 14875827, -8748357, -14847483
    .word 325172334, 952517996, -560168351, -950703094
    .word 14569141, -11022153, 7190109, 11205368
    .word 932880504, -705762382, 460391763, 717493869
    .word 15011949, 10539254, -11916845, 13412560
    .word 961234060, 674841748, -763050641, 858823162
    .word 1612194, -8237325, 7794690, -11829523
    .word 103230819, -527446326, 499103848, -757459303
    .word 11724979, -1563230, 16585, -668371
    .word 750765218, -100095592, 1061959, -42796640
    .word 7076867, -5550977, 14784178, -10976484
    .word 453140735, -355436070, 946649595, -702838138
    .word -10868558, -15158226, 8515645, 15618988
    .word -695927500, -970600361, 545267508, 1000103534
    .word -9482480, 13495828, 4837439, 1186914
    .word -607175174, 864154917, 309747331, 75999603
    .word -16063327, 5518236, 16091629, -11354328
    .word -1028555122, 353339623, 1030367334, -727031966
    .word 11625558, -4816267, 4613772, 963485
    .word 744399166, -308391661, 295425650, 61693162
    .word -6749466, -9020307, 6754802, 9157129
    .word -432176835, -577581653, 432518506, 586342539
    .word 7786309, 4620073, -12406602, 10697240
    .word 498567202, 295829111, -794410400, 684957792
    .word 12995016, -10979461, -5691357, 4616144
    .word 832087292, -703028759, -364424779, 295577532
    .word 12064341, -3797866, 2502821, -2535959
    .word 772494996, -243182158, 160258791, -162380659
    .word -11511318, 16155377, -5345218, 15321035
    .word -737084234, 1034449199, -342261061, 981025227
    .word 9354257, 3480869, 2530073, 14230745
    .word 598964893, 222884440, 162003771, 911212581
    .word -13624591, 974510, 8218683, 4770386
    .word -872399774, 62399106, 526252656, 305453842
    .word 11902830, 15756142, -10843052, 3397980
    .word 762153242, 1008885678, -694294318, 217576952
    .word -4321421, -6360167, -8269294, -1681603
    .word -276706046, -407249528, -529493342, -107675165
    .word 12226628, -11666568, -4594460, -11361096
    .word 782886437, -747025088, -294189078, -727465330
    .word 8387133, -14970241, 6570130, 2963722
    .word 537038722, -958563444, 420693724, 189770864
    .word -4109045, 11704557, 13684730, -16334909
    .word -263107343, 749457572, 876250551, -1045944860
    .word -14259872, 360469, -2057969, -3555568
    .word -913077619, 23081285, -131774355, -227667511
    .word 15479392, 14869678, 7255784, -9347824
    .word 991165026, 952124268, 464597016, -598552980
    .word -4865265, 11476272, 12187981, -12921897
    .word -311529065, 734840195, 780411821, -827405390
    .word 16735626, 2606787, 5233481, -3968901
    .word 1071603276, 166915865, 335106400, -254133745
    .word 908647, 14185294, 4289046, 14466203
    .word 58181815, 908302296, 274633034, 926289254
    .word 11508228, -12654997, -14128643, 2576042
    .word 736886378, -810315446, -904674861, 164947224
    .word 14521741, 15467794, 9468674, 14584601
    .word 929845422, 990422391, 606291159, 933870428
    .word 6023759, -7765047, 15610489, 15679368
    .word 385708899, -497205769, 999559332, 1003969742
    .word -6966236, -7058566, 11778548, -460633
    .word -446056892, -451968898, 754195309, -29494913
    .word 3956022, -2822023, 15494756, 15263631
    .word 253309087, -180697698, 992148802, 977349576
    .word 3957387, -15546063, -3091081, 10783022
    .word 253396489, -995434054, -197925822, 690450521
    .word -12389077, 1956513, -9707572, -6007462
    .word -793288252, 125277999, -621588099, -384665381
    .word -8525372, -12998836, 3531556, 16186724
    .word -545890340, -832331891, 226129992, 1036456387
    .word 11831797, 6279339, 13370118, 14008567
    .word 757604910, 402074009, 856105547, 896986243
    .word -8861992, -1867177, 12177316, -16601476
    .word -567444544, -119557702, 779728928, -1063013482
    .word -3447808, -12581140, 5492770, -2788553
    .word -220767502, -805586289, 351709002, -178554572
    .word -7168801, -7742651, -5687889, -13515417
    .word -459027385, -495771725, -364202719, -865409225
    .word 7244859, 15142677, -3851879, 4797572
    .word 463897475, 969604739, -246640679, 307194596
    .word 1042122, 14326871, 9741985, 3729995
    .word 66728388, 917367650, 623791607, 238836292
    .word 11793842, -4536565, 13089680, 10463211
    .word 755174603, -290481988, 838148747, 669972619
    .word 12222564, -14050133, -8308927, -2185626
    .word 782626214, -899647766, -532031093, -139948394
    .word -5336754, 15538063, -16070338, 11535713
    .word -341719101, 994921804, -1029004045, 738646277
    .word 9828674, 4859182, 5754417, -8109535
    .word 629342413, 311139562, 368462590, -519263771
    .word -8008960, 14098959, -8889741, 7486867
    .word -512823827, 902774157, -569221347, 479393553
    .word -2770817, -4335808, 6936487, 1056729
    .word -177418913, -277627264, 444152026, 67663693
    .word -4888041, 6993729, -15702712, 15858507
    .word -312987441, 447817303, -1005464487, 1015440238
    .word 2858163, 10098393, 15370336, -6435925
    .word 183011788, 646612862, 984182032, -412100409
    .word -3161243, 15545769, -12227306, 5087391
    .word -202418383, 995415229, -782929851, 325752073
    .word -12228264, -16080726, 6894823, 10195642
    .word -782991193, -1029669201, 441484227, 652839838
    .word 304118, -2569613, -9146026, 260568
    .word 19473060, -164535567, -585631599, 16684498
    .word -2611223, -11179930, 5696309, -12515852
    .word -167199908, -715865042, 364741862, -801405816
    .word 8436016, -9706833, -7203180, 4863955
    .word 540168762, -621540780, -461228716, 311445184
    .word -3695491, 12124324, -14988069, 4825458
    .word -236626957, 776335783, -959704993, 308980172
    .word -8873097, -3323214, 1549933, 13859679
    .word -568155611, -212789591, 99244168, 887452756
    .word 7699523, 10414735, 4211158, 9552701
    .word 493010185, 666868640, 269645767, 611671514
    .word 11101398, -11459296, 1826293, 12755214
    .word 710836539, -733753200, 116939848, 816732467
    .word 6511629, -359040, -12122606, -11184253
    .word 416947831, -22989785, -776225777, -716141849
    .word -12788902, -10770839, -11883953, -11991215
    .word -818889552, -689670429, -760944524, -767812646
    .word -279779, -10476677, -9171810, -6452874
    .word -17914603, -670834864, -587282582, -413185675
    .word -15922635, -3997822, -14289720, -12070281
    .word -1019546435, -255985593, -914988825, -772875342
    .word 4943824, -1553396, 14121414, -13388857
    .word 316559297, -99465908, 904211979, -857305429
    .word -12087618, 7287199, 10630913, -12209579
    .word -773985452, 466608558, 680710790, -781794768
    .word 15310965, 9457358, 14294444, -5306702
    .word 980380432, 605566581, 915291308, -339794833
    .word -1000931, -12177048, -16225657, -831381
    .word -64090876, -779711767, -1038949317, -53234376
    .word -10542453, -4424972, 8923153, -11909079
    .word -675046584, -283336547, 571360760, -762553374
    .word 268699, 12357953, 15396137, 5808575
    .word 17205136, 791295343, 985834103, 371930396
    .word -12933181, 10683196, 4168512, 10646466
    .word -828127919, 684058537, 266915090, 681706668
    .word 4234185, -4064373, 13179805, -7363514
    .word 271120215, -260246938, 843919565, -471495104
    .word 1299115, -3507942, -7561262, 13909466
    .word 83183975, -224617958, -484157158, 890640681
    .word 6872147, -16632969, -12733568, -7164739
    .word 440032254, -1065030018, -815346446, -458767290
    .word -1991810, 1466741, 4340882, 2017786
    .word -127538111, 93917279, 277952159, 129201387
    .word -12990776, 6654577, -2526371, -7546038
    .word -831815799, 426100972, -161766727, -483182346
    .word -6909408, 3647596, -12917732, -6054240
    .word -442418123, 233560180, -827138700, -387660636
    .word -16753300, 5882731, -7737795, 9996655
    .word -1072734964, 376678698, -495460789, 640098449
    .word 7008949, -3647043, -8576185, 5748173
    .word 448791859, -233524771, -549143960, 368062779
    .word -6504654, -2743008, -4716381, 1188083
    .word -416501213, -175638268, -301995834, 76074455
    .word 5451882, -7803773, 2604505, -6951213
    .word 349090892, -499685444, 166769746, -445094950
    .word 1937593, -11196438, -6392386, 1593866
    .word 124066528, -716922070, -409312551, 102057254
    .word 3852285, -5846519, -13937457, 3888538
    .word 246666675, -374359998, -892432980, 248988001
    .word -9793727, 14991563, 3914684, 13144610
    .word -627104713, 959928719, 250662162, 841665985
    .word 768962, -2884540, -5429094, 14628521
    .word 49237608, -184700740, -347631748, 936682681
    .word -11843281, -15322860, 809415, 8724504
    .word -758340245, -981142084, 51827865, 558641013
    .word -9474757, -589285, 3686954, 11461982
    .word -606680661, -37732663, 236080323, 733925188
    .word 2165836, -12999414, -7419585, 14990441
    .word 138681215, -832368901, -475085401, 959856876
    .word 10813960, -9976641, -12663233, -10100330
    .word 692431521, -638816927, -810842807, -646736890
    .word -8104054, 988453, 4209803, 6397875
    .word -518912816, 63291894, 269559005, 409664019
    .word 15820465, 3565314, 11948707, 12922504
    .word 1013004361, 228291560, 765090805, 827444257
    .word -5992092, 2379782, 9255465, 4378572
    .word -383681221, 152380448, 592639117, 280365497
    .word -6293486, 7830889, -16460002, -9681031
    .word -402979859, 501421716, -1053954723, -619888646
    .word -4030632, -8569219, -5009530, -15442240
    .word -258086459, -548697919, -320766535, -988786136
    .word 2909094, -13626686, -14754601, 16473949
    .word 186272964, -872533920, -944755742, 1054847767
    .word 12659089, -8271101, -9657314, -4227620
    .word 810577462, -529609046, -618370016, -270699850
    .word -5167996, 11845270, -3217884, -15434645
    .word -330913313, 758467603, -206045178, -988299819
    .word 15946968, 9360824, 882866, -4338421
    .word 1021104508, 599385387, 56531025, -277794578
    .word -3875105, -15885663, -6005586, 3260205
    .word -248127869, -1017179071, -384545259, 208755045
    .word 4869438, -1273486, 4529647, 4960134
    .word 311796267, -81542917, 290039020, 317603646
    .word -2244114, 11721352, -1291687, -16716059
    .word -143693455, 750532977, -82708350, -1070350376
    .word -10522988, -8526977, 7694833, -9325310
    .word -673800216, -545993110, 492709878, -597111380
    .word 9801134, -11886916, -5869942, -5424453
    .word 627578992, -761134249, -375859802, -347334579
    .word -15593192, -3205898, -4190988, -12680956
    .word -998451784, -205277699, -268354256, -811977633
    .word -7918399, -10430294, -5489875, 5239763
    .word -507025092, -667864902, -351523632, 335508645
    .word 4904834, 12757698, -14818265, 14841521
    .word 314062718, 816891520, -948832229, 950321340
    .word -16022931, 2179514, -4628724, 9632971
    .word -1025968515, 139557035, -296383045, 616811303
    .word -10424339, -16548644, -3983588, 4856490
    .word -667483596, -1059630582, -255074172, 310967190
    .word 13460138, 9025917, 2867190, -7410279
    .word 861869641, 577940868, 183589798, -474489526
    .word 6038350, -16504515, -13085280, -1601333
    .word 386643179, -1056804947, -837867010, -102535375
    .word -2192338, -8903300, -2414503, -11543308
    .word -140378172, -570089547, -154603677, -739132595
    .word 15958147, 4908396, 1912712, -1991731
    .word 1021820313, 314290797, 122473366, -127533052
    .word -13719466, -9842721, 8268763, -11443610
    .word -878474741, -630241861, 529459341, -732748806
    .word -16083485, 12086541, -4932339, 5297196
    .word -1029845864, 773916490, -315823897, 339186152
    .word 7621005, 6214167, 14615375, -12023917
    .word 487982578, 397900964, 935840926, -769906596
    .word 3309738, 5395405, 14764802, -14389662
    .word 211926706, 345474598, 945408925, -921388237
    .word -13464684, -7750122, 7054995, 8392121
    .word -862160727, -496250103, 451740243, 537358110
    .word 1918038, 11997507, -7698841, 10746305
    .word 122814396, 768215530, -492966516, 688099486
    .word -6612956, 12707188, -6635263, -2082009
    .word -423435927, 813657301, -424864273, -133313667
    .word 4476561, 5765705, 2692051, -11435582
    .word 286639856, 369185375, 172375427, -732234763
    .word 3234901, 13319175, 11608690, -16574984
    .word 207134798, 852843602, 743319087, -1061317166
    .word -5630161, 14211973, -7056822, 7887677
    .word -360506322, 910010586, -451857228, 505057923
    .word -15240698, 16074529, -13679621, -12025335
    .word -975881147, 1029272400, -875923415, -769997392
    .word -12340389, -10571245, 10002922, 9327128
    .word -790170698, -676890173, 640499733, 597227789
    .word 15968337, 8815121, 10585690, 2397419
    .word 1022472792, 564443334, 677815104, 153509767
    .word -6139687, -6273529, -242917, -8802883
    .word -393131915, -401701988, -15554282, -563659720
    .word 13142441, 16555144, -5666447, -7862000
    .word 841527101, 1060046785, -362829760, -503413793
    .word -13258572, -8961118, 2804325, 11027701
    .word -848963115, -573791707, 179564473, 706117627
    .word -4804125, -3561958, -12475334, -16712099
    .word -307614193, -228076671, -798811397, -1070096812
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
    .word -13416039, -13416039, -13416039, -13416039
    .word -858993472, -858993472, -858993472, -858993472
    .word 64, 64, 64, 64
    .word 33554431, 33554431, 33554431, 33554431
    .word 14335, 14335, 14335, 14335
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
.Lwntt_f1_pair1024:
    .word 1, -8665637, 6041499, 4479474
    .word 64, -554837804, 386821192, 286808865
    .word -14776120, 6716002, 5490156, -10497588
    .word -946075859, 430007834, 351520159, -672132778
    .word 1, 6041499, 1467624, -11114544
    .word 64, 386821192, 93968081, -711634838
    .word 1467624, 4844457, -11114544, -10863194
    .word 93968081, 310177761, -711634838, -695541563
    .word -2602269, 3253470, 13046646, -2694350
    .word -166616397, 208311074, 835342216, -172512100
    .word 8716133, -13668282, 14222774, -2707529
    .word 558070929, -875143924, 910646579, -173355916
    .word 8716133, 11598108, -13668282, -362688
    .word 558070929, 742596161, -875143924, -23221953
    .word -8673660, 1826069, -1026838, -15908391
    .word -555351495, 116918365, -65745720, -1018572175
    .word 5101026, -5089118, 3751145, -1675090
    .word 326605195, -325842757, 240175887, -107251580
    .word 14222774, -4652302, -2707529, -8273922
    .word 910646579, -297874585, -173355916, -529757329
    .word 2671152, -5220632, 11545492, -6590508
    .word 171026793, -334263251, 739227298, -421972786
    .word -1092100, -13796351, -11555061, -1141997
    .word -69924273, -883343843, -739839976, -73119046
    .word 5101026, -5443964, -5089118, -15623060
    .word 326605195, -348562608, -325842757, -1000303186
    .word 13165294, 8480409, -15853392, 6080159
    .word 842938933, 542978145, -1015050734, 389296490
    .word -8080118, 9982059, -4243924, -2530620
    .word -517348572, 639124821, -271727222, -162028901
    .word 3751145, -5094875, -1675090, 3921991
    .word 240175887, -326211363, -107251580, 251114704
    .word -10558110, -7416544, 13788486, 10925269
    .word -676007842, -474861685, 882840268, 699516061
    .word 11916615, -3085779, -4466823, -11721671
    .word 762989321, -197574263, -285998855, -750507573
    .word -1092100, 1317986, -13796351, -9167368
    .word -69924273, 84387156, -883343843, -586962312
    .word -12057222, 2627760, -3927395, 8219036
    .word -771992016, 168248519, -251460708, 526243124
    .word -3439320, 11932469, -11677665, -13583245
    .word -220210558, 764004411, -747689985, -869699230
    .word -11555061, -16588920, -1141997, -8323149
    .word -739839976, -1062144645, -73119046, -532909203
    .word -15064201, -10871208, -6409836, -6614907
    .word -964520923, -696054678, -410404836, -423534989
    .word -2032609, -3066378, -15983739, -13890800
    .word -130142575, -196332068, -1023396508, -889391162
    .word -8080118, -10275138, 9982059, 16559327
    .word -517348572, -657889893, 639124821, 1060249884
    .word 9270969, 10672623, -3363395, -15194318
    .word 593595610, 683339806, -215349281, -972851970
    .word -7423851, 4459728, 11530232, -11922890
    .word -475329533, 285544581, 738250241, -763391093
    .word -4243924, -9039748, -2530620, 13303721
    .word -271727222, -578791141, -162028901, 851802048
    .word -15162625, 4658267, -2527699, -9788818
    .word -970822751, 298256508, -161841877, -626752111
    .word -7010836, -14887199, -7916489, 13602952
    .word -448885275, -953187953, -506871840, 870961017
    .word 11916615, 1950083, -3085779, -4138191
    .word 762989321, 124858654, -197574263, -264957418
    .word -16495925, 5855807, -9288491, -7400228
    .word -1056190422, 374931825, -594717497, -473817014
    .word -5490948, 13968932, -1501459, -9653003
    .word -351570869, 894393748, -96134446, -618056236
    .word -4466823, 12135782, -11721671, -1823812
    .word -285998855, 777022004, -750507573, -116773856
    .word -3235951, 9677870, -8830801, 751686
    .word -207189379, 619648404, -565412818, 48128465
    .word 7109484, -10843139, -6509908, -15368534
    .word 455201445, -694257494, -416812181, -984006560
    .word -3439320, 752155, 11932469, -2821603
    .word -220210558, 48158494, 764004411, -180659773
    .word -15775612, 14623611, 475140, -8456460
    .word -1010070687, 936311111, 30421957, -541444754
    .word 652440, 16327926, 373307, -2875378
    .word 41774007, 1045433890, 23901859, -184102844
    .word -11677665, 9057256, -13583245, 9334930
    .word -747689985, 579912132, -869699230, 597690863
    .word -4906982, -10199066, -5289367, 5522064
    .word -314181071, -653019204, -338664171, 353563144
    .word -3171927, 7702571, 1571667, -10391964
    .word -203090091, 493175236, 100629679, -665369953
    .word -2032609, 1496607, -3066378, 10344633
    .word -130142575, 95823785, -196332068, 662339474
    .word -9083316, 14610364, -13583552, -13522271
    .word -581580685, 935462941, -869718886, -865795226
    .word -3341676, -8705308, 9705807, 8341145
    .word -213958671, -557377833, 621437136, 534061440
    .word -15983739, 16019529, -13890800, 6134651
    .word -1023396508, 1025688047, -889391162, 392785468
    .word -12067467, 1442066, 15934412, -1139398
    .word -772647976, 92331670, 1020238230, -72952639
    .word -3903332, -1254162, -8695665, 8732175
    .word -249920018, -80300674, -556760417, 559098056
    .word -7423851, 9894909, 4459728, -8439068
    .word -475329533, 633544837, 285544581, -540331190
    .word 8631472, -2989613, -6535871, 765777
    .word 552650309, -191417008, -418474523, 49030675
    .word 6718443, 12698888, -3066725, 642219
    .word 430164125, 813076191, -196354286, 41119583
    .word 11530232, 15967738, -11922890, 6424855
    .word 738250241, 1022372006, -763391093, 411366462
    .word -3773402, -12920263, -1719280, 11133572
    .word -241600944, -827250247, -110080948, 712853150
    .word 13485224, -7788238, -1429693, -8269688
    .word 863423204, -498660268, -91539459, -529486237
    .word -7010836, 2040127, -14887199, 9764522
    .word -448885275, 130623933, -953187953, 625196502
    .word 4239210, 7014420, -1553313, 716953
    .word 271425397, 449114749, -99454521, 45904603
    .word 16708888, -6620989, -7318080, 13922413
    .word 1069825879, -423924403, -468557295, 891415259
    .word -7916489, 14889058, 13602952, 3130635
    .word -506871840, 953306980, 870961017, 200446274
    .word 12503928, 2085676, 7414681, -2493412
    .word 800593419, 133540315, 474742402, -159646572
    .word -13520677, 5583633, -9553532, -10401533
    .word -865693166, 357505244, -611687371, -665982631
    .word -5490948, -2037793, 13968932, 4253404
    .word -351570869, -130474493, 894393748, 272334202
    .word 3234686, -15258784, 13476682, 990097
    .word 207108384, -976979558, 862876283, 63393291
    .word 8681621, 901279, 9129756, -15654390
    .word 555861217, 57706509, 584554115, -1002309163
    .word -1501459, -10544536, -9653003, 15558747
    .word -96134446, -675138734, -618056236, 996185395
    .word 3936587, -5023965, 6122377, -1042900
    .word 252049248, -321671183, 391999597, -66774127
    .word 15048923, 6735058, 6694452, -2144484
    .word 963542713, 431227940, 428628045, -137305635
    .word 7109484, -13346664, -10843139, -9391345
    .word 455201445, -854551574, -694257494, -601302966
    .word 13690650, -4385165, -11023955, -16283102
    .word 876576088, -280770510, -705834664, -1042563928
    .word 4267741, 5896173, -6296881, -13563145
    .word 273252162, 377516353, -403172626, -868412280
    .word -6509908, 1803022, -15368534, 4146900
    .word -416812181, 115442727, -984006560, 265515032
    .word -5233802, 1034691, -16022254, 15523337
    .word -335106491, 66248526, -1025862521, 993918186
    .word -16593946, 14430759, -7732022, 455869
    .word -1062466447, 923963308, -495060906, 29188086
    .word 652440, 12406913, 16327926, 4584271
    .word 41774007, 794381805, 1045433890, 293518740
    .word -1031799, 9452509, 15641331, 9193165
    .word -66063359, 605219135, 1001473030, 588614026
    .word -12957524, -13569700, -7765334, -13376819
    .word -829635970, -868831979, -497193785, -856482319
    .word 373307, -595909, -2875378, 10384389
    .word 23901859, -38154476, -184102844, 664884946
    .word 8863877, 8307864, 12498610, 1849964
    .word 567530586, 531930545, 800252921, 118448299
    .word -986786, -15010755, -2968101, -2383610
    .word -63181296, -961098917, -190039652, -152616240
    .word -3171927, -12320941, 7702571, -6774385
    .word -203090091, -788877245, 493175236, -433745943
    .word 10135925, -10867274, 13252855, 14253483
    .word 648976453, -695802794, 848545232, 912612795
    .word -2624052, -11125540, -14214811, 14664968
    .word -168011105, -712338883, -910136729, 938959091
    .word 1571667, -2678477, -10391964, 7402373
    .word 100629679, -171495794, -665369953, 473954353
    .word -10569337, 15408755, 3955347, -3523926
    .word -676726677, 986581804, 253250401, -225627656
    .word 9635130, 12291229, 8355241, -1239711
    .word 616911875, 786974864, 534963969, -79375414
    .word -3341676, 2860043, -8705308, -5467324
    .word -213958671, 183120984, -557377833, -350058287
    .word 12655854, 15946355, 9897253, -16034715
    .word 810320838, 1021002909, 633694917, -1026660366
    .word -7866107, -13514802, 13967632, -7067461
    .word -503646014, -865317006, 894310512, -452510824
    .word 9705807, -8311524, 8341145, -10812381
    .word 621437136, -532164886, 534061440, -692288141
    .word -1086346, 13366927, 1448403, 6931532
    .word -69555859, 855848961, 92737411, 443807650
    .word -5778674, 234877, -5263253, -13994718
    .word -369993203, 15038553, -336992161, -896044757
    .word -3903332, 5778954, -1254162, 14379993
    .word -249920018, 370011131, -80300674, 920712896
    .word 14589088, -13403949, 6736806, 3599383
    .word 934100695, -858219381, 431339859, 230458968
    .word 9158810, -1270045, -7606765, 8827598
    .word 586414366, -81317620, -487041032, 565207738
    .word -8695665, 13716809, 8732175, -12388678
    .word -556760417, 878250979, 559098056, -793214266
    .word 2104149, 13985361, 14214896, 9138589
    .word 134723092, 895445653, 910142172, 585119669
    .word -16049813, -5661232, -14791600, -7123928
    .word -1027627051, -362473703, -947067002, -456126257
    .word 6718443, 16471446, 12698888, -2277857
    .word 430164125, 1054623096, 813076191, -145845155
    .word -4239008, -13388050, 14492619, -1445824
    .word -271412464, -857201410, 927924040, -92572284
    .word -14776120, 5490156, -2602269, 13046646
    .word -946075859, 351520159, -166616397, 835342216
    .word -3066725, -1288058, 642219, 4486513
    .word -196354286, -82470945, 41119583, 287259554
    .word 15635344, 3831825, -5366070, -11765471
    .word 1001089698, 245341614, -343575261, -753311971
    .word -8673660, -1026838, 2671152, 11545492
    .word -555351495, -65745720, 171026793, 739227298
    .word 13485224, 2112922, -7788238, -10607734
    .word 863423204, 135284804, -498660268, -679185135
    .word 13339136, 10269810, 9358405, -7172879
    .word 854069576, 657548756, 599193905, -459260460
    .word 13165294, -15853392, -10558110, 13788486
    .word 842938933, -1015050734, -676007842, 882840268
    .word -1429693, -8170904, -8269688, 7660086
    .word -91539459, -523161359, -529486237, 490455034
    .word -15384581, 4381677, -16401683, 6715506
    .word -985034007, 280547182, -1050156356, 429976077
    .word -12057222, -3927395, -15064201, -6409836
    .word -771992016, -251460708, -964520923, -410404836
    .word 16708888, 10848993, -6620989, -11357281
    .word 1069825879, 694632310, -423924403, -727176646
    .word 10513692, 11527638, -10774971, 13194100
    .word 673163875, 738084154, -689892877, 844783305
    .word 9270969, -3363395, -15162625, -2527699
    .word 593595610, -215349281, -970822751, -161841877
    .word -7318080, -12965499, 13922413, 2595164
    .word -468557295, -830146588, 891415259, 166161483
    .word -8457139, 9543566, 13055044, 5296614
    .word -541488229, 611049274, 835879918, 339128177
    .word -16495925, -9288491, -3235951, -8830801
    .word -1056190422, -594717497, -207189379, -565412818
    .word -13520677, -6572881, 5583633, 12175307
    .word -865693166, -420844175, 357505244, 779552686
    .word 15208278, -11540113, 14863915, -16296166
    .word 973745792, -738882895, 951697141, -1043400382
    .word -15775612, 475140, -4906982, -5289367
    .word -1010070687, 30421957, -314181071, -338664171
    .word -9553532, 16473620, -10401533, -15777055
    .word -611687371, 1054762292, -665982631, -1010163078
    .word 4820591, -5260004, -8401325, -6121212
    .word 308649684, -336784136, -537914606, -391925005
    .word -9083316, -13583552, -12067467, 15934412
    .word -581580685, -869718886, -772647976, 1020238230
    .word 8681621, 3017303, 901279, -9662303
    .word 555861217, 193189926, 57706509, -618651690
    .word 1144992, 14775412, -9282757, 10260968
    .word 73310808, 946030528, -594350364, 656982626
    .word 8631472, -6535871, -3773402, -1719280
    .word 552650309, -418474523, -241600944, -110080948
    .word 9129756, 831259, -15654390, -8926860
    .word 584554115, 53223314, -1002309163, -571563221
    .word -8200886, 3267484, -12039132, 7667808
    .word -525081027, 209208353, -770833761, 490949454
    .word 4239210, -1553313, 12503928, 7414681
    .word 271425397, -99454521, 800593419, 474742402
    .word 15048923, -11829662, 6735058, -8990985
    .word 963542713, -757421951, 431227940, -575668975
    .word 13153489, 9029344, 4037232, -14917539
    .word 842183090, 578125000, 258493281, -955130543
    .word 3234686, 13476682, 3936587, 6122377
    .word 207108384, 862876283, 252049248, 391999597
    .word 6694452, -1292590, -2144484, -6867803
    .word 428628045, -82761117, -137305635, -439727251
    .word 4370719, -10366044, 12120942, -6400489
    .word 279845571, -663710364, 776071839, -409806372
    .word 13690650, -11023955, -5233802, -16022254
    .word 876576088, -705834664, -335106491, -1025862521
    .word 4267741, -8219840, 5896173, -16720020
    .word 273252162, -526294602, 377516353, -1070538632
    .word -4989691, -2361226, -11265052, -3381540
    .word -319476710, -151183052, -721271467, -216511057
    .word -1031799, 15641331, 8863877, 12498610
    .word -66063359, 1001473030, 567530586, 800252921
    .word -6296881, 548606, -13563145, 3754951
    .word -403172626, 35125790, -868412280, 240419575
    .word -13185689, 4415113, -7742432, -1728161
    .word -844244771, 282688001, -495727431, -110649575
    .word 10135925, 13252855, -10569337, 3955347
    .word 648976453, 848545232, -676726677, 253250401
    .word -16593946, -16236438, 14430759, -16511355
    .word -1062466447, -1039576156, 923963308, -1057178364
    .word -3866846, 13841791, 3360868, 11575676
    .word -247583916, 886253246, 215187484, 741159900
    .word 12655854, 9897253, -1086346, 1448403
    .word 810320838, 633694917, -69555859, 92737411
    .word -7732022, 11851599, 455869, -9108796
    .word -495060906, 758826519, 29188086, -583212102
    .word 9038787, 12263721, -16747479, 9981384
    .word 578729611, 785213600, -1072296759, 639081602
    .word 14589088, 6736806, 2104149, 14214896
    .word 934100695, 431339859, 134723092, 910142172
    .word -12957524, -1932842, -13569700, -9918832
    .word -829635970, -123754758, -868831979, -635076563
    .word -3652673, 9636085, -14075968, 13026090
    .word -233870985, 616973021, -901246979, 834026070
    .word -4239008, 14492619, 15635344, -5366070
    .word -271412464, 927924040, 1001089698, -343575261
    .word -7765334, 1936464, -13376819, -9455131
    .word -497193785, 123986665, -856482319, -605387015
    .word -3315345, 1252087, -10675210, 16581518
    .word -212272766, 80167817, -683505445, 1061670715
    .word 13339136, 9358405, -15384581, -16401683
    .word 854069576, 599193905, -985034007, -1050156356
    .word -986786, 14462338, -15010755, 693163
    .word -63181296, 925985228, -961098917, 44381392
    .word 15521607, -1903148, -11370594, 13913718
    .word 993807419, -121853530, -728029042, 890858541
    .word 10513692, -10774971, -8457139, 13055044
    .word 673163875, -689892877, -541488229, 835879918
    .word -2968101, -5859889, -2383610, -2027395
    .word -190039652, -375193185, -152616240, -129808736
    .word -14289080, 12977517, -15546694, -10170187
    .word -914891977, 830916069, -995413673, -651170159
    .word 15208278, 14863915, 4820591, -8401325
    .word 973745792, 951697141, 308649684, -537914606
    .word -2624052, 3158325, -11125540, -10934319
    .word -168011105, 202219191, -712338883, -700095508
    .word 15983524, 2387091, -10507799, 3441252
    .word 1023382742, 152839119, -672786561, 220334258
    .word 1144992, -9282757, -8200886, -12039132
    .word 73310808, -594350364, -525081027, -770833761
    .word -14214811, -7835600, 14664968, -8337824
    .word -910136729, -501692731, 938959091, -533848805
    .word -6254436, -11710157, 3820345, -3781012
    .word -400454985, -749770362, 244606580, -242088192
    .word 13153489, 4037232, 4370719, 12120942
    .word 842183090, 258493281, 279845571, 776071839
    .word 9635130, 10743505, 12291229, 11919401
    .word 616911875, 687878193, 786974864, 763167702
    .word -7253395, 5946317, -925016, 4472871
    .word -464415686, 380726941, -59226326, 286386093
    .word -4989691, -11265052, -13185689, -7742432
    .word -319476710, -721271467, -844244771, -495727431
    .word 8355241, -8598259, -1239711, -7558193
    .word 534963969, -550523769, -79375414, -483931095
    .word 1263253, -7998107, -6715812, -8496433
    .word 80882746, -512097624, -429995669, -544004119
    .word -3866846, 3360868, 9038787, -16747479
    .word -247583916, 215187484, 578729611, -1072296759
    .word -7866107, 14208373, -13514802, -3323010
    .word -503646014, 909724521, -865317006, -212763536
    .word -15520997, 15199904, 7274314, 1817565
    .word -993768362, 973209627, 465755074, 116373877
    .word -3652673, -14075968, -3315345, -10675210
    .word -233870985, -901246979, -212272766, -683505445
    .word 13967632, 108912, -7067461, 2116142
    .word 894310512, 6973347, -452510824, 135490972
    .word 3957101, -9387283, 10774448, -8979044
    .word 253362705, -601042887, 689859391, -574904425
    .word 15521607, -11370594, -14289080, -15546694
    .word 993807419, -728029042, -914891977, -995413673
    .word -5778674, -10237214, 234877, -11575301
    .word -369993203, -655461720, 15038553, -741135889
    .word 1522280, -4501678, -9200165, 10099747
    .word 97467560, -288230529, -589062217, 646660072
    .word 15983524, -10507799, -6254436, 3820345
    .word 1023382742, -672786561, -400454985, 244606580
    .word -5263253, 6111905, -13994718, 3736064
    .word -336992161, 391329102, -896044757, 239210291
    .word -4738547, -8825915, -11948282, -12296858
    .word -303396624, -565099980, -765016876, -787335274
    .word -7253395, -925016, 1263253, -6715812
    .word -464415686, -59226326, 80882746, -429995669
    .word 9158810, 14922040, -1270045, 2134376
    .word 586414366, 955418730, -81317620, 136658447
    .word -349766, -6294754, 15792057, -9151923
    .word -22394591, -403036440, 1011123616, -585973409
    .word -15520997, 7274314, 3957101, 10774448
    .word -993768362, 465755074, 253362705, 689859391
    .word -7606765, 4777004, 8827598, -15916691
    .word -487041032, 305858924, 565207738, -1019103602
    .word 6208601, -14186719, -8886178, -13976041
    .word 397520291, -908338073, -568958460, -894848918
    .word 1522280, -9200165, -4738547, -11948282
    .word 97467560, -589062217, -303396624, -765016876
    .word -16049813, -7217317, -5661232, -12814497
    .word -1027627051, -462105707, -362473703, -820478330
    .word -13398160, -16190772, -4484077, 7284154
    .word -857848727, -1036652283, -287103583, 466385103
    .word -349766, 15792057, 6208601, -8886178
    .word -22394591, 1011123616, 397520291, -568958460
    .word -14791600, -9611238, -7123928, 8165488
    .word -947067002, -615382133, -456126257, 522814587
    .word -9123941, -14284720, -3050581, -3587199
    .word -584181796, -914612817, -195320628, -229678859
    .word -13398160, -4484077, -9123941, -3050581
    .word -857848727, -287103583, -584181796, -195320628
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
.Lwntt_i1_pair1024:
    .word -13416039, 12698599, -14026155, -2856944
    .word -858993472, 813057687, -898057585, -182922563
    .word -2955224, 8341117, -8132805, -8630267
    .word -189215172, 534059647, -520721981, -552573156
    .word 1, 3050581, 9123941, 4484077
    .word 64, 195320628, 584181796, 287103583
    .word -15240827, -11959208, 5811204, 3469865
    .word -975829818, -765716439, 372076013, 222166273
    .word -2958320, 4145120, 5575773, 5264556
    .word -189413400, 265401064, 357001989, 337075588
    .word 13398160, 8886178, -6208601, -15792057
    .word 857848727, 568958460, -397520291, -1011123616
    .word -2679632, -16211247, -8485255, 10578695
    .word -171569745, -1037963243, -543288422, 677325845
    .word -9917982, -16599377, 8473539, -12460638
    .word -635022140, -1062814180, 542538277, -797821674
    .word 349766, 11948282, 4738547, 9200165
    .word 22394591, 765016876, 303396624, 589062217
    .word 14657759, -8538404, -3549608, 12157088
    .word 938497517, -546691411, -227272006, 778386171
    .word -1521353, 13842914, -254009, 2984408
    .word -97408206, 886325149, -16263524, 191083746
    .word -1522280, -10774448, -3957101, -7274314
    .word -97467560, -689859391, -253362705, -465755074
    .word -13485992, -9167391, 4318363, -1765183
    .word -863472377, -586963784, 276493354, -113019996
    .word 1831762, -12668826, -9506963, 1222381
    .word 117282873, -811151401, -608705681, 78265820
    .word 15520997, 6715812, -1263253, 925016
    .word 993768362, 429995669, -80882746, 59226326
    .word 5760310, -4688070, -1840033, -7608355
    .word 368817405, -300164715, -117812443, -487142835
    .word -7760670, -15731099, -6661044, 11368596
    .word -496895162, -1007220637, -426489019, 727901115
    .word 7253395, -3820345, 6254436, 10507799
    .word 464415686, -244606580, 400454985, 672786561
    .word 304456, 11620230, 8862909, -8585476
    .word 19493512, 744012574, 567468608, -549705307
    .word 12260304, -6284791, -14829531, -6686237
    .word 784994819, -402398535, -949495624, -428102060
    .word -15983524, 15546694, 14289080, 11370594
    .word -1023382742, 995413673, 914891977, 728029042
    .word 14207459, 363513, -11961176, -10376058
    .word 909666000, 23274775, -765842444, -664351534
    .word -3914493, -664602, 4005059, 9549694
    .word -250634627, -42552707, 256433328, 611441634
    .word -15521607, 10675210, 3315345, 14075968
    .word -993807419, 683505445, 212272766, 901246979
    .word 3603820, -8407306, 5364857, 5108398
    .word 230743057, -538297553, 343497596, 327077205
    .word 5134798, -8219658, -13663981, 11696387
    .word 328767527, -526282949, -874868542, 748888705
    .word 3652673, 16747479, -9038787, -3360868
    .word 233870985, 1072296759, -578729611, -215187484
    .word 6960670, 14310613, -13601042, -5518756
    .word 445673279, 916270678, -870838724, -353351341
    .word 15087087, 15799919, -10957793, 2148701
    .word 965986253, 1011627000, -701598486, 137575639
    .word 3866846, 7742432, 13185689, 11265052
    .word 247583916, 495727431, 844244771, 721271467
    .word -1450679, 5951817, 764069, 4365988
    .word -92883137, 381079091, 48921316, 279542657
    .word 1927026, 11748474, 9641013, -1567120
    .word 123382375, 752223698, 617288548, -100338546
    .word 4989691, -12120942, -4370719, -4037232
    .word 319476710, -776071839, -279845571, -258493281
    .word -14666926, -6019769, 11314479, 13893457
    .word -939084456, -385429878, 724436147, 889561283
    .word -16259001, 11229175, -2225108, 631665
    .word -1041020805, 718974358, -142467777, 40443838
    .word -13153489, 12039132, 8200886, 9282757
    .word -842183090, 770833761, 525081027, 594350364
    .word -10219334, 4673982, 10306700, -4112516
    .word -654316911, 299262698, 659910725, -263313516
    .word 6183209, -405479, -476722, 12244061
    .word 395894509, -25961747, -30523248, 783954822
    .word -1144992, 8401325, -4820591, -14863915
    .word -73310808, 537914606, -308649684, -951697141
    .word -2857816, 9490763, 11141920, -7088649
    .word -182978395, 607668438, 713387651, -453867436
    .word -14009659, 6846652, -3002151, 9600487
    .word -897001390, 438373008, -192219783, 614693775
    .word -15208278, -13055044, 8457139, 10774971
    .word -973745792, -835879918, 541488229, 689892877
    .word -3603698, 10024323, -2135042, -6457602
    .word -230735246, 641830873, -136701089, -413463166
    .word -13613396, -15307065, 10740675, -13028746
    .word -871629718, -980070862, 687696995, -834196126
    .word -10513692, 16401683, 15384581, -9358405
    .word -673163875, 1050156356, 985034007, -599193905
    .word -663069, 2605218, -9523213, 1927217
    .word -42454553, 166805214, -609746125, 123394604
    .word 11862972, 4724253, -2713940, 6321451
    .word 759554702, 302481417, -173766396, 404745778
    .word -13339136, 5366070, -15635344, -14492619
    .word -854069576, 343575261, -1001089698, -927924040
    .word -7438554, -11419762, 10066543, 15868783
    .word -476270927, -731177139, 644534107, 1016036179
    .word 10824534, -15237798, -13324865, -11045719
    .word 693066265, -975635880, -853155842, -707228155
    .word 4239008, -14214896, -2104149, -6736806
    .word 271412464, -910142172, -134723092, -431339859
    .word -4900262, 15731174, 7380193, 16184397
    .word -313750807, 1007225439, 472534226, 1036244108
    .word 5161615, -3302271, -10529887, -9955307
    .word 330484548, -211435673, -674200798, -637411961
    .word -14589088, -1448403, 1086346, -9897253
    .word -934100695, -92737411, 69555859, -633694917
    .word -14189408, -13761671, 5159533, 7591042
    .word -908510242, -881123374, 330351243, 486034330
    .word -16734828, 14167029, -2712629, 13525760
    .word -1071486749, 907077374, -173682456, 866018617
    .word -12655854, -3955347, 10569337, -13252855
    .word -810320838, -253250401, 676726677, -848545232
    .word 10778901, -676308, 4455009, -13888284
    .word 690144505, -43302211, 285242436, -889230070
    .word -14675415, -3344004, 7887254, -1643968
    .word -939627984, -214107726, 505000000, -105258920
    .word -10135925, -12498610, -8863877, -15641331
    .word -648976453, -800252921, -567530586, -1001473030
    .word -14413977, 12135941, -4283831, 11342830
    .word -922888801, 777032185, -274282362, 726251386
    .word 14269587, -8081580, 12987142, -258518
    .word 913643892, -517442180, 831532332, -16552223
    .word 1031799, 16022254, 5233802, 11023955
    .word 66063359, 1025862521, 335106491, 705834664
    .word -12541895, 10432531, -5900573, -11610170
    .word -803024345, 667967351, -377798073, -743368459
    .word -5369129, -1798197, 8055031, 4342087
    .word -343771121, -115133795, 515742318, 278012339
    .word -13690650, -6122377, -3936587, -13476682
    .word -876576088, -391999597, -252049248, -862876283
    .word -10785341, 8241581, 4300193, -12762542
    .word -690556841, 527686620, 275329977, -817151789
    .word 9717804, -1785372, -3130878, -13249787
    .word 622205272, -114312644, -200461833, -848348796
    .word -3234686, -7414681, -12503928, 1553313
    .word -207108384, -474742402, -800593419, 99454521
    .word -15056216, 8760213, 4851468, -3752937
    .word -964009665, 560893255, 310626657, -240290624
    .word 15241990, -8640480, -13235783, 7311480
    .word 975904282, -553227068, -847452157, 468134715
    .word -4239210, 1719280, 3773402, 6535871
    .word -271425397, 110080948, 241600944, 418474523
    .word -6479021, 5483777, -1680265, 12364038
    .word -414834568, 351111729, -107582921, 791636632
    .word 15152363, -3155411, -8788326, 3294724
    .word 970165703, -202032616, -562693256, 210952458
    .word -8631472, -15934412, 12067467, 13583552
    .word -552650309, -1020238230, 772647976, 869718886
    .word 14380157, -16675272, 2972783, -9016042
    .word 920723396, -1067673536, 190339428, -577273309
    .word 4797313, -4272958, 7824746, -14730615
    .word 307159255, -273586192, 500997778, -943162294
    .word 9083316, 5289367, 4906982, -475140
    .word 581580685, 338664171, 314181071, -30421957
    .word 9749675, -12356716, -10805030, 15324752
    .word 624245888, -791167824, -691817476, 981203314
    .word 4003884, -12897006, 9492502, 10822939
    .word 256358096, -825761163, 607779781, 692964142
    .word 15775612, 8830801, 3235951, 9288491
    .word 1010070687, 565412818, 207189379, 594717497
    .word 11724611, 2638820, -15571033, 9013547
    .word 750695813, 168956661, -996972035, 577113560
    .word -1463616, -15687495, 12091841, 8877818
    .word -93711459, -1004428788, 774208579, 568423192
    .word 16495925, 2527699, 15162625, 3363395
    .word 1056190422, 161841877, 970822751, 215349281
    .word -4605281, 14759140, -9988356, -5831684
    .word -294863955, 944988675, -639528001, -373387293
    .word 10049797, 14948056, -8361957, 11781858
    .word 643461905, 957084466, -535393977, 754361187
    .word -9270969, 6409836, 15064201, 3927395
    .word -593595610, 410404836, 964520923, 251460708
    .word -16492955, 11981463, 1871681, 2053962
    .word -1056000261, 767141367, 119838781, 131509751
    .word -6993958, 11294492, -8265667, -6285435
    .word -447804621, 723156432, -529228783, -402439769
    .word 12057222, -13788486, 10558110, 15853392
    .word 771992016, -882840268, 676007842, 1015050734
    .word 16083866, -15769133, -1073214, 766365
    .word 1029807374, -1009655853, -68715052, 49068323
    .word -10718994, 7605322, -13287595, -6965631
    .word -686308818, 486948640, -850769543, -445990919
    .word -13165294, -11545492, -2671152, 1026838
    .word -842938933, -739227298, -171026793, 65745720
    .word -10288970, 13126874, -10517515, -2677610
    .word -658775520, 840479002, -673408651, -171440282
    .word -613345, 6252448, 9247797, 16710328
    .word -39270857, 400327699, 592111968, 1069918078
    .word 8673660, -13046646, 2602269, -5490156
    .word 555351495, -835342216, 166616397, -351520159
    .word -7555821, -11588321, 16259018, 16213111
    .word -483779222, -741969525, 1041021894, 1038082590
    .word 8051708, -9185755, 1746435, -10672677
    .word 515529555, -588139583, 111819611, -683343263
    .word 14776120, 7123928, 14791600, 5661232
    .word 946075859, 456126257, 947067002, 362473703
    .word -12995209, 7427896, 14763400, 10735249
    .word -832048841, 475588523, 945261431, 687349583
    .word -1739133, 9584018, 6457187, -12260248
    .word -111352083, 613639309, 413436595, -784991233
    .word 16049813, -8827598, 7606765, 1270045
    .word 1027627051, -565207738, 487041032, 81317620
    .word 9625837, -5321713, 6997700, -4034634
    .word 616316869, -340735200, 448044212, -258326937
    .word 5927353, -15578515, 1668229, 11753734
    .word 379512726, -997451087, 106812288, 752560482
    .word -9158810, 13994718, 5263253, -234877
    .word -586414366, 896044757, 336992161, -15038553
    .word -13633308, -3206943, 8687470, 3189271
    .word -872904631, -205332073, 556235713, 204200582
    .word -4766858, 12322574, -8449081, 7280028
    .word -305209302, 788981802, -540972296, 466120926
    .word 5778674, 7067461, -13967632, 13514802
    .word 369993203, 452510824, -894310512, 865317006
    .word -10884868, -14120824, -5916950, 3081751
    .word -696929292, -904118990, -378846649, 197316361
    .word -14084374, 8188494, 11337646, 6172324
    .word -901785193, 524287600, 725919469, 395197571
    .word 7866107, 1239711, -8355241, -12291229
    .word 503646014, 79375414, -534963969, -786974864
    .word 4594152, 9558716, 2650571, 11242584
    .word 294151394, 612019289, 169709046, 719832900
    .word -6393686, -1354877, 14956553, -15880227
    .word -409370794, -86749189, 957628506, -1016768908
    .word -9635130, -14664968, 14214811, 11125540
    .word -616911875, -938959091, 910136729, 712338883
    .word 2027185, -13046046, 2499722, -11754466
    .word 129795291, -835303799, 160050584, -752607350
    .word 6073634, -11339161, -7283095, 13296857
    .word 388878711, -726016470, -466317298, 851362564
    .word 2624052, 2383610, 2968101, 15010755
    .word 168011105, 152616240, 190039652, 961098917
    .word -4935244, 1838633, 16544305, -11525537
    .word -315990612, 117722805, 1059288065, -737949632
    .word -6633358, 14332893, 16681624, 9189402
    .word -424716358, 917697207, 1068080237, 588373091
    .word 986786, 13376819, 7765334, 13569700
    .word 63181296, 856482319, 497193785, 868831979
    .word 13209679, -3603352, 10211588, 13622977
    .word 845780787, -230713092, 653820955, 872243164
    .word 130488, 829380, 10342332, -6347415
    .word 8354801, 53103006, 662192147, -406408184
    .word 12957524, -455869, 7732022, -14430759
    .word 829635970, -29188086, 495060906, -923963308
    .word 5661259, 3451399, -2204791, -877033
    .word 362475431, 220983944, -141166933, -56154102
    .word -8010001, -1878269, 11247411, 10746706
    .word -512859166, -120260593, 720141960, 688083144
    .word 16593946, 13563145, 6296881, -5896173
    .word 1062466447, 868412280, 403172626, -377516353
    .word 2738130, -208580, -5483544, -1004793
    .word 175315218, -13354825, -351096810, -64334237
    .word -11994142, -3596270, -8638620, -15524946
    .word -767953170, -230259651, -553107977, -994021206
    .word -4267741, 2144484, -6694452, -6735058
    .word -273252162, 137305635, -428628045, -431227940
    .word -5920702, -6510000, -4012683, 10364282
    .word -379086880, -416818071, -256921473, 663597548
    .word 13115747, -12565358, -3914233, -7115578
    .word 839766570, -804526619, -250617980, -455591628
    .word -15048923, 15654390, -9129756, -901279
    .word -963542713, 1002309163, -584554115, -57706509
    .word 14062976, 6209337, 14898975, 13833174
    .word 900415136, 397567415, 953941940, 885701522
    .word -7806209, 626127, -3987429, 9685831
    .word -499810903, 40089255, -255304526, 620158126
    .word -8681621, 10401533, 9553532, -5583633
    .word -555861217, 665982631, 611687371, -357505244
    .word 9208805, 6851410, -7018682, 1402884
    .word 589615413, 438677650, -449387634, 89822950
    .word 11832741, -4755115, 10438599, -6299994
    .word 757619091, -304457429, 668355869, -403371943
    .word 13520677, -13922413, 7318080, 6620989
    .word 865693166, -891415259, 468557295, 423924403
    .word 847842, -4481305, -343856, -9292072
    .word 54285079, -286926100, -22016190, -594946779
    .word -14818206, 1284971, -2384578, 9901567
    .word -948770514, 82273292, -152678219, 633971131
    .word -16708888, 8269688, 1429693, 7788238
    .word -1069825879, 529486237, 91539459, 498660268
    .word 5953339, -6554864, -14723213, -7305942
    .word 381176541, -419690595, -942688364, -467780131
    .word -4401973, -8395833, 7599965, -11437057
    .word -281846681, -537562968, 486605646, -732284492
    .word -13485224, -642219, 3066725, -12698888
    .word -863423204, -41119583, 196354286, -813076191
    .word -4981725, -6935899, -3521137, 13704452
    .word -318966668, -444087257, -225449084, 877459793
    .word -14900809, 14642969, -2778160, -10212133
    .word -954059366, 937550553, -177878232, -653855850
    .word -6718443, -8732175, 8695665, 1254162
    .word -430164125, -559098056, 556760417, 80300674
    .word 4294526, -16120493, 3991309, -10493966
    .word 274967134, -1032152504, 255552952, -671900871
    .word 10219291, 8776946, -7321295, -6408698
    .word 654314158, 561964624, -468763143, -410331973
    .word 3903332, -8341145, -9705807, 8705308
    .word 249920018, -534061440, -621437136, 557377833
    .word -15232702, -12311626, 5650146, -15455852
    .word -975309596, -788280830, 361763895, -989597300
    .word 13009517, 1866986, -2716649, 15227490
    .word 832964944, 119538173, -173939846, 974975886
    .word 3341676, 10391964, -1571667, -7702571
    .word 213958671, 665369953, -100629679, -493175236
    .word 5726623, -1691292, 95028, 16340761
    .word 366660515, -108288951, 6084391, 1046255681
    .word -2335533, -7272340, -11029545, 150431
    .word -149537997, -465628684, -706192577, 9631699
    .word 3171927, 2875378, -373307, -16327926
    .word 203090091, 184102844, -23901859, -1045433890
    .word 3552897, 13566376, -15182199, 1935574
    .word 227482592, 868619152, -972076023, 123929681
    .word -687864, 6343257, -15760373, -4280863
    .word -44042112, 406141958, -1009094974, -274092329
    .word -652440, 15368534, 6509908, 10843139
    .word -41774007, 984006560, 416812181, 694257494
    .word -14063229, -8188065, -15273737, -5536858
    .word -900431335, -524260132, -977936959, -354510365
    .word -7601384, -14243677, 12798883, 7098036
    .word -486696501, -911984943, 819478607, 454468460
    .word -7109484, 9653003, 1501459, -13968932
    .word -455201445, 618056236, 96134446, -894393748
    .word -3299185, -8665783, 12910499, -5776366
    .word -211238084, -554847152, 826625084, -369845428
    .word 2383323, 16076783, -506124, -8515969
    .word 152597864, 1029353869, -32405780, -545254958
    .word 5490948, -13602952, 7916489, 14887199
    .word 351570869, -870961017, 506871840, 953187953
    .word -3032525, -9746883, -672679, 8842544
    .word -194164550, -624067124, -43069856, 566164691
    .word 12567254, -3396154, -11419627, -8763047
    .word 804648015, -217446753, -731168495, -561074708
    .word 7010836, 11922890, -11530232, -4459728
    .word 448885275, 763391093, -738250241, -285544581
    .word -11561845, 5385038, -14698006, -8882261
    .word -740274337, 344789732, -941074426, -568707665
    .word -8324043, 11751409, 6479620, -3317784
    .word -532966444, 752411619, 414872920, -212428929
    .word 7423851, 13890800, 15983739, 3066378
    .word 475329533, 889391162, 1023396508, 196332068
    .word -16428879, 15059846, -785479, 525552
    .word -1051897644, 964242084, -50292142, 33649704
    .word -15727051, -8541493, -16175309, 13679636
    .word -1006961454, -546889192, -1035662228, 875870890
    .word 2032609, 13583245, 11677665, -11932469
    .word 130142575, 869699230, 747689985, -764004411
    .word 4296575, -11230985, 16173736, 11932730
    .word 275098326, -719090247, 1035561513, 764021122
    .word -218420, 14200437, -335018, -1018975
    .word -13984855, 909216400, -21450316, -65242273
    .word 3439320, 11721671, 4466823, 3085779
    .word 220210558, 750507573, 285998855, 197574263
    .word -2111622, -12200007, 3537341, -11719957
    .word -135201568, -781134161, 226486583, -750397830
    .word 750229, -3124612, -7725843, 12327246
    .word 48035177, -200060637, -494665281, 789280938
    .word -11916615, 2530620, 4243924, -9982059
    .word -762989321, 162028901, 271727222, -639124821
    .word -10782980, -8026121, -4398921, 5663893
    .word -690405673, -513891287, -281651270, 362644079
    .word 14436244, 5053235, 12874533, 5777559
    .word 924314498, 323545264, 824322276, 369921813
    .word 8080118, 1141997, 11555061, 13796351
    .word 517348572, 73119046, 739839976, 883343843
    .word -6173789, -16597717, -6913387, -13050825
    .word -395291371, -1062707894, -442645874, -835609786
    .word -10571484, -6780557, 3974363, 9027641
    .word -676864143, -434141120, 254467945, 578015962
    .word 1092100, 1675090, -3751145, 5089118
    .word 69924273, 107251580, -240175887, 325842757
    .word -1734732, -538870, 16025368, 650694
    .word -111070299, -34502420, 1026061902, 41662215
    .word 8451246, 11243400, 11193130, -5739128
    .word 541110915, 719885147, 716666492, -367461177
    .word -5101026, 2707529, -14222774, 13668282
    .word -326605195, 173355916, -910646579, 875143924
    .word 12895585, -8807537, 14514070, -5364819
    .word 825670180, -563923285, 929297491, -343495163
    .word -13122514, -12520144, -12207739, 4974892
    .word -840199843, -801631686, -781629221, 318529169
    .word -8716133, 11114544, -1467624, -6041499
    .word -558070929, 711634838, -93968081, -386821192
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
    .word 7828412, 7828412, 7828412, 7828412
    .word 501079520, 501079520, 501079520, 501079520
    .word 64, 64, 64, 64
    .word 33554431, 33554431, 33554431, 33554431
    .word 4095, 4095, 4095, 4095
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
.Lwntt_f2_pair1024:
    .word 1, -6976608, 8433925, -10199844
    .word 64, -446557410, 539837082, -652869693
    .word 12759331, 10560273, 10991503, 14143127
    .word 816696854, 675939964, 703542053, 905270608
    .word 1, 8433925, 14921815, 7265307
    .word 64, 539837082, 955112722, 465036401
    .word 14921815, -11273187, 7265307, 12744541
    .word 955112722, -721572029, 465036401, 815750179
    .word -15111271, -11108354, 3389855, 10140134
    .word -967239386, -711021429, 216977200, 649047786
    .word -6244019, -6029602, 7702823, 4172010
    .word -399665991, -385941629, 493040843, 267041230
    .word -6244019, 13393719, -6029602, -14638335
    .word -399665991, 857302642, -385941629, -936967788
    .word -2642327, 12169807, -13847628, 1981518
    .word -169129569, 778962713, -886356363, 126832631
    .word 255445, 2631507, 15695768, 15905123
    .word 16350475, 168437004, 1004651760, 1018052116
    .word 7702823, 11228736, 4172010, 15871259
    .word 493040843, 718726818, 267041230, 1015884555
    .word 7828558, 14533058, -15320011, 117744
    .word 501088865, 930229238, -980600377, 7536536
    .word 13137862, -2811894, -12543141, -7360355
    .word 840925795, -179983181, -802859005, -471120216
    .word 255445, -12829794, 2631507, -13529497
    .word 16350475, -821207037, 168437004, -865993494
    .word -7281244, -12359663, -2568684, -9862656
    .word -466056494, -791114980, -164415841, -631287027
    .word -3257440, -9246517, 5983912, 5434709
    .word -208501606, -591849318, 383017112, 347863829
    .word 15695768, 13272169, 15905123, 5875287
    .word 1004651760, 849522492, 1018052116, 376064263
    .word 1852603, 13364919, -12687495, -7238455
    .word 118581064, 855459217, -812098789, -463317664
    .word -5501183, -5097997, 8081092, -4997495
    .word -352118685, -326311631, 517253014, -319878718
    .word 13137862, -4166294, -2811894, -3774414
    .word 840925795, -266675361, -179983181, -241591980
    .word -3540749, 9223369, 5346461, -5068809
    .word -226635595, 590367665, 342215268, -324443371
    .word -14852863, 740072, 7047120, -10154218
    .word -950699256, 47370389, 451070729, -649949272
    .word -12543141, 5506379, -7360355, 11032175
    .word -802859005, 352451269, -471120216, 706145378
    .word -1838575, -14888914, -8251204, 16014128
    .word -117683162, -953006801, -528141511, 1025029287
    .word 6173810, -1513010, -10588996, 5212575
    .word 395172067, -96844459, -677778460, 333645518
    .word -3257440, -9159159, -9246517, 11403542
    .word -208501606, -586257723, -591849318, 729915767
    .word 6209026, 6798013, -13543671, -4255916
    .word 397426166, 435125935, -866900741, -272411869
    .word -16179053, -8456955, 8236665, -562866
    .word -1035585775, -541311182, 527210901, -36027821
    .word 5983912, 14106018, 5434709, 5462694
    .word 383017112, 902895342, 347863829, 349655088
    .word 10669950, -13458491, 5393925, -964731
    .word 682960149, -861448556, 345253335, -61750320
    .word 1754428, 9042790, -10813606, 13996356
    .word 112297097, 578809198, -692155255, 895876117
    .word -5501183, -8730853, -5097997, 14400476
    .word -352118685, -558842793, -326311631, 921742954
    .word -16643459, -8921620, -6838114, 6240836
    .word -1065311387, -571053372, -437692712, 399462255
    .word 6519423, -14220882, 6156981, 15439012
    .word 417293999, -910247535, 394094880, 988217371
    .word 8081092, 12655267, -4997495, -13714114
    .word 517253014, 810035945, -319878718, -877810424
    .word 16376788, 1115927, 4015571, 3437224
    .word 1048242360, 71428045, 257027912, 220009186
    .word -5541186, -5210900, -15238786, 7496015
    .word -354679189, -333538305, -975401342, 479803515
    .word -14852863, 4930277, 740072, 3326502
    .word -950699256, 315576241, 47370389, 212922113
    .word 6015232, -13461998, 14162508, 12657528
    .word 385021836, -861673031, 906511143, 810180667
    .word 15930566, 9536185, -2686341, 9856327
    .word 1019680666, 610390332, -171946808, 630881921
    .word 7047120, 5574210, -10154218, -7747674
    .word 451070729, 356792983, -649949272, -495911657
    .word -10449793, -1201105, 5931709, -8485030
    .word -668868381, -76880102, 379675712, -543108201
    .word -13090077, 11269975, 6160655, 1168074
    .word -837867182, 721366436, 394330044, 74765860
    .word 6173810, 5907490, -1513010, 3542466
    .word 395172067, 378125507, -96844459, 226745496
    .word 10320385, -9479501, 2714838, 12539128
    .word 660585258, -606762114, 173770839, 802602142
    .word -4043534, 15009103, -7334084, -2039313
    .word -258817762, 960699836, -469438667, -130531962
    .word -10588996, 15507517, 5212575, -9862538
    .word -677778460, 992602226, 333645518, -631279474
    .word 10640467, 14309363, -10469343, 9365390
    .word 681073006, 915911010, -670119734, 599458118
    .word -382160, 4996916, -3590847, 15515989
    .word -24461225, 319841658, -229842258, 993144500
    .word -16179053, 2057959, -8456955, 8918191
    .word -1035585775, 131725452, -541311182, 570833889
    .word -10946023, 8812379, 9017350, -10837404
    .word -700630977, 564061094, 577180839, -693678513
    .word 13682589, 2004823, -4269300, 3773314
    .word 875792578, 128324333, -273268550, 241521571
    .word 8236665, -5779167, -562866, -3755637
    .word 527210901, -369911832, -36027821, -240390105
    .word -15460491, 1565140, -8464426, -6067139
    .word -989592194, 100181186, -541789384, -388344290
    .word 10619470, 14636455, 2301665, 12748610
    .word 679729034, 936847453, 147324540, 816010626
    .word 1754428, 11725464, 9042790, -14462194
    .word 112297097, 750521290, 578809198, -925693388
    .word 5915876, 4440030, 6327120, 6878570
    .word 378662276, 284196603, 404985105, 440282212
    .word 9039793, 9667267, 15916022, 6563057
    .word 578617367, 618780604, 1018749737, 420086916
    .word -10813606, -4159862, 13996356, -7663743
    .word -692155255, -266263663, 895876117, -490539418
    .word 7091097, 13116059, -10410028, 1718428
    .word 453885600, 839530233, -666323110, 109992816
    .word 11566352, -6757468, 12710337, 5220545
    .word 740336879, -432530738, 813560855, 334155661
    .word 6519423, -4893698, -14220882, 5867358
    .word 417293999, -313234899, -910247535, 375556745
    .word 11790682, -15257697, 5033678, 11842438
    .word 754695751, -976611794, 322194713, 758008540
    .word 878186, 16014267, 4851793, -10244525
    .word 56210764, 1025038184, 310552652, -655729626
    .word 6156981, -10935978, 15439012, 13193050
    .word 394094880, -699988019, 988217371, 844458258
    .word 5695786, -12178729, -10281268, 3945523
    .word 364574797, -779533791, -658081465, 252544293
    .word -10090928, 3425390, -8277873, 3322449
    .word -645898218, 219251718, -529848535, 212662689
    .word -5541186, 4815805, -5210900, -438586
    .word -354679189, 308249139, -333538305, -28072930
    .word 6665666, 14321065, 10784099, -1935714
    .word 426654693, 916660030, 690266576, -123900817
    .word 10669588, 5393742, -16736232, 13597375
    .word 682936978, 345241621, -1071249584, 870338217
    .word -15238786, -9675126, 7496015, -2666685
    .word -975401342, -619283642, 479803515, -170688671
    .word 2578535, -5612576, 10108160, -8768848
    .word 165046382, -359248707, 647001200, -561274770
    .word -4711250, 5959590, 2271277, 13660053
    .word -301556802, 381460314, 145379470, 874350098
    .word 15930566, 14871010, 9536185, -6940491
    .word 1019680666, 951860806, 610390332, -444245640
    .word -10089674, 6688788, 11211185, -8111032
    .word -645817952, 428134682, 717603417, -519169408
    .word -2269872, -7264389, -1540678, 15718276
    .word -145289539, -464977642, -98615427, 1006092448
    .word -2686341, -5640242, 9856327, 855937
    .word -171946808, -361019547, 630881921, 54786654
    .word 16140428, -6880743, -11674237, 11999255
    .word 1033113474, -440421301, -747242362, 768046053
    .word -14668060, 926175, 375524, -10561100
    .word -938870420, 59282435, 24036469, -675992899
    .word -13090077, 16651783, 11269975, -10025527
    .word -837867182, 1065844188, 721366436, -641712043
    .word -2101717, 16353456, -6901341, -3596024
    .word -134526306, 1046748930, -441739734, -230173627
    .word -10529006, -16258972, -13038700, -15117992
    .word -673938632, -1040701216, -834578652, -967669583
    .word 6160655, -10536302, 1168074, 14692623
    .word 394330044, -674405633, 74765860, 940442644
    .word 13657091, 2074701, 11445343, -3677892
    .word 874160507, 132797071, 732591358, -235413818
    .word -14500877, -10203649, 5314697, 2408670
    .word -928169402, -653113242, 340182124, 154173695
    .word -4043534, -11757375, 15009103, -13265404
    .word -258817762, -752563843, 960699836, -849089479
    .word 13663747, -561739, -15613995, 12042532
    .word 874586543, -35955684, -999417649, 770816119
    .word 14378272, -9784636, 5433838, -3926055
    .word 920321725, -626293137, 347808079, -251298189
    .word -7334084, 14054438, -2039313, -2719264
    .word -469438667, 899593819, -130531962, -174054138
    .word -9283470, -16340879, -3766220, -9094845
    .word -594214598, -1045943904, -241067500, -582141125
    .word 15531894, -12537949, -1611540, 3077907
    .word 994162544, -802526677, -103151149, 197010091
    .word -382160, 2332564, 4996916, -6420631
    .word -24461225, 149302317, 319841658, -410970539
    .word -606391, -10992624, -10594080, -11673957
    .word -38813761, -703613805, -678103876, -747224440
    .word 1648639, -3337194, 2205546, -4445871
    .word 105525774, -213606485, 141172173, -284570473
    .word -3590847, -4079913, 15515989, 15083393
    .word -229842258, -261146302, 993144500, 965454977
    .word 4468561, 10873693, 12175781, 10965071
    .word 286022810, 696001292, 779345096, 701850198
    .word 16010558, -7661948, 2799690, -16193980
    .word 1024800779, -490424524, 179202030, -1036541220
    .word 13682589, -3589309, 2004823, 2912220
    .word 875792578, -229743814, 128324333, 186404829
    .word -6356706, 1372494, 14210459, 7737547
    .word -406878840, 87850337, 909580382, 495263450
    .word 12759331, 10991503, -15111271, 3389855
    .word 816696854, 703542053, -967239386, 216977200
    .word -4269300, 15003551, 3773314, 3784768
    .word -273268550, 960344465, 241521571, 242254717
    .word -11074316, 2892037, -6154425, -6045123
    .word -708842732, 185112959, -393931276, -386935094
    .word -2642327, -13847628, 7828558, -15320011
    .word -169129569, -886356363, 501088865, -980600377
    .word 10619470, -12174140, 14636455, -9861550
    .word 679729034, -779240059, 936847453, -631216234
    .word 2356934, -15382465, -1032843, 657706
    .word 150862187, -984597921, -66110020, 42098322
    .word -7281244, -2568684, 1852603, -12687495
    .word -466056494, -164415841, 118581064, -812098789
    .word 2301665, 14292283, 12748610, -10476869
    .word 147324540, 914817757, 816010626, -670601457
    .word -11551106, -1891845, -8063703, -10873187
    .word -739361016, -121092858, -516139982, -695968904
    .word -3540749, 5346461, -1838575, -8251204
    .word -226635595, 342215268, -117683162, -528141511
    .word 9039793, -7427969, 9667267, 415599
    .word 578617367, -475448040, 618780604, 26601582
    .word 13996293, -4291820, 11987540, 240071
    .word 895872085, -274710006, 767296201, 15366419
    .word 6209026, -13543671, 10669950, 5393925
    .word 397426166, -866900741, 682960149, 345253335
    .word 15916022, -7111663, 6563057, 13550768
    .word 1018749737, -455201985, 420086916, 867355004
    .word -14885791, 11521062, -15402979, -8633973
    .word -952806905, 737437965, -985910977, -552641717
    .word -16643459, -6838114, 16376788, 4015571
    .word -1065311387, -437692712, 1048242360, 257027912
    .word 11566352, -8905433, -6757468, 9863558
    .word 740336879, -570017277, -432530738, 631344762
    .word 6208165, 8147178, 5270033, -12378526
    .word 397371055, 521483034, 337323279, -792322359
    .word 6015232, 14162508, -10449793, 5931709
    .word 385021836, 906511143, -668868381, 379675712
    .word 12710337, 11659269, 5220545, 13030448
    .word 813560855, 746284293, 334155661, 834050460
    .word 12766306, -3291877, -9672720, -3054333
    .word 817143309, -210705843, -619129639, -195501171
    .word 10320385, 2714838, 10640467, -10469343
    .word 660585258, 173770839, 681073006, -670119734
    .word 878186, 1767830, 16014267, 9420287
    .word 56210764, 113154929, 1025038184, 602971955
    .word -8597020, 402249, -15653027, -5079441
    .word -550276436, 25747078, -1001916002, -325123902
    .word -10946023, 9017350, -15460491, -8464426
    .word -700630977, 577180839, -989592194, -541789384
    .word 4851793, 11342504, -10244525, -12987541
    .word 310552652, 726008858, -655729626, -831304077
    .word -6337426, -4328713, 1801020, -6729616
    .word -405644769, -277071446, 115279349, -430747993
    .word 5915876, 6327120, 7091097, -10410028
    .word 378662276, 404985105, 453885600, -666323110
    .word -10090928, -1282737, 3425390, -185053
    .word -645898218, -82105188, 219251718, -11844838
    .word -12620891, -5070237, -3692440, -13962831
    .word -807835613, -324534774, -236345004, -893730255
    .word 11790682, 5033678, 5695786, -10281268
    .word 754695751, 322194713, 364574797, -658081465
    .word -8277873, 5003878, 3322449, 305253
    .word -529848535, 320287280, 212662689, 19538576
    .word -3720230, 12126303, 158302, -1006250
    .word -238123781, 776178117, 10132565, -64407860
    .word 6665666, 10784099, 2578535, 10108160
    .word 426654693, 690266576, 165046382, 647001200
    .word 10669588, -4201670, 5393742, 841727
    .word 682936978, -268939702, 345241621, 53877103
    .word 5084772, -12186426, 8131308, 7926893
    .word 325465128, -780026459, 520467230, 507383073
    .word -10089674, 11211185, 16140428, -11674237
    .word -645817952, 717603417, 1033113474, -747242362
    .word -16736232, 12381297, 13597375, -10886837
    .word -1071249584, 792499725, 870338217, -696842611
    .word 7076354, 3914561, -14217381, 5408086
    .word 452941933, 250562483, -910023444, 346159750
    .word -2101717, -6901341, 13657091, 11445343
    .word -134526306, -441739734, 874160507, 732591358
    .word -4711250, -16161823, 5959590, 1561248
    .word -301556802, -1034482921, 381460314, 99932068
    .word 9031846, 10519083, -14711719, 961675
    .word 578108697, 673303482, -941664937, 61554712
    .word 13663747, -15613995, -9283470, -3766220
    .word 874586543, -999417649, -594214598, -241067500
    .word 2271277, 14876684, 13660053, 4369397
    .word 145379470, 952223986, 874350098, 279675540
    .word -856825, 1505636, 9298305, -12399493
    .word -54843493, 96372465, 595164154, -793664411
    .word -606391, -10594080, 4468561, 12175781
    .word -38813761, -678103876, 286022810, 779345096
    .word -2269872, 13237817, -7264389, -9156318
    .word -145289539, 847323696, -464977642, -586075877
    .word 11836922, 6428975, 608390, -11856913
    .word 757655473, 411504620, 38941712, -758935053
    .word -6356706, 14210459, -11074316, -6154425
    .word -406878840, 909580382, -708842732, -393931276
    .word -1540678, -16306488, 15718276, -643535
    .word -98615427, -1043742611, 1006092448, -41191267
    .word -5809356, -12759640, -2009969, -148042
    .word -371844164, -816716633, -128653717, -9475844
    .word 2356934, -1032843, -11551106, -8063703
    .word 150862187, -66110020, -739361016, -516139982
    .word -14668060, 12742626, 926175, 139441
    .word -938870420, 815627604, 59282435, 8925313
    .word -16123009, 666605, 5288089, -497139
    .word -1031998522, 42667927, 338479004, -31820779
    .word 13996293, 11987540, -14885791, -15402979
    .word 895872085, 767296201, -952806905, -985910977
    .word 375524, -5026936, -10561100, -11994651
    .word 24036469, -321763172, -675992899, -767751361
    .word 10736463, -13875348, 9412810, -1824226
    .word 687217500, -888130660, 602493369, -116764714
    .word 6208165, 5270033, 12766306, -9672720
    .word 397371055, 337323279, 817143309, -619129639
    .word -10529006, -4302665, -16258972, -7457892
    .word -673938632, -275404170, -1040701216, -477363346
    .word -8031498, -5926938, 5022566, 1081727
    .word -514078610, -379370331, 321483458, 69238978
    .word -8597020, -15653027, -6337426, 1801020
    .word -550276436, -1001916002, -405644769, 115279349
    .word -13038700, -2287262, -15117992, 8853225
    .word -834578652, -146402635, -967669583, 566675557
    .word -5987573, -4550587, -15724094, -5358891
    .word -383251444, -291273115, -1006464845, -343010885
    .word -12620891, -3692440, -3720230, 158302
    .word -807835613, -236345004, -238123781, 10132565
    .word -14500877, -13597170, -10203649, -10951649
    .word -928169402, -870325095, -653113242, -700991085
    .word -3314896, 12953950, 12226311, -3646310
    .word -212179238, 829153990, 782579410, -233392323
    .word 5084772, 8131308, 7076354, -14217381
    .word 325465128, 520467230, 452941933, -910023444
    .word 5314697, -68182, 2408670, 10901830
    .word 340182124, -4364181, 154173695, 697802280
    .word 3492970, 3532168, 3248671, -8779977
    .word 223577365, 226086344, 207940321, -561987113
    .word 9031846, -14711719, -856825, 9298305
    .word 578108697, -941664937, -54843493, 595164154
    .word 14378272, 14779195, -9784636, 7563931
    .word 920321725, 945983928, -626293137, 484150670
    .word -2899060, -14169948, -9065347, 1177983
    .word -185562486, -906987361, -580253022, 75400114
    .word 11836922, 608390, -5809356, -2009969
    .word 757655473, 38941712, -371844164, -128653717
    .word 5433838, 9477265, -3926055, -15506034
    .word 347808079, 606618992, -251298189, -992507302
    .word -2821829, -6170176, 5153810, -14611558
    .word -180619099, -394939463, 329884099, -935253851
    .word -16123009, 5288089, 10736463, 9412810
    .word -1031998522, 338479004, 687217500, 602493369
    .word 15531894, 3097612, -12537949, -16228734
    .word 994162544, 198271365, -802526677, -1038765748
    .word 3346823, -14430223, 16242739, -7202156
    .word 214222816, -923646994, 1039662177, -460994244
    .word -8031498, 5022566, -5987573, -15724094
    .word -514078610, 321483458, -383251444, -1006464845
    .word -1611540, -4126087, 3077907, 5792002
    .word -103151149, -264101799, 197010091, 370733372
    .word -9490865, 5441819, -10822100, 5253348
    .word -607489498, 348318925, -692698937, 336255309
    .word -3314896, 12226311, 3492970, 3248671
    .word -212179238, 782579410, 223577365, 207940321
    .word 1648639, -13754487, -3337194, 4446465
    .word 105525774, -880394612, -213606485, 284608494
    .word 6206901, 2841059, 13795999, -3105118
    .word 397290149, 181849969, 883051704, -198751808
    .word -2899060, -9065347, -2821829, 5153810
    .word -185562486, -580253022, -180619099, 329884099
    .word 2205546, -5259321, -4445871, 13931090
    .word 141172173, -336637627, -284570473, 891698583
    .word 6881540, -12876734, -228430, -7992397
    .word 440472315, -824211563, -14621304, -511575841
    .word 3346823, 16242739, -9490865, -10822100
    .word 214222816, 1039662177, -607489498, -692698937
    .word 16010558, -15200805, -7661948, -2216236
    .word 1024800779, -972970262, -490424524, -141856416
    .word -486199, 13661618, -10162598, 11540312
    .word -31120534, 874450270, -650485658, 738670116
    .word 6206901, 13795999, 6881540, -228430
    .word 397290149, 883051704, 440472315, -14621304
    .word 2799690, -4456860, -16193980, 1639527
    .word 179202030, -285273855, -1036541220, 104942535
    .word -13107968, -5658466, -4216711, -4899466
    .word -839012345, -362186025, -269902443, -313604096
    .word -486199, -10162598, -13107968, -4216711
    .word -31120534, -650485658, -839012345, -269902443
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
.Lwntt_i2_pair1024:
    .word 7828412, -8783441, 7968969, -8758141
    .word 501079520, -562208836, 510076266, -560589439
    .word -8253723, -10119752, 11723245, 148562
    .word -528302746, -647743179, 750379257, 9509128
    .word 1, 4216711, 13107968, 10162598
    .word 64, 269902443, 839012345, 650485658
    .word -4036446, -16041501, -4134625, 4017991
    .word -258364075, -1026781373, -264648298, 257182811
    .word -93323, -8872882, -4217980, -16268475
    .word -5973401, -567933759, -269983669, -1041309482
    .word 486199, 228430, -6881540, -13795999
    .word 31120534, 14621304, -440472315, -883051704
    .word 14554686, -12035377, 11191060, 9375981
    .word 931613599, -770358143, 716315259, 600136025
    .word 3939693, 10719076, -3206838, -3179723
    .word 252171127, 686104597, -205262682, -203527111
    .word -6206901, 10822100, 9490865, -16242739
    .word -397290149, 692698937, 607489498, -1039662177
    .word 10954061, -15553320, -14998346, 7733710
    .word 701145472, -995533975, -960011304, 495017852
    .word -13493653, 16626953, -13308895, 10523584
    .word -863699198, 1064254874, -851873243, 673591581
    .word -3346823, -5153810, 2821829, 9065347
    .word -214222816, -329884099, 180619099, 580253022
    .word 3148137, -6885179, -10822709, 7647018
    .word 201505360, -440705240, -692737918, 489468887
    .word -14593434, -4666445, -10167698, -12164254
    .word -934093773, -298688932, -650812097, -778607278
    .word 2899060, -3248671, -3492970, -12226311
    .word 185562486, -207940321, -223577365, -782579410
    .word 5908085, 2476761, -15079904, 1599352
    .word 378163591, 158532051, -965231653, 102371021
    .word 53718, -12879177, 14956411, -4576632
    .word 3438372, -824367934, 957327137, -292940199
    .word 3314896, 15724094, 5987573, -5022566
    .word 212179238, 1006464845, 383251444, -321483458
    .word -12413351, -15169772, 11011652, -8741084
    .word -794551431, -970983907, 704831746, -559497657
    .word 12902405, -12903267, -16644300, 5275814
    .word 825854708, -825909882, -1065365218, 337693308
    .word 8031498, -9412810, -10736463, -5288089
    .word 514078610, -602493369, -687217500, -338479004
    .word -7734351, 10025835, -11999612, 7182399
    .word -495058881, 641731757, -768068904, 459729642
    .word 15475696, -8080543, -8620602, 5099083
    .word 990565433, -517217874, -551785868, 326381144
    .word 16123009, 2009969, 5809356, -608390
    .word 1031998522, 128653717, 371844164, -38941712
    .word 11280081, 10357767, -7936701, 15539085
    .word 722013299, 662977998, -508010862, 994622824
    .word -4952654, -11546840, -80289, 4475651
    .word -317008544, -739087959, -5139123, 286476626
    .word -11836922, -9298305, 856825, 14711719
    .word -757655473, -595164154, 54843493, 941664937
    .word -11299878, -11061902, 2947490, -11615244
    .word -723280462, -708048139, 188662384, -743466349
    .word 941188, -7463357, 14878601, 453239
    .word 60243384, -477713148, 952346689, 29010836
    .word -9031846, 14217381, -7076354, -8131308
    .word -578108697, 910023444, -452941933, -520467230
    .word -8836260, -3176404, 9470893, -12150104
    .word -565589665, -203314669, 606211134, -777701567
    .word -634982, 16480061, 16160757, 15733066
    .word -40643808, 1054852639, 1034414688, 1007039124
    .word -5084772, -158302, 3720230, 3692440
    .word -325465128, -10132565, 238123781, 236345004
    .word 12501376, 1082287, -2404108, 6907632
    .word 800185719, 69274822, -153881692, 442142407
    .word 11618069, -6461471, 5015344, 5735145
    .word 743647171, -413584618, 321021194, 367094080
    .word 12620891, -1801020, 6337426, 15653027
    .word 807835613, -115279349, 405644769, 1001916002
    .word 6977784, -8885949, -11497206, 7172579
    .word 446632683, -568770149, -735910995, 459101085
    .word 2587656, -2955212, -10831409, -8779192
    .word 165630198, -189156653, -693294786, -561936867
    .word 8597020, 9672720, -12766306, -5270033
    .word 550276436, 619129639, -817143309, -337323279
    .word 9707219, 3371605, -14714749, -5613943
    .word 621337844, 215809057, -941858881, -359336206
    .word -8959274, -7833060, 16744296, -13844889
    .word -573463522, -501377028, 1071765743, -886181046
    .word -6208165, 15402979, 14885791, -11987540
    .word -397371055, 985910977, 952806905, -767296201
    .word 15075913, 4478313, -7761413, 11608767
    .word 964976198, 286647015, -496791061, 743051770
    .word 11672381, 5613174, 8422814, 7253617
    .word 747123563, 359286984, 539125891, 464288150
    .word -13996293, 8063703, 11551106, 1032843
    .word -895872085, 516139982, 739361016, 66110020
    .word 13613780, 1513575, 11163166, -5806022
    .word 871388265, 96880623, 714529826, -371630762
    .word -15605468, 7015278, 3597180, 677084
    .word -998871855, 449032592, 230247620, 43338665
    .word -2356934, 6154425, 11074316, -14210459
    .word -150862187, 393931276, 708842732, -909580382
    .word -16051388, 1531661, 16465225, -2286877
    .word -1027414218, 98038269, 1053903019, -146377992
    .word -6634405, 972698, 9609766, -9442646
    .word -424653745, 62260270, 615100091, -604403106
    .word 6356706, -12175781, -4468561, 10594080
    .word 406878840, -779345096, -286022810, 678103876
    .word -5563162, 5559667, 15028870, 9714465
    .word -356085825, 355862118, 961965079, 621801645
    .word 12226081, -6762109, -198653, 1657072
    .word 782564689, -432827799, -12715344, 106065552
    .word 606391, 3766220, 9283470, 15613995
    .word 38813761, 241067500, 594214598, 999417649
    .word 8645695, 8766487, -2881121, 14407994
    .word 553392016, 561123648, -184414250, 922224165
    .word -11026404, -755450, 5138477, -10477811
    .word -705775989, -48354701, 328902667, -670661752
    .word -13663747, -11445343, -13657091, 6901341
    .word -874586543, -732591358, -874160507, 441739734
    .word -9182635, -12566020, -6981111, 13826349
    .word -587760371, -804323440, -446845637, 884994341
    .word -6152193, 1090287, 6530276, -11043390
    .word -393788410, 69786885, 417988676, -706863226
    .word 2101717, 11674237, -16140428, -11211185
    .word 134526306, 747242362, -1033113474, -717603417
    .word 6540575, -11149904, -4478655, 9660891
    .word 418647892, -713680954, -286668905, 618372490
    .word 15301171, 10054926, -3465782, 15490028
    .word 979394470, 643593809, -221837121, 991482793
    .word 10089674, -10108160, -2578535, -10784099
    .word 645817952, -647001200, -165046382, -690266576
    .word -11059438, -2889606, 11306527, 10234109
    .word -707890423, -184957356, 723706049, 655062920
    .word -9789172, 1124513, 11069266, 10107859
    .word -626583477, 71977616, 708519492, 646981934
    .word -6665666, 10281268, -5695786, -5033678
    .word -426654693, 658081465, -364574797, -322194713
    .word -14117783, -8722436, -60034, 1262635
    .word -903648394, -558304040, -3842645, 80818503
    .word -4137014, 8261330, 5933207, -9324840
    .word -264801212, 528789654, 379771596, -596862601
    .word -11790682, 10410028, -7091097, -6327120
    .word -754695751, 666323110, -453885600, -404985105
    .word -8735509, -3185719, -596577, -3368442
    .word -559140814, -203910901, -38185588, -215606601
    .word -1280071, 804335, -10598910, 11124518
    .word -81934543, 51483723, -678413034, 712056052
    .word -5915876, 8464426, 15460491, -9017350
    .word -378662276, 541789384, 989592194, -577180839
    .word 11470013, -9963290, 322424, -12192061
    .word 734170431, -637728389, 20637655, -780387143
    .word -2265962, 4039030, -5765741, -3743676
    .word -145039269, 258529471, -369052463, -239624508
    .word 10946023, 10469343, -10640467, -2714838
    .word 700630977, 670119734, -681073006, -173770839
    .word 8521213, -8534139, -12477458, -6981640
    .word 545424196, -546251561, -798654780, -446879497
    .word -10488779, 4144593, -15431575, 12598638
    .word -671363790, 265286328, -987741344, 806411247
    .word -10320385, -5931709, 10449793, -14162508
    .word -660585258, -379675712, 668868381, -906511143
    .word 5384784, -9777302, 15051912, 6326032
    .word 344668239, -625823704, 963439947, 404915464
    .word -16042369, 4021686, 899576, 1355400
    .word -1026836932, 257419320, 57579891, 86756188
    .word -6015232, -4015571, -16376788, 6838114
    .word -385021836, -257027912, -1048242360, 437692712
    .word 8324605, 14530477, 10783861, -11040385
    .word 532839748, 930064033, 690251343, -706670882
    .word -16187358, -3368887, 11979548, -7580813
    .word -1036117360, -215635084, 766784651, -485231250
    .word 16643459, -5393925, -10669950, 13543671
    .word 1065311387, -345253335, -682960149, 866900741
    .word 9598558, -755905, -9796311, -16712107
    .word 614382692, -48383825, -627040428, -1069705395
    .word -1419671, -7479183, 10758492, -1594754
    .word -90870034, -478726136, 688627528, -102076713
    .word -6209026, 8251204, 1838575, -5346461
    .word -397426166, 528141511, 117683162, -342215268
    .word 2621726, 8924833, -10030673, -5078974
    .word 167810944, 571259029, -642041427, -325094011
    .word -5668445, 11512164, 5103841, -10777641
    .word -362824759, 736868424, 326685693, -689853214
    .word 3540749, 12687495, -1852603, 2568684
    .word 226635595, 812098789, -118581064, 164415841
    .word -9025321, -9863597, -16570021, 12205389
    .word -577691046, -631347258, -1060610781, 781240239
    .word -11537428, 15530665, 2110912, 14038361
    .word -738485517, 994083879, 135114857, 898564765
    .word 7281244, 15320011, -7828558, 13847628
    .word 466056494, 980600377, -501088865, 886356363
    .word 2605833, 12043872, 7354730, 13374385
    .word 166793668, 770901889, 470760172, 856065115
    .word 142310, -97074, -1185172, 14658123
    .word 9108952, -6213494, -75860266, 938234375
    .word 2642327, -3389855, 15111271, -10991503
    .word 169129569, -216977200, 967239386, -703542053
    .word 13632025, 14172977, 14132620, -1480801
    .word 872556087, 907181241, 904598078, -94782831
    .word -3811120, -12804570, -15055679, -9929104
    .word -243941451, -819592503, -963681064, -635540218
    .word -12759331, 16193980, -2799690, 7661948
    .word -816696854, 1036541220, -179202030, 490424524
    .word -7977364, 10454233, 353136, -13053714
    .word -510613612, 669152576, 22603463, -835539666
    .word 10184796, 8042433, -2403253, 2158937
    .word 651906503, 514778536, -153826965, 138188833
    .word -16010558, 4445871, -2205546, 3337194
    .word -1024800779, 284570473, -141172173, 213606485
    .word 7848625, -16472007, -11057905, -7283716
    .word 502373310, -1054337120, -707792299, -466214721
    .word -11170707, -2146047, -9997124, 4004897
    .word -715012508, -137363772, -639894029, 256344692
    .word -1648639, -3077907, 1611540, 12537949
    .word -105525774, -197010091, 103151149, 802526677
    .word 309449, -4874796, -16254702, 14557204
    .word 19807153, -312025024, -1040427902, 931774770
    .word 9191226, -1794509, -1618648, -16383256
    .word 588310262, -114862594, -103606116, -1048656363
    .word -15531894, 3926055, -5433838, 9784636
    .word -994162544, 251298189, -347808079, 626293137
    .word 11846332, -6587471, -1499856, 3285877
    .word 758257786, -421649602, -96002500, 210321796
    .word 9081541, 9575347, 13381199, 16008034
    .word 581289565, 612897006, 856501264, 1024639223
    .word -14378272, -2408670, -5314697, 10203649
    .word -920321725, -154173695, -340182124, 653113242
    .word 14083243, 9066624, -3124989, -13965250
    .word 901437564, 580334760, -200023707, -893885090
    .word -5797078, -11967606, 5216057, -1673404
    .word -371058276, -766020270, 333868393, -107110928
    .word 14500877, 15117992, 13038700, 16258972
    .word 928169402, 967669583, 834578652, 1040701216
    .word -12231733, -5991698, -11912649, -9835743
    .word -782926461, -383515476, -762502592, -629564384
    .word 10501437, 12273259, 11973246, 15844832
    .word 672174000, 785584449, 766381274, 1014193021
    .word 10529006, 10561100, -375524, -926175
    .word 673938632, 675992899, -24036469, -59282435
    .word 3935364, 4743746, -5965429, -6933027
    .word 251894037, 303636800, -381834055, -443767886
    .word -3265489, -3123684, 5273850, -11679146
    .word -209016805, -199940177, 337567597, -747556576
    .word 14668060, -15718276, 1540678, 7264389
    .word 938870420, -1006092448, 98615427, 464977642
    .word 9283079, -15364529, 10846507, 2423775
    .word 594189571, -983449877, 694261176, 155140533
    .word -2767708, -16686279, -5841590, 13742639
    .word -177154932, -1068052202, -373907392, 879636247
    .word 2269872, -13660053, -2271277, -5959590
    .word 145289539, -874350098, -145379470, -381460314
    .word -5677674, -13355611, 7468942, 5114354
    .word -363415487, -854863432, 478070632, 327358607
    .word -8438797, -8932137, -11009749, 5431196
    .word -540148928, -571726542, -704709939, 347638970
    .word 4711250, -13597375, 16736232, -5393742
    .word 301556802, -870338217, 1071249584, -345241621
    .word -2458878, -1249862, -15314115, 14944437
    .word -157387400, -80000931, -980222987, 956560707
    .word 13604841, -11623214, -4988012, 7074600
    .word 870816099, -743976491, -319271732, 452829664
    .word -10669588, -3322449, 8277873, -3425390
    .word -682936978, -212662689, 529848535, -219251718
    .word 8756897, 15262076, 4305589, 10573691
    .word 560509813, 976892084, 275591329, 676798821
    .word 3149801, -6905646, -6236038, -4310255
    .word 201611869, -442015288, -399155145, -275889990
    .word 10090928, 10244525, -4851793, -16014267
    .word 645898218, 655729626, -310552652, -1025038184
    .word -4866401, 15599543, -15309823, 7391210
    .word -311487678, 998492609, -979948265, 473095177
    .word 9847787, -9809643, -13886680, 15795486
    .word 630335294, -627893780, -888855996, 1011034491
    .word -878186, -5220545, -12710337, 6757468
    .word -56210764, -334155661, -813560855, 432530738
    .word -10301471, 10954160, -210904, -148001
    .word -659374614, 701151809, -13499503, -9473220
    .word -8586303, -1754616, -11484872, 13029286
    .word -549590464, -112309130, -735121523, 833976083
    .word -11566352, -6563057, -15916022, -9667267
    .word -740336879, -420086916, -1018749737, -618780604
    .word -2433885, -7626174, -8664609, -11235617
    .word -155787652, -488134708, -554602660, -719167256
    .word 15598343, 10190289, 13438897, 10257740
    .word 998415799, 652258098, 860194387, 656575489
    .word -9039793, -12748610, -2301665, -14636455
    .word -578617367, -816010626, -147324540, -936847453
    .word -2839684, -13058888, -11484024, 7534666
    .word -181761958, -835870842, -735067244, 482277481
    .word 16500613, -8125685, -16493270, -14607078
    .word 1056168127, -520107314, -1055698118, -934967096
    .word -10619470, -3773314, 4269300, -2004823
    .word -679729034, -241521571, 273268550, -128324333
    .word 1483212, 10871266, -9716123, -12778769
    .word 94937154, 695845945, -621907770, -817941038
    .word 12841092, -4144627, 16601416, 11784873
    .word 821930197, -265288504, 1062620307, 754323930
    .word -13682589, -15515989, 3590847, -4996916
    .word -875792578, -993144500, 229842258, -319841658
    .word 11947108, 15238853, -6800562, -14222496
    .word 764708237, 975405631, -435289091, -910350844
    .word -8593790, -13538217, -11133012, -11380362
    .word -550069691, -866551642, -712599734, -728432066
    .word 382160, 2039313, 7334084, -15009103
    .word 24461225, 130531962, 469438667, -960699836
    .word 5247710, 11466280, -14736203, -5551686
    .word 335894433, 733931489, -943232105, -355351271
    .word 10977652, -13161879, -15318350, -185807
    .word 702655480, -842463071, -980494060, -11893099
    .word 4043534, -1168074, -6160655, -11269975
    .word 258817762, -74765860, -394330044, -721366436
    .word 1466671, -7131985, -7182151, -4024645
    .word 93878401, -456502752, -459713768, -257608719
    .word -234904, 6599184, -15681493, 954002
    .word -15035691, 422399326, -1003738049, 61063580
    .word 13090077, -9856327, 2686341, -9536185
    .word 837867182, -630881921, 171946808, -610390332
    .word -4673886, 2122115, 14404627, 1081147
    .word -299165214, 135831937, 922008650, 69201853
    .word 1613440, -1779552, 5758306, 11879948
    .word 103272763, -113905229, 368576565, 760409473
    .word -15930566, -7496015, 15238786, 5210900
    .word -1019680666, -479803515, 975401342, 333538305
    .word 15110931, -2444717, -2008752, 11480833
    .word 967217624, -156480985, -128575819, 734862995
    .word -4742748, -2716705, -12131857, 1409373
    .word -303572920, -173890342, -776533617, 90210881
    .word 5541186, -15439012, -6156981, 14220882
    .word 354679189, -988217371, -394094880, 910247535
    .word -7273630, -3322876, 16595371, -14089863
    .word -465569138, -212690021, 1062233380, -901861296
    .word 12485163, 13238045, 7647255, -7180268
    .word 799147960, 847338290, 489484057, -459593241
    .word -6519423, -13996356, 10813606, -9042790
    .word -417293999, -895876117, 692155255, -578809198
    .word -355665, 2378553, -2903578, -1344945
    .word -22765338, 152245972, -185851673, -86086986
    .word -4672842, -16036942, -11993573, 3660339
    .word -299098390, -1026489561, -767682360, 234290289
    .word -1754428, 562866, -8236665, 8456955
    .word -112297097, 36027821, -527210901, 541311182
    .word 8739789, 3939574, -1961649, -1740392
    .word 559414767, 252163510, -125560860, -111398683
    .word 11292027, -5959462, 5837068, 7644866
    .word 722777936, -381452121, 373617949, 489331142
    .word 16179053, -5212575, 10588996, 1513010
    .word 1035585775, -333645518, 677778460, 96844459
    .word -5530437, 3523994, 14360264, -14845925
    .word -353991169, 225563144, 919169072, -950255170
    .word -2936929, -13294321, -13326405, 9085633
    .word -187986398, -850940393, -852994020, 581551485
    .word -6173810, 10154218, -7047120, -740072
    .word -395172067, 649949272, -451070729, -47370389
    .word -7710387, -5350441, -16352252, -3800531
    .word -493524998, -342470019, -1046671864, -243263672
    .word -4911307, -10260944, -12831961, -14980885
    .word -314362013, -656780570, -821345741, -958893664
    .word 14852863, 4997495, -8081092, 5097997
    .word 950699256, 319878718, -517253014, 326311631
    .word -1180098, 13748890, -13334512, 12713779
    .word -75535490, 880036360, -853512931, 813781170
    .word 3950186, -11850807, -10152818, -12992475
    .word 252842761, -758544221, -649859661, -831619891
    .word 5501183, -5434709, -5983912, 9246517
    .word 352118685, -347863829, -383017112, 591849318
    .word -1993981, 13416210, 8339079, 3988943
    .word -127630360, 858742241, 533766197, 255323512
    .word 5583208, 7299370, -139067, -13794426
    .word 357368925, 467216699, -8901374, -882951020
    .word 3257440, 7360355, 12543141, 2811894
    .word 208501606, 471120216, 802859005, 179983181
    .word 15395872, -6776118, 7171655, 11896130
    .word 985456074, -433724484, 459041942, 761445247
    .word -12558551, -16287224, 4674365, -3801491
    .word -803845366, -1042509564, 299195874, -243325120
    .word -13137862, -15905123, -15695768, -2631507
    .word -840925795, -1018052116, -1004651760, -168437004
    .word -1030267, -9284761, -5704718, 9317035
    .word -65945136, -594297232, -365146515, 596363020
    .word -7620278, -8253230, -10307278, 10440874
    .word -487757318, -528271190, -659746308, 668297495
    .word -255445, -4172010, -7702823, 6029602
    .word -16350475, -267041230, -493040843, 385941629
    .word 8332121, 646907, -1484728, 9713092
    .word 533320831, 41407101, -95034190, 621713762
    .word 5094329, -13080140, 5310592, 6942621
    .word 326076851, -837231136, 339919372, 444381977
    .word 6244019, -7265307, -14921815, -8433925
    .word 399665991, -465036401, -955112722, -539837082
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
    .word 125810689, 134197249, 301959169, -461338625
    .word 262000, 261984, 261904, 533267200
    .word -2046, 0, 0, 0
.section .note.GNU-stack,"",%progbits
