// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: tmp/wide-mul/ntt/8192/trial-0011/__3.sym.s; SHA-256: 84592bd525602d5e99fedbce4b13ea5707d6e7692a93aaf6666906ce09ba1c53
// SLOTHY version: 0.1.12; revision unavailable for the runtime snapshot.
// SLOTHY Python source tree SHA-256: a30eb1429baf7b59b69f3ddfb1526c4d5fed01478e121f4a3dc5a7b7f5254b44
// CPU timing model: slothy-related/my_cortex_a76_frontend.py; SHA-256: 7b4ee9e926e9712e410138aee331e0f4e0de7780ffa3cfbc8e986593430857d7
// CPU model revision: repository-local file; version unavailable.
// Architecture model: slothy-related/my_aarch64_neon.py; SHA-256: d20e6ce9134322a433b535ea96321ca6d776953567b8e3942ba27d824872f8a7
// Architecture runtime path: /work/slothy-related/my_aarch64_neon.py; version unavailable.
// CPU timing extension: slothy-related/neon_shsub.py; SHA-256: 5a1f34a70ca2e45dc5c2cbed43c2b6f20bd2bc2fa0f14a313d4e05b0684112ad
// Architecture extension: slothy-related/neon_shsub.py; SHA-256: 5a1f34a70ca2e45dc5c2cbed43c2b6f20bd2bc2fa0f14a313d4e05b0684112ad
// Solver: OR-Tools 9.14.6206; execution host: hydra4.
// Effective configuration: {"allocation_stage": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "allow_renaming": false, "allow_reordering": true, "allow_spills": false, "allow_useless_instructions": true, "architecture_input_binding": "static", "callee_saved_gpr_pool": [], "fixed_vector_regs": ["v25", "v26", "v27", "v28", "v29", "v30", "v31"], "functional_only": false, "hints": {"order_hint_orig_order": true, "rename_hint_orig_rename": true}, "inputs_are_outputs": false, "memory_output_contract": {"kind": "explicit per-word reads/writes annotations", "meaning": "Metadata-only memory state; no allocated CPU registers or spills", "outputs": ["hint_ntt_x0_0", "hint_ntt_x0_12", "hint_ntt_x0_4", "hint_ntt_x0_8", "hint_ntt_x5_0", "hint_ntt_x5_16", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x6_0", "hint_ntt_x8_0"]}, "mode": "window", "outputs": ["hint_ntt_x0_0", "hint_ntt_x0_12", "hint_ntt_x0_4", "hint_ntt_x0_8", "hint_ntt_x5_0", "hint_ntt_x5_16", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x6_0", "hint_ntt_x8_0", "v25", "v26", "v27", "v28", "v29", "v30", "v31", "x0", "x1", "x10", "x11", "x12", "x2", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "pass_scopes": {"allocation": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}, {"begin": "slothy_zone2_begin", "end": "slothy_zone2_end"}, {"begin": "slothy_zone3_begin", "end": "slothy_zone3_end"}, {"begin": "slothy_zone4_begin", "end": "slothy_zone4_end"}, {"begin": "slothy_zone5_begin", "end": "slothy_zone5_end"}, {"begin": "slothy_zone6_begin", "end": "slothy_zone6_end"}]}, "scheduling": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}, {"begin": "slothy_zone2_begin", "end": "slothy_zone2_end"}, {"begin": "slothy_zone3_begin", "end": "slothy_zone3_end"}, {"begin": "slothy_zone4_begin", "end": "slothy_zone4_end"}, {"begin": "slothy_zone5_begin", "end": "slothy_zone5_end"}, {"begin": "slothy_zone6_begin", "end": "slothy_zone6_end"}]}}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "region_boundary_contract": "Explicit shared register state is reserved and declared live in every region", "region_jobs": 6, "region_live_gprs": ["x10", "x11", "x12", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "region_stages": [{"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone1_begin", "slothy_zone1_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone2_begin", "slothy_zone2_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone3_begin", "slothy_zone3_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone4_begin", "slothy_zone4_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone5_begin", "slothy_zone5_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone6_begin", "slothy_zone6_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}], "region_vector_outputs": ["v25", "v26", "v27", "v28", "v29", "v30", "v31"], "regions": [["slothy_zone0_begin", "slothy_zone0_end"], ["slothy_zone1_begin", "slothy_zone1_end"], ["slothy_zone2_begin", "slothy_zone2_end"], ["slothy_zone3_begin", "slothy_zone3_end"], ["slothy_zone4_begin", "slothy_zone4_end"], ["slothy_zone5_begin", "slothy_zone5_end"], ["slothy_zone6_begin", "slothy_zone6_end"]], "reserved_regs": ["flags", "hint_ntt_x0_0", "hint_ntt_x0_12", "hint_ntt_x0_4", "hint_ntt_x0_8", "hint_ntt_x5_0", "hint_ntt_x5_16", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x6_0", "hint_ntt_x8_0", "sp", "t0", "t00", "t01", "t02", "t03", "t04", "t05", "t06", "t07", "t0_0", "t0_1", "t0_10", "t0_11", "t0_12", "t0_13", "t0_14", "t0_15", "t0_2", "t0_3", "t0_4", "t0_5", "t0_6", "t0_7", "t0_8", "t0_9", "t1", "t10", "t10_0", "t10_1", "t10_10", "t10_11", "t10_12", "t10_13", "t10_14", "t10_15", "t10_2", "t10_3", "t10_4", "t10_5", "t10_6", "t10_7", "t10_8", "t10_9", "t11", "t11_0", "t11_1", "t11_10", "t11_11", "t11_12", "t11_13", "t11_14", "t11_15", "t11_2", "t11_3", "t11_4", "t11_5", "t11_6", "t11_7", "t11_8", "t11_9", "t12", "t12_0", "t12_1", "t12_10", "t12_11", "t12_12", "t12_13", "t12_14", "t12_15", "t12_2", "t12_3", "t12_4", "t12_5", "t12_6", "t12_7", "t12_8", "t12_9", "t13", "t13_0", "t13_1", "t13_10", "t13_11", "t13_12", "t13_13", "t13_14", "t13_15", "t13_2", "t13_3", "t13_4", "t13_5", "t13_6", "t13_7", "t13_8", "t13_9", "t14", "t14_0", "t14_1", "t14_10", "t14_11", "t14_12", "t14_13", "t14_14", "t14_15", "t14_2", "t14_3", "t14_4", "t14_5", "t14_6", "t14_7", "t14_8", "t14_9", "t15", "t15_0", "t15_1", "t15_10", "t15_11", "t15_12", "t15_13", "t15_14", "t15_15", "t15_2", "t15_3", "t15_4", "t15_5", "t15_6", "t15_7", "t15_8", "t15_9", "t16", "t17", "t18", "t19", "t1_0", "t1_1", "t1_10", "t1_11", "t1_12", "t1_13", "t1_14", "t1_15", "t1_2", "t1_3", "t1_4", "t1_5", "t1_6", "t1_7", "t1_8", "t1_9", "t2", "t20", "t21", "t22", "t23", "t24", "t25", "t26", "t27", "t28", "t29", "t2_0", "t2_1", "t2_10", "t2_11", "t2_12", "t2_13", "t2_14", "t2_15", "t2_2", "t2_3", "t2_4", "t2_5", "t2_6", "t2_7", "t2_8", "t2_9", "t3", "t30", "t31", "t32", "t33", "t34", "t35", "t36", "t37", "t38", "t39", "t3_0", "t3_1", "t3_10", "t3_11", "t3_12", "t3_13", "t3_14", "t3_15", "t3_2", "t3_3", "t3_4", "t3_5", "t3_6", "t3_7", "t3_8", "t3_9", "t4", "t40", "t41", "t42", "t43", "t44", "t45", "t46", "t47", "t48", "t49", "t4_0", "t4_1", "t4_10", "t4_11", "t4_12", "t4_13", "t4_14", "t4_15", "t4_2", "t4_3", "t4_4", "t4_5", "t4_6", "t4_7", "t4_8", "t4_9", "t5", "t50", "t51", "t52", "t53", "t54", "t55", "t56", "t57", "t58", "t59", "t5_0", "t5_1", "t5_10", "t5_11", "t5_12", "t5_13", "t5_14", "t5_15", "t5_2", "t5_3", "t5_4", "t5_5", "t5_6", "t5_7", "t5_8", "t5_9", "t6", "t60", "t61", "t62", "t63", "t64", "t65", "t66", "t67", "t68", "t69", "t6_0", "t6_1", "t6_10", "t6_11", "t6_12", "t6_13", "t6_14", "t6_15", "t6_2", "t6_3", "t6_4", "t6_5", "t6_6", "t6_7", "t6_8", "t6_9", "t7", "t70", "t71", "t72", "t73", "t74", "t75", "t76", "t77", "t78", "t79", "t7_0", "t7_1", "t7_10", "t7_11", "t7_12", "t7_13", "t7_14", "t7_15", "t7_2", "t7_3", "t7_4", "t7_5", "t7_6", "t7_7", "t7_8", "t7_9", "t8", "t80", "t81", "t82", "t83", "t84", "t85", "t86", "t87", "t88", "t89", "t8_0", "t8_1", "t8_10", "t8_11", "t8_12", "t8_13", "t8_14", "t8_15", "t8_2", "t8_3", "t8_4", "t8_5", "t8_6", "t8_7", "t8_8", "t8_9", "t9", "t90", "t91", "t92", "t93", "t94", "t95", "t96", "t97", "t98", "t99", "t9_0", "t9_1", "t9_10", "t9_11", "t9_12", "t9_13", "t9_14", "t9_15", "t9_2", "t9_3", "t9_4", "t9_5", "t9_6", "t9_7", "t9_8", "t9_9", "v10", "v11", "v12", "v13", "v14", "v15", "v25", "v26", "v27", "v28", "v29", "v30", "v31", "v8", "v9", "x0", "x1", "x10", "x11", "x12", "x18", "x19", "x2", "x20", "x21", "x22", "x23", "x24", "x25", "x26", "x27", "x28", "x29", "x3", "x30", "x4", "x5", "x6", "x7", "x8", "x9"], "seed": 42, "selfcheck": true, "selftest": false, "software_pipelining": false, "source_metadata": {"id": "mull_8192bits__3", "note": "Exact integer convolution with fixed public NTT loops and signed lane bounds.", "parent": "mull_8192bits__2", "tags": "ntt, neon, dif-dit, tri32"}, "stalls_first_attempt": 32, "timeout_seconds_per_solver_call": 9.0, "variable_size": true, "window_stage": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}, "workers": 3}
// Selfcheck passed. Callable correctness and speed are recorded in README.md.
// @id: mull_8192bits__3
// @tags: ntt, neon, dif-dit, tri32
// @parent: mull_8192bits__2
// @note: Exact integer convolution with fixed public NTT loops and signed lane bounds.
// @wide-recipe: wide-ntt tri32 b16 u1 l28 transpose pack4
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11, x12
// @region-live-vectors: v25, v26, v27, v28, v29, v30, v31
// Digits: 256 unsigned radix-2^32; transform length: 512.
// Modulus 33538049; root 16712099; maximum spectrum magnitude 607844160; normalize sum after spans 64.
// Modulus 33540097; root 6041499; maximum spectrum magnitude 607361280; normalize sum after spans 64.
// Modulus 33550337; root 8433925; maximum spectrum magnitude 604946080; normalize sum after spans 64.

