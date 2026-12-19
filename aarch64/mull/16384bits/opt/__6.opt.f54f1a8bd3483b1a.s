// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: tmp/wide-mul/ntt/16384/trial-0020/__6.sym.s; SHA-256: 8ec520a212a88ba0ee71cf55a7e92387413447e7ff9a718f779b573d316e503c
// SLOTHY version: 0.1.12; revision unavailable for the runtime snapshot.
// SLOTHY Python source tree SHA-256: a30eb1429baf7b59b69f3ddfb1526c4d5fed01478e121f4a3dc5a7b7f5254b44
// CPU timing model: slothy-related/my_cortex_a76_frontend.py; SHA-256: 7b4ee9e926e9712e410138aee331e0f4e0de7780ffa3cfbc8e986593430857d7
// CPU model revision: repository-local file; version unavailable.
// Architecture model: slothy-related/my_aarch64_neon.py; SHA-256: d20e6ce9134322a433b535ea96321ca6d776953567b8e3942ba27d824872f8a7
// Architecture runtime path: /work/slothy-related/my_aarch64_neon.py; version unavailable.
// CPU timing extension: slothy-related/neon_shsub.py; SHA-256: 5a1f34a70ca2e45dc5c2cbed43c2b6f20bd2bc2fa0f14a313d4e05b0684112ad
// Architecture extension: slothy-related/neon_shsub.py; SHA-256: 5a1f34a70ca2e45dc5c2cbed43c2b6f20bd2bc2fa0f14a313d4e05b0684112ad
// Solver: OR-Tools 9.14.6206; execution host: hydra4.
// Effective configuration: {"allocation_stage": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "allow_renaming": false, "allow_reordering": true, "allow_spills": false, "allow_useless_instructions": true, "architecture_input_binding": "static", "callee_saved_gpr_pool": [], "fixed_vector_regs": ["v25", "v26", "v27", "v28", "v29", "v30", "v31"], "functional_only": false, "hints": {"order_hint_orig_order": true, "rename_hint_orig_rename": true}, "inputs_are_outputs": false, "memory_output_contract": {"kind": "explicit per-word reads/writes annotations", "meaning": "Metadata-only memory state; no allocated CPU registers or spills", "outputs": ["hint_ntt_x0_0", "hint_ntt_x0_12", "hint_ntt_x0_4", "hint_ntt_x0_8", "hint_ntt_x5_0", "hint_ntt_x5_16", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x6_0", "hint_ntt_x8_0"]}, "mode": "window", "outputs": ["hint_ntt_x0_0", "hint_ntt_x0_12", "hint_ntt_x0_4", "hint_ntt_x0_8", "hint_ntt_x5_0", "hint_ntt_x5_16", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x6_0", "hint_ntt_x8_0", "v25", "v26", "v27", "v28", "v29", "v30", "v31", "x0", "x1", "x10", "x11", "x12", "x2", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "pass_scopes": {"allocation": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}, {"begin": "slothy_zone2_begin", "end": "slothy_zone2_end"}, {"begin": "slothy_zone3_begin", "end": "slothy_zone3_end"}, {"begin": "slothy_zone4_begin", "end": "slothy_zone4_end"}, {"begin": "slothy_zone5_begin", "end": "slothy_zone5_end"}, {"begin": "slothy_zone6_begin", "end": "slothy_zone6_end"}]}, "scheduling": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}, {"begin": "slothy_zone2_begin", "end": "slothy_zone2_end"}, {"begin": "slothy_zone3_begin", "end": "slothy_zone3_end"}, {"begin": "slothy_zone4_begin", "end": "slothy_zone4_end"}, {"begin": "slothy_zone5_begin", "end": "slothy_zone5_end"}, {"begin": "slothy_zone6_begin", "end": "slothy_zone6_end"}]}}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "region_boundary_contract": "Explicit shared register state is reserved and declared live in every region", "region_jobs": 6, "region_live_gprs": ["x10", "x11", "x12", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "region_stages": [{"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone1_begin", "slothy_zone1_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone2_begin", "slothy_zone2_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone3_begin", "slothy_zone3_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone4_begin", "slothy_zone4_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone5_begin", "slothy_zone5_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 50.0}, "region": ["slothy_zone6_begin", "slothy_zone6_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}}], "region_vector_outputs": ["v25", "v26", "v27", "v28", "v29", "v30", "v31"], "regions": [["slothy_zone0_begin", "slothy_zone0_end"], ["slothy_zone1_begin", "slothy_zone1_end"], ["slothy_zone2_begin", "slothy_zone2_end"], ["slothy_zone3_begin", "slothy_zone3_end"], ["slothy_zone4_begin", "slothy_zone4_end"], ["slothy_zone5_begin", "slothy_zone5_end"], ["slothy_zone6_begin", "slothy_zone6_end"]], "reserved_regs": ["flags", "hint_ntt_x0_0", "hint_ntt_x0_12", "hint_ntt_x0_4", "hint_ntt_x0_8", "hint_ntt_x5_0", "hint_ntt_x5_16", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x6_0", "hint_ntt_x8_0", "sp", "t0", "t00", "t01", "t02", "t03", "t04", "t05", "t06", "t07", "t0_0", "t0_1", "t0_10", "t0_11", "t0_12", "t0_13", "t0_14", "t0_15", "t0_2", "t0_3", "t0_4", "t0_5", "t0_6", "t0_7", "t0_8", "t0_9", "t1", "t10", "t10_0", "t10_1", "t10_10", "t10_11", "t10_12", "t10_13", "t10_14", "t10_15", "t10_2", "t10_3", "t10_4", "t10_5", "t10_6", "t10_7", "t10_8", "t10_9", "t11", "t11_0", "t11_1", "t11_10", "t11_11", "t11_12", "t11_13", "t11_14", "t11_15", "t11_2", "t11_3", "t11_4", "t11_5", "t11_6", "t11_7", "t11_8", "t11_9", "t12", "t12_0", "t12_1", "t12_10", "t12_11", "t12_12", "t12_13", "t12_14", "t12_15", "t12_2", "t12_3", "t12_4", "t12_5", "t12_6", "t12_7", "t12_8", "t12_9", "t13", "t13_0", "t13_1", "t13_10", "t13_11", "t13_12", "t13_13", "t13_14", "t13_15", "t13_2", "t13_3", "t13_4", "t13_5", "t13_6", "t13_7", "t13_8", "t13_9", "t14", "t14_0", "t14_1", "t14_10", "t14_11", "t14_12", "t14_13", "t14_14", "t14_15", "t14_2", "t14_3", "t14_4", "t14_5", "t14_6", "t14_7", "t14_8", "t14_9", "t15", "t15_0", "t15_1", "t15_10", "t15_11", "t15_12", "t15_13", "t15_14", "t15_15", "t15_2", "t15_3", "t15_4", "t15_5", "t15_6", "t15_7", "t15_8", "t15_9", "t16", "t17", "t18", "t19", "t1_0", "t1_1", "t1_10", "t1_11", "t1_12", "t1_13", "t1_14", "t1_15", "t1_2", "t1_3", "t1_4", "t1_5", "t1_6", "t1_7", "t1_8", "t1_9", "t2", "t20", "t21", "t22", "t23", "t24", "t25", "t26", "t27", "t28", "t29", "t2_0", "t2_1", "t2_10", "t2_11", "t2_12", "t2_13", "t2_14", "t2_15", "t2_2", "t2_3", "t2_4", "t2_5", "t2_6", "t2_7", "t2_8", "t2_9", "t3", "t30", "t31", "t32", "t33", "t34", "t35", "t36", "t37", "t38", "t39", "t3_0", "t3_1", "t3_10", "t3_11", "t3_12", "t3_13", "t3_14", "t3_15", "t3_2", "t3_3", "t3_4", "t3_5", "t3_6", "t3_7", "t3_8", "t3_9", "t4", "t40", "t41", "t42", "t43", "t44", "t45", "t46", "t47", "t48", "t49", "t4_0", "t4_1", "t4_10", "t4_11", "t4_12", "t4_13", "t4_14", "t4_15", "t4_2", "t4_3", "t4_4", "t4_5", "t4_6", "t4_7", "t4_8", "t4_9", "t5", "t50", "t51", "t52", "t53", "t54", "t55", "t56", "t57", "t58", "t59", "t5_0", "t5_1", "t5_10", "t5_11", "t5_12", "t5_13", "t5_14", "t5_15", "t5_2", "t5_3", "t5_4", "t5_5", "t5_6", "t5_7", "t5_8", "t5_9", "t6", "t60", "t61", "t62", "t63", "t64", "t65", "t66", "t67", "t68", "t69", "t6_0", "t6_1", "t6_10", "t6_11", "t6_12", "t6_13", "t6_14", "t6_15", "t6_2", "t6_3", "t6_4", "t6_5", "t6_6", "t6_7", "t6_8", "t6_9", "t7", "t70", "t71", "t72", "t73", "t74", "t75", "t76", "t77", "t78", "t79", "t7_0", "t7_1", "t7_10", "t7_11", "t7_12", "t7_13", "t7_14", "t7_15", "t7_2", "t7_3", "t7_4", "t7_5", "t7_6", "t7_7", "t7_8", "t7_9", "t8", "t80", "t81", "t82", "t83", "t84", "t85", "t86", "t87", "t88", "t89", "t8_0", "t8_1", "t8_10", "t8_11", "t8_12", "t8_13", "t8_14", "t8_15", "t8_2", "t8_3", "t8_4", "t8_5", "t8_6", "t8_7", "t8_8", "t8_9", "t9", "t90", "t91", "t92", "t93", "t94", "t95", "t96", "t97", "t98", "t99", "t9_0", "t9_1", "t9_10", "t9_11", "t9_12", "t9_13", "t9_14", "t9_15", "t9_2", "t9_3", "t9_4", "t9_5", "t9_6", "t9_7", "t9_8", "t9_9", "v10", "v11", "v12", "v13", "v14", "v15", "v25", "v26", "v27", "v28", "v29", "v30", "v31", "v8", "v9", "x0", "x1", "x10", "x11", "x12", "x18", "x19", "x2", "x20", "x21", "x22", "x23", "x24", "x25", "x26", "x27", "x28", "x29", "x3", "x30", "x4", "x5", "x6", "x7", "x8", "x9"], "seed": 42, "selfcheck": true, "selftest": false, "software_pipelining": false, "source_metadata": {"id": "mull_16384bits__6", "note": "Exact integer convolution with fixed public NTT loops and signed lane bounds.", "parent": "mull_16384bits__5", "tags": "ntt, neon, dif-dit, tri32"}, "stalls_first_attempt": 32, "timeout_seconds_per_solver_call": 9.0, "variable_size": true, "window_stage": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3, "target_window_instructions": 28}, "workers": 3}
// Selfcheck passed. Callable correctness and speed are recorded in README.md.
// @id: mull_16384bits__6
// @tags: ntt, neon, dif-dit, tri32
// @parent: mull_16384bits__5
// @note: Exact integer convolution with fixed public NTT loops and signed lane bounds.
// @wide-recipe: wide-ntt tri32 b16 u1 l28 transpose pack4
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11, x12
// @region-live-vectors: v25, v26, v27, v28, v29, v30, v31
// Digits: 512 unsigned radix-2^32; transform length: 1024.
// Modulus 33538049; root 909892; maximum spectrum magnitude 1215688320; normalize sum after spans 128.
// Modulus 33540097; root 24874460; maximum spectrum magnitude 1214722560; normalize sum after spans 128.
// Modulus 33550337; root 26573729; maximum spectrum magnitude 1209892160; normalize sum after spans 128.

