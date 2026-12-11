// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: tmp/wide-mul/ntt/8192/trial-0032/__6.sym.s; SHA-256: 71a6ca6f87ef4dcc78355e8088e15e59dd1fdd710ca268845dd86b8b2c5547dd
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
// Effective configuration: {"allocation_stage": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "allow_renaming": false, "allow_reordering": true, "allow_spills": false, "allow_useless_instructions": true, "architecture_input_binding": "static", "callee_saved_gpr_pool": ["x19", "x20"], "callee_saved_vector_pool": ["v10", "v11", "v12", "v13", "v14", "v15", "v8", "v9"], "fixed_vector_regs": ["v28", "v29", "v30", "v31"], "functional_only": false, "hints": {"order_hint_orig_order": true, "rename_hint_orig_rename": true}, "inputs_are_outputs": false, "memory_output_contract": {"kind": "explicit per-word reads/writes annotations", "meaning": "Metadata-only memory state; no allocated CPU registers or spills", "outputs": ["hint_ntt_x5_0", "hint_ntt_x5_1024", "hint_ntt_x5_1040", "hint_ntt_x5_128", "hint_ntt_x5_144", "hint_ntt_x5_16", "hint_ntt_x5_256", "hint_ntt_x5_272", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x5_512", "hint_ntt_x5_528", "hint_ntt_x5_64", "hint_ntt_x5_80", "hint_ntt_x8_0", "hint_ntt_x8_1024", "hint_ntt_x8_1040", "hint_ntt_x8_128", "hint_ntt_x8_144", "hint_ntt_x8_16", "hint_ntt_x8_256", "hint_ntt_x8_272", "hint_ntt_x8_32", "hint_ntt_x8_48", "hint_ntt_x8_512", "hint_ntt_x8_528", "hint_ntt_x8_64", "hint_ntt_x8_80"]}, "mode": "window", "outputs": ["hint_ntt_x5_0", "hint_ntt_x5_1024", "hint_ntt_x5_1040", "hint_ntt_x5_128", "hint_ntt_x5_144", "hint_ntt_x5_16", "hint_ntt_x5_256", "hint_ntt_x5_272", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x5_512", "hint_ntt_x5_528", "hint_ntt_x5_64", "hint_ntt_x5_80", "hint_ntt_x8_0", "hint_ntt_x8_1024", "hint_ntt_x8_1040", "hint_ntt_x8_128", "hint_ntt_x8_144", "hint_ntt_x8_16", "hint_ntt_x8_256", "hint_ntt_x8_272", "hint_ntt_x8_32", "hint_ntt_x8_48", "hint_ntt_x8_512", "hint_ntt_x8_528", "hint_ntt_x8_64", "hint_ntt_x8_80", "v28", "v29", "v30", "v31", "x0", "x1", "x10", "x13", "x14", "x15", "x16", "x2", "x3", "x4", "x5", "x7", "x8", "x9"], "pass_scopes": {"allocation": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}, {"begin": "slothy_zone2_begin", "end": "slothy_zone2_end"}, {"begin": "slothy_zone3_begin", "end": "slothy_zone3_end"}, {"begin": "slothy_zone4_begin", "end": "slothy_zone4_end"}, {"begin": "slothy_zone5_begin", "end": "slothy_zone5_end"}, {"begin": "slothy_zone6_begin", "end": "slothy_zone6_end"}, {"begin": "slothy_zone7_begin", "end": "slothy_zone7_end"}, {"begin": "slothy_zone8_begin", "end": "slothy_zone8_end"}, {"begin": "slothy_zone9_begin", "end": "slothy_zone9_end"}, {"begin": "slothy_zone10_begin", "end": "slothy_zone10_end"}, {"begin": "slothy_zone11_begin", "end": "slothy_zone11_end"}, {"begin": "slothy_zone12_begin", "end": "slothy_zone12_end"}, {"begin": "slothy_zone13_begin", "end": "slothy_zone13_end"}, {"begin": "slothy_zone14_begin", "end": "slothy_zone14_end"}]}, "scheduling": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}, {"begin": "slothy_zone2_begin", "end": "slothy_zone2_end"}, {"begin": "slothy_zone3_begin", "end": "slothy_zone3_end"}, {"begin": "slothy_zone4_begin", "end": "slothy_zone4_end"}, {"begin": "slothy_zone5_begin", "end": "slothy_zone5_end"}, {"begin": "slothy_zone6_begin", "end": "slothy_zone6_end"}, {"begin": "slothy_zone7_begin", "end": "slothy_zone7_end"}, {"begin": "slothy_zone8_begin", "end": "slothy_zone8_end"}, {"begin": "slothy_zone9_begin", "end": "slothy_zone9_end"}, {"begin": "slothy_zone10_begin", "end": "slothy_zone10_end"}, {"begin": "slothy_zone11_begin", "end": "slothy_zone11_end"}, {"begin": "slothy_zone12_begin", "end": "slothy_zone12_end"}, {"begin": "slothy_zone13_begin", "end": "slothy_zone13_end"}, {"begin": "slothy_zone14_begin", "end": "slothy_zone14_end"}]}}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "region_boundary_contract": "Explicit shared register state is reserved and declared live in every region", "region_jobs": 6, "region_live_gprs": ["x10", "x13", "x14", "x15", "x16", "x3", "x4", "x5", "x7", "x8", "x9"], "region_stages": [{"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone1_begin", "slothy_zone1_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone2_begin", "slothy_zone2_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone3_begin", "slothy_zone3_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone4_begin", "slothy_zone4_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone5_begin", "slothy_zone5_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone6_begin", "slothy_zone6_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone7_begin", "slothy_zone7_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone8_begin", "slothy_zone8_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone9_begin", "slothy_zone9_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone10_begin", "slothy_zone10_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone11_begin", "slothy_zone11_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone12_begin", "slothy_zone12_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone13_begin", "slothy_zone13_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone14_begin", "slothy_zone14_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}], "region_vector_outputs": ["v28", "v29", "v30", "v31"], "regions": [["slothy_zone0_begin", "slothy_zone0_end"], ["slothy_zone1_begin", "slothy_zone1_end"], ["slothy_zone2_begin", "slothy_zone2_end"], ["slothy_zone3_begin", "slothy_zone3_end"], ["slothy_zone4_begin", "slothy_zone4_end"], ["slothy_zone5_begin", "slothy_zone5_end"], ["slothy_zone6_begin", "slothy_zone6_end"], ["slothy_zone7_begin", "slothy_zone7_end"], ["slothy_zone8_begin", "slothy_zone8_end"], ["slothy_zone9_begin", "slothy_zone9_end"], ["slothy_zone10_begin", "slothy_zone10_end"], ["slothy_zone11_begin", "slothy_zone11_end"], ["slothy_zone12_begin", "slothy_zone12_end"], ["slothy_zone13_begin", "slothy_zone13_end"], ["slothy_zone14_begin", "slothy_zone14_end"]], "reserved_regs": ["flags", "hint_ntt_x5_0", "hint_ntt_x5_1024", "hint_ntt_x5_1040", "hint_ntt_x5_128", "hint_ntt_x5_144", "hint_ntt_x5_16", "hint_ntt_x5_256", "hint_ntt_x5_272", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x5_512", "hint_ntt_x5_528", "hint_ntt_x5_64", "hint_ntt_x5_80", "hint_ntt_x8_0", "hint_ntt_x8_1024", "hint_ntt_x8_1040", "hint_ntt_x8_128", "hint_ntt_x8_144", "hint_ntt_x8_16", "hint_ntt_x8_256", "hint_ntt_x8_272", "hint_ntt_x8_32", "hint_ntt_x8_48", "hint_ntt_x8_512", "hint_ntt_x8_528", "hint_ntt_x8_64", "hint_ntt_x8_80", "sp", "t0", "t00", "t01", "t02", "t03", "t04", "t05", "t06", "t07", "t0_0", "t0_1", "t0_10", "t0_11", "t0_12", "t0_13", "t0_14", "t0_15", "t0_2", "t0_3", "t0_4", "t0_5", "t0_6", "t0_7", "t0_8", "t0_9", "t1", "t10", "t10_0", "t10_1", "t10_10", "t10_11", "t10_12", "t10_13", "t10_14", "t10_15", "t10_2", "t10_3", "t10_4", "t10_5", "t10_6", "t10_7", "t10_8", "t10_9", "t11", "t11_0", "t11_1", "t11_10", "t11_11", "t11_12", "t11_13", "t11_14", "t11_15", "t11_2", "t11_3", "t11_4", "t11_5", "t11_6", "t11_7", "t11_8", "t11_9", "t12", "t12_0", "t12_1", "t12_10", "t12_11", "t12_12", "t12_13", "t12_14", "t12_15", "t12_2", "t12_3", "t12_4", "t12_5", "t12_6", "t12_7", "t12_8", "t12_9", "t13", "t13_0", "t13_1", "t13_10", "t13_11", "t13_12", "t13_13", "t13_14", "t13_15", "t13_2", "t13_3", "t13_4", "t13_5", "t13_6", "t13_7", "t13_8", "t13_9", "t14", "t14_0", "t14_1", "t14_10", "t14_11", "t14_12", "t14_13", "t14_14", "t14_15", "t14_2", "t14_3", "t14_4", "t14_5", "t14_6", "t14_7", "t14_8", "t14_9", "t15", "t15_0", "t15_1", "t15_10", "t15_11", "t15_12", "t15_13", "t15_14", "t15_15", "t15_2", "t15_3", "t15_4", "t15_5", "t15_6", "t15_7", "t15_8", "t15_9", "t16", "t17", "t18", "t19", "t1_0", "t1_1", "t1_10", "t1_11", "t1_12", "t1_13", "t1_14", "t1_15", "t1_2", "t1_3", "t1_4", "t1_5", "t1_6", "t1_7", "t1_8", "t1_9", "t2", "t20", "t21", "t22", "t23", "t24", "t25", "t26", "t27", "t28", "t29", "t2_0", "t2_1", "t2_10", "t2_11", "t2_12", "t2_13", "t2_14", "t2_15", "t2_2", "t2_3", "t2_4", "t2_5", "t2_6", "t2_7", "t2_8", "t2_9", "t3", "t30", "t31", "t32", "t33", "t34", "t35", "t36", "t37", "t38", "t39", "t3_0", "t3_1", "t3_10", "t3_11", "t3_12", "t3_13", "t3_14", "t3_15", "t3_2", "t3_3", "t3_4", "t3_5", "t3_6", "t3_7", "t3_8", "t3_9", "t4", "t40", "t41", "t42", "t43", "t44", "t45", "t46", "t47", "t48", "t49", "t4_0", "t4_1", "t4_10", "t4_11", "t4_12", "t4_13", "t4_14", "t4_15", "t4_2", "t4_3", "t4_4", "t4_5", "t4_6", "t4_7", "t4_8", "t4_9", "t5", "t50", "t51", "t52", "t53", "t54", "t55", "t56", "t57", "t58", "t59", "t5_0", "t5_1", "t5_10", "t5_11", "t5_12", "t5_13", "t5_14", "t5_15", "t5_2", "t5_3", "t5_4", "t5_5", "t5_6", "t5_7", "t5_8", "t5_9", "t6", "t60", "t61", "t62", "t63", "t64", "t65", "t66", "t67", "t68", "t69", "t6_0", "t6_1", "t6_10", "t6_11", "t6_12", "t6_13", "t6_14", "t6_15", "t6_2", "t6_3", "t6_4", "t6_5", "t6_6", "t6_7", "t6_8", "t6_9", "t7", "t70", "t71", "t72", "t73", "t74", "t75", "t76", "t77", "t78", "t79", "t7_0", "t7_1", "t7_10", "t7_11", "t7_12", "t7_13", "t7_14", "t7_15", "t7_2", "t7_3", "t7_4", "t7_5", "t7_6", "t7_7", "t7_8", "t7_9", "t8", "t80", "t81", "t82", "t83", "t84", "t85", "t86", "t87", "t88", "t89", "t8_0", "t8_1", "t8_10", "t8_11", "t8_12", "t8_13", "t8_14", "t8_15", "t8_2", "t8_3", "t8_4", "t8_5", "t8_6", "t8_7", "t8_8", "t8_9", "t9", "t90", "t91", "t92", "t93", "t94", "t95", "t96", "t97", "t98", "t99", "t9_0", "t9_1", "t9_10", "t9_11", "t9_12", "t9_13", "t9_14", "t9_15", "t9_2", "t9_3", "t9_4", "t9_5", "t9_6", "t9_7", "t9_8", "t9_9", "v28", "v29", "v30", "v31", "x0", "x1", "x10", "x13", "x14", "x15", "x16", "x18", "x2", "x21", "x22", "x23", "x24", "x25", "x26", "x27", "x28", "x29", "x3", "x30", "x4", "x5", "x7", "x8", "x9"], "seed": 42, "selfcheck": true, "selftest": false, "software_pipelining": false, "source_metadata": {"id": "mull_8192bits__6", "note": "The NTT residue and a certified FFT interval give each signed coefficient.", "parent": "mull_8192bits__2", "tags": "ntt, fft, exact-lift, neon"}, "stalls_first_attempt": 32, "timeout_seconds_per_solver_call": 9.0, "variable_size": true, "vector_abi_preservation": "D8-D15 low 64 bits saved outside computation; upper halves are caller-saved under AAPCS64", "window_stage": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}, "workers": 3}
// Selfcheck passed. Callable correctness and speed are recorded in README.md.
// @id: mull_8192bits__6
// @tags: ntt, fft, exact-lift, neon
// @parent: mull_8192bits__2
// @note: The NTT residue and a certified FFT interval give each signed coefficient.
// @wide-recipe: wide-ntt fft-lift u2 parallel-fp twist twin-fp four-cols pair-carry fuse-bias fuse-untwist vec-save
// @region-live-gprs: x3, x4, x5, x7, x8, x9, x10, x13, x14, x15, x16
// @region-live-vectors: v28, v29, v30, v31
// @wide-ntt-neon-pool: d8-d15
// 256 centered base-2^32 digits, 512 points.
// Modulus 33550337; primitive root 8433925; spectrum bound 71818052.
// FFT coefficient error < 12845058; quotient error < 394580/1000000.

.text
.p2align 6
.global mul8192
.type mul8192, %function
mul8192:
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
    sub sp, sp, #3, lsl #12
    add x3, sp, #0
    add x4, x3, #2048
    add x13, x3, #1, lsl #12
    add x14, x3, #2, lsl #12
    mov x5, x1
    mov x6, x3
    bl .Lwntt_recenter
    neg x15, x8
    mov x5, x2
    mov x6, x4
    bl .Lwntt_recenter
    neg x16, x8
    bl .Lwntt_fp_twist
    bl .Lwntt_fp_forward_256
    bl .Lwntt_fp_forward_64
    bl .Lwntt_fp_forward_16
    bl .Lwntt_fp_spectral
    bl .Lwntt_fp_inverse_16
    bl .Lwntt_fp_inverse_64
    bl .Lwntt_fp_inverse_256
    adr x7, .Lwntt_constants
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    bl .Lwntt_ntt_first
    bl .Lwntt_ntt_forward_256
    bl .Lwntt_ntt_forward_128
    bl .Lwntt_ntt_forward_64
    bl .Lwntt_ntt_forward_32
    bl .Lwntt_ntt_forward_16
    bl .Lwntt_ntt_forward_8
    mov x5, x3
    mov x8, x4
    adr x7, .Lwntt_bottom
    mov x9, #2048
    bl .Lwntt_spectral
    bl .Lwntt_ntt_inverse_8
    bl .Lwntt_ntt_inverse_16
    bl .Lwntt_ntt_inverse_32
    bl .Lwntt_ntt_inverse_64
    bl .Lwntt_ntt_inverse_128
    bl .Lwntt_ntt_inverse_256
    bl .Lwntt_ntt_inverse_512
    bl .Lwntt_lift
    b .Lwntt_return