.text
.p2align 6
.global mul8192
.type mul8192, %function
mul8192:
    str x30, [sp, #-16]!
    sub sp, sp, #2, lsl #12
    add x3, sp, #0
    add x4, x3, #2048
    adr x7, .Lwntt_constants0
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldp q27, q26, [x7, #64]
    ldr q25, [x7, #96]
    mov x5, x1
    mov x6, x3
    add x8, x3, #1024
    adr x7, .Lwntt_f0_512
    mov x9, #256
    bl .Lwntt_unpack
    mov x5, x3
    mov x6, #512
    mov x9, #2
    adr x7, .Lwntt_f0_256
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #256
    mov x9, #4
    adr x7, .Lwntt_f0_128
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #128
    mov x9, #8
    adr x7, .Lwntt_f0_64
    bl .Lwntt_forward_reduced
    mov x5, x3
    mov x6, #64
    mov x9, #16
    adr x7, .Lwntt_f0_32
    bl .Lwntt_forward
    mov x5, x2
    mov x6, x4
    add x8, x4, #1024
    adr x7, .Lwntt_f0_512
    mov x9, #256
    bl .Lwntt_unpack
    mov x5, x4
    mov x6, #512
    mov x9, #2
    adr x7, .Lwntt_f0_256
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #256
    mov x9, #4
    adr x7, .Lwntt_f0_128
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #128
    mov x9, #8
    adr x7, .Lwntt_f0_64
    bl .Lwntt_forward_reduced
    mov x5, x4
    mov x6, #64
    mov x9, #16
    adr x7, .Lwntt_f0_32
    bl .Lwntt_forward
    mov x5, x3
    mov x8, x4
    adr x7, .Lwntt_bottom0
    mov x9, #2048
    bl .Lwntt_spectral_reduce
    mov x5, x3
    mov x6, #64
    mov x9, #16
    adr x7, .Lwntt_i0_32
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #128
    mov x9, #8
    adr x7, .Lwntt_i0_64
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #256
    mov x9, #4
    adr x7, .Lwntt_i0_128
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #512
    mov x9, #2
    adr x7, .Lwntt_i0_256
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #1024
    mov x9, #1
    adr x7, .Lwntt_i0_512
    bl .Lwntt_inverse
    mov x5, x3
    add x8, x4, #2048
    mov x9, #2048
    bl .Lwntt_save
    adr x7, .Lwntt_constants1
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldp q27, q26, [x7, #64]
    ldr q25, [x7, #96]
    mov x5, x1
    mov x6, x3
    add x8, x3, #1024
    adr x7, .Lwntt_f1_512
    mov x9, #256
    bl .Lwntt_unpack
    mov x5, x3
    mov x6, #512
    mov x9, #2
    adr x7, .Lwntt_f1_256
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #256
    mov x9, #4
    adr x7, .Lwntt_f1_128
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #128
    mov x9, #8
    adr x7, .Lwntt_f1_64
    bl .Lwntt_forward_reduced
    mov x5, x3
    mov x6, #64
    mov x9, #16
    adr x7, .Lwntt_f1_32
    bl .Lwntt_forward
    mov x5, x2
    mov x6, x4
    add x8, x4, #1024
    adr x7, .Lwntt_f1_512
    mov x9, #256
    bl .Lwntt_unpack
    mov x5, x4
    mov x6, #512
    mov x9, #2
    adr x7, .Lwntt_f1_256
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #256
    mov x9, #4
    adr x7, .Lwntt_f1_128
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #128
    mov x9, #8
    adr x7, .Lwntt_f1_64
    bl .Lwntt_forward_reduced
    mov x5, x4
    mov x6, #64
    mov x9, #16
    adr x7, .Lwntt_f1_32
    bl .Lwntt_forward
    mov x5, x3
    mov x8, x4
    adr x7, .Lwntt_bottom1
    mov x9, #2048
    bl .Lwntt_spectral_reduce
    mov x5, x3
    mov x6, #64
    mov x9, #16
    adr x7, .Lwntt_i1_32
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #128
    mov x9, #8
    adr x7, .Lwntt_i1_64
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #256
    mov x9, #4
    adr x7, .Lwntt_i1_128
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #512
    mov x9, #2
    adr x7, .Lwntt_i1_256
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #1024
    mov x9, #1
    adr x7, .Lwntt_i1_512
    bl .Lwntt_inverse
    mov x5, x3
    add x8, x4, #1, lsl #12
    mov x9, #2048
    bl .Lwntt_save
    adr x7, .Lwntt_constants2
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldp q27, q26, [x7, #64]
    ldr q25, [x7, #96]
    mov x5, x1
    mov x6, x3
    add x8, x3, #1024
    adr x7, .Lwntt_f2_512
    mov x9, #256
    bl .Lwntt_unpack
    mov x5, x3
    mov x6, #512
    mov x9, #2
    adr x7, .Lwntt_f2_256
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #256
    mov x9, #4
    adr x7, .Lwntt_f2_128
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #128
    mov x9, #8
    adr x7, .Lwntt_f2_64
    bl .Lwntt_forward_reduced
    mov x5, x3
    mov x6, #64
    mov x9, #16
    adr x7, .Lwntt_f2_32
    bl .Lwntt_forward
    mov x5, x2
    mov x6, x4
    add x8, x4, #1024
    adr x7, .Lwntt_f2_512
    mov x9, #256
    bl .Lwntt_unpack
    mov x5, x4
    mov x6, #512
    mov x9, #2
    adr x7, .Lwntt_f2_256
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #256
    mov x9, #4
    adr x7, .Lwntt_f2_128
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #128
    mov x9, #8
    adr x7, .Lwntt_f2_64
    bl .Lwntt_forward_reduced
    mov x5, x4
    mov x6, #64
    mov x9, #16
    adr x7, .Lwntt_f2_32
    bl .Lwntt_forward
    mov x5, x3
    mov x8, x4
    adr x7, .Lwntt_bottom2
    mov x9, #2048
    bl .Lwntt_spectral_reduce
    mov x5, x3
    mov x6, #64
    mov x9, #16
    adr x7, .Lwntt_i2_32
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #128
    mov x9, #8
    adr x7, .Lwntt_i2_64
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #256
    mov x9, #4
    adr x7, .Lwntt_i2_128
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #512
    mov x9, #2
    adr x7, .Lwntt_i2_256
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #1024
    mov x9, #1
    adr x7, .Lwntt_i2_512
    bl .Lwntt_inverse
    mov x5, x3
    mov x9, #2048
    mov x11, #0
    add x8, x4, #2048
    adr x7, .Lwntt_crt
    add x6, x4, #1, lsl #12
    bl .Lwntt_pack
    add sp, sp, #2, lsl #12
    ldr x30, [sp], #16
    ret
.Lwntt_unpack:
.Lwntt_unpack_loop:

    // Unpack the input and materialize the first DIF layer with a zero upper half.
        slothy_zone0_begin:
                                             // Instructions:    10
                                             // Expected cycles: 2
                                             // Expected IPC:    5.00
                                             //
                                             // ----- cycle (expected) ------>
                                             // 0                        25
                                             // |------------------------|----
        ldr q2, [x5]                         // *............................. // @slothy:reads=["ntt_x5_0"]
        ushr v4.4S, v2.4S, #25               // *.............................
        and v2.16B, v2.16B, v26.16B          // *.............................
        mla v2.4S, v4.4S, v25.4S             // *.............................
        ldp q22, q18, [x7, #0]               // .*............................
        mul v3.4S, v2.4S, v22.4S             // .*............................
        str q2, [x6]                         // .*............................ // @slothy:writes=["ntt_x6_0"]
        sqrdmulh v0.4S, v2.4S, v18.4S        // .*............................
        mls v3.4S, v0.4S, v28.4S             // ..*...........................
        str q3, [x8]                         // ..*........................... // @slothy:writes=["ntt_x8_0"]

                                              // ------ cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|-----
        // ldr q2, [x5]                       // *..............................
        // ushr v4.4S, v2.4S, #25             // *..............................
        // and v2.16B, v2.16B, v26.16B        // *..............................
        // mla v2.4S, v4.4S, v25.4S           // *..............................
        // ldp q22, q18, [x7, #0]             // .*.............................
        // mul v3.4S, v2.4S, v22.4S           // .*.............................
        // sqrdmulh v0.4S, v2.4S, v18.4S      // .*.............................
        // mls v3.4S, v0.4S, v28.4S           // ..*............................
        // str q2, [x6]                       // .*.............................
        // str q3, [x8]                       // ..*............................

        slothy_zone0_end:
    add x5, x5, #16
    add x6, x6, #16
    add x8, x8, #16
    add x7, x7, #32
    subs x9, x9, #4
    b.ne .Lwntt_unpack_loop
    ret
.Lwntt_forward:
    mov x12, x7
.Lwntt_forward_group:
    add x8, x5, x6
    mov x10, x6
    mov x7, x12
.Lwntt_forward_loop:

    // Apply butterflies to one fixed-size column of an outer transform layer.
        slothy_zone1_begin:
                                             // Instructions:    10
                                             // Expected cycles: 2
                                             // Expected IPC:    5.00
                                             //
                                             // ----- cycle (expected) ------>
                                             // 0                        25
                                             // |------------------------|----
        ldr q2, [x5]                         // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q7, [x8]                         // *............................. // @slothy:reads=["ntt_x8_0"]
        ldp q23, q4, [x7, #0]                // *.............................
        add v18.4S, v2.4S, v7.4S             // *.............................
        sub v0.4S, v2.4S, v7.4S              // .*............................
        mul v3.4S, v0.4S, v23.4S             // .*............................
        sqrdmulh v22.4S, v0.4S, v4.4S        // .*............................
        str q18, [x5]                        // .*............................ // @slothy:writes=["ntt_x5_0"]
        mls v3.4S, v22.4S, v28.4S            // ..*...........................
        str q3, [x8]                         // ..*........................... // @slothy:writes=["ntt_x8_0"]

                                              // ------ cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|-----
        // ldr q2, [x5]                       // *..............................
        // ldr q7, [x8]                       // *..............................
        // ldp q23, q4, [x7, #0]              // *..............................
        // add v18.4S, v2.4S, v7.4S           // *..............................
        // sub v0.4S, v2.4S, v7.4S            // .*.............................
        // mul v3.4S, v0.4S, v23.4S           // .*.............................
        // sqrdmulh v22.4S, v0.4S, v4.4S      // .*.............................
        // mls v3.4S, v22.4S, v28.4S          // ..*............................
        // str q18, [x5]                      // .*.............................
        // str q3, [x8]                       // ..*............................

        slothy_zone1_end:
    add x5, x5, #16
    add x8, x8, #16
    add x7, x7, #32
    subs x10, x10, #16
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

    // Apply butterflies to one fixed-size column of an outer transform layer.
        slothy_zone2_begin:
                                              // Instructions:    12
                                              // Expected cycles: 3
                                              // Expected IPC:    4.00
                                              //
                                              // ----- cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|----
        ldr q2, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q4, [x8]                          // *............................. // @slothy:reads=["ntt_x8_0"]
        ldp q24, q18, [x7, #0]                // *.............................
        add v3.4S, v2.4S, v4.4S               // *.............................
        sub v0.4S, v2.4S, v4.4S               // .*............................
        sqrdmulh v22.4S, v0.4S, v18.4S        // .*............................
        mul v2.4S, v0.4S, v24.4S              // .*............................
        sqrdmulh v23.4S, v3.4S, v27.4S        // .*............................
        mls v2.4S, v22.4S, v28.4S             // ..*...........................
        mls v3.4S, v23.4S, v28.4S             // ..*...........................
        str q3, [x5]                          // ..*........................... // @slothy:writes=["ntt_x5_0"]
        str q2, [x8]                          // ..*........................... // @slothy:writes=["ntt_x8_0"]

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ldr q2, [x5]                        // *..............................
        // ldr q4, [x8]                        // *..............................
        // ldp q24, q18, [x7, #0]              // *..............................
        // add v3.4S, v2.4S, v4.4S             // *..............................
        // sub v0.4S, v2.4S, v4.4S             // .*.............................
        // mul v2.4S, v0.4S, v24.4S            // .*.............................
        // sqrdmulh v22.4S, v0.4S, v18.4S      // .*.............................
        // mls v2.4S, v22.4S, v28.4S           // ..*............................
        // sqrdmulh v23.4S, v3.4S, v27.4S      // .*.............................
        // mls v3.4S, v23.4S, v28.4S           // ..*............................
        // str q3, [x5]                        // ..*............................
        // str q2, [x8]                        // ..*............................

        slothy_zone2_end:
    add x5, x5, #16
    add x8, x8, #16
    add x7, x7, #32
    subs x10, x10, #16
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

    // Apply butterflies to one fixed-size column of an outer transform layer.
        slothy_zone3_begin:
                                             // Instructions:    10
                                             // Expected cycles: 2
                                             // Expected IPC:    5.00
                                             //
                                             // ----- cycle (expected) ------>
                                             // 0                        25
                                             // |------------------------|----
        ldr q2, [x5]                         // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q7, [x8]                         // *............................. // @slothy:reads=["ntt_x8_0"]
        ldp q18, q23, [x7, #0]               // *.............................
        sqrdmulh v0.4S, v7.4S, v23.4S        // *.............................
        mul v3.4S, v7.4S, v18.4S             // .*............................
        mls v3.4S, v0.4S, v28.4S             // .*............................
        sub v7.4S, v2.4S, v3.4S              // .*............................
        add v22.4S, v2.4S, v3.4S             // .*............................
        str q22, [x5]                        // ..*........................... // @slothy:writes=["ntt_x5_0"]
        str q7, [x8]                         // ..*........................... // @slothy:writes=["ntt_x8_0"]

                                              // ------ cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|-----
        // ldr q2, [x5]                       // *..............................
        // ldr q7, [x8]                       // *..............................
        // ldp q18, q23, [x7, #0]             // *..............................
        // mul v3.4S, v7.4S, v18.4S           // .*.............................
        // sqrdmulh v0.4S, v7.4S, v23.4S      // *..............................
        // mls v3.4S, v0.4S, v28.4S           // .*.............................
        // add v22.4S, v2.4S, v3.4S           // .*.............................
        // sub v7.4S, v2.4S, v3.4S            // .*.............................
        // str q22, [x5]                      // ..*............................
        // str q7, [x8]                       // ..*............................

        slothy_zone3_end:
    add x5, x5, #16
    add x8, x8, #16
    add x7, x7, #32
    subs x10, x10, #16
    b.ne .Lwntt_inverse_loop
    mov x5, x8
    subs x9, x9, #1
    b.ne .Lwntt_inverse_group
    ret
.Lwntt_spectral_reduce:
.Lwntt_spectral_reduce_loop:

    // Fuse the innermost DIF layers, the pointwise product, and innermost DIT layers.
        slothy_zone4_begin:
                                               // Instructions:    165
                                               // Expected cycles: 41
                                               // Expected IPC:    4.02
                                               //
                                               // ----------- cycle (expected) ----------->
                                               // 0                        25
                                               // |------------------------|---------------
        ldr q20, [x5, #48]                     // *........................................ // @slothy:reads=["ntt_x5_48"]
        ldr q21, [x5, #16]                     // *........................................ // @slothy:reads=["ntt_x5_16"]
        ldr q6, [x5, #32]                      // *........................................ // @slothy:reads=["ntt_x5_32"]
        ldr q7, [x5]                           // *........................................ // @slothy:reads=["ntt_x5_0"]
        ldp q1, q23, [x7, #32]                 // .*.......................................
        ldp q0, q22, [x7, #0]                  // .*.......................................
        sub v5.4S, v21.4S, v20.4S              // .*.......................................
        sub v17.4S, v7.4S, v6.4S               // .*.......................................
        add v19.4S, v7.4S, v6.4S               // ..*......................................
        mul v2.4S, v5.4S, v1.4S                // ..*......................................
        add v6.4S, v21.4S, v20.4S              // ..*......................................
        ldp q24, q20, [x7, #64]                // ..*......................................
        sqrdmulh v5.4S, v5.4S, v23.4S          // ...*.....................................
        mul v3.4S, v17.4S, v0.4S               // ...*.....................................
        mls v2.4S, v5.4S, v28.4S               // ...*.....................................
        sqrdmulh v5.4S, v17.4S, v22.4S         // ...*.....................................
        add v17.4S, v19.4S, v6.4S              // ....*....................................
        mls v3.4S, v5.4S, v28.4S               // ....*....................................
        sub v5.4S, v19.4S, v6.4S               // ....*....................................
        sqrdmulh v6.4S, v5.4S, v20.4S          // ....*....................................
        mul v7.4S, v5.4S, v24.4S               // .....*...................................
        sub v5.4S, v3.4S, v2.4S                // .....*...................................
        add v16.4S, v3.4S, v2.4S               // .....*...................................
        mul v4.4S, v5.4S, v24.4S               // .....*...................................
        sqrdmulh v5.4S, v5.4S, v20.4S          // ......*..................................
        mls v7.4S, v6.4S, v28.4S               // ......*..................................
        mls v4.4S, v5.4S, v28.4S               // ......*..................................
        zip1 v19.4S, v17.4S, v7.4S             // ......*..................................
        zip2 v17.4S, v17.4S, v7.4S             // .......*.................................
        zip1 v6.4S, v16.4S, v4.4S              // .......*.................................
        zip2 v5.4S, v16.4S, v4.4S              // .......*.................................
        zip1 v21.2D, v19.2D, v6.2D             // .......*.................................
        zip2 v16.2D, v19.2D, v6.2D             // ........*................................
        zip1 v6.2D, v17.2D, v5.2D              // ........*................................
        zip2 v5.2D, v17.2D, v5.2D              // ........*................................
        add v19.4S, v21.4S, v6.4S              // ........*................................
        sub v6.4S, v21.4S, v6.4S               // .........*...............................
        ldp q3, q21, [x7, #96]                 // .........*...............................
        sub v7.4S, v16.4S, v5.4S               // .........*...............................
        add v17.4S, v16.4S, v5.4S              // .........*...............................
        ldr q16, [x8, #16]                     // ..........*.............................. // @slothy:reads=["ntt_x8_16"]
        sqrdmulh v5.4S, v7.4S, v21.S[1]        // ..........*..............................
        mul v18.4S, v7.4S, v3.S[1]             // ..........*..............................
        add v2.4S, v19.4S, v17.4S              // ..........*..............................
        sub v7.4S, v19.4S, v17.4S              // ...........*.............................
        ldr q17, [x8]                          // ...........*............................. // @slothy:reads=["ntt_x8_0"]
        mls v18.4S, v5.4S, v28.4S              // ...........*.............................
        ldr q5, [x8, #32]                      // ...........*............................. // @slothy:reads=["ntt_x8_32"]
        add v19.4S, v17.4S, v5.4S              // ............*............................
        sub v5.4S, v17.4S, v5.4S               // ............*............................
        add v4.4S, v6.4S, v18.4S               // ............*............................
        mul v0.4S, v5.4S, v0.4S                // ............*............................
        sub v18.4S, v6.4S, v18.4S              // .............*...........................
        sqrdmulh v5.4S, v5.4S, v22.4S          // .............*...........................
        ldr q6, [x8, #48]                      // .............*........................... // @slothy:reads=["ntt_x8_48"]
        mls v0.4S, v5.4S, v28.4S               // .............*...........................
        sub v5.4S, v16.4S, v6.4S               // ..............*..........................
        add v17.4S, v16.4S, v6.4S              // ..............*..........................
        mul v22.4S, v5.4S, v1.4S               // ..............*..........................
        add v6.4S, v19.4S, v17.4S              // ..............*..........................
        sqrdmulh v5.4S, v5.4S, v23.4S          // ...............*.........................
        mls v22.4S, v5.4S, v28.4S              // ...............*.........................
        sub v5.4S, v19.4S, v17.4S              // ...............*.........................
        mul v23.4S, v5.4S, v24.4S              // ...............*.........................
        sqrdmulh v5.4S, v5.4S, v20.4S          // ................*........................
        add v16.4S, v0.4S, v22.4S              // ................*........................
        mls v23.4S, v5.4S, v28.4S              // ................*........................
        sub v5.4S, v0.4S, v22.4S               // ................*........................
        mul v24.4S, v5.4S, v24.4S              // .................*.......................
        sqrdmulh v5.4S, v5.4S, v20.4S          // .................*.......................
        zip1 v19.4S, v6.4S, v23.4S             // .................*.......................
        zip2 v17.4S, v6.4S, v23.4S             // .................*.......................
        mls v24.4S, v5.4S, v28.4S              // ..................*......................
        zip1 v6.4S, v16.4S, v24.4S             // ..................*......................
        zip2 v5.4S, v16.4S, v24.4S             // ..................*......................
        zip1 v20.2D, v19.2D, v6.2D             // ..................*......................
        zip2 v16.2D, v19.2D, v6.2D             // ...................*.....................
        zip1 v6.2D, v17.2D, v5.2D              // ...................*.....................
        zip2 v5.2D, v17.2D, v5.2D              // ...................*.....................
        add v17.4S, v16.4S, v5.4S              // ...................*.....................
        sub v5.4S, v16.4S, v5.4S               // ....................*....................
        add v19.4S, v20.4S, v6.4S              // ....................*....................
        mul v23.4S, v5.4S, v3.S[1]             // ....................*....................
        sub v6.4S, v20.4S, v6.4S               // ....................*....................
        add v24.4S, v19.4S, v17.4S             // .....................*...................
        sub v1.4S, v19.4S, v17.4S              // .....................*...................
        sqrdmulh v5.4S, v5.4S, v21.S[1]        // .....................*...................
        mls v23.4S, v5.4S, v28.4S              // .....................*...................
        sqrdmulh v5.4S, v24.4S, v27.4S         // ......................*..................
        mls v24.4S, v5.4S, v28.4S              // ......................*..................
        sub v20.4S, v6.4S, v23.4S              // ......................*..................
        add v21.4S, v6.4S, v23.4S              // ......................*..................
        sqrdmulh v5.4S, v1.4S, v27.4S          // .......................*.................
        mls v1.4S, v5.4S, v28.4S               // .......................*.................
        sqrdmulh v5.4S, v21.4S, v27.4S         // .......................*.................
        sqdmulh v6.4S, v2.4S, v24.4S           // .......................*.................
        mls v21.4S, v5.4S, v28.4S              // ........................*................
        mul v5.4S, v24.4S, v29.4S              // ........................*................
        mul v5.4S, v5.4S, v2.4S                // ........................*................
        sqdmulh v5.4S, v5.4S, v28.4S           // ........................*................
        shsub v16.4S, v6.4S, v5.4S             // .........................*...............
        mul v5.4S, v21.4S, v29.4S              // .........................*...............
        sqdmulh v6.4S, v4.4S, v21.4S           // .........................*...............
        mul v5.4S, v5.4S, v4.4S                // .........................*...............
        sqdmulh v5.4S, v5.4S, v28.4S           // ..........................*..............
        shsub v17.4S, v6.4S, v5.4S             // ..........................*..............
        sqrdmulh v5.4S, v20.4S, v27.4S         // ..........................*..............
        sqdmulh v6.4S, v7.4S, v1.4S            // ..........................*..............
        mls v20.4S, v5.4S, v28.4S              // ...........................*.............
        mul v5.4S, v1.4S, v29.4S               // ...........................*.............
        mul v5.4S, v5.4S, v7.4S                // ...........................*.............
        sqdmulh v5.4S, v5.4S, v28.4S           // ...........................*.............
        shsub v19.4S, v6.4S, v5.4S             // ............................*............
        mul v5.4S, v20.4S, v29.4S              // ............................*............
        sqdmulh v6.4S, v18.4S, v20.4S          // ............................*............
        sub v20.4S, v16.4S, v19.4S             // ............................*............
        add v21.4S, v16.4S, v19.4S             // .............................*...........
        mul v5.4S, v5.4S, v18.4S               // .............................*...........
        sqdmulh v5.4S, v5.4S, v28.4S           // .............................*...........
        shsub v5.4S, v6.4S, v5.4S              // .............................*...........
        add v16.4S, v17.4S, v5.4S              // ..............................*..........
        sub v17.4S, v17.4S, v5.4S              // ..............................*..........
        ldp q6, q5, [x7, #224]                 // ..............................*..........
        sqrdmulh v5.4S, v17.4S, v5.S[1]        // ..............................*..........
        mul v19.4S, v17.4S, v6.S[1]            // ...............................*.........
        add v17.4S, v21.4S, v16.4S             // ...............................*.........
        sub v16.4S, v21.4S, v16.4S             // ...............................*.........
        mls v19.4S, v5.4S, v28.4S              // ...............................*.........
        add v5.4S, v20.4S, v19.4S              // ................................*........
        sub v6.4S, v20.4S, v19.4S              // ................................*........
        zip1 v19.4S, v17.4S, v5.4S             // ................................*........
        zip2 v17.4S, v17.4S, v5.4S             // ................................*........
        zip1 v5.4S, v16.4S, v6.4S              // .................................*.......
        zip2 v6.4S, v16.4S, v6.4S              // .................................*.......
        zip1 v1.2D, v17.2D, v6.2D              // .................................*.......
        zip2 v20.2D, v17.2D, v6.2D             // .................................*.......
        ldp q16, q17, [x7, #192]               // ..................................*......
        zip1 v21.2D, v19.2D, v5.2D             // ..................................*......
        zip2 v5.2D, v19.2D, v5.2D              // ..................................*......
        mul v6.4S, v5.4S, v16.4S               // ..................................*......
        sqrdmulh v5.4S, v5.4S, v17.4S          // ...................................*.....
        mls v6.4S, v5.4S, v28.4S               // ...................................*.....
        sqrdmulh v5.4S, v20.4S, v17.4S         // ...................................*.....
        add v19.4S, v21.4S, v6.4S              // ...................................*.....
        sub v21.4S, v21.4S, v6.4S              // ....................................*....
        mul v6.4S, v20.4S, v16.4S              // ....................................*....
        mls v6.4S, v5.4S, v28.4S               // ....................................*....
        add v17.4S, v1.4S, v6.4S               // ....................................*....
        sub v20.4S, v1.4S, v6.4S               // .....................................*...
        ldp q6, q5, [x7, #128]                 // .....................................*...
        sqrdmulh v5.4S, v17.4S, v5.4S          // .....................................*...
        mul v6.4S, v17.4S, v6.4S               // .....................................*...
        mls v6.4S, v5.4S, v28.4S               // ......................................*..
        add v16.4S, v19.4S, v6.4S              // ......................................*..
        sub v19.4S, v19.4S, v6.4S              // ......................................*..
        ldp q6, q5, [x7, #160]                 // ......................................*..
        str q16, [x5]                          // .......................................*. // @slothy:writes=["ntt_x5_0"]
        str q19, [x5, #32]                     // .......................................*. // @slothy:writes=["ntt_x5_32"]
        sqrdmulh v5.4S, v20.4S, v5.4S          // .......................................*.
        mul v17.4S, v20.4S, v6.4S              // .......................................*.
        mls v17.4S, v5.4S, v28.4S              // ........................................*
        add v6.4S, v21.4S, v17.4S              // ........................................*
        sub v5.4S, v21.4S, v17.4S              // ........................................*
        str q6, [x5, #16]                      // ........................................* // @slothy:writes=["ntt_x5_16"]
        str q5, [x5, #48]                      // .........................................* // @slothy:writes=["ntt_x5_48"]

                                                // ----------- cycle (expected) ------------>
                                                // 0                        25
                                                // |------------------------|----------------
        // ldr q7, [x5]                         // *.........................................
        // ldr q21, [x5, #16]                   // *.........................................
        // ldr q6, [x5, #32]                    // *.........................................
        // ldr q20, [x5, #48]                   // *.........................................
        // ldp q0, q22, [x7, #0]                // .*........................................
        // add v19.4S, v7.4S, v6.4S             // ..*.......................................
        // sub v17.4S, v7.4S, v6.4S             // .*........................................
        // mul v3.4S, v17.4S, v0.4S             // ...*......................................
        // sqrdmulh v5.4S, v17.4S, v22.4S       // ...*......................................
        // mls v3.4S, v5.4S, v28.4S             // ....*.....................................
        // ldp q1, q23, [x7, #32]               // .*........................................
        // add v6.4S, v21.4S, v20.4S            // ..*.......................................
        // sub v5.4S, v21.4S, v20.4S            // .*........................................
        // mul v2.4S, v5.4S, v1.4S              // ..*.......................................
        // sqrdmulh v5.4S, v5.4S, v23.4S        // ...*......................................
        // mls v2.4S, v5.4S, v28.4S             // ...*......................................
        // ldp q24, q20, [x7, #64]              // ..*.......................................
        // add v17.4S, v19.4S, v6.4S            // ....*.....................................
        // sub v5.4S, v19.4S, v6.4S             // ....*.....................................
        // mul v7.4S, v5.4S, v24.4S             // .....*....................................
        // sqrdmulh v6.4S, v5.4S, v20.4S        // ....*.....................................
        // mls v7.4S, v6.4S, v28.4S             // ......*...................................
        // add v16.4S, v3.4S, v2.4S             // .....*....................................
        // sub v5.4S, v3.4S, v2.4S              // .....*....................................
        // mul v4.4S, v5.4S, v24.4S             // .....*....................................
        // sqrdmulh v5.4S, v5.4S, v20.4S        // ......*...................................
        // mls v4.4S, v5.4S, v28.4S             // ......*...................................
        // zip1 v19.4S, v17.4S, v7.4S           // ......*...................................
        // zip2 v17.4S, v17.4S, v7.4S           // .......*..................................
        // zip1 v6.4S, v16.4S, v4.4S            // .......*..................................
        // zip2 v5.4S, v16.4S, v4.4S            // .......*..................................
        // zip1 v21.2D, v19.2D, v6.2D           // .......*..................................
        // zip2 v16.2D, v19.2D, v6.2D           // ........*.................................
        // zip1 v6.2D, v17.2D, v5.2D            // ........*.................................
        // zip2 v5.2D, v17.2D, v5.2D            // ........*.................................
        // add v19.4S, v21.4S, v6.4S            // ........*.................................
        // add v17.4S, v16.4S, v5.4S            // .........*................................
        // sub v6.4S, v21.4S, v6.4S             // .........*................................
        // sub v7.4S, v16.4S, v5.4S             // .........*................................
        // ldp q3, q21, [x7, #96]               // .........*................................
        // mul v18.4S, v7.4S, v3.S[1]           // ..........*...............................
        // sqrdmulh v5.4S, v7.4S, v21.S[1]      // ..........*...............................
        // mls v18.4S, v5.4S, v28.4S            // ...........*..............................
        // add v2.4S, v19.4S, v17.4S            // ..........*...............................
        // sub v7.4S, v19.4S, v17.4S            // ...........*..............................
        // add v4.4S, v6.4S, v18.4S             // ............*.............................
        // sub v18.4S, v6.4S, v18.4S            // .............*............................
        // ldr q17, [x8]                        // ...........*..............................
        // ldr q16, [x8, #16]                   // ..........*...............................
        // ldr q5, [x8, #32]                    // ...........*..............................
        // ldr q6, [x8, #48]                    // .............*............................
        // add v19.4S, v17.4S, v5.4S            // ............*.............................
        // sub v5.4S, v17.4S, v5.4S             // ............*.............................
        // mul v0.4S, v5.4S, v0.4S              // ............*.............................
        // sqrdmulh v5.4S, v5.4S, v22.4S        // .............*............................
        // mls v0.4S, v5.4S, v28.4S             // .............*............................
        // add v17.4S, v16.4S, v6.4S            // ..............*...........................
        // sub v5.4S, v16.4S, v6.4S             // ..............*...........................
        // mul v22.4S, v5.4S, v1.4S             // ..............*...........................
        // sqrdmulh v5.4S, v5.4S, v23.4S        // ...............*..........................
        // mls v22.4S, v5.4S, v28.4S            // ...............*..........................
        // add v6.4S, v19.4S, v17.4S            // ..............*...........................
        // sub v5.4S, v19.4S, v17.4S            // ...............*..........................
        // mul v23.4S, v5.4S, v24.4S            // ...............*..........................
        // sqrdmulh v5.4S, v5.4S, v20.4S        // ................*.........................
        // mls v23.4S, v5.4S, v28.4S            // ................*.........................
        // add v16.4S, v0.4S, v22.4S            // ................*.........................
        // sub v5.4S, v0.4S, v22.4S             // ................*.........................
        // mul v24.4S, v5.4S, v24.4S            // .................*........................
        // sqrdmulh v5.4S, v5.4S, v20.4S        // .................*........................
        // mls v24.4S, v5.4S, v28.4S            // ..................*.......................
        // zip1 v19.4S, v6.4S, v23.4S           // .................*........................
        // zip2 v17.4S, v6.4S, v23.4S           // .................*........................
        // zip1 v6.4S, v16.4S, v24.4S           // ..................*.......................
        // zip2 v5.4S, v16.4S, v24.4S           // ..................*.......................
        // zip1 v20.2D, v19.2D, v6.2D           // ..................*.......................
        // zip2 v16.2D, v19.2D, v6.2D           // ...................*......................
        // zip1 v6.2D, v17.2D, v5.2D            // ...................*......................
        // zip2 v5.2D, v17.2D, v5.2D            // ...................*......................
        // add v19.4S, v20.4S, v6.4S            // ....................*.....................
        // add v17.4S, v16.4S, v5.4S            // ...................*......................
        // sub v6.4S, v20.4S, v6.4S             // ....................*.....................
        // sub v5.4S, v16.4S, v5.4S             // ....................*.....................
        // mul v23.4S, v5.4S, v3.S[1]           // ....................*.....................
        // sqrdmulh v5.4S, v5.4S, v21.S[1]      // .....................*....................
        // mls v23.4S, v5.4S, v28.4S            // .....................*....................
        // add v24.4S, v19.4S, v17.4S           // .....................*....................
        // sub v1.4S, v19.4S, v17.4S            // .....................*....................
        // add v21.4S, v6.4S, v23.4S            // ......................*...................
        // sub v20.4S, v6.4S, v23.4S            // ......................*...................
        // sqrdmulh v5.4S, v24.4S, v27.4S       // ......................*...................
        // mls v24.4S, v5.4S, v28.4S            // ......................*...................
        // sqrdmulh v5.4S, v1.4S, v27.4S        // .......................*..................
        // mls v1.4S, v5.4S, v28.4S             // .......................*..................
        // sqrdmulh v5.4S, v21.4S, v27.4S       // .......................*..................
        // mls v21.4S, v5.4S, v28.4S            // ........................*.................
        // sqrdmulh v5.4S, v20.4S, v27.4S       // ..........................*...............
        // mls v20.4S, v5.4S, v28.4S            // ...........................*..............
        // sqdmulh v6.4S, v2.4S, v24.4S         // .......................*..................
        // mul v5.4S, v24.4S, v29.4S            // ........................*.................
        // mul v5.4S, v5.4S, v2.4S              // ........................*.................
        // sqdmulh v5.4S, v5.4S, v28.4S         // ........................*.................
        // shsub v16.4S, v6.4S, v5.4S           // .........................*................
        // sqdmulh v6.4S, v7.4S, v1.4S          // ..........................*...............
        // mul v5.4S, v1.4S, v29.4S             // ...........................*..............
        // mul v5.4S, v5.4S, v7.4S              // ...........................*..............
        // sqdmulh v5.4S, v5.4S, v28.4S         // ...........................*..............
        // shsub v19.4S, v6.4S, v5.4S           // ............................*.............
        // sqdmulh v6.4S, v4.4S, v21.4S         // .........................*................
        // mul v5.4S, v21.4S, v29.4S            // .........................*................
        // mul v5.4S, v5.4S, v4.4S              // .........................*................
        // sqdmulh v5.4S, v5.4S, v28.4S         // ..........................*...............
        // shsub v17.4S, v6.4S, v5.4S           // ..........................*...............
        // sqdmulh v6.4S, v18.4S, v20.4S        // ............................*.............
        // mul v5.4S, v20.4S, v29.4S            // ............................*.............
        // mul v5.4S, v5.4S, v18.4S             // .............................*............
        // sqdmulh v5.4S, v5.4S, v28.4S         // .............................*............
        // shsub v5.4S, v6.4S, v5.4S            // .............................*............
        // add v21.4S, v16.4S, v19.4S           // .............................*............
        // sub v20.4S, v16.4S, v19.4S           // ............................*.............
        // add v16.4S, v17.4S, v5.4S            // ..............................*...........
        // sub v17.4S, v17.4S, v5.4S            // ..............................*...........
        // ldp q6, q5, [x7, #224]               // ..............................*...........
        // mul v19.4S, v17.4S, v6.S[1]          // ...............................*..........
        // sqrdmulh v5.4S, v17.4S, v5.S[1]      // ..............................*...........
        // mls v19.4S, v5.4S, v28.4S            // ...............................*..........
        // add v17.4S, v21.4S, v16.4S           // ...............................*..........
        // add v5.4S, v20.4S, v19.4S            // ................................*.........
        // sub v16.4S, v21.4S, v16.4S           // ...............................*..........
        // sub v6.4S, v20.4S, v19.4S            // ................................*.........
        // zip1 v19.4S, v17.4S, v5.4S           // ................................*.........
        // zip2 v17.4S, v17.4S, v5.4S           // ................................*.........
        // zip1 v5.4S, v16.4S, v6.4S            // .................................*........
        // zip2 v6.4S, v16.4S, v6.4S            // .................................*........
        // zip1 v21.2D, v19.2D, v5.2D           // ..................................*.......
        // zip2 v5.2D, v19.2D, v5.2D            // ..................................*.......
        // zip1 v1.2D, v17.2D, v6.2D            // .................................*........
        // zip2 v20.2D, v17.2D, v6.2D           // .................................*........
        // ldp q16, q17, [x7, #192]             // ..................................*.......
        // mul v6.4S, v5.4S, v16.4S             // ..................................*.......
        // sqrdmulh v5.4S, v5.4S, v17.4S        // ...................................*......
        // mls v6.4S, v5.4S, v28.4S             // ...................................*......
        // add v19.4S, v21.4S, v6.4S            // ...................................*......
        // sub v21.4S, v21.4S, v6.4S            // ....................................*.....
        // mul v6.4S, v20.4S, v16.4S            // ....................................*.....
        // sqrdmulh v5.4S, v20.4S, v17.4S       // ...................................*......
        // mls v6.4S, v5.4S, v28.4S             // ....................................*.....
        // add v17.4S, v1.4S, v6.4S             // ....................................*.....
        // sub v20.4S, v1.4S, v6.4S             // .....................................*....
        // ldp q6, q5, [x7, #128]               // .....................................*....
        // mul v6.4S, v17.4S, v6.4S             // .....................................*....
        // sqrdmulh v5.4S, v17.4S, v5.4S        // .....................................*....
        // mls v6.4S, v5.4S, v28.4S             // ......................................*...
        // add v16.4S, v19.4S, v6.4S            // ......................................*...
        // sub v19.4S, v19.4S, v6.4S            // ......................................*...
        // ldp q6, q5, [x7, #160]               // ......................................*...
        // mul v17.4S, v20.4S, v6.4S            // .......................................*..
        // sqrdmulh v5.4S, v20.4S, v5.4S        // .......................................*..
        // mls v17.4S, v5.4S, v28.4S            // ........................................*.
        // add v6.4S, v21.4S, v17.4S            // ........................................*.
        // sub v5.4S, v21.4S, v17.4S            // ........................................*.
        // str q16, [x5]                        // .......................................*..
        // str q6, [x5, #16]                    // ........................................*.
        // str q19, [x5, #32]                   // .......................................*..
        // str q5, [x5, #48]                    // .........................................*

        slothy_zone4_end:
    add x5, x5, #64
    add x8, x8, #64
    subs x9, x9, #64
    b.ne .Lwntt_spectral_reduce_loop
    ret
.Lwntt_save:
.Lwntt_save_loop:

    // Recover the first prime's residues into fixed CRT workspace.
        slothy_zone5_begin:
                                             // Instructions:    8
                                             // Expected cycles: 2
                                             // Expected IPC:    4.00
                                             //
                                             // ----- cycle (expected) ------>
                                             // 0                        25
                                             // |------------------------|----
        ldr q2, [x5]                         // *............................. // @slothy:reads=["ntt_x5_0"]
        mul v3.4S, v2.4S, v30.4S             // *.............................
        sqrdmulh v2.4S, v2.4S, v31.4S        // *.............................
        mls v3.4S, v2.4S, v28.4S             // *.............................
        sshr v4.4S, v3.4S, #31               // .*............................
        and v18.16B, v4.16B, v28.16B         // .*............................
        add v0.4S, v3.4S, v18.4S             // .*............................
        str q0, [x8]                         // .*............................ // @slothy:writes=["ntt_x8_0"]

                                              // ------ cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|-----
        // ldr q2, [x5]                       // *..............................
        // mul v3.4S, v2.4S, v30.4S           // *..............................
        // sqrdmulh v2.4S, v2.4S, v31.4S      // *..............................
        // mls v3.4S, v2.4S, v28.4S           // *..............................
        // sshr v4.4S, v3.4S, #31             // .*.............................
        // and v18.16B, v4.16B, v28.16B       // .*.............................
        // add v0.4S, v3.4S, v18.4S           // .*.............................
        // str q0, [x8]                       // .*.............................

        slothy_zone5_end:
    add x5, x5, #16
    add x8, x8, #16
    subs x9, x9, #16
    b.ne .Lwntt_save_loop
    ret
.Lwntt_pack:
.Lwntt_pack_loop:

    // Reconstruct coefficients above one machine word and integrate the outgoing carry.
        slothy_zone6_begin:
                                                // Instructions:    63
                                                // Expected cycles: 15
                                                // Expected IPC:    4.20
                                                //
                                                // ----- cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|----
        ldr q22, [x8]                           // *............................. // @slothy:reads=["ntt_x8_0"]
        ldr q4, [x6]                            // *............................. // @slothy:reads=["ntt_x6_0"]
        ldr q1, [x7, #96]                       // *............................. // @slothy:reads=["ntt_x7_96"]
        ldp q20, q19, [x7, #0]                  // *.............................
        ldr q3, [x5]                            // .*............................ // @slothy:reads=["ntt_x5_0"]
        sub v7.4S, v4.4S, v22.4S                // .*............................
        mul v4.4S, v7.4S, v20.4S                // .*............................
        sqrdmulh v20.4S, v7.4S, v19.4S          // .*............................
        sqrdmulh v0.4S, v3.4S, v31.4S           // ..*...........................
        mls v4.4S, v20.4S, v1.4S                // ..*...........................
        sshr v7.4S, v4.4S, #31                  // ..*...........................
        and v2.16B, v7.16B, v1.16B              // ..*...........................
        ldp q1, q23, [x7, #32]                  // ...*..........................
        add v21.4S, v4.4S, v2.4S                // ...*..........................
        mul v2.4S, v3.4S, v30.4S                // ...*..........................
        mls v2.4S, v0.4S, v28.4S                // ...*..........................
        mul v3.4S, v21.4S, v1.4S                // ....*.........................
        sqrdmulh v6.4S, v21.4S, v23.4S          // ....*.........................
        sshr v23.4S, v2.4S, #31                 // ....*.........................
        and v1.16B, v23.16B, v28.16B            // ....*.........................
        mls v3.4S, v6.4S, v28.4S                // .....*........................
        ldr q17, [x7, #160]                     // .....*........................ // @slothy:reads=["ntt_x7_160"]
        add v16.4S, v2.4S, v1.4S                // .....*........................
        sub v0.4S, v16.4S, v22.4S               // .....*........................
        ldp q16, q20, [x7, #64]                 // ......*.......................
        sub v23.4S, v0.4S, v3.4S                // ......*.......................
        uxtl v3.2D, v22.2S                      // ......*.......................
        mul v7.4S, v23.4S, v16.4S               // ......*.......................
        sqrdmulh v23.4S, v23.4S, v20.4S         // .......*......................
        mls v7.4S, v23.4S, v28.4S               // .......*......................
        ldr q23, [x7, #144]                     // .......*...................... // @slothy:reads=["ntt_x7_144"]
        sshr v20.4S, v7.4S, #31                 // .......*......................
        and v16.16B, v20.16B, v28.16B           // ........*.....................
        add v20.4S, v7.4S, v16.4S               // ........*.....................
        ldr q7, [x7, #128]                      // ........*..................... // @slothy:reads=["ntt_x7_128"]
        umull v18.2D, v20.2S, v17.2S            // ........*.....................
        umlal v3.2D, v21.2S, v7.2S              // .........*....................
        umlal v3.2D, v20.2S, v23.2S             // .........*....................
        umov x16, v3.d[0]                       // .........*....................
        ext v4.16B, v22.16B, v22.16B, #8        // .........*....................
        umov x17, v18.d[0]                      // ..........*...................
        umull2 v6.2D, v20.4S, v17.4S            // ..........*...................
        add x16, x16, x11                       // ..........*...................
        umov x15, v18.d[1]                      // ..........*...................
        add x11, x17, x16, lsr       #32        // ...........*..................
        str w16, [x0, #0]                       // ...........*.................. // @slothy:writes=["ntt_x0_0"]
        umov x17, v3.d[1]                       // ...........*..................
        uxtl v3.2D, v4.2S                       // ...........*..................
        add x16, x17, x11                       // ............*.................
        add x11, x15, x16, lsr       #32        // ............*.................
        str w16, [x0, #4]                       // ............*................. // @slothy:writes=["ntt_x0_4"]
        umlal2 v3.2D, v21.4S, v7.4S             // ............*.................
        umov x15, v6.d[0]                       // .............*................
        umlal2 v3.2D, v20.4S, v23.4S            // .............*................
        umov x16, v3.d[0]                       // .............*................
        add x16, x16, x11                       // .............*................
        add x11, x15, x16, lsr       #32        // ..............*...............
        str w16, [x0, #8]                       // ..............*............... // @slothy:writes=["ntt_x0_8"]
        umov x16, v3.d[1]                       // ..............*...............
        umov x15, v6.d[1]                       // ..............*...............
        add x13, x16, x11                       // ...............*..............
        add x11, x15, x13, lsr       #32        // ...............*..............
        str w13, [x0, #12]                      // ...............*.............. // @slothy:writes=["ntt_x0_12"]

                                                 // ------ cycle (expected) ------>
                                                 // 0                        25
                                                 // |------------------------|-----
        // ldr q22, [x8]                         // *..............................
        // ldr q4, [x6]                          // *..............................
        // ldr q3, [x5]                          // .*.............................
        // mul v2.4S, v3.4S, v30.4S              // ...*...........................
        // sqrdmulh v0.4S, v3.4S, v31.4S         // ..*............................
        // mls v2.4S, v0.4S, v28.4S              // ...*...........................
        // sshr v23.4S, v2.4S, #31               // ....*..........................
        // and v1.16B, v23.16B, v28.16B          // ....*..........................
        // add v16.4S, v2.4S, v1.4S              // .....*.........................
        // ldr q1, [x7, #96]                     // *..............................
        // sub v7.4S, v4.4S, v22.4S              // .*.............................
        // ldp q20, q19, [x7, #0]                // *..............................
        // mul v4.4S, v7.4S, v20.4S              // .*.............................
        // sqrdmulh v20.4S, v7.4S, v19.4S        // .*.............................
        // mls v4.4S, v20.4S, v1.4S              // ..*............................
        // sshr v7.4S, v4.4S, #31                // ..*............................
        // and v2.16B, v7.16B, v1.16B            // ..*............................
        // add v21.4S, v4.4S, v2.4S              // ...*...........................
        // ldp q1, q23, [x7, #32]                // ...*...........................
        // mul v3.4S, v21.4S, v1.4S              // ....*..........................
        // sqrdmulh v6.4S, v21.4S, v23.4S        // ....*..........................
        // mls v3.4S, v6.4S, v28.4S              // .....*.........................
        // sub v0.4S, v16.4S, v22.4S             // .....*.........................
        // sub v23.4S, v0.4S, v3.4S              // ......*........................
        // ldp q16, q20, [x7, #64]               // ......*........................
        // mul v7.4S, v23.4S, v16.4S             // ......*........................
        // sqrdmulh v23.4S, v23.4S, v20.4S       // .......*.......................
        // mls v7.4S, v23.4S, v28.4S             // .......*.......................
        // sshr v20.4S, v7.4S, #31               // .......*.......................
        // and v16.16B, v20.16B, v28.16B         // ........*......................
        // add v20.4S, v7.4S, v16.4S             // ........*......................
        // ldr q7, [x7, #128]                    // ........*......................
        // ldr q23, [x7, #144]                   // .......*.......................
        // ldr q17, [x7, #160]                   // .....*.........................
        // uxtl v3.2D, v22.2S                    // ......*........................
        // umlal v3.2D, v21.2S, v7.2S            // .........*.....................
        // umlal v3.2D, v20.2S, v23.2S           // .........*.....................
        // umull v18.2D, v20.2S, v17.2S          // ........*......................
        // umov x16, v3.d[0]                     // .........*.....................
        // umov x17, v18.d[0]                    // ..........*....................
        // add x16, x16, x11                     // ..........*....................
        // add x11, x17, x16, lsr   #32          // ...........*...................
        // str w16, [x0, #0]                     // ...........*...................
        // umov x17, v3.d[1]                     // ...........*...................
        // umov x15, v18.d[1]                    // ..........*....................
        // add x16, x17, x11                     // ............*..................
        // add x11, x15, x16, lsr   #32          // ............*..................
        // str w16, [x0, #4]                     // ............*..................
        // ext v4.16B, v22.16B, v22.16B, #8      // .........*.....................
        // uxtl v3.2D, v4.2S                     // ...........*...................
        // umlal2 v3.2D, v21.4S, v7.4S           // ............*..................
        // umlal2 v3.2D, v20.4S, v23.4S          // .............*.................
        // umull2 v6.2D, v20.4S, v17.4S          // ..........*....................
        // umov x16, v3.d[0]                     // .............*.................
        // umov x15, v6.d[0]                     // .............*.................
        // add x16, x16, x11                     // .............*.................
        // add x11, x15, x16, lsr   #32          // ..............*................
        // str w16, [x0, #8]                     // ..............*................
        // umov x16, v3.d[1]                     // ..............*................
        // umov x15, v6.d[1]                     // ..............*................
        // add x13, x16, x11                     // ...............*...............
        // add x11, x15, x13, lsr   #32          // ...............*...............
        // str w13, [x0, #12]                    // ...............*...............

        slothy_zone6_end:
    add x5, x5, #16
    add x6, x6, #16
    add x8, x8, #16
    add x0, x0, #16
    subs x9, x9, #16
    b.ne .Lwntt_pack_loop
    ret
.size mul8192, .-mul8192

.section .rodata
.p2align 4
.Lwntt_constants0:
    .word 33538049, 33538049, 33538049, 33538049
    .word 234897409, 234897409, 234897409, 234897409
    .word 8388608, 8388608, 8388608, 8388608
    .word 537133168, 537133168, 537133168, 537133168
    .word 64, 64, 64, 64
    .word 33554431, 33554431, 33554431, 33554431
    .word 16383, 16383, 16383, 16383
.Lwntt_f0_512:
    .word 1, 16712099, 12475334, 3561958
    .word 64, 1070096812, 798811397, 228076671
    .word 4804125, 8802883, 242917, 6273529
    .word 307614193, 563659720, 15554282, 401701988
    .word 6139687, 12025335, 13679621, -16074529
    .word 393131915, 769997392, 875923415, -1029272400
    .word 15240698, 11435582, -2692051, -5765705
    .word 975881147, 732234763, -172375427, -369185375
    .word -4476561, -8392121, -7054995, 7750122
    .word -286639856, -537358110, -451740243, 496250103
    .word 13464684, -5297196, 4932339, -12086541
    .word 862160727, -339186152, 315823897, -773916490
    .word 16083485, 11543308, 2414503, 8903300
    .word 1029845864, 739132595, 154603677, 570089547
    .word 2192338, -4856490, 3983588, 16548644
    .word 140378172, -310967190, 255074172, 1059630582
    .word 10424339, -5239763, 5489875, 10430294
    .word 667483596, -335508645, 351523632, 667864902
    .word 7918399, 9325310, -7694833, 8526977
    .word 507025092, 597111380, -492709878, 545993110
    .word 10522988, -3260205, 6005586, 15885663
    .word 673800216, -208755045, 384545259, 1017179071
    .word 3875105, 4227620, 9657314, 8271101
    .word 248127869, 270699850, 618370016, 529609046
    .word -12659089, 9681031, 16460002, -7830889
    .word -810577462, 619888646, 1053954723, -501421716
    .word 6293486, -6397875, -4209803, -988453
    .word 402979859, -409664019, -269559005, -63291894
    .word 8104054, -11461982, -3686954, 589285
    .word 518912816, -733925188, -236080323, 37732663
    .word 9474757, -13144610, -3914684, -14991563
    .word 606680661, -841665985, -250662162, -959928719
    .word 9793727, 6951213, -2604505, 7803773
    .word 627104713, 445094950, -166769746, 499685444
    .word -5451882, -9996655, 7737795, -5882731
    .word -349090892, -640098449, 495460789, -376678698
    .word 16753300, -2017786, -4340882, -1466741
    .word 1072734964, -129201387, -277952159, -93917279
    .word 1991810, 7363514, -13179805, 4064373
    .word 127538111, 471495104, -843919565, 260246938
    .word -4234185, 11909079, -8923153, 4424972
    .word -271120215, 762553374, -571360760, 283336547
    .word 10542453, 12209579, -10630913, -7287199
    .word 675046584, 781794768, -680710790, -466608558
    .word 12087618, 6452874, 9171810, 10476677
    .word 773985452, 413185675, 587282582, 670834864
    .word 279779, -12755214, -1826293, 11459296
    .word 17914603, -816732467, -116939848, 733753200
    .word -11101398, -4825458, 14988069, -12124324
    .word -710836539, -308980172, 959704993, -776335783
    .word 3695491, -260568, 9146026, 2569613
    .word 236626957, -16684498, 585631599, 164535567
    .word -304118, 6435925, -15370336, -10098393
    .word -19473060, 412100409, -984182032, -646612862
    .word -2858163, -7486867, 8889741, -14098959
    .word -183011788, -479393553, 569221347, -902774157
    .word 8008960, 2185626, 8308927, 14050133
    .word 512823827, 139948394, 532031093, 899647766
    .word -12222564, -4797572, 3851879, -15142677
    .word -782626214, -307194596, 246640679, -969604739
    .word -7244859, 16601476, -12177316, 1867177
    .word -463897475, 1063013482, -779728928, 119557702
    .word 8861992, 6007462, 9707572, -1956513
    .word 567444544, 384665381, 621588099, -125277999
    .word 12389077, 460633, -11778548, 7058566
    .word 793288252, 29494913, -754195309, 451968898
    .word 6966236, -2576042, 14128643, 12654997
    .word 446056892, -164947224, 904674861, 810315446
    .word -11508228, 12921897, -12187981, -11476272
    .word -736886378, 827405390, -780411821, -734840195
    .word 4865265, 16334909, -13684730, -11704557
    .word 311529065, 1045944860, -876250551, -749457572
    .word 4109045, 1681603, 8269294, 6360167
    .word 263107343, 107675165, 529493342, 407249528
    .word 4321421, -14230745, -2530073, -3480869
    .word 276706046, -911212581, -162003771, -222884440
    .word -9354257, -4616144, 5691357, 10979461
    .word -598964893, -295577532, 364424779, 703028759
    .word -12995016, -963485, -4613772, 4816267
    .word -832087292, -61693162, -295425650, 308391661
    .word -11625558, -15618988, -8515645, 15158226
    .word -744399166, -1000103534, -545267508, 970600361
    .word 10868558, 11829523, -7794690, 8237325
    .word 695927500, 757459303, -499103848, 527446326
    .word -1612194, 14847483, 8748357, -14875827
    .word -103230819, 950703094, 560168351, -952517996
    .word -5078337, 5659538, -5531725, -9299598
    .word -325172334, 362387368, -354203340, -595465009
    .word -13837516, -639805, 15667338, 6287738
    .word -886033631, -40967522, 1003199446, 402611808
    .word -14570591, -8080873, 16624902, -4192119
    .word -932973350, -517428507, 1064513478, -268426676
    .word -1517525, 8624188, -6252732, 581429
    .word -97169043, 552217653, -400370329, 37229633
    .word -12851201, 12348713, -15923866, 7645611
    .word -822878636, 790703694, -1019625258, 489558131
    .word 9801917, 10264054, 13483701, 2137163
    .word 627629129, 657220345, 863378410, 136845247
    .word 200391, 12347814, -15054915, -5971289
    .word 12831289, 790646130, -963985227, -382349179
    .word -6283670, -15774049, 14671448, -15016926
    .word -402351329, -1010032286, 939431351, -961552744
    .word -5309948, -6990763, 6958747, 4513415
    .word -340002679, -447627387, 445577362, 288999665
    .word -10181218, -99510, -3273776, -9602605
    .word -651916251, -6371751, -209624013, -614866930
    .word 13199301, -7128304, 5414501, 8262659
    .word 845167918, -456434311, 346697339, 529068494
    .word -1626704, 2385263, -3497530, -16752898
    .word -104159912, 152731403, -223951265, -1072709224
    .word 12671784, -11282200, -8762250, -15940402
    .word 811390339, -722413519, -561057937, -1020684078
    .word 9900307, 10218292, 2540610, -9427267
    .word 633929165, 654290146, 162678468, -603639816
    .word -7203465, 7890759, 6457827, 12293225
    .word -461246964, 505255268, 413502821, 787150727
    .word -9818328, 1643979, 3599170, -610494
    .word -628679946, 105266052, 230459402, -39090702
    .word 7257433, 5454365, -13966190, 12897300
    .word 464702604, 349249882, -894272790, 825830413
    .word -3820491, 5881680, -7231673, 3818911
    .word -244630865, 376611401, -463053158, 244529696
    .word -16553537, 16576765, 2679681, 5635111
    .word -1059943887, 1061431205, 171583360, 360823276
    .word -6841570, 15968047, 9451573, -1367729
    .word -438074370, 1022454223, 605196160, -87577416
    .word 76436, 8788852, 10820456, -60094
    .word 4894294, 562761297, 692847468, -3847895
.Lwntt_f0_256:
    .word 1, 12475334, 4804125, 242917
    .word 64, 798811397, 307614193, 15554282
    .word 6139687, 13679621, 15240698, -2692051
    .word 393131915, 875923415, 975881147, -172375427
    .word -4476561, -7054995, 13464684, 4932339
    .word -286639856, -451740243, 862160727, 315823897
    .word 16083485, 2414503, 2192338, 3983588
    .word 1029845864, 154603677, 140378172, 255074172
    .word 10424339, 5489875, 7918399, -7694833
    .word 667483596, 351523632, 507025092, -492709878
    .word 10522988, 6005586, 3875105, 9657314
    .word 673800216, 384545259, 248127869, 618370016
    .word -12659089, 16460002, 6293486, -4209803
    .word -810577462, 1053954723, 402979859, -269559005
    .word 8104054, -3686954, 9474757, -3914684
    .word 518912816, -236080323, 606680661, -250662162
    .word 9793727, -2604505, -5451882, 7737795
    .word 627104713, -166769746, -349090892, 495460789
    .word 16753300, -4340882, 1991810, -13179805
    .word 1072734964, -277952159, 127538111, -843919565
    .word -4234185, -8923153, 10542453, -10630913
    .word -271120215, -571360760, 675046584, -680710790
    .word 12087618, 9171810, 279779, -1826293
    .word 773985452, 587282582, 17914603, -116939848
    .word -11101398, 14988069, 3695491, 9146026
    .word -710836539, 959704993, 236626957, 585631599
    .word -304118, -15370336, -2858163, 8889741
    .word -19473060, -984182032, -183011788, 569221347
    .word 8008960, 8308927, -12222564, 3851879
    .word 512823827, 532031093, -782626214, 246640679
    .word -7244859, -12177316, 8861992, 9707572
    .word -463897475, -779728928, 567444544, 621588099
    .word 12389077, -11778548, 6966236, 14128643
    .word 793288252, -754195309, 446056892, 904674861
    .word -11508228, -12187981, 4865265, -13684730
    .word -736886378, -780411821, 311529065, -876250551
    .word 4109045, 8269294, 4321421, -2530073
    .word 263107343, 529493342, 276706046, -162003771
    .word -9354257, 5691357, -12995016, -4613772
    .word -598964893, 364424779, -832087292, -295425650
    .word -11625558, -8515645, 10868558, -7794690
    .word -744399166, -545267508, 695927500, -499103848
    .word -1612194, 8748357, -5078337, -5531725
    .word -103230819, 560168351, -325172334, -354203340
    .word -13837516, 15667338, -14570591, 16624902
    .word -886033631, 1003199446, -932973350, 1064513478
    .word -1517525, -6252732, -12851201, -15923866
    .word -97169043, -400370329, -822878636, -1019625258
    .word 9801917, 13483701, 200391, -15054915
    .word 627629129, 863378410, 12831289, -963985227
    .word -6283670, 14671448, -5309948, 6958747
    .word -402351329, 939431351, -340002679, 445577362
    .word -10181218, -3273776, 13199301, 5414501
    .word -651916251, -209624013, 845167918, 346697339
    .word -1626704, -3497530, 12671784, -8762250
    .word -104159912, -223951265, 811390339, -561057937
    .word 9900307, 2540610, -7203465, 6457827
    .word 633929165, 162678468, -461246964, 413502821
    .word -9818328, 3599170, 7257433, -13966190
    .word -628679946, 230459402, 464702604, -894272790
    .word -3820491, -7231673, -16553537, 2679681
    .word -244630865, -463053158, -1059943887, 171583360
    .word -6841570, 9451573, 76436, 10820456
    .word -438074370, 605196160, 4894294, 692847468
.Lwntt_f0_128:
    .word 1, 4804125, 6139687, 15240698
    .word 64, 307614193, 393131915, 975881147
    .word -4476561, 13464684, 16083485, 2192338
    .word -286639856, 862160727, 1029845864, 140378172
    .word 10424339, 7918399, 10522988, 3875105
    .word 667483596, 507025092, 673800216, 248127869
    .word -12659089, 6293486, 8104054, 9474757
    .word -810577462, 402979859, 518912816, 606680661
    .word 9793727, -5451882, 16753300, 1991810
    .word 627104713, -349090892, 1072734964, 127538111
    .word -4234185, 10542453, 12087618, 279779
    .word -271120215, 675046584, 773985452, 17914603
    .word -11101398, 3695491, -304118, -2858163
    .word -710836539, 236626957, -19473060, -183011788
    .word 8008960, -12222564, -7244859, 8861992
    .word 512823827, -782626214, -463897475, 567444544
    .word 12389077, 6966236, -11508228, 4865265
    .word 793288252, 446056892, -736886378, 311529065
    .word 4109045, 4321421, -9354257, -12995016
    .word 263107343, 276706046, -598964893, -832087292
    .word -11625558, 10868558, -1612194, -5078337
    .word -744399166, 695927500, -103230819, -325172334
    .word -13837516, -14570591, -1517525, -12851201
    .word -886033631, -932973350, -97169043, -822878636
    .word 9801917, 200391, -6283670, -5309948
    .word 627629129, 12831289, -402351329, -340002679
    .word -10181218, 13199301, -1626704, 12671784
    .word -651916251, 845167918, -104159912, 811390339
    .word 9900307, -7203465, -9818328, 7257433
    .word 633929165, -461246964, -628679946, 464702604
    .word -3820491, -16553537, -6841570, 76436
    .word -244630865, -1059943887, -438074370, 4894294
.Lwntt_f0_64:
    .word 1, 6139687, -4476561, 16083485
    .word 64, 393131915, -286639856, 1029845864
    .word 10424339, 10522988, -12659089, 8104054
    .word 667483596, 673800216, -810577462, 518912816
    .word 9793727, 16753300, -4234185, 12087618
    .word 627104713, 1072734964, -271120215, 773985452
    .word -11101398, -304118, 8008960, -7244859
    .word -710836539, -19473060, 512823827, -463897475
    .word 12389077, -11508228, 4109045, -9354257
    .word 793288252, -736886378, 263107343, -598964893
    .word -11625558, -1612194, -13837516, -1517525
    .word -744399166, -103230819, -886033631, -97169043
    .word 9801917, -6283670, -10181218, -1626704
    .word 627629129, -402351329, -651916251, -104159912
    .word 9900307, -9818328, -3820491, -6841570
    .word 633929165, -628679946, -244630865, -438074370
.Lwntt_f0_32:
    .word 1, -4476561, 10424339, -12659089
    .word 64, -286639856, 667483596, -810577462
    .word 9793727, -4234185, -11101398, 8008960
    .word 627104713, -271120215, -710836539, 512823827
    .word 12389077, 4109045, -11625558, -13837516
    .word 793288252, 263107343, -744399166, -886033631
    .word 9801917, -10181218, 9900307, -3820491
    .word 627629129, -651916251, 633929165, -244630865
.Lwntt_i0_512:
    .word 1, 60094, -10820456, -8788852
    .word 64, 3847895, -692847468, -562761297
    .word -76436, 1367729, -9451573, -15968047
    .word -4894294, 87577416, -605196160, -1022454223
    .word 6841570, -5635111, -2679681, -16576765
    .word 438074370, -360823276, -171583360, -1061431205
    .word 16553537, -3818911, 7231673, -5881680
    .word 1059943887, -244529696, 463053158, -376611401
    .word 3820491, -12897300, 13966190, -5454365
    .word 244630865, -825830413, 894272790, -349249882
    .word -7257433, 610494, -3599170, -1643979
    .word -464702604, 39090702, -230459402, -105266052
    .word 9818328, -12293225, -6457827, -7890759
    .word 628679946, -787150727, -413502821, -505255268
    .word 7203465, 9427267, -2540610, -10218292
    .word 461246964, 603639816, -162678468, -654290146
    .word -9900307, 15940402, 8762250, 11282200
    .word -633929165, 1020684078, 561057937, 722413519
    .word -12671784, 16752898, 3497530, -2385263
    .word -811390339, 1072709224, 223951265, -152731403
    .word 1626704, -8262659, -5414501, 7128304
    .word 104159912, -529068494, -346697339, 456434311
    .word -13199301, 9602605, 3273776, 99510
    .word -845167918, 614866930, 209624013, 6371751
    .word 10181218, -4513415, -6958747, 6990763
    .word 651916251, -288999665, -445577362, 447627387
    .word 5309948, 15016926, -14671448, 15774049
    .word 340002679, 961552744, -939431351, 1010032286
    .word 6283670, 5971289, 15054915, -12347814
    .word 402351329, 382349179, 963985227, -790646130
    .word -200391, -2137163, -13483701, -10264054
    .word -12831289, -136845247, -863378410, -657220345
    .word -9801917, -7645611, 15923866, -12348713
    .word -627629129, -489558131, 1019625258, -790703694
    .word 12851201, -581429, 6252732, -8624188
    .word 822878636, -37229633, 400370329, -552217653
    .word 1517525, 4192119, -16624902, 8080873
    .word 97169043, 268426676, -1064513478, 517428507
    .word 14570591, -6287738, -15667338, 639805
    .word 932973350, -402611808, -1003199446, 40967522
    .word 13837516, 9299598, 5531725, -5659538
    .word 886033631, 595465009, 354203340, -362387368
    .word 5078337, 14875827, -8748357, -14847483
    .word 325172334, 952517996, -560168351, -950703094
    .word 1612194, -8237325, 7794690, -11829523
    .word 103230819, -527446326, 499103848, -757459303
    .word -10868558, -15158226, 8515645, 15618988
    .word -695927500, -970600361, 545267508, 1000103534
    .word 11625558, -4816267, 4613772, 963485
    .word 744399166, -308391661, 295425650, 61693162
    .word 12995016, -10979461, -5691357, 4616144
    .word 832087292, -703028759, -364424779, 295577532
    .word 9354257, 3480869, 2530073, 14230745
    .word 598964893, 222884440, 162003771, 911212581
    .word -4321421, -6360167, -8269294, -1681603
    .word -276706046, -407249528, -529493342, -107675165
    .word -4109045, 11704557, 13684730, -16334909
    .word -263107343, 749457572, 876250551, -1045944860
    .word -4865265, 11476272, 12187981, -12921897
    .word -311529065, 734840195, 780411821, -827405390
    .word 11508228, -12654997, -14128643, 2576042
    .word 736886378, -810315446, -904674861, 164947224
    .word -6966236, -7058566, 11778548, -460633
    .word -446056892, -451968898, 754195309, -29494913
    .word -12389077, 1956513, -9707572, -6007462
    .word -793288252, 125277999, -621588099, -384665381
    .word -8861992, -1867177, 12177316, -16601476
    .word -567444544, -119557702, 779728928, -1063013482
    .word 7244859, 15142677, -3851879, 4797572
    .word 463897475, 969604739, -246640679, 307194596
    .word 12222564, -14050133, -8308927, -2185626
    .word 782626214, -899647766, -532031093, -139948394
    .word -8008960, 14098959, -8889741, 7486867
    .word -512823827, 902774157, -569221347, 479393553
    .word 2858163, 10098393, 15370336, -6435925
    .word 183011788, 646612862, 984182032, -412100409
    .word 304118, -2569613, -9146026, 260568
    .word 19473060, -164535567, -585631599, 16684498
    .word -3695491, 12124324, -14988069, 4825458
    .word -236626957, 776335783, -959704993, 308980172
    .word 11101398, -11459296, 1826293, 12755214
    .word 710836539, -733753200, 116939848, 816732467
    .word -279779, -10476677, -9171810, -6452874
    .word -17914603, -670834864, -587282582, -413185675
    .word -12087618, 7287199, 10630913, -12209579
    .word -773985452, 466608558, 680710790, -781794768
    .word -10542453, -4424972, 8923153, -11909079
    .word -675046584, -283336547, 571360760, -762553374
    .word 4234185, -4064373, 13179805, -7363514
    .word 271120215, -260246938, 843919565, -471495104
    .word -1991810, 1466741, 4340882, 2017786
    .word -127538111, 93917279, 277952159, 129201387
    .word -16753300, 5882731, -7737795, 9996655
    .word -1072734964, 376678698, -495460789, 640098449
    .word 5451882, -7803773, 2604505, -6951213
    .word 349090892, -499685444, 166769746, -445094950
    .word -9793727, 14991563, 3914684, 13144610
    .word -627104713, 959928719, 250662162, 841665985
    .word -9474757, -589285, 3686954, 11461982
    .word -606680661, -37732663, 236080323, 733925188
    .word -8104054, 988453, 4209803, 6397875
    .word -518912816, 63291894, 269559005, 409664019
    .word -6293486, 7830889, -16460002, -9681031
    .word -402979859, 501421716, -1053954723, -619888646
    .word 12659089, -8271101, -9657314, -4227620
    .word 810577462, -529609046, -618370016, -270699850
    .word -3875105, -15885663, -6005586, 3260205
    .word -248127869, -1017179071, -384545259, 208755045
    .word -10522988, -8526977, 7694833, -9325310
    .word -673800216, -545993110, 492709878, -597111380
    .word -7918399, -10430294, -5489875, 5239763
    .word -507025092, -667864902, -351523632, 335508645
    .word -10424339, -16548644, -3983588, 4856490
    .word -667483596, -1059630582, -255074172, 310967190
    .word -2192338, -8903300, -2414503, -11543308
    .word -140378172, -570089547, -154603677, -739132595
    .word -16083485, 12086541, -4932339, 5297196
    .word -1029845864, 773916490, -315823897, 339186152
    .word -13464684, -7750122, 7054995, 8392121
    .word -862160727, -496250103, 451740243, 537358110
    .word 4476561, 5765705, 2692051, -11435582
    .word 286639856, 369185375, 172375427, -732234763
    .word -15240698, 16074529, -13679621, -12025335
    .word -975881147, 1029272400, -875923415, -769997392
    .word -6139687, -6273529, -242917, -8802883
    .word -393131915, -401701988, -15554282, -563659720
    .word -4804125, -3561958, -12475334, -16712099
    .word -307614193, -228076671, -798811397, -1070096812
.Lwntt_i0_256:
    .word 1, -10820456, -76436, -9451573
    .word 64, -692847468, -4894294, -605196160
    .word 6841570, -2679681, 16553537, 7231673
    .word 438074370, -171583360, 1059943887, 463053158
    .word 3820491, 13966190, -7257433, -3599170
    .word 244630865, 894272790, -464702604, -230459402
    .word 9818328, -6457827, 7203465, -2540610
    .word 628679946, -413502821, 461246964, -162678468
    .word -9900307, 8762250, -12671784, 3497530
    .word -633929165, 561057937, -811390339, 223951265
    .word 1626704, -5414501, -13199301, 3273776
    .word 104159912, -346697339, -845167918, 209624013
    .word 10181218, -6958747, 5309948, -14671448
    .word 651916251, -445577362, 340002679, -939431351
    .word 6283670, 15054915, -200391, -13483701
    .word 402351329, 963985227, -12831289, -863378410
    .word -9801917, 15923866, 12851201, 6252732
    .word -627629129, 1019625258, 822878636, 400370329
    .word 1517525, -16624902, 14570591, -15667338
    .word 97169043, -1064513478, 932973350, -1003199446
    .word 13837516, 5531725, 5078337, -8748357
    .word 886033631, 354203340, 325172334, -560168351
    .word 1612194, 7794690, -10868558, 8515645
    .word 103230819, 499103848, -695927500, 545267508
    .word 11625558, 4613772, 12995016, -5691357
    .word 744399166, 295425650, 832087292, -364424779
    .word 9354257, 2530073, -4321421, -8269294
    .word 598964893, 162003771, -276706046, -529493342
    .word -4109045, 13684730, -4865265, 12187981
    .word -263107343, 876250551, -311529065, 780411821
    .word 11508228, -14128643, -6966236, 11778548
    .word 736886378, -904674861, -446056892, 754195309
    .word -12389077, -9707572, -8861992, 12177316
    .word -793288252, -621588099, -567444544, 779728928
    .word 7244859, -3851879, 12222564, -8308927
    .word 463897475, -246640679, 782626214, -532031093
    .word -8008960, -8889741, 2858163, 15370336
    .word -512823827, -569221347, 183011788, 984182032
    .word 304118, -9146026, -3695491, -14988069
    .word 19473060, -585631599, -236626957, -959704993
    .word 11101398, 1826293, -279779, -9171810
    .word 710836539, 116939848, -17914603, -587282582
    .word -12087618, 10630913, -10542453, 8923153
    .word -773985452, 680710790, -675046584, 571360760
    .word 4234185, 13179805, -1991810, 4340882
    .word 271120215, 843919565, -127538111, 277952159
    .word -16753300, -7737795, 5451882, 2604505
    .word -1072734964, -495460789, 349090892, 166769746
    .word -9793727, 3914684, -9474757, 3686954
    .word -627104713, 250662162, -606680661, 236080323
    .word -8104054, 4209803, -6293486, -16460002
    .word -518912816, 269559005, -402979859, -1053954723
    .word 12659089, -9657314, -3875105, -6005586
    .word 810577462, -618370016, -248127869, -384545259
    .word -10522988, 7694833, -7918399, -5489875
    .word -673800216, 492709878, -507025092, -351523632
    .word -10424339, -3983588, -2192338, -2414503
    .word -667483596, -255074172, -140378172, -154603677
    .word -16083485, -4932339, -13464684, 7054995
    .word -1029845864, -315823897, -862160727, 451740243
    .word 4476561, 2692051, -15240698, -13679621
    .word 286639856, 172375427, -975881147, -875923415
    .word -6139687, -242917, -4804125, -12475334
    .word -393131915, -15554282, -307614193, -798811397
.Lwntt_i0_128:
    .word 1, -76436, 6841570, 16553537
    .word 64, -4894294, 438074370, 1059943887
    .word 3820491, -7257433, 9818328, 7203465
    .word 244630865, -464702604, 628679946, 461246964
    .word -9900307, -12671784, 1626704, -13199301
    .word -633929165, -811390339, 104159912, -845167918
    .word 10181218, 5309948, 6283670, -200391
    .word 651916251, 340002679, 402351329, -12831289
    .word -9801917, 12851201, 1517525, 14570591
    .word -627629129, 822878636, 97169043, 932973350
    .word 13837516, 5078337, 1612194, -10868558
    .word 886033631, 325172334, 103230819, -695927500
    .word 11625558, 12995016, 9354257, -4321421
    .word 744399166, 832087292, 598964893, -276706046
    .word -4109045, -4865265, 11508228, -6966236
    .word -263107343, -311529065, 736886378, -446056892
    .word -12389077, -8861992, 7244859, 12222564
    .word -793288252, -567444544, 463897475, 782626214
    .word -8008960, 2858163, 304118, -3695491
    .word -512823827, 183011788, 19473060, -236626957
    .word 11101398, -279779, -12087618, -10542453
    .word 710836539, -17914603, -773985452, -675046584
    .word 4234185, -1991810, -16753300, 5451882
    .word 271120215, -127538111, -1072734964, 349090892
    .word -9793727, -9474757, -8104054, -6293486
    .word -627104713, -606680661, -518912816, -402979859
    .word 12659089, -3875105, -10522988, -7918399
    .word 810577462, -248127869, -673800216, -507025092
    .word -10424339, -2192338, -16083485, -13464684
    .word -667483596, -140378172, -1029845864, -862160727
    .word 4476561, -15240698, -6139687, -4804125
    .word 286639856, -975881147, -393131915, -307614193
.Lwntt_i0_64:
    .word 1, 6841570, 3820491, 9818328
    .word 64, 438074370, 244630865, 628679946
    .word -9900307, 1626704, 10181218, 6283670
    .word -633929165, 104159912, 651916251, 402351329
    .word -9801917, 1517525, 13837516, 1612194
    .word -627629129, 97169043, 886033631, 103230819
    .word 11625558, 9354257, -4109045, 11508228
    .word 744399166, 598964893, -263107343, 736886378
    .word -12389077, 7244859, -8008960, 304118
    .word -793288252, 463897475, -512823827, 19473060
    .word 11101398, -12087618, 4234185, -16753300
    .word 710836539, -773985452, 271120215, -1072734964
    .word -9793727, -8104054, 12659089, -10522988
    .word -627104713, -518912816, 810577462, -673800216
    .word -10424339, -16083485, 4476561, -6139687
    .word -667483596, -1029845864, 286639856, -393131915
.Lwntt_i0_32:
    .word 1, 3820491, -9900307, 10181218
    .word 64, 244630865, -633929165, 651916251
    .word -9801917, 13837516, 11625558, -4109045
    .word -627629129, 886033631, 744399166, -263107343
    .word -12389077, -8008960, 11101398, 4234185
    .word -793288252, -512823827, 710836539, 271120215
    .word -9793727, 12659089, -10424339, 4476561
    .word -627104713, 810577462, -667483596, 286639856
.Lwntt_bottom0:
    .word 1, 10424339, 9793727, -11101398
    .word 64, 667483596, 627104713, -710836539
    .word 12389077, -11625558, 9801917, 9900307
    .word 793288252, -744399166, 627629129, 633929165
    .word 1, 9793727, 12389077, 9801917
    .word 64, 627104713, 793288252, 627629129
    .word 1, 12389077, 1, 12389077
    .word 64, 793288252, 64, 793288252
    .word 1, -9900307, -9801917, 11625558
    .word 64, -633929165, -627629129, 744399166
    .word -12389077, 11101398, -9793727, -10424339
    .word -793288252, 710836539, -627104713, -667483596
    .word 1, -9801917, -12389077, -9793727
    .word 64, -627629129, -793288252, -627104713
    .word 1, -12389077, 1, -12389077
    .word 64, -793288252, 64, -793288252
.Lwntt_constants1:
    .word 33540097, 33540097, 33540097, 33540097
    .word 171980801, 171980801, 171980801, 171980801
    .word 8388608, 8388608, 8388608, 8388608
    .word 537100370, 537100370, 537100370, 537100370
    .word 64, 64, 64, 64
    .word 33554431, 33554431, 33554431, 33554431
    .word 14335, 14335, 14335, 14335
.Lwntt_f1_512:
    .word 1, 6041499, 1467624, -11114544
    .word 64, 386821192, 93968081, -711634838
    .word 8716133, -13668282, 14222774, -2707529
    .word 558070929, -875143924, 910646579, -173355916
    .word 5101026, -5089118, 3751145, -1675090
    .word 326605195, -325842757, 240175887, -107251580
    .word -1092100, -13796351, -11555061, -1141997
    .word -69924273, -883343843, -739839976, -73119046
    .word -8080118, 9982059, -4243924, -2530620
    .word -517348572, 639124821, -271727222, -162028901
    .word 11916615, -3085779, -4466823, -11721671
    .word 762989321, -197574263, -285998855, -750507573
    .word -3439320, 11932469, -11677665, -13583245
    .word -220210558, 764004411, -747689985, -869699230
    .word -2032609, -3066378, -15983739, -13890800
    .word -130142575, -196332068, -1023396508, -889391162
    .word -7423851, 4459728, 11530232, -11922890
    .word -475329533, 285544581, 738250241, -763391093
    .word -7010836, -14887199, -7916489, 13602952
    .word -448885275, -953187953, -506871840, 870961017
    .word -5490948, 13968932, -1501459, -9653003
    .word -351570869, 894393748, -96134446, -618056236
    .word 7109484, -10843139, -6509908, -15368534
    .word 455201445, -694257494, -416812181, -984006560
    .word 652440, 16327926, 373307, -2875378
    .word 41774007, 1045433890, 23901859, -184102844
    .word -3171927, 7702571, 1571667, -10391964
    .word -203090091, 493175236, 100629679, -665369953
    .word -3341676, -8705308, 9705807, 8341145
    .word -213958671, -557377833, 621437136, 534061440
    .word -3903332, -1254162, -8695665, 8732175
    .word -249920018, -80300674, -556760417, 559098056
    .word 6718443, 12698888, -3066725, 642219
    .word 430164125, 813076191, -196354286, 41119583
    .word 13485224, -7788238, -1429693, -8269688
    .word 863423204, -498660268, -91539459, -529486237
    .word 16708888, -6620989, -7318080, 13922413
    .word 1069825879, -423924403, -468557295, 891415259
    .word -13520677, 5583633, -9553532, -10401533
    .word -865693166, 357505244, -611687371, -665982631
    .word 8681621, 901279, 9129756, -15654390
    .word 555861217, 57706509, 584554115, -1002309163
    .word 15048923, 6735058, 6694452, -2144484
    .word 963542713, 431227940, 428628045, -137305635
    .word 4267741, 5896173, -6296881, -13563145
    .word 273252162, 377516353, -403172626, -868412280
    .word -16593946, 14430759, -7732022, 455869
    .word -1062466447, 923963308, -495060906, 29188086
    .word -12957524, -13569700, -7765334, -13376819
    .word -829635970, -868831979, -497193785, -856482319
    .word -986786, -15010755, -2968101, -2383610
    .word -63181296, -961098917, -190039652, -152616240
    .word -2624052, -11125540, -14214811, 14664968
    .word -168011105, -712338883, -910136729, 938959091
    .word 9635130, 12291229, 8355241, -1239711
    .word 616911875, 786974864, 534963969, -79375414
    .word -7866107, -13514802, 13967632, -7067461
    .word -503646014, -865317006, 894310512, -452510824
    .word -5778674, 234877, -5263253, -13994718
    .word -369993203, 15038553, -336992161, -896044757
    .word 9158810, -1270045, -7606765, 8827598
    .word 586414366, -81317620, -487041032, 565207738
    .word -16049813, -5661232, -14791600, -7123928
    .word -1027627051, -362473703, -947067002, -456126257
    .word -14776120, 5490156, -2602269, 13046646
    .word -946075859, 351520159, -166616397, 835342216
    .word -8673660, -1026838, 2671152, 11545492
    .word -555351495, -65745720, 171026793, 739227298
    .word 13165294, -15853392, -10558110, 13788486
    .word 842938933, -1015050734, -676007842, 882840268
    .word -12057222, -3927395, -15064201, -6409836
    .word -771992016, -251460708, -964520923, -410404836
    .word 9270969, -3363395, -15162625, -2527699
    .word 593595610, -215349281, -970822751, -161841877
    .word -16495925, -9288491, -3235951, -8830801
    .word -1056190422, -594717497, -207189379, -565412818
    .word -15775612, 475140, -4906982, -5289367
    .word -1010070687, 30421957, -314181071, -338664171
    .word -9083316, -13583552, -12067467, 15934412
    .word -581580685, -869718886, -772647976, 1020238230
    .word 8631472, -6535871, -3773402, -1719280
    .word 552650309, -418474523, -241600944, -110080948
    .word 4239210, -1553313, 12503928, 7414681
    .word 271425397, -99454521, 800593419, 474742402
    .word 3234686, 13476682, 3936587, 6122377
    .word 207108384, 862876283, 252049248, 391999597
    .word 13690650, -11023955, -5233802, -16022254
    .word 876576088, -705834664, -335106491, -1025862521
    .word -1031799, 15641331, 8863877, 12498610
    .word -66063359, 1001473030, 567530586, 800252921
    .word 10135925, 13252855, -10569337, 3955347
    .word 648976453, 848545232, -676726677, 253250401
    .word 12655854, 9897253, -1086346, 1448403
    .word 810320838, 633694917, -69555859, 92737411
    .word 14589088, 6736806, 2104149, 14214896
    .word 934100695, 431339859, 134723092, 910142172
    .word -4239008, 14492619, 15635344, -5366070
    .word -271412464, 927924040, 1001089698, -343575261
    .word 13339136, 9358405, -15384581, -16401683
    .word 854069576, 599193905, -985034007, -1050156356
    .word 10513692, -10774971, -8457139, 13055044
    .word 673163875, -689892877, -541488229, 835879918
    .word 15208278, 14863915, 4820591, -8401325
    .word 973745792, 951697141, 308649684, -537914606
    .word 1144992, -9282757, -8200886, -12039132
    .word 73310808, -594350364, -525081027, -770833761
    .word 13153489, 4037232, 4370719, 12120942
    .word 842183090, 258493281, 279845571, 776071839
    .word -4989691, -11265052, -13185689, -7742432
    .word -319476710, -721271467, -844244771, -495727431
    .word -3866846, 3360868, 9038787, -16747479
    .word -247583916, 215187484, 578729611, -1072296759
    .word -3652673, -14075968, -3315345, -10675210
    .word -233870985, -901246979, -212272766, -683505445
    .word 15521607, -11370594, -14289080, -15546694
    .word 993807419, -728029042, -914891977, -995413673
    .word 15983524, -10507799, -6254436, 3820345
    .word 1023382742, -672786561, -400454985, 244606580
    .word -7253395, -925016, 1263253, -6715812
    .word -464415686, -59226326, 80882746, -429995669
    .word -15520997, 7274314, 3957101, 10774448
    .word -993768362, 465755074, 253362705, 689859391
    .word 1522280, -9200165, -4738547, -11948282
    .word 97467560, -589062217, -303396624, -765016876
    .word -349766, 15792057, 6208601, -8886178
    .word -22394591, 1011123616, 397520291, -568958460
    .word -13398160, -4484077, -9123941, -3050581
    .word -857848727, -287103583, -584181796, -195320628
.Lwntt_f1_256:
    .word 1, 1467624, 8716133, 14222774
    .word 64, 93968081, 558070929, 910646579
    .word 5101026, 3751145, -1092100, -11555061
    .word 326605195, 240175887, -69924273, -739839976
    .word -8080118, -4243924, 11916615, -4466823
    .word -517348572, -271727222, 762989321, -285998855
    .word -3439320, -11677665, -2032609, -15983739
    .word -220210558, -747689985, -130142575, -1023396508
    .word -7423851, 11530232, -7010836, -7916489
    .word -475329533, 738250241, -448885275, -506871840
    .word -5490948, -1501459, 7109484, -6509908
    .word -351570869, -96134446, 455201445, -416812181
    .word 652440, 373307, -3171927, 1571667
    .word 41774007, 23901859, -203090091, 100629679
    .word -3341676, 9705807, -3903332, -8695665
    .word -213958671, 621437136, -249920018, -556760417
    .word 6718443, -3066725, 13485224, -1429693
    .word 430164125, -196354286, 863423204, -91539459
    .word 16708888, -7318080, -13520677, -9553532
    .word 1069825879, -468557295, -865693166, -611687371
    .word 8681621, 9129756, 15048923, 6694452
    .word 555861217, 584554115, 963542713, 428628045
    .word 4267741, -6296881, -16593946, -7732022
    .word 273252162, -403172626, -1062466447, -495060906
    .word -12957524, -7765334, -986786, -2968101
    .word -829635970, -497193785, -63181296, -190039652
    .word -2624052, -14214811, 9635130, 8355241
    .word -168011105, -910136729, 616911875, 534963969
    .word -7866107, 13967632, -5778674, -5263253
    .word -503646014, 894310512, -369993203, -336992161
    .word 9158810, -7606765, -16049813, -14791600
    .word 586414366, -487041032, -1027627051, -947067002
    .word -14776120, -2602269, -8673660, 2671152
    .word -946075859, -166616397, -555351495, 171026793
    .word 13165294, -10558110, -12057222, -15064201
    .word 842938933, -676007842, -771992016, -964520923
    .word 9270969, -15162625, -16495925, -3235951
    .word 593595610, -970822751, -1056190422, -207189379
    .word -15775612, -4906982, -9083316, -12067467
    .word -1010070687, -314181071, -581580685, -772647976
    .word 8631472, -3773402, 4239210, 12503928
    .word 552650309, -241600944, 271425397, 800593419
    .word 3234686, 3936587, 13690650, -5233802
    .word 207108384, 252049248, 876576088, -335106491
    .word -1031799, 8863877, 10135925, -10569337
    .word -66063359, 567530586, 648976453, -676726677
    .word 12655854, -1086346, 14589088, 2104149
    .word 810320838, -69555859, 934100695, 134723092
    .word -4239008, 15635344, 13339136, -15384581
    .word -271412464, 1001089698, 854069576, -985034007
    .word 10513692, -8457139, 15208278, 4820591
    .word 673163875, -541488229, 973745792, 308649684
    .word 1144992, -8200886, 13153489, 4370719
    .word 73310808, -525081027, 842183090, 279845571
    .word -4989691, -13185689, -3866846, 9038787
    .word -319476710, -844244771, -247583916, 578729611
    .word -3652673, -3315345, 15521607, -14289080
    .word -233870985, -212272766, 993807419, -914891977
    .word 15983524, -6254436, -7253395, 1263253
    .word 1023382742, -400454985, -464415686, 80882746
    .word -15520997, 3957101, 1522280, -4738547
    .word -993768362, 253362705, 97467560, -303396624
    .word -349766, 6208601, -13398160, -9123941
    .word -22394591, 397520291, -857848727, -584181796
.Lwntt_f1_128:
    .word 1, 8716133, 5101026, -1092100
    .word 64, 558070929, 326605195, -69924273
    .word -8080118, 11916615, -3439320, -2032609
    .word -517348572, 762989321, -220210558, -130142575
    .word -7423851, -7010836, -5490948, 7109484
    .word -475329533, -448885275, -351570869, 455201445
    .word 652440, -3171927, -3341676, -3903332
    .word 41774007, -203090091, -213958671, -249920018
    .word 6718443, 13485224, 16708888, -13520677
    .word 430164125, 863423204, 1069825879, -865693166
    .word 8681621, 15048923, 4267741, -16593946
    .word 555861217, 963542713, 273252162, -1062466447
    .word -12957524, -986786, -2624052, 9635130
    .word -829635970, -63181296, -168011105, 616911875
    .word -7866107, -5778674, 9158810, -16049813
    .word -503646014, -369993203, 586414366, -1027627051
    .word -14776120, -8673660, 13165294, -12057222
    .word -946075859, -555351495, 842938933, -771992016
    .word 9270969, -16495925, -15775612, -9083316
    .word 593595610, -1056190422, -1010070687, -581580685
    .word 8631472, 4239210, 3234686, 13690650
    .word 552650309, 271425397, 207108384, 876576088
    .word -1031799, 10135925, 12655854, 14589088
    .word -66063359, 648976453, 810320838, 934100695
    .word -4239008, 13339136, 10513692, 15208278
    .word -271412464, 854069576, 673163875, 973745792
    .word 1144992, 13153489, -4989691, -3866846
    .word 73310808, 842183090, -319476710, -247583916
    .word -3652673, 15521607, 15983524, -7253395
    .word -233870985, 993807419, 1023382742, -464415686
    .word -15520997, 1522280, -349766, -13398160
    .word -993768362, 97467560, -22394591, -857848727
.Lwntt_f1_64:
    .word 1, 5101026, -8080118, -3439320
    .word 64, 326605195, -517348572, -220210558
    .word -7423851, -5490948, 652440, -3341676
    .word -475329533, -351570869, 41774007, -213958671
    .word 6718443, 16708888, 8681621, 4267741
    .word 430164125, 1069825879, 555861217, 273252162
    .word -12957524, -2624052, -7866107, 9158810
    .word -829635970, -168011105, -503646014, 586414366
    .word -14776120, 13165294, 9270969, -15775612
    .word -946075859, 842938933, 593595610, -1010070687
    .word 8631472, 3234686, -1031799, 12655854
    .word 552650309, 207108384, -66063359, 810320838
    .word -4239008, 10513692, 1144992, -4989691
    .word -271412464, 673163875, 73310808, -319476710
    .word -3652673, 15983524, -15520997, -349766
    .word -233870985, 1023382742, -993768362, -22394591
.Lwntt_f1_32:
    .word 1, -8080118, -7423851, 652440
    .word 64, -517348572, -475329533, 41774007
    .word 6718443, 8681621, -12957524, -7866107
    .word 430164125, 555861217, -829635970, -503646014
    .word -14776120, 9270969, 8631472, -1031799
    .word -946075859, 593595610, 552650309, -66063359
    .word -4239008, 1144992, -3652673, -15520997
    .word -271412464, 73310808, -233870985, -993768362
.Lwntt_i1_512:
    .word 1, 3050581, 9123941, 4484077
    .word 64, 195320628, 584181796, 287103583
    .word 13398160, 8886178, -6208601, -15792057
    .word 857848727, 568958460, -397520291, -1011123616
    .word 349766, 11948282, 4738547, 9200165
    .word 22394591, 765016876, 303396624, 589062217
    .word -1522280, -10774448, -3957101, -7274314
    .word -97467560, -689859391, -253362705, -465755074
    .word 15520997, 6715812, -1263253, 925016
    .word 993768362, 429995669, -80882746, 59226326
    .word 7253395, -3820345, 6254436, 10507799
    .word 464415686, -244606580, 400454985, 672786561
    .word -15983524, 15546694, 14289080, 11370594
    .word -1023382742, 995413673, 914891977, 728029042
    .word -15521607, 10675210, 3315345, 14075968
    .word -993807419, 683505445, 212272766, 901246979
    .word 3652673, 16747479, -9038787, -3360868
    .word 233870985, 1072296759, -578729611, -215187484
    .word 3866846, 7742432, 13185689, 11265052
    .word 247583916, 495727431, 844244771, 721271467
    .word 4989691, -12120942, -4370719, -4037232
    .word 319476710, -776071839, -279845571, -258493281
    .word -13153489, 12039132, 8200886, 9282757
    .word -842183090, 770833761, 525081027, 594350364
    .word -1144992, 8401325, -4820591, -14863915
    .word -73310808, 537914606, -308649684, -951697141
    .word -15208278, -13055044, 8457139, 10774971
    .word -973745792, -835879918, 541488229, 689892877
    .word -10513692, 16401683, 15384581, -9358405
    .word -673163875, 1050156356, 985034007, -599193905
    .word -13339136, 5366070, -15635344, -14492619
    .word -854069576, 343575261, -1001089698, -927924040
    .word 4239008, -14214896, -2104149, -6736806
    .word 271412464, -910142172, -134723092, -431339859
    .word -14589088, -1448403, 1086346, -9897253
    .word -934100695, -92737411, 69555859, -633694917
    .word -12655854, -3955347, 10569337, -13252855
    .word -810320838, -253250401, 676726677, -848545232
    .word -10135925, -12498610, -8863877, -15641331
    .word -648976453, -800252921, -567530586, -1001473030
    .word 1031799, 16022254, 5233802, 11023955
    .word 66063359, 1025862521, 335106491, 705834664
    .word -13690650, -6122377, -3936587, -13476682
    .word -876576088, -391999597, -252049248, -862876283
    .word -3234686, -7414681, -12503928, 1553313
    .word -207108384, -474742402, -800593419, 99454521
    .word -4239210, 1719280, 3773402, 6535871
    .word -271425397, 110080948, 241600944, 418474523
    .word -8631472, -15934412, 12067467, 13583552
    .word -552650309, -1020238230, 772647976, 869718886
    .word 9083316, 5289367, 4906982, -475140
    .word 581580685, 338664171, 314181071, -30421957
    .word 15775612, 8830801, 3235951, 9288491
    .word 1010070687, 565412818, 207189379, 594717497
    .word 16495925, 2527699, 15162625, 3363395
    .word 1056190422, 161841877, 970822751, 215349281
    .word -9270969, 6409836, 15064201, 3927395
    .word -593595610, 410404836, 964520923, 251460708
    .word 12057222, -13788486, 10558110, 15853392
    .word 771992016, -882840268, 676007842, 1015050734
    .word -13165294, -11545492, -2671152, 1026838
    .word -842938933, -739227298, -171026793, 65745720
    .word 8673660, -13046646, 2602269, -5490156
    .word 555351495, -835342216, 166616397, -351520159
    .word 14776120, 7123928, 14791600, 5661232
    .word 946075859, 456126257, 947067002, 362473703
    .word 16049813, -8827598, 7606765, 1270045
    .word 1027627051, -565207738, 487041032, 81317620
    .word -9158810, 13994718, 5263253, -234877
    .word -586414366, 896044757, 336992161, -15038553
    .word 5778674, 7067461, -13967632, 13514802
    .word 369993203, 452510824, -894310512, 865317006
    .word 7866107, 1239711, -8355241, -12291229
    .word 503646014, 79375414, -534963969, -786974864
    .word -9635130, -14664968, 14214811, 11125540
    .word -616911875, -938959091, 910136729, 712338883
    .word 2624052, 2383610, 2968101, 15010755
    .word 168011105, 152616240, 190039652, 961098917
    .word 986786, 13376819, 7765334, 13569700
    .word 63181296, 856482319, 497193785, 868831979
    .word 12957524, -455869, 7732022, -14430759
    .word 829635970, -29188086, 495060906, -923963308
    .word 16593946, 13563145, 6296881, -5896173
    .word 1062466447, 868412280, 403172626, -377516353
    .word -4267741, 2144484, -6694452, -6735058
    .word -273252162, 137305635, -428628045, -431227940
    .word -15048923, 15654390, -9129756, -901279
    .word -963542713, 1002309163, -584554115, -57706509
    .word -8681621, 10401533, 9553532, -5583633
    .word -555861217, 665982631, 611687371, -357505244
    .word 13520677, -13922413, 7318080, 6620989
    .word 865693166, -891415259, 468557295, 423924403
    .word -16708888, 8269688, 1429693, 7788238
    .word -1069825879, 529486237, 91539459, 498660268
    .word -13485224, -642219, 3066725, -12698888
    .word -863423204, -41119583, 196354286, -813076191
    .word -6718443, -8732175, 8695665, 1254162
    .word -430164125, -559098056, 556760417, 80300674
    .word 3903332, -8341145, -9705807, 8705308
    .word 249920018, -534061440, -621437136, 557377833
    .word 3341676, 10391964, -1571667, -7702571
    .word 213958671, 665369953, -100629679, -493175236
    .word 3171927, 2875378, -373307, -16327926
    .word 203090091, 184102844, -23901859, -1045433890
    .word -652440, 15368534, 6509908, 10843139
    .word -41774007, 984006560, 416812181, 694257494
    .word -7109484, 9653003, 1501459, -13968932
    .word -455201445, 618056236, 96134446, -894393748
    .word 5490948, -13602952, 7916489, 14887199
    .word 351570869, -870961017, 506871840, 953187953
    .word 7010836, 11922890, -11530232, -4459728
    .word 448885275, 763391093, -738250241, -285544581
    .word 7423851, 13890800, 15983739, 3066378
    .word 475329533, 889391162, 1023396508, 196332068
    .word 2032609, 13583245, 11677665, -11932469
    .word 130142575, 869699230, 747689985, -764004411
    .word 3439320, 11721671, 4466823, 3085779
    .word 220210558, 750507573, 285998855, 197574263
    .word -11916615, 2530620, 4243924, -9982059
    .word -762989321, 162028901, 271727222, -639124821
    .word 8080118, 1141997, 11555061, 13796351
    .word 517348572, 73119046, 739839976, 883343843
    .word 1092100, 1675090, -3751145, 5089118
    .word 69924273, 107251580, -240175887, 325842757
    .word -5101026, 2707529, -14222774, 13668282
    .word -326605195, 173355916, -910646579, 875143924
    .word -8716133, 11114544, -1467624, -6041499
    .word -558070929, 711634838, -93968081, -386821192
.Lwntt_i1_256:
    .word 1, 9123941, 13398160, -6208601
    .word 64, 584181796, 857848727, -397520291
    .word 349766, 4738547, -1522280, -3957101
    .word 22394591, 303396624, -97467560, -253362705
    .word 15520997, -1263253, 7253395, 6254436
    .word 993768362, -80882746, 464415686, 400454985
    .word -15983524, 14289080, -15521607, 3315345
    .word -1023382742, 914891977, -993807419, 212272766
    .word 3652673, -9038787, 3866846, 13185689
    .word 233870985, -578729611, 247583916, 844244771
    .word 4989691, -4370719, -13153489, 8200886
    .word 319476710, -279845571, -842183090, 525081027
    .word -1144992, -4820591, -15208278, 8457139
    .word -73310808, -308649684, -973745792, 541488229
    .word -10513692, 15384581, -13339136, -15635344
    .word -673163875, 985034007, -854069576, -1001089698
    .word 4239008, -2104149, -14589088, 1086346
    .word 271412464, -134723092, -934100695, 69555859
    .word -12655854, 10569337, -10135925, -8863877
    .word -810320838, 676726677, -648976453, -567530586
    .word 1031799, 5233802, -13690650, -3936587
    .word 66063359, 335106491, -876576088, -252049248
    .word -3234686, -12503928, -4239210, 3773402
    .word -207108384, -800593419, -271425397, 241600944
    .word -8631472, 12067467, 9083316, 4906982
    .word -552650309, 772647976, 581580685, 314181071
    .word 15775612, 3235951, 16495925, 15162625
    .word 1010070687, 207189379, 1056190422, 970822751
    .word -9270969, 15064201, 12057222, 10558110
    .word -593595610, 964520923, 771992016, 676007842
    .word -13165294, -2671152, 8673660, 2602269
    .word -842938933, -171026793, 555351495, 166616397
    .word 14776120, 14791600, 16049813, 7606765
    .word 946075859, 947067002, 1027627051, 487041032
    .word -9158810, 5263253, 5778674, -13967632
    .word -586414366, 336992161, 369993203, -894310512
    .word 7866107, -8355241, -9635130, 14214811
    .word 503646014, -534963969, -616911875, 910136729
    .word 2624052, 2968101, 986786, 7765334
    .word 168011105, 190039652, 63181296, 497193785
    .word 12957524, 7732022, 16593946, 6296881
    .word 829635970, 495060906, 1062466447, 403172626
    .word -4267741, -6694452, -15048923, -9129756
    .word -273252162, -428628045, -963542713, -584554115
    .word -8681621, 9553532, 13520677, 7318080
    .word -555861217, 611687371, 865693166, 468557295
    .word -16708888, 1429693, -13485224, 3066725
    .word -1069825879, 91539459, -863423204, 196354286
    .word -6718443, 8695665, 3903332, -9705807
    .word -430164125, 556760417, 249920018, -621437136
    .word 3341676, -1571667, 3171927, -373307
    .word 213958671, -100629679, 203090091, -23901859
    .word -652440, 6509908, -7109484, 1501459
    .word -41774007, 416812181, -455201445, 96134446
    .word 5490948, 7916489, 7010836, -11530232
    .word 351570869, 506871840, 448885275, -738250241
    .word 7423851, 15983739, 2032609, 11677665
    .word 475329533, 1023396508, 130142575, 747689985
    .word 3439320, 4466823, -11916615, 4243924
    .word 220210558, 285998855, -762989321, 271727222
    .word 8080118, 11555061, 1092100, -3751145
    .word 517348572, 739839976, 69924273, -240175887
    .word -5101026, -14222774, -8716133, -1467624
    .word -326605195, -910646579, -558070929, -93968081
.Lwntt_i1_128:
    .word 1, 13398160, 349766, -1522280
    .word 64, 857848727, 22394591, -97467560
    .word 15520997, 7253395, -15983524, -15521607
    .word 993768362, 464415686, -1023382742, -993807419
    .word 3652673, 3866846, 4989691, -13153489
    .word 233870985, 247583916, 319476710, -842183090
    .word -1144992, -15208278, -10513692, -13339136
    .word -73310808, -973745792, -673163875, -854069576
    .word 4239008, -14589088, -12655854, -10135925
    .word 271412464, -934100695, -810320838, -648976453
    .word 1031799, -13690650, -3234686, -4239210
    .word 66063359, -876576088, -207108384, -271425397
    .word -8631472, 9083316, 15775612, 16495925
    .word -552650309, 581580685, 1010070687, 1056190422
    .word -9270969, 12057222, -13165294, 8673660
    .word -593595610, 771992016, -842938933, 555351495
    .word 14776120, 16049813, -9158810, 5778674
    .word 946075859, 1027627051, -586414366, 369993203
    .word 7866107, -9635130, 2624052, 986786
    .word 503646014, -616911875, 168011105, 63181296
    .word 12957524, 16593946, -4267741, -15048923
    .word 829635970, 1062466447, -273252162, -963542713
    .word -8681621, 13520677, -16708888, -13485224
    .word -555861217, 865693166, -1069825879, -863423204
    .word -6718443, 3903332, 3341676, 3171927
    .word -430164125, 249920018, 213958671, 203090091
    .word -652440, -7109484, 5490948, 7010836
    .word -41774007, -455201445, 351570869, 448885275
    .word 7423851, 2032609, 3439320, -11916615
    .word 475329533, 130142575, 220210558, -762989321
    .word 8080118, 1092100, -5101026, -8716133
    .word 517348572, 69924273, -326605195, -558070929
.Lwntt_i1_64:
    .word 1, 349766, 15520997, -15983524
    .word 64, 22394591, 993768362, -1023382742
    .word 3652673, 4989691, -1144992, -10513692
    .word 233870985, 319476710, -73310808, -673163875
    .word 4239008, -12655854, 1031799, -3234686
    .word 271412464, -810320838, 66063359, -207108384
    .word -8631472, 15775612, -9270969, -13165294
    .word -552650309, 1010070687, -593595610, -842938933
    .word 14776120, -9158810, 7866107, 2624052
    .word 946075859, -586414366, 503646014, 168011105
    .word 12957524, -4267741, -8681621, -16708888
    .word 829635970, -273252162, -555861217, -1069825879
    .word -6718443, 3341676, -652440, 5490948
    .word -430164125, 213958671, -41774007, 351570869
    .word 7423851, 3439320, 8080118, -5101026
    .word 475329533, 220210558, 517348572, -326605195
.Lwntt_i1_32:
    .word 1, 15520997, 3652673, -1144992
    .word 64, 993768362, 233870985, -73310808
    .word 4239008, 1031799, -8631472, -9270969
    .word 271412464, 66063359, -552650309, -593595610
    .word 14776120, 7866107, 12957524, -8681621
    .word 946075859, 503646014, 829635970, -555861217
    .word -6718443, -652440, 7423851, 8080118
    .word -430164125, -41774007, 475329533, 517348572
.Lwntt_bottom1:
    .word 1, -7423851, 6718443, -12957524
    .word 64, -475329533, 430164125, -829635970
    .word -14776120, 8631472, -4239008, -3652673
    .word -946075859, 552650309, -271412464, -233870985
    .word 1, 6718443, -14776120, -4239008
    .word 64, 430164125, -946075859, -271412464
    .word 1, -14776120, 1, -14776120
    .word 64, -946075859, 64, -946075859
    .word 1, 3652673, 4239008, -8631472
    .word 64, 233870985, 271412464, -552650309
    .word 14776120, 12957524, -6718443, 7423851
    .word 946075859, 829635970, -430164125, 475329533
    .word 1, 4239008, 14776120, -6718443
    .word 64, 271412464, 946075859, -430164125
    .word 1, 14776120, 1, 14776120
    .word 64, 946075859, 64, 946075859
.Lwntt_constants2:
    .word 33550337, 33550337, 33550337, 33550337
    .word 4278194177, 4278194177, 4278194177, 4278194177
    .word 8388608, 8388608, 8388608, 8388608
    .word 536936440, 536936440, 536936440, 536936440
    .word 64, 64, 64, 64
    .word 33554431, 33554431, 33554431, 33554431
    .word 4095, 4095, 4095, 4095
.Lwntt_f2_512:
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
.Lwntt_f2_256:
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
.Lwntt_f2_128:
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
.Lwntt_f2_64:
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
.Lwntt_f2_32:
    .word 1, -3257440, -16179053, 15930566
    .word 64, -208501606, -1035585775, 1019680666
    .word 13682589, 878186, -2269872, 14378272
    .word 875792578, 56210764, -145289539, 920321725
    .word 12759331, 6209026, -10946023, -10089674
    .word 816696854, 397426166, -700630977, -645817952
    .word -6356706, -8597020, 11836922, -2899060
    .word -406878840, -550276436, 757655473, -185562486
.Lwntt_i2_512:
    .word 1, 4216711, 13107968, 10162598
    .word 64, 269902443, 839012345, 650485658
    .word 486199, 228430, -6881540, -13795999
    .word 31120534, 14621304, -440472315, -883051704
    .word -6206901, 10822100, 9490865, -16242739
    .word -397290149, 692698937, 607489498, -1039662177
    .word -3346823, -5153810, 2821829, 9065347
    .word -214222816, -329884099, 180619099, 580253022
    .word 2899060, -3248671, -3492970, -12226311
    .word 185562486, -207940321, -223577365, -782579410
    .word 3314896, 15724094, 5987573, -5022566
    .word 212179238, 1006464845, 383251444, -321483458
    .word 8031498, -9412810, -10736463, -5288089
    .word 514078610, -602493369, -687217500, -338479004
    .word 16123009, 2009969, 5809356, -608390
    .word 1031998522, 128653717, 371844164, -38941712
    .word -11836922, -9298305, 856825, 14711719
    .word -757655473, -595164154, 54843493, 941664937
    .word -9031846, 14217381, -7076354, -8131308
    .word -578108697, 910023444, -452941933, -520467230
    .word -5084772, -158302, 3720230, 3692440
    .word -325465128, -10132565, 238123781, 236345004
    .word 12620891, -1801020, 6337426, 15653027
    .word 807835613, -115279349, 405644769, 1001916002
    .word 8597020, 9672720, -12766306, -5270033
    .word 550276436, 619129639, -817143309, -337323279
    .word -6208165, 15402979, 14885791, -11987540
    .word -397371055, 985910977, 952806905, -767296201
    .word -13996293, 8063703, 11551106, 1032843
    .word -895872085, 516139982, 739361016, 66110020
    .word -2356934, 6154425, 11074316, -14210459
    .word -150862187, 393931276, 708842732, -909580382
    .word 6356706, -12175781, -4468561, 10594080
    .word 406878840, -779345096, -286022810, 678103876
    .word 606391, 3766220, 9283470, 15613995
    .word 38813761, 241067500, 594214598, 999417649
    .word -13663747, -11445343, -13657091, 6901341
    .word -874586543, -732591358, -874160507, 441739734
    .word 2101717, 11674237, -16140428, -11211185
    .word 134526306, 747242362, -1033113474, -717603417
    .word 10089674, -10108160, -2578535, -10784099
    .word 645817952, -647001200, -165046382, -690266576
    .word -6665666, 10281268, -5695786, -5033678
    .word -426654693, 658081465, -364574797, -322194713
    .word -11790682, 10410028, -7091097, -6327120
    .word -754695751, 666323110, -453885600, -404985105
    .word -5915876, 8464426, 15460491, -9017350
    .word -378662276, 541789384, 989592194, -577180839
    .word 10946023, 10469343, -10640467, -2714838
    .word 700630977, 670119734, -681073006, -173770839
    .word -10320385, -5931709, 10449793, -14162508
    .word -660585258, -379675712, 668868381, -906511143
    .word -6015232, -4015571, -16376788, 6838114
    .word -385021836, -257027912, -1048242360, 437692712
    .word 16643459, -5393925, -10669950, 13543671
    .word 1065311387, -345253335, -682960149, 866900741
    .word -6209026, 8251204, 1838575, -5346461
    .word -397426166, 528141511, 117683162, -342215268
    .word 3540749, 12687495, -1852603, 2568684
    .word 226635595, 812098789, -118581064, 164415841
    .word 7281244, 15320011, -7828558, 13847628
    .word 466056494, 980600377, -501088865, 886356363
    .word 2642327, -3389855, 15111271, -10991503
    .word 169129569, -216977200, 967239386, -703542053
    .word -12759331, 16193980, -2799690, 7661948
    .word -816696854, 1036541220, -179202030, 490424524
    .word -16010558, 4445871, -2205546, 3337194
    .word -1024800779, 284570473, -141172173, 213606485
    .word -1648639, -3077907, 1611540, 12537949
    .word -105525774, -197010091, 103151149, 802526677
    .word -15531894, 3926055, -5433838, 9784636
    .word -994162544, 251298189, -347808079, 626293137
    .word -14378272, -2408670, -5314697, 10203649
    .word -920321725, -154173695, -340182124, 653113242
    .word 14500877, 15117992, 13038700, 16258972
    .word 928169402, 967669583, 834578652, 1040701216
    .word 10529006, 10561100, -375524, -926175
    .word 673938632, 675992899, -24036469, -59282435
    .word 14668060, -15718276, 1540678, 7264389
    .word 938870420, -1006092448, 98615427, 464977642
    .word 2269872, -13660053, -2271277, -5959590
    .word 145289539, -874350098, -145379470, -381460314
    .word 4711250, -13597375, 16736232, -5393742
    .word 301556802, -870338217, 1071249584, -345241621
    .word -10669588, -3322449, 8277873, -3425390
    .word -682936978, -212662689, 529848535, -219251718
    .word 10090928, 10244525, -4851793, -16014267
    .word 645898218, 655729626, -310552652, -1025038184
    .word -878186, -5220545, -12710337, 6757468
    .word -56210764, -334155661, -813560855, 432530738
    .word -11566352, -6563057, -15916022, -9667267
    .word -740336879, -420086916, -1018749737, -618780604
    .word -9039793, -12748610, -2301665, -14636455
    .word -578617367, -816010626, -147324540, -936847453
    .word -10619470, -3773314, 4269300, -2004823
    .word -679729034, -241521571, 273268550, -128324333
    .word -13682589, -15515989, 3590847, -4996916
    .word -875792578, -993144500, 229842258, -319841658
    .word 382160, 2039313, 7334084, -15009103
    .word 24461225, 130531962, 469438667, -960699836
    .word 4043534, -1168074, -6160655, -11269975
    .word 258817762, -74765860, -394330044, -721366436
    .word 13090077, -9856327, 2686341, -9536185
    .word 837867182, -630881921, 171946808, -610390332
    .word -15930566, -7496015, 15238786, 5210900
    .word -1019680666, -479803515, 975401342, 333538305
    .word 5541186, -15439012, -6156981, 14220882
    .word 354679189, -988217371, -394094880, 910247535
    .word -6519423, -13996356, 10813606, -9042790
    .word -417293999, -895876117, 692155255, -578809198
    .word -1754428, 562866, -8236665, 8456955
    .word -112297097, 36027821, -527210901, 541311182
    .word 16179053, -5212575, 10588996, 1513010
    .word 1035585775, -333645518, 677778460, 96844459
    .word -6173810, 10154218, -7047120, -740072
    .word -395172067, 649949272, -451070729, -47370389
    .word 14852863, 4997495, -8081092, 5097997
    .word 950699256, 319878718, -517253014, 326311631
    .word 5501183, -5434709, -5983912, 9246517
    .word 352118685, -347863829, -383017112, 591849318
    .word 3257440, 7360355, 12543141, 2811894
    .word 208501606, 471120216, 802859005, 179983181
    .word -13137862, -15905123, -15695768, -2631507
    .word -840925795, -1018052116, -1004651760, -168437004
    .word -255445, -4172010, -7702823, 6029602
    .word -16350475, -267041230, -493040843, 385941629
    .word 6244019, -7265307, -14921815, -8433925
    .word 399665991, -465036401, -955112722, -539837082
.Lwntt_i2_256:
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
.Lwntt_i2_128:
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
.Lwntt_i2_64:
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
.Lwntt_i2_32:
    .word 1, 2899060, -11836922, 8597020
    .word 64, 185562486, -757655473, 550276436
    .word 6356706, 10089674, 10946023, -6209026
    .word 406878840, 645817952, 700630977, -397426166
    .word -12759331, -14378272, 2269872, -878186
    .word -816696854, -920321725, 145289539, -56210764
    .word -13682589, -15930566, 16179053, 3257440
    .word -875792578, -1019680666, 1035585775, 208501606
.Lwntt_bottom2:
    .word 1, -16179053, 13682589, -2269872
    .word 64, -1035585775, 875792578, -145289539
    .word 12759331, -10946023, -6356706, 11836922
    .word 816696854, -700630977, -406878840, 757655473
    .word 1, 13682589, 12759331, -6356706
    .word 64, 875792578, 816696854, -406878840
    .word 1, 12759331, 1, 12759331
    .word 64, 816696854, 64, 816696854
    .word 1, -11836922, 6356706, 10946023
    .word 64, -757655473, 406878840, 700630977
    .word -12759331, 2269872, -13682589, 16179053
    .word -816696854, 145289539, -875792578, 1035585775
    .word 1, 6356706, -12759331, -13682589
    .word 64, 406878840, -816696854, -875792578
    .word 1, -12759331, 1, -12759331
    .word 64, -816696854, 64, -816696854
.Lwntt_crt:
    .word 16377, 16377, 16377, 16377
    .word 1048576, 1048576, 1048576, 1048576
    .word -12288, -12288, -12288, -12288
    .word -786528, -786528, -786528, -786528
    .word 6708975, 6708975, 6708975, 6708975
    .word 429426807, 429426807, 429426807, 429426807
    .word 33540097, 33540097, 33540097, 33540097
    .quad 33538049, 1124869416650753
    .word 33538049, 33538049, 33538049, 33538049
    .word 301959169, 301959169, 301959169, 301959169
    .word 261904, 261904, 261904, 261904
.section .note.GNU-stack,"",%progbits