.text
.p2align 6
.global mul16384
.type mul16384, %function
mul16384:
    str x30, [sp, #-16]!
    sub sp, sp, #4, lsl #12
    add x3, sp, #0
    add x4, x3, #1, lsl #12
    adr x7, .Lwntt_constants0
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldp q27, q26, [x7, #64]
    ldr q25, [x7, #96]
    mov x5, x1
    mov x6, x3
    add x8, x3, #2048
    adr x7, .Lwntt_f0_1024
    mov x9, #512
    bl .Lwntt_unpack
    mov x5, x3
    mov x6, #1024
    mov x9, #2
    adr x7, .Lwntt_f0_512
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #512
    mov x9, #4
    adr x7, .Lwntt_f0_256
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #256
    mov x9, #8
    adr x7, .Lwntt_f0_128
    bl .Lwntt_forward_reduced
    mov x5, x3
    mov x6, #128
    mov x9, #16
    adr x7, .Lwntt_f0_64
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #64
    mov x9, #32
    adr x7, .Lwntt_f0_32
    bl .Lwntt_forward
    mov x5, x2
    mov x6, x4
    add x8, x4, #2048
    adr x7, .Lwntt_f0_1024
    mov x9, #512
    bl .Lwntt_unpack
    mov x5, x4
    mov x6, #1024
    mov x9, #2
    adr x7, .Lwntt_f0_512
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #512
    mov x9, #4
    adr x7, .Lwntt_f0_256
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #256
    mov x9, #8
    adr x7, .Lwntt_f0_128
    bl .Lwntt_forward_reduced
    mov x5, x4
    mov x6, #128
    mov x9, #16
    adr x7, .Lwntt_f0_64
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #64
    mov x9, #32
    adr x7, .Lwntt_f0_32
    bl .Lwntt_forward
    mov x5, x3
    mov x8, x4
    adr x7, .Lwntt_bottom0
    mov x9, #4096
    bl .Lwntt_spectral_reduce
    mov x5, x3
    mov x6, #64
    mov x9, #32
    adr x7, .Lwntt_i0_32
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #128
    mov x9, #16
    adr x7, .Lwntt_i0_64
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #256
    mov x9, #8
    adr x7, .Lwntt_i0_128
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #512
    mov x9, #4
    adr x7, .Lwntt_i0_256
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #1024
    mov x9, #2
    adr x7, .Lwntt_i0_512
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #2048
    mov x9, #1
    adr x7, .Lwntt_i0_1024
    bl .Lwntt_inverse
    mov x5, x3
    add x8, x4, #1, lsl #12
    mov x9, #4096
    bl .Lwntt_save
    adr x7, .Lwntt_constants1
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldp q27, q26, [x7, #64]
    ldr q25, [x7, #96]
    mov x5, x1
    mov x6, x3
    add x8, x3, #2048
    adr x7, .Lwntt_f1_1024
    mov x9, #512
    bl .Lwntt_unpack
    mov x5, x3
    mov x6, #1024
    mov x9, #2
    adr x7, .Lwntt_f1_512
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #512
    mov x9, #4
    adr x7, .Lwntt_f1_256
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #256
    mov x9, #8
    adr x7, .Lwntt_f1_128
    bl .Lwntt_forward_reduced
    mov x5, x3
    mov x6, #128
    mov x9, #16
    adr x7, .Lwntt_f1_64
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #64
    mov x9, #32
    adr x7, .Lwntt_f1_32
    bl .Lwntt_forward
    mov x5, x2
    mov x6, x4
    add x8, x4, #2048
    adr x7, .Lwntt_f1_1024
    mov x9, #512
    bl .Lwntt_unpack
    mov x5, x4
    mov x6, #1024
    mov x9, #2
    adr x7, .Lwntt_f1_512
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #512
    mov x9, #4
    adr x7, .Lwntt_f1_256
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #256
    mov x9, #8
    adr x7, .Lwntt_f1_128
    bl .Lwntt_forward_reduced
    mov x5, x4
    mov x6, #128
    mov x9, #16
    adr x7, .Lwntt_f1_64
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #64
    mov x9, #32
    adr x7, .Lwntt_f1_32
    bl .Lwntt_forward
    mov x5, x3
    mov x8, x4
    adr x7, .Lwntt_bottom1
    mov x9, #4096
    bl .Lwntt_spectral_reduce
    mov x5, x3
    mov x6, #64
    mov x9, #32
    adr x7, .Lwntt_i1_32
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #128
    mov x9, #16
    adr x7, .Lwntt_i1_64
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #256
    mov x9, #8
    adr x7, .Lwntt_i1_128
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #512
    mov x9, #4
    adr x7, .Lwntt_i1_256
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #1024
    mov x9, #2
    adr x7, .Lwntt_i1_512
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #2048
    mov x9, #1
    adr x7, .Lwntt_i1_1024
    bl .Lwntt_inverse
    mov x5, x3
    add x8, x4, #2, lsl #12
    mov x9, #4096
    bl .Lwntt_save
    adr x7, .Lwntt_constants2
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldp q27, q26, [x7, #64]
    ldr q25, [x7, #96]
    mov x5, x1
    mov x6, x3
    add x8, x3, #2048
    adr x7, .Lwntt_f2_1024
    mov x9, #512
    bl .Lwntt_unpack
    mov x5, x3
    mov x6, #1024
    mov x9, #2
    adr x7, .Lwntt_f2_512
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #512
    mov x9, #4
    adr x7, .Lwntt_f2_256
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #256
    mov x9, #8
    adr x7, .Lwntt_f2_128
    bl .Lwntt_forward_reduced
    mov x5, x3
    mov x6, #128
    mov x9, #16
    adr x7, .Lwntt_f2_64
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #64
    mov x9, #32
    adr x7, .Lwntt_f2_32
    bl .Lwntt_forward
    mov x5, x2
    mov x6, x4
    add x8, x4, #2048
    adr x7, .Lwntt_f2_1024
    mov x9, #512
    bl .Lwntt_unpack
    mov x5, x4
    mov x6, #1024
    mov x9, #2
    adr x7, .Lwntt_f2_512
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #512
    mov x9, #4
    adr x7, .Lwntt_f2_256
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #256
    mov x9, #8
    adr x7, .Lwntt_f2_128
    bl .Lwntt_forward_reduced
    mov x5, x4
    mov x6, #128
    mov x9, #16
    adr x7, .Lwntt_f2_64
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #64
    mov x9, #32
    adr x7, .Lwntt_f2_32
    bl .Lwntt_forward
    mov x5, x3
    mov x8, x4
    adr x7, .Lwntt_bottom2
    mov x9, #4096
    bl .Lwntt_spectral_reduce
    mov x5, x3
    mov x6, #64
    mov x9, #32
    adr x7, .Lwntt_i2_32
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #128
    mov x9, #16
    adr x7, .Lwntt_i2_64
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #256
    mov x9, #8
    adr x7, .Lwntt_i2_128
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #512
    mov x9, #4
    adr x7, .Lwntt_i2_256
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #1024
    mov x9, #2
    adr x7, .Lwntt_i2_512
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #2048
    mov x9, #1
    adr x7, .Lwntt_i2_1024
    bl .Lwntt_inverse
    mov x5, x3
    mov x9, #4096
    mov x11, #0
    add x8, x4, #1, lsl #12
    adr x7, .Lwntt_crt
    add x6, x4, #2, lsl #12
    bl .Lwntt_pack
    add sp, sp, #4, lsl #12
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
        ldr q20, [x5]                        // *............................. // @slothy:reads=["ntt_x5_0"]
        ushr v1.4S, v20.4S, #25              // *.............................
        and v20.16B, v20.16B, v26.16B        // *.............................
        mla v20.4S, v1.4S, v25.4S            // *.............................
        ldp q6, q7, [x7, #0]                 // .*............................
        mul v19.4S, v20.4S, v6.4S            // .*............................
        str q20, [x6]                        // .*............................ // @slothy:writes=["ntt_x6_0"]
        sqrdmulh v4.4S, v20.4S, v7.4S        // .*............................
        mls v19.4S, v4.4S, v28.4S            // ..*...........................
        str q19, [x8]                        // ..*........................... // @slothy:writes=["ntt_x8_0"]

                                              // ------ cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|-----
        // ldr q20, [x5]                      // *..............................
        // ushr v1.4S, v20.4S, #25            // *..............................
        // and v20.16B, v20.16B, v26.16B      // *..............................
        // mla v20.4S, v1.4S, v25.4S          // *..............................
        // ldp q6, q7, [x7, #0]               // .*.............................
        // mul v19.4S, v20.4S, v6.4S          // .*.............................
        // sqrdmulh v4.4S, v20.4S, v7.4S      // .*.............................
        // mls v19.4S, v4.4S, v28.4S          // ..*............................
        // str q20, [x6]                      // .*.............................
        // str q19, [x8]                      // ..*............................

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
        ldr q20, [x5]                       // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q5, [x8]                        // *............................. // @slothy:reads=["ntt_x8_0"]
        ldp q22, q1, [x7, #0]               // *.............................
        add v7.4S, v20.4S, v5.4S            // *.............................
        sub v4.4S, v20.4S, v5.4S            // .*............................
        mul v19.4S, v4.4S, v22.4S           // .*............................
        sqrdmulh v6.4S, v4.4S, v1.4S        // .*............................
        str q7, [x5]                        // .*............................ // @slothy:writes=["ntt_x5_0"]
        mls v19.4S, v6.4S, v28.4S           // ..*...........................
        str q19, [x8]                       // ..*........................... // @slothy:writes=["ntt_x8_0"]

                                             // ------ cycle (expected) ------>
                                             // 0                        25
                                             // |------------------------|-----
        // ldr q20, [x5]                     // *..............................
        // ldr q5, [x8]                      // *..............................
        // ldp q22, q1, [x7, #0]             // *..............................
        // add v7.4S, v20.4S, v5.4S          // *..............................
        // sub v4.4S, v20.4S, v5.4S          // .*.............................
        // mul v19.4S, v4.4S, v22.4S         // .*.............................
        // sqrdmulh v6.4S, v4.4S, v1.4S      // .*.............................
        // mls v19.4S, v6.4S, v28.4S         // ..*............................
        // str q7, [x5]                      // .*.............................
        // str q19, [x8]                     // ..*............................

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
        ldr q20, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q1, [x8]                           // *............................. // @slothy:reads=["ntt_x8_0"]
        ldp q3, q7, [x7, #0]                   // *.............................
        add v19.4S, v20.4S, v1.4S              // *.............................
        sub v4.4S, v20.4S, v1.4S               // .*............................
        sqrdmulh v6.4S, v4.4S, v7.4S           // .*............................
        mul v20.4S, v4.4S, v3.4S               // .*............................
        sqrdmulh v22.4S, v19.4S, v27.4S        // .*............................
        mls v20.4S, v6.4S, v28.4S              // ..*...........................
        mls v19.4S, v22.4S, v28.4S             // ..*...........................
        str q19, [x5]                          // ..*........................... // @slothy:writes=["ntt_x5_0"]
        str q20, [x8]                          // ..*........................... // @slothy:writes=["ntt_x8_0"]

                                                // ------ cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|-----
        // ldr q20, [x5]                        // *..............................
        // ldr q1, [x8]                         // *..............................
        // ldp q3, q7, [x7, #0]                 // *..............................
        // add v19.4S, v20.4S, v1.4S            // *..............................
        // sub v4.4S, v20.4S, v1.4S             // .*.............................
        // mul v20.4S, v4.4S, v3.4S             // .*.............................
        // sqrdmulh v6.4S, v4.4S, v7.4S         // .*.............................
        // mls v20.4S, v6.4S, v28.4S            // ..*............................
        // sqrdmulh v22.4S, v19.4S, v27.4S      // .*.............................
        // mls v19.4S, v22.4S, v28.4S           // ..*............................
        // str q19, [x5]                        // ..*............................
        // str q20, [x8]                        // ..*............................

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
        ldr q20, [x5]                       // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q5, [x8]                        // *............................. // @slothy:reads=["ntt_x8_0"]
        ldp q1, q4, [x7, #0]                // *.............................
        mul v19.4S, v5.4S, v1.4S            // *.............................
        sqrdmulh v1.4S, v5.4S, v4.4S        // .*............................
        mls v19.4S, v1.4S, v28.4S           // .*............................
        add v5.4S, v20.4S, v19.4S           // .*............................
        sub v20.4S, v20.4S, v19.4S          // .*............................
        str q5, [x5]                        // ..*........................... // @slothy:writes=["ntt_x5_0"]
        str q20, [x8]                       // ..*........................... // @slothy:writes=["ntt_x8_0"]

                                             // ------ cycle (expected) ------>
                                             // 0                        25
                                             // |------------------------|-----
        // ldr q20, [x5]                     // *..............................
        // ldr q5, [x8]                      // *..............................
        // ldp q1, q4, [x7, #0]              // *..............................
        // mul v19.4S, v5.4S, v1.4S          // *..............................
        // sqrdmulh v1.4S, v5.4S, v4.4S      // .*.............................
        // mls v19.4S, v1.4S, v28.4S         // .*.............................
        // add v5.4S, v20.4S, v19.4S         // .*.............................
        // sub v20.4S, v20.4S, v19.4S        // .*.............................
        // str q5, [x5]                      // ..*............................
        // str q20, [x8]                     // ..*............................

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
        ldr q0, [x5, #16]                        // *........................................ // @slothy:reads=["ntt_x5_16"]
        ldr q16, [x5, #48]                       // *........................................ // @slothy:reads=["ntt_x5_48"]
        ldr q5, [x5]                             // *........................................ // @slothy:reads=["ntt_x5_0"]
        ldr q23, [x5, #32]                       // *........................................ // @slothy:reads=["ntt_x5_32"]
        ldp q21, q22, [x7, #32]                  // .*.......................................
        ldp q4, q6, [x7, #0]                     // .*.......................................
        sub v18.4S, v0.4S, v16.4S                // .*.......................................
        add v24.4S, v5.4S, v23.4S                // .*.......................................
        sub v17.4S, v5.4S, v23.4S                // ..*......................................
        mul v20.4S, v18.4S, v21.4S               // ..*......................................
        add v23.4S, v0.4S, v16.4S                // ..*......................................
        ldp q3, q16, [x7, #64]                   // ..*......................................
        sqrdmulh v18.4S, v18.4S, v22.4S          // ...*.....................................
        mul v19.4S, v17.4S, v4.4S                // ...*.....................................
        mls v20.4S, v18.4S, v28.4S               // ...*.....................................
        sqrdmulh v18.4S, v17.4S, v6.4S           // ...*.....................................
        add v17.4S, v24.4S, v23.4S               // ....*....................................
        mls v19.4S, v18.4S, v28.4S               // ....*....................................
        sub v18.4S, v24.4S, v23.4S               // ....*....................................
        mul v5.4S, v18.4S, v3.4S                 // ....*....................................
        sqrdmulh v23.4S, v18.4S, v16.4S          // .....*...................................
        sub v18.4S, v19.4S, v20.4S               // .....*...................................
        add v2.4S, v19.4S, v20.4S                // .....*...................................
        mul v1.4S, v18.4S, v3.4S                 // .....*...................................
        sqrdmulh v18.4S, v18.4S, v16.4S          // ......*..................................
        mls v5.4S, v23.4S, v28.4S                // ......*..................................
        mls v1.4S, v18.4S, v28.4S                // ......*..................................
        zip1 v24.4S, v17.4S, v5.4S               // ......*..................................
        zip2 v17.4S, v17.4S, v5.4S               // .......*.................................
        zip1 v23.4S, v2.4S, v1.4S                // .......*.................................
        zip2 v18.4S, v2.4S, v1.4S                // .......*.................................
        zip1 v0.2D, v24.2D, v23.2D               // .......*.................................
        zip2 v2.2D, v24.2D, v23.2D               // ........*................................
        zip1 v23.2D, v17.2D, v18.2D              // ........*................................
        zip2 v18.2D, v17.2D, v18.2D              // ........*................................
        add v24.4S, v0.4S, v23.4S                // ........*................................
        sub v23.4S, v0.4S, v23.4S                // .........*...............................
        ldp q19, q0, [x7, #96]                   // .........*...............................
        add v17.4S, v2.4S, v18.4S                // .........*...............................
        sub v5.4S, v2.4S, v18.4S                 // .........*...............................
        ldr q2, [x8, #16]                        // ..........*.............................. // @slothy:reads=["ntt_x8_16"]
        add v20.4S, v24.4S, v17.4S               // ..........*..............................
        sqrdmulh v18.4S, v5.4S, v0.S[1]          // ..........*..............................
        mul v7.4S, v5.4S, v19.S[1]               // ..........*..............................
        sub v5.4S, v24.4S, v17.4S                // ...........*.............................
        ldr q17, [x8]                            // ...........*............................. // @slothy:reads=["ntt_x8_0"]
        mls v7.4S, v18.4S, v28.4S                // ...........*.............................
        ldr q18, [x8, #32]                       // ...........*............................. // @slothy:reads=["ntt_x8_32"]
        add v24.4S, v17.4S, v18.4S               // ............*............................
        sub v18.4S, v17.4S, v18.4S               // ............*............................
        add v1.4S, v23.4S, v7.4S                 // ............*............................
        mul v4.4S, v18.4S, v4.4S                 // ............*............................
        sub v7.4S, v23.4S, v7.4S                 // .............*...........................
        sqrdmulh v18.4S, v18.4S, v6.4S           // .............*...........................
        ldr q23, [x8, #48]                       // .............*........................... // @slothy:reads=["ntt_x8_48"]
        mls v4.4S, v18.4S, v28.4S                // .............*...........................
        sub v18.4S, v2.4S, v23.4S                // ..............*..........................
        add v17.4S, v2.4S, v23.4S                // ..............*..........................
        mul v6.4S, v18.4S, v21.4S                // ..............*..........................
        add v23.4S, v24.4S, v17.4S               // ..............*..........................
        sqrdmulh v18.4S, v18.4S, v22.4S          // ...............*.........................
        mls v6.4S, v18.4S, v28.4S                // ...............*.........................
        sub v18.4S, v24.4S, v17.4S               // ...............*.........................
        mul v22.4S, v18.4S, v3.4S                // ...............*.........................
        sqrdmulh v18.4S, v18.4S, v16.4S          // ................*........................
        add v2.4S, v4.4S, v6.4S                  // ................*........................
        mls v22.4S, v18.4S, v28.4S               // ................*........................
        sub v18.4S, v4.4S, v6.4S                 // ................*........................
        mul v3.4S, v18.4S, v3.4S                 // .................*.......................
        sqrdmulh v18.4S, v18.4S, v16.4S          // .................*.......................
        zip1 v24.4S, v23.4S, v22.4S              // .................*.......................
        zip2 v17.4S, v23.4S, v22.4S              // .................*.......................
        mls v3.4S, v18.4S, v28.4S                // ..................*......................
        zip1 v23.4S, v2.4S, v3.4S                // ..................*......................
        zip2 v18.4S, v2.4S, v3.4S                // ..................*......................
        zip1 v16.2D, v24.2D, v23.2D              // ..................*......................
        zip2 v2.2D, v24.2D, v23.2D               // ...................*.....................
        zip1 v23.2D, v17.2D, v18.2D              // ...................*.....................
        zip2 v18.2D, v17.2D, v18.2D              // ...................*.....................
        add v17.4S, v2.4S, v18.4S                // ...................*.....................
        sub v18.4S, v2.4S, v18.4S                // ....................*....................
        add v24.4S, v16.4S, v23.4S               // ....................*....................
        mul v22.4S, v18.4S, v19.S[1]             // ....................*....................
        sub v23.4S, v16.4S, v23.4S               // ....................*....................
        add v3.4S, v24.4S, v17.4S                // .....................*...................
        sqrdmulh v18.4S, v18.4S, v0.S[1]         // .....................*...................
        sub v21.4S, v24.4S, v17.4S               // .....................*...................
        mls v22.4S, v18.4S, v28.4S               // .....................*...................
        sqrdmulh v18.4S, v3.4S, v27.4S           // ......................*..................
        mls v3.4S, v18.4S, v28.4S                // ......................*..................
        sub v16.4S, v23.4S, v22.4S               // ......................*..................
        add v0.4S, v23.4S, v22.4S                // ......................*..................
        sqrdmulh v18.4S, v21.4S, v27.4S          // .......................*.................
        mls v21.4S, v18.4S, v28.4S               // .......................*.................
        sqrdmulh v18.4S, v0.4S, v27.4S           // .......................*.................
        sqdmulh v23.4S, v20.4S, v3.4S            // .......................*.................
        mls v0.4S, v18.4S, v28.4S                // ........................*................
        mul v18.4S, v3.4S, v29.4S                // ........................*................
        mul v18.4S, v18.4S, v20.4S               // ........................*................
        sqdmulh v18.4S, v18.4S, v28.4S           // ........................*................
        shsub v2.4S, v23.4S, v18.4S              // .........................*...............
        mul v18.4S, v0.4S, v29.4S                // .........................*...............
        sqdmulh v23.4S, v1.4S, v0.4S             // .........................*...............
        mul v18.4S, v18.4S, v1.4S                // .........................*...............
        sqdmulh v18.4S, v18.4S, v28.4S           // ..........................*..............
        shsub v17.4S, v23.4S, v18.4S             // ..........................*..............
        sqrdmulh v18.4S, v16.4S, v27.4S          // ..........................*..............
        sqdmulh v23.4S, v5.4S, v21.4S            // ..........................*..............
        mls v16.4S, v18.4S, v28.4S               // ...........................*.............
        mul v18.4S, v21.4S, v29.4S               // ...........................*.............
        mul v18.4S, v18.4S, v5.4S                // ...........................*.............
        sqdmulh v18.4S, v18.4S, v28.4S           // ...........................*.............
        shsub v24.4S, v23.4S, v18.4S             // ............................*............
        mul v18.4S, v16.4S, v29.4S               // ............................*............
        sqdmulh v23.4S, v7.4S, v16.4S            // ............................*............
        sub v16.4S, v2.4S, v24.4S                // ............................*............
        add v0.4S, v2.4S, v24.4S                 // .............................*...........
        mul v18.4S, v18.4S, v7.4S                // .............................*...........
        sqdmulh v18.4S, v18.4S, v28.4S           // .............................*...........
        shsub v18.4S, v23.4S, v18.4S             // .............................*...........
        add v2.4S, v17.4S, v18.4S                // ..............................*..........
        sub v17.4S, v17.4S, v18.4S               // ..............................*..........
        ldp q23, q18, [x7, #224]                 // ..............................*..........
        sqrdmulh v18.4S, v17.4S, v18.S[1]        // ..............................*..........
        mul v24.4S, v17.4S, v23.S[1]             // ...............................*.........
        add v17.4S, v0.4S, v2.4S                 // ...............................*.........
        sub v2.4S, v0.4S, v2.4S                  // ...............................*.........
        mls v24.4S, v18.4S, v28.4S               // ...............................*.........
        add v18.4S, v16.4S, v24.4S               // ................................*........
        sub v23.4S, v16.4S, v24.4S               // ................................*........
        zip1 v24.4S, v17.4S, v18.4S              // ................................*........
        zip2 v17.4S, v17.4S, v18.4S              // ................................*........
        zip1 v18.4S, v2.4S, v23.4S               // .................................*.......
        zip2 v23.4S, v2.4S, v23.4S               // .................................*.......
        zip1 v21.2D, v17.2D, v23.2D              // .................................*.......
        zip2 v16.2D, v17.2D, v23.2D              // .................................*.......
        ldp q2, q17, [x7, #192]                  // ..................................*......
        zip1 v0.2D, v24.2D, v18.2D               // ..................................*......
        zip2 v18.2D, v24.2D, v18.2D              // ..................................*......
        mul v23.4S, v18.4S, v2.4S                // ..................................*......
        sqrdmulh v18.4S, v18.4S, v17.4S          // ...................................*.....
        mls v23.4S, v18.4S, v28.4S               // ...................................*.....
        sqrdmulh v18.4S, v16.4S, v17.4S          // ...................................*.....
        add v24.4S, v0.4S, v23.4S                // ...................................*.....
        sub v0.4S, v0.4S, v23.4S                 // ....................................*....
        mul v23.4S, v16.4S, v2.4S                // ....................................*....
        mls v23.4S, v18.4S, v28.4S               // ....................................*....
        add v17.4S, v21.4S, v23.4S               // ....................................*....
        sub v16.4S, v21.4S, v23.4S               // .....................................*...
        ldp q23, q18, [x7, #128]                 // .....................................*...
        sqrdmulh v18.4S, v17.4S, v18.4S          // .....................................*...
        mul v23.4S, v17.4S, v23.4S               // .....................................*...
        mls v23.4S, v18.4S, v28.4S               // ......................................*..
        add v2.4S, v24.4S, v23.4S                // ......................................*..
        sub v24.4S, v24.4S, v23.4S               // ......................................*..
        ldp q23, q18, [x7, #160]                 // ......................................*..
        str q2, [x5]                             // .......................................*. // @slothy:writes=["ntt_x5_0"]
        str q24, [x5, #32]                       // .......................................*. // @slothy:writes=["ntt_x5_32"]
        sqrdmulh v18.4S, v16.4S, v18.4S          // .......................................*.
        mul v17.4S, v16.4S, v23.4S               // .......................................*.
        mls v17.4S, v18.4S, v28.4S               // ........................................*
        add v23.4S, v0.4S, v17.4S                // ........................................*
        sub v18.4S, v0.4S, v17.4S                // ........................................*
        str q23, [x5, #16]                       // ........................................* // @slothy:writes=["ntt_x5_16"]
        str q18, [x5, #48]                       // .........................................* // @slothy:writes=["ntt_x5_48"]

                                                  // ----------- cycle (expected) ------------>
                                                  // 0                        25
                                                  // |------------------------|----------------
        // ldr q5, [x5]                           // *.........................................
        // ldr q0, [x5, #16]                      // *.........................................
        // ldr q23, [x5, #32]                     // *.........................................
        // ldr q16, [x5, #48]                     // *.........................................
        // ldp q4, q6, [x7, #0]                   // .*........................................
        // add v24.4S, v5.4S, v23.4S              // .*........................................
        // sub v17.4S, v5.4S, v23.4S              // ..*.......................................
        // mul v19.4S, v17.4S, v4.4S              // ...*......................................
        // sqrdmulh v18.4S, v17.4S, v6.4S         // ...*......................................
        // mls v19.4S, v18.4S, v28.4S             // ....*.....................................
        // ldp q21, q22, [x7, #32]                // .*........................................
        // add v23.4S, v0.4S, v16.4S              // ..*.......................................
        // sub v18.4S, v0.4S, v16.4S              // .*........................................
        // mul v20.4S, v18.4S, v21.4S             // ..*.......................................
        // sqrdmulh v18.4S, v18.4S, v22.4S        // ...*......................................
        // mls v20.4S, v18.4S, v28.4S             // ...*......................................
        // ldp q3, q16, [x7, #64]                 // ..*.......................................
        // add v17.4S, v24.4S, v23.4S             // ....*.....................................
        // sub v18.4S, v24.4S, v23.4S             // ....*.....................................
        // mul v5.4S, v18.4S, v3.4S               // ....*.....................................
        // sqrdmulh v23.4S, v18.4S, v16.4S        // .....*....................................
        // mls v5.4S, v23.4S, v28.4S              // ......*...................................
        // add v2.4S, v19.4S, v20.4S              // .....*....................................
        // sub v18.4S, v19.4S, v20.4S             // .....*....................................
        // mul v1.4S, v18.4S, v3.4S               // .....*....................................
        // sqrdmulh v18.4S, v18.4S, v16.4S        // ......*...................................
        // mls v1.4S, v18.4S, v28.4S              // ......*...................................
        // zip1 v24.4S, v17.4S, v5.4S             // ......*...................................
        // zip2 v17.4S, v17.4S, v5.4S             // .......*..................................
        // zip1 v23.4S, v2.4S, v1.4S              // .......*..................................
        // zip2 v18.4S, v2.4S, v1.4S              // .......*..................................
        // zip1 v0.2D, v24.2D, v23.2D             // .......*..................................
        // zip2 v2.2D, v24.2D, v23.2D             // ........*.................................
        // zip1 v23.2D, v17.2D, v18.2D            // ........*.................................
        // zip2 v18.2D, v17.2D, v18.2D            // ........*.................................
        // add v24.4S, v0.4S, v23.4S              // ........*.................................
        // add v17.4S, v2.4S, v18.4S              // .........*................................
        // sub v23.4S, v0.4S, v23.4S              // .........*................................
        // sub v5.4S, v2.4S, v18.4S               // .........*................................
        // ldp q19, q0, [x7, #96]                 // .........*................................
        // mul v7.4S, v5.4S, v19.S[1]             // ..........*...............................
        // sqrdmulh v18.4S, v5.4S, v0.S[1]        // ..........*...............................
        // mls v7.4S, v18.4S, v28.4S              // ...........*..............................
        // add v20.4S, v24.4S, v17.4S             // ..........*...............................
        // sub v5.4S, v24.4S, v17.4S              // ...........*..............................
        // add v1.4S, v23.4S, v7.4S               // ............*.............................
        // sub v7.4S, v23.4S, v7.4S               // .............*............................
        // ldr q17, [x8]                          // ...........*..............................
        // ldr q2, [x8, #16]                      // ..........*...............................
        // ldr q18, [x8, #32]                     // ...........*..............................
        // ldr q23, [x8, #48]                     // .............*............................
        // add v24.4S, v17.4S, v18.4S             // ............*.............................
        // sub v18.4S, v17.4S, v18.4S             // ............*.............................
        // mul v4.4S, v18.4S, v4.4S               // ............*.............................
        // sqrdmulh v18.4S, v18.4S, v6.4S         // .............*............................
        // mls v4.4S, v18.4S, v28.4S              // .............*............................
        // add v17.4S, v2.4S, v23.4S              // ..............*...........................
        // sub v18.4S, v2.4S, v23.4S              // ..............*...........................
        // mul v6.4S, v18.4S, v21.4S              // ..............*...........................
        // sqrdmulh v18.4S, v18.4S, v22.4S        // ...............*..........................
        // mls v6.4S, v18.4S, v28.4S              // ...............*..........................
        // add v23.4S, v24.4S, v17.4S             // ..............*...........................
        // sub v18.4S, v24.4S, v17.4S             // ...............*..........................
        // mul v22.4S, v18.4S, v3.4S              // ...............*..........................
        // sqrdmulh v18.4S, v18.4S, v16.4S        // ................*.........................
        // mls v22.4S, v18.4S, v28.4S             // ................*.........................
        // add v2.4S, v4.4S, v6.4S                // ................*.........................
        // sub v18.4S, v4.4S, v6.4S               // ................*.........................
        // mul v3.4S, v18.4S, v3.4S               // .................*........................
        // sqrdmulh v18.4S, v18.4S, v16.4S        // .................*........................
        // mls v3.4S, v18.4S, v28.4S              // ..................*.......................
        // zip1 v24.4S, v23.4S, v22.4S            // .................*........................
        // zip2 v17.4S, v23.4S, v22.4S            // .................*........................
        // zip1 v23.4S, v2.4S, v3.4S              // ..................*.......................
        // zip2 v18.4S, v2.4S, v3.4S              // ..................*.......................
        // zip1 v16.2D, v24.2D, v23.2D            // ..................*.......................
        // zip2 v2.2D, v24.2D, v23.2D             // ...................*......................
        // zip1 v23.2D, v17.2D, v18.2D            // ...................*......................
        // zip2 v18.2D, v17.2D, v18.2D            // ...................*......................
        // add v24.4S, v16.4S, v23.4S             // ....................*.....................
        // add v17.4S, v2.4S, v18.4S              // ...................*......................
        // sub v23.4S, v16.4S, v23.4S             // ....................*.....................
        // sub v18.4S, v2.4S, v18.4S              // ....................*.....................
        // mul v22.4S, v18.4S, v19.S[1]           // ....................*.....................
        // sqrdmulh v18.4S, v18.4S, v0.S[1]       // .....................*....................
        // mls v22.4S, v18.4S, v28.4S             // .....................*....................
        // add v3.4S, v24.4S, v17.4S              // .....................*....................
        // sub v21.4S, v24.4S, v17.4S             // .....................*....................
        // add v0.4S, v23.4S, v22.4S              // ......................*...................
        // sub v16.4S, v23.4S, v22.4S             // ......................*...................
        // sqrdmulh v18.4S, v3.4S, v27.4S         // ......................*...................
        // mls v3.4S, v18.4S, v28.4S              // ......................*...................
        // sqrdmulh v18.4S, v21.4S, v27.4S        // .......................*..................
        // mls v21.4S, v18.4S, v28.4S             // .......................*..................
        // sqrdmulh v18.4S, v0.4S, v27.4S         // .......................*..................
        // mls v0.4S, v18.4S, v28.4S              // ........................*.................
        // sqrdmulh v18.4S, v16.4S, v27.4S        // ..........................*...............
        // mls v16.4S, v18.4S, v28.4S             // ...........................*..............
        // sqdmulh v23.4S, v20.4S, v3.4S          // .......................*..................
        // mul v18.4S, v3.4S, v29.4S              // ........................*.................
        // mul v18.4S, v18.4S, v20.4S             // ........................*.................
        // sqdmulh v18.4S, v18.4S, v28.4S         // ........................*.................
        // shsub v2.4S, v23.4S, v18.4S            // .........................*................
        // sqdmulh v23.4S, v5.4S, v21.4S          // ..........................*...............
        // mul v18.4S, v21.4S, v29.4S             // ...........................*..............
        // mul v18.4S, v18.4S, v5.4S              // ...........................*..............
        // sqdmulh v18.4S, v18.4S, v28.4S         // ...........................*..............
        // shsub v24.4S, v23.4S, v18.4S           // ............................*.............
        // sqdmulh v23.4S, v1.4S, v0.4S           // .........................*................
        // mul v18.4S, v0.4S, v29.4S              // .........................*................
        // mul v18.4S, v18.4S, v1.4S              // .........................*................
        // sqdmulh v18.4S, v18.4S, v28.4S         // ..........................*...............
        // shsub v17.4S, v23.4S, v18.4S           // ..........................*...............
        // sqdmulh v23.4S, v7.4S, v16.4S          // ............................*.............
        // mul v18.4S, v16.4S, v29.4S             // ............................*.............
        // mul v18.4S, v18.4S, v7.4S              // .............................*............
        // sqdmulh v18.4S, v18.4S, v28.4S         // .............................*............
        // shsub v18.4S, v23.4S, v18.4S           // .............................*............
        // add v0.4S, v2.4S, v24.4S               // .............................*............
        // sub v16.4S, v2.4S, v24.4S              // ............................*.............
        // add v2.4S, v17.4S, v18.4S              // ..............................*...........
        // sub v17.4S, v17.4S, v18.4S             // ..............................*...........
        // ldp q23, q18, [x7, #224]               // ..............................*...........
        // mul v24.4S, v17.4S, v23.S[1]           // ...............................*..........
        // sqrdmulh v18.4S, v17.4S, v18.S[1]      // ..............................*...........
        // mls v24.4S, v18.4S, v28.4S             // ...............................*..........
        // add v17.4S, v0.4S, v2.4S               // ...............................*..........
        // add v18.4S, v16.4S, v24.4S             // ................................*.........
        // sub v2.4S, v0.4S, v2.4S                // ...............................*..........
        // sub v23.4S, v16.4S, v24.4S             // ................................*.........
        // zip1 v24.4S, v17.4S, v18.4S            // ................................*.........
        // zip2 v17.4S, v17.4S, v18.4S            // ................................*.........
        // zip1 v18.4S, v2.4S, v23.4S             // .................................*........
        // zip2 v23.4S, v2.4S, v23.4S             // .................................*........
        // zip1 v0.2D, v24.2D, v18.2D             // ..................................*.......
        // zip2 v18.2D, v24.2D, v18.2D            // ..................................*.......
        // zip1 v21.2D, v17.2D, v23.2D            // .................................*........
        // zip2 v16.2D, v17.2D, v23.2D            // .................................*........
        // ldp q2, q17, [x7, #192]                // ..................................*.......
        // mul v23.4S, v18.4S, v2.4S              // ..................................*.......
        // sqrdmulh v18.4S, v18.4S, v17.4S        // ...................................*......
        // mls v23.4S, v18.4S, v28.4S             // ...................................*......
        // add v24.4S, v0.4S, v23.4S              // ...................................*......
        // sub v0.4S, v0.4S, v23.4S               // ....................................*.....
        // mul v23.4S, v16.4S, v2.4S              // ....................................*.....
        // sqrdmulh v18.4S, v16.4S, v17.4S        // ...................................*......
        // mls v23.4S, v18.4S, v28.4S             // ....................................*.....
        // add v17.4S, v21.4S, v23.4S             // ....................................*.....
        // sub v16.4S, v21.4S, v23.4S             // .....................................*....
        // ldp q23, q18, [x7, #128]               // .....................................*....
        // mul v23.4S, v17.4S, v23.4S             // .....................................*....
        // sqrdmulh v18.4S, v17.4S, v18.4S        // .....................................*....
        // mls v23.4S, v18.4S, v28.4S             // ......................................*...
        // add v2.4S, v24.4S, v23.4S              // ......................................*...
        // sub v24.4S, v24.4S, v23.4S             // ......................................*...
        // ldp q23, q18, [x7, #160]               // ......................................*...
        // mul v17.4S, v16.4S, v23.4S             // .......................................*..
        // sqrdmulh v18.4S, v16.4S, v18.4S        // .......................................*..
        // mls v17.4S, v18.4S, v28.4S             // ........................................*.
        // add v23.4S, v0.4S, v17.4S              // ........................................*.
        // sub v18.4S, v0.4S, v17.4S              // ........................................*.
        // str q2, [x5]                           // .......................................*..
        // str q23, [x5, #16]                     // ........................................*.
        // str q24, [x5, #32]                     // .......................................*..
        // str q18, [x5, #48]                     // .........................................*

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
        ldr q20, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        mul v19.4S, v20.4S, v30.4S             // *.............................
        sqrdmulh v20.4S, v20.4S, v31.4S        // *.............................
        mls v19.4S, v20.4S, v28.4S             // *.............................
        sshr v1.4S, v19.4S, #31                // .*............................
        and v7.16B, v1.16B, v28.16B            // .*............................
        add v4.4S, v19.4S, v7.4S               // .*............................
        str q4, [x8]                           // .*............................ // @slothy:writes=["ntt_x8_0"]

                                                // ------ cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|-----
        // ldr q20, [x5]                        // *..............................
        // mul v19.4S, v20.4S, v30.4S           // *..............................
        // sqrdmulh v20.4S, v20.4S, v31.4S      // *..............................
        // mls v19.4S, v20.4S, v28.4S           // *..............................
        // sshr v1.4S, v19.4S, #31              // .*.............................
        // and v7.16B, v1.16B, v28.16B          // .*.............................
        // add v4.4S, v19.4S, v7.4S             // .*.............................
        // str q4, [x8]                         // .*.............................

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
        ldr q6, [x8]                            // *............................. // @slothy:reads=["ntt_x8_0"]
        ldr q1, [x6]                            // *............................. // @slothy:reads=["ntt_x6_0"]
        ldr q21, [x7, #96]                      // *............................. // @slothy:reads=["ntt_x7_96"]
        ldp q16, q24, [x7, #0]                  // *.............................
        ldr q19, [x5]                           // .*............................ // @slothy:reads=["ntt_x5_0"]
        sub v5.4S, v1.4S, v6.4S                 // .*............................
        mul v1.4S, v5.4S, v16.4S                // .*............................
        sqrdmulh v16.4S, v5.4S, v24.4S          // .*............................
        sqrdmulh v4.4S, v19.4S, v31.4S          // ..*...........................
        mls v1.4S, v16.4S, v21.4S               // ..*...........................
        sshr v5.4S, v1.4S, #31                  // ..*...........................
        and v20.16B, v5.16B, v21.16B            // ..*...........................
        ldp q21, q22, [x7, #32]                 // ...*..........................
        add v0.4S, v1.4S, v20.4S                // ...*..........................
        mul v20.4S, v19.4S, v30.4S              // ...*..........................
        mls v20.4S, v4.4S, v28.4S               // ...*..........................
        mul v19.4S, v0.4S, v21.4S               // ....*.........................
        sqrdmulh v23.4S, v0.4S, v22.4S          // ....*.........................
        sshr v22.4S, v20.4S, #31                // ....*.........................
        and v21.16B, v22.16B, v28.16B           // ....*.........................
        mls v19.4S, v23.4S, v28.4S              // .....*........................
        ldr q17, [x7, #160]                     // .....*........................ // @slothy:reads=["ntt_x7_160"]
        add v2.4S, v20.4S, v21.4S               // .....*........................
        sub v4.4S, v2.4S, v6.4S                 // .....*........................
        ldp q2, q16, [x7, #64]                  // ......*.......................
        sub v22.4S, v4.4S, v19.4S               // ......*.......................
        uxtl v19.2D, v6.2S                      // ......*.......................
        mul v5.4S, v22.4S, v2.4S                // ......*.......................
        sqrdmulh v22.4S, v22.4S, v16.4S         // .......*......................
        mls v5.4S, v22.4S, v28.4S               // .......*......................
        ldr q22, [x7, #144]                     // .......*...................... // @slothy:reads=["ntt_x7_144"]
        sshr v16.4S, v5.4S, #31                 // .......*......................
        and v2.16B, v16.16B, v28.16B            // ........*.....................
        add v16.4S, v5.4S, v2.4S                // ........*.....................
        ldr q5, [x7, #128]                      // ........*..................... // @slothy:reads=["ntt_x7_128"]
        umull v7.2D, v16.2S, v17.2S             // ........*.....................
        umlal v19.2D, v0.2S, v5.2S              // .........*....................
        umlal v19.2D, v16.2S, v22.2S            // .........*....................
        umov x15, v19.d[0]                      // .........*....................
        ext v1.16B, v6.16B, v6.16B, #8          // .........*....................
        umov x14, v7.d[0]                       // ..........*...................
        umull2 v23.2D, v16.4S, v17.4S           // ..........*...................
        add x15, x15, x11                       // ..........*...................
        umov x17, v7.d[1]                       // ..........*...................
        add x11, x14, x15, lsr       #32        // ...........*..................
        str w15, [x0, #0]                       // ...........*.................. // @slothy:writes=["ntt_x0_0"]
        umov x14, v19.d[1]                      // ...........*..................
        uxtl v19.2D, v1.2S                      // ...........*..................
        add x15, x14, x11                       // ............*.................
        add x11, x17, x15, lsr       #32        // ............*.................
        str w15, [x0, #4]                       // ............*................. // @slothy:writes=["ntt_x0_4"]
        umlal2 v19.2D, v0.4S, v5.4S             // ............*.................
        umov x17, v23.d[0]                      // .............*................
        umlal2 v19.2D, v16.4S, v22.4S           // .............*................
        umov x15, v19.d[0]                      // .............*................
        add x15, x15, x11                       // .............*................
        add x11, x17, x15, lsr       #32        // ..............*...............
        str w15, [x0, #8]                       // ..............*............... // @slothy:writes=["ntt_x0_8"]
        umov x15, v19.d[1]                      // ..............*...............
        umov x17, v23.d[1]                      // ..............*...............
        add x13, x15, x11                       // ...............*..............
        add x11, x17, x13, lsr       #32        // ...............*..............
        str w13, [x0, #12]                      // ...............*.............. // @slothy:writes=["ntt_x0_12"]

                                                // ------ cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|-----
        // ldr q6, [x8]                         // *..............................
        // ldr q1, [x6]                         // *..............................
        // ldr q19, [x5]                        // .*.............................
        // mul v20.4S, v19.4S, v30.4S           // ...*...........................
        // sqrdmulh v4.4S, v19.4S, v31.4S       // ..*............................
        // mls v20.4S, v4.4S, v28.4S            // ...*...........................
        // sshr v22.4S, v20.4S, #31             // ....*..........................
        // and v21.16B, v22.16B, v28.16B        // ....*..........................
        // add v2.4S, v20.4S, v21.4S            // .....*.........................
        // ldr q21, [x7, #96]                   // *..............................
        // sub v5.4S, v1.4S, v6.4S              // .*.............................
        // ldp q16, q24, [x7, #0]               // *..............................
        // mul v1.4S, v5.4S, v16.4S             // .*.............................
        // sqrdmulh v16.4S, v5.4S, v24.4S       // .*.............................
        // mls v1.4S, v16.4S, v21.4S            // ..*............................
        // sshr v5.4S, v1.4S, #31               // ..*............................
        // and v20.16B, v5.16B, v21.16B         // ..*............................
        // add v0.4S, v1.4S, v20.4S             // ...*...........................
        // ldp q21, q22, [x7, #32]              // ...*...........................
        // mul v19.4S, v0.4S, v21.4S            // ....*..........................
        // sqrdmulh v23.4S, v0.4S, v22.4S       // ....*..........................
        // mls v19.4S, v23.4S, v28.4S           // .....*.........................
        // sub v4.4S, v2.4S, v6.4S              // .....*.........................
        // sub v22.4S, v4.4S, v19.4S            // ......*........................
        // ldp q2, q16, [x7, #64]               // ......*........................
        // mul v5.4S, v22.4S, v2.4S             // ......*........................
        // sqrdmulh v22.4S, v22.4S, v16.4S      // .......*.......................
        // mls v5.4S, v22.4S, v28.4S            // .......*.......................
        // sshr v16.4S, v5.4S, #31              // .......*.......................
        // and v2.16B, v16.16B, v28.16B         // ........*......................
        // add v16.4S, v5.4S, v2.4S             // ........*......................
        // ldr q5, [x7, #128]                   // ........*......................
        // ldr q22, [x7, #144]                  // .......*.......................
        // ldr q17, [x7, #160]                  // .....*.........................
        // uxtl v19.2D, v6.2S                   // ......*........................
        // umlal v19.2D, v0.2S, v5.2S           // .........*.....................
        // umlal v19.2D, v16.2S, v22.2S         // .........*.....................
        // umull v7.2D, v16.2S, v17.2S          // ........*......................
        // umov x15, v19.d[0]                   // .........*.....................
        // umov x14, v7.d[0]                    // ..........*....................
        // add x15, x15, x11                    // ..........*....................
        // add x11, x14, x15, lsr   #32         // ...........*...................
        // str w15, [x0, #0]                    // ...........*...................
        // umov x14, v19.d[1]                   // ...........*...................
        // umov x17, v7.d[1]                    // ..........*....................
        // add x15, x14, x11                    // ............*..................
        // add x11, x17, x15, lsr   #32         // ............*..................
        // str w15, [x0, #4]                    // ............*..................
        // ext v1.16B, v6.16B, v6.16B, #8       // .........*.....................
        // uxtl v19.2D, v1.2S                   // ...........*...................
        // umlal2 v19.2D, v0.4S, v5.4S          // ............*..................
        // umlal2 v19.2D, v16.4S, v22.4S        // .............*.................
        // umull2 v23.2D, v16.4S, v17.4S        // ..........*....................
        // umov x15, v19.d[0]                   // .............*.................
        // umov x17, v23.d[0]                   // .............*.................
        // add x15, x15, x11                    // .............*.................
        // add x11, x17, x15, lsr   #32         // ..............*................
        // str w15, [x0, #8]                    // ..............*................
        // umov x15, v19.d[1]                   // ..............*................
        // umov x17, v23.d[1]                   // ..............*................
        // add x13, x15, x11                    // ...............*...............
        // add x11, x17, x13, lsr   #32         // ...............*...............
        // str w13, [x0, #12]                   // ...............*...............

        slothy_zone6_end:
    add x5, x5, #16
    add x6, x6, #16
    add x8, x8, #16
    add x0, x0, #16
    subs x9, x9, #16
    b.ne .Lwntt_pack_loop
    ret
.size mul16384, .-mul16384

.section .rodata
.p2align 4
.Lwntt_constants0:
    .word 33538049, 33538049, 33538049, 33538049
    .word 234897409, 234897409, 234897409, 234897409
    .word 4194304, 4194304, 4194304, 4194304
    .word 268566584, 268566584, 268566584, 268566584
    .word 64, 64, 64, 64
    .word 33554431, 33554431, 33554431, 33554431
    .word 16383, 16383, 16383, 16383
.Lwntt_f0_1024:
    .word 1, 909892, 16712099, -13309390
    .word 64, 58261534, 1070096812, -852217056
    .word 12475334, -14384514, 3561958, 14185372
    .word 798811397, -921058604, 228076671, 908307290
    .word 4804125, -13788013, 8802883, 15342309
    .word 307614193, -882863892, 563659720, 982387428
    .word 242917, 12492054, 6273529, -9167030
    .word 15554282, 799882000, 401701988, -586976512
    .word 6139687, -14276175, 12025335, 1165619
    .word 393131915, -914121521, 769997392, 74636057
    .word 13679621, 1585562, -16074529, -8019772
    .word 875923415, 101525538, -1029272400, -513516133
    .word 15240698, 9607998, 11435582, -1587057
    .word 975881147, 615212250, 732234763, -101621265
    .word -2692051, 9278272, -5765705, -13077084
    .word -172375427, 594099478, -369185375, -837342210
    .word -4476561, 9009638, -8392121, -14302661
    .word -286639856, 576898504, -537358110, -915817453
    .word -7054995, -317793, 7750122, -3252014
    .word -451740243, -20348687, 496250103, -208230565
    .word 13464684, -7507523, -5297196, 10911154
    .word 862160727, -480716182, -339186152, 698654975
    .word 4932339, 1770453, -12086541, 14684018
    .word 315823897, 113364342, -773916490, 940236224
    .word 16083485, 7266617, 11543308, -14278692
    .word 1029845864, 465290667, 739132595, -914282688
    .word 2414503, -6474118, 8903300, -7216252
    .word 154603677, -414545955, 570089547, -462065732
    .word 2192338, 14729074, -4856490, -8676987
    .word 140378172, 943121216, -310967190, -555598440
    .word 3983588, 10206821, 16548644, 1541065
    .word 255074172, 653555643, 1059630582, 98676339
    .word 10424339, -7128498, -5239763, 16458048
    .word 667483596, -456446733, -335508645, 1053829606
    .word 5489875, 2787391, 10430294, 11652473
    .word 351523632, 178480167, 667864902, 746122567
    .word 7918399, 9450385, 9325310, -816333
    .word 507025092, 605120091, 597111380, -52270833
    .word -7694833, 3197302, 8526977, 2976922
    .word -492709878, 204727286, 545993110, 190616077
    .word 10522988, 4988286, -3260205, 5986190
    .word 673800216, 319406255, -208755045, 383303308
    .word 6005586, 13257044, 15885663, 9320376
    .word 384545259, 848865276, 1017179071, 596795450
    .word 3875105, 4871192, 4227620, -2451064
    .word 248127869, 311908578, 270699850, -156944724
    .word 9657314, 9759892, 8271101, 4587688
    .word 618370016, 624938215, 529609046, 293755459
    .word -12659089, 4354319, 9681031, -8835100
    .word -810577462, 278812547, 619888646, -565722615
    .word 16460002, 5902246, -7830889, -4129791
    .word 1053954723, 377928268, -501421716, -264435735
    .word 6293486, 5463105, -6397875, -8424325
    .word 402979859, 349809515, -409664019, -539420173
    .word -4209803, 15119161, -988453, 4382957
    .word -269559005, 968098980, -63291894, 280646274
    .word 8104054, 4296832, -11461982, -6318659
    .word 518912816, 275131581, -733925188, -404591718
    .word -3686954, 14016404, 589285, 12917857
    .word -236080323, 897488056, 37732663, 827146704
    .word 9474757, 16562745, -13144610, -4137985
    .word 606680661, 1060533487, -841665985, -264960407
    .word -3914684, 2377966, -14991563, -7337769
    .word -250662162, 152264167, -959928719, -469846619
    .word 9793727, 6537939, 6951213, 13052233
    .word 627104713, 418632494, 445094950, 835750969
    .word -2604505, 13816929, 7803773, 15502383
    .word -166769746, 884715420, 499685444, 992637169
    .word -5451882, -10989154, -9996655, 11396079
    .word -349090892, -703649414, -640098449, 729705336
    .word 7737795, 15755717, -5882731, -10792701
    .word 495460789, 1008858465, -376678698, -691070280
    .word 16753300, 13150169, -2017786, 6077295
    .word 1072734964, 842021934, -129201387, 389136877
    .word -4340882, 8687937, -1466741, 3681885
    .word -277952159, 556299582, -93917279, 235755748
    .word 1991810, 2892658, 7363514, 5817611
    .word 127538111, 185220546, 471495104, 372508982
    .word -13179805, 1049870, 4064373, 428633
    .word -843919565, 67224502, 260246938, 27445913
    .word -4234185, -1217194, 11909079, -232187
    .word -271120215, -77938470, 762553374, -14867227
    .word -8923153, -13399262, 4424972, 3840574
    .word -571360760, -857971674, 283336547, 245916805
    .word 10542453, 7946194, 12209579, -13399684
    .word 675046584, 508804841, 781794768, -857998695
    .word -10630913, -5674914, -7287199, 8828939
    .word -680710790, -363371913, -466608558, 565328118
    .word 12087618, -7333755, 6452874, 12805325
    .word 773985452, -469589598, 413185675, 819941137
    .word 9171810, 16735752, 10476677, -9230582
    .word 587282582, 1071611344, 670834864, -591045827
    .word 279779, 14881958, -12755214, 8217611
    .word 17914603, 952910572, -816732467, 526184014
    .word -1826293, 13861496, 11459296, 10626324
    .word -116939848, 887569101, 733753200, 680416951
    .word -11101398, -16555098, -4825458, -11945701
    .word -710836539, -1060043840, -308980172, -764898327
    .word 14988069, 14289776, -12124324, 12734807
    .word 959704993, 914992410, -776335783, 815425781
    .word 3695491, 6442281, -260568, -8270275
    .word 236626957, 412507391, -16684498, -529556157
    .word 9146026, -823325, 2569613, -1236190
    .word 585631599, -52718540, 164535567, -79154807
    .word -304118, 7907043, 6435925, -14989692
    .word -19473060, 506297953, 412100409, -959808916
    .word -15370336, -12868761, -10098393, 5819023
    .word -984182032, -824003025, -646612862, 372599394
    .word -2858163, -12252838, -7486867, 8124516
    .word -183011788, -784564697, -479393553, 520223024
    .word 8889741, -2439848, -14098959, 8506415
    .word 569221347, -156226550, -902774157, 544676499
    .word 8008960, 7193404, 2185626, 11458888
    .word 512823827, 460602746, 139948394, 733727075
    .word 8308927, 12124206, 14050133, 3021718
    .word 532031093, 776328227, 899647766, 193484421
    .word -12222564, 3845312, -4797572, 6537567
    .word -782626214, 246220185, -307194596, 418608674
    .word 3851879, 690470, -15142677, 1243443
    .word 246640679, 44211666, -969604739, 79619226
    .word -7244859, -1562082, 16601476, 12930992
    .word -463897475, -100022084, 1063013482, 827987754
    .word -12177316, -10085644, 1867177, -7533309
    .word -779728928, -645796527, 119557702, -482367293
    .word 8861992, 3117941, 6007462, 9773937
    .word 567444544, 199645701, 384665381, 625837534
    .word 9707572, -6786808, -1956513, -15885676
    .word 621588099, -434567890, -125277999, -1017179904
    .word 12389077, 13633951, 460633, 1283283
    .word 793288252, 872999107, 29494913, 82170232
    .word -11778548, 11113330, 7058566, -3648628
    .word -754195309, 711600560, 451968898, -233626260
    .word 6966236, -1164243, -2576042, -12838952
    .word 446056892, -74547950, -164947224, -822094317
    .word 14128643, 2598268, 12654997, -4908944
    .word 904674861, 166370383, 810315446, -314325886
    .word -11508228, 5067404, 12921897, -3746953
    .word -736886378, 324472280, 827405390, -239922134
    .word -12187981, 11950386, -11476272, 4087673
    .word -780411821, 765198313, -734840195, 261738866
    .word 4865265, 10923625, 16334909, 12920596
    .word 311529065, 699453509, 1045944860, 827322085
    .word -13684730, 11565021, -11704557, -9470090
    .word -876250551, 740522905, -749457572, -606381827
    .word 4109045, -991331, 1681603, 4245398
    .word 263107343, -63476176, 107675165, 271838197
    .word 8269294, 3777245, 6360167, 7640916
    .word 529493342, 241861769, 407249528, 489257505
    .word 4321421, -8006277, -14230745, -3995522
    .word 276706046, -512652031, -911212581, -255838321
    .word -2530073, -7960707, -3480869, -15660784
    .word -162003771, -509734126, -222884440, -1002779785
    .word -9354257, -10458926, -4616144, 12146165
    .word -598964893, -669698245, -295577532, 777734290
    .word 5691357, 10671501, 10979461, 10920386
    .word 364424779, 683309691, 703028759, 699246112
    .word -12995016, 12843021, -963485, -16230809
    .word -832087292, 822354860, -61693162, -1039279206
    .word -4613772, -9563196, 4816267, 102530
    .word -295425650, -612343522, 308391661, 6565125
    .word -11625558, -950989, -15618988, -11655791
    .word -744399166, -60893027, -1000103534, -746335023
    .word -8515645, 11738179, 15158226, -6389413
    .word -545267508, 751610431, 970600361, -409122186
    .word 10868558, -16380698, 11829523, -12490397
    .word 695927500, -1048876788, 757459303, -799775900
    .word -7794690, -1313401, 8237325, -7071620
    .word -499103848, -84098725, 527446326, -452804763
    .word -1612194, -1697837, 14847483, 10331950
    .word -103230819, -108714648, 950703094, 661567811
    .word 8748357, 5345588, -14875827, -9551117
    .word 560168351, 342284753, -952517996, -611570088
    .word -5078337, 29420, 5659538, 2154240
    .word -325172334, 1883800, 362387368, 137938709
    .word -5531725, -16081976, -9299598, -13598765
    .word -354203340, -1029749241, -595465009, -870746103
    .word -13837516, 8019014, -639805, 3482
    .word -886033631, 513467597, -40967522, 222957
    .word 15667338, 3013703, 6287738, 7339533
    .word 1003199446, 192971210, 402611808, 469959570
    .word -14570591, -6340374, -8080873, -7523201
    .word -932973350, -405982157, -517428507, -481720065
    .word 16624902, -2138180, -4192119, 7385769
    .word 1064513478, -136910367, -268426676, 472920120
    .word -1517525, 11158079, 8624188, 14652921
    .word -97169043, 714465895, 552217653, 938245044
    .word -6252732, 16731318, 581429, 8410742
    .word -400370329, 1071327429, 37229633, 538550436
    .word -12851201, 3493803, 12348713, 10916918
    .word -822878636, 223712620, 790703694, 699024052
    .word -15923866, 9032361, 7645611, -16605911
    .word -1019625258, 578353486, 489558131, -1063297461
    .word 9801917, 13106541, 10264054, 7807383
    .word 627629129, 839228378, 657220345, 499916597
    .word 13483701, -9724643, 2137163, -15640722
    .word 863378410, -622681177, 136845247, -1001495189
    .word 200391, -12204641, 12347814, -2162814
    .word 12831289, -781478582, 790646130, -138487713
    .word -15054915, 1090478, -5971289, 2923310
    .word -963985227, 69824684, -382349179, 187183232
    .word -6283670, 4915733, -15774049, -5847060
    .word -402351329, 314760594, -1010032286, -374394639
    .word 14671448, 15215754, -15016926, -10750853
    .word 939431351, 974283952, -961552744, -688390700
    .word -5309948, 12133324, -6990763, -12954256
    .word -340002679, 776912064, -447627387, -829477378
    .word 6958747, -7121484, 4513415, -13898870
    .word 445577362, -455997617, 288999665, -889962205
    .word -10181218, 4010226, -99510, 9379380
    .word -651916251, 256779837, -6371751, 600573551
    .word -3273776, -156110, -9602605, -943180
    .word -209624013, -9995921, -614866930, -60393007
    .word 13199301, -3423359, -7128304, 3589040
    .word 845167918, -219202002, -456434311, 229810765
    .word 5414501, 5897988, 8262659, 3492645
    .word 346697339, 377655623, 529068494, 223638472
    .word -1626704, 9760549, 2385263, -16043341
    .word -104159912, 624980284, 152731403, -1027275393
    .word -3497530, -16173248, -16752898, -16292124
    .word -223951265, -1035593502, -1072709224, -1043205282
    .word 12671784, 9635765, -11282200, 10819912
    .word 811390339, 616990206, -722413519, 692812635
    .word -8762250, -2630671, -15940402, -11895799
    .word -561057937, -168445188, -1020684078, -761703039
    .word 9900307, -9210409, 10218292, -9951512
    .word 633929165, -589754124, 654290146, -637207886
    .word 2540610, 3610697, -9427267, -2798777
    .word 162678468, 231197491, -603639816, -179209227
    .word -7203465, -721661, 7890759, 13572255
    .word -461246964, -46208866, 505255268, 869048634
    .word 6457827, -8136214, 12293225, -2406633
    .word 413502821, -520972061, 787150727, -154099751
    .word -9818328, 12625701, 1643979, 12816819
    .word -628679946, 808439586, 105266052, 820677113
    .word 3599170, -343014, -610494, 7098939
    .word 230459402, -21963620, -39090702, 454554033
    .word 7257433, 6069381, 5454365, -10336342
    .word 464702604, 388630133, 349249882, -661849037
    .word -13966190, 9904865, 12897300, -14481794
    .word -894272790, 634221019, 825830413, -927287565
    .word -3820491, -15418122, 5881680, -6438419
    .word -244630865, -987241830, 376611401, -412260103
    .word -7231673, -10347712, 3818911, -13613180
    .word -463053158, -662577072, 244529696, -871669114
    .word -16553537, 6917896, 16576765, -917390
    .word -1059943887, 442961621, 1061431205, -58741641
    .word 2679681, 4142152, 5635111, 11948843
    .word 171583360, 265227226, 360823276, 765099513
    .word -6841570, 8078597, 15968047, 12323389
    .word -438074370, 517282772, 1022454223, 789082167
    .word 9451573, -16478611, -1367729, 10708975
    .word 605196160, -1055146281, -87577416, 685709199
    .word 76436, -9408714, 8788852, -6893723
    .word 4894294, -602451844, 562761297, -441413793
    .word 10820456, 16686312, -60094, -12029978
    .word 692847468, 1068445638, -3847895, -770294689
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
.Lwntt_i0_1024:
    .word 1, 12029978, 60094, -16686312
    .word 64, 770294689, 3847895, -1068445638
    .word -10820456, 6893723, -8788852, 9408714
    .word -692847468, 441413793, -562761297, 602451844
    .word -76436, -10708975, 1367729, 16478611
    .word -4894294, -685709199, 87577416, 1055146281
    .word -9451573, -12323389, -15968047, -8078597
    .word -605196160, -789082167, -1022454223, -517282772
    .word 6841570, -11948843, -5635111, -4142152
    .word 438074370, -765099513, -360823276, -265227226
    .word -2679681, 917390, -16576765, -6917896
    .word -171583360, 58741641, -1061431205, -442961621
    .word 16553537, 13613180, -3818911, 10347712
    .word 1059943887, 871669114, -244529696, 662577072
    .word 7231673, 6438419, -5881680, 15418122
    .word 463053158, 412260103, -376611401, 987241830
    .word 3820491, 14481794, -12897300, -9904865
    .word 244630865, 927287565, -825830413, -634221019
    .word 13966190, 10336342, -5454365, -6069381
    .word 894272790, 661849037, -349249882, -388630133
    .word -7257433, -7098939, 610494, 343014
    .word -464702604, -454554033, 39090702, 21963620
    .word -3599170, -12816819, -1643979, -12625701
    .word -230459402, -820677113, -105266052, -808439586
    .word 9818328, 2406633, -12293225, 8136214
    .word 628679946, 154099751, -787150727, 520972061
    .word -6457827, -13572255, -7890759, 721661
    .word -413502821, -869048634, -505255268, 46208866
    .word 7203465, 2798777, 9427267, -3610697
    .word 461246964, 179209227, 603639816, -231197491
    .word -2540610, 9951512, -10218292, 9210409
    .word -162678468, 637207886, -654290146, 589754124
    .word -9900307, 11895799, 15940402, 2630671
    .word -633929165, 761703039, 1020684078, 168445188
    .word 8762250, -10819912, 11282200, -9635765
    .word 561057937, -692812635, 722413519, -616990206
    .word -12671784, 16292124, 16752898, 16173248
    .word -811390339, 1043205282, 1072709224, 1035593502
    .word 3497530, 16043341, -2385263, -9760549
    .word 223951265, 1027275393, -152731403, -624980284
    .word 1626704, -3492645, -8262659, -5897988
    .word 104159912, -223638472, -529068494, -377655623
    .word -5414501, -3589040, 7128304, 3423359
    .word -346697339, -229810765, 456434311, 219202002
    .word -13199301, 943180, 9602605, 156110
    .word -845167918, 60393007, 614866930, 9995921
    .word 3273776, -9379380, 99510, -4010226
    .word 209624013, -600573551, 6371751, -256779837
    .word 10181218, 13898870, -4513415, 7121484
    .word 651916251, 889962205, -288999665, 455997617
    .word -6958747, 12954256, 6990763, -12133324
    .word -445577362, 829477378, 447627387, -776912064
    .word 5309948, 10750853, 15016926, -15215754
    .word 340002679, 688390700, 961552744, -974283952
    .word -14671448, 5847060, 15774049, -4915733
    .word -939431351, 374394639, 1010032286, -314760594
    .word 6283670, -2923310, 5971289, -1090478
    .word 402351329, -187183232, 382349179, -69824684
    .word 15054915, 2162814, -12347814, 12204641
    .word 963985227, 138487713, -790646130, 781478582
    .word -200391, 15640722, -2137163, 9724643
    .word -12831289, 1001495189, -136845247, 622681177
    .word -13483701, -7807383, -10264054, -13106541
    .word -863378410, -499916597, -657220345, -839228378
    .word -9801917, 16605911, -7645611, -9032361
    .word -627629129, 1063297461, -489558131, -578353486
    .word 15923866, -10916918, -12348713, -3493803
    .word 1019625258, -699024052, -790703694, -223712620
    .word 12851201, -8410742, -581429, -16731318
    .word 822878636, -538550436, -37229633, -1071327429
    .word 6252732, -14652921, -8624188, -11158079
    .word 400370329, -938245044, -552217653, -714465895
    .word 1517525, -7385769, 4192119, 2138180
    .word 97169043, -472920120, 268426676, 136910367
    .word -16624902, 7523201, 8080873, 6340374
    .word -1064513478, 481720065, 517428507, 405982157
    .word 14570591, -7339533, -6287738, -3013703
    .word 932973350, -469959570, -402611808, -192971210
    .word -15667338, -3482, 639805, -8019014
    .word -1003199446, -222957, 40967522, -513467597
    .word 13837516, 13598765, 9299598, 16081976
    .word 886033631, 870746103, 595465009, 1029749241
    .word 5531725, -2154240, -5659538, -29420
    .word 354203340, -137938709, -362387368, -1883800
    .word 5078337, 9551117, 14875827, -5345588
    .word 325172334, 611570088, 952517996, -342284753
    .word -8748357, -10331950, -14847483, 1697837
    .word -560168351, -661567811, -950703094, 108714648
    .word 1612194, 7071620, -8237325, 1313401
    .word 103230819, 452804763, -527446326, 84098725
    .word 7794690, 12490397, -11829523, 16380698
    .word 499103848, 799775900, -757459303, 1048876788
    .word -10868558, 6389413, -15158226, -11738179
    .word -695927500, 409122186, -970600361, -751610431
    .word 8515645, 11655791, 15618988, 950989
    .word 545267508, 746335023, 1000103534, 60893027
    .word 11625558, -102530, -4816267, 9563196
    .word 744399166, -6565125, -308391661, 612343522
    .word 4613772, 16230809, 963485, -12843021
    .word 295425650, 1039279206, 61693162, -822354860
    .word 12995016, -10920386, -10979461, -10671501
    .word 832087292, -699246112, -703028759, -683309691
    .word -5691357, -12146165, 4616144, 10458926
    .word -364424779, -777734290, 295577532, 669698245
    .word 9354257, 15660784, 3480869, 7960707
    .word 598964893, 1002779785, 222884440, 509734126
    .word 2530073, 3995522, 14230745, 8006277
    .word 162003771, 255838321, 911212581, 512652031
    .word -4321421, -7640916, -6360167, -3777245
    .word -276706046, -489257505, -407249528, -241861769
    .word -8269294, -4245398, -1681603, 991331
    .word -529493342, -271838197, -107675165, 63476176
    .word -4109045, 9470090, 11704557, -11565021
    .word -263107343, 606381827, 749457572, -740522905
    .word 13684730, -12920596, -16334909, -10923625
    .word 876250551, -827322085, -1045944860, -699453509
    .word -4865265, -4087673, 11476272, -11950386
    .word -311529065, -261738866, 734840195, -765198313
    .word 12187981, 3746953, -12921897, -5067404
    .word 780411821, 239922134, -827405390, -324472280
    .word 11508228, 4908944, -12654997, -2598268
    .word 736886378, 314325886, -810315446, -166370383
    .word -14128643, 12838952, 2576042, 1164243
    .word -904674861, 822094317, 164947224, 74547950
    .word -6966236, 3648628, -7058566, -11113330
    .word -446056892, 233626260, -451968898, -711600560
    .word 11778548, -1283283, -460633, -13633951
    .word 754195309, -82170232, -29494913, -872999107
    .word -12389077, 15885676, 1956513, 6786808
    .word -793288252, 1017179904, 125277999, 434567890
    .word -9707572, -9773937, -6007462, -3117941
    .word -621588099, -625837534, -384665381, -199645701
    .word -8861992, 7533309, -1867177, 10085644
    .word -567444544, 482367293, -119557702, 645796527
    .word 12177316, -12930992, -16601476, 1562082
    .word 779728928, -827987754, -1063013482, 100022084
    .word 7244859, -1243443, 15142677, -690470
    .word 463897475, -79619226, 969604739, -44211666
    .word -3851879, -6537567, 4797572, -3845312
    .word -246640679, -418608674, 307194596, -246220185
    .word 12222564, -3021718, -14050133, -12124206
    .word 782626214, -193484421, -899647766, -776328227
    .word -8308927, -11458888, -2185626, -7193404
    .word -532031093, -733727075, -139948394, -460602746
    .word -8008960, -8506415, 14098959, 2439848
    .word -512823827, -544676499, 902774157, 156226550
    .word -8889741, -8124516, 7486867, 12252838
    .word -569221347, -520223024, 479393553, 784564697
    .word 2858163, -5819023, 10098393, 12868761
    .word 183011788, -372599394, 646612862, 824003025
    .word 15370336, 14989692, -6435925, -7907043
    .word 984182032, 959808916, -412100409, -506297953
    .word 304118, 1236190, -2569613, 823325
    .word 19473060, 79154807, -164535567, 52718540
    .word -9146026, 8270275, 260568, -6442281
    .word -585631599, 529556157, 16684498, -412507391
    .word -3695491, -12734807, 12124324, -14289776
    .word -236626957, -815425781, 776335783, -914992410
    .word -14988069, 11945701, 4825458, 16555098
    .word -959704993, 764898327, 308980172, 1060043840
    .word 11101398, -10626324, -11459296, -13861496
    .word 710836539, -680416951, -733753200, -887569101
    .word 1826293, -8217611, 12755214, -14881958
    .word 116939848, -526184014, 816732467, -952910572
    .word -279779, 9230582, -10476677, -16735752
    .word -17914603, 591045827, -670834864, -1071611344
    .word -9171810, -12805325, -6452874, 7333755
    .word -587282582, -819941137, -413185675, 469589598
    .word -12087618, -8828939, 7287199, 5674914
    .word -773985452, -565328118, 466608558, 363371913
    .word 10630913, 13399684, -12209579, -7946194
    .word 680710790, 857998695, -781794768, -508804841
    .word -10542453, -3840574, -4424972, 13399262
    .word -675046584, -245916805, -283336547, 857971674
    .word 8923153, 232187, -11909079, 1217194
    .word 571360760, 14867227, -762553374, 77938470
    .word 4234185, -428633, -4064373, -1049870
    .word 271120215, -27445913, -260246938, -67224502
    .word 13179805, -5817611, -7363514, -2892658
    .word 843919565, -372508982, -471495104, -185220546
    .word -1991810, -3681885, 1466741, -8687937
    .word -127538111, -235755748, 93917279, -556299582
    .word 4340882, -6077295, 2017786, -13150169
    .word 277952159, -389136877, 129201387, -842021934
    .word -16753300, 10792701, 5882731, -15755717
    .word -1072734964, 691070280, 376678698, -1008858465
    .word -7737795, -11396079, 9996655, 10989154
    .word -495460789, -729705336, 640098449, 703649414
    .word 5451882, -15502383, -7803773, -13816929
    .word 349090892, -992637169, -499685444, -884715420
    .word 2604505, -13052233, -6951213, -6537939
    .word 166769746, -835750969, -445094950, -418632494
    .word -9793727, 7337769, 14991563, -2377966
    .word -627104713, 469846619, 959928719, -152264167
    .word 3914684, 4137985, 13144610, -16562745
    .word 250662162, 264960407, 841665985, -1060533487
    .word -9474757, -12917857, -589285, -14016404
    .word -606680661, -827146704, -37732663, -897488056
    .word 3686954, 6318659, 11461982, -4296832
    .word 236080323, 404591718, 733925188, -275131581
    .word -8104054, -4382957, 988453, -15119161
    .word -518912816, -280646274, 63291894, -968098980
    .word 4209803, 8424325, 6397875, -5463105
    .word 269559005, 539420173, 409664019, -349809515
    .word -6293486, 4129791, 7830889, -5902246
    .word -402979859, 264435735, 501421716, -377928268
    .word -16460002, 8835100, -9681031, -4354319
    .word -1053954723, 565722615, -619888646, -278812547
    .word 12659089, -4587688, -8271101, -9759892
    .word 810577462, -293755459, -529609046, -624938215
    .word -9657314, 2451064, -4227620, -4871192
    .word -618370016, 156944724, -270699850, -311908578
    .word -3875105, -9320376, -15885663, -13257044
    .word -248127869, -596795450, -1017179071, -848865276
    .word -6005586, -5986190, 3260205, -4988286
    .word -384545259, -383303308, 208755045, -319406255
    .word -10522988, -2976922, -8526977, -3197302
    .word -673800216, -190616077, -545993110, -204727286
    .word 7694833, 816333, -9325310, -9450385
    .word 492709878, 52270833, -597111380, -605120091
    .word -7918399, -11652473, -10430294, -2787391
    .word -507025092, -746122567, -667864902, -178480167
    .word -5489875, -16458048, 5239763, 7128498
    .word -351523632, -1053829606, 335508645, 456446733
    .word -10424339, -1541065, -16548644, -10206821
    .word -667483596, -98676339, -1059630582, -653555643
    .word -3983588, 8676987, 4856490, -14729074
    .word -255074172, 555598440, 310967190, -943121216
    .word -2192338, 7216252, -8903300, 6474118
    .word -140378172, 462065732, -570089547, 414545955
    .word -2414503, 14278692, -11543308, -7266617
    .word -154603677, 914282688, -739132595, -465290667
    .word -16083485, -14684018, 12086541, -1770453
    .word -1029845864, -940236224, 773916490, -113364342
    .word -4932339, -10911154, 5297196, 7507523
    .word -315823897, -698654975, 339186152, 480716182
    .word -13464684, 3252014, -7750122, 317793
    .word -862160727, 208230565, -496250103, 20348687
    .word 7054995, 14302661, 8392121, -9009638
    .word 451740243, 915817453, 537358110, -576898504
    .word 4476561, 13077084, 5765705, -9278272
    .word 286639856, 837342210, 369185375, -594099478
    .word 2692051, 1587057, -11435582, -9607998
    .word 172375427, 101621265, -732234763, -615212250
    .word -15240698, 8019772, 16074529, -1585562
    .word -975881147, 513516133, 1029272400, -101525538
    .word -13679621, -1165619, -12025335, 14276175
    .word -875923415, -74636057, -769997392, 914121521
    .word -6139687, 9167030, -6273529, -12492054
    .word -393131915, 586976512, -401701988, -799882000
    .word -242917, -15342309, -8802883, 13788013
    .word -15554282, -982387428, -563659720, 882863892
    .word -4804125, -14185372, -3561958, 14384514
    .word -307614193, -908307290, -228076671, 921058604
    .word -12475334, 13309390, -16712099, -909892
    .word -798811397, 852217056, -1070096812, -58261534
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
    .word 4194304, 4194304, 4194304, 4194304
    .word 268550185, 268550185, 268550185, 268550185
    .word 64, 64, 64, 64
    .word 33554431, 33554431, 33554431, 33554431
    .word 14335, 14335, 14335, 14335
.Lwntt_f1_1024:
    .word 1, -8665637, 6041499, 4479474
    .word 64, -554837804, 386821192, 286808865
    .word 1467624, 4844457, -11114544, -10863194
    .word 93968081, 310177761, -711634838, -695541563
    .word 8716133, 11598108, -13668282, -362688
    .word 558070929, 742596161, -875143924, -23221953
    .word 14222774, -4652302, -2707529, -8273922
    .word 910646579, -297874585, -173355916, -529757329
    .word 5101026, -5443964, -5089118, -15623060
    .word 326605195, -348562608, -325842757, -1000303186
    .word 3751145, -5094875, -1675090, 3921991
    .word 240175887, -326211363, -107251580, 251114704
    .word -1092100, 1317986, -13796351, -9167368
    .word -69924273, 84387156, -883343843, -586962312
    .word -11555061, -16588920, -1141997, -8323149
    .word -739839976, -1062144645, -73119046, -532909203
    .word -8080118, -10275138, 9982059, 16559327
    .word -517348572, -657889893, 639124821, 1060249884
    .word -4243924, -9039748, -2530620, 13303721
    .word -271727222, -578791141, -162028901, 851802048
    .word 11916615, 1950083, -3085779, -4138191
    .word 762989321, 124858654, -197574263, -264957418
    .word -4466823, 12135782, -11721671, -1823812
    .word -285998855, 777022004, -750507573, -116773856
    .word -3439320, 752155, 11932469, -2821603
    .word -220210558, 48158494, 764004411, -180659773
    .word -11677665, 9057256, -13583245, 9334930
    .word -747689985, 579912132, -869699230, 597690863
    .word -2032609, 1496607, -3066378, 10344633
    .word -130142575, 95823785, -196332068, 662339474
    .word -15983739, 16019529, -13890800, 6134651
    .word -1023396508, 1025688047, -889391162, 392785468
    .word -7423851, 9894909, 4459728, -8439068
    .word -475329533, 633544837, 285544581, -540331190
    .word 11530232, 15967738, -11922890, 6424855
    .word 738250241, 1022372006, -763391093, 411366462
    .word -7010836, 2040127, -14887199, 9764522
    .word -448885275, 130623933, -953187953, 625196502
    .word -7916489, 14889058, 13602952, 3130635
    .word -506871840, 953306980, 870961017, 200446274
    .word -5490948, -2037793, 13968932, 4253404
    .word -351570869, -130474493, 894393748, 272334202
    .word -1501459, -10544536, -9653003, 15558747
    .word -96134446, -675138734, -618056236, 996185395
    .word 7109484, -13346664, -10843139, -9391345
    .word 455201445, -854551574, -694257494, -601302966
    .word -6509908, 1803022, -15368534, 4146900
    .word -416812181, 115442727, -984006560, 265515032
    .word 652440, 12406913, 16327926, 4584271
    .word 41774007, 794381805, 1045433890, 293518740
    .word 373307, -595909, -2875378, 10384389
    .word 23901859, -38154476, -184102844, 664884946
    .word -3171927, -12320941, 7702571, -6774385
    .word -203090091, -788877245, 493175236, -433745943
    .word 1571667, -2678477, -10391964, 7402373
    .word 100629679, -171495794, -665369953, 473954353
    .word -3341676, 2860043, -8705308, -5467324
    .word -213958671, 183120984, -557377833, -350058287
    .word 9705807, -8311524, 8341145, -10812381
    .word 621437136, -532164886, 534061440, -692288141
    .word -3903332, 5778954, -1254162, 14379993
    .word -249920018, 370011131, -80300674, 920712896
    .word -8695665, 13716809, 8732175, -12388678
    .word -556760417, 878250979, 559098056, -793214266
    .word 6718443, 16471446, 12698888, -2277857
    .word 430164125, 1054623096, 813076191, -145845155
    .word -3066725, -1288058, 642219, 4486513
    .word -196354286, -82470945, 41119583, 287259554
    .word 13485224, 2112922, -7788238, -10607734
    .word 863423204, 135284804, -498660268, -679185135
    .word -1429693, -8170904, -8269688, 7660086
    .word -91539459, -523161359, -529486237, 490455034
    .word 16708888, 10848993, -6620989, -11357281
    .word 1069825879, 694632310, -423924403, -727176646
    .word -7318080, -12965499, 13922413, 2595164
    .word -468557295, -830146588, 891415259, 166161483
    .word -13520677, -6572881, 5583633, 12175307
    .word -865693166, -420844175, 357505244, 779552686
    .word -9553532, 16473620, -10401533, -15777055
    .word -611687371, 1054762292, -665982631, -1010163078
    .word 8681621, 3017303, 901279, -9662303
    .word 555861217, 193189926, 57706509, -618651690
    .word 9129756, 831259, -15654390, -8926860
    .word 584554115, 53223314, -1002309163, -571563221
    .word 15048923, -11829662, 6735058, -8990985
    .word 963542713, -757421951, 431227940, -575668975
    .word 6694452, -1292590, -2144484, -6867803
    .word 428628045, -82761117, -137305635, -439727251
    .word 4267741, -8219840, 5896173, -16720020
    .word 273252162, -526294602, 377516353, -1070538632
    .word -6296881, 548606, -13563145, 3754951
    .word -403172626, 35125790, -868412280, 240419575
    .word -16593946, -16236438, 14430759, -16511355
    .word -1062466447, -1039576156, 923963308, -1057178364
    .word -7732022, 11851599, 455869, -9108796
    .word -495060906, 758826519, 29188086, -583212102
    .word -12957524, -1932842, -13569700, -9918832
    .word -829635970, -123754758, -868831979, -635076563
    .word -7765334, 1936464, -13376819, -9455131
    .word -497193785, 123986665, -856482319, -605387015
    .word -986786, 14462338, -15010755, 693163
    .word -63181296, 925985228, -961098917, 44381392
    .word -2968101, -5859889, -2383610, -2027395
    .word -190039652, -375193185, -152616240, -129808736
    .word -2624052, 3158325, -11125540, -10934319
    .word -168011105, 202219191, -712338883, -700095508
    .word -14214811, -7835600, 14664968, -8337824
    .word -910136729, -501692731, 938959091, -533848805
    .word 9635130, 10743505, 12291229, 11919401
    .word 616911875, 687878193, 786974864, 763167702
    .word 8355241, -8598259, -1239711, -7558193
    .word 534963969, -550523769, -79375414, -483931095
    .word -7866107, 14208373, -13514802, -3323010
    .word -503646014, 909724521, -865317006, -212763536
    .word 13967632, 108912, -7067461, 2116142
    .word 894310512, 6973347, -452510824, 135490972
    .word -5778674, -10237214, 234877, -11575301
    .word -369993203, -655461720, 15038553, -741135889
    .word -5263253, 6111905, -13994718, 3736064
    .word -336992161, 391329102, -896044757, 239210291
    .word 9158810, 14922040, -1270045, 2134376
    .word 586414366, 955418730, -81317620, 136658447
    .word -7606765, 4777004, 8827598, -15916691
    .word -487041032, 305858924, 565207738, -1019103602
    .word -16049813, -7217317, -5661232, -12814497
    .word -1027627051, -462105707, -362473703, -820478330
    .word -14791600, -9611238, -7123928, 8165488
    .word -947067002, -615382133, -456126257, 522814587
    .word -14776120, 6716002, 5490156, -10497588
    .word -946075859, 430007834, 351520159, -672132778
    .word -2602269, 3253470, 13046646, -2694350
    .word -166616397, 208311074, 835342216, -172512100
    .word -8673660, 1826069, -1026838, -15908391
    .word -555351495, 116918365, -65745720, -1018572175
    .word 2671152, -5220632, 11545492, -6590508
    .word 171026793, -334263251, 739227298, -421972786
    .word 13165294, 8480409, -15853392, 6080159
    .word 842938933, 542978145, -1015050734, 389296490
    .word -10558110, -7416544, 13788486, 10925269
    .word -676007842, -474861685, 882840268, 699516061
    .word -12057222, 2627760, -3927395, 8219036
    .word -771992016, 168248519, -251460708, 526243124
    .word -15064201, -10871208, -6409836, -6614907
    .word -964520923, -696054678, -410404836, -423534989
    .word 9270969, 10672623, -3363395, -15194318
    .word 593595610, 683339806, -215349281, -972851970
    .word -15162625, 4658267, -2527699, -9788818
    .word -970822751, 298256508, -161841877, -626752111
    .word -16495925, 5855807, -9288491, -7400228
    .word -1056190422, 374931825, -594717497, -473817014
    .word -3235951, 9677870, -8830801, 751686
    .word -207189379, 619648404, -565412818, 48128465
    .word -15775612, 14623611, 475140, -8456460
    .word -1010070687, 936311111, 30421957, -541444754
    .word -4906982, -10199066, -5289367, 5522064
    .word -314181071, -653019204, -338664171, 353563144
    .word -9083316, 14610364, -13583552, -13522271
    .word -581580685, 935462941, -869718886, -865795226
    .word -12067467, 1442066, 15934412, -1139398
    .word -772647976, 92331670, 1020238230, -72952639
    .word 8631472, -2989613, -6535871, 765777
    .word 552650309, -191417008, -418474523, 49030675
    .word -3773402, -12920263, -1719280, 11133572
    .word -241600944, -827250247, -110080948, 712853150
    .word 4239210, 7014420, -1553313, 716953
    .word 271425397, 449114749, -99454521, 45904603
    .word 12503928, 2085676, 7414681, -2493412
    .word 800593419, 133540315, 474742402, -159646572
    .word 3234686, -15258784, 13476682, 990097
    .word 207108384, -976979558, 862876283, 63393291
    .word 3936587, -5023965, 6122377, -1042900
    .word 252049248, -321671183, 391999597, -66774127
    .word 13690650, -4385165, -11023955, -16283102
    .word 876576088, -280770510, -705834664, -1042563928
    .word -5233802, 1034691, -16022254, 15523337
    .word -335106491, 66248526, -1025862521, 993918186
    .word -1031799, 9452509, 15641331, 9193165
    .word -66063359, 605219135, 1001473030, 588614026
    .word 8863877, 8307864, 12498610, 1849964
    .word 567530586, 531930545, 800252921, 118448299
    .word 10135925, -10867274, 13252855, 14253483
    .word 648976453, -695802794, 848545232, 912612795
    .word -10569337, 15408755, 3955347, -3523926
    .word -676726677, 986581804, 253250401, -225627656
    .word 12655854, 15946355, 9897253, -16034715
    .word 810320838, 1021002909, 633694917, -1026660366
    .word -1086346, 13366927, 1448403, 6931532
    .word -69555859, 855848961, 92737411, 443807650
    .word 14589088, -13403949, 6736806, 3599383
    .word 934100695, -858219381, 431339859, 230458968
    .word 2104149, 13985361, 14214896, 9138589
    .word 134723092, 895445653, 910142172, 585119669
    .word -4239008, -13388050, 14492619, -1445824
    .word -271412464, -857201410, 927924040, -92572284
    .word 15635344, 3831825, -5366070, -11765471
    .word 1001089698, 245341614, -343575261, -753311971
    .word 13339136, 10269810, 9358405, -7172879
    .word 854069576, 657548756, 599193905, -459260460
    .word -15384581, 4381677, -16401683, 6715506
    .word -985034007, 280547182, -1050156356, 429976077
    .word 10513692, 11527638, -10774971, 13194100
    .word 673163875, 738084154, -689892877, 844783305
    .word -8457139, 9543566, 13055044, 5296614
    .word -541488229, 611049274, 835879918, 339128177
    .word 15208278, -11540113, 14863915, -16296166
    .word 973745792, -738882895, 951697141, -1043400382
    .word 4820591, -5260004, -8401325, -6121212
    .word 308649684, -336784136, -537914606, -391925005
    .word 1144992, 14775412, -9282757, 10260968
    .word 73310808, 946030528, -594350364, 656982626
    .word -8200886, 3267484, -12039132, 7667808
    .word -525081027, 209208353, -770833761, 490949454
    .word 13153489, 9029344, 4037232, -14917539
    .word 842183090, 578125000, 258493281, -955130543
    .word 4370719, -10366044, 12120942, -6400489
    .word 279845571, -663710364, 776071839, -409806372
    .word -4989691, -2361226, -11265052, -3381540
    .word -319476710, -151183052, -721271467, -216511057
    .word -13185689, 4415113, -7742432, -1728161
    .word -844244771, 282688001, -495727431, -110649575
    .word -3866846, 13841791, 3360868, 11575676
    .word -247583916, 886253246, 215187484, 741159900
    .word 9038787, 12263721, -16747479, 9981384
    .word 578729611, 785213600, -1072296759, 639081602
    .word -3652673, 9636085, -14075968, 13026090
    .word -233870985, 616973021, -901246979, 834026070
    .word -3315345, 1252087, -10675210, 16581518
    .word -212272766, 80167817, -683505445, 1061670715
    .word 15521607, -1903148, -11370594, 13913718
    .word 993807419, -121853530, -728029042, 890858541
    .word -14289080, 12977517, -15546694, -10170187
    .word -914891977, 830916069, -995413673, -651170159
    .word 15983524, 2387091, -10507799, 3441252
    .word 1023382742, 152839119, -672786561, 220334258
    .word -6254436, -11710157, 3820345, -3781012
    .word -400454985, -749770362, 244606580, -242088192
    .word -7253395, 5946317, -925016, 4472871
    .word -464415686, 380726941, -59226326, 286386093
    .word 1263253, -7998107, -6715812, -8496433
    .word 80882746, -512097624, -429995669, -544004119
    .word -15520997, 15199904, 7274314, 1817565
    .word -993768362, 973209627, 465755074, 116373877
    .word 3957101, -9387283, 10774448, -8979044
    .word 253362705, -601042887, 689859391, -574904425
    .word 1522280, -4501678, -9200165, 10099747
    .word 97467560, -288230529, -589062217, 646660072
    .word -4738547, -8825915, -11948282, -12296858
    .word -303396624, -565099980, -765016876, -787335274
    .word -349766, -6294754, 15792057, -9151923
    .word -22394591, -403036440, 1011123616, -585973409
    .word 6208601, -14186719, -8886178, -13976041
    .word 397520291, -908338073, -568958460, -894848918
    .word -13398160, -16190772, -4484077, 7284154
    .word -857848727, -1036652283, -287103583, 466385103
    .word -9123941, -14284720, -3050581, -3587199
    .word -584181796, -914612817, -195320628, -229678859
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
.Lwntt_i1_1024:
    .word 1, 3587199, 3050581, 14284720
    .word 64, 229678859, 195320628, 914612817
    .word 9123941, -7284154, 4484077, 16190772
    .word 584181796, -466385103, 287103583, 1036652283
    .word 13398160, 13976041, 8886178, 14186719
    .word 857848727, 894848918, 568958460, 908338073
    .word -6208601, 9151923, -15792057, 6294754
    .word -397520291, 585973409, -1011123616, 403036440
    .word 349766, 12296858, 11948282, 8825915
    .word 22394591, 787335274, 765016876, 565099980
    .word 4738547, -10099747, 9200165, 4501678
    .word 303396624, -646660072, 589062217, 288230529
    .word -1522280, 8979044, -10774448, 9387283
    .word -97467560, 574904425, -689859391, 601042887
    .word -3957101, -1817565, -7274314, -15199904
    .word -253362705, -116373877, -465755074, -973209627
    .word 15520997, 8496433, 6715812, 7998107
    .word 993768362, 544004119, 429995669, 512097624
    .word -1263253, -4472871, 925016, -5946317
    .word -80882746, -286386093, 59226326, -380726941
    .word 7253395, 3781012, -3820345, 11710157
    .word 464415686, 242088192, -244606580, 749770362
    .word 6254436, -3441252, 10507799, -2387091
    .word 400454985, -220334258, 672786561, -152839119
    .word -15983524, 10170187, 15546694, -12977517
    .word -1023382742, 651170159, 995413673, -830916069
    .word 14289080, -13913718, 11370594, 1903148
    .word 914891977, -890858541, 728029042, 121853530
    .word -15521607, -16581518, 10675210, -1252087
    .word -993807419, -1061670715, 683505445, -80167817
    .word 3315345, -13026090, 14075968, -9636085
    .word 212272766, -834026070, 901246979, -616973021
    .word 3652673, -9981384, 16747479, -12263721
    .word 233870985, -639081602, 1072296759, -785213600
    .word -9038787, -11575676, -3360868, -13841791
    .word -578729611, -741159900, -215187484, -886253246
    .word 3866846, 1728161, 7742432, -4415113
    .word 247583916, 110649575, 495727431, -282688001
    .word 13185689, 3381540, 11265052, 2361226
    .word 844244771, 216511057, 721271467, 151183052
    .word 4989691, 6400489, -12120942, 10366044
    .word 319476710, 409806372, -776071839, 663710364
    .word -4370719, 14917539, -4037232, -9029344
    .word -279845571, 955130543, -258493281, -578125000
    .word -13153489, -7667808, 12039132, -3267484
    .word -842183090, -490949454, 770833761, -209208353
    .word 8200886, -10260968, 9282757, -14775412
    .word 525081027, -656982626, 594350364, -946030528
    .word -1144992, 6121212, 8401325, 5260004
    .word -73310808, 391925005, 537914606, 336784136
    .word -4820591, 16296166, -14863915, 11540113
    .word -308649684, 1043400382, -951697141, 738882895
    .word -15208278, -5296614, -13055044, -9543566
    .word -973745792, -339128177, -835879918, -611049274
    .word 8457139, -13194100, 10774971, -11527638
    .word 541488229, -844783305, 689892877, -738084154
    .word -10513692, -6715506, 16401683, -4381677
    .word -673163875, -429976077, 1050156356, -280547182
    .word 15384581, 7172879, -9358405, -10269810
    .word 985034007, 459260460, -599193905, -657548756
    .word -13339136, 11765471, 5366070, -3831825
    .word -854069576, 753311971, 343575261, -245341614
    .word -15635344, 1445824, -14492619, 13388050
    .word -1001089698, 92572284, -927924040, 857201410
    .word 4239008, -9138589, -14214896, -13985361
    .word 271412464, -585119669, -910142172, -895445653
    .word -2104149, -3599383, -6736806, 13403949
    .word -134723092, -230458968, -431339859, 858219381
    .word -14589088, -6931532, -1448403, -13366927
    .word -934100695, -443807650, -92737411, -855848961
    .word 1086346, 16034715, -9897253, -15946355
    .word 69555859, 1026660366, -633694917, -1021002909
    .word -12655854, 3523926, -3955347, -15408755
    .word -810320838, 225627656, -253250401, -986581804
    .word 10569337, -14253483, -13252855, 10867274
    .word 676726677, -912612795, -848545232, 695802794
    .word -10135925, -1849964, -12498610, -8307864
    .word -648976453, -118448299, -800252921, -531930545
    .word -8863877, -9193165, -15641331, -9452509
    .word -567530586, -588614026, -1001473030, -605219135
    .word 1031799, -15523337, 16022254, -1034691
    .word 66063359, -993918186, 1025862521, -66248526
    .word 5233802, 16283102, 11023955, 4385165
    .word 335106491, 1042563928, 705834664, 280770510
    .word -13690650, 1042900, -6122377, 5023965
    .word -876576088, 66774127, -391999597, 321671183
    .word -3936587, -990097, -13476682, 15258784
    .word -252049248, -63393291, -862876283, 976979558
    .word -3234686, 2493412, -7414681, -2085676
    .word -207108384, 159646572, -474742402, -133540315
    .word -12503928, -716953, 1553313, -7014420
    .word -800593419, -45904603, 99454521, -449114749
    .word -4239210, -11133572, 1719280, 12920263
    .word -271425397, -712853150, 110080948, 827250247
    .word 3773402, -765777, 6535871, 2989613
    .word 241600944, -49030675, 418474523, 191417008
    .word -8631472, 1139398, -15934412, -1442066
    .word -552650309, 72952639, -1020238230, -92331670
    .word 12067467, 13522271, 13583552, -14610364
    .word 772647976, 865795226, 869718886, -935462941
    .word 9083316, -5522064, 5289367, 10199066
    .word 581580685, -353563144, 338664171, 653019204
    .word 4906982, 8456460, -475140, -14623611
    .word 314181071, 541444754, -30421957, -936311111
    .word 15775612, -751686, 8830801, -9677870
    .word 1010070687, -48128465, 565412818, -619648404
    .word 3235951, 7400228, 9288491, -5855807
    .word 207189379, 473817014, 594717497, -374931825
    .word 16495925, 9788818, 2527699, -4658267
    .word 1056190422, 626752111, 161841877, -298256508
    .word 15162625, 15194318, 3363395, -10672623
    .word 970822751, 972851970, 215349281, -683339806
    .word -9270969, 6614907, 6409836, 10871208
    .word -593595610, 423534989, 410404836, 696054678
    .word 15064201, -8219036, 3927395, -2627760
    .word 964520923, -526243124, 251460708, -168248519
    .word 12057222, -10925269, -13788486, 7416544
    .word 771992016, -699516061, -882840268, 474861685
    .word 10558110, -6080159, 15853392, -8480409
    .word 676007842, -389296490, 1015050734, -542978145
    .word -13165294, 6590508, -11545492, 5220632
    .word -842938933, 421972786, -739227298, 334263251
    .word -2671152, 15908391, 1026838, -1826069
    .word -171026793, 1018572175, 65745720, -116918365
    .word 8673660, 2694350, -13046646, -3253470
    .word 555351495, 172512100, -835342216, -208311074
    .word 2602269, 10497588, -5490156, -6716002
    .word 166616397, 672132778, -351520159, -430007834
    .word 14776120, -8165488, 7123928, 9611238
    .word 946075859, -522814587, 456126257, 615382133
    .word 14791600, 12814497, 5661232, 7217317
    .word 947067002, 820478330, 362473703, 462105707
    .word 16049813, 15916691, -8827598, -4777004
    .word 1027627051, 1019103602, -565207738, -305858924
    .word 7606765, -2134376, 1270045, -14922040
    .word 487041032, -136658447, 81317620, -955418730
    .word -9158810, -3736064, 13994718, -6111905
    .word -586414366, -239210291, 896044757, -391329102
    .word 5263253, 11575301, -234877, 10237214
    .word 336992161, 741135889, -15038553, 655461720
    .word 5778674, -2116142, 7067461, -108912
    .word 369993203, -135490972, 452510824, -6973347
    .word -13967632, 3323010, 13514802, -14208373
    .word -894310512, 212763536, 865317006, -909724521
    .word 7866107, 7558193, 1239711, 8598259
    .word 503646014, 483931095, 79375414, 550523769
    .word -8355241, -11919401, -12291229, -10743505
    .word -534963969, -763167702, -786974864, -687878193
    .word -9635130, 8337824, -14664968, 7835600
    .word -616911875, 533848805, -938959091, 501692731
    .word 14214811, 10934319, 11125540, -3158325
    .word 910136729, 700095508, 712338883, -202219191
    .word 2624052, 2027395, 2383610, 5859889
    .word 168011105, 129808736, 152616240, 375193185
    .word 2968101, -693163, 15010755, -14462338
    .word 190039652, -44381392, 961098917, -925985228
    .word 986786, 9455131, 13376819, -1936464
    .word 63181296, 605387015, 856482319, -123986665
    .word 7765334, 9918832, 13569700, 1932842
    .word 497193785, 635076563, 868831979, 123754758
    .word 12957524, 9108796, -455869, -11851599
    .word 829635970, 583212102, -29188086, -758826519
    .word 7732022, 16511355, -14430759, 16236438
    .word 495060906, 1057178364, -923963308, 1039576156
    .word 16593946, -3754951, 13563145, -548606
    .word 1062466447, -240419575, 868412280, -35125790
    .word 6296881, 16720020, -5896173, 8219840
    .word 403172626, 1070538632, -377516353, 526294602
    .word -4267741, 6867803, 2144484, 1292590
    .word -273252162, 439727251, 137305635, 82761117
    .word -6694452, 8990985, -6735058, 11829662
    .word -428628045, 575668975, -431227940, 757421951
    .word -15048923, 8926860, 15654390, -831259
    .word -963542713, 571563221, 1002309163, -53223314
    .word -9129756, 9662303, -901279, -3017303
    .word -584554115, 618651690, -57706509, -193189926
    .word -8681621, 15777055, 10401533, -16473620
    .word -555861217, 1010163078, 665982631, -1054762292
    .word 9553532, -12175307, -5583633, 6572881
    .word 611687371, -779552686, -357505244, 420844175
    .word 13520677, -2595164, -13922413, 12965499
    .word 865693166, -166161483, -891415259, 830146588
    .word 7318080, 11357281, 6620989, -10848993
    .word 468557295, 727176646, 423924403, -694632310
    .word -16708888, -7660086, 8269688, 8170904
    .word -1069825879, -490455034, 529486237, 523161359
    .word 1429693, 10607734, 7788238, -2112922
    .word 91539459, 679185135, 498660268, -135284804
    .word -13485224, -4486513, -642219, 1288058
    .word -863423204, -287259554, -41119583, 82470945
    .word 3066725, 2277857, -12698888, -16471446
    .word 196354286, 145845155, -813076191, -1054623096
    .word -6718443, 12388678, -8732175, -13716809
    .word -430164125, 793214266, -559098056, -878250979
    .word 8695665, -14379993, 1254162, -5778954
    .word 556760417, -920712896, 80300674, -370011131
    .word 3903332, 10812381, -8341145, 8311524
    .word 249920018, 692288141, -534061440, 532164886
    .word -9705807, 5467324, 8705308, -2860043
    .word -621437136, 350058287, 557377833, -183120984
    .word 3341676, -7402373, 10391964, 2678477
    .word 213958671, -473954353, 665369953, 171495794
    .word -1571667, 6774385, -7702571, 12320941
    .word -100629679, 433745943, -493175236, 788877245
    .word 3171927, -10384389, 2875378, 595909
    .word 203090091, -664884946, 184102844, 38154476
    .word -373307, -4584271, -16327926, -12406913
    .word -23901859, -293518740, -1045433890, -794381805
    .word -652440, -4146900, 15368534, -1803022
    .word -41774007, -265515032, 984006560, -115442727
    .word 6509908, 9391345, 10843139, 13346664
    .word 416812181, 601302966, 694257494, 854551574
    .word -7109484, -15558747, 9653003, 10544536
    .word -455201445, -996185395, 618056236, 675138734
    .word 1501459, -4253404, -13968932, 2037793
    .word 96134446, -272334202, -894393748, 130474493
    .word 5490948, -3130635, -13602952, -14889058
    .word 351570869, -200446274, -870961017, -953306980
    .word 7916489, -9764522, 14887199, -2040127
    .word 506871840, -625196502, 953187953, -130623933
    .word 7010836, -6424855, 11922890, -15967738
    .word 448885275, -411366462, 763391093, -1022372006
    .word -11530232, 8439068, -4459728, -9894909
    .word -738250241, 540331190, -285544581, -633544837
    .word 7423851, -6134651, 13890800, -16019529
    .word 475329533, -392785468, 889391162, -1025688047
    .word 15983739, -10344633, 3066378, -1496607
    .word 1023396508, -662339474, 196332068, -95823785
    .word 2032609, -9334930, 13583245, -9057256
    .word 130142575, -597690863, 869699230, -579912132
    .word 11677665, 2821603, -11932469, -752155
    .word 747689985, 180659773, -764004411, -48158494
    .word 3439320, 1823812, 11721671, -12135782
    .word 220210558, 116773856, 750507573, -777022004
    .word 4466823, 4138191, 3085779, -1950083
    .word 285998855, 264957418, 197574263, -124858654
    .word -11916615, -13303721, 2530620, 9039748
    .word -762989321, -851802048, 162028901, 578791141
    .word 4243924, -16559327, -9982059, 10275138
    .word 271727222, -1060249884, -639124821, 657889893
    .word 8080118, 8323149, 1141997, 16588920
    .word 517348572, 532909203, 73119046, 1062144645
    .word 11555061, 9167368, 13796351, -1317986
    .word 739839976, 586962312, 883343843, -84387156
    .word 1092100, -3921991, 1675090, 5094875
    .word 69924273, -251114704, 107251580, 326211363
    .word -3751145, 15623060, 5089118, 5443964
    .word -240175887, 1000303186, 325842757, 348562608
    .word -5101026, 8273922, 2707529, 4652302
    .word -326605195, 529757329, 173355916, 297874585
    .word -14222774, 362688, 13668282, -11598108
    .word -910646579, 23221953, 875143924, -742596161
    .word -8716133, 10863194, 11114544, -4844457
    .word -558070929, 695541563, 711634838, -310177761
    .word -1467624, -4479474, -6041499, 8665637
    .word -93968081, -286808865, -386821192, 554837804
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
    .word 4194304, 4194304, 4194304, 4194304
    .word 268468220, 268468220, 268468220, 268468220
    .word 64, 64, 64, 64
    .word 33554431, 33554431, 33554431, 33554431
    .word 4095, 4095, 4095, 4095
.Lwntt_f2_1024:
    .word 1, -6976608, 8433925, -10199844
    .word 64, -446557410, 539837082, -652869693
    .word 14921815, -11273187, 7265307, 12744541
    .word 955112722, -721572029, 465036401, 815750179
    .word -6244019, 13393719, -6029602, -14638335
    .word -399665991, 857302642, -385941629, -936967788
    .word 7702823, 11228736, 4172010, 15871259
    .word 493040843, 718726818, 267041230, 1015884555
    .word 255445, -12829794, 2631507, -13529497
    .word 16350475, -821207037, 168437004, -865993494
    .word 15695768, 13272169, 15905123, 5875287
    .word 1004651760, 849522492, 1018052116, 376064263
    .word 13137862, -4166294, -2811894, -3774414
    .word 840925795, -266675361, -179983181, -241591980
    .word -12543141, 5506379, -7360355, 11032175
    .word -802859005, 352451269, -471120216, 706145378
    .word -3257440, -9159159, -9246517, 11403542
    .word -208501606, -586257723, -591849318, 729915767
    .word 5983912, 14106018, 5434709, 5462694
    .word 383017112, 902895342, 347863829, 349655088
    .word -5501183, -8730853, -5097997, 14400476
    .word -352118685, -558842793, -326311631, 921742954
    .word 8081092, 12655267, -4997495, -13714114
    .word 517253014, 810035945, -319878718, -877810424
    .word -14852863, 4930277, 740072, 3326502
    .word -950699256, 315576241, 47370389, 212922113
    .word 7047120, 5574210, -10154218, -7747674
    .word 451070729, 356792983, -649949272, -495911657
    .word 6173810, 5907490, -1513010, 3542466
    .word 395172067, 378125507, -96844459, 226745496
    .word -10588996, 15507517, 5212575, -9862538
    .word -677778460, 992602226, 333645518, -631279474
    .word -16179053, 2057959, -8456955, 8918191
    .word -1035585775, 131725452, -541311182, 570833889
    .word 8236665, -5779167, -562866, -3755637
    .word 527210901, -369911832, -36027821, -240390105
    .word 1754428, 11725464, 9042790, -14462194
    .word 112297097, 750521290, 578809198, -925693388
    .word -10813606, -4159862, 13996356, -7663743
    .word -692155255, -266263663, 895876117, -490539418
    .word 6519423, -4893698, -14220882, 5867358
    .word 417293999, -313234899, -910247535, 375556745
    .word 6156981, -10935978, 15439012, 13193050
    .word 394094880, -699988019, 988217371, 844458258
    .word -5541186, 4815805, -5210900, -438586
    .word -354679189, 308249139, -333538305, -28072930
    .word -15238786, -9675126, 7496015, -2666685
    .word -975401342, -619283642, 479803515, -170688671
    .word 15930566, 14871010, 9536185, -6940491
    .word 1019680666, 951860806, 610390332, -444245640
    .word -2686341, -5640242, 9856327, 855937
    .word -171946808, -361019547, 630881921, 54786654
    .word -13090077, 16651783, 11269975, -10025527
    .word -837867182, 1065844188, 721366436, -641712043
    .word 6160655, -10536302, 1168074, 14692623
    .word 394330044, -674405633, 74765860, 940442644
    .word -4043534, -11757375, 15009103, -13265404
    .word -258817762, -752563843, 960699836, -849089479
    .word -7334084, 14054438, -2039313, -2719264
    .word -469438667, 899593819, -130531962, -174054138
    .word -382160, 2332564, 4996916, -6420631
    .word -24461225, 149302317, 319841658, -410970539
    .word -3590847, -4079913, 15515989, 15083393
    .word -229842258, -261146302, 993144500, 965454977
    .word 13682589, -3589309, 2004823, 2912220
    .word 875792578, -229743814, 128324333, 186404829
    .word -4269300, 15003551, 3773314, 3784768
    .word -273268550, 960344465, 241521571, 242254717
    .word 10619470, -12174140, 14636455, -9861550
    .word 679729034, -779240059, 936847453, -631216234
    .word 2301665, 14292283, 12748610, -10476869
    .word 147324540, 914817757, 816010626, -670601457
    .word 9039793, -7427969, 9667267, 415599
    .word 578617367, -475448040, 618780604, 26601582
    .word 15916022, -7111663, 6563057, 13550768
    .word 1018749737, -455201985, 420086916, 867355004
    .word 11566352, -8905433, -6757468, 9863558
    .word 740336879, -570017277, -432530738, 631344762
    .word 12710337, 11659269, 5220545, 13030448
    .word 813560855, 746284293, 334155661, 834050460
    .word 878186, 1767830, 16014267, 9420287
    .word 56210764, 113154929, 1025038184, 602971955
    .word 4851793, 11342504, -10244525, -12987541
    .word 310552652, 726008858, -655729626, -831304077
    .word -10090928, -1282737, 3425390, -185053
    .word -645898218, -82105188, 219251718, -11844838
    .word -8277873, 5003878, 3322449, 305253
    .word -529848535, 320287280, 212662689, 19538576
    .word 10669588, -4201670, 5393742, 841727
    .word 682936978, -268939702, 345241621, 53877103
    .word -16736232, 12381297, 13597375, -10886837
    .word -1071249584, 792499725, 870338217, -696842611
    .word -4711250, -16161823, 5959590, 1561248
    .word -301556802, -1034482921, 381460314, 99932068
    .word 2271277, 14876684, 13660053, 4369397
    .word 145379470, 952223986, 874350098, 279675540
    .word -2269872, 13237817, -7264389, -9156318
    .word -145289539, 847323696, -464977642, -586075877
    .word -1540678, -16306488, 15718276, -643535
    .word -98615427, -1043742611, 1006092448, -41191267
    .word -14668060, 12742626, 926175, 139441
    .word -938870420, 815627604, 59282435, 8925313
    .word 375524, -5026936, -10561100, -11994651
    .word 24036469, -321763172, -675992899, -767751361
    .word -10529006, -4302665, -16258972, -7457892
    .word -673938632, -275404170, -1040701216, -477363346
    .word -13038700, -2287262, -15117992, 8853225
    .word -834578652, -146402635, -967669583, 566675557
    .word -14500877, -13597170, -10203649, -10951649
    .word -928169402, -870325095, -653113242, -700991085
    .word 5314697, -68182, 2408670, 10901830
    .word 340182124, -4364181, 154173695, 697802280
    .word 14378272, 14779195, -9784636, 7563931
    .word 920321725, 945983928, -626293137, 484150670
    .word 5433838, 9477265, -3926055, -15506034
    .word 347808079, 606618992, -251298189, -992507302
    .word 15531894, 3097612, -12537949, -16228734
    .word 994162544, 198271365, -802526677, -1038765748
    .word -1611540, -4126087, 3077907, 5792002
    .word -103151149, -264101799, 197010091, 370733372
    .word 1648639, -13754487, -3337194, 4446465
    .word 105525774, -880394612, -213606485, 284608494
    .word 2205546, -5259321, -4445871, 13931090
    .word 141172173, -336637627, -284570473, 891698583
    .word 16010558, -15200805, -7661948, -2216236
    .word 1024800779, -972970262, -490424524, -141856416
    .word 2799690, -4456860, -16193980, 1639527
    .word 179202030, -285273855, -1036541220, 104942535
    .word 12759331, 10560273, 10991503, 14143127
    .word 816696854, 675939964, 703542053, 905270608
    .word -15111271, -11108354, 3389855, 10140134
    .word -967239386, -711021429, 216977200, 649047786
    .word -2642327, 12169807, -13847628, 1981518
    .word -169129569, 778962713, -886356363, 126832631
    .word 7828558, 14533058, -15320011, 117744
    .word 501088865, 930229238, -980600377, 7536536
    .word -7281244, -12359663, -2568684, -9862656
    .word -466056494, -791114980, -164415841, -631287027
    .word 1852603, 13364919, -12687495, -7238455
    .word 118581064, 855459217, -812098789, -463317664
    .word -3540749, 9223369, 5346461, -5068809
    .word -226635595, 590367665, 342215268, -324443371
    .word -1838575, -14888914, -8251204, 16014128
    .word -117683162, -953006801, -528141511, 1025029287
    .word 6209026, 6798013, -13543671, -4255916
    .word 397426166, 435125935, -866900741, -272411869
    .word 10669950, -13458491, 5393925, -964731
    .word 682960149, -861448556, 345253335, -61750320
    .word -16643459, -8921620, -6838114, 6240836
    .word -1065311387, -571053372, -437692712, 399462255
    .word 16376788, 1115927, 4015571, 3437224
    .word 1048242360, 71428045, 257027912, 220009186
    .word 6015232, -13461998, 14162508, 12657528
    .word 385021836, -861673031, 906511143, 810180667
    .word -10449793, -1201105, 5931709, -8485030
    .word -668868381, -76880102, 379675712, -543108201
    .word 10320385, -9479501, 2714838, 12539128
    .word 660585258, -606762114, 173770839, 802602142
    .word 10640467, 14309363, -10469343, 9365390
    .word 681073006, 915911010, -670119734, 599458118
    .word -10946023, 8812379, 9017350, -10837404
    .word -700630977, 564061094, 577180839, -693678513
    .word -15460491, 1565140, -8464426, -6067139
    .word -989592194, 100181186, -541789384, -388344290
    .word 5915876, 4440030, 6327120, 6878570
    .word 378662276, 284196603, 404985105, 440282212
    .word 7091097, 13116059, -10410028, 1718428
    .word 453885600, 839530233, -666323110, 109992816
    .word 11790682, -15257697, 5033678, 11842438
    .word 754695751, -976611794, 322194713, 758008540
    .word 5695786, -12178729, -10281268, 3945523
    .word 364574797, -779533791, -658081465, 252544293
    .word 6665666, 14321065, 10784099, -1935714
    .word 426654693, 916660030, 690266576, -123900817
    .word 2578535, -5612576, 10108160, -8768848
    .word 165046382, -359248707, 647001200, -561274770
    .word -10089674, 6688788, 11211185, -8111032
    .word -645817952, 428134682, 717603417, -519169408
    .word 16140428, -6880743, -11674237, 11999255
    .word 1033113474, -440421301, -747242362, 768046053
    .word -2101717, 16353456, -6901341, -3596024
    .word -134526306, 1046748930, -441739734, -230173627
    .word 13657091, 2074701, 11445343, -3677892
    .word 874160507, 132797071, 732591358, -235413818
    .word 13663747, -561739, -15613995, 12042532
    .word 874586543, -35955684, -999417649, 770816119
    .word -9283470, -16340879, -3766220, -9094845
    .word -594214598, -1045943904, -241067500, -582141125
    .word -606391, -10992624, -10594080, -11673957
    .word -38813761, -703613805, -678103876, -747224440
    .word 4468561, 10873693, 12175781, 10965071
    .word 286022810, 696001292, 779345096, 701850198
    .word -6356706, 1372494, 14210459, 7737547
    .word -406878840, 87850337, 909580382, 495263450
    .word -11074316, 2892037, -6154425, -6045123
    .word -708842732, 185112959, -393931276, -386935094
    .word 2356934, -15382465, -1032843, 657706
    .word 150862187, -984597921, -66110020, 42098322
    .word -11551106, -1891845, -8063703, -10873187
    .word -739361016, -121092858, -516139982, -695968904
    .word 13996293, -4291820, 11987540, 240071
    .word 895872085, -274710006, 767296201, 15366419
    .word -14885791, 11521062, -15402979, -8633973
    .word -952806905, 737437965, -985910977, -552641717
    .word 6208165, 8147178, 5270033, -12378526
    .word 397371055, 521483034, 337323279, -792322359
    .word 12766306, -3291877, -9672720, -3054333
    .word 817143309, -210705843, -619129639, -195501171
    .word -8597020, 402249, -15653027, -5079441
    .word -550276436, 25747078, -1001916002, -325123902
    .word -6337426, -4328713, 1801020, -6729616
    .word -405644769, -277071446, 115279349, -430747993
    .word -12620891, -5070237, -3692440, -13962831
    .word -807835613, -324534774, -236345004, -893730255
    .word -3720230, 12126303, 158302, -1006250
    .word -238123781, 776178117, 10132565, -64407860
    .word 5084772, -12186426, 8131308, 7926893
    .word 325465128, -780026459, 520467230, 507383073
    .word 7076354, 3914561, -14217381, 5408086
    .word 452941933, 250562483, -910023444, 346159750
    .word 9031846, 10519083, -14711719, 961675
    .word 578108697, 673303482, -941664937, 61554712
    .word -856825, 1505636, 9298305, -12399493
    .word -54843493, 96372465, 595164154, -793664411
    .word 11836922, 6428975, 608390, -11856913
    .word 757655473, 411504620, 38941712, -758935053
    .word -5809356, -12759640, -2009969, -148042
    .word -371844164, -816716633, -128653717, -9475844
    .word -16123009, 666605, 5288089, -497139
    .word -1031998522, 42667927, 338479004, -31820779
    .word 10736463, -13875348, 9412810, -1824226
    .word 687217500, -888130660, 602493369, -116764714
    .word -8031498, -5926938, 5022566, 1081727
    .word -514078610, -379370331, 321483458, 69238978
    .word -5987573, -4550587, -15724094, -5358891
    .word -383251444, -291273115, -1006464845, -343010885
    .word -3314896, 12953950, 12226311, -3646310
    .word -212179238, 829153990, 782579410, -233392323
    .word 3492970, 3532168, 3248671, -8779977
    .word 223577365, 226086344, 207940321, -561987113
    .word -2899060, -14169948, -9065347, 1177983
    .word -185562486, -906987361, -580253022, 75400114
    .word -2821829, -6170176, 5153810, -14611558
    .word -180619099, -394939463, 329884099, -935253851
    .word 3346823, -14430223, 16242739, -7202156
    .word 214222816, -923646994, 1039662177, -460994244
    .word -9490865, 5441819, -10822100, 5253348
    .word -607489498, 348318925, -692698937, 336255309
    .word 6206901, 2841059, 13795999, -3105118
    .word 397290149, 181849969, 883051704, -198751808
    .word 6881540, -12876734, -228430, -7992397
    .word 440472315, -824211563, -14621304, -511575841
    .word -486199, 13661618, -10162598, 11540312
    .word -31120534, 874450270, -650485658, 738670116
    .word -13107968, -5658466, -4216711, -4899466
    .word -839012345, -362186025, -269902443, -313604096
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
.Lwntt_i2_1024:
    .word 1, 4899466, 4216711, 5658466
    .word 64, 313604096, 269902443, 362186025
    .word 13107968, -11540312, 10162598, -13661618
    .word 839012345, -738670116, 650485658, -874450270
    .word 486199, 7992397, 228430, 12876734
    .word 31120534, 511575841, 14621304, 824211563
    .word -6881540, 3105118, -13795999, -2841059
    .word -440472315, 198751808, -883051704, -181849969
    .word -6206901, -5253348, 10822100, -5441819
    .word -397290149, -336255309, 692698937, -348318925
    .word 9490865, 7202156, -16242739, 14430223
    .word 607489498, 460994244, -1039662177, 923646994
    .word -3346823, 14611558, -5153810, 6170176
    .word -214222816, 935253851, -329884099, 394939463
    .word 2821829, -1177983, 9065347, 14169948
    .word 180619099, -75400114, 580253022, 906987361
    .word 2899060, 8779977, -3248671, -3532168
    .word 185562486, 561987113, -207940321, -226086344
    .word -3492970, 3646310, -12226311, -12953950
    .word -223577365, 233392323, -782579410, -829153990
    .word 3314896, 5358891, 15724094, 4550587
    .word 212179238, 343010885, 1006464845, 291273115
    .word 5987573, -1081727, -5022566, 5926938
    .word 383251444, -69238978, -321483458, 379370331
    .word 8031498, 1824226, -9412810, 13875348
    .word 514078610, 116764714, -602493369, 888130660
    .word -10736463, 497139, -5288089, -666605
    .word -687217500, 31820779, -338479004, -42667927
    .word 16123009, 148042, 2009969, 12759640
    .word 1031998522, 9475844, 128653717, 816716633
    .word 5809356, 11856913, -608390, -6428975
    .word 371844164, 758935053, -38941712, -411504620
    .word -11836922, 12399493, -9298305, -1505636
    .word -757655473, 793664411, -595164154, -96372465
    .word 856825, -961675, 14711719, -10519083
    .word 54843493, -61554712, 941664937, -673303482
    .word -9031846, -5408086, 14217381, -3914561
    .word -578108697, -346159750, 910023444, -250562483
    .word -7076354, -7926893, -8131308, 12186426
    .word -452941933, -507383073, -520467230, 780026459
    .word -5084772, 1006250, -158302, -12126303
    .word -325465128, 64407860, -10132565, -776178117
    .word 3720230, 13962831, 3692440, 5070237
    .word 238123781, 893730255, 236345004, 324534774
    .word 12620891, 6729616, -1801020, 4328713
    .word 807835613, 430747993, -115279349, 277071446
    .word 6337426, 5079441, 15653027, -402249
    .word 405644769, 325123902, 1001916002, -25747078
    .word 8597020, 3054333, 9672720, 3291877
    .word 550276436, 195501171, 619129639, 210705843
    .word -12766306, 12378526, -5270033, -8147178
    .word -817143309, 792322359, -337323279, -521483034
    .word -6208165, 8633973, 15402979, -11521062
    .word -397371055, 552641717, 985910977, -737437965
    .word 14885791, -240071, -11987540, 4291820
    .word 952806905, -15366419, -767296201, 274710006
    .word -13996293, 10873187, 8063703, 1891845
    .word -895872085, 695968904, 516139982, 121092858
    .word 11551106, -657706, 1032843, 15382465
    .word 739361016, -42098322, 66110020, 984597921
    .word -2356934, 6045123, 6154425, -2892037
    .word -150862187, 386935094, 393931276, -185112959
    .word 11074316, -7737547, -14210459, -1372494
    .word 708842732, -495263450, -909580382, -87850337
    .word 6356706, -10965071, -12175781, -10873693
    .word 406878840, -701850198, -779345096, -696001292
    .word -4468561, 11673957, 10594080, 10992624
    .word -286022810, 747224440, 678103876, 703613805
    .word 606391, 9094845, 3766220, 16340879
    .word 38813761, 582141125, 241067500, 1045943904
    .word 9283470, -12042532, 15613995, 561739
    .word 594214598, -770816119, 999417649, 35955684
    .word -13663747, 3677892, -11445343, -2074701
    .word -874586543, 235413818, -732591358, -132797071
    .word -13657091, 3596024, 6901341, -16353456
    .word -874160507, 230173627, 441739734, -1046748930
    .word 2101717, -11999255, 11674237, 6880743
    .word 134526306, -768046053, 747242362, 440421301
    .word -16140428, 8111032, -11211185, -6688788
    .word -1033113474, 519169408, -717603417, -428134682
    .word 10089674, 8768848, -10108160, 5612576
    .word 645817952, 561274770, -647001200, 359248707
    .word -2578535, 1935714, -10784099, -14321065
    .word -165046382, 123900817, -690266576, -916660030
    .word -6665666, -3945523, 10281268, 12178729
    .word -426654693, -252544293, 658081465, 779533791
    .word -5695786, -11842438, -5033678, 15257697
    .word -364574797, -758008540, -322194713, 976611794
    .word -11790682, -1718428, 10410028, -13116059
    .word -754695751, -109992816, 666323110, -839530233
    .word -7091097, -6878570, -6327120, -4440030
    .word -453885600, -440282212, -404985105, -284196603
    .word -5915876, 6067139, 8464426, -1565140
    .word -378662276, 388344290, 541789384, -100181186
    .word 15460491, 10837404, -9017350, -8812379
    .word 989592194, 693678513, -577180839, -564061094
    .word 10946023, -9365390, 10469343, -14309363
    .word 700630977, -599458118, 670119734, -915911010
    .word -10640467, -12539128, -2714838, 9479501
    .word -681073006, -802602142, -173770839, 606762114
    .word -10320385, 8485030, -5931709, 1201105
    .word -660585258, 543108201, -379675712, 76880102
    .word 10449793, -12657528, -14162508, 13461998
    .word 668868381, -810180667, -906511143, 861673031
    .word -6015232, -3437224, -4015571, -1115927
    .word -385021836, -220009186, -257027912, -71428045
    .word -16376788, -6240836, 6838114, 8921620
    .word -1048242360, -399462255, 437692712, 571053372
    .word 16643459, 964731, -5393925, 13458491
    .word 1065311387, 61750320, -345253335, 861448556
    .word -10669950, 4255916, 13543671, -6798013
    .word -682960149, 272411869, 866900741, -435125935
    .word -6209026, -16014128, 8251204, 14888914
    .word -397426166, -1025029287, 528141511, 953006801
    .word 1838575, 5068809, -5346461, -9223369
    .word 117683162, 324443371, -342215268, -590367665
    .word 3540749, 7238455, 12687495, -13364919
    .word 226635595, 463317664, 812098789, -855459217
    .word -1852603, 9862656, 2568684, 12359663
    .word -118581064, 631287027, 164415841, 791114980
    .word 7281244, -117744, 15320011, -14533058
    .word 466056494, -7536536, 980600377, -930229238
    .word -7828558, -1981518, 13847628, -12169807
    .word -501088865, -126832631, 886356363, -778962713
    .word 2642327, -10140134, -3389855, 11108354
    .word 169129569, -649047786, -216977200, 711021429
    .word 15111271, -14143127, -10991503, -10560273
    .word 967239386, -905270608, -703542053, -675939964
    .word -12759331, -1639527, 16193980, 4456860
    .word -816696854, -104942535, 1036541220, 285273855
    .word -2799690, 2216236, 7661948, 15200805
    .word -179202030, 141856416, 490424524, 972970262
    .word -16010558, -13931090, 4445871, 5259321
    .word -1024800779, -891698583, 284570473, 336637627
    .word -2205546, -4446465, 3337194, 13754487
    .word -141172173, -284608494, 213606485, 880394612
    .word -1648639, -5792002, -3077907, 4126087
    .word -105525774, -370733372, -197010091, 264101799
    .word 1611540, 16228734, 12537949, -3097612
    .word 103151149, 1038765748, 802526677, -198271365
    .word -15531894, 15506034, 3926055, -9477265
    .word -994162544, 992507302, 251298189, -606618992
    .word -5433838, -7563931, 9784636, -14779195
    .word -347808079, -484150670, 626293137, -945983928
    .word -14378272, -10901830, -2408670, 68182
    .word -920321725, -697802280, -154173695, 4364181
    .word -5314697, 10951649, 10203649, 13597170
    .word -340182124, 700991085, 653113242, 870325095
    .word 14500877, -8853225, 15117992, 2287262
    .word 928169402, -566675557, 967669583, 146402635
    .word 13038700, 7457892, 16258972, 4302665
    .word 834578652, 477363346, 1040701216, 275404170
    .word 10529006, 11994651, 10561100, 5026936
    .word 673938632, 767751361, 675992899, 321763172
    .word -375524, -139441, -926175, -12742626
    .word -24036469, -8925313, -59282435, -815627604
    .word 14668060, 643535, -15718276, 16306488
    .word 938870420, 41191267, -1006092448, 1043742611
    .word 1540678, 9156318, 7264389, -13237817
    .word 98615427, 586075877, 464977642, -847323696
    .word 2269872, -4369397, -13660053, -14876684
    .word 145289539, -279675540, -874350098, -952223986
    .word -2271277, -1561248, -5959590, 16161823
    .word -145379470, -99932068, -381460314, 1034482921
    .word 4711250, 10886837, -13597375, -12381297
    .word 301556802, 696842611, -870338217, -792499725
    .word 16736232, -841727, -5393742, 4201670
    .word 1071249584, -53877103, -345241621, 268939702
    .word -10669588, -305253, -3322449, -5003878
    .word -682936978, -19538576, -212662689, -320287280
    .word 8277873, 185053, -3425390, 1282737
    .word 529848535, 11844838, -219251718, 82105188
    .word 10090928, 12987541, 10244525, -11342504
    .word 645898218, 831304077, 655729626, -726008858
    .word -4851793, -9420287, -16014267, -1767830
    .word -310552652, -602971955, -1025038184, -113154929
    .word -878186, -13030448, -5220545, -11659269
    .word -56210764, -834050460, -334155661, -746284293
    .word -12710337, -9863558, 6757468, 8905433
    .word -813560855, -631344762, 432530738, 570017277
    .word -11566352, -13550768, -6563057, 7111663
    .word -740336879, -867355004, -420086916, 455201985
    .word -15916022, -415599, -9667267, 7427969
    .word -1018749737, -26601582, -618780604, 475448040
    .word -9039793, 10476869, -12748610, -14292283
    .word -578617367, 670601457, -816010626, -914817757
    .word -2301665, 9861550, -14636455, 12174140
    .word -147324540, 631216234, -936847453, 779240059
    .word -10619470, -3784768, -3773314, -15003551
    .word -679729034, -242254717, -241521571, -960344465
    .word 4269300, -2912220, -2004823, 3589309
    .word 273268550, -186404829, -128324333, 229743814
    .word -13682589, -15083393, -15515989, 4079913
    .word -875792578, -965454977, -993144500, 261146302
    .word 3590847, 6420631, -4996916, -2332564
    .word 229842258, 410970539, -319841658, -149302317
    .word 382160, 2719264, 2039313, -14054438
    .word 24461225, 174054138, 130531962, -899593819
    .word 7334084, 13265404, -15009103, 11757375
    .word 469438667, 849089479, -960699836, 752563843
    .word 4043534, -14692623, -1168074, 10536302
    .word 258817762, -940442644, -74765860, 674405633
    .word -6160655, 10025527, -11269975, -16651783
    .word -394330044, 641712043, -721366436, -1065844188
    .word 13090077, -855937, -9856327, 5640242
    .word 837867182, -54786654, -630881921, 361019547
    .word 2686341, 6940491, -9536185, -14871010
    .word 171946808, 444245640, -610390332, -951860806
    .word -15930566, 2666685, -7496015, 9675126
    .word -1019680666, 170688671, -479803515, 619283642
    .word 15238786, 438586, 5210900, -4815805
    .word 975401342, 28072930, 333538305, -308249139
    .word 5541186, -13193050, -15439012, 10935978
    .word 354679189, -844458258, -988217371, 699988019
    .word -6156981, -5867358, 14220882, 4893698
    .word -394094880, -375556745, 910247535, 313234899
    .word -6519423, 7663743, -13996356, 4159862
    .word -417293999, 490539418, -895876117, 266263663
    .word 10813606, 14462194, -9042790, -11725464
    .word 692155255, 925693388, -578809198, -750521290
    .word -1754428, 3755637, 562866, 5779167
    .word -112297097, 240390105, 36027821, 369911832
    .word -8236665, -8918191, 8456955, -2057959
    .word -527210901, -570833889, 541311182, -131725452
    .word 16179053, 9862538, -5212575, -15507517
    .word 1035585775, 631279474, -333645518, -992602226
    .word 10588996, -3542466, 1513010, -5907490
    .word 677778460, -226745496, 96844459, -378125507
    .word -6173810, 7747674, 10154218, -5574210
    .word -395172067, 495911657, 649949272, -356792983
    .word -7047120, -3326502, -740072, -4930277
    .word -451070729, -212922113, -47370389, -315576241
    .word 14852863, 13714114, 4997495, -12655267
    .word 950699256, 877810424, 319878718, -810035945
    .word -8081092, -14400476, 5097997, 8730853
    .word -517253014, -921742954, 326311631, 558842793
    .word 5501183, -5462694, -5434709, -14106018
    .word 352118685, -349655088, -347863829, -902895342
    .word -5983912, -11403542, 9246517, 9159159
    .word -383017112, -729915767, 591849318, 586257723
    .word 3257440, -11032175, 7360355, -5506379
    .word 208501606, -706145378, 471120216, -352451269
    .word 12543141, 3774414, 2811894, 4166294
    .word 802859005, 241591980, 179983181, 266675361
    .word -13137862, -5875287, -15905123, -13272169
    .word -840925795, -376064263, -1018052116, -849522492
    .word -15695768, 13529497, -2631507, 12829794
    .word -1004651760, 865993494, -168437004, 821207037
    .word -255445, -15871259, -4172010, -11228736
    .word -16350475, -1015884555, -267041230, -718726818
    .word -7702823, 14638335, 6029602, -13393719
    .word -493040843, 936967788, 385941629, -857302642
    .word 6244019, -12744541, -7265307, 11273187
    .word 399665991, -815750179, -465036401, 721572029
    .word -14921815, 10199844, -8433925, 6976608
    .word -955112722, 652869693, -539837082, 446557410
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
