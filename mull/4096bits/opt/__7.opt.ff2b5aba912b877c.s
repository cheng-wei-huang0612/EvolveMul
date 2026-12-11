// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: tmp/wide-mul/ntt/4096/trial-0031/__7.sym.s; SHA-256: e4d4ecf5c789a951afbd1aa6da0eb8db71c99ad3e1547be29d6d9cf103f1edf4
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
// Effective configuration: {"allocation_stage": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "allow_renaming": false, "allow_reordering": true, "allow_spills": false, "allow_useless_instructions": true, "architecture_input_binding": "static", "callee_saved_gpr_pool": ["x19", "x20"], "callee_saved_vector_pool": ["v10", "v11", "v12", "v13", "v14", "v15", "v8", "v9"], "fixed_vector_regs": ["v28", "v29", "v30", "v31"], "functional_only": false, "hints": {"order_hint_orig_order": true, "rename_hint_orig_rename": true}, "inputs_are_outputs": false, "memory_output_contract": {"kind": "explicit per-word reads/writes annotations", "meaning": "Metadata-only memory state; no allocated CPU registers or spills", "outputs": ["hint_ntt_x5_0", "hint_ntt_x5_128", "hint_ntt_x5_144", "hint_ntt_x5_16", "hint_ntt_x5_256", "hint_ntt_x5_272", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x5_512", "hint_ntt_x5_528", "hint_ntt_x5_64", "hint_ntt_x5_80", "hint_ntt_x8_0", "hint_ntt_x8_128", "hint_ntt_x8_144", "hint_ntt_x8_16", "hint_ntt_x8_256", "hint_ntt_x8_272", "hint_ntt_x8_32", "hint_ntt_x8_48", "hint_ntt_x8_512", "hint_ntt_x8_528", "hint_ntt_x8_64", "hint_ntt_x8_80"]}, "mode": "window", "outputs": ["hint_ntt_x5_0", "hint_ntt_x5_128", "hint_ntt_x5_144", "hint_ntt_x5_16", "hint_ntt_x5_256", "hint_ntt_x5_272", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x5_512", "hint_ntt_x5_528", "hint_ntt_x5_64", "hint_ntt_x5_80", "hint_ntt_x8_0", "hint_ntt_x8_128", "hint_ntt_x8_144", "hint_ntt_x8_16", "hint_ntt_x8_256", "hint_ntt_x8_272", "hint_ntt_x8_32", "hint_ntt_x8_48", "hint_ntt_x8_512", "hint_ntt_x8_528", "hint_ntt_x8_64", "hint_ntt_x8_80", "v28", "v29", "v30", "v31", "x0", "x1", "x10", "x13", "x14", "x15", "x16", "x2", "x3", "x4", "x5", "x7", "x8", "x9"], "pass_scopes": {"allocation": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}, {"begin": "slothy_zone2_begin", "end": "slothy_zone2_end"}, {"begin": "slothy_zone3_begin", "end": "slothy_zone3_end"}, {"begin": "slothy_zone4_begin", "end": "slothy_zone4_end"}, {"begin": "slothy_zone5_begin", "end": "slothy_zone5_end"}, {"begin": "slothy_zone6_begin", "end": "slothy_zone6_end"}, {"begin": "slothy_zone7_begin", "end": "slothy_zone7_end"}, {"begin": "slothy_zone8_begin", "end": "slothy_zone8_end"}, {"begin": "slothy_zone9_begin", "end": "slothy_zone9_end"}, {"begin": "slothy_zone10_begin", "end": "slothy_zone10_end"}, {"begin": "slothy_zone11_begin", "end": "slothy_zone11_end"}, {"begin": "slothy_zone12_begin", "end": "slothy_zone12_end"}]}, "scheduling": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}, {"begin": "slothy_zone2_begin", "end": "slothy_zone2_end"}, {"begin": "slothy_zone3_begin", "end": "slothy_zone3_end"}, {"begin": "slothy_zone4_begin", "end": "slothy_zone4_end"}, {"begin": "slothy_zone5_begin", "end": "slothy_zone5_end"}, {"begin": "slothy_zone6_begin", "end": "slothy_zone6_end"}, {"begin": "slothy_zone7_begin", "end": "slothy_zone7_end"}, {"begin": "slothy_zone8_begin", "end": "slothy_zone8_end"}, {"begin": "slothy_zone9_begin", "end": "slothy_zone9_end"}, {"begin": "slothy_zone10_begin", "end": "slothy_zone10_end"}, {"begin": "slothy_zone11_begin", "end": "slothy_zone11_end"}, {"begin": "slothy_zone12_begin", "end": "slothy_zone12_end"}]}}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "region_boundary_contract": "Explicit shared register state is reserved and declared live in every region", "region_jobs": 6, "region_live_gprs": ["x10", "x13", "x14", "x15", "x16", "x3", "x4", "x5", "x7", "x8", "x9"], "region_stages": [{"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone1_begin", "slothy_zone1_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone2_begin", "slothy_zone2_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone3_begin", "slothy_zone3_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone4_begin", "slothy_zone4_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone5_begin", "slothy_zone5_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone6_begin", "slothy_zone6_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone7_begin", "slothy_zone7_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone8_begin", "slothy_zone8_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone9_begin", "slothy_zone9_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone10_begin", "slothy_zone10_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone11_begin", "slothy_zone11_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone12_begin", "slothy_zone12_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}], "region_vector_outputs": ["v28", "v29", "v30", "v31"], "regions": [["slothy_zone0_begin", "slothy_zone0_end"], ["slothy_zone1_begin", "slothy_zone1_end"], ["slothy_zone2_begin", "slothy_zone2_end"], ["slothy_zone3_begin", "slothy_zone3_end"], ["slothy_zone4_begin", "slothy_zone4_end"], ["slothy_zone5_begin", "slothy_zone5_end"], ["slothy_zone6_begin", "slothy_zone6_end"], ["slothy_zone7_begin", "slothy_zone7_end"], ["slothy_zone8_begin", "slothy_zone8_end"], ["slothy_zone9_begin", "slothy_zone9_end"], ["slothy_zone10_begin", "slothy_zone10_end"], ["slothy_zone11_begin", "slothy_zone11_end"], ["slothy_zone12_begin", "slothy_zone12_end"]], "reserved_regs": ["flags", "hint_ntt_x5_0", "hint_ntt_x5_128", "hint_ntt_x5_144", "hint_ntt_x5_16", "hint_ntt_x5_256", "hint_ntt_x5_272", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x5_512", "hint_ntt_x5_528", "hint_ntt_x5_64", "hint_ntt_x5_80", "hint_ntt_x8_0", "hint_ntt_x8_128", "hint_ntt_x8_144", "hint_ntt_x8_16", "hint_ntt_x8_256", "hint_ntt_x8_272", "hint_ntt_x8_32", "hint_ntt_x8_48", "hint_ntt_x8_512", "hint_ntt_x8_528", "hint_ntt_x8_64", "hint_ntt_x8_80", "sp", "t0", "t00", "t01", "t02", "t03", "t04", "t05", "t06", "t07", "t0_0", "t0_1", "t0_10", "t0_11", "t0_12", "t0_13", "t0_14", "t0_15", "t0_2", "t0_3", "t0_4", "t0_5", "t0_6", "t0_7", "t0_8", "t0_9", "t1", "t10", "t10_0", "t10_1", "t10_10", "t10_11", "t10_12", "t10_13", "t10_14", "t10_15", "t10_2", "t10_3", "t10_4", "t10_5", "t10_6", "t10_7", "t10_8", "t10_9", "t11", "t11_0", "t11_1", "t11_10", "t11_11", "t11_12", "t11_13", "t11_14", "t11_15", "t11_2", "t11_3", "t11_4", "t11_5", "t11_6", "t11_7", "t11_8", "t11_9", "t12", "t12_0", "t12_1", "t12_10", "t12_11", "t12_12", "t12_13", "t12_14", "t12_15", "t12_2", "t12_3", "t12_4", "t12_5", "t12_6", "t12_7", "t12_8", "t12_9", "t13", "t13_0", "t13_1", "t13_10", "t13_11", "t13_12", "t13_13", "t13_14", "t13_15", "t13_2", "t13_3", "t13_4", "t13_5", "t13_6", "t13_7", "t13_8", "t13_9", "t14", "t14_0", "t14_1", "t14_10", "t14_11", "t14_12", "t14_13", "t14_14", "t14_15", "t14_2", "t14_3", "t14_4", "t14_5", "t14_6", "t14_7", "t14_8", "t14_9", "t15", "t15_0", "t15_1", "t15_10", "t15_11", "t15_12", "t15_13", "t15_14", "t15_15", "t15_2", "t15_3", "t15_4", "t15_5", "t15_6", "t15_7", "t15_8", "t15_9", "t16", "t17", "t18", "t19", "t1_0", "t1_1", "t1_10", "t1_11", "t1_12", "t1_13", "t1_14", "t1_15", "t1_2", "t1_3", "t1_4", "t1_5", "t1_6", "t1_7", "t1_8", "t1_9", "t2", "t20", "t21", "t22", "t23", "t24", "t25", "t26", "t27", "t28", "t29", "t2_0", "t2_1", "t2_10", "t2_11", "t2_12", "t2_13", "t2_14", "t2_15", "t2_2", "t2_3", "t2_4", "t2_5", "t2_6", "t2_7", "t2_8", "t2_9", "t3", "t30", "t31", "t32", "t33", "t34", "t35", "t36", "t37", "t38", "t39", "t3_0", "t3_1", "t3_10", "t3_11", "t3_12", "t3_13", "t3_14", "t3_15", "t3_2", "t3_3", "t3_4", "t3_5", "t3_6", "t3_7", "t3_8", "t3_9", "t4", "t40", "t41", "t42", "t43", "t44", "t45", "t46", "t47", "t48", "t49", "t4_0", "t4_1", "t4_10", "t4_11", "t4_12", "t4_13", "t4_14", "t4_15", "t4_2", "t4_3", "t4_4", "t4_5", "t4_6", "t4_7", "t4_8", "t4_9", "t5", "t50", "t51", "t52", "t53", "t54", "t55", "t56", "t57", "t58", "t59", "t5_0", "t5_1", "t5_10", "t5_11", "t5_12", "t5_13", "t5_14", "t5_15", "t5_2", "t5_3", "t5_4", "t5_5", "t5_6", "t5_7", "t5_8", "t5_9", "t6", "t60", "t61", "t62", "t63", "t64", "t65", "t66", "t67", "t68", "t69", "t6_0", "t6_1", "t6_10", "t6_11", "t6_12", "t6_13", "t6_14", "t6_15", "t6_2", "t6_3", "t6_4", "t6_5", "t6_6", "t6_7", "t6_8", "t6_9", "t7", "t70", "t71", "t72", "t73", "t74", "t75", "t76", "t77", "t78", "t79", "t7_0", "t7_1", "t7_10", "t7_11", "t7_12", "t7_13", "t7_14", "t7_15", "t7_2", "t7_3", "t7_4", "t7_5", "t7_6", "t7_7", "t7_8", "t7_9", "t8", "t80", "t81", "t82", "t83", "t84", "t85", "t86", "t87", "t88", "t89", "t8_0", "t8_1", "t8_10", "t8_11", "t8_12", "t8_13", "t8_14", "t8_15", "t8_2", "t8_3", "t8_4", "t8_5", "t8_6", "t8_7", "t8_8", "t8_9", "t9", "t90", "t91", "t92", "t93", "t94", "t95", "t96", "t97", "t98", "t99", "t9_0", "t9_1", "t9_10", "t9_11", "t9_12", "t9_13", "t9_14", "t9_15", "t9_2", "t9_3", "t9_4", "t9_5", "t9_6", "t9_7", "t9_8", "t9_9", "v28", "v29", "v30", "v31", "x0", "x1", "x10", "x13", "x14", "x15", "x16", "x18", "x2", "x21", "x22", "x23", "x24", "x25", "x26", "x27", "x28", "x29", "x3", "x30", "x4", "x5", "x7", "x8", "x9"], "seed": 42, "selfcheck": true, "selftest": false, "software_pipelining": false, "source_metadata": {"id": "mull_4096bits__7", "note": "The NTT residue and a certified FFT interval give each signed coefficient.", "parent": "mull_4096bits__2", "tags": "ntt, fft, exact-lift, neon"}, "stalls_first_attempt": 32, "timeout_seconds_per_solver_call": 9.0, "variable_size": true, "vector_abi_preservation": "D8-D15 low 64 bits saved outside computation; upper halves are caller-saved under AAPCS64", "window_stage": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}, "workers": 3}
// Selfcheck passed. Callable correctness and speed are recorded in README.md.
// @id: mull_4096bits__7
// @tags: ntt, fft, exact-lift, neon
// @parent: mull_4096bits__2
// @note: The NTT residue and a certified FFT interval give each signed coefficient.
// @wide-recipe: wide-ntt fft-lift u2 parallel-fp twist twin-fp four-cols pair-carry fuse-bias fuse-untwist vec-save
// @region-live-gprs: x3, x4, x5, x7, x8, x9, x10, x13, x14, x15, x16
// @region-live-vectors: v28, v29, v30, v31
// @wide-ntt-neon-pool: d8-d15
// 128 centered base-2^32 digits, 256 points.
// Modulus 16776961; primitive root 2635765; spectrum bound 34110964.
// FFT coefficient error < 6225922; quotient error < 382819/1000000.