.Lwntt_recenter:
    mov x7, #0x8000000080000000
    mov x9, #128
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
    mov x9, #256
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
    str q4, [x11, #2048]
    str q5, [x12, #2048]
    str q2, [x11], #16
    str q3, [x12], #16
    subs x9, x9, #2
    b.ne .Lwntt_fp_twist_loop
    ret
.Lwntt_fp_forward_256:
    mov x5, x13
    mov x6, x14
    mov x9, #1
.Lwntt_fp_forward_256_group:
    adr x7, .Lwntt_fp_weights_256
    mov x10, #512
.Lwntt_fp_forward_256_loop:
    ldr q0, [x5]
    ldr q1, [x6]
    ldr q2, [x5, #512]
    ldr q3, [x6, #512]
    ldr q4, [x5, #1024]
    ldr q5, [x6, #1024]
    ldr q6, [x5, #1536]
    ldr q7, [x6, #1536]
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
    str q24, [x5, #512]
    str q25, [x6, #512]
    str q26, [x5, #1024]
    str q27, [x6, #1024]
    str q30, [x5, #1536]
    str q31, [x6, #1536]
    ldr q0, [x5, #2048]
    ldr q1, [x6, #2048]
    ldr q2, [x5, #2560]
    ldr q3, [x6, #2560]
    ldr q4, [x5, #3072]
    ldr q5, [x6, #3072]
    ldr q6, [x5, #3584]
    ldr q7, [x6, #3584]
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
    str q0, [x5, #2048]
    str q1, [x6, #2048]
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
    str q24, [x5, #2560]
    str q25, [x6, #2560]
    str q26, [x5, #3072]
    str q27, [x6, #3072]
    str q30, [x5, #3584]
    str q31, [x6, #3584]
    add x5, x5, #16
    add x6, x6, #16
    add x7, x7, #96
    subs x10, x10, #16
    b.ne .Lwntt_fp_forward_256_loop
    add x5, x5, #1536
    add x6, x6, #1536
    subs x9, x9, #1
    b.ne .Lwntt_fp_forward_256_group
    ret
.Lwntt_fp_forward_64:
    mov x5, x13
    mov x6, x14
    mov x9, #4
.Lwntt_fp_forward_64_group:
    adr x7, .Lwntt_fp_weights_64
    mov x10, #128
.Lwntt_fp_forward_64_loop:
    ldr q0, [x5]
    ldr q1, [x6]
    ldr q2, [x5, #128]
    ldr q3, [x6, #128]
    ldr q4, [x5, #256]
    ldr q5, [x6, #256]
    ldr q6, [x5, #384]
    ldr q7, [x6, #384]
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
    str q24, [x5, #128]
    str q25, [x6, #128]
    str q26, [x5, #256]
    str q27, [x6, #256]
    str q30, [x5, #384]
    str q31, [x6, #384]
    ldr q0, [x5, #2048]
    ldr q1, [x6, #2048]
    ldr q2, [x5, #2176]
    ldr q3, [x6, #2176]
    ldr q4, [x5, #2304]
    ldr q5, [x6, #2304]
    ldr q6, [x5, #2432]
    ldr q7, [x6, #2432]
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
    str q0, [x5, #2048]
    str q1, [x6, #2048]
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
    str q24, [x5, #2176]
    str q25, [x6, #2176]
    str q26, [x5, #2304]
    str q27, [x6, #2304]
    str q30, [x5, #2432]
    str q31, [x6, #2432]
    add x5, x5, #16
    add x6, x6, #16
    add x7, x7, #96
    subs x10, x10, #16
    b.ne .Lwntt_fp_forward_64_loop
    add x5, x5, #384
    add x6, x6, #384
    subs x9, x9, #1
    b.ne .Lwntt_fp_forward_64_group
    ret
.Lwntt_fp_forward_16:
    mov x5, x13
    mov x6, x14
    mov x9, #16
.Lwntt_fp_forward_16_group:
    adr x7, .Lwntt_fp_weights_16
    mov x10, #32
.Lwntt_fp_forward_16_loop:
    ldr q0, [x5]
    ldr q1, [x6]
    ldr q2, [x5, #32]
    ldr q3, [x6, #32]
    ldr q4, [x5, #64]
    ldr q5, [x6, #64]
    ldr q6, [x5, #96]
    ldr q7, [x6, #96]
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
    str q24, [x5, #32]
    str q25, [x6, #32]
    str q26, [x5, #64]
    str q27, [x6, #64]
    str q30, [x5, #96]
    str q31, [x6, #96]
    ldr q0, [x5, #2048]
    ldr q1, [x6, #2048]
    ldr q2, [x5, #2080]
    ldr q3, [x6, #2080]
    ldr q4, [x5, #2112]
    ldr q5, [x6, #2112]
    ldr q6, [x5, #2144]
    ldr q7, [x6, #2144]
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
    str q0, [x5, #2048]
    str q1, [x6, #2048]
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
    str q24, [x5, #2080]
    str q25, [x6, #2080]
    str q26, [x5, #2112]
    str q27, [x6, #2112]
    str q30, [x5, #2144]
    str q31, [x6, #2144]
    add x5, x5, #16
    add x6, x6, #16
    add x7, x7, #96
    subs x10, x10, #16
    b.ne .Lwntt_fp_forward_16_loop
    add x5, x5, #96
    add x6, x6, #96
    subs x9, x9, #1
    b.ne .Lwntt_fp_forward_16_group
    ret
.Lwntt_fp_spectral:
    mov x5, x13
    mov x6, x14
    add x11, x13, #2048
    add x12, x14, #2048
    mov x9, #32
.Lwntt_fp_spectral_loop:
    ld4 {v0.2d, v1.2d, v2.2d, v3.2d}, [x5]
    ld4 {v4.2d, v5.2d, v6.2d, v7.2d}, [x6]
    ld4 {v8.2d, v9.2d, v10.2d, v11.2d}, [x11], #64
    ld4 {v12.2d, v13.2d, v14.2d, v15.2d}, [x12], #64
    fadd v16.2d, v0.2d, v2.2d
    fadd v17.2d, v4.2d, v6.2d
    fadd v18.2d, v1.2d, v3.2d
    fadd v19.2d, v5.2d, v7.2d
    fsub v20.2d, v0.2d, v2.2d
    fsub v21.2d, v4.2d, v6.2d
    fsub v22.2d, v1.2d, v3.2d
    fsub v23.2d, v5.2d, v7.2d
    fadd v0.2d, v16.2d, v18.2d
    fadd v4.2d, v17.2d, v19.2d
    fsub v1.2d, v16.2d, v18.2d
    fsub v5.2d, v17.2d, v19.2d
    fadd v2.2d, v20.2d, v23.2d
    fsub v6.2d, v21.2d, v22.2d
    fsub v3.2d, v20.2d, v23.2d
    fadd v7.2d, v21.2d, v22.2d
    fadd v16.2d, v8.2d, v10.2d
    fadd v17.2d, v12.2d, v14.2d
    fadd v18.2d, v9.2d, v11.2d
    fadd v19.2d, v13.2d, v15.2d
    fsub v20.2d, v8.2d, v10.2d
    fsub v21.2d, v12.2d, v14.2d
    fsub v22.2d, v9.2d, v11.2d
    fsub v23.2d, v13.2d, v15.2d
    fadd v8.2d, v16.2d, v18.2d
    fadd v12.2d, v17.2d, v19.2d
    fsub v9.2d, v16.2d, v18.2d
    fsub v13.2d, v17.2d, v19.2d
    fadd v10.2d, v20.2d, v23.2d
    fsub v14.2d, v21.2d, v22.2d
    fsub v11.2d, v20.2d, v23.2d
    fadd v15.2d, v21.2d, v22.2d
    fmul v26.2d, v0.2d, v8.2d
    fmul v27.2d, v4.2d, v8.2d
    fmls v26.2d, v4.2d, v12.2d
    fmla v27.2d, v0.2d, v12.2d
    mov v0.16b, v26.16b
    mov v4.16b, v27.16b
    fmul v26.2d, v1.2d, v9.2d
    fmul v27.2d, v5.2d, v9.2d
    fmls v26.2d, v5.2d, v13.2d
    fmla v27.2d, v1.2d, v13.2d
    mov v1.16b, v26.16b
    mov v5.16b, v27.16b
    fmul v26.2d, v2.2d, v10.2d
    fmul v27.2d, v6.2d, v10.2d
    fmls v26.2d, v6.2d, v14.2d
    fmla v27.2d, v2.2d, v14.2d
    mov v2.16b, v26.16b
    mov v6.16b, v27.16b
    fmul v26.2d, v3.2d, v11.2d
    fmul v27.2d, v7.2d, v11.2d
    fmls v26.2d, v7.2d, v15.2d
    fmla v27.2d, v3.2d, v15.2d
    mov v3.16b, v26.16b
    mov v7.16b, v27.16b
    fadd v16.2d, v0.2d, v1.2d
    fadd v17.2d, v4.2d, v5.2d
    fsub v18.2d, v0.2d, v1.2d
    fsub v19.2d, v4.2d, v5.2d
    fadd v20.2d, v2.2d, v3.2d
    fadd v21.2d, v6.2d, v7.2d
    fsub v22.2d, v2.2d, v3.2d
    fsub v23.2d, v6.2d, v7.2d
    fadd v0.2d, v16.2d, v20.2d
    fadd v4.2d, v17.2d, v21.2d
    fsub v1.2d, v18.2d, v23.2d
    fadd v5.2d, v19.2d, v22.2d
    fsub v2.2d, v16.2d, v20.2d
    fsub v6.2d, v17.2d, v21.2d
    fadd v3.2d, v18.2d, v23.2d
    fsub v7.2d, v19.2d, v22.2d
    st4 {v0.2d, v1.2d, v2.2d, v3.2d}, [x5], #64
    st4 {v4.2d, v5.2d, v6.2d, v7.2d}, [x6], #64
    subs x9, x9, #1
    b.ne .Lwntt_fp_spectral_loop
    ret
.Lwntt_fp_inverse_16:
    mov x5, x13
    mov x6, x14
    mov x9, #16
.Lwntt_fp_inverse_16_group:
    adr x7, .Lwntt_fp_weights_16
    mov x10, #32
.Lwntt_fp_inverse_16_loop:
    ldr q0, [x5]
    ldr q1, [x6]
    ldr q2, [x5, #32]
    ldr q3, [x6, #32]
    ldr q4, [x5, #64]
    ldr q5, [x6, #64]
    ldr q6, [x5, #96]
    ldr q7, [x6, #96]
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
    str q24, [x5, #32]
    str q25, [x6, #32]
    str q26, [x5, #64]
    str q27, [x6, #64]
    str q30, [x5, #96]
    str q31, [x6, #96]
    add x5, x5, #16
    add x6, x6, #16
    add x7, x7, #96
    subs x10, x10, #16
    b.ne .Lwntt_fp_inverse_16_loop
    add x5, x5, #96
    add x6, x6, #96
    subs x9, x9, #1
    b.ne .Lwntt_fp_inverse_16_group
    ret
.Lwntt_fp_inverse_64:
    mov x5, x13
    mov x6, x14
    mov x9, #4
.Lwntt_fp_inverse_64_group:
    adr x7, .Lwntt_fp_weights_64
    mov x10, #128
.Lwntt_fp_inverse_64_loop:
    ldr q0, [x5]
    ldr q1, [x6]
    ldr q2, [x5, #128]
    ldr q3, [x6, #128]
    ldr q4, [x5, #256]
    ldr q5, [x6, #256]
    ldr q6, [x5, #384]
    ldr q7, [x6, #384]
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
    str q24, [x5, #128]
    str q25, [x6, #128]
    str q26, [x5, #256]
    str q27, [x6, #256]
    str q30, [x5, #384]
    str q31, [x6, #384]
    add x5, x5, #16
    add x6, x6, #16
    add x7, x7, #96
    subs x10, x10, #16
    b.ne .Lwntt_fp_inverse_64_loop
    add x5, x5, #384
    add x6, x6, #384
    subs x9, x9, #1
    b.ne .Lwntt_fp_inverse_64_group
    ret
.Lwntt_fp_inverse_256:
    mov x5, x13
    mov x6, x14
    mov x9, #1
    adr x11, .Lwntt_twist_weights
.Lwntt_fp_inverse_256_group:
    adr x7, .Lwntt_fp_weights_256
    mov x10, #512
.Lwntt_fp_inverse_256_loop:
    ldr q0, [x5]
    ldr q1, [x6]
    ldr q2, [x5, #512]
    ldr q3, [x6, #512]
    ldr q4, [x5, #1024]
    ldr q5, [x6, #1024]
    ldr q6, [x5, #1536]
    ldr q7, [x6, #1536]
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
    str q13, [x5, #2048]
    ldr q10, [x11, #1024]
    ldr q11, [x11, #1040]
    fmul v12.2d, v24.2d, v10.2d
    fmul v13.2d, v25.2d, v10.2d
    fmla v12.2d, v25.2d, v11.2d
    fmls v13.2d, v24.2d, v11.2d
    str q12, [x5, #512]
    str q13, [x5, #2560]
    ldr q10, [x11, #2048]
    ldr q11, [x11, #2064]
    fmul v12.2d, v26.2d, v10.2d
    fmul v13.2d, v27.2d, v10.2d
    fmla v12.2d, v27.2d, v11.2d
    fmls v13.2d, v26.2d, v11.2d
    str q12, [x5, #1024]
    str q13, [x5, #3072]
    ldr q10, [x11, #3072]
    ldr q11, [x11, #3088]
    fmul v12.2d, v30.2d, v10.2d
    fmul v13.2d, v31.2d, v10.2d
    fmla v12.2d, v31.2d, v11.2d
    fmls v13.2d, v30.2d, v11.2d
    str q12, [x5, #1536]
    str q13, [x5, #3584]
    add x11, x11, #32
    add x5, x5, #16
    add x6, x6, #16
    add x7, x7, #96
    subs x10, x10, #16
    b.ne .Lwntt_fp_inverse_256_loop
    add x5, x5, #1536
    add x6, x6, #1536
    subs x9, x9, #1
    b.ne .Lwntt_fp_inverse_256_group
    ret
.Lwntt_ntt_first:
    mov x5, x3
    mov x8, x4
    mov x9, #1024
    adr x7, .Lwntt_ntt_forward_weights_512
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
        ldr q10, [x5]                        // *............................. // @slothy:reads=["ntt_x5_0"]
        ldp q19, q3, [x7, #0]                // *.............................
        srshr v11.4S, v10.4S, #25            // *.............................
        mls v10.4S, v11.4S, v28.4S           // *.............................
        sqrdmulh v4.4S, v10.4S, v3.4S        // .*............................
        str q10, [x5]                        // .*............................ // @slothy:writes=["ntt_x5_0"]
        mul v2.4S, v10.4S, v19.4S            // .*............................
        mls v2.4S, v4.4S, v28.4S             // .*............................
        str q2, [x5, #1024]                  // ..*........................... // @slothy:writes=["ntt_x5_1024"]
        ldr q2, [x8]                         // ..*........................... // @slothy:reads=["ntt_x8_0"]
        srshr v24.4S, v2.4S, #25             // ..*...........................
        mls v2.4S, v24.4S, v28.4S            // ..*...........................
        str q2, [x8]                         // ...*.......................... // @slothy:writes=["ntt_x8_0"]
        sqrdmulh v14.4S, v2.4S, v3.4S        // ...*..........................
        ldp q12, q3, [x7, #32]               // ...*..........................
        mul v24.4S, v2.4S, v19.4S            // ...*..........................
        mls v24.4S, v14.4S, v28.4S           // ....*.........................
        str q24, [x8, #1024]                 // ....*......................... // @slothy:writes=["ntt_x8_1024"]
        ldr q24, [x5, #16]                   // ....*......................... // @slothy:reads=["ntt_x5_16"]
        srshr v14.4S, v24.4S, #25            // ....*.........................
        mls v24.4S, v14.4S, v28.4S           // .....*........................
        ldr q2, [x8, #16]                    // .....*........................ // @slothy:reads=["ntt_x8_16"]
        srshr v10.4S, v2.4S, #25             // .....*........................
        str q24, [x5, #16]                   // .....*........................ // @slothy:writes=["ntt_x5_16"]
        sqrdmulh v1.4S, v24.4S, v3.4S        // ......*.......................
        mul v11.4S, v24.4S, v12.4S           // ......*.......................
        mls v2.4S, v10.4S, v28.4S            // ......*.......................
        mls v11.4S, v1.4S, v28.4S            // ......*.......................
        str q2, [x8, #16]                    // .......*...................... // @slothy:writes=["ntt_x8_16"]
        mul v10.4S, v2.4S, v12.4S            // .......*......................
        str q11, [x5, #1040]                 // .......*...................... // @slothy:writes=["ntt_x5_1040"]
        sqrdmulh v13.4S, v2.4S, v3.4S        // .......*......................
        mls v10.4S, v13.4S, v28.4S           // ........*.....................
        str q10, [x8, #1040]                 // ........*..................... // @slothy:writes=["ntt_x8_1040"]

                                              // ------ cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|-----
        // ldp q19, q3, [x7, #0]              // *..............................
        // ldr q10, [x5]                      // *..............................
        // srshr v11.4S, v10.4S, #25          // *..............................
        // mls v10.4S, v11.4S, v28.4S         // *..............................
        // str q10, [x5]                      // .*.............................
        // mul v2.4S, v10.4S, v19.4S          // .*.............................
        // sqrdmulh v4.4S, v10.4S, v3.4S      // .*.............................
        // mls v2.4S, v4.4S, v28.4S           // .*.............................
        // str q2, [x5, #1024]                // ..*............................
        // ldr q2, [x8]                       // ..*............................
        // srshr v24.4S, v2.4S, #25           // ..*............................
        // mls v2.4S, v24.4S, v28.4S          // ..*............................
        // str q2, [x8]                       // ...*...........................
        // mul v24.4S, v2.4S, v19.4S          // ...*...........................
        // sqrdmulh v14.4S, v2.4S, v3.4S      // ...*...........................
        // mls v24.4S, v14.4S, v28.4S         // ....*..........................
        // str q24, [x8, #1024]               // ....*..........................
        // ldp q12, q3, [x7, #32]             // ...*...........................
        // ldr q24, [x5, #16]                 // ....*..........................
        // srshr v14.4S, v24.4S, #25          // ....*..........................
        // mls v24.4S, v14.4S, v28.4S         // .....*.........................
        // str q24, [x5, #16]                 // .....*.........................
        // mul v11.4S, v24.4S, v12.4S         // ......*........................
        // sqrdmulh v1.4S, v24.4S, v3.4S      // ......*........................
        // mls v11.4S, v1.4S, v28.4S          // ......*........................
        // str q11, [x5, #1040]               // .......*.......................
        // ldr q2, [x8, #16]                  // .....*.........................
        // srshr v10.4S, v2.4S, #25           // .....*.........................
        // mls v2.4S, v10.4S, v28.4S          // ......*........................
        // str q2, [x8, #16]                  // .......*.......................
        // mul v10.4S, v2.4S, v12.4S          // .......*.......................
        // sqrdmulh v13.4S, v2.4S, v3.4S      // .......*.......................
        // mls v10.4S, v13.4S, v28.4S         // ........*......................
        // str q10, [x8, #1040]               // ........*......................

        slothy_zone0_end:
    add x5, x5, #32
    add x8, x8, #32
    add x7, x7, #64
    subs x9, x9, #32
    b.ne .Lwntt_ntt_first_loop
    ret
.Lwntt_ntt_forward_256:
    mov x5, x3
    mov x9, #2
    mov x8, x4
.Lwntt_ntt_forward_256_group:
    adr x7, .Lwntt_ntt_forward_weights_256
    mov x10, #512
.Lwntt_ntt_forward_256_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone1_begin:
                                               // Instructions:    38
                                               // Expected cycles: 9
                                               // Expected IPC:    4.22
                                               //
                                               // ----- cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|----
        ldr q19, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q4, [x5, #512]                     // *............................. // @slothy:reads=["ntt_x5_512"]
        ldr q16, [x8]                          // *............................. // @slothy:reads=["ntt_x8_0"]
        ldr q25, [x8, #512]                    // *............................. // @slothy:reads=["ntt_x8_512"]
        ldp q2, q11, [x7, #0]                  // .*............................
        add v3.4S, v19.4S, v4.4S               // .*............................
        sub v15.4S, v19.4S, v4.4S              // .*............................
        add v24.4S, v16.4S, v25.4S             // .*............................
        mul v10.4S, v15.4S, v2.4S              // ..*...........................
        str q3, [x5]                           // ..*........................... // @slothy:writes=["ntt_x5_0"]
        sqrdmulh v15.4S, v15.4S, v11.4S        // ..*...........................
        mls v10.4S, v15.4S, v28.4S             // ..*...........................
        ldr q27, [x5, #528]                    // ...*.......................... // @slothy:reads=["ntt_x5_528"]
        str q24, [x8]                          // ...*.......................... // @slothy:writes=["ntt_x8_0"]
        ldp q0, q15, [x7, #32]                 // ...*..........................
        str q10, [x5, #512]                    // ...*.......................... // @slothy:writes=["ntt_x5_512"]
        sub v10.4S, v16.4S, v25.4S             // ....*.........................
        ldr q16, [x5, #16]                     // ....*......................... // @slothy:reads=["ntt_x5_16"]
        sqrdmulh v4.4S, v10.4S, v11.4S         // ....*.........................
        sub v12.4S, v16.4S, v27.4S             // ....*.........................
        add v26.4S, v16.4S, v27.4S             // .....*........................
        mul v2.4S, v10.4S, v2.4S               // .....*........................
        mls v2.4S, v4.4S, v28.4S               // .....*........................
        sqrdmulh v23.4S, v12.4S, v15.4S        // .....*........................
        str q26, [x5, #16]                     // ......*....................... // @slothy:writes=["ntt_x5_16"]
        ldr q22, [x8, #16]                     // ......*....................... // @slothy:reads=["ntt_x8_16"]
        str q2, [x8, #512]                     // ......*....................... // @slothy:writes=["ntt_x8_512"]
        mul v11.4S, v12.4S, v0.4S              // ......*.......................
        ldr q12, [x8, #528]                    // .......*...................... // @slothy:reads=["ntt_x8_528"]
        mls v11.4S, v23.4S, v28.4S             // .......*......................
        sub v27.4S, v22.4S, v12.4S             // .......*......................
        add v26.4S, v22.4S, v12.4S             // .......*......................
        mul v10.4S, v27.4S, v0.4S              // ........*.....................
        str q11, [x5, #528]                    // ........*..................... // @slothy:writes=["ntt_x5_528"]
        sqrdmulh v22.4S, v27.4S, v15.4S        // ........*.....................
        str q26, [x8, #16]                     // ........*..................... // @slothy:writes=["ntt_x8_16"]
        mls v10.4S, v22.4S, v28.4S             // .........*....................
        str q10, [x8, #528]                    // .........*.................... // @slothy:writes=["ntt_x8_528"]

                                                // ------ cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|-----
        // ldp q2, q11, [x7, #0]                // .*.............................
        // ldr q19, [x5]                        // *..............................
        // ldr q4, [x5, #512]                   // *..............................
        // add v3.4S, v19.4S, v4.4S             // .*.............................
        // sub v15.4S, v19.4S, v4.4S            // .*.............................
        // mul v10.4S, v15.4S, v2.4S            // ..*............................
        // sqrdmulh v15.4S, v15.4S, v11.4S      // ..*............................
        // mls v10.4S, v15.4S, v28.4S           // ..*............................
        // str q3, [x5]                         // ..*............................
        // str q10, [x5, #512]                  // ...*...........................
        // ldr q16, [x8]                        // *..............................
        // ldr q25, [x8, #512]                  // *..............................
        // add v24.4S, v16.4S, v25.4S           // .*.............................
        // sub v10.4S, v16.4S, v25.4S           // ....*..........................
        // mul v2.4S, v10.4S, v2.4S             // .....*.........................
        // sqrdmulh v4.4S, v10.4S, v11.4S       // ....*..........................
        // mls v2.4S, v4.4S, v28.4S             // .....*.........................
        // str q24, [x8]                        // ...*...........................
        // str q2, [x8, #512]                   // ......*........................
        // ldp q0, q15, [x7, #32]               // ...*...........................
        // ldr q16, [x5, #16]                   // ....*..........................
        // ldr q27, [x5, #528]                  // ...*...........................
        // add v26.4S, v16.4S, v27.4S           // .....*.........................
        // sub v12.4S, v16.4S, v27.4S           // ....*..........................
        // mul v11.4S, v12.4S, v0.4S            // ......*........................
        // sqrdmulh v23.4S, v12.4S, v15.4S      // .....*.........................
        // mls v11.4S, v23.4S, v28.4S           // .......*.......................
        // str q26, [x5, #16]                   // ......*........................
        // str q11, [x5, #528]                  // ........*......................
        // ldr q22, [x8, #16]                   // ......*........................
        // ldr q12, [x8, #528]                  // .......*.......................
        // add v26.4S, v22.4S, v12.4S           // .......*.......................
        // sub v27.4S, v22.4S, v12.4S           // .......*.......................
        // mul v10.4S, v27.4S, v0.4S            // ........*......................
        // sqrdmulh v22.4S, v27.4S, v15.4S      // ........*......................
        // mls v10.4S, v22.4S, v28.4S           // .........*.....................
        // str q26, [x8, #16]                   // ........*......................
        // str q10, [x8, #528]                  // .........*.....................

        slothy_zone1_end:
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
    mov x9, #4
    mov x8, x4
.Lwntt_ntt_forward_128_group:
    adr x7, .Lwntt_ntt_forward_weights_128
    mov x10, #256
.Lwntt_ntt_forward_128_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone2_begin:
                                               // Instructions:    38
                                               // Expected cycles: 9
                                               // Expected IPC:    4.22
                                               //
                                               // ----- cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|----
        ldr q19, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q4, [x5, #256]                     // *............................. // @slothy:reads=["ntt_x5_256"]
        ldr q16, [x8]                          // *............................. // @slothy:reads=["ntt_x8_0"]
        ldr q25, [x8, #256]                    // *............................. // @slothy:reads=["ntt_x8_256"]
        ldp q2, q11, [x7, #0]                  // .*............................
        add v3.4S, v19.4S, v4.4S               // .*............................
        sub v15.4S, v19.4S, v4.4S              // .*............................
        add v24.4S, v16.4S, v25.4S             // .*............................
        mul v10.4S, v15.4S, v2.4S              // ..*...........................
        str q3, [x5]                           // ..*........................... // @slothy:writes=["ntt_x5_0"]
        sqrdmulh v15.4S, v15.4S, v11.4S        // ..*...........................
        mls v10.4S, v15.4S, v28.4S             // ..*...........................
        ldr q27, [x5, #272]                    // ...*.......................... // @slothy:reads=["ntt_x5_272"]
        str q24, [x8]                          // ...*.......................... // @slothy:writes=["ntt_x8_0"]
        ldp q0, q15, [x7, #32]                 // ...*..........................
        str q10, [x5, #256]                    // ...*.......................... // @slothy:writes=["ntt_x5_256"]
        sub v10.4S, v16.4S, v25.4S             // ....*.........................
        ldr q16, [x5, #16]                     // ....*......................... // @slothy:reads=["ntt_x5_16"]
        sqrdmulh v4.4S, v10.4S, v11.4S         // ....*.........................
        sub v12.4S, v16.4S, v27.4S             // ....*.........................
        add v26.4S, v16.4S, v27.4S             // .....*........................
        mul v2.4S, v10.4S, v2.4S               // .....*........................
        mls v2.4S, v4.4S, v28.4S               // .....*........................
        ldr q22, [x8, #16]                     // .....*........................ // @slothy:reads=["ntt_x8_16"]
        str q26, [x5, #16]                     // ......*....................... // @slothy:writes=["ntt_x5_16"]
        sqrdmulh v23.4S, v12.4S, v15.4S        // ......*.......................
        str q2, [x8, #256]                     // ......*....................... // @slothy:writes=["ntt_x8_256"]
        mul v11.4S, v12.4S, v0.4S              // ......*.......................
        ldr q12, [x8, #272]                    // .......*...................... // @slothy:reads=["ntt_x8_272"]
        mls v11.4S, v23.4S, v28.4S             // .......*......................
        sub v27.4S, v22.4S, v12.4S             // .......*......................
        add v26.4S, v22.4S, v12.4S             // .......*......................
        sqrdmulh v22.4S, v27.4S, v15.4S        // ........*.....................
        mul v10.4S, v27.4S, v0.4S              // ........*.....................
        mls v10.4S, v22.4S, v28.4S             // ........*.....................
        str q26, [x8, #16]                     // ........*..................... // @slothy:writes=["ntt_x8_16"]
        str q11, [x5, #272]                    // .........*.................... // @slothy:writes=["ntt_x5_272"]
        str q10, [x8, #272]                    // .........*.................... // @slothy:writes=["ntt_x8_272"]

                                                // ------ cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|-----
        // ldp q2, q11, [x7, #0]                // .*.............................
        // ldr q19, [x5]                        // *..............................
        // ldr q4, [x5, #256]                   // *..............................
        // add v3.4S, v19.4S, v4.4S             // .*.............................
        // sub v15.4S, v19.4S, v4.4S            // .*.............................
        // mul v10.4S, v15.4S, v2.4S            // ..*............................
        // sqrdmulh v15.4S, v15.4S, v11.4S      // ..*............................
        // mls v10.4S, v15.4S, v28.4S           // ..*............................
        // str q3, [x5]                         // ..*............................
        // str q10, [x5, #256]                  // ...*...........................
        // ldr q16, [x8]                        // *..............................
        // ldr q25, [x8, #256]                  // *..............................
        // add v24.4S, v16.4S, v25.4S           // .*.............................
        // sub v10.4S, v16.4S, v25.4S           // ....*..........................
        // mul v2.4S, v10.4S, v2.4S             // .....*.........................
        // sqrdmulh v4.4S, v10.4S, v11.4S       // ....*..........................
        // mls v2.4S, v4.4S, v28.4S             // .....*.........................
        // str q24, [x8]                        // ...*...........................
        // str q2, [x8, #256]                   // ......*........................
        // ldp q0, q15, [x7, #32]               // ...*...........................
        // ldr q16, [x5, #16]                   // ....*..........................
        // ldr q27, [x5, #272]                  // ...*...........................
        // add v26.4S, v16.4S, v27.4S           // .....*.........................
        // sub v12.4S, v16.4S, v27.4S           // ....*..........................
        // mul v11.4S, v12.4S, v0.4S            // ......*........................
        // sqrdmulh v23.4S, v12.4S, v15.4S      // ......*........................
        // mls v11.4S, v23.4S, v28.4S           // .......*.......................
        // str q26, [x5, #16]                   // ......*........................
        // str q11, [x5, #272]                  // .........*.....................
        // ldr q22, [x8, #16]                   // .....*.........................
        // ldr q12, [x8, #272]                  // .......*.......................
        // add v26.4S, v22.4S, v12.4S           // .......*.......................
        // sub v27.4S, v22.4S, v12.4S           // .......*.......................
        // mul v10.4S, v27.4S, v0.4S            // ........*......................
        // sqrdmulh v22.4S, v27.4S, v15.4S      // ........*......................
        // mls v10.4S, v22.4S, v28.4S           // ........*......................
        // str q26, [x8, #16]                   // ........*......................
        // str q10, [x8, #272]                  // .........*.....................

        slothy_zone2_end:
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
    mov x9, #8
    mov x8, x4
.Lwntt_ntt_forward_64_group:
    adr x7, .Lwntt_ntt_forward_weights_64
    mov x10, #128
.Lwntt_ntt_forward_64_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone3_begin:
                                               // Instructions:    46
                                               // Expected cycles: 11
                                               // Expected IPC:    4.18
                                               //
                                               // ----- cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|----
        ldr q25, [x5, #128]                    // *............................. // @slothy:reads=["ntt_x5_128"]
        ldr q2, [x5]                           // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q13, [x8, #128]                    // *............................. // @slothy:reads=["ntt_x8_128"]
        ldp q3, q24, [x7, #0]                  // *.............................
        add v10.4S, v2.4S, v25.4S              // .*............................
        sub v14.4S, v2.4S, v25.4S              // .*............................
        srshr v16.4S, v10.4S, #25              // .*............................
        sqrdmulh v27.4S, v14.4S, v24.4S        // .*............................
        mul v2.4S, v14.4S, v3.4S               // ..*...........................
        mls v10.4S, v16.4S, v28.4S             // ..*...........................
        mls v2.4S, v27.4S, v28.4S              // ..*...........................
        ldr q27, [x8]                          // ..*........................... // @slothy:reads=["ntt_x8_0"]
        str q10, [x5]                          // ...*.......................... // @slothy:writes=["ntt_x5_0"]
        add v19.4S, v27.4S, v13.4S             // ...*..........................
        ldp q25, q1, [x7, #32]                 // ...*..........................
        sub v27.4S, v27.4S, v13.4S             // ...*..........................
        srshr v13.4S, v19.4S, #25              // ....*.........................
        str q2, [x5, #128]                     // ....*......................... // @slothy:writes=["ntt_x5_128"]
        ldr q21, [x5, #16]                     // ....*......................... // @slothy:reads=["ntt_x5_16"]
        ldr q26, [x5, #144]                    // ....*......................... // @slothy:reads=["ntt_x5_144"]
        sqrdmulh v4.4S, v27.4S, v24.4S         // .....*........................
        mls v19.4S, v13.4S, v28.4S             // .....*........................
        add v11.4S, v21.4S, v26.4S             // .....*........................
        mul v10.4S, v27.4S, v3.4S              // .....*........................
        mls v10.4S, v4.4S, v28.4S              // ......*.......................
        str q19, [x8]                          // ......*....................... // @slothy:writes=["ntt_x8_0"]
        sub v17.4S, v21.4S, v26.4S             // ......*.......................
        str q10, [x8, #128]                    // ......*....................... // @slothy:writes=["ntt_x8_128"]
        mul v2.4S, v17.4S, v25.4S              // .......*......................
        srshr v13.4S, v11.4S, #25              // .......*......................
        ldr q23, [x8, #16]                     // .......*...................... // @slothy:reads=["ntt_x8_16"]
        ldr q19, [x8, #144]                    // .......*...................... // @slothy:reads=["ntt_x8_144"]
        sqrdmulh v10.4S, v17.4S, v1.4S         // ........*.....................
        mls v11.4S, v13.4S, v28.4S             // ........*.....................
        sub v18.4S, v23.4S, v19.4S             // ........*.....................
        mul v4.4S, v18.4S, v25.4S              // ........*.....................
        mls v2.4S, v10.4S, v28.4S              // .........*....................
        add v10.4S, v23.4S, v19.4S             // .........*....................
        str q11, [x5, #16]                     // .........*.................... // @slothy:writes=["ntt_x5_16"]
        sqrdmulh v25.4S, v18.4S, v1.4S         // .........*....................
        srshr v14.4S, v10.4S, #25              // ..........*...................
        str q2, [x5, #144]                     // ..........*................... // @slothy:writes=["ntt_x5_144"]
        mls v4.4S, v25.4S, v28.4S              // ..........*...................
        mls v10.4S, v14.4S, v28.4S             // ..........*...................
        str q4, [x8, #144]                     // ...........*.................. // @slothy:writes=["ntt_x8_144"]
        str q10, [x8, #16]                     // ...........*.................. // @slothy:writes=["ntt_x8_16"]

                                                // ------ cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|-----
        // ldp q3, q24, [x7, #0]                // *..............................
        // ldr q2, [x5]                         // *..............................
        // ldr q25, [x5, #128]                  // *..............................
        // add v10.4S, v2.4S, v25.4S            // .*.............................
        // sub v14.4S, v2.4S, v25.4S            // .*.............................
        // mul v2.4S, v14.4S, v3.4S             // ..*............................
        // sqrdmulh v27.4S, v14.4S, v24.4S      // .*.............................
        // mls v2.4S, v27.4S, v28.4S            // ..*............................
        // srshr v16.4S, v10.4S, #25            // .*.............................
        // mls v10.4S, v16.4S, v28.4S           // ..*............................
        // str q10, [x5]                        // ...*...........................
        // str q2, [x5, #128]                   // ....*..........................
        // ldr q27, [x8]                        // ..*............................
        // ldr q13, [x8, #128]                  // *..............................
        // add v19.4S, v27.4S, v13.4S           // ...*...........................
        // sub v27.4S, v27.4S, v13.4S           // ...*...........................
        // mul v10.4S, v27.4S, v3.4S            // .....*.........................
        // sqrdmulh v4.4S, v27.4S, v24.4S       // .....*.........................
        // mls v10.4S, v4.4S, v28.4S            // ......*........................
        // srshr v13.4S, v19.4S, #25            // ....*..........................
        // mls v19.4S, v13.4S, v28.4S           // .....*.........................
        // str q19, [x8]                        // ......*........................
        // str q10, [x8, #128]                  // ......*........................
        // ldp q25, q1, [x7, #32]               // ...*...........................
        // ldr q21, [x5, #16]                   // ....*..........................
        // ldr q26, [x5, #144]                  // ....*..........................
        // add v11.4S, v21.4S, v26.4S           // .....*.........................
        // sub v17.4S, v21.4S, v26.4S           // ......*........................
        // mul v2.4S, v17.4S, v25.4S            // .......*.......................
        // sqrdmulh v10.4S, v17.4S, v1.4S       // ........*......................
        // mls v2.4S, v10.4S, v28.4S            // .........*.....................
        // srshr v13.4S, v11.4S, #25            // .......*.......................
        // mls v11.4S, v13.4S, v28.4S           // ........*......................
        // str q11, [x5, #16]                   // .........*.....................
        // str q2, [x5, #144]                   // ..........*....................
        // ldr q23, [x8, #16]                   // .......*.......................
        // ldr q19, [x8, #144]                  // .......*.......................
        // add v10.4S, v23.4S, v19.4S           // .........*.....................
        // sub v18.4S, v23.4S, v19.4S           // ........*......................
        // mul v4.4S, v18.4S, v25.4S            // ........*......................
        // sqrdmulh v25.4S, v18.4S, v1.4S       // .........*.....................
        // mls v4.4S, v25.4S, v28.4S            // ..........*....................
        // srshr v14.4S, v10.4S, #25            // ..........*....................
        // mls v10.4S, v14.4S, v28.4S           // ..........*....................
        // str q10, [x8, #16]                   // ...........*...................
        // str q4, [x8, #144]                   // ...........*...................

        slothy_zone3_end:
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
    mov x9, #16
    mov x8, x4
.Lwntt_ntt_forward_32_group:
    adr x7, .Lwntt_ntt_forward_weights_32
    mov x10, #64
.Lwntt_ntt_forward_32_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone4_begin:
                                               // Instructions:    38
                                               // Expected cycles: 9
                                               // Expected IPC:    4.22
                                               //
                                               // ----- cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|----
        ldr q4, [x5, #64]                      // *............................. // @slothy:reads=["ntt_x5_64"]
        ldr q19, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q16, [x8]                          // *............................. // @slothy:reads=["ntt_x8_0"]
        ldr q25, [x8, #64]                     // *............................. // @slothy:reads=["ntt_x8_64"]
        ldp q2, q11, [x7, #0]                  // .*............................
        sub v15.4S, v19.4S, v4.4S              // .*............................
        add v3.4S, v19.4S, v4.4S               // .*............................
        add v24.4S, v16.4S, v25.4S             // .*............................
        mul v10.4S, v15.4S, v2.4S              // ..*...........................
        str q3, [x5]                           // ..*........................... // @slothy:writes=["ntt_x5_0"]
        sqrdmulh v15.4S, v15.4S, v11.4S        // ..*...........................
        mls v10.4S, v15.4S, v28.4S             // ..*...........................
        str q24, [x8]                          // ...*.......................... // @slothy:writes=["ntt_x8_0"]
        ldp q0, q15, [x7, #32]                 // ...*..........................
        ldr q27, [x5, #80]                     // ...*.......................... // @slothy:reads=["ntt_x5_80"]
        str q10, [x5, #64]                     // ...*.......................... // @slothy:writes=["ntt_x5_64"]
        sub v10.4S, v16.4S, v25.4S             // ....*.........................
        ldr q16, [x5, #16]                     // ....*......................... // @slothy:reads=["ntt_x5_16"]
        sqrdmulh v4.4S, v10.4S, v11.4S         // ....*.........................
        mul v2.4S, v10.4S, v2.4S               // ....*.........................
        add v26.4S, v16.4S, v27.4S             // .....*........................
        sub v12.4S, v16.4S, v27.4S             // .....*........................
        mls v2.4S, v4.4S, v28.4S               // .....*........................
        sqrdmulh v23.4S, v12.4S, v15.4S        // .....*........................
        str q26, [x5, #16]                     // ......*....................... // @slothy:writes=["ntt_x5_16"]
        ldr q22, [x8, #16]                     // ......*....................... // @slothy:reads=["ntt_x8_16"]
        str q2, [x8, #64]                      // ......*....................... // @slothy:writes=["ntt_x8_64"]
        mul v11.4S, v12.4S, v0.4S              // ......*.......................
        ldr q12, [x8, #80]                     // .......*...................... // @slothy:reads=["ntt_x8_80"]
        mls v11.4S, v23.4S, v28.4S             // .......*......................
        sub v27.4S, v22.4S, v12.4S             // .......*......................
        add v26.4S, v22.4S, v12.4S             // .......*......................
        mul v10.4S, v27.4S, v0.4S              // ........*.....................
        str q11, [x5, #80]                     // ........*..................... // @slothy:writes=["ntt_x5_80"]
        sqrdmulh v22.4S, v27.4S, v15.4S        // ........*.....................
        str q26, [x8, #16]                     // ........*..................... // @slothy:writes=["ntt_x8_16"]
        mls v10.4S, v22.4S, v28.4S             // .........*....................
        str q10, [x8, #80]                     // .........*.................... // @slothy:writes=["ntt_x8_80"]

                                                // ------ cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|-----
        // ldp q2, q11, [x7, #0]                // .*.............................
        // ldr q19, [x5]                        // *..............................
        // ldr q4, [x5, #64]                    // *..............................
        // add v3.4S, v19.4S, v4.4S             // .*.............................
        // sub v15.4S, v19.4S, v4.4S            // .*.............................
        // mul v10.4S, v15.4S, v2.4S            // ..*............................
        // sqrdmulh v15.4S, v15.4S, v11.4S      // ..*............................
        // mls v10.4S, v15.4S, v28.4S           // ..*............................
        // str q3, [x5]                         // ..*............................
        // str q10, [x5, #64]                   // ...*...........................
        // ldr q16, [x8]                        // *..............................
        // ldr q25, [x8, #64]                   // *..............................
        // add v24.4S, v16.4S, v25.4S           // .*.............................
        // sub v10.4S, v16.4S, v25.4S           // ....*..........................
        // mul v2.4S, v10.4S, v2.4S             // ....*..........................
        // sqrdmulh v4.4S, v10.4S, v11.4S       // ....*..........................
        // mls v2.4S, v4.4S, v28.4S             // .....*.........................
        // str q24, [x8]                        // ...*...........................
        // str q2, [x8, #64]                    // ......*........................
        // ldp q0, q15, [x7, #32]               // ...*...........................
        // ldr q16, [x5, #16]                   // ....*..........................
        // ldr q27, [x5, #80]                   // ...*...........................
        // add v26.4S, v16.4S, v27.4S           // .....*.........................
        // sub v12.4S, v16.4S, v27.4S           // .....*.........................
        // mul v11.4S, v12.4S, v0.4S            // ......*........................
        // sqrdmulh v23.4S, v12.4S, v15.4S      // .....*.........................
        // mls v11.4S, v23.4S, v28.4S           // .......*.......................
        // str q26, [x5, #16]                   // ......*........................
        // str q11, [x5, #80]                   // ........*......................
        // ldr q22, [x8, #16]                   // ......*........................
        // ldr q12, [x8, #80]                   // .......*.......................
        // add v26.4S, v22.4S, v12.4S           // .......*.......................
        // sub v27.4S, v22.4S, v12.4S           // .......*.......................
        // mul v10.4S, v27.4S, v0.4S            // ........*......................
        // sqrdmulh v22.4S, v27.4S, v15.4S      // ........*......................
        // mls v10.4S, v22.4S, v28.4S           // .........*.....................
        // str q26, [x8, #16]                   // ........*......................
        // str q10, [x8, #80]                   // .........*.....................

        slothy_zone4_end:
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
    mov x9, #32
    mov x8, x4
.Lwntt_ntt_forward_16_group:
    adr x7, .Lwntt_ntt_forward_weights_16
    mov x10, #32
.Lwntt_ntt_forward_16_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone5_begin:
                                               // Instructions:    38
                                               // Expected cycles: 9
                                               // Expected IPC:    4.22
                                               //
                                               // ----- cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|----
        ldr q4, [x5, #32]                      // *............................. // @slothy:reads=["ntt_x5_32"]
        ldr q19, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q16, [x8]                          // *............................. // @slothy:reads=["ntt_x8_0"]
        ldr q25, [x8, #32]                     // *............................. // @slothy:reads=["ntt_x8_32"]
        ldp q2, q11, [x7, #0]                  // .*............................
        sub v15.4S, v19.4S, v4.4S              // .*............................
        add v3.4S, v19.4S, v4.4S               // .*............................
        add v24.4S, v16.4S, v25.4S             // .*............................
        mul v10.4S, v15.4S, v2.4S              // ..*...........................
        str q3, [x5]                           // ..*........................... // @slothy:writes=["ntt_x5_0"]
        sqrdmulh v15.4S, v15.4S, v11.4S        // ..*...........................
        mls v10.4S, v15.4S, v28.4S             // ..*...........................
        ldr q27, [x5, #48]                     // ...*.......................... // @slothy:reads=["ntt_x5_48"]
        str q24, [x8]                          // ...*.......................... // @slothy:writes=["ntt_x8_0"]
        ldp q0, q15, [x7, #32]                 // ...*..........................
        str q10, [x5, #32]                     // ...*.......................... // @slothy:writes=["ntt_x5_32"]
        sub v10.4S, v16.4S, v25.4S             // ....*.........................
        ldr q16, [x5, #16]                     // ....*......................... // @slothy:reads=["ntt_x5_16"]
        sqrdmulh v4.4S, v10.4S, v11.4S         // ....*.........................
        mul v2.4S, v10.4S, v2.4S               // ....*.........................
        add v26.4S, v16.4S, v27.4S             // .....*........................
        sub v12.4S, v16.4S, v27.4S             // .....*........................
        mls v2.4S, v4.4S, v28.4S               // .....*........................
        sqrdmulh v23.4S, v12.4S, v15.4S        // .....*........................
        str q26, [x5, #16]                     // ......*....................... // @slothy:writes=["ntt_x5_16"]
        ldr q22, [x8, #16]                     // ......*....................... // @slothy:reads=["ntt_x8_16"]
        str q2, [x8, #32]                      // ......*....................... // @slothy:writes=["ntt_x8_32"]
        mul v11.4S, v12.4S, v0.4S              // ......*.......................
        ldr q12, [x8, #48]                     // .......*...................... // @slothy:reads=["ntt_x8_48"]
        mls v11.4S, v23.4S, v28.4S             // .......*......................
        sub v27.4S, v22.4S, v12.4S             // .......*......................
        add v26.4S, v22.4S, v12.4S             // .......*......................
        sqrdmulh v22.4S, v27.4S, v15.4S        // ........*.....................
        str q11, [x5, #48]                     // ........*..................... // @slothy:writes=["ntt_x5_48"]
        mul v10.4S, v27.4S, v0.4S              // ........*.....................
        str q26, [x8, #16]                     // ........*..................... // @slothy:writes=["ntt_x8_16"]
        mls v10.4S, v22.4S, v28.4S             // .........*....................
        str q10, [x8, #48]                     // .........*.................... // @slothy:writes=["ntt_x8_48"]

                                                // ------ cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|-----
        // ldp q2, q11, [x7, #0]                // .*.............................
        // ldr q19, [x5]                        // *..............................
        // ldr q4, [x5, #32]                    // *..............................
        // add v3.4S, v19.4S, v4.4S             // .*.............................
        // sub v15.4S, v19.4S, v4.4S            // .*.............................
        // mul v10.4S, v15.4S, v2.4S            // ..*............................
        // sqrdmulh v15.4S, v15.4S, v11.4S      // ..*............................
        // mls v10.4S, v15.4S, v28.4S           // ..*............................
        // str q3, [x5]                         // ..*............................
        // str q10, [x5, #32]                   // ...*...........................
        // ldr q16, [x8]                        // *..............................
        // ldr q25, [x8, #32]                   // *..............................
        // add v24.4S, v16.4S, v25.4S           // .*.............................
        // sub v10.4S, v16.4S, v25.4S           // ....*..........................
        // mul v2.4S, v10.4S, v2.4S             // ....*..........................
        // sqrdmulh v4.4S, v10.4S, v11.4S       // ....*..........................
        // mls v2.4S, v4.4S, v28.4S             // .....*.........................
        // str q24, [x8]                        // ...*...........................
        // str q2, [x8, #32]                    // ......*........................
        // ldp q0, q15, [x7, #32]               // ...*...........................
        // ldr q16, [x5, #16]                   // ....*..........................
        // ldr q27, [x5, #48]                   // ...*...........................
        // add v26.4S, v16.4S, v27.4S           // .....*.........................
        // sub v12.4S, v16.4S, v27.4S           // .....*.........................
        // mul v11.4S, v12.4S, v0.4S            // ......*........................
        // sqrdmulh v23.4S, v12.4S, v15.4S      // .....*.........................
        // mls v11.4S, v23.4S, v28.4S           // .......*.......................
        // str q26, [x5, #16]                   // ......*........................
        // str q11, [x5, #48]                   // ........*......................
        // ldr q22, [x8, #16]                   // ......*........................
        // ldr q12, [x8, #48]                   // .......*.......................
        // add v26.4S, v22.4S, v12.4S           // .......*.......................
        // sub v27.4S, v22.4S, v12.4S           // .......*.......................
        // mul v10.4S, v27.4S, v0.4S            // ........*......................
        // sqrdmulh v22.4S, v27.4S, v15.4S      // ........*......................
        // mls v10.4S, v22.4S, v28.4S           // .........*.....................
        // str q26, [x8, #16]                   // ........*......................
        // str q10, [x8, #48]                   // .........*.....................

        slothy_zone5_end:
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
    mov x9, #64
    mov x8, x4
.Lwntt_ntt_forward_8_group:
    adr x7, .Lwntt_ntt_forward_weights_8
    mov x10, #16
.Lwntt_ntt_forward_8_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone6_begin:
                                               // Instructions:    23
                                               // Expected cycles: 5
                                               // Expected IPC:    4.60
                                               //
                                               // ----- cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|----
        ldr q4, [x5, #16]                      // *............................. // @slothy:reads=["ntt_x5_16"]
        ldr q19, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldp q2, q24, [x7, #0]                  // *.............................
        sub v25.4S, v19.4S, v4.4S              // *.............................
        add v10.4S, v19.4S, v4.4S              // .*............................
        sqrdmulh v3.4S, v25.4S, v24.4S         // .*............................
        mul v11.4S, v25.4S, v2.4S              // .*............................
        mls v11.4S, v3.4S, v28.4S              // .*............................
        srshr v16.4S, v10.4S, #25              // ..*...........................
        ldr q19, [x8]                          // ..*........................... // @slothy:reads=["ntt_x8_0"]
        mls v10.4S, v16.4S, v28.4S             // ..*...........................
        str q11, [x5, #16]                     // ..*........................... // @slothy:writes=["ntt_x5_16"]
        ldr q11, [x8, #16]                     // ...*.......................... // @slothy:reads=["ntt_x8_16"]
        str q10, [x5]                          // ...*.......................... // @slothy:writes=["ntt_x5_0"]
        add v10.4S, v19.4S, v11.4S             // ...*..........................
        sub v16.4S, v19.4S, v11.4S             // ...*..........................
        srshr v1.4S, v10.4S, #25               // ....*.........................
        sqrdmulh v24.4S, v16.4S, v24.4S        // ....*.........................
        mls v10.4S, v1.4S, v28.4S              // ....*.........................
        mul v19.4S, v16.4S, v2.4S              // ....*.........................
        mls v19.4S, v24.4S, v28.4S             // .....*........................
        str q10, [x8]                          // .....*........................ // @slothy:writes=["ntt_x8_0"]
        str q19, [x8, #16]                     // .....*........................ // @slothy:writes=["ntt_x8_16"]

                                                // ------ cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|-----
        // ldp q2, q24, [x7, #0]                // *..............................
        // ldr q19, [x5]                        // *..............................
        // ldr q4, [x5, #16]                    // *..............................
        // add v10.4S, v19.4S, v4.4S            // .*.............................
        // sub v25.4S, v19.4S, v4.4S            // *..............................
        // mul v11.4S, v25.4S, v2.4S            // .*.............................
        // sqrdmulh v3.4S, v25.4S, v24.4S       // .*.............................
        // mls v11.4S, v3.4S, v28.4S            // .*.............................
        // srshr v16.4S, v10.4S, #25            // ..*............................
        // mls v10.4S, v16.4S, v28.4S           // ..*............................
        // str q10, [x5]                        // ...*...........................
        // str q11, [x5, #16]                   // ..*............................
        // ldr q19, [x8]                        // ..*............................
        // ldr q11, [x8, #16]                   // ...*...........................
        // add v10.4S, v19.4S, v11.4S           // ...*...........................
        // sub v16.4S, v19.4S, v11.4S           // ...*...........................
        // mul v19.4S, v16.4S, v2.4S            // ....*..........................
        // sqrdmulh v24.4S, v16.4S, v24.4S      // ....*..........................
        // mls v19.4S, v24.4S, v28.4S           // .....*.........................
        // srshr v1.4S, v10.4S, #25             // ....*..........................
        // mls v10.4S, v1.4S, v28.4S            // ....*..........................
        // str q10, [x8]                        // .....*.........................
        // str q19, [x8, #16]                   // .....*.........................

        slothy_zone6_end:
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
        slothy_zone7_begin:
                                                          // Instructions:    58
                                                          // Expected cycles: 14
                                                          // Expected IPC:    4.14
                                                          //
                                                          // ----- cycle (expected) ------>
                                                          // 0                        25
                                                          // |------------------------|----
        ldp q7, q22, [x7, #0]                             // *.............................
        ld4 {v18.4S, v19.4S, v20.4S, v21.4S}, [x5]        // *............................. // @slothy:reads=["ntt_x5_0", "ntt_x5_16", "ntt_x5_32", "ntt_x5_48"]
        add v17.4S, v18.4S, v20.4S                        // *.............................
        sub v0.4S, v19.4S, v21.4S                         // *.............................
        add v5.4S, v19.4S, v21.4S                         // .*............................
        sub v6.4S, v18.4S, v20.4S                         // .*............................
        mul v18.4S, v0.4S, v7.S[1]                        // .*............................
        add v9.4S, v17.4S, v5.4S                          // .*............................
        sqrdmulh v0.4S, v0.4S, v22.S[1]                   // ..*...........................
        sub v12.4S, v17.4S, v5.4S                         // ..*...........................
        mls v18.4S, v0.4S, v28.4S                         // ..*...........................
        ld4 {v0.4S, v1.4S, v2.4S, v3.4S}, [x8]            // ..*........................... // @slothy:reads=["ntt_x8_0", "ntt_x8_16", "ntt_x8_32", "ntt_x8_48"]
        add v5.4S, v0.4S, v2.4S                           // ...*..........................
        sub v17.4S, v0.4S, v2.4S                          // ...*..........................
        add v23.4S, v6.4S, v18.4S                         // ...*..........................
        sub v0.4S, v1.4S, v3.4S                           // ...*..........................
        sub v21.4S, v6.4S, v18.4S                         // ....*.........................
        add v6.4S, v1.4S, v3.4S                           // ....*.........................
        mul v18.4S, v0.4S, v7.S[1]                        // ....*.........................
        sqrdmulh v0.4S, v0.4S, v22.S[1]                   // ....*.........................
        mls v18.4S, v0.4S, v28.4S                         // .....*........................
        add v0.4S, v5.4S, v6.4S                           // .....*........................
        sub v5.4S, v5.4S, v6.4S                           // .....*........................
        add v6.4S, v17.4S, v18.4S                         // .....*........................
        sub v22.4S, v17.4S, v18.4S                        // ......*.......................
        sqdmulh v18.4S, v9.4S, v0.4S                      // ......*.......................
        mul v0.4S, v0.4S, v29.4S                          // ......*.......................
        mul v0.4S, v0.4S, v9.4S                           // ......*.......................
        sqdmulh v0.4S, v0.4S, v28.4S                      // .......*......................
        shsub v17.4S, v18.4S, v0.4S                       // .......*......................
        mul v0.4S, v5.4S, v29.4S                          // .......*......................
        sqdmulh v18.4S, v12.4S, v5.4S                     // .......*......................
        mul v0.4S, v0.4S, v12.4S                          // ........*.....................
        sqdmulh v0.4S, v0.4S, v28.4S                      // ........*.....................
        shsub v5.4S, v18.4S, v0.4S                        // ........*.....................
        mul v0.4S, v6.4S, v29.4S                          // ........*.....................
        sqdmulh v18.4S, v23.4S, v6.4S                     // .........*....................
        mul v0.4S, v0.4S, v23.4S                          // .........*....................
        sqdmulh v0.4S, v0.4S, v28.4S                      // .........*....................
        shsub v6.4S, v18.4S, v0.4S                        // .........*....................
        mul v0.4S, v22.4S, v29.4S                         // ..........*...................
        sqdmulh v18.4S, v21.4S, v22.4S                    // ..........*...................
        add v22.4S, v17.4S, v5.4S                         // ..........*...................
        sub v17.4S, v17.4S, v5.4S                         // ..........*...................
        mul v0.4S, v0.4S, v21.4S                          // ...........*..................
        sqdmulh v0.4S, v0.4S, v28.4S                      // ...........*..................
        shsub v0.4S, v18.4S, v0.4S                        // ...........*..................
        add v5.4S, v6.4S, v0.4S                           // ...........*..................
        sub v6.4S, v6.4S, v0.4S                           // ............*.................
        ldp q18, q0, [x7, #32]                            // ............*.................
        sqrdmulh v0.4S, v6.4S, v0.S[1]                    // ............*.................
        mul v18.4S, v6.4S, v18.S[1]                       // ............*.................
        mls v18.4S, v0.4S, v28.4S                         // .............*................
        add v0.4S, v22.4S, v5.4S                          // .............*................
        sub v2.4S, v22.4S, v5.4S                          // .............*................
        add v1.4S, v17.4S, v18.4S                         // .............*................
        sub v3.4S, v17.4S, v18.4S                         // ..............*...............
        st4 {v0.4S, v1.4S, v2.4S, v3.4S}, [x5]            // ..............*............... // @slothy:writes=["ntt_x5_0", "ntt_x5_16", "ntt_x5_32", "ntt_x5_48"]

                                                           // ------ cycle (expected) ------>
                                                           // 0                        25
                                                           // |------------------------|-----
        // ld4 {v18.4S, v19.4S, v20.4S, v21.4S}, [x5]      // *..............................
        // add v17.4S, v18.4S, v20.4S                      // *..............................
        // add v5.4S, v19.4S, v21.4S                       // .*.............................
        // sub v6.4S, v18.4S, v20.4S                       // .*.............................
        // sub v0.4S, v19.4S, v21.4S                       // *..............................
        // ldp q7, q22, [x7, #0]                           // *..............................
        // mul v18.4S, v0.4S, v7.S[1]                      // .*.............................
        // sqrdmulh v0.4S, v0.4S, v22.S[1]                 // ..*............................
        // mls v18.4S, v0.4S, v28.4S                       // ..*............................
        // add v9.4S, v17.4S, v5.4S                        // .*.............................
        // sub v12.4S, v17.4S, v5.4S                       // ..*............................
        // add v23.4S, v6.4S, v18.4S                       // ...*...........................
        // sub v21.4S, v6.4S, v18.4S                       // ....*..........................
        // ld4 {v0.4S, v1.4S, v2.4S, v3.4S}, [x8]          // ..*............................
        // add v5.4S, v0.4S, v2.4S                         // ...*...........................
        // add v6.4S, v1.4S, v3.4S                         // ....*..........................
        // sub v17.4S, v0.4S, v2.4S                        // ...*...........................
        // sub v0.4S, v1.4S, v3.4S                         // ...*...........................
        // mul v18.4S, v0.4S, v7.S[1]                      // ....*..........................
        // sqrdmulh v0.4S, v0.4S, v22.S[1]                 // ....*..........................
        // mls v18.4S, v0.4S, v28.4S                       // .....*.........................
        // add v0.4S, v5.4S, v6.4S                         // .....*.........................
        // sub v5.4S, v5.4S, v6.4S                         // .....*.........................
        // add v6.4S, v17.4S, v18.4S                       // .....*.........................
        // sub v22.4S, v17.4S, v18.4S                      // ......*........................
        // sqdmulh v18.4S, v9.4S, v0.4S                    // ......*........................
        // mul v0.4S, v0.4S, v29.4S                        // ......*........................
        // mul v0.4S, v0.4S, v9.4S                         // ......*........................
        // sqdmulh v0.4S, v0.4S, v28.4S                    // .......*.......................
        // shsub v17.4S, v18.4S, v0.4S                     // .......*.......................
        // sqdmulh v18.4S, v12.4S, v5.4S                   // .......*.......................
        // mul v0.4S, v5.4S, v29.4S                        // .......*.......................
        // mul v0.4S, v0.4S, v12.4S                        // ........*......................
        // sqdmulh v0.4S, v0.4S, v28.4S                    // ........*......................
        // shsub v5.4S, v18.4S, v0.4S                      // ........*......................
        // sqdmulh v18.4S, v23.4S, v6.4S                   // .........*.....................
        // mul v0.4S, v6.4S, v29.4S                        // ........*......................
        // mul v0.4S, v0.4S, v23.4S                        // .........*.....................
        // sqdmulh v0.4S, v0.4S, v28.4S                    // .........*.....................
        // shsub v6.4S, v18.4S, v0.4S                      // .........*.....................
        // sqdmulh v18.4S, v21.4S, v22.4S                  // ..........*....................
        // mul v0.4S, v22.4S, v29.4S                       // ..........*....................
        // mul v0.4S, v0.4S, v21.4S                        // ...........*...................
        // sqdmulh v0.4S, v0.4S, v28.4S                    // ...........*...................
        // shsub v0.4S, v18.4S, v0.4S                      // ...........*...................
        // add v22.4S, v17.4S, v5.4S                       // ..........*....................
        // sub v17.4S, v17.4S, v5.4S                       // ..........*....................
        // add v5.4S, v6.4S, v0.4S                         // ...........*...................
        // sub v6.4S, v6.4S, v0.4S                         // ............*..................
        // ldp q18, q0, [x7, #32]                          // ............*..................
        // mul v18.4S, v6.4S, v18.S[1]                     // ............*..................
        // sqrdmulh v0.4S, v6.4S, v0.S[1]                  // ............*..................
        // mls v18.4S, v0.4S, v28.4S                       // .............*.................
        // add v0.4S, v22.4S, v5.4S                        // .............*.................
        // add v1.4S, v17.4S, v18.4S                       // .............*.................
        // sub v2.4S, v22.4S, v5.4S                        // .............*.................
        // sub v3.4S, v17.4S, v18.4S                       // ..............*................
        // st4 {v0.4S, v1.4S, v2.4S, v3.4S}, [x5]          // ..............*................

        slothy_zone7_end:
    add x5, x5, #64
    add x8, x8, #64
    subs x9, x9, #64
    b.ne .Lwntt_spectral_loop
    ret
.Lwntt_ntt_inverse_8:
    mov x5, x3
    mov x9, #64
.Lwntt_ntt_inverse_8_group:
    adr x7, .Lwntt_ntt_inverse_weights_8
    mov x10, #16
.Lwntt_ntt_inverse_8_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone8_begin:
                                               // Instructions:    10
                                               // Expected cycles: 2
                                               // Expected IPC:    5.00
                                               //
                                               // ----- cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|----
        ldp q10, q19, [x7, #0]                 // *.............................
        ldr q11, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q24, [x5, #16]                     // *............................. // @slothy:reads=["ntt_x5_16"]
        mul v10.4S, v24.4S, v10.4S             // *.............................
        sqrdmulh v24.4S, v24.4S, v19.4S        // .*............................
        mls v10.4S, v24.4S, v28.4S             // .*............................
        add v24.4S, v11.4S, v10.4S             // .*............................
        sub v10.4S, v11.4S, v10.4S             // .*............................
        str q24, [x5]                          // ..*........................... // @slothy:writes=["ntt_x5_0"]
        str q10, [x5, #16]                     // ..*........................... // @slothy:writes=["ntt_x5_16"]

                                                // ------ cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|-----
        // ldp q10, q19, [x7, #0]               // *..............................
        // ldr q11, [x5]                        // *..............................
        // ldr q24, [x5, #16]                   // *..............................
        // mul v10.4S, v24.4S, v10.4S           // *..............................
        // sqrdmulh v24.4S, v24.4S, v19.4S      // .*.............................
        // mls v10.4S, v24.4S, v28.4S           // .*.............................
        // add v24.4S, v11.4S, v10.4S           // .*.............................
        // sub v10.4S, v11.4S, v10.4S           // .*.............................
        // str q24, [x5]                        // ..*............................
        // str q10, [x5, #16]                   // ..*............................

        slothy_zone8_end:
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
    mov x9, #32
.Lwntt_ntt_inverse_16_group:
    adr x7, .Lwntt_ntt_inverse_weights_16
    mov x10, #32
.Lwntt_ntt_inverse_16_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone9_begin:
                                               // Instructions:    20
                                               // Expected cycles: 5
                                               // Expected IPC:    4.00
                                               //
                                               // ----- cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|----
        ldp q2, q11, [x7, #0]                  // *.............................
        ldr q24, [x5, #32]                     // *............................. // @slothy:reads=["ntt_x5_32"]
        ldr q19, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        sqrdmulh v11.4S, v24.4S, v11.4S        // *.............................
        mul v10.4S, v24.4S, v2.4S              // .*............................
        mls v10.4S, v11.4S, v28.4S             // .*............................
        add v2.4S, v19.4S, v10.4S              // .*............................
        sub v16.4S, v19.4S, v10.4S             // .*............................
        ldp q8, q15, [x7, #32]                 // ..*...........................
        ldr q11, [x5, #16]                     // ..*........................... // @slothy:reads=["ntt_x5_16"]
        ldr q19, [x5, #48]                     // ..*........................... // @slothy:reads=["ntt_x5_48"]
        str q2, [x5]                           // ..*........................... // @slothy:writes=["ntt_x5_0"]
        str q16, [x5, #32]                     // ...*.......................... // @slothy:writes=["ntt_x5_32"]
        mul v10.4S, v19.4S, v8.4S              // ...*..........................
        sqrdmulh v19.4S, v19.4S, v15.4S        // ...*..........................
        mls v10.4S, v19.4S, v28.4S             // ...*..........................
        add v15.4S, v11.4S, v10.4S             // ....*.........................
        sub v3.4S, v11.4S, v10.4S              // ....*.........................
        str q15, [x5, #16]                     // ....*......................... // @slothy:writes=["ntt_x5_16"]
        str q3, [x5, #48]                      // ....*......................... // @slothy:writes=["ntt_x5_48"]

                                                // ------ cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|-----
        // ldp q2, q11, [x7, #0]                // *..............................
        // ldr q19, [x5]                        // *..............................
        // ldr q24, [x5, #32]                   // *..............................
        // mul v10.4S, v24.4S, v2.4S            // .*.............................
        // sqrdmulh v11.4S, v24.4S, v11.4S      // *..............................
        // mls v10.4S, v11.4S, v28.4S           // .*.............................
        // add v2.4S, v19.4S, v10.4S            // .*.............................
        // sub v16.4S, v19.4S, v10.4S           // .*.............................
        // str q2, [x5]                         // ..*............................
        // str q16, [x5, #32]                   // ...*...........................
        // ldp q8, q15, [x7, #32]               // ..*............................
        // ldr q11, [x5, #16]                   // ..*............................
        // ldr q19, [x5, #48]                   // ..*............................
        // mul v10.4S, v19.4S, v8.4S            // ...*...........................
        // sqrdmulh v19.4S, v19.4S, v15.4S      // ...*...........................
        // mls v10.4S, v19.4S, v28.4S           // ...*...........................
        // add v15.4S, v11.4S, v10.4S           // ....*..........................
        // sub v3.4S, v11.4S, v10.4S            // ....*..........................
        // str q15, [x5, #16]                   // ....*..........................
        // str q3, [x5, #48]                    // ....*..........................

        slothy_zone9_end:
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
    mov x9, #16
.Lwntt_ntt_inverse_32_group:
    adr x7, .Lwntt_ntt_inverse_weights_32
    mov x10, #64
.Lwntt_ntt_inverse_32_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone10_begin:
                                               // Instructions:    20
                                               // Expected cycles: 5
                                               // Expected IPC:    4.00
                                               //
                                               // ----- cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|----
        ldr q19, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q24, [x5, #64]                     // *............................. // @slothy:reads=["ntt_x5_64"]
        ldp q2, q11, [x7, #0]                  // *.............................
        sqrdmulh v11.4S, v24.4S, v11.4S        // *.............................
        mul v10.4S, v24.4S, v2.4S              // .*............................
        mls v10.4S, v11.4S, v28.4S             // .*............................
        add v2.4S, v19.4S, v10.4S              // .*............................
        sub v16.4S, v19.4S, v10.4S             // .*............................
        ldp q8, q15, [x7, #32]                 // ..*...........................
        ldr q11, [x5, #16]                     // ..*........................... // @slothy:reads=["ntt_x5_16"]
        ldr q19, [x5, #80]                     // ..*........................... // @slothy:reads=["ntt_x5_80"]
        str q2, [x5]                           // ..*........................... // @slothy:writes=["ntt_x5_0"]
        str q16, [x5, #64]                     // ...*.......................... // @slothy:writes=["ntt_x5_64"]
        mul v10.4S, v19.4S, v8.4S              // ...*..........................
        sqrdmulh v19.4S, v19.4S, v15.4S        // ...*..........................
        mls v10.4S, v19.4S, v28.4S             // ...*..........................
        add v15.4S, v11.4S, v10.4S             // ....*.........................
        sub v3.4S, v11.4S, v10.4S              // ....*.........................
        str q15, [x5, #16]                     // ....*......................... // @slothy:writes=["ntt_x5_16"]
        str q3, [x5, #80]                      // ....*......................... // @slothy:writes=["ntt_x5_80"]

                                                // ------ cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|-----
        // ldp q2, q11, [x7, #0]                // *..............................
        // ldr q19, [x5]                        // *..............................
        // ldr q24, [x5, #64]                   // *..............................
        // mul v10.4S, v24.4S, v2.4S            // .*.............................
        // sqrdmulh v11.4S, v24.4S, v11.4S      // *..............................
        // mls v10.4S, v11.4S, v28.4S           // .*.............................
        // add v2.4S, v19.4S, v10.4S            // .*.............................
        // sub v16.4S, v19.4S, v10.4S           // .*.............................
        // str q2, [x5]                         // ..*............................
        // str q16, [x5, #64]                   // ...*...........................
        // ldp q8, q15, [x7, #32]               // ..*............................
        // ldr q11, [x5, #16]                   // ..*............................
        // ldr q19, [x5, #80]                   // ..*............................
        // mul v10.4S, v19.4S, v8.4S            // ...*...........................
        // sqrdmulh v19.4S, v19.4S, v15.4S      // ...*...........................
        // mls v10.4S, v19.4S, v28.4S           // ...*...........................
        // add v15.4S, v11.4S, v10.4S           // ....*..........................
        // sub v3.4S, v11.4S, v10.4S            // ....*..........................
        // str q15, [x5, #16]                   // ....*..........................
        // str q3, [x5, #80]                    // ....*..........................

        slothy_zone10_end:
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
    mov x9, #8
.Lwntt_ntt_inverse_64_group:
    adr x7, .Lwntt_ntt_inverse_weights_64
    mov x10, #128
.Lwntt_ntt_inverse_64_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone11_begin:
                                               // Instructions:    20
                                               // Expected cycles: 5
                                               // Expected IPC:    4.00
                                               //
                                               // ----- cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|----
        ldp q2, q19, [x7, #0]                  // *.............................
        ldr q3, [x5, #128]                     // *............................. // @slothy:reads=["ntt_x5_128"]
        ldr q24, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        sqrdmulh v25.4S, v3.4S, v19.4S         // *.............................
        mul v10.4S, v3.4S, v2.4S               // .*............................
        mls v10.4S, v25.4S, v28.4S             // .*............................
        add v4.4S, v24.4S, v10.4S              // .*............................
        sub v16.4S, v24.4S, v10.4S             // .*............................
        ldp q20, q15, [x7, #32]                // ..*...........................
        ldr q1, [x5, #16]                      // ..*........................... // @slothy:reads=["ntt_x5_16"]
        ldr q14, [x5, #144]                    // ..*........................... // @slothy:reads=["ntt_x5_144"]
        str q4, [x5]                           // ..*........................... // @slothy:writes=["ntt_x5_0"]
        str q16, [x5, #128]                    // ...*.......................... // @slothy:writes=["ntt_x5_128"]
        sqrdmulh v27.4S, v14.4S, v15.4S        // ...*..........................
        mul v11.4S, v14.4S, v20.4S             // ...*..........................
        mls v11.4S, v27.4S, v28.4S             // ...*..........................
        add v8.4S, v1.4S, v11.4S               // ....*.........................
        sub v26.4S, v1.4S, v11.4S              // ....*.........................
        str q8, [x5, #16]                      // ....*......................... // @slothy:writes=["ntt_x5_16"]
        str q26, [x5, #144]                    // ....*......................... // @slothy:writes=["ntt_x5_144"]

                                                // ------ cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|-----
        // ldp q2, q19, [x7, #0]                // *..............................
        // ldr q24, [x5]                        // *..............................
        // ldr q3, [x5, #128]                   // *..............................
        // mul v10.4S, v3.4S, v2.4S             // .*.............................
        // sqrdmulh v25.4S, v3.4S, v19.4S       // *..............................
        // mls v10.4S, v25.4S, v28.4S           // .*.............................
        // add v4.4S, v24.4S, v10.4S            // .*.............................
        // sub v16.4S, v24.4S, v10.4S           // .*.............................
        // str q4, [x5]                         // ..*............................
        // str q16, [x5, #128]                  // ...*...........................
        // ldp q20, q15, [x7, #32]              // ..*............................
        // ldr q1, [x5, #16]                    // ..*............................
        // ldr q14, [x5, #144]                  // ..*............................
        // mul v11.4S, v14.4S, v20.4S           // ...*...........................
        // sqrdmulh v27.4S, v14.4S, v15.4S      // ...*...........................
        // mls v11.4S, v27.4S, v28.4S           // ...*...........................
        // add v8.4S, v1.4S, v11.4S             // ....*..........................
        // sub v26.4S, v1.4S, v11.4S            // ....*..........................
        // str q8, [x5, #16]                    // ....*..........................
        // str q26, [x5, #144]                  // ....*..........................

        slothy_zone11_end:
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
    mov x9, #4
.Lwntt_ntt_inverse_128_group:
    adr x7, .Lwntt_ntt_inverse_weights_128
    mov x10, #256
.Lwntt_ntt_inverse_128_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone12_begin:
                                               // Instructions:    20
                                               // Expected cycles: 5
                                               // Expected IPC:    4.00
                                               //
                                               // ----- cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|----
        ldp q2, q11, [x7, #0]                  // *.............................
        ldr q24, [x5, #256]                    // *............................. // @slothy:reads=["ntt_x5_256"]
        ldr q19, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        sqrdmulh v11.4S, v24.4S, v11.4S        // *.............................
        mul v10.4S, v24.4S, v2.4S              // .*............................
        mls v10.4S, v11.4S, v28.4S             // .*............................
        add v2.4S, v19.4S, v10.4S              // .*............................
        sub v16.4S, v19.4S, v10.4S             // .*............................
        ldp q8, q15, [x7, #32]                 // ..*...........................
        ldr q11, [x5, #16]                     // ..*........................... // @slothy:reads=["ntt_x5_16"]
        ldr q19, [x5, #272]                    // ..*........................... // @slothy:reads=["ntt_x5_272"]
        str q2, [x5]                           // ..*........................... // @slothy:writes=["ntt_x5_0"]
        str q16, [x5, #256]                    // ...*.......................... // @slothy:writes=["ntt_x5_256"]
        mul v10.4S, v19.4S, v8.4S              // ...*..........................
        sqrdmulh v19.4S, v19.4S, v15.4S        // ...*..........................
        mls v10.4S, v19.4S, v28.4S             // ...*..........................
        add v15.4S, v11.4S, v10.4S             // ....*.........................
        sub v3.4S, v11.4S, v10.4S              // ....*.........................
        str q15, [x5, #16]                     // ....*......................... // @slothy:writes=["ntt_x5_16"]
        str q3, [x5, #272]                     // ....*......................... // @slothy:writes=["ntt_x5_272"]

                                                // ------ cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|-----
        // ldp q2, q11, [x7, #0]                // *..............................
        // ldr q19, [x5]                        // *..............................
        // ldr q24, [x5, #256]                  // *..............................
        // mul v10.4S, v24.4S, v2.4S            // .*.............................
        // sqrdmulh v11.4S, v24.4S, v11.4S      // *..............................
        // mls v10.4S, v11.4S, v28.4S           // .*.............................
        // add v2.4S, v19.4S, v10.4S            // .*.............................
        // sub v16.4S, v19.4S, v10.4S           // .*.............................
        // str q2, [x5]                         // ..*............................
        // str q16, [x5, #256]                  // ...*...........................
        // ldp q8, q15, [x7, #32]               // ..*............................
        // ldr q11, [x5, #16]                   // ..*............................
        // ldr q19, [x5, #272]                  // ..*............................
        // mul v10.4S, v19.4S, v8.4S            // ...*...........................
        // sqrdmulh v19.4S, v19.4S, v15.4S      // ...*...........................
        // mls v10.4S, v19.4S, v28.4S           // ...*...........................
        // add v15.4S, v11.4S, v10.4S           // ....*..........................
        // sub v3.4S, v11.4S, v10.4S            // ....*..........................
        // str q15, [x5, #16]                   // ....*..........................
        // str q3, [x5, #272]                   // ....*..........................

        slothy_zone12_end:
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
    mov x9, #2
.Lwntt_ntt_inverse_256_group:
    adr x7, .Lwntt_ntt_inverse_weights_256
    mov x10, #512
.Lwntt_ntt_inverse_256_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone13_begin:
                                               // Instructions:    20
                                               // Expected cycles: 5
                                               // Expected IPC:    4.00
                                               //
                                               // ----- cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|----
        ldp q2, q11, [x7, #0]                  // *.............................
        ldr q19, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q24, [x5, #512]                    // *............................. // @slothy:reads=["ntt_x5_512"]
        sqrdmulh v11.4S, v24.4S, v11.4S        // *.............................
        mul v10.4S, v24.4S, v2.4S              // .*............................
        mls v10.4S, v11.4S, v28.4S             // .*............................
        add v2.4S, v19.4S, v10.4S              // .*............................
        sub v16.4S, v19.4S, v10.4S             // .*............................
        ldp q8, q15, [x7, #32]                 // ..*...........................
        ldr q11, [x5, #16]                     // ..*........................... // @slothy:reads=["ntt_x5_16"]
        ldr q19, [x5, #528]                    // ..*........................... // @slothy:reads=["ntt_x5_528"]
        str q2, [x5]                           // ..*........................... // @slothy:writes=["ntt_x5_0"]
        str q16, [x5, #512]                    // ...*.......................... // @slothy:writes=["ntt_x5_512"]
        mul v10.4S, v19.4S, v8.4S              // ...*..........................
        sqrdmulh v19.4S, v19.4S, v15.4S        // ...*..........................
        mls v10.4S, v19.4S, v28.4S             // ...*..........................
        add v15.4S, v11.4S, v10.4S             // ....*.........................
        sub v3.4S, v11.4S, v10.4S              // ....*.........................
        str q15, [x5, #16]                     // ....*......................... // @slothy:writes=["ntt_x5_16"]
        str q3, [x5, #528]                     // ....*......................... // @slothy:writes=["ntt_x5_528"]

                                                // ------ cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|-----
        // ldp q2, q11, [x7, #0]                // *..............................
        // ldr q19, [x5]                        // *..............................
        // ldr q24, [x5, #512]                  // *..............................
        // mul v10.4S, v24.4S, v2.4S            // .*.............................
        // sqrdmulh v11.4S, v24.4S, v11.4S      // *..............................
        // mls v10.4S, v11.4S, v28.4S           // .*.............................
        // add v2.4S, v19.4S, v10.4S            // .*.............................
        // sub v16.4S, v19.4S, v10.4S           // .*.............................
        // str q2, [x5]                         // ..*............................
        // str q16, [x5, #512]                  // ...*...........................
        // ldp q8, q15, [x7, #32]               // ..*............................
        // ldr q11, [x5, #16]                   // ..*............................
        // ldr q19, [x5, #528]                  // ..*............................
        // mul v10.4S, v19.4S, v8.4S            // ...*...........................
        // sqrdmulh v19.4S, v19.4S, v15.4S      // ...*...........................
        // mls v10.4S, v19.4S, v28.4S           // ...*...........................
        // add v15.4S, v11.4S, v10.4S           // ....*..........................
        // sub v3.4S, v11.4S, v10.4S            // ....*..........................
        // str q15, [x5, #16]                   // ....*..........................
        // str q3, [x5, #528]                   // ....*..........................

        slothy_zone13_end:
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
    mov x9, #1
.Lwntt_ntt_inverse_512_group:
    adr x7, .Lwntt_ntt_inverse_weights_512
    mov x10, #1024
.Lwntt_ntt_inverse_512_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone14_begin:
                                               // Instructions:    26
                                               // Expected cycles: 6
                                               // Expected IPC:    4.33
                                               //
                                               // ----- cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|----
        ldr q24, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q4, [x5, #1024]                    // *............................. // @slothy:reads=["ntt_x5_1024"]
        ldp q19, q25, [x7, #0]                 // *.............................
        mul v10.4S, v24.4S, v30.4S             // *.............................
        sqrdmulh v16.4S, v24.4S, v31.4S        // .*............................
        sqrdmulh v25.4S, v4.4S, v25.4S         // .*............................
        mul v11.4S, v4.4S, v19.4S              // .*............................
        mls v10.4S, v16.4S, v28.4S             // .*............................
        mls v11.4S, v25.4S, v28.4S             // ..*...........................
        ldp q12, q24, [x7, #32]                // ..*...........................
        ldr q15, [x5, #1040]                   // ..*........................... // @slothy:reads=["ntt_x5_1040"]
        ldr q19, [x5, #16]                     // ..*........................... // @slothy:reads=["ntt_x5_16"]
        add v25.4S, v10.4S, v11.4S             // ...*..........................
        sub v16.4S, v10.4S, v11.4S             // ...*..........................
        str q25, [x5]                          // ...*.......................... // @slothy:writes=["ntt_x5_0"]
        str q16, [x5, #1024]                   // ...*.......................... // @slothy:writes=["ntt_x5_1024"]
        mul v11.4S, v15.4S, v12.4S             // ....*.........................
        sqrdmulh v16.4S, v15.4S, v24.4S        // ....*.........................
        sqrdmulh v3.4S, v19.4S, v31.4S         // ....*.........................
        mul v10.4S, v19.4S, v30.4S             // ....*.........................
        mls v11.4S, v16.4S, v28.4S             // .....*........................
        mls v10.4S, v3.4S, v28.4S              // .....*........................
        add v2.4S, v10.4S, v11.4S              // .....*........................
        sub v19.4S, v10.4S, v11.4S             // .....*........................
        str q2, [x5, #16]                      // ......*....................... // @slothy:writes=["ntt_x5_16"]
        str q19, [x5, #1040]                   // ......*....................... // @slothy:writes=["ntt_x5_1040"]

                                                // ------ cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|-----
        // ldp q19, q25, [x7, #0]               // *..............................
        // ldr q24, [x5]                        // *..............................
        // ldr q4, [x5, #1024]                  // *..............................
        // mul v10.4S, v24.4S, v30.4S           // *..............................
        // sqrdmulh v16.4S, v24.4S, v31.4S      // .*.............................
        // mls v10.4S, v16.4S, v28.4S           // .*.............................
        // mul v11.4S, v4.4S, v19.4S            // .*.............................
        // sqrdmulh v25.4S, v4.4S, v25.4S       // .*.............................
        // mls v11.4S, v25.4S, v28.4S           // ..*............................
        // add v25.4S, v10.4S, v11.4S           // ...*...........................
        // sub v16.4S, v10.4S, v11.4S           // ...*...........................
        // str q25, [x5]                        // ...*...........................
        // str q16, [x5, #1024]                 // ...*...........................
        // ldp q12, q24, [x7, #32]              // ..*............................
        // ldr q19, [x5, #16]                   // ..*............................
        // ldr q15, [x5, #1040]                 // ..*............................
        // mul v10.4S, v19.4S, v30.4S           // ....*..........................
        // sqrdmulh v3.4S, v19.4S, v31.4S       // ....*..........................
        // mls v10.4S, v3.4S, v28.4S            // .....*.........................
        // mul v11.4S, v15.4S, v12.4S           // ....*..........................
        // sqrdmulh v16.4S, v15.4S, v24.4S      // ....*..........................
        // mls v11.4S, v16.4S, v28.4S           // .....*.........................
        // add v2.4S, v10.4S, v11.4S            // .....*.........................
        // sub v19.4S, v10.4S, v11.4S           // .....*.........................
        // str q2, [x5, #16]                    // ......*........................
        // str q19, [x5, #1040]                 // ......*........................

        slothy_zone14_end:
    add x5, x5, #32
    add x7, x7, #64
    subs x10, x10, #32
    b.ne .Lwntt_ntt_inverse_512_loop
    add x5, x5, #1024
    subs x9, x9, #1
    b.ne .Lwntt_ntt_inverse_512_group
    ret
.Lwntt_lift:
    mov x5, x3
    mov x6, x13
    mov x7, x0
    mov x9, #64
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
    mov x9, #64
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
    add sp, sp, #3, lsl #12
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
.size mul8192, .-mul8192

.section .rodata
.p2align 4
.Lwntt_constants:
    .word 33550337, 33550337, 33550337, 33550337
    .word 4278194177, 4278194177, 4278194177, 4278194177
    .word 8388608, 8388608, 8388608, 8388608
    .word 536936440, 536936440, 536936440, 536936440
.Lwntt_lift_constants:
    .quad 0x3f70000000000000, 0x3f70000000000000
    .quad 0x3e60007ffbff9fff, 0x3e60007ffbff9fff
.Lwntt_twist_weights:
    .quad 0x3ff0000000000000, 0x3fefffd8858e8a92, 0x0000000000000000, 0x3f7921f0fe670071
    .quad 0x3fefff62169b92db, 0x3feffe9cb44b51a1, 0x3f8921d1fcdec784, 0x3f92d936bbe30efd
    .quad 0x3feffd886084cd0d, 0x3feffc251df1d3f8, 0x3f992155f7a3667e, 0x3f9f693731d1cf01
    .quad 0x3feffa72effef75d, 0x3feff871dadb81df, 0x3fa2d865759455cd, 0x3fa5fc00d290cd43
    .quad 0x3feff621e3796d7e, 0x3feff3830f8d575c, 0x3fa91f65f10dd814, 0x3fac428d12c0d7e3
    .quad 0x3feff095658e71ad, 0x3fefed58ecb673c4, 0x3faf656e79f820e0, 0x3fb1440134d709b3
    .quad 0x3fefe9cdad01883a, 0x3fefe5f3af2e3940, 0x3fb2d52092ce19f6, 0x3fb4661179272096
    .quad 0x3fefe1cafcbd5b09, 0x3fefdd539ff1f456, 0x3fb5f6d00a9aa419, 0x3fb787586a5d5b21
    .quad 0x3fefd88da3d12526, 0x3fefd37914220b84, 0x3fb917a6bc29b42c, 0x3fbaa7b724495c03
    .quad 0x3fefce15fd6da67b, 0x3fefc8646cfeb721, 0x3fbc3785c79ec2d5, 0x3fbdc70ecbae9fc9
    .quad 0x3fefc26470e19fd3, 0x3fefbc1617e44186, 0x3fbf564e56a9730e, 0x3fc072a047ba831d
    .quad 0x3fefb5797195d741, 0x3fefae8e8e46cfbb, 0x3fc139f0cedaf577, 0x3fc20116d4ec7bcf
    .quad 0x3fefa7557f08a517, 0x3fef9fce55adb2c8, 0x3fc2c8106e8e613a, 0x3fc38edbb0cd8d14
    .quad 0x3fef97f924c9099b, 0x3fef8fd5ffae41db, 0x3fc45576b1293e5a, 0x3fc51bdf8597c5f2
    .quad 0x3fef8764fa714ba9, 0x3fef7ea629e63d6e, 0x3fc5e214448b3fc6, 0x3fc6a81304f64ab2
    .quad 0x3fef7599a3a12077, 0x3fef6c3f7df5bbb7, 0x3fc76dd9de50bf31, 0x3fc83366e89c64c6
    .quad 0x3fef6297cff75cb0, 0x3fef58a2b1789e84, 0x3fc8f8b83c69a60b, 0x3fc9bdcbf2dc4366
    .quad 0x3fef4e603b0b2f2d, 0x3fef43d085ff92dd, 0x3fca82a025b00451, 0x3fcb4732ef3d6722
    .quad 0x3fef38f3ac64e589, 0x3fef2dc9c9089a9d, 0x3fcc0b826a7e4f63, 0x3fcccf8cb312b286
    .quad 0x3fef2252f7763ada, 0x3fef168f53f7205d, 0x3fcd934fe5454311, 0x3fce56ca1e101a1b
    .quad 0x3fef0a7efb9230d7, 0x3feefe220c0b95ec, 0x3fcf19f97b215f1b, 0x3fcfdcdc1adfedf9
    .quad 0x3feef178a3e473c2, 0x3feee482e25a9dbc, 0x3fd04fb80e37fdae, 0x3fd0b0d9cfdbdb90
    .quad 0x3feed740e7684963, 0x3feec9b2d3c3bf84, 0x3fd111d262b1f677, 0x3fd172a0d7765177
    .quad 0x3feebbd8c8df0b74, 0x3feeadb2e8e7a88e, 0x3fd1d3443f4cdb3e, 0x3fd233bbabc3bb71
    .quad 0x3fee9f4156c62dda, 0x3fee9084361df7f2, 0x3fd294062ed59f06, 0x3fd2f422daec0387
    .quad 0x3fee817bab4cd10d, 0x3fee7227db6a9744, 0x3fd35410c2e18152, 0x3fd3b3cefa0414b7
    .quad 0x3fee6288ec48e112, 0x3fee529f04729ffc, 0x3fd4135c94176601, 0x3fd472b8a5571054
    .quad 0x3fee426a4b2bc17e, 0x3fee31eae870ce25, 0x3fd4d1e24278e76a, 0x3fd530d880af3c24
    .quad 0x3fee212104f686e5, 0x3fee100cca2980ac, 0x3fd58f9a75ab1fdd, 0x3fd5ee27379ea693
    .quad 0x3fedfeae622dbe2b, 0x3feded05f7de47da, 0x3fd64c7ddd3f27c6, 0x3fd6aa9d7dc77e17
    .quad 0x3feddb13b6ccc23c, 0x3fedc8d7cb410260, 0x3fd7088530fa459f, 0x3fd766340f2418f6
    .quad 0x3fedb6526238a09b, 0x3feda383a9668988, 0x3fd7c3a9311dcce7, 0x3fd820e3b04eaac4
    .quad 0x3fed906bcf328d46, 0x3fed7d0b02b8ecf9, 0x3fd87de2a6aea963, 0x3fd8daa52ec8a4b0
    .quad 0x3fed696173c9e68b, 0x3fed556f52e93eb1, 0x3fd9372a63bc93d7, 0x3fd993716141bdff
    .quad 0x3fed4134d14dc93a, 0x3fed2cb220e0ef9f, 0x3fd9ef7943a8ed8a, 0x3fda4b4127dea1e5
    .quad 0x3fed17e7743e35dc, 0x3fed02d4feb2bd92, 0x3fdaa6c82b6d3fca, 0x3fdb020d6c7f4009
    .quad 0x3feced7af43cc773, 0x3fecd7d9898b32f6, 0x3fdb5d1009e15cc0, 0x3fdbb7cf2304bd01
    .quad 0x3fecc1f0f3fcfc5c, 0x3fecabc169a0b900, 0x3fdc1249d8011ee7, 0x3fdc6c7f4997000b
    .quad 0x3fec954b213411f5, 0x3fec7e8e52233cf3, 0x3fdcc66e9931c45e, 0x3fdd2016e8e9db5b
    .quad 0x3fec678b3488739b, 0x3fec5042012b6907, 0x3fdd79775b86e389, 0x3fddd28f1481cc58
    .quad 0x3fec38b2f180bdb1, 0x3fec20de3fa971b0, 0x3fde2b5d3806f63b, 0x3fde83e0eaf85114
    .quad 0x3fec08c426725549, 0x3febf064e15377dd, 0x3fdedc1952ef78d6, 0x3fdf3405963fd067
    .quad 0x3febd7c0ac6f952a, 0x3febbed7c49380ea, 0x3fdf8ba4dbf89aba, 0x3fdfe2f64be71210
    .quad 0x3feba5aa673590d2, 0x3feb8c38d27504e9, 0x3fe01cfc874c3eb7, 0x3fe0485626ae221a
    .quad 0x3feb728345196e3e, 0x3feb5889fe921405, 0x3fe073879922ffee, 0x3fe09e907417c5e1
    .quad 0x3feb3e4d3ef55712, 0x3feb23cd470013b4, 0x3fe0c9704d5d898f, 0x3fe0f426bb2a8e7e
    .quad 0x3feb090a58150200, 0x3feaee04b43c1474, 0x3fe11eb3541b4b23, 0x3fe14915af336ceb
    .quad 0x3fead2bc9e21d511, 0x3feab7325916c0d4, 0x3fe1734d63dedb49, 0x3fe19d5a09f2b9b8
    .quad 0x3fea9b66290ea1a3, 0x3fea7f58529fe69d, 0x3fe1c73b39ae68c8, 0x3fe1f0f08bbc861b
    .quad 0x3fea63091b02fae2, 0x3fea4678c8119ac8, 0x3fe21a799933eb59, 0x3fe243d5fb98ac1f
    .quad 0x3fea29a7a0462782, 0x3fea0c95eabaf937, 0x3fe26d054cdd12df, 0x3fe2960727629ca8
    .quad 0x3fe9ef43ef29af94, 0x3fe9d1b1f5ea80d5, 0x3fe2bedb25faf3ea, 0x3fe2e780e3e8ea17
    .quad 0x3fe9b3e047f38741, 0x3fe995cf2ed80d22, 0x3fe30ff7fce17035, 0x3fe338400d0c8e57
    .quad 0x3fe9777ef4c7d742, 0x3fe958efe48e6dd7, 0x3fe36058b10659f3, 0x3fe3884185dfeb22
    .quad 0x3fe93a22499263fb, 0x3fe91b166fd49da2, 0x3fe3affa292050b9, 0x3fe3d78238c58344
    .quad 0x3fe8fbcca3ef940d, 0x3fe8dc45331698cc, 0x3fe3fed9534556d4, 0x3fe425ff178e6bb1
    .quad 0x3fe8bc806b151741, 0x3fe89c7e9a4dd4aa, 0x3fe44cf325091dd6, 0x3fe473b51b987347
    .quad 0x3fe87c400fba2ebf, 0x3fe85bc51ae958cc, 0x3fe49a449b9b0939, 0x3fe4c0a145ec0004
    .quad 0x3fe83b0e0bff976e, 0x3fe81a1b33b57acc, 0x3fe4e6cabbe3e5e9, 0x3fe50cc09f59a09b
    .quad 0x3fe7f8ece3571771, 0x3fe7d7836cc33db2, 0x3fe5328292a35596, 0x3fe5581038975137
    .quad 0x3fe7b5df226aafaf, 0x3fe79400574f55e5, 0x3fe57d69348ceca0, 0x3fe5a28d2a5d7250
    .quad 0x3fe771e75f037261, 0x3fe74f948da8d28d, 0x3fe5c77bbe65018c, 0x3fe5ec3495837074
    .quad 0x3fe72d0837efff96, 0x3fe70a42b3176d7a, 0x3fe610b7551d2cdf, 0x3fe63503a31c1be9
    .quad 0x3fe6e74454eaa8af, 0x3fe6c40d73c18275, 0x3fe6591925f0783d, 0x3fe67cf78491af10
    .quad 0x3fe6a09e667f3bcd, 0x3fe67cf78491af10, 0x3fe6a09e667f3bcd, 0x3fe6c40d73c18275
    .quad 0x3fe6591925f0783d, 0x3fe63503a31c1be9, 0x3fe6e74454eaa8af, 0x3fe70a42b3176d7a
    .quad 0x3fe610b7551d2cdf, 0x3fe5ec3495837074, 0x3fe72d0837efff96, 0x3fe74f948da8d28d
    .quad 0x3fe5c77bbe65018c, 0x3fe5a28d2a5d7250, 0x3fe771e75f037261, 0x3fe79400574f55e5
    .quad 0x3fe57d69348ceca0, 0x3fe5581038975137, 0x3fe7b5df226aafaf, 0x3fe7d7836cc33db2
    .quad 0x3fe5328292a35596, 0x3fe50cc09f59a09b, 0x3fe7f8ece3571771, 0x3fe81a1b33b57acc
    .quad 0x3fe4e6cabbe3e5e9, 0x3fe4c0a145ec0004, 0x3fe83b0e0bff976e, 0x3fe85bc51ae958cc
    .quad 0x3fe49a449b9b0939, 0x3fe473b51b987347, 0x3fe87c400fba2ebf, 0x3fe89c7e9a4dd4aa
    .quad 0x3fe44cf325091dd6, 0x3fe425ff178e6bb1, 0x3fe8bc806b151741, 0x3fe8dc45331698cc
    .quad 0x3fe3fed9534556d4, 0x3fe3d78238c58344, 0x3fe8fbcca3ef940d, 0x3fe91b166fd49da2
    .quad 0x3fe3affa292050b9, 0x3fe3884185dfeb22, 0x3fe93a22499263fb, 0x3fe958efe48e6dd7
    .quad 0x3fe36058b10659f3, 0x3fe338400d0c8e57, 0x3fe9777ef4c7d742, 0x3fe995cf2ed80d22
    .quad 0x3fe30ff7fce17035, 0x3fe2e780e3e8ea17, 0x3fe9b3e047f38741, 0x3fe9d1b1f5ea80d5
    .quad 0x3fe2bedb25faf3ea, 0x3fe2960727629ca8, 0x3fe9ef43ef29af94, 0x3fea0c95eabaf937
    .quad 0x3fe26d054cdd12df, 0x3fe243d5fb98ac1f, 0x3fea29a7a0462782, 0x3fea4678c8119ac8
    .quad 0x3fe21a799933eb59, 0x3fe1f0f08bbc861b, 0x3fea63091b02fae2, 0x3fea7f58529fe69d
    .quad 0x3fe1c73b39ae68c8, 0x3fe19d5a09f2b9b8, 0x3fea9b66290ea1a3, 0x3feab7325916c0d4
    .quad 0x3fe1734d63dedb49, 0x3fe14915af336ceb, 0x3fead2bc9e21d511, 0x3feaee04b43c1474
    .quad 0x3fe11eb3541b4b23, 0x3fe0f426bb2a8e7e, 0x3feb090a58150200, 0x3feb23cd470013b4
    .quad 0x3fe0c9704d5d898f, 0x3fe09e907417c5e1, 0x3feb3e4d3ef55712, 0x3feb5889fe921405
    .quad 0x3fe073879922ffee, 0x3fe0485626ae221a, 0x3feb728345196e3e, 0x3feb8c38d27504e9
    .quad 0x3fe01cfc874c3eb7, 0x3fdfe2f64be71210, 0x3feba5aa673590d2, 0x3febbed7c49380ea
    .quad 0x3fdf8ba4dbf89aba, 0x3fdf3405963fd067, 0x3febd7c0ac6f952a, 0x3febf064e15377dd
    .quad 0x3fdedc1952ef78d6, 0x3fde83e0eaf85114, 0x3fec08c426725549, 0x3fec20de3fa971b0
    .quad 0x3fde2b5d3806f63b, 0x3fddd28f1481cc58, 0x3fec38b2f180bdb1, 0x3fec5042012b6907
    .quad 0x3fdd79775b86e389, 0x3fdd2016e8e9db5b, 0x3fec678b3488739b, 0x3fec7e8e52233cf3
    .quad 0x3fdcc66e9931c45e, 0x3fdc6c7f4997000b, 0x3fec954b213411f5, 0x3fecabc169a0b900
    .quad 0x3fdc1249d8011ee7, 0x3fdbb7cf2304bd01, 0x3fecc1f0f3fcfc5c, 0x3fecd7d9898b32f6
    .quad 0x3fdb5d1009e15cc0, 0x3fdb020d6c7f4009, 0x3feced7af43cc773, 0x3fed02d4feb2bd92
    .quad 0x3fdaa6c82b6d3fca, 0x3fda4b4127dea1e5, 0x3fed17e7743e35dc, 0x3fed2cb220e0ef9f
    .quad 0x3fd9ef7943a8ed8a, 0x3fd993716141bdff, 0x3fed4134d14dc93a, 0x3fed556f52e93eb1
    .quad 0x3fd9372a63bc93d7, 0x3fd8daa52ec8a4b0, 0x3fed696173c9e68b, 0x3fed7d0b02b8ecf9
    .quad 0x3fd87de2a6aea963, 0x3fd820e3b04eaac4, 0x3fed906bcf328d46, 0x3feda383a9668988
    .quad 0x3fd7c3a9311dcce7, 0x3fd766340f2418f6, 0x3fedb6526238a09b, 0x3fedc8d7cb410260
    .quad 0x3fd7088530fa459f, 0x3fd6aa9d7dc77e17, 0x3feddb13b6ccc23c, 0x3feded05f7de47da
    .quad 0x3fd64c7ddd3f27c6, 0x3fd5ee27379ea693, 0x3fedfeae622dbe2b, 0x3fee100cca2980ac
    .quad 0x3fd58f9a75ab1fdd, 0x3fd530d880af3c24, 0x3fee212104f686e5, 0x3fee31eae870ce25
    .quad 0x3fd4d1e24278e76a, 0x3fd472b8a5571054, 0x3fee426a4b2bc17e, 0x3fee529f04729ffc
    .quad 0x3fd4135c94176601, 0x3fd3b3cefa0414b7, 0x3fee6288ec48e112, 0x3fee7227db6a9744
    .quad 0x3fd35410c2e18152, 0x3fd2f422daec0387, 0x3fee817bab4cd10d, 0x3fee9084361df7f2
    .quad 0x3fd294062ed59f06, 0x3fd233bbabc3bb71, 0x3fee9f4156c62dda, 0x3feeadb2e8e7a88e
    .quad 0x3fd1d3443f4cdb3e, 0x3fd172a0d7765177, 0x3feebbd8c8df0b74, 0x3feec9b2d3c3bf84
    .quad 0x3fd111d262b1f677, 0x3fd0b0d9cfdbdb90, 0x3feed740e7684963, 0x3feee482e25a9dbc
    .quad 0x3fd04fb80e37fdae, 0x3fcfdcdc1adfedf9, 0x3feef178a3e473c2, 0x3feefe220c0b95ec
    .quad 0x3fcf19f97b215f1b, 0x3fce56ca1e101a1b, 0x3fef0a7efb9230d7, 0x3fef168f53f7205d
    .quad 0x3fcd934fe5454311, 0x3fcccf8cb312b286, 0x3fef2252f7763ada, 0x3fef2dc9c9089a9d
    .quad 0x3fcc0b826a7e4f63, 0x3fcb4732ef3d6722, 0x3fef38f3ac64e589, 0x3fef43d085ff92dd
    .quad 0x3fca82a025b00451, 0x3fc9bdcbf2dc4366, 0x3fef4e603b0b2f2d, 0x3fef58a2b1789e84
    .quad 0x3fc8f8b83c69a60b, 0x3fc83366e89c64c6, 0x3fef6297cff75cb0, 0x3fef6c3f7df5bbb7
    .quad 0x3fc76dd9de50bf31, 0x3fc6a81304f64ab2, 0x3fef7599a3a12077, 0x3fef7ea629e63d6e
    .quad 0x3fc5e214448b3fc6, 0x3fc51bdf8597c5f2, 0x3fef8764fa714ba9, 0x3fef8fd5ffae41db
    .quad 0x3fc45576b1293e5a, 0x3fc38edbb0cd8d14, 0x3fef97f924c9099b, 0x3fef9fce55adb2c8
    .quad 0x3fc2c8106e8e613a, 0x3fc20116d4ec7bcf, 0x3fefa7557f08a517, 0x3fefae8e8e46cfbb
    .quad 0x3fc139f0cedaf577, 0x3fc072a047ba831d, 0x3fefb5797195d741, 0x3fefbc1617e44186
    .quad 0x3fbf564e56a9730e, 0x3fbdc70ecbae9fc9, 0x3fefc26470e19fd3, 0x3fefc8646cfeb721
    .quad 0x3fbc3785c79ec2d5, 0x3fbaa7b724495c03, 0x3fefce15fd6da67b, 0x3fefd37914220b84
    .quad 0x3fb917a6bc29b42c, 0x3fb787586a5d5b21, 0x3fefd88da3d12526, 0x3fefdd539ff1f456
    .quad 0x3fb5f6d00a9aa419, 0x3fb4661179272096, 0x3fefe1cafcbd5b09, 0x3fefe5f3af2e3940
    .quad 0x3fb2d52092ce19f6, 0x3fb1440134d709b3, 0x3fefe9cdad01883a, 0x3fefed58ecb673c4
    .quad 0x3faf656e79f820e0, 0x3fac428d12c0d7e3, 0x3feff095658e71ad, 0x3feff3830f8d575c
    .quad 0x3fa91f65f10dd814, 0x3fa5fc00d290cd43, 0x3feff621e3796d7e, 0x3feff871dadb81df
    .quad 0x3fa2d865759455cd, 0x3f9f693731d1cf01, 0x3feffa72effef75d, 0x3feffc251df1d3f8
    .quad 0x3f992155f7a3667e, 0x3f92d936bbe30efd, 0x3feffd886084cd0d, 0x3feffe9cb44b51a1
    .quad 0x3f8921d1fcdec784, 0x3f7921f0fe670071, 0x3fefff62169b92db, 0x3fefffd8858e8a92
.Lwntt_fp_weights_256:
    .quad 0x3ff0000000000000, 0x3feffd886084cd0d, 0x0000000000000000, 0x3f992155f7a3667e
    .quad 0x3ff0000000000000, 0x3feff621e3796d7e, 0x0000000000000000, 0x3fa91f65f10dd814
    .quad 0x3ff0000000000000, 0x3fefe9cdad01883a, 0x0000000000000000, 0x3fb2d52092ce19f6
    .quad 0x3feff621e3796d7e, 0x3fefe9cdad01883a, 0x3fa91f65f10dd814, 0x3fb2d52092ce19f6
    .quad 0x3fefd88da3d12526, 0x3fefa7557f08a517, 0x3fb917a6bc29b42c, 0x3fc2c8106e8e613a
    .quad 0x3fefa7557f08a517, 0x3fef38f3ac64e589, 0x3fc2c8106e8e613a, 0x3fcc0b826a7e4f63
    .quad 0x3fefd88da3d12526, 0x3fefc26470e19fd3, 0x3fb917a6bc29b42c, 0x3fbf564e56a9730e
    .quad 0x3fef6297cff75cb0, 0x3fef0a7efb9230d7, 0x3fc8f8b83c69a60b, 0x3fcf19f97b215f1b
    .quad 0x3fee9f4156c62dda, 0x3feddb13b6ccc23c, 0x3fd294062ed59f06, 0x3fd7088530fa459f
    .quad 0x3fefa7557f08a517, 0x3fef8764fa714ba9, 0x3fc2c8106e8e613a, 0x3fc5e214448b3fc6
    .quad 0x3fee9f4156c62dda, 0x3fee212104f686e5, 0x3fd294062ed59f06, 0x3fd58f9a75ab1fdd
    .quad 0x3feced7af43cc773, 0x3febd7c0ac6f952a, 0x3fdb5d1009e15cc0, 0x3fdf8ba4dbf89aba
    .quad 0x3fef6297cff75cb0, 0x3fef38f3ac64e589, 0x3fc8f8b83c69a60b, 0x3fcc0b826a7e4f63
    .quad 0x3fed906bcf328d46, 0x3feced7af43cc773, 0x3fd87de2a6aea963, 0x3fdb5d1009e15cc0
    .quad 0x3fea9b66290ea1a3, 0x3fe93a22499263fb, 0x3fe1c73b39ae68c8, 0x3fe3affa292050b9
    .quad 0x3fef0a7efb9230d7, 0x3feed740e7684963, 0x3fcf19f97b215f1b, 0x3fd111d262b1f677
    .quad 0x3fec38b2f180bdb1, 0x3feb728345196e3e, 0x3fde2b5d3806f63b, 0x3fe073879922ffee
    .quad 0x3fe7b5df226aafaf, 0x3fe610b7551d2cdf, 0x3fe57d69348ceca0, 0x3fe72d0837efff96
    .quad 0x3fee9f4156c62dda, 0x3fee6288ec48e112, 0x3fd294062ed59f06, 0x3fd4135c94176601
    .quad 0x3fea9b66290ea1a3, 0x3fe9b3e047f38741, 0x3fe1c73b39ae68c8, 0x3fe30ff7fce17035
    .quad 0x3fe44cf325091dd6, 0x3fe26d054cdd12df, 0x3fe8bc806b151741, 0x3fea29a7a0462782
    .quad 0x3fee212104f686e5, 0x3feddb13b6ccc23c, 0x3fd58f9a75ab1fdd, 0x3fd7088530fa459f
    .quad 0x3fe8bc806b151741, 0x3fe7b5df226aafaf, 0x3fe44cf325091dd6, 0x3fe57d69348ceca0
    .quad 0x3fe073879922ffee, 0x3fdcc66e9931c45e, 0x3feb728345196e3e, 0x3fec954b213411f5
    .quad 0x3fed906bcf328d46, 0x3fed4134d14dc93a, 0x3fd87de2a6aea963, 0x3fd9ef7943a8ed8a
    .quad 0x3fe6a09e667f3bcd, 0x3fe57d69348ceca0, 0x3fe6a09e667f3bcd, 0x3fe7b5df226aafaf
    .quad 0x3fd87de2a6aea963, 0x3fd4135c94176601, 0x3fed906bcf328d46, 0x3fee6288ec48e112
    .quad 0x3feced7af43cc773, 0x3fec954b213411f5, 0x3fdb5d1009e15cc0, 0x3fdcc66e9931c45e
    .quad 0x3fe44cf325091dd6, 0x3fe30ff7fce17035, 0x3fe8bc806b151741, 0x3fe9b3e047f38741
    .quad 0x3fcf19f97b215f1b, 0x3fc5e214448b3fc6, 0x3fef0a7efb9230d7, 0x3fef8764fa714ba9
    .quad 0x3fec38b2f180bdb1, 0x3febd7c0ac6f952a, 0x3fde2b5d3806f63b, 0x3fdf8ba4dbf89aba
    .quad 0x3fe1c73b39ae68c8, 0x3fe073879922ffee, 0x3fea9b66290ea1a3, 0x3feb728345196e3e
    .quad 0x3fb917a6bc29b42c, 0x3f992155f7a3667e, 0x3fefd88da3d12526, 0x3feffd886084cd0d
    .quad 0x3feb728345196e3e, 0x3feb090a58150200, 0x3fe073879922ffee, 0x3fe11eb3541b4b23
    .quad 0x3fde2b5d3806f63b, 0x3fdb5d1009e15cc0, 0x3fec38b2f180bdb1, 0x3feced7af43cc773
    .quad 0xbfa91f65f10dd814, 0xbfbf564e56a9730e, 0x3feff621e3796d7e, 0x3fefc26470e19fd3
    .quad 0x3fea9b66290ea1a3, 0x3fea29a7a0462782, 0x3fe1c73b39ae68c8, 0x3fe26d054cdd12df
    .quad 0x3fd87de2a6aea963, 0x3fd58f9a75ab1fdd, 0x3fed906bcf328d46, 0x3fee212104f686e5
    .quad 0xbfc8f8b83c69a60b, 0xbfd111d262b1f677, 0x3fef6297cff75cb0, 0x3feed740e7684963
    .quad 0x3fe9b3e047f38741, 0x3fe93a22499263fb, 0x3fe30ff7fce17035, 0x3fe3affa292050b9
    .quad 0x3fd294062ed59f06, 0x3fcf19f97b215f1b, 0x3fee9f4156c62dda, 0x3fef0a7efb9230d7
    .quad 0xbfd58f9a75ab1fdd, 0xbfd9ef7943a8ed8a, 0x3fee212104f686e5, 0x3fed4134d14dc93a
    .quad 0x3fe8bc806b151741, 0x3fe83b0e0bff976e, 0x3fe44cf325091dd6, 0x3fe4e6cabbe3e5e9
    .quad 0x3fc8f8b83c69a60b, 0x3fc2c8106e8e613a, 0x3fef6297cff75cb0, 0x3fefa7557f08a517
    .quad 0xbfde2b5d3806f63b, 0xbfe11eb3541b4b23, 0x3fec38b2f180bdb1, 0x3feb090a58150200
    .quad 0x3fe7b5df226aafaf, 0x3fe72d0837efff96, 0x3fe57d69348ceca0, 0x3fe610b7551d2cdf
    .quad 0x3fb917a6bc29b42c, 0x3fa91f65f10dd814, 0x3fefd88da3d12526, 0x3feff621e3796d7e
    .quad 0xbfe30ff7fce17035, 0xbfe4e6cabbe3e5e9, 0x3fe9b3e047f38741, 0x3fe83b0e0bff976e
    .quad 0x3fe6a09e667f3bcd, 0x3fe610b7551d2cdf, 0x3fe6a09e667f3bcd, 0x3fe72d0837efff96
    .quad 0x8000000000000000, 0xbfa91f65f10dd814, 0x3ff0000000000000, 0x3feff621e3796d7e
    .quad 0xbfe6a09e667f3bcd, 0xbfe83b0e0bff976e, 0x3fe6a09e667f3bcd, 0x3fe4e6cabbe3e5e9
    .quad 0x3fe57d69348ceca0, 0x3fe4e6cabbe3e5e9, 0x3fe7b5df226aafaf, 0x3fe83b0e0bff976e
    .quad 0xbfb917a6bc29b42c, 0xbfc2c8106e8e613a, 0x3fefd88da3d12526, 0x3fefa7557f08a517
    .quad 0xbfe9b3e047f38741, 0xbfeb090a58150200, 0x3fe30ff7fce17035, 0x3fe11eb3541b4b23
    .quad 0x3fe44cf325091dd6, 0x3fe3affa292050b9, 0x3fe8bc806b151741, 0x3fe93a22499263fb
    .quad 0xbfc8f8b83c69a60b, 0xbfcf19f97b215f1b, 0x3fef6297cff75cb0, 0x3fef0a7efb9230d7
    .quad 0xbfec38b2f180bdb1, 0xbfed4134d14dc93a, 0x3fde2b5d3806f63b, 0x3fd9ef7943a8ed8a
    .quad 0x3fe30ff7fce17035, 0x3fe26d054cdd12df, 0x3fe9b3e047f38741, 0x3fea29a7a0462782
    .quad 0xbfd294062ed59f06, 0xbfd58f9a75ab1fdd, 0x3fee9f4156c62dda, 0x3fee212104f686e5
    .quad 0xbfee212104f686e5, 0xbfeed740e7684963, 0x3fd58f9a75ab1fdd, 0x3fd111d262b1f677
    .quad 0x3fe1c73b39ae68c8, 0x3fe11eb3541b4b23, 0x3fea9b66290ea1a3, 0x3feb090a58150200
    .quad 0xbfd87de2a6aea963, 0xbfdb5d1009e15cc0, 0x3fed906bcf328d46, 0x3feced7af43cc773
    .quad 0xbfef6297cff75cb0, 0xbfefc26470e19fd3, 0x3fc8f8b83c69a60b, 0x3fbf564e56a9730e
    .quad 0x3fe073879922ffee, 0x3fdf8ba4dbf89aba, 0x3feb728345196e3e, 0x3febd7c0ac6f952a
    .quad 0xbfde2b5d3806f63b, 0xbfe073879922ffee, 0x3fec38b2f180bdb1, 0x3feb728345196e3e
    .quad 0xbfeff621e3796d7e, 0xbfeffd886084cd0d, 0x3fa91f65f10dd814, 0xbf992155f7a3667e
    .quad 0x3fde2b5d3806f63b, 0x3fdcc66e9931c45e, 0x3fec38b2f180bdb1, 0x3fec954b213411f5
    .quad 0xbfe1c73b39ae68c8, 0xbfe30ff7fce17035, 0x3fea9b66290ea1a3, 0x3fe9b3e047f38741
    .quad 0xbfefd88da3d12526, 0xbfef8764fa714ba9, 0xbfb917a6bc29b42c, 0xbfc5e214448b3fc6
    .quad 0x3fdb5d1009e15cc0, 0x3fd9ef7943a8ed8a, 0x3feced7af43cc773, 0x3fed4134d14dc93a
    .quad 0xbfe44cf325091dd6, 0xbfe57d69348ceca0, 0x3fe8bc806b151741, 0x3fe7b5df226aafaf
    .quad 0xbfef0a7efb9230d7, 0xbfee6288ec48e112, 0xbfcf19f97b215f1b, 0xbfd4135c94176601
    .quad 0x3fd87de2a6aea963, 0x3fd7088530fa459f, 0x3fed906bcf328d46, 0x3feddb13b6ccc23c
    .quad 0xbfe6a09e667f3bcd, 0xbfe7b5df226aafaf, 0x3fe6a09e667f3bcd, 0x3fe57d69348ceca0
    .quad 0xbfed906bcf328d46, 0xbfec954b213411f5, 0xbfd87de2a6aea963, 0xbfdcc66e9931c45e
    .quad 0x3fd58f9a75ab1fdd, 0x3fd4135c94176601, 0x3fee212104f686e5, 0x3fee6288ec48e112
    .quad 0xbfe8bc806b151741, 0xbfe9b3e047f38741, 0x3fe44cf325091dd6, 0x3fe30ff7fce17035
    .quad 0xbfeb728345196e3e, 0xbfea29a7a0462782, 0xbfe073879922ffee, 0xbfe26d054cdd12df
    .quad 0x3fd294062ed59f06, 0x3fd111d262b1f677, 0x3fee9f4156c62dda, 0x3feed740e7684963
    .quad 0xbfea9b66290ea1a3, 0xbfeb728345196e3e, 0x3fe1c73b39ae68c8, 0x3fe073879922ffee
    .quad 0xbfe8bc806b151741, 0xbfe72d0837efff96, 0xbfe44cf325091dd6, 0xbfe610b7551d2cdf
    .quad 0x3fcf19f97b215f1b, 0x3fcc0b826a7e4f63, 0x3fef0a7efb9230d7, 0x3fef38f3ac64e589
    .quad 0xbfec38b2f180bdb1, 0xbfeced7af43cc773, 0x3fde2b5d3806f63b, 0x3fdb5d1009e15cc0
    .quad 0xbfe57d69348ceca0, 0xbfe3affa292050b9, 0xbfe7b5df226aafaf, 0xbfe93a22499263fb
    .quad 0x3fc8f8b83c69a60b, 0x3fc5e214448b3fc6, 0x3fef6297cff75cb0, 0x3fef8764fa714ba9
    .quad 0xbfed906bcf328d46, 0xbfee212104f686e5, 0x3fd87de2a6aea963, 0x3fd58f9a75ab1fdd
    .quad 0xbfe1c73b39ae68c8, 0xbfdf8ba4dbf89aba, 0xbfea9b66290ea1a3, 0xbfebd7c0ac6f952a
    .quad 0x3fc2c8106e8e613a, 0x3fbf564e56a9730e, 0x3fefa7557f08a517, 0x3fefc26470e19fd3
    .quad 0xbfee9f4156c62dda, 0xbfef0a7efb9230d7, 0x3fd294062ed59f06, 0x3fcf19f97b215f1b
    .quad 0xbfdb5d1009e15cc0, 0xbfd7088530fa459f, 0xbfeced7af43cc773, 0xbfeddb13b6ccc23c
    .quad 0x3fb917a6bc29b42c, 0x3fb2d52092ce19f6, 0x3fefd88da3d12526, 0x3fefe9cdad01883a
    .quad 0xbfef6297cff75cb0, 0xbfefa7557f08a517, 0x3fc8f8b83c69a60b, 0x3fc2c8106e8e613a
    .quad 0xbfd294062ed59f06, 0xbfcc0b826a7e4f63, 0xbfee9f4156c62dda, 0xbfef38f3ac64e589
    .quad 0x3fa91f65f10dd814, 0x3f992155f7a3667e, 0x3feff621e3796d7e, 0x3feffd886084cd0d
    .quad 0xbfefd88da3d12526, 0xbfeff621e3796d7e, 0x3fb917a6bc29b42c, 0x3fa91f65f10dd814
    .quad 0xbfc2c8106e8e613a, 0xbfb2d52092ce19f6, 0xbfefa7557f08a517, 0xbfefe9cdad01883a
.Lwntt_fp_weights_64:
    .quad 0x3ff0000000000000, 0x3fefd88da3d12526, 0x0000000000000000, 0x3fb917a6bc29b42c
    .quad 0x3ff0000000000000, 0x3fef6297cff75cb0, 0x0000000000000000, 0x3fc8f8b83c69a60b
    .quad 0x3ff0000000000000, 0x3fee9f4156c62dda, 0x0000000000000000, 0x3fd294062ed59f06
    .quad 0x3fef6297cff75cb0, 0x3fee9f4156c62dda, 0x3fc8f8b83c69a60b, 0x3fd294062ed59f06
    .quad 0x3fed906bcf328d46, 0x3fea9b66290ea1a3, 0x3fd87de2a6aea963, 0x3fe1c73b39ae68c8
    .quad 0x3fea9b66290ea1a3, 0x3fe44cf325091dd6, 0x3fe1c73b39ae68c8, 0x3fe8bc806b151741
    .quad 0x3fed906bcf328d46, 0x3fec38b2f180bdb1, 0x3fd87de2a6aea963, 0x3fde2b5d3806f63b
    .quad 0x3fe6a09e667f3bcd, 0x3fe1c73b39ae68c8, 0x3fe6a09e667f3bcd, 0x3fea9b66290ea1a3
    .quad 0x3fd87de2a6aea963, 0x3fb917a6bc29b42c, 0x3fed906bcf328d46, 0x3fefd88da3d12526
    .quad 0x3fea9b66290ea1a3, 0x3fe8bc806b151741, 0x3fe1c73b39ae68c8, 0x3fe44cf325091dd6
    .quad 0x3fd87de2a6aea963, 0x3fc8f8b83c69a60b, 0x3fed906bcf328d46, 0x3fef6297cff75cb0
    .quad 0xbfc8f8b83c69a60b, 0xbfde2b5d3806f63b, 0x3fef6297cff75cb0, 0x3fec38b2f180bdb1
    .quad 0x3fe6a09e667f3bcd, 0x3fe44cf325091dd6, 0x3fe6a09e667f3bcd, 0x3fe8bc806b151741
    .quad 0x8000000000000000, 0xbfc8f8b83c69a60b, 0x3ff0000000000000, 0x3fef6297cff75cb0
    .quad 0xbfe6a09e667f3bcd, 0xbfec38b2f180bdb1, 0x3fe6a09e667f3bcd, 0x3fde2b5d3806f63b
    .quad 0x3fe1c73b39ae68c8, 0x3fde2b5d3806f63b, 0x3fea9b66290ea1a3, 0x3fec38b2f180bdb1
    .quad 0xbfd87de2a6aea963, 0xbfe1c73b39ae68c8, 0x3fed906bcf328d46, 0x3fea9b66290ea1a3
    .quad 0xbfef6297cff75cb0, 0xbfefd88da3d12526, 0x3fc8f8b83c69a60b, 0xbfb917a6bc29b42c
    .quad 0x3fd87de2a6aea963, 0x3fd294062ed59f06, 0x3fed906bcf328d46, 0x3fee9f4156c62dda
    .quad 0xbfe6a09e667f3bcd, 0xbfea9b66290ea1a3, 0x3fe6a09e667f3bcd, 0x3fe1c73b39ae68c8
    .quad 0xbfed906bcf328d46, 0xbfe8bc806b151741, 0xbfd87de2a6aea963, 0xbfe44cf325091dd6
    .quad 0x3fc8f8b83c69a60b, 0x3fb917a6bc29b42c, 0x3fef6297cff75cb0, 0x3fefd88da3d12526
    .quad 0xbfed906bcf328d46, 0xbfef6297cff75cb0, 0x3fd87de2a6aea963, 0x3fc8f8b83c69a60b
    .quad 0xbfe1c73b39ae68c8, 0xbfd294062ed59f06, 0xbfea9b66290ea1a3, 0xbfee9f4156c62dda
.Lwntt_fp_weights_16:
    .quad 0x3ff0000000000000, 0x3fed906bcf328d46, 0x0000000000000000, 0x3fd87de2a6aea963
    .quad 0x3ff0000000000000, 0x3fe6a09e667f3bcd, 0x0000000000000000, 0x3fe6a09e667f3bcd
    .quad 0x3ff0000000000000, 0x3fd87de2a6aea963, 0x0000000000000000, 0x3fed906bcf328d46
    .quad 0x3fe6a09e667f3bcd, 0x3fd87de2a6aea963, 0x3fe6a09e667f3bcd, 0x3fed906bcf328d46
    .quad 0x8000000000000000, 0xbfe6a09e667f3bcd, 0x3ff0000000000000, 0x3fe6a09e667f3bcd
    .quad 0xbfe6a09e667f3bcd, 0xbfed906bcf328d46, 0x3fe6a09e667f3bcd, 0xbfd87de2a6aea963
.Lwntt_ntt_forward_weights_512:
    .word 1, 8433925, 14921815, 7265307
    .word 64, 539837082, 955112722, 465036401
    .word -6244019, -6029602, 7702823, 4172010
    .word -399665991, -385941629, 493040843, 267041230
    .word 255445, 2631507, 15695768, 15905123
    .word 16350475, 168437004, 1004651760, 1018052116
    .word 13137862, -2811894, -12543141, -7360355
    .word 840925795, -179983181, -802859005, -471120216
    .word -3257440, -9246517, 5983912, 5434709
    .word -208501606, -591849318, 383017112, 347863829
    .word -5501183, -5097997, 8081092, -4997495
    .word -352118685, -326311631, 517253014, -319878718
    .word -14852863, 740072, 7047120, -10154218
    .word -950699256, 47370389, 451070729, -649949272
    .word 6173810, -1513010, -10588996, 5212575
    .word 395172067, -96844459, -677778460, 333645518
    .word -16179053, -8456955, 8236665, -562866
    .word -1035585775, -541311182, 527210901, -36027821
    .word 1754428, 9042790, -10813606, 13996356
    .word 112297097, 578809198, -692155255, 895876117
    .word 6519423, -14220882, 6156981, 15439012
    .word 417293999, -910247535, 394094880, 988217371
    .word -5541186, -5210900, -15238786, 7496015
    .word -354679189, -333538305, -975401342, 479803515
    .word 15930566, 9536185, -2686341, 9856327
    .word 1019680666, 610390332, -171946808, 630881921
    .word -13090077, 11269975, 6160655, 1168074
    .word -837867182, 721366436, 394330044, 74765860
    .word -4043534, 15009103, -7334084, -2039313
    .word -258817762, 960699836, -469438667, -130531962
    .word -382160, 4996916, -3590847, 15515989
    .word -24461225, 319841658, -229842258, 993144500
    .word 13682589, 2004823, -4269300, 3773314
    .word 875792578, 128324333, -273268550, 241521571
    .word 10619470, 14636455, 2301665, 12748610
    .word 679729034, 936847453, 147324540, 816010626
    .word 9039793, 9667267, 15916022, 6563057
    .word 578617367, 618780604, 1018749737, 420086916
    .word 11566352, -6757468, 12710337, 5220545
    .word 740336879, -432530738, 813560855, 334155661
    .word 878186, 16014267, 4851793, -10244525
    .word 56210764, 1025038184, 310552652, -655729626
    .word -10090928, 3425390, -8277873, 3322449
    .word -645898218, 219251718, -529848535, 212662689
    .word 10669588, 5393742, -16736232, 13597375
    .word 682936978, 345241621, -1071249584, 870338217
    .word -4711250, 5959590, 2271277, 13660053
    .word -301556802, 381460314, 145379470, 874350098
    .word -2269872, -7264389, -1540678, 15718276
    .word -145289539, -464977642, -98615427, 1006092448
    .word -14668060, 926175, 375524, -10561100
    .word -938870420, 59282435, 24036469, -675992899
    .word -10529006, -16258972, -13038700, -15117992
    .word -673938632, -1040701216, -834578652, -967669583
    .word -14500877, -10203649, 5314697, 2408670
    .word -928169402, -653113242, 340182124, 154173695
    .word 14378272, -9784636, 5433838, -3926055
    .word 920321725, -626293137, 347808079, -251298189
    .word 15531894, -12537949, -1611540, 3077907
    .word 994162544, -802526677, -103151149, 197010091
    .word 1648639, -3337194, 2205546, -4445871
    .word 105525774, -213606485, 141172173, -284570473
    .word 16010558, -7661948, 2799690, -16193980
    .word 1024800779, -490424524, 179202030, -1036541220
    .word 12759331, 10991503, -15111271, 3389855
    .word 816696854, 703542053, -967239386, 216977200
    .word -2642327, -13847628, 7828558, -15320011
    .word -169129569, -886356363, 501088865, -980600377
    .word -7281244, -2568684, 1852603, -12687495
    .word -466056494, -164415841, 118581064, -812098789
    .word -3540749, 5346461, -1838575, -8251204
    .word -226635595, 342215268, -117683162, -528141511
    .word 6209026, -13543671, 10669950, 5393925
    .word 397426166, -866900741, 682960149, 345253335
    .word -16643459, -6838114, 16376788, 4015571
    .word -1065311387, -437692712, 1048242360, 257027912
    .word 6015232, 14162508, -10449793, 5931709
    .word 385021836, 906511143, -668868381, 379675712
    .word 10320385, 2714838, 10640467, -10469343
    .word 660585258, 173770839, 681073006, -670119734
    .word -10946023, 9017350, -15460491, -8464426
    .word -700630977, 577180839, -989592194, -541789384
    .word 5915876, 6327120, 7091097, -10410028
    .word 378662276, 404985105, 453885600, -666323110
    .word 11790682, 5033678, 5695786, -10281268
    .word 754695751, 322194713, 364574797, -658081465
    .word 6665666, 10784099, 2578535, 10108160
    .word 426654693, 690266576, 165046382, 647001200
    .word -10089674, 11211185, 16140428, -11674237
    .word -645817952, 717603417, 1033113474, -747242362
    .word -2101717, -6901341, 13657091, 11445343
    .word -134526306, -441739734, 874160507, 732591358
    .word 13663747, -15613995, -9283470, -3766220
    .word 874586543, -999417649, -594214598, -241067500
    .word -606391, -10594080, 4468561, 12175781
    .word -38813761, -678103876, 286022810, 779345096
    .word -6356706, 14210459, -11074316, -6154425
    .word -406878840, 909580382, -708842732, -393931276
    .word 2356934, -1032843, -11551106, -8063703
    .word 150862187, -66110020, -739361016, -516139982
    .word 13996293, 11987540, -14885791, -15402979
    .word 895872085, 767296201, -952806905, -985910977
    .word 6208165, 5270033, 12766306, -9672720
    .word 397371055, 337323279, 817143309, -619129639
    .word -8597020, -15653027, -6337426, 1801020
    .word -550276436, -1001916002, -405644769, 115279349
    .word -12620891, -3692440, -3720230, 158302
    .word -807835613, -236345004, -238123781, 10132565
    .word 5084772, 8131308, 7076354, -14217381
    .word 325465128, 520467230, 452941933, -910023444
    .word 9031846, -14711719, -856825, 9298305
    .word 578108697, -941664937, -54843493, 595164154
    .word 11836922, 608390, -5809356, -2009969
    .word 757655473, 38941712, -371844164, -128653717
    .word -16123009, 5288089, 10736463, 9412810
    .word -1031998522, 338479004, 687217500, 602493369
    .word -8031498, 5022566, -5987573, -15724094
    .word -514078610, 321483458, -383251444, -1006464845
    .word -3314896, 12226311, 3492970, 3248671
    .word -212179238, 782579410, 223577365, 207940321
    .word -2899060, -9065347, -2821829, 5153810
    .word -185562486, -580253022, -180619099, 329884099
    .word 3346823, 16242739, -9490865, -10822100
    .word 214222816, 1039662177, -607489498, -692698937
    .word 6206901, 13795999, 6881540, -228430
    .word 397290149, 883051704, 440472315, -14621304
    .word -486199, -10162598, -13107968, -4216711
    .word -31120534, -650485658, -839012345, -269902443
.Lwntt_ntt_forward_weights_256:
    .word 1, 14921815, -6244019, 7702823
    .word 64, 955112722, -399665991, 493040843
    .word 255445, 15695768, 13137862, -12543141
    .word 16350475, 1004651760, 840925795, -802859005
    .word -3257440, 5983912, -5501183, 8081092
    .word -208501606, 383017112, -352118685, 517253014
    .word -14852863, 7047120, 6173810, -10588996
    .word -950699256, 451070729, 395172067, -677778460
    .word -16179053, 8236665, 1754428, -10813606
    .word -1035585775, 527210901, 112297097, -692155255
    .word 6519423, 6156981, -5541186, -15238786
    .word 417293999, 394094880, -354679189, -975401342
    .word 15930566, -2686341, -13090077, 6160655
    .word 1019680666, -171946808, -837867182, 394330044
    .word -4043534, -7334084, -382160, -3590847
    .word -258817762, -469438667, -24461225, -229842258
    .word 13682589, -4269300, 10619470, 2301665
    .word 875792578, -273268550, 679729034, 147324540
    .word 9039793, 15916022, 11566352, 12710337
    .word 578617367, 1018749737, 740336879, 813560855
    .word 878186, 4851793, -10090928, -8277873
    .word 56210764, 310552652, -645898218, -529848535
    .word 10669588, -16736232, -4711250, 2271277
    .word 682936978, -1071249584, -301556802, 145379470
    .word -2269872, -1540678, -14668060, 375524
    .word -145289539, -98615427, -938870420, 24036469
    .word -10529006, -13038700, -14500877, 5314697
    .word -673938632, -834578652, -928169402, 340182124
    .word 14378272, 5433838, 15531894, -1611540
    .word 920321725, 347808079, 994162544, -103151149
    .word 1648639, 2205546, 16010558, 2799690
    .word 105525774, 141172173, 1024800779, 179202030
    .word 12759331, -15111271, -2642327, 7828558
    .word 816696854, -967239386, -169129569, 501088865
    .word -7281244, 1852603, -3540749, -1838575
    .word -466056494, 118581064, -226635595, -117683162
    .word 6209026, 10669950, -16643459, 16376788
    .word 397426166, 682960149, -1065311387, 1048242360
    .word 6015232, -10449793, 10320385, 10640467
    .word 385021836, -668868381, 660585258, 681073006
    .word -10946023, -15460491, 5915876, 7091097
    .word -700630977, -989592194, 378662276, 453885600
    .word 11790682, 5695786, 6665666, 2578535
    .word 754695751, 364574797, 426654693, 165046382
    .word -10089674, 16140428, -2101717, 13657091
    .word -645817952, 1033113474, -134526306, 874160507
    .word 13663747, -9283470, -606391, 4468561
    .word 874586543, -594214598, -38813761, 286022810
    .word -6356706, -11074316, 2356934, -11551106
    .word -406878840, -708842732, 150862187, -739361016
    .word 13996293, -14885791, 6208165, 12766306
    .word 895872085, -952806905, 397371055, 817143309
    .word -8597020, -6337426, -12620891, -3720230
    .word -550276436, -405644769, -807835613, -238123781
    .word 5084772, 7076354, 9031846, -856825
    .word 325465128, 452941933, 578108697, -54843493
    .word 11836922, -5809356, -16123009, 10736463
    .word 757655473, -371844164, -1031998522, 687217500
    .word -8031498, -5987573, -3314896, 3492970
    .word -514078610, -383251444, -212179238, 223577365
    .word -2899060, -2821829, 3346823, -9490865
    .word -185562486, -180619099, 214222816, -607489498
    .word 6206901, 6881540, -486199, -13107968
    .word 397290149, 440472315, -31120534, -839012345
.Lwntt_ntt_forward_weights_128:
    .word 1, -6244019, 255445, 13137862
    .word 64, -399665991, 16350475, 840925795
    .word -3257440, -5501183, -14852863, 6173810
    .word -208501606, -352118685, -950699256, 395172067
    .word -16179053, 1754428, 6519423, -5541186
    .word -1035585775, 112297097, 417293999, -354679189
    .word 15930566, -13090077, -4043534, -382160
    .word 1019680666, -837867182, -258817762, -24461225
    .word 13682589, 10619470, 9039793, 11566352
    .word 875792578, 679729034, 578617367, 740336879
    .word 878186, -10090928, 10669588, -4711250
    .word 56210764, -645898218, 682936978, -301556802
    .word -2269872, -14668060, -10529006, -14500877
    .word -145289539, -938870420, -673938632, -928169402
    .word 14378272, 15531894, 1648639, 16010558
    .word 920321725, 994162544, 105525774, 1024800779
    .word 12759331, -2642327, -7281244, -3540749
    .word 816696854, -169129569, -466056494, -226635595
    .word 6209026, -16643459, 6015232, 10320385
    .word 397426166, -1065311387, 385021836, 660585258
    .word -10946023, 5915876, 11790682, 6665666
    .word -700630977, 378662276, 754695751, 426654693
    .word -10089674, -2101717, 13663747, -606391
    .word -645817952, -134526306, 874586543, -38813761
    .word -6356706, 2356934, 13996293, 6208165
    .word -406878840, 150862187, 895872085, 397371055
    .word -8597020, -12620891, 5084772, 9031846
    .word -550276436, -807835613, 325465128, 578108697
    .word 11836922, -16123009, -8031498, -3314896
    .word 757655473, -1031998522, -514078610, -212179238
    .word -2899060, 3346823, 6206901, -486199
    .word -185562486, 214222816, 397290149, -31120534
.Lwntt_ntt_forward_weights_64:
    .word 1, 255445, -3257440, -14852863
    .word 64, 16350475, -208501606, -950699256
    .word -16179053, 6519423, 15930566, -4043534
    .word -1035585775, 417293999, 1019680666, -258817762
    .word 13682589, 9039793, 878186, 10669588
    .word 875792578, 578617367, 56210764, 682936978
    .word -2269872, -10529006, 14378272, 1648639
    .word -145289539, -673938632, 920321725, 105525774
    .word 12759331, -7281244, 6209026, 6015232
    .word 816696854, -466056494, 397426166, 385021836
    .word -10946023, 11790682, -10089674, 13663747
    .word -700630977, 754695751, -645817952, 874586543
    .word -6356706, 13996293, -8597020, 5084772
    .word -406878840, 895872085, -550276436, 325465128
    .word 11836922, -8031498, -2899060, 6206901
    .word 757655473, -514078610, -185562486, 397290149
.Lwntt_ntt_forward_weights_32:
    .word 1, -3257440, -16179053, 15930566
    .word 64, -208501606, -1035585775, 1019680666
    .word 13682589, 878186, -2269872, 14378272
    .word 875792578, 56210764, -145289539, 920321725
    .word 12759331, 6209026, -10946023, -10089674
    .word 816696854, 397426166, -700630977, -645817952
    .word -6356706, -8597020, 11836922, -2899060
    .word -406878840, -550276436, 757655473, -185562486
.Lwntt_ntt_forward_weights_16:
    .word 1, -16179053, 13682589, -2269872
    .word 64, -1035585775, 875792578, -145289539
    .word 12759331, -10946023, -6356706, 11836922
    .word 816696854, -700630977, -406878840, 757655473
.Lwntt_ntt_forward_weights_8:
    .word 1, 13682589, 12759331, -6356706
    .word 64, 875792578, 816696854, -406878840
.Lwntt_ntt_inverse_weights_512:
    .word 8388608, 14027166, -852560, -13419936
    .word 536936440, 897848198, -54570500, -858980734
    .word -13896413, 15778022, 594195, 9425485
    .word -889478984, 1009916659, 38033122, 603304668
    .word 11861547, 7513665, -4937102, -12699652
    .word 759231665, 480933253, -316013094, -812876932
    .word 4211912, 7965090, 11906041, 12368395
    .word 269595270, 509827980, 762079629, 791673896
    .word 15483019, 4044011, -2817147, 5977399
    .word 991034162, 258848294, -180319414, 382600229
    .word 5040743, 10154641, -1546228, 8124787
    .word 322646928, 649976347, -98970670, 520049835
    .word -14361656, 9357650, -12106213, 13085896
    .word -919258171, 598962698, -774892200, 837599565
    .word 7552244, -14027546, 8918556, -2158028
    .word 483402611, -897872521, 570857252, -138130650
    .word 10397928, 768380, 13253416, -11366571
    .word 665548616, 49182322, 848322154, -727549334
    .word -3234499, 2585125, -14319784, -3942989
    .word -207033202, 165468194, -916578036, -252382097
    .word -5233100, -11085156, 622213, -11052631
    .word -334959279, -709536576, 39826492, -707454722
    .word -4630168, 1474310, -4050342, 12888058
    .word -296366921, 94367357, -259253527, 824936388
    .word 11010931, 5097685, -1649506, -1979611
    .word 704785596, 326291661, -105581269, -126710568
    .word 10567527, -8246223, -912046, 7179267
    .word 676404277, -527822688, -58378068, 459529169
    .word -11098644, -6554540, -1049025, 8924990
    .word -710399914, -419541761, -67145795, 571269078
    .word -14062087, 1516822, -2682901, -12273896
    .word -900083415, 97088457, -171726622, -785625222
    .word 15687558, 7381981, 13319261, 8930549
    .word 1004126256, 472504449, 852536748, 571624897
    .word 8499136, -2621030, -7568127, 6479385
    .word 544011095, -167766394, -484419247, 414731254
    .word 10617122, 285301, -16119135, -5485674
    .word 679578744, 18261493, -1031750555, -351125988
    .word 12798795, 15967741, 16552976, -11622974
    .word 819222858, 1022060157, 1059519768, -743961129
    .word 12575130, -14725004, -14461336, 6227106
    .word 804906551, -942515281, -925638469, 398583427
    .word 3518012, -9357703, -10077448, -3251123
    .word 225180249, -598966090, -645035392, -208097268
    .word -9364546, -11741001, 12524991, -2174059
    .word -599404096, -751515779, 801697264, -139156759
    .word 16232942, -7305997, -16468987, 11605781
    .word 1039035092, -467640879, -1054143816, 742860643
    .word -8209096, 7044809, -14481319, -11412600
    .word -525446270, 450922807, -926917537, -730495550
    .word -5525573, -8363676, 3805665, -5121981
    .word -353679835, -535340597, 243592288, -327846795
    .word 15168248, -9412113, 9431785, 5273943
    .word 970886359, -602448755, 603707917, 337573550
    .word -13217629, 5387302, -2726619, 656421
    .word -846031506, 344829411, -174524915, 42016072
    .word 1298494, -7514829, -4965300, -13122102
    .word 83113759, -481007758, -317817987, -839917032
    .word 9792977, -3544997, -9395865, 12763959
    .word 626827026, -226907500, -601408756, 816993082
    .word 5998731, 7466298, -12730878, -15283386
    .word 383965643, 477901395, -814875640, -978256091
    .word 12667722, -6291761, -4929255, -4800717
    .word 810833162, -402721852, -315510825, -307283389
    .word -2896434, 4720547, 2371176, -6859593
    .word -185394402, 302151883, 151773787, -439067536
    .word -1469128, 13777357, 6720030, 11093152
    .word -94035668, 881858470, 430134414, 710048383
    .word -1889742, 11111971, 5847562, -5666198
    .word -120958250, 711252946, 374289646, -362680934
    .word -14691913, -15129218, -10310879, -14529658
    .word -940397199, -968388135, -659976800, -930011611
    .word 8841983, 73857, -14154044, -13331896
    .word 565955982, 4727425, -905969381, -853345487
    .word -9138878, 10338953, -4665001, 4155433
    .word -584959581, 661773755, -298596505, 265980172
    .word -7363453, 8717611, -15388988, -374636
    .word -471318512, 557995202, -985015444, -23979630
    .word -14124551, 12576705, -16371905, -2868991
    .word -904081599, 805007364, -1047929810, -183637835
    .word 8808207, -2376314, 14916177, -11744097
    .word 563794054, -152102659, 954751846, -751713948
    .word 8668828, 11464783, -10504697, -2812936
    .word 554872709, 733835670, -672382666, -180049877
    .word 14419147, 12389626, -5375193, -732796
    .word 922938044, 793032846, -344054341, -46904668
    .word -2916256, -5035428, -9960792, -13653801
    .word -186663164, -322306726, -637568497, -873949921
    .word -9958987, 15133392, -3064332, 6588443
    .word -637452963, 968655303, -196141185, 421711818
    .word 2216101, 16300549, -5338909, 8872408
    .word 141847775, 1043362468, -341731881, 567903419
    .word -2982656, 16466774, -16193538, -12232920
    .word -190913283, 1054002167, -1036512929, -783002438
    .word 15401944, 12133716, 9152065, 2520595
    .word 985844729, 776652607, 585803652, 161337770
    .word 8102793, 9978415, 10755299, -15941531
    .word 518642047, 638696507, 688423152, -1020382512
    .word -11367744, 16013374, -7006993, 8872734
    .word -727624416, 1024981025, -448502287, 567924286
    .word -3898687, -4778794, 8880384, 12066606
    .word -249546423, -305880146, 568413946, 772357043
    .word -10780887, 16624255, 7401549, -7908911
    .word -690060983, 1064082181, 473756954, -506232085
    .word 13322008, -16180936, 16575631, 155292
    .word 852712577, -1035706302, 1060969865, 9939901
    .word -13992954, -3479808, -4133527, 14556858
    .word -895658363, -222734895, -264578017, 931752624
    .word 10645351, -2775556, 15593101, -14438419
    .word 681385621, -177657265, 998080270, -924171602
    .word 15622533, -10896830, 14011546, -6566849
    .word 999964148, -697482241, 896848396, -420329633
    .word -2173385, 6517511, 3725804, -11146683
    .word -139113617, 417171616, 238480560, -713474785
    .word 3800537, 11551376, -1166645, 14009041
    .word 243264056, 739378298, -74674393, 896688056
    .word -1071749, 8146698, 13915304, -6390559
    .word -68600308, 521452310, 890688156, -409045696
    .word -13008104, -2814981, 13681761, 13314329
    .word -832620269, -180180773, 875739580, 852221061
    .word 13320837, 11500359, -350888, 10122669
    .word 852637624, 736112812, -22459573, 647929890
    .word -12976254, -2568642, 2068933, -1590747
    .word -830581621, -164413153, 132427874, -101820234
    .word -1496707, 6572730, 6951733, 16318208
    .word -95800940, 420706063, 444965216, 1044492782
    .word 9362837, -14845980, -2417187, 13368643
    .word 599294706, -950258690, -154718850, 855697582
.Lwntt_ntt_inverse_weights_256:
    .word 1, 13107968, 486199, -6881540
    .word 64, 839012345, 31120534, -440472315
    .word -6206901, 9490865, -3346823, 2821829
    .word -397290149, 607489498, -214222816, 180619099
    .word 2899060, -3492970, 3314896, 5987573
    .word 185562486, -223577365, 212179238, 383251444
    .word 8031498, -10736463, 16123009, 5809356
    .word 514078610, -687217500, 1031998522, 371844164
    .word -11836922, 856825, -9031846, -7076354
    .word -757655473, 54843493, -578108697, -452941933
    .word -5084772, 3720230, 12620891, 6337426
    .word -325465128, 238123781, 807835613, 405644769
    .word 8597020, -12766306, -6208165, 14885791
    .word 550276436, -817143309, -397371055, 952806905
    .word -13996293, 11551106, -2356934, 11074316
    .word -895872085, 739361016, -150862187, 708842732
    .word 6356706, -4468561, 606391, 9283470
    .word 406878840, -286022810, 38813761, 594214598
    .word -13663747, -13657091, 2101717, -16140428
    .word -874586543, -874160507, 134526306, -1033113474
    .word 10089674, -2578535, -6665666, -5695786
    .word 645817952, -165046382, -426654693, -364574797
    .word -11790682, -7091097, -5915876, 15460491
    .word -754695751, -453885600, -378662276, 989592194
    .word 10946023, -10640467, -10320385, 10449793
    .word 700630977, -681073006, -660585258, 668868381
    .word -6015232, -16376788, 16643459, -10669950
    .word -385021836, -1048242360, 1065311387, -682960149
    .word -6209026, 1838575, 3540749, -1852603
    .word -397426166, 117683162, 226635595, -118581064
    .word 7281244, -7828558, 2642327, 15111271
    .word 466056494, -501088865, 169129569, 967239386
    .word -12759331, -2799690, -16010558, -2205546
    .word -816696854, -179202030, -1024800779, -141172173
    .word -1648639, 1611540, -15531894, -5433838
    .word -105525774, 103151149, -994162544, -347808079
    .word -14378272, -5314697, 14500877, 13038700
    .word -920321725, -340182124, 928169402, 834578652
    .word 10529006, -375524, 14668060, 1540678
    .word 673938632, -24036469, 938870420, 98615427
    .word 2269872, -2271277, 4711250, 16736232
    .word 145289539, -145379470, 301556802, 1071249584
    .word -10669588, 8277873, 10090928, -4851793
    .word -682936978, 529848535, 645898218, -310552652
    .word -878186, -12710337, -11566352, -15916022
    .word -56210764, -813560855, -740336879, -1018749737
    .word -9039793, -2301665, -10619470, 4269300
    .word -578617367, -147324540, -679729034, 273268550
    .word -13682589, 3590847, 382160, 7334084
    .word -875792578, 229842258, 24461225, 469438667
    .word 4043534, -6160655, 13090077, 2686341
    .word 258817762, -394330044, 837867182, 171946808
    .word -15930566, 15238786, 5541186, -6156981
    .word -1019680666, 975401342, 354679189, -394094880
    .word -6519423, 10813606, -1754428, -8236665
    .word -417293999, 692155255, -112297097, -527210901
    .word 16179053, 10588996, -6173810, -7047120
    .word 1035585775, 677778460, -395172067, -451070729
    .word 14852863, -8081092, 5501183, -5983912
    .word 950699256, -517253014, 352118685, -383017112
    .word 3257440, 12543141, -13137862, -15695768
    .word 208501606, 802859005, -840925795, -1004651760
    .word -255445, -7702823, 6244019, -14921815
    .word -16350475, -493040843, 399665991, -955112722
.Lwntt_ntt_inverse_weights_128:
    .word 1, 486199, -6206901, -3346823
    .word 64, 31120534, -397290149, -214222816
    .word 2899060, 3314896, 8031498, 16123009
    .word 185562486, 212179238, 514078610, 1031998522
    .word -11836922, -9031846, -5084772, 12620891
    .word -757655473, -578108697, -325465128, 807835613
    .word 8597020, -6208165, -13996293, -2356934
    .word 550276436, -397371055, -895872085, -150862187
    .word 6356706, 606391, -13663747, 2101717
    .word 406878840, 38813761, -874586543, 134526306
    .word 10089674, -6665666, -11790682, -5915876
    .word 645817952, -426654693, -754695751, -378662276
    .word 10946023, -10320385, -6015232, 16643459
    .word 700630977, -660585258, -385021836, 1065311387
    .word -6209026, 3540749, 7281244, 2642327
    .word -397426166, 226635595, 466056494, 169129569
    .word -12759331, -16010558, -1648639, -15531894
    .word -816696854, -1024800779, -105525774, -994162544
    .word -14378272, 14500877, 10529006, 14668060
    .word -920321725, 928169402, 673938632, 938870420
    .word 2269872, 4711250, -10669588, 10090928
    .word 145289539, 301556802, -682936978, 645898218
    .word -878186, -11566352, -9039793, -10619470
    .word -56210764, -740336879, -578617367, -679729034
    .word -13682589, 382160, 4043534, 13090077
    .word -875792578, 24461225, 258817762, 837867182
    .word -15930566, 5541186, -6519423, -1754428
    .word -1019680666, 354679189, -417293999, -112297097
    .word 16179053, -6173810, 14852863, 5501183
    .word 1035585775, -395172067, 950699256, 352118685
    .word 3257440, -13137862, -255445, 6244019
    .word 208501606, -840925795, -16350475, 399665991
.Lwntt_ntt_inverse_weights_64:
    .word 1, -6206901, 2899060, 8031498
    .word 64, -397290149, 185562486, 514078610
    .word -11836922, -5084772, 8597020, -13996293
    .word -757655473, -325465128, 550276436, -895872085
    .word 6356706, -13663747, 10089674, -11790682
    .word 406878840, -874586543, 645817952, -754695751
    .word 10946023, -6015232, -6209026, 7281244
    .word 700630977, -385021836, -397426166, 466056494
    .word -12759331, -1648639, -14378272, 10529006
    .word -816696854, -105525774, -920321725, 673938632
    .word 2269872, -10669588, -878186, -9039793
    .word 145289539, -682936978, -56210764, -578617367
    .word -13682589, 4043534, -15930566, -6519423
    .word -875792578, 258817762, -1019680666, -417293999
    .word 16179053, 14852863, 3257440, -255445
    .word 1035585775, 950699256, 208501606, -16350475
.Lwntt_ntt_inverse_weights_32:
    .word 1, 2899060, -11836922, 8597020
    .word 64, 185562486, -757655473, 550276436
    .word 6356706, 10089674, 10946023, -6209026
    .word 406878840, 645817952, 700630977, -397426166
    .word -12759331, -14378272, 2269872, -878186
    .word -816696854, -920321725, 145289539, -56210764
    .word -13682589, -15930566, 16179053, 3257440
    .word -875792578, -1019680666, 1035585775, 208501606
.Lwntt_ntt_inverse_weights_16:
    .word 1, -11836922, 6356706, 10946023
    .word 64, -757655473, 406878840, 700630977
    .word -12759331, 2269872, -13682589, 16179053
    .word -816696854, 145289539, -875792578, 1035585775
.Lwntt_ntt_inverse_weights_8:
    .word 1, 6356706, -12759331, -13682589
    .word 64, 406878840, -816696854, -875792578
.Lwntt_bottom:
    .word 1, 12759331, 1, 12759331
    .word 64, 816696854, 64, 816696854
    .word 1, -12759331, 1, -12759331
    .word 64, -816696854, 64, -816696854
.section .note.GNU-stack,"",%progbits