.text
.p2align 6
.global mul4096
.type mul4096, %function
mul4096:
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
    sub sp, sp, #1, lsl #12
    sub sp, sp, #2048
    add x3, sp, #0
    add x4, x3, #1024
    add x13, x3, #2048
    add x14, x3, #1, lsl #12
    mov x5, x1
    mov x6, x3
    bl .Lwntt_recenter
    neg x15, x8
    mov x5, x2
    mov x6, x4
    bl .Lwntt_recenter
    neg x16, x8
    bl .Lwntt_fp_twist
    bl .Lwntt_fp_forward_128
    bl .Lwntt_fp_forward_32
    bl .Lwntt_fp_forward_8
    bl .Lwntt_fp_spectral
    bl .Lwntt_fp_inverse_8
    bl .Lwntt_fp_inverse_32
    bl .Lwntt_fp_inverse_128
    adr x7, .Lwntt_constants
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    bl .Lwntt_ntt_first
    bl .Lwntt_ntt_forward_128
    bl .Lwntt_ntt_forward_64
    bl .Lwntt_ntt_forward_32
    bl .Lwntt_ntt_forward_16
    bl .Lwntt_ntt_forward_8
    mov x5, x3
    mov x8, x4
    adr x7, .Lwntt_bottom
    mov x9, #1024
    bl .Lwntt_spectral
    bl .Lwntt_ntt_inverse_8
    bl .Lwntt_ntt_inverse_16
    bl .Lwntt_ntt_inverse_32
    bl .Lwntt_ntt_inverse_64
    bl .Lwntt_ntt_inverse_128
    bl .Lwntt_ntt_inverse_256
    bl .Lwntt_lift
    b .Lwntt_return
.Lwntt_recenter:
    mov x7, #0x8000000080000000
    mov x9, #64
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
    mov x9, #128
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
    str q4, [x11, #1024]
    str q5, [x12, #1024]
    str q2, [x11], #16
    str q3, [x12], #16
    subs x9, x9, #2
    b.ne .Lwntt_fp_twist_loop
    ret
.Lwntt_fp_forward_128:
    mov x5, x13
    mov x6, x14
    mov x9, #1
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
    ldr q0, [x5, #1024]
    ldr q1, [x6, #1024]
    ldr q2, [x5, #1280]
    ldr q3, [x6, #1280]
    ldr q4, [x5, #1536]
    ldr q5, [x6, #1536]
    ldr q6, [x5, #1792]
    ldr q7, [x6, #1792]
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
    str q0, [x5, #1024]
    str q1, [x6, #1024]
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
    str q24, [x5, #1280]
    str q25, [x6, #1280]
    str q26, [x5, #1536]
    str q27, [x6, #1536]
    str q30, [x5, #1792]
    str q31, [x6, #1792]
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
    mov x9, #4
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
    ldr q0, [x5, #1024]
    ldr q1, [x6, #1024]
    ldr q2, [x5, #1088]
    ldr q3, [x6, #1088]
    ldr q4, [x5, #1152]
    ldr q5, [x6, #1152]
    ldr q6, [x5, #1216]
    ldr q7, [x6, #1216]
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
    str q0, [x5, #1024]
    str q1, [x6, #1024]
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
    str q24, [x5, #1088]
    str q25, [x6, #1088]
    str q26, [x5, #1152]
    str q27, [x6, #1152]
    str q30, [x5, #1216]
    str q31, [x6, #1216]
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
    mov x9, #16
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
    ldr q0, [x5, #1024]
    ldr q1, [x6, #1024]
    ldr q2, [x5, #1040]
    ldr q3, [x6, #1040]
    ldr q4, [x5, #1056]
    ldr q5, [x6, #1056]
    ldr q6, [x5, #1072]
    ldr q7, [x6, #1072]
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
    str q0, [x5, #1024]
    str q1, [x6, #1024]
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
    str q24, [x5, #1040]
    str q25, [x6, #1040]
    str q26, [x5, #1056]
    str q27, [x6, #1056]
    str q30, [x5, #1072]
    str q31, [x6, #1072]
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
    add x11, x13, #1024
    add x12, x14, #1024
    mov x9, #32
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
    mov x9, #16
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
    mov x9, #4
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
    mov x9, #1
    adr x11, .Lwntt_twist_weights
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
    ldr q10, [x11]
    ldr q11, [x11, #16]
    fmul v12.2d, v0.2d, v10.2d
    fmul v13.2d, v1.2d, v10.2d
    fmla v12.2d, v1.2d, v11.2d
    fmls v13.2d, v0.2d, v11.2d
    str q12, [x5]
    str q13, [x5, #1024]
    ldr q10, [x11, #512]
    ldr q11, [x11, #528]
    fmul v12.2d, v24.2d, v10.2d
    fmul v13.2d, v25.2d, v10.2d
    fmla v12.2d, v25.2d, v11.2d
    fmls v13.2d, v24.2d, v11.2d
    str q12, [x5, #256]
    str q13, [x5, #1280]
    ldr q10, [x11, #1024]
    ldr q11, [x11, #1040]
    fmul v12.2d, v26.2d, v10.2d
    fmul v13.2d, v27.2d, v10.2d
    fmla v12.2d, v27.2d, v11.2d
    fmls v13.2d, v26.2d, v11.2d
    str q12, [x5, #512]
    str q13, [x5, #1536]
    ldr q10, [x11, #1536]
    ldr q11, [x11, #1552]
    fmul v12.2d, v30.2d, v10.2d
    fmul v13.2d, v31.2d, v10.2d
    fmla v12.2d, v31.2d, v11.2d
    fmls v13.2d, v30.2d, v11.2d
    str q12, [x5, #768]
    str q13, [x5, #1792]
    add x11, x11, #32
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
.Lwntt_ntt_first:
    mov x5, x3
    mov x8, x4
    mov x9, #512
    adr x7, .Lwntt_ntt_forward_weights_256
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
        ldr q15, [x5]                        // *............................. // @slothy:reads=["ntt_x5_0"]
        ldp q18, q1, [x7, #0]                // *.............................
        srshr v8.4S, v15.4S, #24             // *.............................
        mls v15.4S, v8.4S, v28.4S            // *.............................
        sqrdmulh v7.4S, v15.4S, v1.4S        // .*............................
        str q15, [x5]                        // .*............................ // @slothy:writes=["ntt_x5_0"]
        mul v2.4S, v15.4S, v18.4S            // .*............................
        mls v2.4S, v7.4S, v28.4S             // .*............................
        str q2, [x5, #512]                   // ..*........................... // @slothy:writes=["ntt_x5_512"]
        ldr q2, [x8]                         // ..*........................... // @slothy:reads=["ntt_x8_0"]
        srshr v25.4S, v2.4S, #24             // ..*...........................
        mls v2.4S, v25.4S, v28.4S            // ..*...........................
        str q2, [x8]                         // ...*.......................... // @slothy:writes=["ntt_x8_0"]
        sqrdmulh v3.4S, v2.4S, v1.4S         // ...*..........................
        ldp q27, q1, [x7, #32]               // ...*..........................
        mul v25.4S, v2.4S, v18.4S            // ...*..........................
        mls v25.4S, v3.4S, v28.4S            // ....*.........................
        str q25, [x8, #512]                  // ....*......................... // @slothy:writes=["ntt_x8_512"]
        ldr q25, [x5, #16]                   // ....*......................... // @slothy:reads=["ntt_x5_16"]
        srshr v3.4S, v25.4S, #24             // ....*.........................
        mls v25.4S, v3.4S, v28.4S            // .....*........................
        ldr q2, [x8, #16]                    // .....*........................ // @slothy:reads=["ntt_x8_16"]
        srshr v15.4S, v2.4S, #24             // .....*........................
        str q25, [x5, #16]                   // .....*........................ // @slothy:writes=["ntt_x5_16"]
        sqrdmulh v6.4S, v25.4S, v1.4S        // ......*.......................
        mul v8.4S, v25.4S, v27.4S            // ......*.......................
        mls v2.4S, v15.4S, v28.4S            // ......*.......................
        mls v8.4S, v6.4S, v28.4S             // ......*.......................
        str q2, [x8, #16]                    // .......*...................... // @slothy:writes=["ntt_x8_16"]
        mul v15.4S, v2.4S, v27.4S            // .......*......................
        str q8, [x5, #528]                   // .......*...................... // @slothy:writes=["ntt_x5_528"]
        sqrdmulh v4.4S, v2.4S, v1.4S         // .......*......................
        mls v15.4S, v4.4S, v28.4S            // ........*.....................
        str q15, [x8, #528]                  // ........*..................... // @slothy:writes=["ntt_x8_528"]

                                              // ------ cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|-----
        // ldp q18, q1, [x7, #0]              // *..............................
        // ldr q15, [x5]                      // *..............................
        // srshr v8.4S, v15.4S, #24           // *..............................
        // mls v15.4S, v8.4S, v28.4S          // *..............................
        // str q15, [x5]                      // .*.............................
        // mul v2.4S, v15.4S, v18.4S          // .*.............................
        // sqrdmulh v7.4S, v15.4S, v1.4S      // .*.............................
        // mls v2.4S, v7.4S, v28.4S           // .*.............................
        // str q2, [x5, #512]                 // ..*............................
        // ldr q2, [x8]                       // ..*............................
        // srshr v25.4S, v2.4S, #24           // ..*............................
        // mls v2.4S, v25.4S, v28.4S          // ..*............................
        // str q2, [x8]                       // ...*...........................
        // mul v25.4S, v2.4S, v18.4S          // ...*...........................
        // sqrdmulh v3.4S, v2.4S, v1.4S       // ...*...........................
        // mls v25.4S, v3.4S, v28.4S          // ....*..........................
        // str q25, [x8, #512]                // ....*..........................
        // ldp q27, q1, [x7, #32]             // ...*...........................
        // ldr q25, [x5, #16]                 // ....*..........................
        // srshr v3.4S, v25.4S, #24           // ....*..........................
        // mls v25.4S, v3.4S, v28.4S          // .....*.........................
        // str q25, [x5, #16]                 // .....*.........................
        // mul v8.4S, v25.4S, v27.4S          // ......*........................
        // sqrdmulh v6.4S, v25.4S, v1.4S      // ......*........................
        // mls v8.4S, v6.4S, v28.4S           // ......*........................
        // str q8, [x5, #528]                 // .......*.......................
        // ldr q2, [x8, #16]                  // .....*.........................
        // srshr v15.4S, v2.4S, #24           // .....*.........................
        // mls v2.4S, v15.4S, v28.4S          // ......*........................
        // str q2, [x8, #16]                  // .......*.......................
        // mul v15.4S, v2.4S, v27.4S          // .......*.......................
        // sqrdmulh v4.4S, v2.4S, v1.4S       // .......*.......................
        // mls v15.4S, v4.4S, v28.4S          // ........*......................
        // str q15, [x8, #528]                // ........*......................

        slothy_zone0_end:
    add x5, x5, #32
    add x8, x8, #32
    add x7, x7, #64
    subs x9, x9, #32
    b.ne .Lwntt_ntt_first_loop
    ret
.Lwntt_ntt_forward_128:
    mov x5, x3
    mov x9, #2
    mov x8, x4
.Lwntt_ntt_forward_128_group:
    adr x7, .Lwntt_ntt_forward_weights_128
    mov x10, #256
.Lwntt_ntt_forward_128_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone1_begin:
                                               // Instructions:    38
                                               // Expected cycles: 9
                                               // Expected IPC:    4.22
                                               //
                                               // ----- cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|----
        ldr q18, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q7, [x5, #256]                     // *............................. // @slothy:reads=["ntt_x5_256"]
        ldr q13, [x8]                          // *............................. // @slothy:reads=["ntt_x8_0"]
        ldr q17, [x8, #256]                    // *............................. // @slothy:reads=["ntt_x8_256"]
        ldp q2, q8, [x7, #0]                   // .*............................
        add v1.4S, v18.4S, v7.4S               // .*............................
        sub v12.4S, v18.4S, v7.4S              // .*............................
        add v25.4S, v13.4S, v17.4S             // .*............................
        mul v15.4S, v12.4S, v2.4S              // ..*...........................
        str q1, [x5]                           // ..*........................... // @slothy:writes=["ntt_x5_0"]
        sqrdmulh v12.4S, v12.4S, v8.4S         // ..*...........................
        mls v15.4S, v12.4S, v28.4S             // ..*...........................
        str q25, [x8]                          // ...*.......................... // @slothy:writes=["ntt_x8_0"]
        ldp q0, q12, [x7, #32]                 // ...*..........................
        ldr q26, [x5, #272]                    // ...*.......................... // @slothy:reads=["ntt_x5_272"]
        str q15, [x5, #256]                    // ...*.......................... // @slothy:writes=["ntt_x5_256"]
        sub v15.4S, v13.4S, v17.4S             // ....*.........................
        ldr q13, [x5, #16]                     // ....*......................... // @slothy:reads=["ntt_x5_16"]
        sqrdmulh v7.4S, v15.4S, v8.4S          // ....*.........................
        mul v2.4S, v15.4S, v2.4S               // ....*.........................
        add v24.4S, v13.4S, v26.4S             // .....*........................
        sub v27.4S, v13.4S, v26.4S             // .....*........................
        mls v2.4S, v7.4S, v28.4S               // .....*........................
        str q2, [x8, #256]                     // .....*........................ // @slothy:writes=["ntt_x8_256"]
        sqrdmulh v22.4S, v27.4S, v12.4S        // ......*.......................
        str q24, [x5, #16]                     // ......*....................... // @slothy:writes=["ntt_x5_16"]
        ldr q23, [x8, #16]                     // ......*....................... // @slothy:reads=["ntt_x8_16"]
        mul v8.4S, v27.4S, v0.4S               // ......*.......................
        ldr q27, [x8, #272]                    // .......*...................... // @slothy:reads=["ntt_x8_272"]
        mls v8.4S, v22.4S, v28.4S              // .......*......................
        sub v26.4S, v23.4S, v27.4S             // .......*......................
        add v24.4S, v23.4S, v27.4S             // .......*......................
        sqrdmulh v23.4S, v26.4S, v12.4S        // ........*.....................
        str q8, [x5, #272]                     // ........*..................... // @slothy:writes=["ntt_x5_272"]
        mul v15.4S, v26.4S, v0.4S              // ........*.....................
        str q24, [x8, #16]                     // ........*..................... // @slothy:writes=["ntt_x8_16"]
        mls v15.4S, v23.4S, v28.4S             // .........*....................
        str q15, [x8, #272]                    // .........*.................... // @slothy:writes=["ntt_x8_272"]

                                                // ------ cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|-----
        // ldp q2, q8, [x7, #0]                 // .*.............................
        // ldr q18, [x5]                        // *..............................
        // ldr q7, [x5, #256]                   // *..............................
        // add v1.4S, v18.4S, v7.4S             // .*.............................
        // sub v12.4S, v18.4S, v7.4S            // .*.............................
        // mul v15.4S, v12.4S, v2.4S            // ..*............................
        // sqrdmulh v12.4S, v12.4S, v8.4S       // ..*............................
        // mls v15.4S, v12.4S, v28.4S           // ..*............................
        // str q1, [x5]                         // ..*............................
        // str q15, [x5, #256]                  // ...*...........................
        // ldr q13, [x8]                        // *..............................
        // ldr q17, [x8, #256]                  // *..............................
        // add v25.4S, v13.4S, v17.4S           // .*.............................
        // sub v15.4S, v13.4S, v17.4S           // ....*..........................
        // mul v2.4S, v15.4S, v2.4S             // ....*..........................
        // sqrdmulh v7.4S, v15.4S, v8.4S        // ....*..........................
        // mls v2.4S, v7.4S, v28.4S             // .....*.........................
        // str q25, [x8]                        // ...*...........................
        // str q2, [x8, #256]                   // .....*.........................
        // ldp q0, q12, [x7, #32]               // ...*...........................
        // ldr q13, [x5, #16]                   // ....*..........................
        // ldr q26, [x5, #272]                  // ...*...........................
        // add v24.4S, v13.4S, v26.4S           // .....*.........................
        // sub v27.4S, v13.4S, v26.4S           // .....*.........................
        // mul v8.4S, v27.4S, v0.4S             // ......*........................
        // sqrdmulh v22.4S, v27.4S, v12.4S      // ......*........................
        // mls v8.4S, v22.4S, v28.4S            // .......*.......................
        // str q24, [x5, #16]                   // ......*........................
        // str q8, [x5, #272]                   // ........*......................
        // ldr q23, [x8, #16]                   // ......*........................
        // ldr q27, [x8, #272]                  // .......*.......................
        // add v24.4S, v23.4S, v27.4S           // .......*.......................
        // sub v26.4S, v23.4S, v27.4S           // .......*.......................
        // mul v15.4S, v26.4S, v0.4S            // ........*......................
        // sqrdmulh v23.4S, v26.4S, v12.4S      // ........*......................
        // mls v15.4S, v23.4S, v28.4S           // .........*.....................
        // str q24, [x8, #16]                   // ........*......................
        // str q15, [x8, #272]                  // .........*.....................

        slothy_zone1_end:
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
    mov x9, #4
    mov x8, x4
.Lwntt_ntt_forward_64_group:
    adr x7, .Lwntt_ntt_forward_weights_64
    mov x10, #128
.Lwntt_ntt_forward_64_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone2_begin:
                                               // Instructions:    38
                                               // Expected cycles: 9
                                               // Expected IPC:    4.22
                                               //
                                               // ----- cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|----
        ldr q18, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q7, [x5, #128]                     // *............................. // @slothy:reads=["ntt_x5_128"]
        ldr q13, [x8]                          // *............................. // @slothy:reads=["ntt_x8_0"]
        ldr q17, [x8, #128]                    // *............................. // @slothy:reads=["ntt_x8_128"]
        ldp q2, q8, [x7, #0]                   // .*............................
        add v1.4S, v18.4S, v7.4S               // .*............................
        sub v12.4S, v18.4S, v7.4S              // .*............................
        add v25.4S, v13.4S, v17.4S             // .*............................
        mul v15.4S, v12.4S, v2.4S              // ..*...........................
        str q1, [x5]                           // ..*........................... // @slothy:writes=["ntt_x5_0"]
        sqrdmulh v12.4S, v12.4S, v8.4S         // ..*...........................
        mls v15.4S, v12.4S, v28.4S             // ..*...........................
        str q25, [x8]                          // ...*.......................... // @slothy:writes=["ntt_x8_0"]
        ldp q0, q12, [x7, #32]                 // ...*..........................
        ldr q26, [x5, #144]                    // ...*.......................... // @slothy:reads=["ntt_x5_144"]
        str q15, [x5, #128]                    // ...*.......................... // @slothy:writes=["ntt_x5_128"]
        sub v15.4S, v13.4S, v17.4S             // ....*.........................
        ldr q13, [x5, #16]                     // ....*......................... // @slothy:reads=["ntt_x5_16"]
        sqrdmulh v7.4S, v15.4S, v8.4S          // ....*.........................
        mul v2.4S, v15.4S, v2.4S               // ....*.........................
        add v24.4S, v13.4S, v26.4S             // .....*........................
        sub v27.4S, v13.4S, v26.4S             // .....*........................
        mls v2.4S, v7.4S, v28.4S               // .....*........................
        sqrdmulh v22.4S, v27.4S, v12.4S        // .....*........................
        str q24, [x5, #16]                     // ......*....................... // @slothy:writes=["ntt_x5_16"]
        ldr q23, [x8, #16]                     // ......*....................... // @slothy:reads=["ntt_x8_16"]
        str q2, [x8, #128]                     // ......*....................... // @slothy:writes=["ntt_x8_128"]
        mul v8.4S, v27.4S, v0.4S               // ......*.......................
        ldr q27, [x8, #144]                    // .......*...................... // @slothy:reads=["ntt_x8_144"]
        mls v8.4S, v22.4S, v28.4S              // .......*......................
        sub v26.4S, v23.4S, v27.4S             // .......*......................
        add v24.4S, v23.4S, v27.4S             // .......*......................
        mul v15.4S, v26.4S, v0.4S              // ........*.....................
        str q8, [x5, #144]                     // ........*..................... // @slothy:writes=["ntt_x5_144"]
        sqrdmulh v23.4S, v26.4S, v12.4S        // ........*.....................
        str q24, [x8, #16]                     // ........*..................... // @slothy:writes=["ntt_x8_16"]
        mls v15.4S, v23.4S, v28.4S             // .........*....................
        str q15, [x8, #144]                    // .........*.................... // @slothy:writes=["ntt_x8_144"]

                                                // ------ cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|-----
        // ldp q2, q8, [x7, #0]                 // .*.............................
        // ldr q18, [x5]                        // *..............................
        // ldr q7, [x5, #128]                   // *..............................
        // add v1.4S, v18.4S, v7.4S             // .*.............................
        // sub v12.4S, v18.4S, v7.4S            // .*.............................
        // mul v15.4S, v12.4S, v2.4S            // ..*............................
        // sqrdmulh v12.4S, v12.4S, v8.4S       // ..*............................
        // mls v15.4S, v12.4S, v28.4S           // ..*............................
        // str q1, [x5]                         // ..*............................
        // str q15, [x5, #128]                  // ...*...........................
        // ldr q13, [x8]                        // *..............................
        // ldr q17, [x8, #128]                  // *..............................
        // add v25.4S, v13.4S, v17.4S           // .*.............................
        // sub v15.4S, v13.4S, v17.4S           // ....*..........................
        // mul v2.4S, v15.4S, v2.4S             // ....*..........................
        // sqrdmulh v7.4S, v15.4S, v8.4S        // ....*..........................
        // mls v2.4S, v7.4S, v28.4S             // .....*.........................
        // str q25, [x8]                        // ...*...........................
        // str q2, [x8, #128]                   // ......*........................
        // ldp q0, q12, [x7, #32]               // ...*...........................
        // ldr q13, [x5, #16]                   // ....*..........................
        // ldr q26, [x5, #144]                  // ...*...........................
        // add v24.4S, v13.4S, v26.4S           // .....*.........................
        // sub v27.4S, v13.4S, v26.4S           // .....*.........................
        // mul v8.4S, v27.4S, v0.4S             // ......*........................
        // sqrdmulh v22.4S, v27.4S, v12.4S      // .....*.........................
        // mls v8.4S, v22.4S, v28.4S            // .......*.......................
        // str q24, [x5, #16]                   // ......*........................
        // str q8, [x5, #144]                   // ........*......................
        // ldr q23, [x8, #16]                   // ......*........................
        // ldr q27, [x8, #144]                  // .......*.......................
        // add v24.4S, v23.4S, v27.4S           // .......*.......................
        // sub v26.4S, v23.4S, v27.4S           // .......*.......................
        // mul v15.4S, v26.4S, v0.4S            // ........*......................
        // sqrdmulh v23.4S, v26.4S, v12.4S      // ........*......................
        // mls v15.4S, v23.4S, v28.4S           // .........*.....................
        // str q24, [x8, #16]                   // ........*......................
        // str q15, [x8, #144]                  // .........*.....................

        slothy_zone2_end:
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
    mov x9, #8
    mov x8, x4
.Lwntt_ntt_forward_32_group:
    adr x7, .Lwntt_ntt_forward_weights_32
    mov x10, #64
.Lwntt_ntt_forward_32_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone3_begin:
                                              // Instructions:    46
                                              // Expected cycles: 11
                                              // Expected IPC:    4.18
                                              //
                                              // ----- cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|----
        ldr q17, [x5, #64]                    // *............................. // @slothy:reads=["ntt_x5_64"]
        ldr q2, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q4, [x8, #64]                     // *............................. // @slothy:reads=["ntt_x8_64"]
        ldp q1, q25, [x7, #0]                 // *.............................
        add v15.4S, v2.4S, v17.4S             // .*............................
        sub v3.4S, v2.4S, v17.4S              // .*............................
        srshr v13.4S, v15.4S, #24             // .*............................
        sqrdmulh v26.4S, v3.4S, v25.4S        // .*............................
        mul v2.4S, v3.4S, v1.4S               // ..*...........................
        mls v15.4S, v13.4S, v28.4S            // ..*...........................
        mls v2.4S, v26.4S, v28.4S             // ..*...........................
        ldr q26, [x8]                         // ..*........................... // @slothy:reads=["ntt_x8_0"]
        str q15, [x5]                         // ...*.......................... // @slothy:writes=["ntt_x5_0"]
        add v18.4S, v26.4S, v4.4S             // ...*..........................
        ldp q17, q6, [x7, #32]                // ...*..........................
        sub v26.4S, v26.4S, v4.4S             // ...*..........................
        srshr v4.4S, v18.4S, #24              // ....*.........................
        str q2, [x5, #64]                     // ....*......................... // @slothy:writes=["ntt_x5_64"]
        ldr q14, [x5, #16]                    // ....*......................... // @slothy:reads=["ntt_x5_16"]
        ldr q24, [x5, #80]                    // ....*......................... // @slothy:reads=["ntt_x5_80"]
        sqrdmulh v7.4S, v26.4S, v25.4S        // .....*........................
        mls v18.4S, v4.4S, v28.4S             // .....*........................
        add v8.4S, v14.4S, v24.4S             // .....*........................
        mul v15.4S, v26.4S, v1.4S             // .....*........................
        mls v15.4S, v7.4S, v28.4S             // ......*.......................
        str q18, [x8]                         // ......*....................... // @slothy:writes=["ntt_x8_0"]
        sub v10.4S, v14.4S, v24.4S            // ......*.......................
        str q15, [x8, #64]                    // ......*....................... // @slothy:writes=["ntt_x8_64"]
        mul v2.4S, v10.4S, v17.4S             // .......*......................
        srshr v4.4S, v8.4S, #24               // .......*......................
        ldr q22, [x8, #16]                    // .......*...................... // @slothy:reads=["ntt_x8_16"]
        ldr q18, [x8, #80]                    // .......*...................... // @slothy:reads=["ntt_x8_80"]
        sqrdmulh v15.4S, v10.4S, v6.4S        // ........*.....................
        mls v8.4S, v4.4S, v28.4S              // ........*.....................
        sub v5.4S, v22.4S, v18.4S             // ........*.....................
        mul v7.4S, v5.4S, v17.4S              // ........*.....................
        mls v2.4S, v15.4S, v28.4S             // .........*....................
        add v15.4S, v22.4S, v18.4S            // .........*....................
        str q8, [x5, #16]                     // .........*.................... // @slothy:writes=["ntt_x5_16"]
        sqrdmulh v17.4S, v5.4S, v6.4S         // .........*....................
        srshr v3.4S, v15.4S, #24              // ..........*...................
        str q2, [x5, #80]                     // ..........*................... // @slothy:writes=["ntt_x5_80"]
        mls v7.4S, v17.4S, v28.4S             // ..........*...................
        mls v15.4S, v3.4S, v28.4S             // ..........*...................
        str q7, [x8, #80]                     // ...........*.................. // @slothy:writes=["ntt_x8_80"]
        str q15, [x8, #16]                    // ...........*.................. // @slothy:writes=["ntt_x8_16"]

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ldp q1, q25, [x7, #0]               // *..............................
        // ldr q2, [x5]                        // *..............................
        // ldr q17, [x5, #64]                  // *..............................
        // add v15.4S, v2.4S, v17.4S           // .*.............................
        // sub v3.4S, v2.4S, v17.4S            // .*.............................
        // mul v2.4S, v3.4S, v1.4S             // ..*............................
        // sqrdmulh v26.4S, v3.4S, v25.4S      // .*.............................
        // mls v2.4S, v26.4S, v28.4S           // ..*............................
        // srshr v13.4S, v15.4S, #24           // .*.............................
        // mls v15.4S, v13.4S, v28.4S          // ..*............................
        // str q15, [x5]                       // ...*...........................
        // str q2, [x5, #64]                   // ....*..........................
        // ldr q26, [x8]                       // ..*............................
        // ldr q4, [x8, #64]                   // *..............................
        // add v18.4S, v26.4S, v4.4S           // ...*...........................
        // sub v26.4S, v26.4S, v4.4S           // ...*...........................
        // mul v15.4S, v26.4S, v1.4S           // .....*.........................
        // sqrdmulh v7.4S, v26.4S, v25.4S      // .....*.........................
        // mls v15.4S, v7.4S, v28.4S           // ......*........................
        // srshr v4.4S, v18.4S, #24            // ....*..........................
        // mls v18.4S, v4.4S, v28.4S           // .....*.........................
        // str q18, [x8]                       // ......*........................
        // str q15, [x8, #64]                  // ......*........................
        // ldp q17, q6, [x7, #32]              // ...*...........................
        // ldr q14, [x5, #16]                  // ....*..........................
        // ldr q24, [x5, #80]                  // ....*..........................
        // add v8.4S, v14.4S, v24.4S           // .....*.........................
        // sub v10.4S, v14.4S, v24.4S          // ......*........................
        // mul v2.4S, v10.4S, v17.4S           // .......*.......................
        // sqrdmulh v15.4S, v10.4S, v6.4S      // ........*......................
        // mls v2.4S, v15.4S, v28.4S           // .........*.....................
        // srshr v4.4S, v8.4S, #24             // .......*.......................
        // mls v8.4S, v4.4S, v28.4S            // ........*......................
        // str q8, [x5, #16]                   // .........*.....................
        // str q2, [x5, #80]                   // ..........*....................
        // ldr q22, [x8, #16]                  // .......*.......................
        // ldr q18, [x8, #80]                  // .......*.......................
        // add v15.4S, v22.4S, v18.4S          // .........*.....................
        // sub v5.4S, v22.4S, v18.4S           // ........*......................
        // mul v7.4S, v5.4S, v17.4S            // ........*......................
        // sqrdmulh v17.4S, v5.4S, v6.4S       // .........*.....................
        // mls v7.4S, v17.4S, v28.4S           // ..........*....................
        // srshr v3.4S, v15.4S, #24            // ..........*....................
        // mls v15.4S, v3.4S, v28.4S           // ..........*....................
        // str q15, [x8, #16]                  // ...........*...................
        // str q7, [x8, #80]                   // ...........*...................

        slothy_zone3_end:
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
    mov x9, #16
    mov x8, x4
.Lwntt_ntt_forward_16_group:
    adr x7, .Lwntt_ntt_forward_weights_16
    mov x10, #32
.Lwntt_ntt_forward_16_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone4_begin:
                                               // Instructions:    38
                                               // Expected cycles: 9
                                               // Expected IPC:    4.22
                                               //
                                               // ----- cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|----
        ldr q7, [x5, #32]                      // *............................. // @slothy:reads=["ntt_x5_32"]
        ldr q18, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q13, [x8]                          // *............................. // @slothy:reads=["ntt_x8_0"]
        ldr q17, [x8, #32]                     // *............................. // @slothy:reads=["ntt_x8_32"]
        ldp q2, q8, [x7, #0]                   // .*............................
        sub v12.4S, v18.4S, v7.4S              // .*............................
        add v1.4S, v18.4S, v7.4S               // .*............................
        add v25.4S, v13.4S, v17.4S             // .*............................
        mul v15.4S, v12.4S, v2.4S              // ..*...........................
        str q1, [x5]                           // ..*........................... // @slothy:writes=["ntt_x5_0"]
        sqrdmulh v12.4S, v12.4S, v8.4S         // ..*...........................
        mls v15.4S, v12.4S, v28.4S             // ..*...........................
        str q25, [x8]                          // ...*.......................... // @slothy:writes=["ntt_x8_0"]
        ldp q0, q12, [x7, #32]                 // ...*..........................
        ldr q26, [x5, #48]                     // ...*.......................... // @slothy:reads=["ntt_x5_48"]
        str q15, [x5, #32]                     // ...*.......................... // @slothy:writes=["ntt_x5_32"]
        sub v15.4S, v13.4S, v17.4S             // ....*.........................
        ldr q13, [x5, #16]                     // ....*......................... // @slothy:reads=["ntt_x5_16"]
        sqrdmulh v7.4S, v15.4S, v8.4S          // ....*.........................
        mul v2.4S, v15.4S, v2.4S               // ....*.........................
        add v24.4S, v13.4S, v26.4S             // .....*........................
        sub v27.4S, v13.4S, v26.4S             // .....*........................
        mls v2.4S, v7.4S, v28.4S               // .....*........................
        sqrdmulh v22.4S, v27.4S, v12.4S        // .....*........................
        str q24, [x5, #16]                     // ......*....................... // @slothy:writes=["ntt_x5_16"]
        ldr q23, [x8, #16]                     // ......*....................... // @slothy:reads=["ntt_x8_16"]
        str q2, [x8, #32]                      // ......*....................... // @slothy:writes=["ntt_x8_32"]
        mul v8.4S, v27.4S, v0.4S               // ......*.......................
        ldr q27, [x8, #48]                     // .......*...................... // @slothy:reads=["ntt_x8_48"]
        mls v8.4S, v22.4S, v28.4S              // .......*......................
        sub v26.4S, v23.4S, v27.4S             // .......*......................
        add v24.4S, v23.4S, v27.4S             // .......*......................
        mul v15.4S, v26.4S, v0.4S              // ........*.....................
        str q8, [x5, #48]                      // ........*..................... // @slothy:writes=["ntt_x5_48"]
        sqrdmulh v23.4S, v26.4S, v12.4S        // ........*.....................
        str q24, [x8, #16]                     // ........*..................... // @slothy:writes=["ntt_x8_16"]
        mls v15.4S, v23.4S, v28.4S             // .........*....................
        str q15, [x8, #48]                     // .........*.................... // @slothy:writes=["ntt_x8_48"]

                                                // ------ cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|-----
        // ldp q2, q8, [x7, #0]                 // .*.............................
        // ldr q18, [x5]                        // *..............................
        // ldr q7, [x5, #32]                    // *..............................
        // add v1.4S, v18.4S, v7.4S             // .*.............................
        // sub v12.4S, v18.4S, v7.4S            // .*.............................
        // mul v15.4S, v12.4S, v2.4S            // ..*............................
        // sqrdmulh v12.4S, v12.4S, v8.4S       // ..*............................
        // mls v15.4S, v12.4S, v28.4S           // ..*............................
        // str q1, [x5]                         // ..*............................
        // str q15, [x5, #32]                   // ...*...........................
        // ldr q13, [x8]                        // *..............................
        // ldr q17, [x8, #32]                   // *..............................
        // add v25.4S, v13.4S, v17.4S           // .*.............................
        // sub v15.4S, v13.4S, v17.4S           // ....*..........................
        // mul v2.4S, v15.4S, v2.4S             // ....*..........................
        // sqrdmulh v7.4S, v15.4S, v8.4S        // ....*..........................
        // mls v2.4S, v7.4S, v28.4S             // .....*.........................
        // str q25, [x8]                        // ...*...........................
        // str q2, [x8, #32]                    // ......*........................
        // ldp q0, q12, [x7, #32]               // ...*...........................
        // ldr q13, [x5, #16]                   // ....*..........................
        // ldr q26, [x5, #48]                   // ...*...........................
        // add v24.4S, v13.4S, v26.4S           // .....*.........................
        // sub v27.4S, v13.4S, v26.4S           // .....*.........................
        // mul v8.4S, v27.4S, v0.4S             // ......*........................
        // sqrdmulh v22.4S, v27.4S, v12.4S      // .....*.........................
        // mls v8.4S, v22.4S, v28.4S            // .......*.......................
        // str q24, [x5, #16]                   // ......*........................
        // str q8, [x5, #48]                    // ........*......................
        // ldr q23, [x8, #16]                   // ......*........................
        // ldr q27, [x8, #48]                   // .......*.......................
        // add v24.4S, v23.4S, v27.4S           // .......*.......................
        // sub v26.4S, v23.4S, v27.4S           // .......*.......................
        // mul v15.4S, v26.4S, v0.4S            // ........*......................
        // sqrdmulh v23.4S, v26.4S, v12.4S      // ........*......................
        // mls v15.4S, v23.4S, v28.4S           // .........*.....................
        // str q24, [x8, #16]                   // ........*......................
        // str q15, [x8, #48]                   // .........*.....................

        slothy_zone4_end:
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
    mov x9, #32
    mov x8, x4
.Lwntt_ntt_forward_8_group:
    adr x7, .Lwntt_ntt_forward_weights_8
    mov x10, #16
.Lwntt_ntt_forward_8_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone5_begin:
                                               // Instructions:    23
                                               // Expected cycles: 5
                                               // Expected IPC:    4.60
                                               //
                                               // ----- cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|----
        ldr q7, [x5, #16]                      // *............................. // @slothy:reads=["ntt_x5_16"]
        ldr q18, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldp q2, q25, [x7, #0]                  // *.............................
        sub v17.4S, v18.4S, v7.4S              // *.............................
        add v15.4S, v18.4S, v7.4S              // .*............................
        sqrdmulh v1.4S, v17.4S, v25.4S         // .*............................
        mul v8.4S, v17.4S, v2.4S               // .*............................
        mls v8.4S, v1.4S, v28.4S               // .*............................
        srshr v13.4S, v15.4S, #24              // ..*...........................
        ldr q18, [x8]                          // ..*........................... // @slothy:reads=["ntt_x8_0"]
        mls v15.4S, v13.4S, v28.4S             // ..*...........................
        str q8, [x5, #16]                      // ..*........................... // @slothy:writes=["ntt_x5_16"]
        ldr q8, [x8, #16]                      // ...*.......................... // @slothy:reads=["ntt_x8_16"]
        str q15, [x5]                          // ...*.......................... // @slothy:writes=["ntt_x5_0"]
        add v15.4S, v18.4S, v8.4S              // ...*..........................
        sub v13.4S, v18.4S, v8.4S              // ...*..........................
        sqrdmulh v25.4S, v13.4S, v25.4S        // ....*.........................
        srshr v6.4S, v15.4S, #24               // ....*.........................
        mul v18.4S, v13.4S, v2.4S              // ....*.........................
        mls v15.4S, v6.4S, v28.4S              // ....*.........................
        mls v18.4S, v25.4S, v28.4S             // .....*........................
        str q15, [x8]                          // .....*........................ // @slothy:writes=["ntt_x8_0"]
        str q18, [x8, #16]                     // .....*........................ // @slothy:writes=["ntt_x8_16"]

                                                // ------ cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|-----
        // ldp q2, q25, [x7, #0]                // *..............................
        // ldr q18, [x5]                        // *..............................
        // ldr q7, [x5, #16]                    // *..............................
        // add v15.4S, v18.4S, v7.4S            // .*.............................
        // sub v17.4S, v18.4S, v7.4S            // *..............................
        // mul v8.4S, v17.4S, v2.4S             // .*.............................
        // sqrdmulh v1.4S, v17.4S, v25.4S       // .*.............................
        // mls v8.4S, v1.4S, v28.4S             // .*.............................
        // srshr v13.4S, v15.4S, #24            // ..*............................
        // mls v15.4S, v13.4S, v28.4S           // ..*............................
        // str q15, [x5]                        // ...*...........................
        // str q8, [x5, #16]                    // ..*............................
        // ldr q18, [x8]                        // ..*............................
        // ldr q8, [x8, #16]                    // ...*...........................
        // add v15.4S, v18.4S, v8.4S            // ...*...........................
        // sub v13.4S, v18.4S, v8.4S            // ...*...........................
        // mul v18.4S, v13.4S, v2.4S            // ....*..........................
        // sqrdmulh v25.4S, v13.4S, v25.4S      // ....*..........................
        // mls v18.4S, v25.4S, v28.4S           // .....*.........................
        // srshr v6.4S, v15.4S, #24             // ....*..........................
        // mls v15.4S, v6.4S, v28.4S            // ....*..........................
        // str q15, [x8]                        // .....*.........................
        // str q18, [x8, #16]                   // .....*.........................

        slothy_zone5_end:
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
        slothy_zone6_begin:
                                                      // Instructions:    58
                                                      // Expected cycles: 14
                                                      // Expected IPC:    4.14
                                                      //
                                                      // ----- cycle (expected) ------>
                                                      // 0                        25
                                                      // |------------------------|----
        ldp q16, q23, [x7, #0]                        // *.............................
        ld4 {v5.4S, v6.4S, v7.4S, v8.4S}, [x5]        // *............................. // @slothy:reads=["ntt_x5_0", "ntt_x5_16", "ntt_x5_32", "ntt_x5_48"]
        add v10.4S, v5.4S, v7.4S                      // *.............................
        sub v0.4S, v6.4S, v8.4S                       // *.............................
        add v19.4S, v6.4S, v8.4S                      // .*............................
        sub v11.4S, v5.4S, v7.4S                      // .*............................
        mul v5.4S, v0.4S, v16.S[1]                    // .*............................
        add v21.4S, v10.4S, v19.4S                    // .*............................
        sqrdmulh v0.4S, v0.4S, v23.S[1]               // ..*...........................
        sub v27.4S, v10.4S, v19.4S                    // ..*...........................
        mls v5.4S, v0.4S, v28.4S                      // ..*...........................
        ld4 {v0.4S, v1.4S, v2.4S, v3.4S}, [x8]        // ..*........................... // @slothy:reads=["ntt_x8_0", "ntt_x8_16", "ntt_x8_32", "ntt_x8_48"]
        add v19.4S, v0.4S, v2.4S                      // ...*..........................
        sub v10.4S, v0.4S, v2.4S                      // ...*..........................
        add v22.4S, v11.4S, v5.4S                     // ...*..........................
        sub v0.4S, v1.4S, v3.4S                       // ...*..........................
        sub v14.4S, v11.4S, v5.4S                     // ....*.........................
        add v11.4S, v1.4S, v3.4S                      // ....*.........................
        mul v5.4S, v0.4S, v16.S[1]                    // ....*.........................
        sqrdmulh v0.4S, v0.4S, v23.S[1]               // ....*.........................
        mls v5.4S, v0.4S, v28.4S                      // .....*........................
        add v0.4S, v19.4S, v11.4S                     // .....*........................
        sub v19.4S, v19.4S, v11.4S                    // .....*........................
        add v11.4S, v10.4S, v5.4S                     // .....*........................
        sub v23.4S, v10.4S, v5.4S                     // ......*.......................
        sqdmulh v5.4S, v21.4S, v0.4S                  // ......*.......................
        mul v0.4S, v0.4S, v29.4S                      // ......*.......................
        mul v0.4S, v0.4S, v21.4S                      // ......*.......................
        sqdmulh v0.4S, v0.4S, v28.4S                  // .......*......................
        shsub v10.4S, v5.4S, v0.4S                    // .......*......................
        mul v0.4S, v19.4S, v29.4S                     // .......*......................
        sqdmulh v5.4S, v27.4S, v19.4S                 // .......*......................
        mul v0.4S, v0.4S, v27.4S                      // ........*.....................
        sqdmulh v0.4S, v0.4S, v28.4S                  // ........*.....................
        shsub v19.4S, v5.4S, v0.4S                    // ........*.....................
        mul v0.4S, v11.4S, v29.4S                     // ........*.....................
        sqdmulh v5.4S, v22.4S, v11.4S                 // .........*....................
        mul v0.4S, v0.4S, v22.4S                      // .........*....................
        sqdmulh v0.4S, v0.4S, v28.4S                  // .........*....................
        shsub v11.4S, v5.4S, v0.4S                    // .........*....................
        mul v0.4S, v23.4S, v29.4S                     // ..........*...................
        sqdmulh v5.4S, v14.4S, v23.4S                 // ..........*...................
        add v23.4S, v10.4S, v19.4S                    // ..........*...................
        sub v10.4S, v10.4S, v19.4S                    // ..........*...................
        mul v0.4S, v0.4S, v14.4S                      // ...........*..................
        sqdmulh v0.4S, v0.4S, v28.4S                  // ...........*..................
        shsub v0.4S, v5.4S, v0.4S                     // ...........*..................
        add v19.4S, v11.4S, v0.4S                     // ...........*..................
        sub v11.4S, v11.4S, v0.4S                     // ............*.................
        ldp q5, q0, [x7, #32]                         // ............*.................
        sqrdmulh v0.4S, v11.4S, v0.S[1]               // ............*.................
        mul v5.4S, v11.4S, v5.S[1]                    // ............*.................
        mls v5.4S, v0.4S, v28.4S                      // .............*................
        add v0.4S, v23.4S, v19.4S                     // .............*................
        sub v2.4S, v23.4S, v19.4S                     // .............*................
        add v1.4S, v10.4S, v5.4S                      // .............*................
        sub v3.4S, v10.4S, v5.4S                      // ..............*...............
        st4 {v0.4S, v1.4S, v2.4S, v3.4S}, [x5]        // ..............*............... // @slothy:writes=["ntt_x5_0", "ntt_x5_16", "ntt_x5_32", "ntt_x5_48"]

                                                       // ------ cycle (expected) ------>
                                                       // 0                        25
                                                       // |------------------------|-----
        // ld4 {v5.4S, v6.4S, v7.4S, v8.4S}, [x5]      // *..............................
        // add v10.4S, v5.4S, v7.4S                    // *..............................
        // add v19.4S, v6.4S, v8.4S                    // .*.............................
        // sub v11.4S, v5.4S, v7.4S                    // .*.............................
        // sub v0.4S, v6.4S, v8.4S                     // *..............................
        // ldp q16, q23, [x7, #0]                      // *..............................
        // mul v5.4S, v0.4S, v16.S[1]                  // .*.............................
        // sqrdmulh v0.4S, v0.4S, v23.S[1]             // ..*............................
        // mls v5.4S, v0.4S, v28.4S                    // ..*............................
        // add v21.4S, v10.4S, v19.4S                  // .*.............................
        // sub v27.4S, v10.4S, v19.4S                  // ..*............................
        // add v22.4S, v11.4S, v5.4S                   // ...*...........................
        // sub v14.4S, v11.4S, v5.4S                   // ....*..........................
        // ld4 {v0.4S, v1.4S, v2.4S, v3.4S}, [x8]      // ..*............................
        // add v19.4S, v0.4S, v2.4S                    // ...*...........................
        // add v11.4S, v1.4S, v3.4S                    // ....*..........................
        // sub v10.4S, v0.4S, v2.4S                    // ...*...........................
        // sub v0.4S, v1.4S, v3.4S                     // ...*...........................
        // mul v5.4S, v0.4S, v16.S[1]                  // ....*..........................
        // sqrdmulh v0.4S, v0.4S, v23.S[1]             // ....*..........................
        // mls v5.4S, v0.4S, v28.4S                    // .....*.........................
        // add v0.4S, v19.4S, v11.4S                   // .....*.........................
        // sub v19.4S, v19.4S, v11.4S                  // .....*.........................
        // add v11.4S, v10.4S, v5.4S                   // .....*.........................
        // sub v23.4S, v10.4S, v5.4S                   // ......*........................
        // sqdmulh v5.4S, v21.4S, v0.4S                // ......*........................
        // mul v0.4S, v0.4S, v29.4S                    // ......*........................
        // mul v0.4S, v0.4S, v21.4S                    // ......*........................
        // sqdmulh v0.4S, v0.4S, v28.4S                // .......*.......................
        // shsub v10.4S, v5.4S, v0.4S                  // .......*.......................
        // sqdmulh v5.4S, v27.4S, v19.4S               // .......*.......................
        // mul v0.4S, v19.4S, v29.4S                   // .......*.......................
        // mul v0.4S, v0.4S, v27.4S                    // ........*......................
        // sqdmulh v0.4S, v0.4S, v28.4S                // ........*......................
        // shsub v19.4S, v5.4S, v0.4S                  // ........*......................
        // sqdmulh v5.4S, v22.4S, v11.4S               // .........*.....................
        // mul v0.4S, v11.4S, v29.4S                   // ........*......................
        // mul v0.4S, v0.4S, v22.4S                    // .........*.....................
        // sqdmulh v0.4S, v0.4S, v28.4S                // .........*.....................
        // shsub v11.4S, v5.4S, v0.4S                  // .........*.....................
        // sqdmulh v5.4S, v14.4S, v23.4S               // ..........*....................
        // mul v0.4S, v23.4S, v29.4S                   // ..........*....................
        // mul v0.4S, v0.4S, v14.4S                    // ...........*...................
        // sqdmulh v0.4S, v0.4S, v28.4S                // ...........*...................
        // shsub v0.4S, v5.4S, v0.4S                   // ...........*...................
        // add v23.4S, v10.4S, v19.4S                  // ..........*....................
        // sub v10.4S, v10.4S, v19.4S                  // ..........*....................
        // add v19.4S, v11.4S, v0.4S                   // ...........*...................
        // sub v11.4S, v11.4S, v0.4S                   // ............*..................
        // ldp q5, q0, [x7, #32]                       // ............*..................
        // mul v5.4S, v11.4S, v5.S[1]                  // ............*..................
        // sqrdmulh v0.4S, v11.4S, v0.S[1]             // ............*..................
        // mls v5.4S, v0.4S, v28.4S                    // .............*.................
        // add v0.4S, v23.4S, v19.4S                   // .............*.................
        // add v1.4S, v10.4S, v5.4S                    // .............*.................
        // sub v2.4S, v23.4S, v19.4S                   // .............*.................
        // sub v3.4S, v10.4S, v5.4S                    // ..............*................
        // st4 {v0.4S, v1.4S, v2.4S, v3.4S}, [x5]      // ..............*................

        slothy_zone6_end:
    add x5, x5, #64
    add x8, x8, #64
    subs x9, x9, #64
    b.ne .Lwntt_spectral_loop
    ret
.Lwntt_ntt_inverse_8:
    mov x5, x3
    mov x9, #32
.Lwntt_ntt_inverse_8_group:
    adr x7, .Lwntt_ntt_inverse_weights_8
    mov x10, #16
.Lwntt_ntt_inverse_8_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone7_begin:
                                               // Instructions:    10
                                               // Expected cycles: 2
                                               // Expected IPC:    5.00
                                               //
                                               // ----- cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|----
        ldp q15, q18, [x7, #0]                 // *.............................
        ldr q8, [x5]                           // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q25, [x5, #16]                     // *............................. // @slothy:reads=["ntt_x5_16"]
        mul v15.4S, v25.4S, v15.4S             // *.............................
        sqrdmulh v25.4S, v25.4S, v18.4S        // .*............................
        mls v15.4S, v25.4S, v28.4S             // .*............................
        add v25.4S, v8.4S, v15.4S              // .*............................
        sub v15.4S, v8.4S, v15.4S              // .*............................
        str q25, [x5]                          // ..*........................... // @slothy:writes=["ntt_x5_0"]
        str q15, [x5, #16]                     // ..*........................... // @slothy:writes=["ntt_x5_16"]

                                                // ------ cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|-----
        // ldp q15, q18, [x7, #0]               // *..............................
        // ldr q8, [x5]                         // *..............................
        // ldr q25, [x5, #16]                   // *..............................
        // mul v15.4S, v25.4S, v15.4S           // *..............................
        // sqrdmulh v25.4S, v25.4S, v18.4S      // .*.............................
        // mls v15.4S, v25.4S, v28.4S           // .*.............................
        // add v25.4S, v8.4S, v15.4S            // .*.............................
        // sub v15.4S, v8.4S, v15.4S            // .*.............................
        // str q25, [x5]                        // ..*............................
        // str q15, [x5, #16]                   // ..*............................

        slothy_zone7_end:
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
    mov x9, #16
.Lwntt_ntt_inverse_16_group:
    adr x7, .Lwntt_ntt_inverse_weights_16
    mov x10, #32
.Lwntt_ntt_inverse_16_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone8_begin:
                                              // Instructions:    20
                                              // Expected cycles: 5
                                              // Expected IPC:    4.00
                                              //
                                              // ----- cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|----
        ldp q8, q18, [x7, #0]                 // *.............................
        ldr q25, [x5]                         // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q2, [x5, #32]                     // *............................. // @slothy:reads=["ntt_x5_32"]
        mul v15.4S, v2.4S, v8.4S              // *.............................
        sqrdmulh v2.4S, v2.4S, v18.4S         // .*............................
        mls v15.4S, v2.4S, v28.4S             // .*............................
        add v18.4S, v25.4S, v15.4S            // .*............................
        sub v13.4S, v25.4S, v15.4S            // .*............................
        ldp q12, q25, [x7, #32]               // ..*...........................
        ldr q2, [x5, #16]                     // ..*........................... // @slothy:reads=["ntt_x5_16"]
        ldr q8, [x5, #48]                     // ..*........................... // @slothy:reads=["ntt_x5_48"]
        str q18, [x5]                         // ..*........................... // @slothy:writes=["ntt_x5_0"]
        str q13, [x5, #32]                    // ...*.......................... // @slothy:writes=["ntt_x5_32"]
        sqrdmulh v17.4S, v8.4S, v25.4S        // ...*..........................
        mul v15.4S, v8.4S, v12.4S             // ...*..........................
        mls v15.4S, v17.4S, v28.4S            // ...*..........................
        add v13.4S, v2.4S, v15.4S             // ....*.........................
        str q13, [x5, #16]                    // ....*......................... // @slothy:writes=["ntt_x5_16"]
        sub v7.4S, v2.4S, v15.4S              // ....*.........................
        str q7, [x5, #48]                     // ....*......................... // @slothy:writes=["ntt_x5_48"]

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ldp q8, q18, [x7, #0]               // *..............................
        // ldr q25, [x5]                       // *..............................
        // ldr q2, [x5, #32]                   // *..............................
        // mul v15.4S, v2.4S, v8.4S            // *..............................
        // sqrdmulh v2.4S, v2.4S, v18.4S       // .*.............................
        // mls v15.4S, v2.4S, v28.4S           // .*.............................
        // add v18.4S, v25.4S, v15.4S          // .*.............................
        // sub v13.4S, v25.4S, v15.4S          // .*.............................
        // str q18, [x5]                       // ..*............................
        // str q13, [x5, #32]                  // ...*...........................
        // ldp q12, q25, [x7, #32]             // ..*............................
        // ldr q2, [x5, #16]                   // ..*............................
        // ldr q8, [x5, #48]                   // ..*............................
        // mul v15.4S, v8.4S, v12.4S           // ...*...........................
        // sqrdmulh v17.4S, v8.4S, v25.4S      // ...*...........................
        // mls v15.4S, v17.4S, v28.4S          // ...*...........................
        // add v13.4S, v2.4S, v15.4S           // ....*..........................
        // sub v7.4S, v2.4S, v15.4S            // ....*..........................
        // str q13, [x5, #16]                  // ....*..........................
        // str q7, [x5, #48]                   // ....*..........................

        slothy_zone8_end:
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
    mov x9, #8
.Lwntt_ntt_inverse_32_group:
    adr x7, .Lwntt_ntt_inverse_weights_32
    mov x10, #64
.Lwntt_ntt_inverse_32_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone9_begin:
                                               // Instructions:    20
                                               // Expected cycles: 5
                                               // Expected IPC:    4.00
                                               //
                                               // ----- cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|----
        ldp q2, q8, [x7, #0]                   // *.............................
        ldr q18, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q25, [x5, #64]                     // *............................. // @slothy:reads=["ntt_x5_64"]
        sqrdmulh v8.4S, v25.4S, v8.4S          // *.............................
        mul v15.4S, v25.4S, v2.4S              // .*............................
        mls v15.4S, v8.4S, v28.4S              // .*............................
        ldp q9, q12, [x7, #32]                 // .*............................
        sub v13.4S, v18.4S, v15.4S             // .*............................
        add v2.4S, v18.4S, v15.4S              // ..*...........................
        ldr q18, [x5, #80]                     // ..*........................... // @slothy:reads=["ntt_x5_80"]
        ldr q8, [x5, #16]                      // ..*........................... // @slothy:reads=["ntt_x5_16"]
        str q2, [x5]                           // ..*........................... // @slothy:writes=["ntt_x5_0"]
        str q13, [x5, #64]                     // ...*.......................... // @slothy:writes=["ntt_x5_64"]
        mul v15.4S, v18.4S, v9.4S              // ...*..........................
        sqrdmulh v18.4S, v18.4S, v12.4S        // ...*..........................
        mls v15.4S, v18.4S, v28.4S             // ...*..........................
        add v12.4S, v8.4S, v15.4S              // ....*.........................
        sub v1.4S, v8.4S, v15.4S               // ....*.........................
        str q12, [x5, #16]                     // ....*......................... // @slothy:writes=["ntt_x5_16"]
        str q1, [x5, #80]                      // ....*......................... // @slothy:writes=["ntt_x5_80"]

                                                // ------ cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|-----
        // ldp q2, q8, [x7, #0]                 // *..............................
        // ldr q18, [x5]                        // *..............................
        // ldr q25, [x5, #64]                   // *..............................
        // mul v15.4S, v25.4S, v2.4S            // .*.............................
        // sqrdmulh v8.4S, v25.4S, v8.4S        // *..............................
        // mls v15.4S, v8.4S, v28.4S            // .*.............................
        // add v2.4S, v18.4S, v15.4S            // ..*............................
        // sub v13.4S, v18.4S, v15.4S           // .*.............................
        // str q2, [x5]                         // ..*............................
        // str q13, [x5, #64]                   // ...*...........................
        // ldp q9, q12, [x7, #32]               // .*.............................
        // ldr q8, [x5, #16]                    // ..*............................
        // ldr q18, [x5, #80]                   // ..*............................
        // mul v15.4S, v18.4S, v9.4S            // ...*...........................
        // sqrdmulh v18.4S, v18.4S, v12.4S      // ...*...........................
        // mls v15.4S, v18.4S, v28.4S           // ...*...........................
        // add v12.4S, v8.4S, v15.4S            // ....*..........................
        // sub v1.4S, v8.4S, v15.4S             // ....*..........................
        // str q12, [x5, #16]                   // ....*..........................
        // str q1, [x5, #80]                    // ....*..........................

        slothy_zone9_end:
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
    mov x9, #4
.Lwntt_ntt_inverse_64_group:
    adr x7, .Lwntt_ntt_inverse_weights_64
    mov x10, #128
.Lwntt_ntt_inverse_64_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone10_begin:
                                              // Instructions:    20
                                              // Expected cycles: 5
                                              // Expected IPC:    4.00
                                              //
                                              // ----- cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|----
        ldp q8, q18, [x7, #0]                 // *.............................
        ldr q2, [x5, #128]                    // *............................. // @slothy:reads=["ntt_x5_128"]
        ldr q25, [x5]                         // *............................. // @slothy:reads=["ntt_x5_0"]
        mul v15.4S, v2.4S, v8.4S              // *.............................
        sqrdmulh v2.4S, v2.4S, v18.4S         // .*............................
        mls v15.4S, v2.4S, v28.4S             // .*............................
        add v18.4S, v25.4S, v15.4S            // .*............................
        sub v13.4S, v25.4S, v15.4S            // .*............................
        ldp q12, q25, [x7, #32]               // ..*...........................
        ldr q2, [x5, #16]                     // ..*........................... // @slothy:reads=["ntt_x5_16"]
        ldr q8, [x5, #144]                    // ..*........................... // @slothy:reads=["ntt_x5_144"]
        str q18, [x5]                         // ..*........................... // @slothy:writes=["ntt_x5_0"]
        str q13, [x5, #128]                   // ...*.......................... // @slothy:writes=["ntt_x5_128"]
        sqrdmulh v17.4S, v8.4S, v25.4S        // ...*..........................
        mul v15.4S, v8.4S, v12.4S             // ...*..........................
        mls v15.4S, v17.4S, v28.4S            // ...*..........................
        add v13.4S, v2.4S, v15.4S             // ....*.........................
        str q13, [x5, #16]                    // ....*......................... // @slothy:writes=["ntt_x5_16"]
        sub v7.4S, v2.4S, v15.4S              // ....*.........................
        str q7, [x5, #144]                    // ....*......................... // @slothy:writes=["ntt_x5_144"]

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ldp q8, q18, [x7, #0]               // *..............................
        // ldr q25, [x5]                       // *..............................
        // ldr q2, [x5, #128]                  // *..............................
        // mul v15.4S, v2.4S, v8.4S            // *..............................
        // sqrdmulh v2.4S, v2.4S, v18.4S       // .*.............................
        // mls v15.4S, v2.4S, v28.4S           // .*.............................
        // add v18.4S, v25.4S, v15.4S          // .*.............................
        // sub v13.4S, v25.4S, v15.4S          // .*.............................
        // str q18, [x5]                       // ..*............................
        // str q13, [x5, #128]                 // ...*...........................
        // ldp q12, q25, [x7, #32]             // ..*............................
        // ldr q2, [x5, #16]                   // ..*............................
        // ldr q8, [x5, #144]                  // ..*............................
        // mul v15.4S, v8.4S, v12.4S           // ...*...........................
        // sqrdmulh v17.4S, v8.4S, v25.4S      // ...*...........................
        // mls v15.4S, v17.4S, v28.4S          // ...*...........................
        // add v13.4S, v2.4S, v15.4S           // ....*..........................
        // sub v7.4S, v2.4S, v15.4S            // ....*..........................
        // str q13, [x5, #16]                  // ....*..........................
        // str q7, [x5, #144]                  // ....*..........................

        slothy_zone10_end:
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
    mov x9, #2
.Lwntt_ntt_inverse_128_group:
    adr x7, .Lwntt_ntt_inverse_weights_128
    mov x10, #256
.Lwntt_ntt_inverse_128_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone11_begin:
                                               // Instructions:    20
                                               // Expected cycles: 5
                                               // Expected IPC:    4.00
                                               //
                                               // ----- cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|----
        ldp q2, q8, [x7, #0]                   // *.............................
        ldr q25, [x5, #256]                    // *............................. // @slothy:reads=["ntt_x5_256"]
        ldr q18, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        sqrdmulh v8.4S, v25.4S, v8.4S          // *.............................
        mul v15.4S, v25.4S, v2.4S              // .*............................
        mls v15.4S, v8.4S, v28.4S              // .*............................
        add v2.4S, v18.4S, v15.4S              // .*............................
        sub v13.4S, v18.4S, v15.4S             // .*............................
        ldp q9, q12, [x7, #32]                 // ..*...........................
        ldr q8, [x5, #16]                      // ..*........................... // @slothy:reads=["ntt_x5_16"]
        ldr q18, [x5, #272]                    // ..*........................... // @slothy:reads=["ntt_x5_272"]
        str q2, [x5]                           // ..*........................... // @slothy:writes=["ntt_x5_0"]
        str q13, [x5, #256]                    // ...*.......................... // @slothy:writes=["ntt_x5_256"]
        mul v15.4S, v18.4S, v9.4S              // ...*..........................
        sqrdmulh v18.4S, v18.4S, v12.4S        // ...*..........................
        mls v15.4S, v18.4S, v28.4S             // ...*..........................
        add v12.4S, v8.4S, v15.4S              // ....*.........................
        sub v1.4S, v8.4S, v15.4S               // ....*.........................
        str q12, [x5, #16]                     // ....*......................... // @slothy:writes=["ntt_x5_16"]
        str q1, [x5, #272]                     // ....*......................... // @slothy:writes=["ntt_x5_272"]

                                                // ------ cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|-----
        // ldp q2, q8, [x7, #0]                 // *..............................
        // ldr q18, [x5]                        // *..............................
        // ldr q25, [x5, #256]                  // *..............................
        // mul v15.4S, v25.4S, v2.4S            // .*.............................
        // sqrdmulh v8.4S, v25.4S, v8.4S        // *..............................
        // mls v15.4S, v8.4S, v28.4S            // .*.............................
        // add v2.4S, v18.4S, v15.4S            // .*.............................
        // sub v13.4S, v18.4S, v15.4S           // .*.............................
        // str q2, [x5]                         // ..*............................
        // str q13, [x5, #256]                  // ...*...........................
        // ldp q9, q12, [x7, #32]               // ..*............................
        // ldr q8, [x5, #16]                    // ..*............................
        // ldr q18, [x5, #272]                  // ..*............................
        // mul v15.4S, v18.4S, v9.4S            // ...*...........................
        // sqrdmulh v18.4S, v18.4S, v12.4S      // ...*...........................
        // mls v15.4S, v18.4S, v28.4S           // ...*...........................
        // add v12.4S, v8.4S, v15.4S            // ....*..........................
        // sub v1.4S, v8.4S, v15.4S             // ....*..........................
        // str q12, [x5, #16]                   // ....*..........................
        // str q1, [x5, #272]                   // ....*..........................

        slothy_zone11_end:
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
    mov x9, #1
.Lwntt_ntt_inverse_256_group:
    adr x7, .Lwntt_ntt_inverse_weights_256
    mov x10, #512
.Lwntt_ntt_inverse_256_loop:

    // Process contiguous butterflies with the transform's public range bound.
        slothy_zone12_begin:
                                               // Instructions:    26
                                               // Expected cycles: 6
                                               // Expected IPC:    4.33
                                               //
                                               // ----- cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|----
        ldr q25, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q7, [x5, #512]                     // *............................. // @slothy:reads=["ntt_x5_512"]
        ldp q18, q17, [x7, #0]                 // *.............................
        mul v15.4S, v25.4S, v30.4S             // *.............................
        sqrdmulh v13.4S, v25.4S, v31.4S        // .*............................
        sqrdmulh v17.4S, v7.4S, v17.4S         // .*............................
        mul v8.4S, v7.4S, v18.4S               // .*............................
        mls v15.4S, v13.4S, v28.4S             // .*............................
        mls v8.4S, v17.4S, v28.4S              // ..*...........................
        ldp q27, q25, [x7, #32]                // ..*...........................
        ldr q12, [x5, #528]                    // ..*........................... // @slothy:reads=["ntt_x5_528"]
        ldr q18, [x5, #16]                     // ..*........................... // @slothy:reads=["ntt_x5_16"]
        add v17.4S, v15.4S, v8.4S              // ...*..........................
        sub v13.4S, v15.4S, v8.4S              // ...*..........................
        str q17, [x5]                          // ...*.......................... // @slothy:writes=["ntt_x5_0"]
        str q13, [x5, #512]                    // ...*.......................... // @slothy:writes=["ntt_x5_512"]
        mul v15.4S, v18.4S, v30.4S             // ....*.........................
        sqrdmulh v1.4S, v18.4S, v31.4S         // ....*.........................
        sqrdmulh v13.4S, v12.4S, v25.4S        // ....*.........................
        mul v8.4S, v12.4S, v27.4S              // ....*.........................
        mls v15.4S, v1.4S, v28.4S              // .....*........................
        mls v8.4S, v13.4S, v28.4S              // .....*........................
        add v2.4S, v15.4S, v8.4S               // .....*........................
        sub v18.4S, v15.4S, v8.4S              // .....*........................
        str q2, [x5, #16]                      // ......*....................... // @slothy:writes=["ntt_x5_16"]
        str q18, [x5, #528]                    // ......*....................... // @slothy:writes=["ntt_x5_528"]

                                                // ------ cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|-----
        // ldp q18, q17, [x7, #0]               // *..............................
        // ldr q25, [x5]                        // *..............................
        // ldr q7, [x5, #512]                   // *..............................
        // mul v15.4S, v25.4S, v30.4S           // *..............................
        // sqrdmulh v13.4S, v25.4S, v31.4S      // .*.............................
        // mls v15.4S, v13.4S, v28.4S           // .*.............................
        // mul v8.4S, v7.4S, v18.4S             // .*.............................
        // sqrdmulh v17.4S, v7.4S, v17.4S       // .*.............................
        // mls v8.4S, v17.4S, v28.4S            // ..*............................
        // add v17.4S, v15.4S, v8.4S            // ...*...........................
        // sub v13.4S, v15.4S, v8.4S            // ...*...........................
        // str q17, [x5]                        // ...*...........................
        // str q13, [x5, #512]                  // ...*...........................
        // ldp q27, q25, [x7, #32]              // ..*............................
        // ldr q18, [x5, #16]                   // ..*............................
        // ldr q12, [x5, #528]                  // ..*............................
        // mul v15.4S, v18.4S, v30.4S           // ....*..........................
        // sqrdmulh v1.4S, v18.4S, v31.4S       // ....*..........................
        // mls v15.4S, v1.4S, v28.4S            // .....*.........................
        // mul v8.4S, v12.4S, v27.4S            // ....*..........................
        // sqrdmulh v13.4S, v12.4S, v25.4S      // ....*..........................
        // mls v8.4S, v13.4S, v28.4S            // .....*.........................
        // add v2.4S, v15.4S, v8.4S             // .....*.........................
        // sub v18.4S, v15.4S, v8.4S            // .....*.........................
        // str q2, [x5, #16]                    // ......*........................
        // str q18, [x5, #528]                  // ......*........................

        slothy_zone12_end:
    add x5, x5, #32
    add x7, x7, #64
    subs x10, x10, #32
    b.ne .Lwntt_ntt_inverse_256_loop
    add x5, x5, #512
    subs x9, x9, #1
    b.ne .Lwntt_ntt_inverse_256_group
    ret
.Lwntt_lift:
    mov x5, x3
    mov x6, x13
    mov x7, x0
    mov x9, #32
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
    mov x9, #32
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
    add sp, sp, #1, lsl #12
    add sp, sp, #2048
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
.size mul4096, .-mul4096

.section .rodata
.p2align 4
.Lwntt_constants:
    .word 16776961, 16776961, 16776961, 16776961
    .word 65793, 65793, 65793, 65793
    .word 255, 255, 255, 255
    .word 32640, 32640, 32640, 32640
.Lwntt_lift_constants:
    .quad 0x3f80000000000000, 0x3f80000000000000
    .quad 0x3e70000ff00fe020, 0x3e70000ff00fe020
.Lwntt_twist_weights:
    .quad 0x3ff0000000000000, 0x3fefff62169b92db, 0x0000000000000000, 0x3f8921d1fcdec784
    .quad 0x3feffd886084cd0d, 0x3feffa72effef75d, 0x3f992155f7a3667e, 0x3fa2d865759455cd
    .quad 0x3feff621e3796d7e, 0x3feff095658e71ad, 0x3fa91f65f10dd814, 0x3faf656e79f820e0
    .quad 0x3fefe9cdad01883a, 0x3fefe1cafcbd5b09, 0x3fb2d52092ce19f6, 0x3fb5f6d00a9aa419
    .quad 0x3fefd88da3d12526, 0x3fefce15fd6da67b, 0x3fb917a6bc29b42c, 0x3fbc3785c79ec2d5
    .quad 0x3fefc26470e19fd3, 0x3fefb5797195d741, 0x3fbf564e56a9730e, 0x3fc139f0cedaf577
    .quad 0x3fefa7557f08a517, 0x3fef97f924c9099b, 0x3fc2c8106e8e613a, 0x3fc45576b1293e5a
    .quad 0x3fef8764fa714ba9, 0x3fef7599a3a12077, 0x3fc5e214448b3fc6, 0x3fc76dd9de50bf31
    .quad 0x3fef6297cff75cb0, 0x3fef4e603b0b2f2d, 0x3fc8f8b83c69a60b, 0x3fca82a025b00451
    .quad 0x3fef38f3ac64e589, 0x3fef2252f7763ada, 0x3fcc0b826a7e4f63, 0x3fcd934fe5454311
    .quad 0x3fef0a7efb9230d7, 0x3feef178a3e473c2, 0x3fcf19f97b215f1b, 0x3fd04fb80e37fdae
    .quad 0x3feed740e7684963, 0x3feebbd8c8df0b74, 0x3fd111d262b1f677, 0x3fd1d3443f4cdb3e
    .quad 0x3fee9f4156c62dda, 0x3fee817bab4cd10d, 0x3fd294062ed59f06, 0x3fd35410c2e18152
    .quad 0x3fee6288ec48e112, 0x3fee426a4b2bc17e, 0x3fd4135c94176601, 0x3fd4d1e24278e76a
    .quad 0x3fee212104f686e5, 0x3fedfeae622dbe2b, 0x3fd58f9a75ab1fdd, 0x3fd64c7ddd3f27c6
    .quad 0x3feddb13b6ccc23c, 0x3fedb6526238a09b, 0x3fd7088530fa459f, 0x3fd7c3a9311dcce7
    .quad 0x3fed906bcf328d46, 0x3fed696173c9e68b, 0x3fd87de2a6aea963, 0x3fd9372a63bc93d7
    .quad 0x3fed4134d14dc93a, 0x3fed17e7743e35dc, 0x3fd9ef7943a8ed8a, 0x3fdaa6c82b6d3fca
    .quad 0x3feced7af43cc773, 0x3fecc1f0f3fcfc5c, 0x3fdb5d1009e15cc0, 0x3fdc1249d8011ee7
    .quad 0x3fec954b213411f5, 0x3fec678b3488739b, 0x3fdcc66e9931c45e, 0x3fdd79775b86e389
    .quad 0x3fec38b2f180bdb1, 0x3fec08c426725549, 0x3fde2b5d3806f63b, 0x3fdedc1952ef78d6
    .quad 0x3febd7c0ac6f952a, 0x3feba5aa673590d2, 0x3fdf8ba4dbf89aba, 0x3fe01cfc874c3eb7
    .quad 0x3feb728345196e3e, 0x3feb3e4d3ef55712, 0x3fe073879922ffee, 0x3fe0c9704d5d898f
    .quad 0x3feb090a58150200, 0x3fead2bc9e21d511, 0x3fe11eb3541b4b23, 0x3fe1734d63dedb49
    .quad 0x3fea9b66290ea1a3, 0x3fea63091b02fae2, 0x3fe1c73b39ae68c8, 0x3fe21a799933eb59
    .quad 0x3fea29a7a0462782, 0x3fe9ef43ef29af94, 0x3fe26d054cdd12df, 0x3fe2bedb25faf3ea
    .quad 0x3fe9b3e047f38741, 0x3fe9777ef4c7d742, 0x3fe30ff7fce17035, 0x3fe36058b10659f3
    .quad 0x3fe93a22499263fb, 0x3fe8fbcca3ef940d, 0x3fe3affa292050b9, 0x3fe3fed9534556d4
    .quad 0x3fe8bc806b151741, 0x3fe87c400fba2ebf, 0x3fe44cf325091dd6, 0x3fe49a449b9b0939
    .quad 0x3fe83b0e0bff976e, 0x3fe7f8ece3571771, 0x3fe4e6cabbe3e5e9, 0x3fe5328292a35596
    .quad 0x3fe7b5df226aafaf, 0x3fe771e75f037261, 0x3fe57d69348ceca0, 0x3fe5c77bbe65018c
    .quad 0x3fe72d0837efff96, 0x3fe6e74454eaa8af, 0x3fe610b7551d2cdf, 0x3fe6591925f0783d
    .quad 0x3fe6a09e667f3bcd, 0x3fe6591925f0783d, 0x3fe6a09e667f3bcd, 0x3fe6e74454eaa8af
    .quad 0x3fe610b7551d2cdf, 0x3fe5c77bbe65018c, 0x3fe72d0837efff96, 0x3fe771e75f037261
    .quad 0x3fe57d69348ceca0, 0x3fe5328292a35596, 0x3fe7b5df226aafaf, 0x3fe7f8ece3571771
    .quad 0x3fe4e6cabbe3e5e9, 0x3fe49a449b9b0939, 0x3fe83b0e0bff976e, 0x3fe87c400fba2ebf
    .quad 0x3fe44cf325091dd6, 0x3fe3fed9534556d4, 0x3fe8bc806b151741, 0x3fe8fbcca3ef940d
    .quad 0x3fe3affa292050b9, 0x3fe36058b10659f3, 0x3fe93a22499263fb, 0x3fe9777ef4c7d742
    .quad 0x3fe30ff7fce17035, 0x3fe2bedb25faf3ea, 0x3fe9b3e047f38741, 0x3fe9ef43ef29af94
    .quad 0x3fe26d054cdd12df, 0x3fe21a799933eb59, 0x3fea29a7a0462782, 0x3fea63091b02fae2
    .quad 0x3fe1c73b39ae68c8, 0x3fe1734d63dedb49, 0x3fea9b66290ea1a3, 0x3fead2bc9e21d511
    .quad 0x3fe11eb3541b4b23, 0x3fe0c9704d5d898f, 0x3feb090a58150200, 0x3feb3e4d3ef55712
    .quad 0x3fe073879922ffee, 0x3fe01cfc874c3eb7, 0x3feb728345196e3e, 0x3feba5aa673590d2
    .quad 0x3fdf8ba4dbf89aba, 0x3fdedc1952ef78d6, 0x3febd7c0ac6f952a, 0x3fec08c426725549
    .quad 0x3fde2b5d3806f63b, 0x3fdd79775b86e389, 0x3fec38b2f180bdb1, 0x3fec678b3488739b
    .quad 0x3fdcc66e9931c45e, 0x3fdc1249d8011ee7, 0x3fec954b213411f5, 0x3fecc1f0f3fcfc5c
    .quad 0x3fdb5d1009e15cc0, 0x3fdaa6c82b6d3fca, 0x3feced7af43cc773, 0x3fed17e7743e35dc
    .quad 0x3fd9ef7943a8ed8a, 0x3fd9372a63bc93d7, 0x3fed4134d14dc93a, 0x3fed696173c9e68b
    .quad 0x3fd87de2a6aea963, 0x3fd7c3a9311dcce7, 0x3fed906bcf328d46, 0x3fedb6526238a09b
    .quad 0x3fd7088530fa459f, 0x3fd64c7ddd3f27c6, 0x3feddb13b6ccc23c, 0x3fedfeae622dbe2b
    .quad 0x3fd58f9a75ab1fdd, 0x3fd4d1e24278e76a, 0x3fee212104f686e5, 0x3fee426a4b2bc17e
    .quad 0x3fd4135c94176601, 0x3fd35410c2e18152, 0x3fee6288ec48e112, 0x3fee817bab4cd10d
    .quad 0x3fd294062ed59f06, 0x3fd1d3443f4cdb3e, 0x3fee9f4156c62dda, 0x3feebbd8c8df0b74
    .quad 0x3fd111d262b1f677, 0x3fd04fb80e37fdae, 0x3feed740e7684963, 0x3feef178a3e473c2
    .quad 0x3fcf19f97b215f1b, 0x3fcd934fe5454311, 0x3fef0a7efb9230d7, 0x3fef2252f7763ada
    .quad 0x3fcc0b826a7e4f63, 0x3fca82a025b00451, 0x3fef38f3ac64e589, 0x3fef4e603b0b2f2d
    .quad 0x3fc8f8b83c69a60b, 0x3fc76dd9de50bf31, 0x3fef6297cff75cb0, 0x3fef7599a3a12077
    .quad 0x3fc5e214448b3fc6, 0x3fc45576b1293e5a, 0x3fef8764fa714ba9, 0x3fef97f924c9099b
    .quad 0x3fc2c8106e8e613a, 0x3fc139f0cedaf577, 0x3fefa7557f08a517, 0x3fefb5797195d741
    .quad 0x3fbf564e56a9730e, 0x3fbc3785c79ec2d5, 0x3fefc26470e19fd3, 0x3fefce15fd6da67b
    .quad 0x3fb917a6bc29b42c, 0x3fb5f6d00a9aa419, 0x3fefd88da3d12526, 0x3fefe1cafcbd5b09
    .quad 0x3fb2d52092ce19f6, 0x3faf656e79f820e0, 0x3fefe9cdad01883a, 0x3feff095658e71ad
    .quad 0x3fa91f65f10dd814, 0x3fa2d865759455cd, 0x3feff621e3796d7e, 0x3feffa72effef75d
    .quad 0x3f992155f7a3667e, 0x3f8921d1fcdec784, 0x3feffd886084cd0d, 0x3fefff62169b92db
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
.Lwntt_ntt_forward_weights_256:
    .word 1, 2635765, 1469930, 2557915
    .word 128, 337383048, 188153900, 327418096
    .word 6174671, 4158396, -1757970, -492382
    .word 790369901, 532282778, -225023580, -63025854
    .word -4647114, 7801241, -8064299, 7239137
    .word -594839633, 998574026, -1032245961, 926623620
    .word 8089012, 2258706, -3829487, -4094359
    .word 1035409273, 289118762, -490181786, -524085918
    .word -4763346, -5128379, -4397235, 188738
    .word -609717555, -656442489, -562854635, 24158831
    .word -1433002, 7821244, 1931534, 236294
    .word -183427044, 1001134448, 247240110, 30246092
    .word 4331707, 2215837, -3606937, -4258013
    .word 554466923, 283631447, -461694953, -545033948
    .word -5804385, -208820, 1312227, 495856
    .word -742972573, -26729366, 167967609, 63470533
    .word 1074018, -1460565, 2471679, 2611759
    .word 137476394, -186955162, 316379721, 334310233
    .word -6784729, -2632682, 4544441, -543195
    .word -868458512, -336988418, 581697289, -69530017
    .word -5294396, 7278523, 4494634, -370725
    .word -677692988, 931665105, 575321896, -47453521
    .word -3440102, -7329009, 1128228, -6016752
    .word -440339749, -938127411, 144415379, -770155962
    .word -3187771, 5601244, 4981270, -8010479
    .word -408040890, 716970129, 637612251, -1025356897
    .word -1870779, -426464, -2497960, -1079755
    .word -239463352, -54588222, -319743740, -138210741
    .word -3881379, 3351294, 2470761, -1138127
    .word -496824063, 428972152, 316262215, -145682470
    .word 2753372, -2024112, 6809281, 7196385
    .word 352436973, -259090274, 871601216, 921151281
    .word -2066192, 6307252, -7579769, 1852384
    .word -264476596, 807340527, -970225179, 237108756
    .word 946579, 7596742, 7608935, 834304
    .word 121163954, 972397756, 973958483, 106792535
    .word 5896446, 6183542, -1053923, 2292363
    .word 754756560, 791505406, -134904194, 293426924
    .word 8320311, -5918338, 4394918, -442439
    .word 1065015995, -757558778, 562558054, -56633053
    .word 1328275, 4533895, 2103492, -5264212
    .word 170021784, 580347381, 269251068, -673829378
    .word -7916740, -2200091, 161113, -2430387
    .word -1013358122, -281615928, 20622777, -311094264
    .word 1250614, 4089391, -3687594, 494174
    .word 160081025, 523450004, -472019206, 63255233
    .word -3165008, -7669558, -5039335, 1753996
    .word -405127182, -981718345, -645044684, 224514900
    .word -5214064, 1527722, -6117085, -2161273
    .word -667410336, 195551388, -782998781, -276647149
    .word -7398256, -1132008, 8339886, 26462
    .word -946991161, -144899226, 1067521633, 3387187
    .word 5786553, 8292062, -7490905, 3320823
    .word 740690042, 1061400068, -958850414, 425071805
    .word -612247, 3110713, 6286213, 3193462
    .word -78368807, 398177316, 804647494, 408769349
    .word -4065763, 5463782, 2702596, -5809855
    .word -520425574, 699374726, 345937546, -743672743
    .word -6433871, -3040554, 686280, -2353859
    .word -823548005, -389196827, 87845175, -301298531
    .word 1672431, 5368926, -5149422, -4167064
    .word 214074422, 687232973, -659136034, -533392299
    .word 5167832, -7147459, -4994625, 5433082
    .word 661492550, -914888658, -639321717, 695445066
.Lwntt_ntt_forward_weights_128:
    .word 1, 1469930, 6174671, -1757970
    .word 128, 188153900, 790369901, -225023580
    .word -4647114, -8064299, 8089012, -3829487
    .word -594839633, -1032245961, 1035409273, -490181786
    .word -4763346, -4397235, -1433002, 1931534
    .word -609717555, -562854635, -183427044, 247240110
    .word 4331707, -3606937, -5804385, 1312227
    .word 554466923, -461694953, -742972573, 167967609
    .word 1074018, 2471679, -6784729, 4544441
    .word 137476394, 316379721, -868458512, 581697289
    .word -5294396, 4494634, -3440102, 1128228
    .word -677692988, 575321896, -440339749, 144415379
    .word -3187771, 4981270, -1870779, -2497960
    .word -408040890, 637612251, -239463352, -319743740
    .word -3881379, 2470761, 2753372, 6809281
    .word -496824063, 316262215, 352436973, 871601216
    .word -2066192, -7579769, 946579, 7608935
    .word -264476596, -970225179, 121163954, 973958483
    .word 5896446, -1053923, 8320311, 4394918
    .word 754756560, -134904194, 1065015995, 562558054
    .word 1328275, 2103492, -7916740, 161113
    .word 170021784, 269251068, -1013358122, 20622777
    .word 1250614, -3687594, -3165008, -5039335
    .word 160081025, -472019206, -405127182, -645044684
    .word -5214064, -6117085, -7398256, 8339886
    .word -667410336, -782998781, -946991161, 1067521633
    .word 5786553, -7490905, -612247, 6286213
    .word 740690042, -958850414, -78368807, 804647494
    .word -4065763, 2702596, -6433871, 686280
    .word -520425574, 345937546, -823548005, 87845175
    .word 1672431, -5149422, 5167832, -4994625
    .word 214074422, -659136034, 661492550, -639321717
.Lwntt_ntt_forward_weights_64:
    .word 1, 6174671, -4647114, 8089012
    .word 128, 790369901, -594839633, 1035409273
    .word -4763346, -1433002, 4331707, -5804385
    .word -609717555, -183427044, 554466923, -742972573
    .word 1074018, -6784729, -5294396, -3440102
    .word 137476394, -868458512, -677692988, -440339749
    .word -3187771, -1870779, -3881379, 2753372
    .word -408040890, -239463352, -496824063, 352436973
    .word -2066192, 946579, 5896446, 8320311
    .word -264476596, 121163954, 754756560, 1065015995
    .word 1328275, -7916740, 1250614, -3165008
    .word 170021784, -1013358122, 160081025, -405127182
    .word -5214064, -7398256, 5786553, -612247
    .word -667410336, -946991161, 740690042, -78368807
    .word -4065763, -6433871, 1672431, 5167832
    .word -520425574, -823548005, 214074422, 661492550
.Lwntt_ntt_forward_weights_32:
    .word 1, -4647114, -4763346, 4331707
    .word 128, -594839633, -609717555, 554466923
    .word 1074018, -5294396, -3187771, -3881379
    .word 137476394, -677692988, -408040890, -496824063
    .word -2066192, 5896446, 1328275, 1250614
    .word -264476596, 754756560, 170021784, 160081025
    .word -5214064, 5786553, -4065763, 1672431
    .word -667410336, 740690042, -520425574, 214074422
.Lwntt_ntt_forward_weights_16:
    .word 1, -4763346, 1074018, -3187771
    .word 128, -609717555, 137476394, -408040890
    .word -2066192, 1328275, -5214064, -4065763
    .word -264476596, 170021784, -667410336, -520425574
.Lwntt_ntt_forward_weights_8:
    .word 1, 1074018, -2066192, -5214064
    .word 128, 137476394, -264476596, -667410336
.Lwntt_ntt_inverse_weights_256:
    .word 255, 7051853, -1419661, -6086704
    .word 32640, 902650904, -181719370, -779109954
    .word 7582759, 5652777, 4499652, 6634672
    .word 970607904, 723566454, 575964210, 849250924
    .word -7045880, -3736551, -7231790, 3601064
    .word -901886348, -478285798, -925683190, 460943198
    .word -3505073, 5140457, -1306579, -776647
    .word -448656163, 657988497, -167244654, -99412327
    .word -3402017, 7738279, 7603941, -4714648
    .word -435464795, 990514767, 973319242, -603484116
    .word 5130336, -7961815, -2392779, -578724
    .word 656692989, -1019127810, -306280367, -74077798
    .word 801553, -6747810, 4003117, 3453703
    .word 102600343, -863732808, 512406764, 442080703
    .word 7535648, -2515098, -400698, -3699007
    .word 964577605, -321937437, -51290124, -473480093
    .word 4206401, 5708967, -6795572, -7167147
    .word 538427512, 730758883, -869846437, -917408760
    .word 1782912, 8201318, 826654, -2623123
    .word 228216205, 1049784660, 105813320, -335764847
    .word -144311, -998872, -7529893, 7383492
    .word -18472089, -127857559, -963840954, 945101341
    .word 5533380, 217180, 472292, 1467084
    .word 708283405, 27799463, 60454295, 187789606
    .word -3170905, -4616782, 3352297, -750300
    .word -405882009, -590957078, 429100538, -96039860
    .word -7782219, 2641070, 318989, 231124
    .word -996139173, 338062098, 40831213, 29584322
    .word 6332760, 5352973, 5849051, -7818695
    .word 810605601, 685190958, 748689907, -1000808171
    .word -6500191, -2603012, 3490580, 2238996
    .word -832037094, -333190600, 446801031, 286595844
    .word 6793169, -6389426, -8339672, -3937231
    .word 869538848, -817858959, -1067494241, -503973228
    .word 2522502, 5014048, 7480463, 1045041
    .word 322885164, 641807899, 957513817, 133767281
    .word -89054, 6906149, -544718, 8086554
    .word -11399085, 884000508, -69724964, 1035094645
    .word 7293737, -4117097, 4825186, -2275535
    .word 933612526, -526996426, 617633196, -291272907
    .word 7587477, 7568309, -2489803, 6654624
    .word 971211818, 968758276, -318699628, 851804819
    .word 4824038, -6126891, -5298322, 6219306
    .word 617486249, -784253968, -678195524, 796083268
    .word 7914100, 4299037, -1222146, 255470
    .word 1013020197, 550285100, -156437066, 32700657
    .word 2078912, 5079895, 7246373, 3350933
    .word 266104781, 650236443, 927549842, 428925943
    .word -5443214, 7772408, 921335, 2918217
    .word -696741982, 994883345, 117932672, 373537453
    .word 3745607, -4709150, -2963920, 5378239
    .word 479444983, -602780362, -379387526, 688425055
    .word 2694141, 6852874, -6009301, 2041139
    .word 344855290, 877181204, -769202219, 261269763
    .word -3677632, 2202693, -2761462, -866313
    .word -470744051, 281948989, -353472508, -110889749
    .word 6712038, 3889963, 3455447, -5553356
    .word 859153922, 497922832, 442303939, -710840372
    .word 868143, -514225, -7169958, 7141904
    .word 111123993, -65821800, -917768573, 914177607
    .word -6150161, 8118683, -4695597, -3442437
    .word -787232573, 1039207219, -601045551, -440638633
    .word 2493229, 2033154, -5739008, -1041635
    .word 319138163, 260247668, -734604189, -133331307
.Lwntt_ntt_inverse_weights_128:
    .word 1, 4994625, -5167832, 5149422
    .word 128, 639321717, -661492550, 659136034
    .word -1672431, -686280, 6433871, -2702596
    .word -214074422, -87845175, 823548005, -345937546
    .word 4065763, -6286213, 612247, 7490905
    .word 520425574, -804647494, 78368807, 958850414
    .word -5786553, -8339886, 7398256, 6117085
    .word -740690042, -1067521633, 946991161, 782998781
    .word 5214064, 5039335, 3165008, 3687594
    .word 667410336, 645044684, 405127182, 472019206
    .word -1250614, -161113, 7916740, -2103492
    .word -160081025, -20622777, 1013358122, -269251068
    .word -1328275, -4394918, -8320311, 1053923
    .word -170021784, -562558054, -1065015995, 134904194
    .word -5896446, -7608935, -946579, 7579769
    .word -754756560, -973958483, -121163954, 970225179
    .word 2066192, -6809281, -2753372, -2470761
    .word 264476596, -871601216, -352436973, -316262215
    .word 3881379, 2497960, 1870779, -4981270
    .word 496824063, 319743740, 239463352, -637612251
    .word 3187771, -1128228, 3440102, -4494634
    .word 408040890, -144415379, 440339749, -575321896
    .word 5294396, -4544441, 6784729, -2471679
    .word 677692988, -581697289, 868458512, -316379721
    .word -1074018, -1312227, 5804385, 3606937
    .word -137476394, -167967609, 742972573, 461694953
    .word -4331707, -1931534, 1433002, 4397235
    .word -554466923, -247240110, 183427044, 562854635
    .word 4763346, 3829487, -8089012, 8064299
    .word 609717555, 490181786, -1035409273, 1032245961
    .word 4647114, 1757970, -6174671, -1469930
    .word 594839633, 225023580, -790369901, -188153900
.Lwntt_ntt_inverse_weights_64:
    .word 1, -5167832, -1672431, 6433871
    .word 128, -661492550, -214074422, 823548005
    .word 4065763, 612247, -5786553, 7398256
    .word 520425574, 78368807, -740690042, 946991161
    .word 5214064, 3165008, -1250614, 7916740
    .word 667410336, 405127182, -160081025, 1013358122
    .word -1328275, -8320311, -5896446, -946579
    .word -170021784, -1065015995, -754756560, -121163954
    .word 2066192, -2753372, 3881379, 1870779
    .word 264476596, -352436973, 496824063, 239463352
    .word 3187771, 3440102, 5294396, 6784729
    .word 408040890, 440339749, 677692988, 868458512
    .word -1074018, 5804385, -4331707, 1433002
    .word -137476394, 742972573, -554466923, 183427044
    .word 4763346, -8089012, 4647114, -6174671
    .word 609717555, -1035409273, 594839633, -790369901
.Lwntt_ntt_inverse_weights_32:
    .word 1, -1672431, 4065763, -5786553
    .word 128, -214074422, 520425574, -740690042
    .word 5214064, -1250614, -1328275, -5896446
    .word 667410336, -160081025, -170021784, -754756560
    .word 2066192, 3881379, 3187771, 5294396
    .word 264476596, 496824063, 408040890, 677692988
    .word -1074018, -4331707, 4763346, 4647114
    .word -137476394, -554466923, 609717555, 594839633
.Lwntt_ntt_inverse_weights_16:
    .word 1, 4065763, 5214064, -1328275
    .word 128, 520425574, 667410336, -170021784
    .word 2066192, 3187771, -1074018, 4763346
    .word 264476596, 408040890, -137476394, 609717555
.Lwntt_ntt_inverse_weights_8:
    .word 1, 5214064, 2066192, -1074018
    .word 128, 667410336, 264476596, -137476394
.Lwntt_bottom:
    .word 1, -2066192, 1, -2066192
    .word 128, -264476596, 128, -264476596
    .word 1, 2066192, 1, 2066192
    .word 128, 264476596, 128, 264476596
.section .note.GNU-stack,"",%progbits
