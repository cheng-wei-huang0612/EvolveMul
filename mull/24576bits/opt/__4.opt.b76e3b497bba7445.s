// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: tmp/mull-balanced-campaign/24576/trial-0010/__4.sym.s; SHA-256: 6c9176083d82b834889d6aff6e87ea8142cc7773dda88b668a0f5ab07ed01dcc
// SLOTHY version: 0.2.2; revision unavailable for the runtime snapshot.
// SLOTHY Python source tree SHA-256: a30eb1429baf7b59b69f3ddfb1526c4d5fed01478e121f4a3dc5a7b7f5254b44
// CPU timing model: slothy-related/my_cortex_a76_frontend.py; SHA-256: 95f3a6a0188739bfcad57dd6fd8d82588dbf91962d817b63a8fa84397b39d993
// CPU model revision: repository-local file; version unavailable.
// Architecture model: slothy-related/my_aarch64_neon.py; SHA-256: 6dee692f12965f980b8658fd9f05cc5088e9a389c19dc979ed2c4c448af8f072
// Architecture runtime path: /work/slothy-related/my_aarch64_neon.py; version unavailable.
// Solver: OR-Tools 9.14.6206; execution host: colossus0b.
// Effective configuration: {"allocation_stage": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "allow_renaming": false, "allow_reordering": true, "allow_spills": false, "allow_useless_instructions": true, "architecture_input_binding": "static", "callee_saved_gpr_pool": [], "callee_saved_vector_pool": ["v10", "v11", "v12", "v13", "v14", "v15", "v8", "v9"], "fixed_vector_regs": ["v24", "v25", "v26", "v27", "v28", "v29", "v30", "v31"], "functional_only": false, "hints": {"order_hint_orig_order": true, "rename_hint_orig_rename": true}, "inputs_are_outputs": false, "memory_output_contract": {"kind": "explicit per-word reads/writes annotations", "meaning": "Metadata-only memory state; no allocated CPU registers or spills", "outputs": ["hint_ntt_x10_0", "hint_ntt_x11_0", "hint_ntt_x5_0", "hint_ntt_x5_16", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x6_0", "hint_ntt_x8_0"]}, "mode": "window", "outputs": ["hint_ntt_x10_0", "hint_ntt_x11_0", "hint_ntt_x5_0", "hint_ntt_x5_16", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x6_0", "hint_ntt_x8_0", "v24", "v25", "v26", "v27", "v28", "v29", "v30", "v31", "x0", "x1", "x10", "x11", "x12", "x13", "x2", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "pass_scopes": {"allocation": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}, {"begin": "slothy_zone2_begin", "end": "slothy_zone2_end"}, {"begin": "slothy_zone3_begin", "end": "slothy_zone3_end"}, {"begin": "slothy_zone4_begin", "end": "slothy_zone4_end"}, {"begin": "slothy_zone5_begin", "end": "slothy_zone5_end"}, {"begin": "slothy_zone6_begin", "end": "slothy_zone6_end"}, {"begin": "slothy_zone7_begin", "end": "slothy_zone7_end"}, {"begin": "slothy_zone8_begin", "end": "slothy_zone8_end"}]}, "scheduling": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}, {"begin": "slothy_zone2_begin", "end": "slothy_zone2_end"}, {"begin": "slothy_zone3_begin", "end": "slothy_zone3_end"}, {"begin": "slothy_zone4_begin", "end": "slothy_zone4_end"}, {"begin": "slothy_zone5_begin", "end": "slothy_zone5_end"}, {"begin": "slothy_zone6_begin", "end": "slothy_zone6_end"}, {"begin": "slothy_zone7_begin", "end": "slothy_zone7_end"}, {"begin": "slothy_zone8_begin", "end": "slothy_zone8_end"}]}}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "region_boundary_contract": "Explicit shared register state is reserved and declared live in every region", "region_jobs": 8, "region_live_gprs": ["x10", "x11", "x12", "x13", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "region_stages": [{"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 32}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone1_begin", "slothy_zone1_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 32}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone2_begin", "slothy_zone2_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 32}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone3_begin", "slothy_zone3_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 32}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone4_begin", "slothy_zone4_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 32}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone5_begin", "slothy_zone5_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 32}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone6_begin", "slothy_zone6_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 32}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone7_begin", "slothy_zone7_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 32}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "timeout_seconds_per_solver_call": 40.0}, "region": ["slothy_zone8_begin", "slothy_zone8_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 32}}], "region_vector_outputs": ["v24", "v25", "v26", "v27", "v28", "v29", "v30", "v31"], "regions": [["slothy_zone0_begin", "slothy_zone0_end"], ["slothy_zone1_begin", "slothy_zone1_end"], ["slothy_zone2_begin", "slothy_zone2_end"], ["slothy_zone3_begin", "slothy_zone3_end"], ["slothy_zone4_begin", "slothy_zone4_end"], ["slothy_zone5_begin", "slothy_zone5_end"], ["slothy_zone6_begin", "slothy_zone6_end"], ["slothy_zone7_begin", "slothy_zone7_end"], ["slothy_zone8_begin", "slothy_zone8_end"]], "reserved_regs": ["flags", "hint_ntt_x10_0", "hint_ntt_x11_0", "hint_ntt_x5_0", "hint_ntt_x5_16", "hint_ntt_x5_32", "hint_ntt_x5_48", "hint_ntt_x6_0", "hint_ntt_x8_0", "sp", "t0", "t00", "t01", "t02", "t03", "t04", "t05", "t06", "t07", "t0_0", "t0_1", "t0_10", "t0_11", "t0_12", "t0_13", "t0_14", "t0_15", "t0_2", "t0_3", "t0_4", "t0_5", "t0_6", "t0_7", "t0_8", "t0_9", "t1", "t10", "t10_0", "t10_1", "t10_10", "t10_11", "t10_12", "t10_13", "t10_14", "t10_15", "t10_2", "t10_3", "t10_4", "t10_5", "t10_6", "t10_7", "t10_8", "t10_9", "t11", "t11_0", "t11_1", "t11_10", "t11_11", "t11_12", "t11_13", "t11_14", "t11_15", "t11_2", "t11_3", "t11_4", "t11_5", "t11_6", "t11_7", "t11_8", "t11_9", "t12", "t12_0", "t12_1", "t12_10", "t12_11", "t12_12", "t12_13", "t12_14", "t12_15", "t12_2", "t12_3", "t12_4", "t12_5", "t12_6", "t12_7", "t12_8", "t12_9", "t13", "t13_0", "t13_1", "t13_10", "t13_11", "t13_12", "t13_13", "t13_14", "t13_15", "t13_2", "t13_3", "t13_4", "t13_5", "t13_6", "t13_7", "t13_8", "t13_9", "t14", "t14_0", "t14_1", "t14_10", "t14_11", "t14_12", "t14_13", "t14_14", "t14_15", "t14_2", "t14_3", "t14_4", "t14_5", "t14_6", "t14_7", "t14_8", "t14_9", "t15", "t15_0", "t15_1", "t15_10", "t15_11", "t15_12", "t15_13", "t15_14", "t15_15", "t15_2", "t15_3", "t15_4", "t15_5", "t15_6", "t15_7", "t15_8", "t15_9", "t16", "t17", "t18", "t19", "t1_0", "t1_1", "t1_10", "t1_11", "t1_12", "t1_13", "t1_14", "t1_15", "t1_2", "t1_3", "t1_4", "t1_5", "t1_6", "t1_7", "t1_8", "t1_9", "t2", "t20", "t21", "t22", "t23", "t24", "t25", "t26", "t27", "t28", "t29", "t2_0", "t2_1", "t2_10", "t2_11", "t2_12", "t2_13", "t2_14", "t2_15", "t2_2", "t2_3", "t2_4", "t2_5", "t2_6", "t2_7", "t2_8", "t2_9", "t3", "t30", "t31", "t32", "t33", "t34", "t35", "t36", "t37", "t38", "t39", "t3_0", "t3_1", "t3_10", "t3_11", "t3_12", "t3_13", "t3_14", "t3_15", "t3_2", "t3_3", "t3_4", "t3_5", "t3_6", "t3_7", "t3_8", "t3_9", "t4", "t40", "t41", "t42", "t43", "t44", "t45", "t46", "t47", "t48", "t49", "t4_0", "t4_1", "t4_10", "t4_11", "t4_12", "t4_13", "t4_14", "t4_15", "t4_2", "t4_3", "t4_4", "t4_5", "t4_6", "t4_7", "t4_8", "t4_9", "t5", "t50", "t51", "t52", "t53", "t54", "t55", "t56", "t57", "t58", "t59", "t5_0", "t5_1", "t5_10", "t5_11", "t5_12", "t5_13", "t5_14", "t5_15", "t5_2", "t5_3", "t5_4", "t5_5", "t5_6", "t5_7", "t5_8", "t5_9", "t6", "t60", "t61", "t62", "t63", "t64", "t65", "t66", "t67", "t68", "t69", "t6_0", "t6_1", "t6_10", "t6_11", "t6_12", "t6_13", "t6_14", "t6_15", "t6_2", "t6_3", "t6_4", "t6_5", "t6_6", "t6_7", "t6_8", "t6_9", "t7", "t70", "t71", "t72", "t73", "t74", "t75", "t76", "t77", "t78", "t79", "t7_0", "t7_1", "t7_10", "t7_11", "t7_12", "t7_13", "t7_14", "t7_15", "t7_2", "t7_3", "t7_4", "t7_5", "t7_6", "t7_7", "t7_8", "t7_9", "t8", "t80", "t81", "t82", "t83", "t84", "t85", "t86", "t87", "t88", "t89", "t8_0", "t8_1", "t8_10", "t8_11", "t8_12", "t8_13", "t8_14", "t8_15", "t8_2", "t8_3", "t8_4", "t8_5", "t8_6", "t8_7", "t8_8", "t8_9", "t9", "t90", "t91", "t92", "t93", "t94", "t95", "t96", "t97", "t98", "t99", "t9_0", "t9_1", "t9_10", "t9_11", "t9_12", "t9_13", "t9_14", "t9_15", "t9_2", "t9_3", "t9_4", "t9_5", "t9_6", "t9_7", "t9_8", "t9_9", "v24", "v25", "v26", "v27", "v28", "v29", "v30", "v31", "x0", "x1", "x10", "x11", "x12", "x13", "x18", "x19", "x2", "x20", "x21", "x22", "x23", "x24", "x25", "x26", "x27", "x28", "x29", "x3", "x30", "x4", "x5", "x6", "x7", "x8", "x9"], "seed": 81, "selfcheck": true, "selftest": false, "software_pipelining": false, "source_metadata": {"id": "mull_24576bits__4", "note": "Split three rows with implicit padding and absorb length and CRT weights into input A.", "parent": "mull_24576bits__0", "tags": "ntt, mixed-radix, dif-dit, montgomery, vector-crt"}, "stalls_first_attempt": 32, "timeout_seconds_per_solver_call": 15.0, "variable_size": true, "vector_abi_preservation": "D8-D15 low 64 bits saved outside computation; upper halves are caller-saved under AAPCS64", "window_stage": {"allow_renaming": false, "estimate_performance": false, "factor": 3.0, "optimize_seam": 0, "repeat": 1, "stepsize": 0.18, "target_window_instructions": 32}, "workers": 2}
// Selfcheck passed. Callable correctness and speed are recorded in README.md.
// @id: mull_24576bits__4
// @tags: ntt, mixed-radix, dif-dit, montgomery, vector-crt
// @parent: mull_24576bits__0
// @note: Split three rows with implicit padding and absorb length and CRT weights into input A.
// @wide-recipe: wide-ntt crt5 good-thomas cyclic4 vec-save
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13
// @region-live-vectors: v24, v25, v26, v27, v28, v29, v30, v31
// @wide-ntt-neon-pool: d8-d15
// 384 unsigned 64-bit digits and 768 transform points.
// Prime 268369921, root 200660023, peak 1723559534, spectrum 180300803, REDC 164460749, final 134348798.
// Prime 268271617, root 59642828, peak 1722760006, spectrum 180219401, REDC 164384266, final 134545406.
// Prime 268148737, root 126319214, peak 1721760801, spectrum 180117658, REDC 164288682, final 134791166.
// Prime 268001281, root 36154299, peak 1720562049, spectrum 179995576, REDC 164174010, final 135086078.
// Prime 267804673, root 50013978, peak 1718964232, spectrum 179832822, REDC 164021164, final 135479294.
.text
.p2align 6
.global mul24576
.type mul24576, %function
mul24576:
    stp x29, x30, [sp, #-16]!
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
    sub sp, sp, #4, lsl #12
    sub sp, sp, #2048
    add x4, sp, #3, lsl #12
    add x4, x4, #3072
    add x3, sp, #0
    adr x7, .Lwntt_constants0
    ldp q28, q29, [x7]
    ldp q26, q27, [x7, #32]
    ldp q24, q25, [x7, #64]
    ldp q30, q31, [x7, #96]
    adr x7, .Lwntt_constants0
    mov x5, x1
    mov x6, x3
    mov x9, #96
    bl .Lwntt_unpack_a
    mov x5, x3
    add x8, x3, #1024
    add x10, x8, #1024
    adr x7, .Lwntt_f0_three
    mov x12, x7
    add x13, x7, #192
    mov x9, #32
    bl .Lwntt_forward_three
    mov x9, #32
    bl .Lwntt_forward_one
    mov x5, x3
    mov x6, #256
    mov x9, #3
    adr x7, .Lwntt_f0_256
    bl .Lwntt_forward4
    mov x5, x3
    mov x6, #64
    mov x9, #12
    adr x7, .Lwntt_f0_64
    bl .Lwntt_forward4
    mov x5, x3
    mov x6, #16
    mov x9, #48
    adr x7, .Lwntt_f0_16
    bl .Lwntt_forward4
    adr x7, .Lwntt_constants0
    mov x5, x2
    mov x6, x4
    mov x9, #96
    bl .Lwntt_unpack_b
    mov x5, x4
    add x8, x4, #1024
    add x10, x8, #1024
    adr x7, .Lwntt_f0_three
    mov x12, x7
    add x13, x7, #192
    mov x9, #32
    bl .Lwntt_forward_three
    mov x9, #32
    bl .Lwntt_forward_one
    mov x5, x4
    mov x6, #256
    mov x9, #3
    adr x7, .Lwntt_f0_256
    bl .Lwntt_forward4
    mov x5, x4
    mov x6, #64
    mov x9, #12
    adr x7, .Lwntt_f0_64
    bl .Lwntt_forward4
    mov x5, x4
    mov x6, #16
    mov x9, #48
    adr x7, .Lwntt_f0_16
    bl .Lwntt_forward4
    mov x5, x3
    mov x8, x4
    mov x9, #48
    bl .Lwntt_spectral_four
    mov x5, x3
    mov x6, #16
    mov x9, #48
    adr x7, .Lwntt_i0_16
    bl .Lwntt_inverse4
    mov x5, x3
    mov x6, #64
    mov x9, #12
    adr x7, .Lwntt_i0_64
    bl .Lwntt_inverse4
    mov x5, x3
    mov x6, #256
    mov x9, #3
    adr x7, .Lwntt_i0_256
    bl .Lwntt_inverse4_last
    mov x5, x3
    add x8, x3, #1024
    add x10, x8, #1024
    adr x7, .Lwntt_i0_three
    mov x12, x7
    add x13, x7, #192
    mov x9, #64
    bl .Lwntt_inverse_three
    add x3, sp, #3072
    adr x7, .Lwntt_constants1
    ldp q28, q29, [x7]
    ldp q26, q27, [x7, #32]
    ldp q24, q25, [x7, #64]
    ldp q30, q31, [x7, #96]
    adr x7, .Lwntt_constants1
    mov x5, x1
    mov x6, x3
    mov x9, #96
    bl .Lwntt_unpack_a
    mov x5, x3
    add x8, x3, #1024
    add x10, x8, #1024
    adr x7, .Lwntt_f1_three
    mov x12, x7
    add x13, x7, #192
    mov x9, #32
    bl .Lwntt_forward_three
    mov x9, #32
    bl .Lwntt_forward_one
    mov x5, x3
    mov x6, #256
    mov x9, #3
    adr x7, .Lwntt_f1_256
    bl .Lwntt_forward4
    mov x5, x3
    mov x6, #64
    mov x9, #12
    adr x7, .Lwntt_f1_64
    bl .Lwntt_forward4
    mov x5, x3
    mov x6, #16
    mov x9, #48
    adr x7, .Lwntt_f1_16
    bl .Lwntt_forward4
    adr x7, .Lwntt_constants1
    mov x5, x2
    mov x6, x4
    mov x9, #96
    bl .Lwntt_unpack_b
    mov x5, x4
    add x8, x4, #1024
    add x10, x8, #1024
    adr x7, .Lwntt_f1_three
    mov x12, x7
    add x13, x7, #192
    mov x9, #32
    bl .Lwntt_forward_three
    mov x9, #32
    bl .Lwntt_forward_one
    mov x5, x4
    mov x6, #256
    mov x9, #3
    adr x7, .Lwntt_f1_256
    bl .Lwntt_forward4
    mov x5, x4
    mov x6, #64
    mov x9, #12
    adr x7, .Lwntt_f1_64
    bl .Lwntt_forward4
    mov x5, x4
    mov x6, #16
    mov x9, #48
    adr x7, .Lwntt_f1_16
    bl .Lwntt_forward4
    mov x5, x3
    mov x8, x4
    mov x9, #48
    bl .Lwntt_spectral_four
    mov x5, x3
    mov x6, #16
    mov x9, #48
    adr x7, .Lwntt_i1_16
    bl .Lwntt_inverse4
    mov x5, x3
    mov x6, #64
    mov x9, #12
    adr x7, .Lwntt_i1_64
    bl .Lwntt_inverse4
    mov x5, x3
    mov x6, #256
    mov x9, #3
    adr x7, .Lwntt_i1_256
    bl .Lwntt_inverse4_last
    mov x5, x3
    add x8, x3, #1024
    add x10, x8, #1024
    adr x7, .Lwntt_i1_three
    mov x12, x7
    add x13, x7, #192
    mov x9, #64
    bl .Lwntt_inverse_three
    add x3, sp, #1, lsl #12
    add x3, x3, #2048
    adr x7, .Lwntt_constants2
    ldp q28, q29, [x7]
    ldp q26, q27, [x7, #32]
    ldp q24, q25, [x7, #64]
    ldp q30, q31, [x7, #96]
    adr x7, .Lwntt_constants2
    mov x5, x1
    mov x6, x3
    mov x9, #96
    bl .Lwntt_unpack_a
    mov x5, x3
    add x8, x3, #1024
    add x10, x8, #1024
    adr x7, .Lwntt_f2_three
    mov x12, x7
    add x13, x7, #192
    mov x9, #32
    bl .Lwntt_forward_three
    mov x9, #32
    bl .Lwntt_forward_one
    mov x5, x3
    mov x6, #256
    mov x9, #3
    adr x7, .Lwntt_f2_256
    bl .Lwntt_forward4
    mov x5, x3
    mov x6, #64
    mov x9, #12
    adr x7, .Lwntt_f2_64
    bl .Lwntt_forward4
    mov x5, x3
    mov x6, #16
    mov x9, #48
    adr x7, .Lwntt_f2_16
    bl .Lwntt_forward4
    adr x7, .Lwntt_constants2
    mov x5, x2
    mov x6, x4
    mov x9, #96
    bl .Lwntt_unpack_b
    mov x5, x4
    add x8, x4, #1024
    add x10, x8, #1024
    adr x7, .Lwntt_f2_three
    mov x12, x7
    add x13, x7, #192
    mov x9, #32
    bl .Lwntt_forward_three
    mov x9, #32
    bl .Lwntt_forward_one
    mov x5, x4
    mov x6, #256
    mov x9, #3
    adr x7, .Lwntt_f2_256
    bl .Lwntt_forward4
    mov x5, x4
    mov x6, #64
    mov x9, #12
    adr x7, .Lwntt_f2_64
    bl .Lwntt_forward4
    mov x5, x4
    mov x6, #16
    mov x9, #48
    adr x7, .Lwntt_f2_16
    bl .Lwntt_forward4
    mov x5, x3
    mov x8, x4
    mov x9, #48
    bl .Lwntt_spectral_four
    mov x5, x3
    mov x6, #16
    mov x9, #48
    adr x7, .Lwntt_i2_16
    bl .Lwntt_inverse4
    mov x5, x3
    mov x6, #64
    mov x9, #12
    adr x7, .Lwntt_i2_64
    bl .Lwntt_inverse4
    mov x5, x3
    mov x6, #256
    mov x9, #3
    adr x7, .Lwntt_i2_256
    bl .Lwntt_inverse4_last
    mov x5, x3
    add x8, x3, #1024
    add x10, x8, #1024
    adr x7, .Lwntt_i2_three
    mov x12, x7
    add x13, x7, #192
    mov x9, #64
    bl .Lwntt_inverse_three
    add x3, sp, #2, lsl #12
    add x3, x3, #1024
    adr x7, .Lwntt_constants3
    ldp q28, q29, [x7]
    ldp q26, q27, [x7, #32]
    ldp q24, q25, [x7, #64]
    ldp q30, q31, [x7, #96]
    adr x7, .Lwntt_constants3
    mov x5, x1
    mov x6, x3
    mov x9, #96
    bl .Lwntt_unpack_a
    mov x5, x3
    add x8, x3, #1024
    add x10, x8, #1024
    adr x7, .Lwntt_f3_three
    mov x12, x7
    add x13, x7, #192
    mov x9, #32
    bl .Lwntt_forward_three
    mov x9, #32
    bl .Lwntt_forward_one
    mov x5, x3
    mov x6, #256
    mov x9, #3
    adr x7, .Lwntt_f3_256
    bl .Lwntt_forward4
    mov x5, x3
    mov x6, #64
    mov x9, #12
    adr x7, .Lwntt_f3_64
    bl .Lwntt_forward4
    mov x5, x3
    mov x6, #16
    mov x9, #48
    adr x7, .Lwntt_f3_16
    bl .Lwntt_forward4
    adr x7, .Lwntt_constants3
    mov x5, x2
    mov x6, x4
    mov x9, #96
    bl .Lwntt_unpack_b
    mov x5, x4
    add x8, x4, #1024
    add x10, x8, #1024
    adr x7, .Lwntt_f3_three
    mov x12, x7
    add x13, x7, #192
    mov x9, #32
    bl .Lwntt_forward_three
    mov x9, #32
    bl .Lwntt_forward_one
    mov x5, x4
    mov x6, #256
    mov x9, #3
    adr x7, .Lwntt_f3_256
    bl .Lwntt_forward4
    mov x5, x4
    mov x6, #64
    mov x9, #12
    adr x7, .Lwntt_f3_64
    bl .Lwntt_forward4
    mov x5, x4
    mov x6, #16
    mov x9, #48
    adr x7, .Lwntt_f3_16
    bl .Lwntt_forward4
    mov x5, x3
    mov x8, x4
    mov x9, #48
    bl .Lwntt_spectral_four
    mov x5, x3
    mov x6, #16
    mov x9, #48
    adr x7, .Lwntt_i3_16
    bl .Lwntt_inverse4
    mov x5, x3
    mov x6, #64
    mov x9, #12
    adr x7, .Lwntt_i3_64
    bl .Lwntt_inverse4
    mov x5, x3
    mov x6, #256
    mov x9, #3
    adr x7, .Lwntt_i3_256
    bl .Lwntt_inverse4_last
    mov x5, x3
    add x8, x3, #1024
    add x10, x8, #1024
    adr x7, .Lwntt_i3_three
    mov x12, x7
    add x13, x7, #192
    mov x9, #64
    bl .Lwntt_inverse_three
    add x3, sp, #3, lsl #12
    adr x7, .Lwntt_constants4
    ldp q28, q29, [x7]
    ldp q26, q27, [x7, #32]
    ldp q24, q25, [x7, #64]
    ldp q30, q31, [x7, #96]
    adr x7, .Lwntt_constants4
    mov x5, x1
    mov x6, x3
    mov x9, #96
    bl .Lwntt_unpack_a
    mov x5, x3
    add x8, x3, #1024
    add x10, x8, #1024
    adr x7, .Lwntt_f4_three
    mov x12, x7
    add x13, x7, #192
    mov x9, #32
    bl .Lwntt_forward_three
    mov x9, #32
    bl .Lwntt_forward_one
    mov x5, x3
    mov x6, #256
    mov x9, #3
    adr x7, .Lwntt_f4_256
    bl .Lwntt_forward4
    mov x5, x3
    mov x6, #64
    mov x9, #12
    adr x7, .Lwntt_f4_64
    bl .Lwntt_forward4
    mov x5, x3
    mov x6, #16
    mov x9, #48
    adr x7, .Lwntt_f4_16
    bl .Lwntt_forward4
    adr x7, .Lwntt_constants4
    mov x5, x2
    mov x6, x4
    mov x9, #96
    bl .Lwntt_unpack_b
    mov x5, x4
    add x8, x4, #1024
    add x10, x8, #1024
    adr x7, .Lwntt_f4_three
    mov x12, x7
    add x13, x7, #192
    mov x9, #32
    bl .Lwntt_forward_three
    mov x9, #32
    bl .Lwntt_forward_one
    mov x5, x4
    mov x6, #256
    mov x9, #3
    adr x7, .Lwntt_f4_256
    bl .Lwntt_forward4
    mov x5, x4
    mov x6, #64
    mov x9, #12
    adr x7, .Lwntt_f4_64
    bl .Lwntt_forward4
    mov x5, x4
    mov x6, #16
    mov x9, #48
    adr x7, .Lwntt_f4_16
    bl .Lwntt_forward4
    mov x5, x3
    mov x8, x4
    mov x9, #48
    bl .Lwntt_spectral_four
    mov x5, x3
    mov x6, #16
    mov x9, #48
    adr x7, .Lwntt_i4_16
    bl .Lwntt_inverse4
    mov x5, x3
    mov x6, #64
    mov x9, #12
    adr x7, .Lwntt_i4_64
    bl .Lwntt_inverse4
    mov x5, x3
    mov x6, #256
    mov x9, #3
    adr x7, .Lwntt_i4_256
    bl .Lwntt_inverse4_last
    mov x5, x3
    add x8, x3, #1024
    add x10, x8, #1024
    adr x7, .Lwntt_i4_three
    mov x12, x7
    add x13, x7, #192
    mov x9, #64
    bl .Lwntt_inverse_three
    b .Lwntt_recover
.p2align 5
.Lwntt_unpack_a:

    // Fold unsigned words and include the Montgomery, length and CRT weights once.
        slothy_zone0_begin:
                                              // Instructions:    17
                                              // Expected cycles: 4
                                              // Expected IPC:    4.25
                                              //
                                              // ----- cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|----
        ld2 {v2.4S, v3.4S}, [x5]              // *............................. // @slothy:reads=["ntt_x5_0", "ntt_x5_16"]
        ldp q1, q11, [x7, #128]               // *.............................
        ushr v7.4S, v2.4S, #28                // *.............................
        mls v2.4S, v7.4S, v28.4S              // *.............................
        ushr v14.4S, v3.4S, #28               // .*............................
        mls v3.4S, v14.4S, v28.4S             // .*............................
        sqrdmulh v0.4S, v2.4S, v11.4S         // .*............................
        ldp q7, q19, [x7, #160]               // .*............................
        mul v17.4S, v2.4S, v1.4S              // ..*...........................
        sqrdmulh v15.4S, v3.4S, v19.4S        // ..*...........................
        mls v17.4S, v0.4S, v28.4S             // ..*...........................
        mul v8.4S, v3.4S, v7.4S               // ..*...........................
        mls v8.4S, v15.4S, v28.4S             // ...*..........................
        add v17.4S, v17.4S, v8.4S             // ...*..........................
        srshr v16.4S, v17.4S, #28             // ...*..........................
        mls v17.4S, v16.4S, v28.4S            // ...*..........................
        str q17, [x6]                         // ....*......................... // @slothy:writes=["ntt_x6_0"]

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ld2 {v2.4S, v3.4S}, [x5]            // *..............................
        // ushr v7.4S, v2.4S, #28              // *..............................
        // mls v2.4S, v7.4S, v28.4S            // *..............................
        // ldp q1, q11, [x7, #128]             // *..............................
        // mul v17.4S, v2.4S, v1.4S            // ..*............................
        // sqrdmulh v0.4S, v2.4S, v11.4S       // .*.............................
        // mls v17.4S, v0.4S, v28.4S           // ..*............................
        // ushr v14.4S, v3.4S, #28             // .*.............................
        // mls v3.4S, v14.4S, v28.4S           // .*.............................
        // ldp q7, q19, [x7, #160]             // .*.............................
        // mul v8.4S, v3.4S, v7.4S             // ..*............................
        // sqrdmulh v15.4S, v3.4S, v19.4S      // ..*............................
        // mls v8.4S, v15.4S, v28.4S           // ...*...........................
        // add v17.4S, v17.4S, v8.4S           // ...*...........................
        // srshr v16.4S, v17.4S, #28           // ...*...........................
        // mls v17.4S, v16.4S, v28.4S          // ...*...........................
        // str q17, [x6]                       // ....*..........................

        slothy_zone0_end:
    add x5, x5, #32
    add x6, x6, #16
    subs x9, x9, #1
    b.ne .Lwntt_unpack_a
    ret
.p2align 5
.Lwntt_unpack_b:

    // Fold unsigned words and include the Montgomery, length and CRT weights once.
        slothy_zone1_begin:
                                              // Instructions:    13
                                              // Expected cycles: 3
                                              // Expected IPC:    4.33
                                              //
                                              // ----- cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|----
        ld2 {v12.4S, v13.4S}, [x5]            // *............................. // @slothy:reads=["ntt_x5_0", "ntt_x5_16"]
        ushr v8.4S, v12.4S, #28               // *.............................
        mls v12.4S, v8.4S, v28.4S             // *.............................
        ushr v4.4S, v13.4S, #28               // *.............................
        ldp q11, q3, [x7, #192]               // .*............................
        mls v13.4S, v4.4S, v28.4S             // .*............................
        sqrdmulh v16.4S, v13.4S, v3.4S        // .*............................
        mul v15.4S, v13.4S, v11.4S            // .*............................
        mls v15.4S, v16.4S, v28.4S            // ..*...........................
        add v21.4S, v12.4S, v15.4S            // ..*...........................
        srshr v8.4S, v21.4S, #28              // ..*...........................
        mls v21.4S, v8.4S, v28.4S             // ..*...........................
        str q21, [x6]                         // ...*.......................... // @slothy:writes=["ntt_x6_0"]

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ld2 {v12.4S, v13.4S}, [x5]          // *..............................
        // ushr v8.4S, v12.4S, #28             // *..............................
        // mls v12.4S, v8.4S, v28.4S           // *..............................
        // ushr v4.4S, v13.4S, #28             // *..............................
        // mls v13.4S, v4.4S, v28.4S           // .*.............................
        // ldp q11, q3, [x7, #192]             // .*.............................
        // mul v15.4S, v13.4S, v11.4S          // .*.............................
        // sqrdmulh v16.4S, v13.4S, v3.4S      // .*.............................
        // mls v15.4S, v16.4S, v28.4S          // ..*............................
        // add v21.4S, v12.4S, v15.4S          // ..*............................
        // srshr v8.4S, v21.4S, #28            // ..*............................
        // mls v21.4S, v8.4S, v28.4S           // ..*............................
        // str q21, [x6]                       // ...*...........................

        slothy_zone1_end:
    add x5, x5, #32
    add x6, x6, #16
    subs x9, x9, #1
    b.ne .Lwntt_unpack_b
    ret
.p2align 5
.Lwntt_forward_three:

    // DIF with implicit padding or DIT with the reciprocal three-row rotation.
        slothy_zone2_begin:
                                              // Instructions:    20
                                              // Expected cycles: 5
                                              // Expected IPC:    4.00
                                              //
                                              // ----- cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|----
        ldr q5, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q4, [x8]                          // *............................. // @slothy:reads=["ntt_x8_0"]
        ldp q0, q19, [x7, #0]                 // *.............................
        ldp q1, q2, [x7, #32]                 // *.............................
        sqrdmulh v17.4S, v4.4S, v31.4S        // .*............................
        add v11.4S, v5.4S, v4.4S              // .*............................
        mul v20.4S, v4.4S, v30.4S             // .*............................
        sub v23.4S, v5.4S, v4.4S              // .*............................
        mls v20.4S, v17.4S, v28.4S            // ..*...........................
        sub v13.4S, v23.4S, v20.4S            // ..*...........................
        add v3.4S, v5.4S, v20.4S              // ..*...........................
        sqrdmulh v22.4S, v3.4S, v19.4S        // ..*...........................
        sqrdmulh v14.4S, v13.4S, v2.4S        // ...*..........................
        mul v21.4S, v13.4S, v1.4S             // ...*..........................
        mul v7.4S, v3.4S, v0.4S               // ...*..........................
        str q11, [x5]                         // ...*.......................... // @slothy:writes=["ntt_x5_0"]
        mls v7.4S, v22.4S, v28.4S             // ....*.........................
        mls v21.4S, v14.4S, v28.4S            // ....*.........................
        str q7, [x8]                          // ....*......................... // @slothy:writes=["ntt_x8_0"]
        str q21, [x10]                        // ....*......................... // @slothy:writes=["ntt_x10_0"]

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ldr q5, [x5]                        // *..............................
        // ldp q0, q19, [x7, #0]               // *..............................
        // ldp q1, q2, [x7, #32]               // *..............................
        // ldr q4, [x8]                        // *..............................
        // mul v20.4S, v4.4S, v30.4S           // .*.............................
        // sqrdmulh v17.4S, v4.4S, v31.4S      // .*.............................
        // mls v20.4S, v17.4S, v28.4S          // ..*............................
        // add v11.4S, v5.4S, v4.4S            // .*.............................
        // add v3.4S, v5.4S, v20.4S            // ..*............................
        // mul v7.4S, v3.4S, v0.4S             // ...*...........................
        // sqrdmulh v22.4S, v3.4S, v19.4S      // ..*............................
        // mls v7.4S, v22.4S, v28.4S           // ....*..........................
        // sub v23.4S, v5.4S, v4.4S            // .*.............................
        // sub v13.4S, v23.4S, v20.4S          // ..*............................
        // mul v21.4S, v13.4S, v1.4S           // ...*...........................
        // sqrdmulh v14.4S, v13.4S, v2.4S      // ...*...........................
        // mls v21.4S, v14.4S, v28.4S          // ....*..........................
        // str q11, [x5]                       // ...*...........................
        // str q7, [x8]                        // ....*..........................
        // str q21, [x10]                      // ....*..........................

        slothy_zone2_end:
    add x5, x5, #16
    add x8, x8, #16
    add x10, x10, #16
    add x7, x7, #64
    cmp x7, x13
    csel x7, x12, x7, eq
    subs x9, x9, #1
    b.ne .Lwntt_forward_three
    ret
.p2align 5
.Lwntt_forward_one:

    // DIF with implicit padding or DIT with the reciprocal three-row rotation.
        slothy_zone3_begin:
                                              // Instructions:    11
                                              // Expected cycles: 2
                                              // Expected IPC:    5.50
                                              //
                                              // ----- cycle (expected) ------>
                                              // 0                        25
                                              // |------------------------|----
        ldr q21, [x5]                         // *............................. // @slothy:reads=["ntt_x5_0"]
        ldp q4, q7, [x7, #0]                  // *.............................
        ldp q19, q17, [x7, #32]               // *.............................
        sqrdmulh v2.4S, v21.4S, v7.4S         // *.............................
        mul v20.4S, v21.4S, v4.4S             // .*............................
        mls v20.4S, v2.4S, v28.4S             // .*............................
        sqrdmulh v4.4S, v21.4S, v17.4S        // .*............................
        str q20, [x8]                         // .*............................ // @slothy:writes=["ntt_x8_0"]
        mul v7.4S, v21.4S, v19.4S             // ..*...........................
        mls v7.4S, v4.4S, v28.4S              // ..*...........................
        str q7, [x10]                         // ..*........................... // @slothy:writes=["ntt_x10_0"]

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ldr q21, [x5]                       // *..............................
        // ldp q4, q7, [x7, #0]                // *..............................
        // ldp q19, q17, [x7, #32]             // *..............................
        // mul v20.4S, v21.4S, v4.4S           // .*.............................
        // sqrdmulh v2.4S, v21.4S, v7.4S       // *..............................
        // mls v20.4S, v2.4S, v28.4S           // .*.............................
        // mul v7.4S, v21.4S, v19.4S           // ..*............................
        // sqrdmulh v4.4S, v21.4S, v17.4S      // .*.............................
        // mls v7.4S, v4.4S, v28.4S            // ..*............................
        // str q20, [x8]                       // .*.............................
        // str q7, [x10]                       // ..*............................

        slothy_zone3_end:
    add x5, x5, #16
    add x8, x8, #16
    add x10, x10, #16
    add x7, x7, #64
    cmp x7, x13
    csel x7, x12, x7, eq
    subs x9, x9, #1
    b.ne .Lwntt_forward_one
    ret
.p2align 5
.Lwntt_inverse_three:

    // DIF with implicit padding or DIT with the reciprocal three-row rotation.
        slothy_zone4_begin:
                                               // Instructions:    30
                                               // Expected cycles: 7
                                               // Expected IPC:    4.29
                                               //
                                               // ----- cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|----
        ldr q20, [x5]                          // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q2, [x8]                           // *............................. // @slothy:reads=["ntt_x8_0"]
        ldp q21, q5, [x7, #0]                  // *.............................
        ldp q9, q11, [x7, #32]                 // *.............................
        ldr q23, [x10]                         // .*............................ // @slothy:reads=["ntt_x10_0"]
        mul v7.4S, v2.4S, v21.4S               // .*............................
        sqrdmulh v19.4S, v23.4S, v11.4S        // .*............................
        sqrdmulh v22.4S, v2.4S, v5.4S          // .*............................
        mul v21.4S, v23.4S, v9.4S              // ..*...........................
        mls v21.4S, v19.4S, v28.4S             // ..*...........................
        mls v7.4S, v22.4S, v28.4S              // ..*...........................
        sub v4.4S, v7.4S, v21.4S               // ..*...........................
        sub v3.4S, v20.4S, v7.4S               // ...*..........................
        add v14.4S, v7.4S, v21.4S              // ...*..........................
        sqrdmulh v2.4S, v4.4S, v31.4S          // ...*..........................
        sub v0.4S, v20.4S, v21.4S              // ...*..........................
        add v19.4S, v20.4S, v14.4S             // ....*.........................
        mul v5.4S, v4.4S, v30.4S               // ....*.........................
        mls v5.4S, v2.4S, v28.4S               // ....*.........................
        srshr v14.4S, v19.4S, #28              // ....*.........................
        mls v19.4S, v14.4S, v28.4S             // .....*........................
        add v20.4S, v0.4S, v5.4S               // .....*........................
        sub v7.4S, v3.4S, v5.4S                // .....*........................
        srshr v12.4S, v20.4S, #28              // .....*........................
        str q19, [x5]                          // ......*....................... // @slothy:writes=["ntt_x5_0"]
        srshr v5.4S, v7.4S, #28                // ......*.......................
        mls v20.4S, v12.4S, v28.4S             // ......*.......................
        mls v7.4S, v5.4S, v28.4S               // ......*.......................
        str q20, [x10]                         // .......*...................... // @slothy:writes=["ntt_x10_0"]
        str q7, [x8]                           // .......*...................... // @slothy:writes=["ntt_x8_0"]

                                                // ------ cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|-----
        // ldr q20, [x5]                        // *..............................
        // ldp q21, q5, [x7, #0]                // *..............................
        // ldp q9, q11, [x7, #32]               // *..............................
        // ldr q2, [x8]                         // *..............................
        // mul v7.4S, v2.4S, v21.4S             // .*.............................
        // sqrdmulh v22.4S, v2.4S, v5.4S        // .*.............................
        // mls v7.4S, v22.4S, v28.4S            // ..*............................
        // ldr q23, [x10]                       // .*.............................
        // mul v21.4S, v23.4S, v9.4S            // ..*............................
        // sqrdmulh v19.4S, v23.4S, v11.4S      // .*.............................
        // mls v21.4S, v19.4S, v28.4S           // ..*............................
        // sub v4.4S, v7.4S, v21.4S             // ..*............................
        // mul v5.4S, v4.4S, v30.4S             // ....*..........................
        // sqrdmulh v2.4S, v4.4S, v31.4S        // ...*...........................
        // mls v5.4S, v2.4S, v28.4S             // ....*..........................
        // add v14.4S, v7.4S, v21.4S            // ...*...........................
        // add v19.4S, v20.4S, v14.4S           // ....*..........................
        // sub v3.4S, v20.4S, v7.4S             // ...*...........................
        // sub v7.4S, v3.4S, v5.4S              // .....*.........................
        // sub v0.4S, v20.4S, v21.4S            // ...*...........................
        // add v20.4S, v0.4S, v5.4S             // .....*.........................
        // srshr v14.4S, v19.4S, #28            // ....*..........................
        // mls v19.4S, v14.4S, v28.4S           // .....*.........................
        // srshr v5.4S, v7.4S, #28              // ......*........................
        // mls v7.4S, v5.4S, v28.4S             // ......*........................
        // srshr v12.4S, v20.4S, #28            // .....*.........................
        // mls v20.4S, v12.4S, v28.4S           // ......*........................
        // str q19, [x5]                        // ......*........................
        // str q7, [x8]                         // .......*.......................
        // str q20, [x10]                       // .......*.......................

        slothy_zone4_end:
    add x5, x5, #16
    add x8, x8, #16
    add x10, x10, #16
    add x7, x7, #64
    cmp x7, x13
    csel x7, x12, x7, eq
    subs x9, x9, #1
    b.ne .Lwntt_inverse_three
    ret
.p2align 5
.Lwntt_forward4:
    mov x12, x7
.Lwntt_forward4_group:
    add x8, x5, x6
    add x10, x8, x6
    add x11, x10, x6
    mov x7, x12
    mov x13, x6
.Lwntt_forward4_loop:

    // Transform four columns in each row group with fixed public spans.
        slothy_zone5_begin:
                                               // Instructions:    33
                                               // Expected cycles: 8
                                               // Expected IPC:    4.12
                                               //
                                               // ----- cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|----
        ldr q20, [x8]                          // *............................. // @slothy:reads=["ntt_x8_0"]
        ldr q21, [x11]                         // *............................. // @slothy:reads=["ntt_x11_0"]
        ldr q5, [x10]                          // *............................. // @slothy:reads=["ntt_x10_0"]
        ldr q7, [x5]                           // *............................. // @slothy:reads=["ntt_x5_0"]
        ldp q17, q22, [x7, #32]                // .*............................
        ldp q6, q11, [x7, #64]                 // .*............................
        add v19.4S, v20.4S, v21.4S             // .*............................
        ldp q8, q2, [x7, #0]                   // .*............................
        sub v3.4S, v20.4S, v21.4S              // ..*...........................
        sub v4.4S, v7.4S, v5.4S                // ..*...........................
        add v13.4S, v7.4S, v5.4S               // ..*...........................
        sqrdmulh v5.4S, v3.4S, v27.4S          // ..*...........................
        add v20.4S, v13.4S, v19.4S             // ...*..........................
        mul v7.4S, v3.4S, v26.4S               // ...*..........................
        sub v1.4S, v13.4S, v19.4S              // ...*..........................
        mls v7.4S, v5.4S, v28.4S               // ...*..........................
        mul v21.4S, v1.4S, v8.4S               // ....*.........................
        add v10.4S, v4.4S, v7.4S               // ....*.........................
        sqrdmulh v12.4S, v10.4S, v22.4S        // ....*.........................
        sub v19.4S, v4.4S, v7.4S               // ....*.........................
        sqrdmulh v7.4S, v1.4S, v2.4S           // .....*........................
        srshr v1.4S, v20.4S, #28               // .....*........................
        mls v20.4S, v1.4S, v28.4S              // .....*........................
        sqrdmulh v3.4S, v19.4S, v11.4S         // .....*........................
        mls v21.4S, v7.4S, v28.4S              // ......*.......................
        str q20, [x5]                          // ......*....................... // @slothy:writes=["ntt_x5_0"]
        mul v5.4S, v19.4S, v6.4S               // ......*.......................
        mul v7.4S, v10.4S, v17.4S              // ......*.......................
        str q21, [x8]                          // .......*...................... // @slothy:writes=["ntt_x8_0"]
        mls v7.4S, v12.4S, v28.4S              // .......*......................
        mls v5.4S, v3.4S, v28.4S               // .......*......................
        str q7, [x10]                          // .......*...................... // @slothy:writes=["ntt_x10_0"]
        str q5, [x11]                          // ........*..................... // @slothy:writes=["ntt_x11_0"]

                                                // ------ cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|-----
        // ldr q7, [x5]                         // *..............................
        // ldr q20, [x8]                        // *..............................
        // ldr q5, [x10]                        // *..............................
        // ldr q21, [x11]                       // *..............................
        // ldp q8, q2, [x7, #0]                 // .*.............................
        // ldp q17, q22, [x7, #32]              // .*.............................
        // ldp q6, q11, [x7, #64]               // .*.............................
        // add v13.4S, v7.4S, v5.4S             // ..*............................
        // add v19.4S, v20.4S, v21.4S           // .*.............................
        // sub v4.4S, v7.4S, v5.4S              // ..*............................
        // sub v3.4S, v20.4S, v21.4S            // ..*............................
        // mul v7.4S, v3.4S, v26.4S             // ...*...........................
        // sqrdmulh v5.4S, v3.4S, v27.4S        // ..*............................
        // mls v7.4S, v5.4S, v28.4S             // ...*...........................
        // add v20.4S, v13.4S, v19.4S           // ...*...........................
        // sub v1.4S, v13.4S, v19.4S            // ...*...........................
        // add v10.4S, v4.4S, v7.4S             // ....*..........................
        // sub v19.4S, v4.4S, v7.4S             // ....*..........................
        // mul v21.4S, v1.4S, v8.4S             // ....*..........................
        // sqrdmulh v7.4S, v1.4S, v2.4S         // .....*.........................
        // mls v21.4S, v7.4S, v28.4S            // ......*........................
        // mul v7.4S, v10.4S, v17.4S            // ......*........................
        // sqrdmulh v12.4S, v10.4S, v22.4S      // ....*..........................
        // mls v7.4S, v12.4S, v28.4S            // .......*.......................
        // mul v5.4S, v19.4S, v6.4S             // ......*........................
        // sqrdmulh v3.4S, v19.4S, v11.4S       // .....*.........................
        // mls v5.4S, v3.4S, v28.4S             // .......*.......................
        // srshr v1.4S, v20.4S, #28             // .....*.........................
        // mls v20.4S, v1.4S, v28.4S            // .....*.........................
        // str q20, [x5]                        // ......*........................
        // str q21, [x8]                        // .......*.......................
        // str q7, [x10]                        // .......*.......................
        // str q5, [x11]                        // ........*......................

        slothy_zone5_end:
    add x5, x5, #16
    add x8, x8, #16
    add x10, x10, #16
    add x11, x11, #16
    add x7, x7, #96
    subs x13, x13, #16
    b.ne .Lwntt_forward4_loop
    mov x5, x11
    subs x9, x9, #1
    b.ne .Lwntt_forward4_group
    ret
.p2align 5
.Lwntt_inverse4:
    mov x12, x7
.Lwntt_inverse4_group:
    add x8, x5, x6
    add x10, x8, x6
    add x11, x10, x6
    mov x7, x12
    mov x13, x6
.Lwntt_inverse4_loop:

    // Transform four columns in each row group with fixed public spans.
        slothy_zone6_begin:
                                               // Instructions:    31
                                               // Expected cycles: 7
                                               // Expected IPC:    4.43
                                               //
                                               // ----- cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|----
        ldp q11, q14, [x7, #0]                 // *.............................
        ldr q2, [x11]                          // *............................. // @slothy:reads=["ntt_x11_0"]
        ldr q19, [x8]                          // *............................. // @slothy:reads=["ntt_x8_0"]
        ldp q3, q1, [x7, #64]                  // *.............................
        ldr q21, [x10]                         // .*............................ // @slothy:reads=["ntt_x10_0"]
        ldr q5, [x5]                           // .*............................ // @slothy:reads=["ntt_x5_0"]
        sqrdmulh v22.4S, v19.4S, v14.4S        // .*............................
        ldp q7, q10, [x7, #32]                 // .*............................
        mul v20.4S, v19.4S, v11.4S             // ..*...........................
        sqrdmulh v17.4S, v21.4S, v10.4S        // ..*...........................
        mls v20.4S, v22.4S, v28.4S             // ..*...........................
        sqrdmulh v22.4S, v2.4S, v1.4S          // ..*...........................
        mul v7.4S, v21.4S, v7.4S               // ...*..........................
        mul v21.4S, v2.4S, v3.4S               // ...*..........................
        add v3.4S, v5.4S, v20.4S               // ...*..........................
        mls v7.4S, v17.4S, v28.4S              // ...*..........................
        sub v5.4S, v5.4S, v20.4S               // ....*.........................
        mls v21.4S, v22.4S, v28.4S             // ....*.........................
        sub v11.4S, v7.4S, v21.4S              // ....*.........................
        add v1.4S, v7.4S, v21.4S               // ....*.........................
        add v8.4S, v3.4S, v1.4S                // .....*........................
        sqrdmulh v13.4S, v11.4S, v25.4S        // .....*........................
        sub v10.4S, v3.4S, v1.4S               // .....*........................
        str q8, [x5]                           // .....*........................ // @slothy:writes=["ntt_x5_0"]
        mul v7.4S, v11.4S, v24.4S              // ......*.......................
        str q10, [x10]                         // ......*....................... // @slothy:writes=["ntt_x10_0"]
        mls v7.4S, v13.4S, v28.4S              // ......*.......................
        add v6.4S, v5.4S, v7.4S                // ......*.......................
        sub v7.4S, v5.4S, v7.4S                // .......*......................
        str q7, [x11]                          // .......*...................... // @slothy:writes=["ntt_x11_0"]
        str q6, [x8]                           // .......*...................... // @slothy:writes=["ntt_x8_0"]

                                                // ------ cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|-----
        // ldr q5, [x5]                         // .*.............................
        // ldr q19, [x8]                        // *..............................
        // ldr q21, [x10]                       // .*.............................
        // ldr q2, [x11]                        // *..............................
        // ldp q11, q14, [x7, #0]               // *..............................
        // ldp q7, q10, [x7, #32]               // .*.............................
        // ldp q3, q1, [x7, #64]                // *..............................
        // mul v20.4S, v19.4S, v11.4S           // ..*............................
        // sqrdmulh v22.4S, v19.4S, v14.4S      // .*.............................
        // mls v20.4S, v22.4S, v28.4S           // ..*............................
        // mul v7.4S, v21.4S, v7.4S             // ...*...........................
        // sqrdmulh v17.4S, v21.4S, v10.4S      // ..*............................
        // mls v7.4S, v17.4S, v28.4S            // ...*...........................
        // mul v21.4S, v2.4S, v3.4S             // ...*...........................
        // sqrdmulh v22.4S, v2.4S, v1.4S        // ..*............................
        // mls v21.4S, v22.4S, v28.4S           // ....*..........................
        // add v3.4S, v5.4S, v20.4S             // ...*...........................
        // add v1.4S, v7.4S, v21.4S             // ....*..........................
        // sub v5.4S, v5.4S, v20.4S             // ....*..........................
        // sub v11.4S, v7.4S, v21.4S            // ....*..........................
        // mul v7.4S, v11.4S, v24.4S            // ......*........................
        // sqrdmulh v13.4S, v11.4S, v25.4S      // .....*.........................
        // mls v7.4S, v13.4S, v28.4S            // ......*........................
        // add v8.4S, v3.4S, v1.4S              // .....*.........................
        // add v6.4S, v5.4S, v7.4S              // ......*........................
        // sub v10.4S, v3.4S, v1.4S             // .....*.........................
        // sub v7.4S, v5.4S, v7.4S              // .......*.......................
        // str q8, [x5]                         // .....*.........................
        // str q6, [x8]                         // .......*.......................
        // str q10, [x10]                       // ......*........................
        // str q7, [x11]                        // .......*.......................

        slothy_zone6_end:
    add x5, x5, #16
    add x8, x8, #16
    add x10, x10, #16
    add x11, x11, #16
    add x7, x7, #96
    subs x13, x13, #16
    b.ne .Lwntt_inverse4_loop
    mov x5, x11
    subs x9, x9, #1
    b.ne .Lwntt_inverse4_group
    ret
.p2align 5
.Lwntt_inverse4_last:
    mov x12, x7
.Lwntt_inverse4_last_group:
    add x8, x5, x6
    add x10, x8, x6
    add x11, x10, x6
    mov x7, x12
    mov x13, x6
.Lwntt_inverse4_last_loop:

    // Transform four columns in each row group with fixed public spans.
        slothy_zone7_begin:
                                               // Instructions:    39
                                               // Expected cycles: 9
                                               // Expected IPC:    4.33
                                               //
                                               // ----- cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|----
        ldr q17, [x8]                          // *............................. // @slothy:reads=["ntt_x8_0"]
        ldr q5, [x11]                          // *............................. // @slothy:reads=["ntt_x11_0"]
        ldp q13, q7, [x7, #0]                  // *.............................
        ldp q3, q23, [x7, #64]                 // *.............................
        ldp q21, q9, [x7, #32]                 // .*............................
        ldr q2, [x5]                           // .*............................ // @slothy:reads=["ntt_x5_0"]
        ldr q11, [x10]                         // .*............................ // @slothy:reads=["ntt_x10_0"]
        sqrdmulh v7.4S, v17.4S, v7.4S          // .*............................
        mul v20.4S, v17.4S, v13.4S             // ..*...........................
        sqrdmulh v10.4S, v5.4S, v23.4S         // ..*...........................
        mls v20.4S, v7.4S, v28.4S              // ..*...........................
        mul v7.4S, v11.4S, v21.4S              // ..*...........................
        sqrdmulh v11.4S, v11.4S, v9.4S         // ...*..........................
        add v13.4S, v2.4S, v20.4S              // ...*..........................
        mls v7.4S, v11.4S, v28.4S              // ...*..........................
        sub v17.4S, v2.4S, v20.4S              // ...*..........................
        mul v21.4S, v5.4S, v3.4S               // ....*.........................
        mls v21.4S, v10.4S, v28.4S             // ....*.........................
        add v14.4S, v7.4S, v21.4S              // ....*.........................
        sub v21.4S, v7.4S, v21.4S              // ....*.........................
        sub v5.4S, v13.4S, v14.4S              // .....*........................
        sqrdmulh v20.4S, v21.4S, v25.4S        // .....*........................
        mul v7.4S, v21.4S, v24.4S              // .....*........................
        mls v7.4S, v20.4S, v28.4S              // .....*........................
        add v20.4S, v13.4S, v14.4S             // ......*.......................
        srshr v9.4S, v20.4S, #28               // ......*.......................
        mls v20.4S, v9.4S, v28.4S              // ......*.......................
        add v19.4S, v17.4S, v7.4S              // ......*.......................
        sub v21.4S, v17.4S, v7.4S              // .......*......................
        srshr v4.4S, v19.4S, #28               // .......*......................
        str q20, [x5]                          // .......*...................... // @slothy:writes=["ntt_x5_0"]
        mls v19.4S, v4.4S, v28.4S              // .......*......................
        srshr v23.4S, v21.4S, #28              // ........*.....................
        mls v21.4S, v23.4S, v28.4S             // ........*.....................
        str q19, [x8]                          // ........*..................... // @slothy:writes=["ntt_x8_0"]
        srshr v19.4S, v5.4S, #28               // ........*.....................
        str q21, [x11]                         // .........*.................... // @slothy:writes=["ntt_x11_0"]
        mls v5.4S, v19.4S, v28.4S              // .........*....................
        str q5, [x10]                          // .........*.................... // @slothy:writes=["ntt_x10_0"]

                                                // ------ cycle (expected) ------>
                                                // 0                        25
                                                // |------------------------|-----
        // ldr q2, [x5]                         // .*.............................
        // ldr q17, [x8]                        // *..............................
        // ldr q11, [x10]                       // .*.............................
        // ldr q5, [x11]                        // *..............................
        // ldp q13, q7, [x7, #0]                // *..............................
        // ldp q21, q9, [x7, #32]               // .*.............................
        // ldp q3, q23, [x7, #64]               // *..............................
        // mul v20.4S, v17.4S, v13.4S           // ..*............................
        // sqrdmulh v7.4S, v17.4S, v7.4S        // .*.............................
        // mls v20.4S, v7.4S, v28.4S            // ..*............................
        // mul v7.4S, v11.4S, v21.4S            // ..*............................
        // sqrdmulh v11.4S, v11.4S, v9.4S       // ...*...........................
        // mls v7.4S, v11.4S, v28.4S            // ...*...........................
        // mul v21.4S, v5.4S, v3.4S             // ....*..........................
        // sqrdmulh v10.4S, v5.4S, v23.4S       // ..*............................
        // mls v21.4S, v10.4S, v28.4S           // ....*..........................
        // add v13.4S, v2.4S, v20.4S            // ...*...........................
        // add v14.4S, v7.4S, v21.4S            // ....*..........................
        // sub v17.4S, v2.4S, v20.4S            // ...*...........................
        // sub v21.4S, v7.4S, v21.4S            // ....*..........................
        // mul v7.4S, v21.4S, v24.4S            // .....*.........................
        // sqrdmulh v20.4S, v21.4S, v25.4S      // .....*.........................
        // mls v7.4S, v20.4S, v28.4S            // .....*.........................
        // add v20.4S, v13.4S, v14.4S           // ......*........................
        // add v19.4S, v17.4S, v7.4S            // ......*........................
        // sub v5.4S, v13.4S, v14.4S            // .....*.........................
        // sub v21.4S, v17.4S, v7.4S            // .......*.......................
        // srshr v9.4S, v20.4S, #28             // ......*........................
        // mls v20.4S, v9.4S, v28.4S            // ......*........................
        // str q20, [x5]                        // .......*.......................
        // srshr v4.4S, v19.4S, #28             // .......*.......................
        // mls v19.4S, v4.4S, v28.4S            // .......*.......................
        // str q19, [x8]                        // ........*......................
        // srshr v19.4S, v5.4S, #28             // ........*......................
        // mls v5.4S, v19.4S, v28.4S            // .........*.....................
        // str q5, [x10]                        // .........*.....................
        // srshr v23.4S, v21.4S, #28            // ........*......................
        // mls v21.4S, v23.4S, v28.4S           // ........*......................
        // str q21, [x11]                       // .........*.....................

        slothy_zone7_end:
    add x5, x5, #16
    add x8, x8, #16
    add x10, x10, #16
    add x11, x11, #16
    add x7, x7, #96
    subs x13, x13, #16
    b.ne .Lwntt_inverse4_last_loop
    mov x5, x11
    subs x9, x9, #1
    b.ne .Lwntt_inverse4_last_group
    ret
.p2align 5
.Lwntt_spectral_four:

    // Replace the last DFT and its inverse by four cyclic dots over each twisted vector.
        slothy_zone8_begin:
                                                  // Instructions:    76
                                                  // Expected cycles: 19
                                                  // Expected IPC:    4.00
                                                  //
                                                  // ----- cycle (expected) ------>
                                                  // 0                        25
                                                  // |------------------------|----
        ldr q17, [x5]                             // *............................. // @slothy:reads=["ntt_x5_0"]
        ldr q3, [x8]                              // *............................. // @slothy:reads=["ntt_x8_0"]
        smull v20.2D, v3.2S, v17.S[0]             // *.............................
        ext v22.16B, v3.16B, v3.16B, #12          // *.............................
        smull2 v7.2D, v3.4S, v17.S[0]             // .*............................
        ext v11.16B, v3.16B, v3.16B, #4           // .*............................
        smlal v20.2D, v22.2S, v17.S[1]            // .*............................
        smlal2 v7.2D, v22.4S, v17.S[1]            // .*............................
        ext v22.16B, v3.16B, v3.16B, #8           // ..*...........................
        smlal v20.2D, v22.2S, v17.S[2]            // ..*...........................
        smlal2 v7.2D, v22.4S, v17.S[2]            // ..*...........................
        smlal v20.2D, v11.2S, v17.S[3]            // ..*...........................
        smlal2 v7.2D, v11.4S, v17.S[3]            // ...*..........................
        ldr q11, [x5, #16]                        // ...*.......................... // @slothy:reads=["ntt_x5_16"]
        uzp1 v13.4S, v20.4S, v7.4S                // ...*..........................
        mul v17.4S, v13.4S, v29.4S                // ...*..........................
        ldr q21, [x5, #32]                        // ....*......................... // @slothy:reads=["ntt_x5_32"]
        smlsl v20.2D, v17.2S, v28.2S              // ....*.........................
        smlsl2 v7.2D, v17.4S, v28.4S              // ....*.........................
        uzp2 v13.4S, v20.4S, v7.4S                // ....*.........................
        ldr q20, [x8, #16]                        // .....*........................ // @slothy:reads=["ntt_x8_16"]
        str q13, [x5]                             // .....*........................ // @slothy:writes=["ntt_x5_0"]
        smull v7.2D, v20.2S, v11.S[0]             // .....*........................
        ext v15.16B, v20.16B, v20.16B, #12        // .....*........................
        smull2 v5.2D, v20.4S, v11.S[0]            // ......*.......................
        ext v13.16B, v20.16B, v20.16B, #8         // ......*.......................
        ext v6.16B, v20.16B, v20.16B, #4          // ......*.......................
        smlal v7.2D, v15.2S, v11.S[1]             // ......*.......................
        ldr q2, [x8, #32]                         // .......*...................... // @slothy:reads=["ntt_x8_32"]
        smlal v7.2D, v13.2S, v11.S[2]             // .......*......................
        smlal v7.2D, v6.2S, v11.S[3]              // .......*......................
        smlal2 v5.2D, v15.4S, v11.S[1]            // .......*......................
        smlal2 v5.2D, v13.4S, v11.S[2]            // ........*.....................
        ext v0.16B, v2.16B, v2.16B, #8            // ........*.....................
        smlal2 v5.2D, v6.4S, v11.S[3]             // ........*.....................
        ext v6.16B, v2.16B, v2.16B, #4            // ........*.....................
        smull2 v19.2D, v2.4S, v21.S[0]            // .........*....................
        uzp1 v13.4S, v7.4S, v5.4S                 // .........*....................
        mul v22.4S, v13.4S, v29.4S                // .........*....................
        ext v13.16B, v2.16B, v2.16B, #12          // .........*....................
        smlal2 v19.2D, v13.4S, v21.S[1]           // ..........*...................
        smlsl v7.2D, v22.2S, v28.2S               // ..........*...................
        smlsl2 v5.2D, v22.4S, v28.4S              // ..........*...................
        smlal2 v19.2D, v0.4S, v21.S[2]            // ..........*...................
        smlal2 v19.2D, v6.4S, v21.S[3]            // ...........*..................
        uzp2 v18.4S, v7.4S, v5.4S                 // ...........*..................
        smull v7.2D, v2.2S, v21.S[0]              // ...........*..................
        str q18, [x5, #16]                        // ...........*.................. // @slothy:writes=["ntt_x5_16"]
        ldr q18, [x8, #48]                        // ............*................. // @slothy:reads=["ntt_x8_48"]
        smlal v7.2D, v13.2S, v21.S[1]             // ............*.................
        smlal v7.2D, v0.2S, v21.S[2]              // ............*.................
        smlal v7.2D, v6.2S, v21.S[3]              // ............*.................
        ldr q6, [x5, #48]                         // .............*................ // @slothy:reads=["ntt_x5_48"]
        ext v11.16B, v18.16B, v18.16B, #12        // .............*................
        uzp1 v17.4S, v7.4S, v19.4S                // .............*................
        mul v17.4S, v17.4S, v29.4S                // .............*................
        smull v21.2D, v18.2S, v6.S[0]             // ..............*...............
        smull2 v2.2D, v18.4S, v6.S[0]             // ..............*...............
        smlsl v7.2D, v17.2S, v28.2S               // ..............*...............
        smlsl2 v19.2D, v17.4S, v28.4S             // ..............*...............
        ext v17.16B, v18.16B, v18.16B, #4         // ...............*..............
        smlal v21.2D, v11.2S, v6.S[1]             // ...............*..............
        smlal2 v2.2D, v11.4S, v6.S[1]             // ...............*..............
        uzp2 v14.4S, v7.4S, v19.4S                // ...............*..............
        ext v7.16B, v18.16B, v18.16B, #8          // ................*.............
        str q14, [x5, #32]                        // ................*............. // @slothy:writes=["ntt_x5_32"]
        smlal v21.2D, v7.2S, v6.S[2]              // ................*.............
        smlal2 v2.2D, v7.4S, v6.S[2]              // ................*.............
        smlal v21.2D, v17.2S, v6.S[3]             // .................*............
        smlal2 v2.2D, v17.4S, v6.S[3]             // .................*............
        uzp1 v0.4S, v21.4S, v2.4S                 // .................*............
        mul v22.4S, v0.4S, v29.4S                 // .................*............
        smlsl v21.2D, v22.2S, v28.2S              // ..................*...........
        smlsl2 v2.2D, v22.4S, v28.4S              // ..................*...........
        uzp2 v13.4S, v21.4S, v2.4S                // ..................*...........
        str q13, [x5, #48]                        // ..................*........... // @slothy:writes=["ntt_x5_48"]

                                                   // ------ cycle (expected) ------>
                                                   // 0                        25
                                                   // |------------------------|-----
        // ldr q17, [x5]                           // *..............................
        // ldr q3, [x8]                            // *..............................
        // smull v20.2D, v3.2S, v17.S[0]           // *..............................
        // smull2 v7.2D, v3.4S, v17.S[0]           // .*.............................
        // ext v22.16B, v3.16B, v3.16B, #12        // *..............................
        // smlal v20.2D, v22.2S, v17.S[1]          // .*.............................
        // smlal2 v7.2D, v22.4S, v17.S[1]          // .*.............................
        // ext v22.16B, v3.16B, v3.16B, #8         // ..*............................
        // smlal v20.2D, v22.2S, v17.S[2]          // ..*............................
        // smlal2 v7.2D, v22.4S, v17.S[2]          // ..*............................
        // ext v11.16B, v3.16B, v3.16B, #4         // .*.............................
        // smlal v20.2D, v11.2S, v17.S[3]          // ..*............................
        // smlal2 v7.2D, v11.4S, v17.S[3]          // ...*...........................
        // uzp1 v13.4S, v20.4S, v7.4S              // ...*...........................
        // mul v17.4S, v13.4S, v29.4S              // ...*...........................
        // smlsl v20.2D, v17.2S, v28.2S            // ....*..........................
        // smlsl2 v7.2D, v17.4S, v28.4S            // ....*..........................
        // uzp2 v13.4S, v20.4S, v7.4S              // ....*..........................
        // str q13, [x5]                           // .....*.........................
        // ldr q11, [x5, #16]                      // ...*...........................
        // ldr q20, [x8, #16]                      // .....*.........................
        // smull v7.2D, v20.2S, v11.S[0]           // .....*.........................
        // smull2 v5.2D, v20.4S, v11.S[0]          // ......*........................
        // ext v15.16B, v20.16B, v20.16B, #12      // .....*.........................
        // smlal v7.2D, v15.2S, v11.S[1]           // ......*........................
        // smlal2 v5.2D, v15.4S, v11.S[1]          // .......*.......................
        // ext v13.16B, v20.16B, v20.16B, #8       // ......*........................
        // smlal v7.2D, v13.2S, v11.S[2]           // .......*.......................
        // smlal2 v5.2D, v13.4S, v11.S[2]          // ........*......................
        // ext v6.16B, v20.16B, v20.16B, #4        // ......*........................
        // smlal v7.2D, v6.2S, v11.S[3]            // .......*.......................
        // smlal2 v5.2D, v6.4S, v11.S[3]           // ........*......................
        // uzp1 v13.4S, v7.4S, v5.4S               // .........*.....................
        // mul v22.4S, v13.4S, v29.4S              // .........*.....................
        // smlsl v7.2D, v22.2S, v28.2S             // ..........*....................
        // smlsl2 v5.2D, v22.4S, v28.4S            // ..........*....................
        // uzp2 v18.4S, v7.4S, v5.4S               // ...........*...................
        // str q18, [x5, #16]                      // ...........*...................
        // ldr q21, [x5, #32]                      // ....*..........................
        // ldr q2, [x8, #32]                       // .......*.......................
        // smull v7.2D, v2.2S, v21.S[0]            // ...........*...................
        // smull2 v19.2D, v2.4S, v21.S[0]          // .........*.....................
        // ext v13.16B, v2.16B, v2.16B, #12        // .........*.....................
        // smlal v7.2D, v13.2S, v21.S[1]           // ............*..................
        // smlal2 v19.2D, v13.4S, v21.S[1]         // ..........*....................
        // ext v0.16B, v2.16B, v2.16B, #8          // ........*......................
        // smlal v7.2D, v0.2S, v21.S[2]            // ............*..................
        // smlal2 v19.2D, v0.4S, v21.S[2]          // ..........*....................
        // ext v6.16B, v2.16B, v2.16B, #4          // ........*......................
        // smlal v7.2D, v6.2S, v21.S[3]            // ............*..................
        // smlal2 v19.2D, v6.4S, v21.S[3]          // ...........*...................
        // uzp1 v17.4S, v7.4S, v19.4S              // .............*.................
        // mul v17.4S, v17.4S, v29.4S              // .............*.................
        // smlsl v7.2D, v17.2S, v28.2S             // ..............*................
        // smlsl2 v19.2D, v17.4S, v28.4S           // ..............*................
        // uzp2 v14.4S, v7.4S, v19.4S              // ...............*...............
        // str q14, [x5, #32]                      // ................*..............
        // ldr q6, [x5, #48]                       // .............*.................
        // ldr q18, [x8, #48]                      // ............*..................
        // smull v21.2D, v18.2S, v6.S[0]           // ..............*................
        // smull2 v2.2D, v18.4S, v6.S[0]           // ..............*................
        // ext v11.16B, v18.16B, v18.16B, #12      // .............*.................
        // smlal v21.2D, v11.2S, v6.S[1]           // ...............*...............
        // smlal2 v2.2D, v11.4S, v6.S[1]           // ...............*...............
        // ext v7.16B, v18.16B, v18.16B, #8        // ................*..............
        // smlal v21.2D, v7.2S, v6.S[2]            // ................*..............
        // smlal2 v2.2D, v7.4S, v6.S[2]            // ................*..............
        // ext v17.16B, v18.16B, v18.16B, #4       // ...............*...............
        // smlal v21.2D, v17.2S, v6.S[3]           // .................*.............
        // smlal2 v2.2D, v17.4S, v6.S[3]           // .................*.............
        // uzp1 v0.4S, v21.4S, v2.4S               // .................*.............
        // mul v22.4S, v0.4S, v29.4S               // .................*.............
        // smlsl v21.2D, v22.2S, v28.2S            // ..................*............
        // smlsl2 v2.2D, v22.4S, v28.4S            // ..................*............
        // uzp2 v13.4S, v21.4S, v2.4S              // ..................*............
        // str q13, [x5, #48]                      // ..................*............

        slothy_zone8_end:
    add x5, x5, #64
    add x8, x8, #64
    subs x9, x9, #1
    b.ne .Lwntt_spectral_four
    ret
.p2align 5
.Lwntt_recover:
    add x1, sp, #0
    add x2, sp, #3072
    add x3, sp, #1, lsl #12
    add x3, x3, #2048
    add x4, sp, #2, lsl #12
    add x4, x4, #1024
    add x5, sp, #3, lsl #12
    mov x7, #0
    mov x8, #0
    mov x9, #0
    mov x6, #192
    adr x10, .Lwntt_crt
.Lwntt_recover_loop:
    ldr q0, [x1], #16
    ldr q1, [x2], #16
    ldr q2, [x3], #16
    ldr q3, [x4], #16
    ldr q4, [x5], #16
    add v5.4s, v0.4s, v1.4s
    add v5.4s, v5.4s, v2.4s
    add v5.4s, v5.4s, v3.4s
    add v5.4s, v5.4s, v4.4s
    srshr v5.4s, v5.4s, #28
    ldr q6, [x10, #0]
    smull v8.2d, v0.2s, v6.2s
    smull2 v9.2d, v0.4s, v6.4s
    ldr q6, [x10, #16]
    smlal v8.2d, v1.2s, v6.2s
    smlal2 v9.2d, v1.4s, v6.4s
    ldr q6, [x10, #32]
    smlal v8.2d, v2.2s, v6.2s
    smlal2 v9.2d, v2.4s, v6.4s
    ldr q6, [x10, #48]
    smlal v8.2d, v3.2s, v6.2s
    smlal2 v9.2d, v3.4s, v6.4s
    ldr q6, [x10, #64]
    smlal v8.2d, v4.2s, v6.2s
    smlal2 v9.2d, v4.4s, v6.4s
    ldr q6, [x10, #80]
    smlal v8.2d, v5.2s, v6.2s
    smlal2 v9.2d, v5.4s, v6.4s
    ldr q6, [x10, #96]
    smull v10.2d, v0.2s, v6.2s
    smull2 v11.2d, v0.4s, v6.4s
    ldr q6, [x10, #112]
    smlal v10.2d, v1.2s, v6.2s
    smlal2 v11.2d, v1.4s, v6.4s
    ldr q6, [x10, #128]
    smlal v10.2d, v2.2s, v6.2s
    smlal2 v11.2d, v2.4s, v6.4s
    ldr q6, [x10, #144]
    smlal v10.2d, v3.2s, v6.2s
    smlal2 v11.2d, v3.4s, v6.4s
    ldr q6, [x10, #160]
    smlal v10.2d, v4.2s, v6.2s
    smlal2 v11.2d, v4.4s, v6.4s
    ldr q6, [x10, #176]
    smlal v10.2d, v5.2s, v6.2s
    smlal2 v11.2d, v5.4s, v6.4s
    ldr q6, [x10, #192]
    smull v12.2d, v0.2s, v6.2s
    smull2 v13.2d, v0.4s, v6.4s
    ldr q6, [x10, #208]
    smlal v12.2d, v1.2s, v6.2s
    smlal2 v13.2d, v1.4s, v6.4s
    ldr q6, [x10, #224]
    smlal v12.2d, v2.2s, v6.2s
    smlal2 v13.2d, v2.4s, v6.4s
    ldr q6, [x10, #240]
    smlal v12.2d, v3.2s, v6.2s
    smlal2 v13.2d, v3.4s, v6.4s
    ldr q6, [x10, #256]
    smlal v12.2d, v4.2s, v6.2s
    smlal2 v13.2d, v4.4s, v6.4s
    ldr q6, [x10, #272]
    smlal v12.2d, v5.2s, v6.2s
    smlal2 v13.2d, v5.4s, v6.4s
    ldr q6, [x10, #288]
    smull v14.2d, v0.2s, v6.2s
    smull2 v15.2d, v0.4s, v6.4s
    ldr q6, [x10, #304]
    smlal v14.2d, v1.2s, v6.2s
    smlal2 v15.2d, v1.4s, v6.4s
    ldr q6, [x10, #320]
    smlal v14.2d, v2.2s, v6.2s
    smlal2 v15.2d, v2.4s, v6.4s
    ldr q6, [x10, #336]
    smlal v14.2d, v3.2s, v6.2s
    smlal2 v15.2d, v3.4s, v6.4s
    ldr q6, [x10, #352]
    smlal v14.2d, v4.2s, v6.2s
    smlal2 v15.2d, v4.4s, v6.4s
    ldr q6, [x10, #368]
    smlal v14.2d, v5.2s, v6.2s
    smlal2 v15.2d, v5.4s, v6.4s
    ldr q6, [x10, #384]
    smull v16.2d, v5.2s, v6.2s
    smull2 v17.2d, v5.4s, v6.4s
    umov x11, v8.d[0]
    umov x12, v10.d[0]
    umov x13, v12.d[0]
    umov x14, v14.d[0]
    umov x15, v16.d[0]
    add x11, x11, x7
    add x12, x12, x8
    add x12, x12, x11, asr #32
    add x13, x13, x9
    bfi x11, x12, #32, #32
    add x7, x13, x12, asr #32
    mov x8, x14
    mov x9, x15
    str x11, [x0], #8
    umov x11, v8.d[1]
    umov x12, v10.d[1]
    umov x13, v12.d[1]
    umov x14, v14.d[1]
    umov x15, v16.d[1]
    add x11, x11, x7
    add x12, x12, x8
    add x12, x12, x11, asr #32
    add x13, x13, x9
    bfi x11, x12, #32, #32
    add x7, x13, x12, asr #32
    mov x8, x14
    mov x9, x15
    str x11, [x0], #8
    umov x11, v9.d[0]
    umov x12, v11.d[0]
    umov x13, v13.d[0]
    umov x14, v15.d[0]
    umov x15, v17.d[0]
    add x11, x11, x7
    add x12, x12, x8
    add x12, x12, x11, asr #32
    add x13, x13, x9
    bfi x11, x12, #32, #32
    add x7, x13, x12, asr #32
    mov x8, x14
    mov x9, x15
    str x11, [x0], #8
    umov x11, v9.d[1]
    umov x12, v11.d[1]
    umov x13, v13.d[1]
    umov x14, v15.d[1]
    umov x15, v17.d[1]
    add x11, x11, x7
    add x12, x12, x8
    add x12, x12, x11, asr #32
    add x13, x13, x9
    bfi x11, x12, #32, #32
    add x7, x13, x12, asr #32
    mov x8, x14
    mov x9, x15
    str x11, [x0], #8
    subs x6, x6, #1
    b.ne .Lwntt_recover_loop
    add sp, sp, #4, lsl #12
    add sp, sp, #2048
    ldp d14, d15, [sp, #48]
    ldp d12, d13, [sp, #32]
    ldp d10, d11, [sp, #16]
    ldp d8, d9, [sp], #64
    ldp x29, x30, [sp], #16
    ret
.size mul24576, .-mul24576
.section .rodata
.p2align 6
.Lwntt_crt:
    .word -1410801663, -1410801663, -1410801663, -1410801663
    .word -1142267903, -1142267903, -1142267903, -1142267903
    .word 1676427265, 1676427265, 1676427265, 1676427265
    .word -605126655, -605126655, -605126655, -605126655
    .word 1005682689, 1005682689, 1005682689, 1005682689
    .word 605560831, 605560831, 605560831, 605560831
    .word -1059878085, -1059878085, -1059878085, -1059878085
    .word 1834884380, 1834884380, 1834884380, 1834884380
    .word -747340165, -747340165, -747340165, -747340165
    .word -20556194, -20556194, -20556194, -20556194
    .word 989615686, 989615686, 989615686, 989615686
    .word 531141294, 531141294, 531141294, 531141294
    .word -1165673607, -1165673607, -1165673607, -1165673607
    .word -1683889422, -1683889422, -1683889422, -1683889422
    .word 2069055631, 2069055631, 2069055631, 2069055631
    .word 1573938645, 1573938645, 1573938645, 1573938645
    .word 1177798065, 1177798065, 1177798065, 1177798065
    .word -186233689, -186233689, -186233689, -186233689
    .word 65167, 65167, 65167, 65167
    .word 65191, 65191, 65191, 65191
    .word 65220, 65220, 65220, 65220
    .word 65256, 65256, 65256, 65256
    .word 65304, 65304, 65304, 65304
    .word 317024319, 317024319, 317024319, 317024319
    .word -4072, -4072, -4072, -4072
.p2align 6
.Lwntt_constants0:
    .word 268369921, 268369921, 268369921, 268369921
    .word 4026597377, 4026597377, 4026597377, 4026597377
    .word -75074761, -75074761, -75074761, -75074761
    .word -600744752, -600744752, -600744752, -600744752
    .word 75074761, 75074761, 75074761, 75074761
    .word 600744752, 600744752, 600744752, 600744752
    .word 32306620, 32306620, 32306620, 32306620
    .word 258516073, 258516073, 258516073, 258516073
    .word -30970945, -30970945, -30970945, -30970945
    .word -247828064, -247828064, -247828064, -247828064
    .word 13311168, 13311168, 13311168, 13311168
    .word 106515348, 106515348, 106515348, 106515348
    .word 1048560, 1048560, 1048560, 1048560
    .word 8390528, 8390528, 8390528, 8390528
.Lwntt_f0_three:
    .word 1, 32306620, -32306621, 1
    .word 8, 258516073, -258516081, 8
    .word 1, -32306621, 32306620, 1
    .word 8, -258516081, 258516073, 8
    .word 32306620, -32306621, 1, 32306620
    .word 258516073, -258516081, 8, 258516073
    .word -32306621, 32306620, 1, -32306621
    .word -258516081, 258516073, 8, -258516081
    .word -32306621, 1, 32306620, -32306621
    .word -258516081, 8, 258516073, -258516081
    .word 32306620, 1, -32306621, 32306620
    .word 258516073, 8, -258516081, 258516073
.Lwntt_f0_256:
    .word 1, -102773617, -47600907, -51997749
    .word 8, -822389712, -380900248, -416083573
    .word 1, 39593842, -102773617, 49823188
    .word 8, 316828085, -822389712, 398682837
    .word 1, 49823188, -51997749, 111284191
    .word 8, 398682837, -416083573, 890490930
    .word -90670588, -73825164, -133035932, 62061822
    .word -725541836, -590745535, -1064547351, 496615818
    .word -47600907, 122985686, -51997749, 66112528
    .word -380900248, 984125749, -416083573, 529029380
    .word -133035932, 128164980, -102579498, -33165861
    .word -1064547351, 1025570220, -820836380, -265391680
    .word -69574326, -102579498, -7802111, -47713731
    .word -556730526, -820836380, -62432130, -381803060
    .word -90670588, 111284191, -73825164, -34809444
    .word -725541836, 890490930, -590745535, -278543555
    .word 87759933, -95727610, -39264098, -124918999
    .word 702250909, -766007891, -314189489, -999596030
    .word 87759933, 83571649, -46265048, -39264098
    .word 702250909, 668736455, -370210766, -314189489
    .word -133035932, 115504656, 62061822, 128164980
    .word -1064547351, 924262895, 496615818, 1025570220
    .word -125976015, 75324254, 99790517, -118939950
    .word -1008054223, 602741183, 798519084, -951751958
    .word -84873119, -84893967, -125976015, 94135184
    .word -679150758, -679317582, -1008054223, 753265372
    .word -69574326, 119224607, -102579498, 120670867
    .word -556730526, 954029770, -820836380, 965602675
    .word -18186460, -121675103, -108349160, 111341228
    .word -145527209, -973638525, -867004948, 890947337
    .word -71274504, 99790517, 105312654, 35289455
    .word -570335272, 798519084, 842706968, 282384580
    .word -7802111, -33165861, -47713731, 4690923
    .word -62432130, -265391680, -381803060, 37536548
    .word 131414476, 88552238, -3179002, -112472991
    .word 1051572536, 708590897, -25438226, -900003652
    .word -18186460, -72061017, 133782759, -108349160
    .word -145527209, -576628912, 1070523426, -867004948
    .word 87759933, 91114882, 83571649, -95727610
    .word 702250909, 729097055, 668736455, -766007891
    .word 105446074, 78462606, 19095174, 70982951
    .word 843774589, 627854130, 152798696, 568002278
    .word 48587502, -92744225, 131414476, -124730815
    .word 388794935, -742134983, 1051572536, -998090191
    .word -46265048, -41084242, -39264098, 6323336
    .word -370210766, -328754197, -314189489, 50599041
    .word 112745081, 115957373, 47877183, -76642651
    .word 902180904, 927885515, 383110996, -613290935
    .word -75074761, -3179002, -33383981, 46529833
    .word -600744752, -25438226, -267137066, 372329563
    .word -84873119, -124918999, -84893967, -71460019
    .word -679150758, -999596030, -679317582, -571819754
    .word -82776351, 40758458, 36955649, 59966873
    .word -662372518, 326147289, 295717388, 479852134
    .word 105446074, 72052889, 42982065, 19095174
    .word 843774589, 576563873, 343940489, 152798696
    .word -125976015, 74680748, 94135184, 75324254
    .word -1008054223, 597591878, 753265372, 602741183
    .word -73648196, -68315815, 129001811, 71471012
    .word -589329445, -546659980, 1032266502, 571907720
    .word -93509205, 119480423, 112745081, -89995519
    .word -748256317, 956076798, 902180904, -720139965
    .word -71274504, 109254766, 99790517, 114407843
    .word -570335272, 874251565, 798519084, 915486248
    .word -130838261, -92577793, 11699091, -39593842
    .word -1046961690, -740803201, 93615583, -316828085
    .word -96332896, 47877183, -25800822, 33727019
    .word -770851361, 383110996, -206456980, 269882040
    .word 105312654, -118939950, 35289455, -76707105
    .word 842706968, -951751958, 282384580, -613806693
    .word 47600907, -66112528, 73825164, -115504656
    .word 380900248, -529029380, 590745535, -924262895
    .word -82776351, -57538295, -69075086, 36955649
    .word -662372518, -460418765, -552735631, 295717388
    .word -18186460, 99093252, -72061017, -121675103
    .word -145527209, 792939602, -576628912, -973638525
    .word 69574326, -120670867, 47713731, -91114882
    .word 556730526, -965602675, 381803060, -729097055
    .word -128108241, 18533839, -73648196, -76573097
    .word -1025116197, 148306919, -589329445, -612734367
    .word 133782759, 100099056, -108349160, -47317233
    .word 1070523426, 800987999, -867004948, -378630302
    .word 46265048, -6323336, 84893967, -74680748
    .word 370210766, -50599041, 679317582, -597591878
    .word 88202115, 129001811, -57620092, 85069259
    .word 705789229, 1032266502, -461073301, 680720261
    .word 48587502, 111341228, -92744225, 70582130
    .word 388794935, 890947337, -742134983, 564794927
    .word 71274504, -114407843, -35289455, -99093252
    .word 570335272, -915486248, -282384580, -792939602
    .word -130838261, 5258704, -70516281, 11699091
    .word -1046961690, 42079905, -564268007, 93615583
    .word 131414476, -67307067, -124730815, 88552238
    .word 1051572536, -538588025, -998090191, 708590897
    .word -133782759, 47317233, 92744225, 67307067
    .word -1070523426, 378630302, 742134983, 538588025
.Lwntt_f0_64:
    .word 1, -90670588, -69574326, 87759933
    .word 8, -725541836, -556730526, 702250909
    .word 1, -47600907, -90670588, -133035932
    .word 8, -380900248, -725541836, -1064547351
    .word 1, -133035932, 87759933, -125976015
    .word 8, -1064547351, 702250909, -1008054223
    .word -84873119, -71274504, -18186460, 48587502
    .word -679150758, -570335272, -145527209, 388794935
    .word -69574326, -7802111, 87759933, -46265048
    .word -556730526, -62432130, 702250909, -370210766
    .word -18186460, 131414476, 105446074, 112745081
    .word -145527209, 1051572536, 843774589, 902180904
    .word -75074761, 105446074, -93509205, -96332896
    .word -600744752, 843774589, -748256317, -770851361
    .word -84873119, -125976015, -71274504, 105312654
    .word -679150758, -1008054223, -570335272, 842706968
    .word -82776351, -73648196, -130838261, 47600907
    .word -662372518, -589329445, -1046961690, 380900248
    .word -82776351, -128108241, 88202115, -130838261
    .word -662372518, -1025116197, 705789229, -1046961690
    .word -18186460, 133782759, 48587502, 131414476
    .word -145527209, 1070523426, 388794935, 1051572536
    .word 69574326, 46265048, 71274504, -133782759
    .word 556730526, 370210766, 570335272, -1070523426
.Lwntt_f0_16:
    .word 1, -84873119, -75074761, -82776351
    .word 8, -679150758, -600744752, -662372518
    .word 1, -69574326, -84873119, -18186460
    .word 8, -556730526, -679150758, -145527209
    .word 1, -18186460, -82776351, 69574326
    .word 8, -145527209, -662372518, 556730526
.Lwntt_i0_three:
    .word 1, -32306621, 32306620, 1
    .word 8, -258516081, 258516073, 8
    .word 1, 32306620, -32306621, 1
    .word 8, 258516073, -258516081, 8
    .word -32306621, 32306620, 1, -32306621
    .word -258516081, 258516073, 8, -258516081
    .word 32306620, -32306621, 1, 32306620
    .word 258516073, -258516081, 8, 258516073
    .word 32306620, 1, -32306621, 32306620
    .word 258516073, 8, -258516081, 258516073
    .word -32306621, 1, 32306620, -32306621
    .word -258516081, 8, 258516073, -258516081
.Lwntt_i0_256:
    .word 1, -11699091, 70516281, -5258704
    .word 8, -93615583, 564268007, -42079905
    .word 1, -109553202, -11699091, 130295133
    .word 8, -876639636, -93615583, 1042615605
    .word 1, 130295133, -5258704, 27685019
    .word 8, 1042615605, -42079905, 221534237
    .word 130838261, -85069259, 57620092, -129001811
    .word 1046961690, -680720261, 461073301, -1032266502
    .word 70516281, 92577793, -5258704, 30748955
    .word 564268007, 740803201, -42079905, 246051710
    .word 57620092, -126821849, 76573097, -11695616
    .word 461073301, -1014822548, 612734367, -93587776
    .word -88202115, 76573097, 73648196, -18533839
    .word -705789229, 612734367, 589329445, -148306919
    .word 130838261, 27685019, -85069259, -71471012
    .word 1046961690, 221534237, -680720261, -571907720
    .word 128108241, 105996489, 57538295, -103143177
    .word 1025116197, 848178984, 460418765, -825346914
    .word 128108241, -36955649, 69075086, 57538295
    .word 1025116197, -295717388, 552735631, 460418765
    .word 57620092, -66003795, -129001811, -126821849
    .word 461073301, -528159303, -1032266502, -1014822548
    .word 25800822, -57801361, 89995519, -86517113
    .word 206456980, -462523807, 720139965, -692305921
    .word 82776351, -33727019, 25800822, -47877183
    .word 662372518, -269882040, 206456980, -383110996
    .word -88202115, 68315815, 76573097, 62045777
    .word -705789229, 546659980, 612734367, 496487427
    .word 93509205, 92760331, -72052889, -25574347
    .word 748256317, 742263862, -576563873, -204644737
    .word 96332896, 89995519, -112745081, -119480423
    .word 770851361, 720139965, -902180904, -956076798
    .word 73648196, -11695616, -18533839, -59966873
    .word 589329445, -93587776, -148306919, -479852134
    .word 33383981, -29274521, 124730815, -70582130
    .word 267137066, -234253358, 998090191, -564794927
    .word 93509205, -19095174, -42982065, -72052889
    .word 748256317, -152798696, -343940489, -576563873
    .word 128108241, 17079898, -36955649, 105996489
    .word 1025116197, 136672551, -295717388, 848178984
    .word -48587502, -100099056, 72061017, 76707105
    .word -388794935, -800987999, 576628912, 613806693
    .word -105446074, -46529833, 33383981, 3179002
    .word -843774589, -372329563, 267137066, 25438226
    .word 69075086, -40758458, 57538295, -82771912
    .word 552735631, -326147289, 460418765, -662336997
    .word -105312654, -109254766, -94135184, 71460019
    .word -842706968, -874251565, -753265372, 571819754
    .word 75074761, 124730815, -131414476, 92744225
    .word 600744752, 998090191, -1051572536, 742134983
    .word 82776351, -103143177, -33727019, 76642651
    .word 662372518, -825346914, -269882040, 613290935
    .word 84873119, 41084242, -83571649, -4690923
    .word 679150758, 328754197, -668736455, -37536548
    .word -48587502, 108349160, -133782759, 72061017
    .word -388794935, 867004948, -1070523426, 576628912
    .word 25800822, 52673254, -47877183, -57801361
    .word 206456980, 421488933, -383110996, -462523807
    .word 7802111, -119224607, -62061822, 34809444
    .word 62432130, -954029770, -496615818, 278543555
    .word 18186460, -35289455, -105312654, -99790517
    .word 145527209, -282384580, -842706968, -798519084
    .word 96332896, -115957373, 89995519, 131798756
    .word 770851361, -927885515, 720139965, 1054647526
    .word 90670588, -122985686, 102773617, 109553202
    .word 725541836, -984125749, 822389712, 876639636
    .word 71274504, -94135184, 125976015, 84893967
    .word 570335272, -753265372, 1008054223, 679317582
    .word -112745081, -86517113, -119480423, -70982951
    .word -902180904, -692305921, -956076798, -568002278
    .word -70516281, -30748955, 85069259, 66003795
    .word -564268007, -246051710, 680720261, 528159303
    .word 84873119, 39264098, 46265048, -83571649
    .word 679150758, 314189489, 370210766, -668736455
    .word 93509205, -97617150, -19095174, 92760331
    .word 748256317, -781127902, -152798696, 742263862
    .word 88202115, -62045777, 18533839, -17079898
    .word 705789229, -496487427, 148306919, -136672551
    .word -87759933, 47713731, 7802111, 102579498
    .word -702250909, 381803060, 62432130, 820836380
    .word -42982065, -78462606, -72052889, 102065274
    .word -343940489, -627854130, -576563873, 816721584
    .word -69075086, 82771912, 33727019, -52673254
    .word -552735631, 662336997, 269882040, -421488933
    .word 69574326, -62061822, 133035932, 73825164
    .word 556730526, -496615818, 1064547351, 590745535
    .word -105446074, -25574347, -46529833, 112472991
    .word -843774589, -204644737, -372329563, 900003652
    .word -96332896, -131798756, 119480423, 97617150
    .word -770851361, -1054647526, 956076798, 781127902
    .word 90670588, 51997749, 47600907, 102773617
    .word 725541836, 416083573, 380900248, 822389712
    .word 33383981, -78852289, 3179002, -29274521
    .word 267137066, -630972356, 25438226, -234253358
    .word 42982065, -102065274, 46529833, 78852289
    .word 343940489, -816721584, 372329563, 630972356
.Lwntt_i0_64:
    .word 1, 130838261, -88202115, 128108241
    .word 8, 1046961690, -705789229, 1025116197
    .word 1, 70516281, 130838261, 57620092
    .word 8, 564268007, 1046961690, 461073301
    .word 1, 57620092, 128108241, 25800822
    .word 8, 461073301, 1025116197, 206456980
    .word 82776351, 96332896, 93509205, -105446074
    .word 662372518, 770851361, 748256317, -843774589
    .word -88202115, 73648196, 128108241, 69075086
    .word -705789229, 589329445, 1025116197, 552735631
    .word 93509205, 33383981, -48587502, -105312654
    .word 748256317, 267137066, -388794935, -842706968
    .word 75074761, -48587502, 18186460, 71274504
    .word 600744752, -388794935, 145527209, 570335272
    .word 82776351, 25800822, 96332896, -112745081
    .word 662372518, 206456980, 770851361, -902180904
    .word 84873119, 7802111, 90670588, -70516281
    .word 679150758, 62432130, 725541836, -564268007
    .word 84873119, -87759933, 69574326, 90670588
    .word 679150758, -702250909, 556730526, 725541836
    .word 93509205, -42982065, -105446074, 33383981
    .word 748256317, -343940489, -843774589, 267137066
    .word 88202115, -69075086, -96332896, 42982065
    .word 705789229, -552735631, -770851361, 343940489
.Lwntt_i0_16:
    .word 1, 82776351, 75074761, 84873119
    .word 8, 662372518, 600744752, 679150758
    .word 1, -88202115, 82776351, 93509205
    .word 8, -705789229, 662372518, 748256317
    .word 1, 93509205, 84873119, 88202115
    .word 8, 748256317, 679150758, 705789229
.p2align 6
.Lwntt_constants1:
    .word 268271617, 268271617, 268271617, 268271617
    .word 805470209, 805470209, 805470209, 805470209
    .word -12582931, -12582931, -12582931, -12582931
    .word -100724925, -100724925, -100724925, -100724925
    .word 12582931, 12582931, 12582931, 12582931
    .word 100724925, 100724925, 100724925, 100724925
    .word 9684449, 9684449, 9684449, 9684449
    .word 77522908, 77522908, 77522908, 77522908
    .word -647608, -647608, -647608, -647608
    .word -5184028, -5184028, -5184028, -5184028
    .word -32361416, -32361416, -32361416, -32361416
    .word -259049438, -259049438, -259049438, -259049438
    .word 2621424, 2621424, 2621424, 2621424
    .word 20984200, 20984200, 20984200, 20984200
.Lwntt_f1_three:
    .word 1, 9684449, -9684450, 1
    .word 8, 77522908, -77522916, 8
    .word 1, -9684450, 9684449, 1
    .word 8, -77522916, 77522908, 8
    .word 9684449, -9684450, 1, 9684449
    .word 77522908, -77522916, 8, 77522908
    .word -9684450, 9684449, 1, -9684450
    .word -77522916, 77522908, 8, -77522916
    .word -9684450, 1, 9684449, -9684450
    .word -77522916, 8, 77522908, -77522916
    .word 9684449, 1, -9684450, 9684449
    .word 77522908, 8, -77522916, 77522908
.Lwntt_f1_256:
    .word 1, -49928339, -117892436, -60800045
    .word 8, -399670650, -943715483, -486697415
    .word 1, -99861677, -49928339, 131649596
    .word 8, -799381317, -399670650, 1053839977
    .word 1, 131649596, -60800045, 31070849
    .word 8, 1053839977, -486697415, 248718597
    .word 69885033, 48352741, -55190071, -120434027
    .word 559421706, 387058168, -441790214, -964060628
    .word -117892436, 98216542, -60800045, 127452960
    .word -943715483, 786212199, -486697415, 1020246385
    .word -55190071, -115044796, -22737910, 7845167
    .word -441790214, -920920450, -182014372, 62799666
    .word 52517198, -22737910, -116485153, -76012895
    .word 420394171, -182014372, -932450343, -608474541
    .word 69885033, 31070849, 48352741, -113005484
    .word 559421706, 248718597, 387058168, -904595990
    .word 69789806, -108149749, 115684711, 42890591
    .word 558659425, -865726386, 926042896, 343334281
    .word 69789806, -3577397, 125456302, 115684711
    .word 558659425, -28636654, 1004263366, 926042896
    .word -55190071, -128925401, -120434027, -115044796
    .word -441790214, -1032033107, -964060628, -920920450
    .word 27428934, -50074309, 39157366, 90820089
    .word 219565483, -400839123, 313450242, 727004438
    .word 124482626, 104829071, 27428934, -116550516
    .word 996469201, 839144738, 219565483, -932973566
    .word 52517198, 58964421, -22737910, -45052207
    .word 420394171, 472003454, -182014372, -360637770
    .word -124877012, 45842950, -118844425, -120207977
    .word -999626216, 366967578, -951336046, -962251124
    .word 134059974, 39157366, -105970300, 90866982
    .word 1073134777, 313450242, -848280146, 727379811
    .word -116485153, 7845167, -76012895, -12839572
    .word -932450343, 62799666, -608474541, -102779307
    .word 79666411, 124824741, -66627799, -15849979
    .word 637720519, 999207792, -533347920, -126877271
    .word -124877012, 64659600, -128193376, -118844425
    .word -999626216, 517592712, -1026173331, -951336046
    .word 69789806, -133292888, -3577397, -108149749
    .word 558659425, -1066994342, -28636654, -865726386
    .word 132229216, 35837229, 73411920, -111613518
    .word 1058479769, 286872924, 587654033, -893453461
    .word -123297366, -131918181, 79666411, -86484410
    .word -986981330, -1055989969, 637720519, -692297822
    .word 125456302, 26084653, 115684711, 66429598
    .word 1004263366, 208804667, 926042896, 531761343
    .word 128428115, 110540941, 40179326, 81578196
    .word 1028052390, 884867605, 321630915, 653024140
    .word -12582931, -66627799, 68691269, -7933004
    .word -100724925, -533347920, 549865761, -63502791
    .word 124482626, 42890591, 104829071, -51200060
    .word 996469201, 343334281, 839144738, -409850631
    .word 123434626, 45555636, 65769346, 77580198
    .word 988080081, 364667662, 526476102, 621020623
    .word 132229216, -101493997, 118622795, 73411920
    .word 1058479769, -812447852, 949561923, 587654033
    .word 27428934, 4725806, -116550516, -50074309
    .word 219565483, 37829537, -932973566, -400839123
    .word -3915883, 6146399, -100312042, -46393423
    .word -31346196, 49201222, -802986437, -371374051
    .word 50099529, 19256646, 128428115, -27392217
    .word 401041007, 154147251, 1028052390, -219271568
    .word 134059974, 55003972, 39157366, -121332824
    .word 1073134777, 440300512, 313450242, -971255396
    .word 124043812, -127014424, -86186153, 99861677
    .word 992956545, -1016735955, -689910309, 799381317
    .word -2313586, 40179326, 121987043, 56710356
    .word -18519992, 321630915, 976492344, 453959921
    .word -105970300, 90820089, 90866982, -41677844
    .word -848280146, 727004438, 727379811, -333626380
    .word 117892436, -127452960, -48352741, 128925401
    .word 943715483, -1020246385, -387058168, 1032033107
    .word 123434626, -33436694, -119765948, 65769346
    .word 988080081, -267656916, -958712732, 526476102
    .word -124877012, 121449429, 64659600, 45842950
    .word -999626216, 972188805, 517592712, 366967578
    .word -52517198, 45052207, 76012895, 133292888
    .word -420394171, 360637770, 608474541, 1066994342
    .word 112275059, -75947121, -3915883, 130426524
    .word 898749022, -607948028, -31346196, 1044049425
    .word -128193376, -31623622, -118844425, -96674195
    .word -1026173331, -253143482, -951336046, -773865887
    .word -125456302, -66429598, -104829071, -4725806
    .word -1004263366, -531761343, -839144738, -37829537
    .word -79980526, -100312042, 117649625, 16348744
    .word -640234974, -802986437, 941771808, 130869828
    .word -123297366, -120207977, -131918181, -61586562
    .word -986981330, -962251124, -1055989969, -492993393
    .word -134059974, 121332824, -90866982, -121449429
    .word -1073134777, 971255396, -727379811, -972188805
    .word 124043812, -115709756, -83239208, -86186153
    .word 992956545, -926243379, -666320351, -689910309
    .word 79666411, -42006164, -86484410, 124824741
    .word 637720519, -336254544, -692297822, 999207792
    .word 128193376, 96674195, 131918181, 42006164
    .word 1026173331, 773865887, 1055989969, 336254544
.Lwntt_f1_64:
    .word 1, 69885033, 52517198, 69789806
    .word 8, 559421706, 420394171, 558659425
    .word 1, -117892436, 69885033, -55190071
    .word 8, -943715483, 559421706, -441790214
    .word 1, -55190071, 69789806, 27428934
    .word 8, -441790214, 558659425, 219565483
    .word 124482626, 134059974, -124877012, -123297366
    .word 996469201, 1073134777, -999626216, -986981330
    .word 52517198, -116485153, 69789806, 125456302
    .word 420394171, -932450343, 558659425, 1004263366
    .word -124877012, 79666411, 132229216, 128428115
    .word -999626216, 637720519, 1058479769, 1028052390
    .word -12582931, 132229216, 50099529, -2313586
    .word -100724925, 1058479769, 401041007, -18519992
    .word 124482626, 27428934, 134059974, -105970300
    .word 996469201, 219565483, 1073134777, -848280146
    .word 123434626, -3915883, 124043812, 117892436
    .word 988080081, -31346196, 992956545, 943715483
    .word 123434626, 112275059, -79980526, 124043812
    .word 988080081, 898749022, -640234974, 992956545
    .word -124877012, -128193376, -123297366, 79666411
    .word -999626216, -1026173331, -986981330, 637720519
    .word -52517198, -125456302, -134059974, 128193376
    .word -420394171, -1004263366, -1073134777, 1026173331
.Lwntt_f1_16:
    .word 1, 124482626, -12582931, 123434626
    .word 8, 996469201, -100724925, 988080081
    .word 1, 52517198, 124482626, -124877012
    .word 8, 420394171, 996469201, -999626216
    .word 1, -124877012, 123434626, -52517198
    .word 8, -999626216, 988080081, -420394171
.Lwntt_i1_three:
    .word 1, -9684450, 9684449, 1
    .word 8, -77522916, 77522908, 8
    .word 1, 9684449, -9684450, 1
    .word 8, 77522908, -77522916, 8
    .word -9684450, 9684449, 1, -9684450
    .word -77522916, 77522908, 8, -77522916
    .word 9684449, -9684450, 1, 9684449
    .word 77522908, -77522916, 8, 77522908
    .word 9684449, 1, -9684450, 9684449
    .word 77522908, 8, -77522916, 77522908
    .word -9684450, 1, 9684449, -9684450
    .word -77522916, 8, 77522908, -77522916
.Lwntt_i1_256:
    .word 1, 86186153, 83239208, 115709756
    .word 8, 689910309, 666320351, 926243379
    .word 1, -361943, 86186153, -119422136
    .word 8, -2897312, 689910309, -955960556
    .word 1, -119422136, 115709756, -75287936
    .word 8, -955960556, 926243379, -602671327
    .word -124043812, -16348744, -117649625, 100312042
    .word -992956545, -130869828, -941771808, 802986437
    .word 83239208, 127014424, 115709756, 82457196
    .word 666320351, 1016735955, 926243379, 660060434
    .word -117649625, 102683940, -130426524, -47488058
    .word -941771808, 821973210, -1044049425, -380136479
    .word 79980526, -130426524, 3915883, 75947121
    .word 640234974, -1044049425, 31346196, 607948028
    .word -124043812, -75287936, -16348744, 46393423
    .word -992956545, -602671327, -130869828, 371374051
    .word -112275059, -59263600, 33436694, -46627160
    .word -898749022, -474398348, 267656916, -373245089
    .word -112275059, -65769346, 119765948, 33436694
    .word -898749022, -526476102, 958712732, 267656916
    .word -117649625, -27273418, 100312042, 102683940
    .word -941771808, -218320596, 802986437, 821973210
    .word -121987043, -110295535, 27392217, -34121762
    .word -976492344, -882903158, 219271568, -273140807
    .word -123434626, -56710356, -121987043, -40179326
    .word -988080081, -453959921, -976492344, -321630915
    .word 79980526, -6146399, -130426524, 15747493
    .word 640234974, -49201222, -1044049425, 126056883
    .word -50099529, -31745205, 101493997, 50925505
    .word -401041007, -254116740, 812447852, 407652850
    .word 2313586, 27392217, -128428115, -19256646
    .word 18519992, 219271568, -1028052390, -154147251
    .word 3915883, -47488058, 75947121, -77580198
    .word 31346196, -380136479, 607948028, -621020623
    .word -68691269, 6741907, 86484410, 61586562
    .word -549865761, 53968195, 692297822, 492993393
    .word -50099529, -73411920, -118622795, 101493997
    .word -401041007, -587654033, -949561923, 812447852
    .word -112275059, -76320289, -65769346, -59263600
    .word -898749022, -610935195, -526476102, -474398348
    .word 123297366, 31623622, -64659600, 41677844
    .word 986981330, 253143482, -517592712, 333626380
    .word -132229216, 7933004, -68691269, 66627799
    .word -1058479769, 63502791, -549865761, 533347920
    .word 119765948, -45555636, 33436694, 91849662
    .word 958712732, -364667662, 267656916, 735246052
    .word 105970300, -55003972, 116550516, 51200060
    .word 848280146, -440300512, 932973566, 409850631
    .word 12582931, 86484410, -79666411, 131918181
    .word 100724925, 692297822, -637720519, 1055989969
    .word -123434626, -46627160, -56710356, -81578196
    .word -988080081, -373245089, -453959921, -653024140
    .word -124482626, -26084653, 3577397, 12839572
    .word -996469201, -208804667, 28636654, 102779307
    .word 123297366, 118844425, 128193376, -64659600
    .word 986981330, 951336046, 1026173331, -517592712
    .word -121987043, -54692928, -40179326, -110295535
    .word -976492344, -437810641, -321630915, -882903158
    .word 116485153, -58964421, 120434027, 113005484
    .word 932450343, -472003454, 964060628, 904595990
    .word 124877012, -90866982, 105970300, -39157366
    .word 999626216, -727379811, 848280146, -313450242
    .word 2313586, -110540941, 27392217, 92951838
    .word 18519992, -884867605, 219271568, 744068845
    .word -69885033, -98216542, 49928339, 361943
    .word -559421706, -786212199, 399670650, 2897312
    .word -134059974, 116550516, -27428934, -104829071
    .word -1073134777, 932973566, -219565483, -839144738
    .word -128428115, -34121762, -19256646, 111613518
    .word -1028052390, -273140807, -154147251, 893453461
    .word -83239208, -82457196, 16348744, 27273418
    .word -666320351, -660060434, 130869828, 218320596
    .word -124482626, -115684711, -125456302, 3577397
    .word -996469201, -926042896, -1004263366, 28636654
    .word -50099529, -109583034, -73411920, -31745205
    .word -401041007, -877199669, -587654033, -254116740
    .word -79980526, -15747493, -75947121, 76320289
    .word -640234974, -126056883, -607948028, 610935195
    .word -69789806, 76012895, 116485153, 22737910
    .word -558659425, 608474541, 932450343, 182014372
    .word -118622795, -35837229, 101493997, -72697127
    .word -949561923, -286872924, 812447852, -581932197
    .word -119765948, -91849662, 56710356, 54692928
    .word -958712732, -735246052, 453959921, 437810641
    .word -52517198, 120434027, 55190071, -48352741
    .word -420394171, 964060628, 441790214, -387058168
    .word -132229216, 50925505, 7933004, 15849979
    .word -1058479769, 407652850, 63502791, 126877271
    .word -2313586, -92951838, 19256646, 109583034
    .word -18519992, -744068845, 154147251, 877199669
    .word -69885033, 60800045, 117892436, 49928339
    .word -559421706, 486697415, 943715483, 399670650
    .word -68691269, -16401425, 66627799, 6741907
    .word -549865761, -131291534, 533347920, 53968195
    .word 118622795, 72697127, -7933004, 16401425
    .word 949561923, 581932197, -63502791, 131291534
.Lwntt_i1_64:
    .word 1, -124043812, 79980526, -112275059
    .word 8, -992956545, 640234974, -898749022
    .word 1, 83239208, -124043812, -117649625
    .word 8, 666320351, -992956545, -941771808
    .word 1, -117649625, -112275059, -121987043
    .word 8, -941771808, -898749022, -976492344
    .word -123434626, 2313586, -50099529, -132229216
    .word -988080081, 18519992, -401041007, -1058479769
    .word 79980526, 3915883, -112275059, 119765948
    .word 640234974, 31346196, -898749022, 958712732
    .word -50099529, -68691269, 123297366, 105970300
    .word -401041007, -549865761, 986981330, 848280146
    .word 12582931, 123297366, 124877012, -134059974
    .word 100724925, 986981330, 999626216, -1073134777
    .word -123434626, -121987043, 2313586, -128428115
    .word -988080081, -976492344, 18519992, -1028052390
    .word -124482626, 116485153, -69885033, -83239208
    .word -996469201, 932450343, -559421706, -666320351
    .word -124482626, -69789806, -52517198, -69885033
    .word -996469201, -558659425, -420394171, -559421706
    .word -50099529, -118622795, -132229216, -68691269
    .word -401041007, -949561923, -1058479769, -549865761
    .word -79980526, -119765948, -2313586, 118622795
    .word -640234974, -958712732, -18519992, 949561923
.Lwntt_i1_16:
    .word 1, -123434626, 12582931, -124482626
    .word 8, -988080081, 100724925, -996469201
    .word 1, 79980526, -123434626, -50099529
    .word 8, 640234974, -988080081, -401041007
    .word 1, -50099529, -124482626, -79980526
    .word 8, -401041007, -996469201, -640234974
.p2align 6
.Lwntt_constants2:
    .word 268148737, 268148737, 268148737, 268148737
    .word 335831041, 335831041, 335831041, 335831041
    .word 126708214, 126708214, 126708214, 126708214
    .word 1014749578, 1014749578, 1014749578, 1014749578
    .word -126708214, -126708214, -126708214, -126708214
    .word -1014749578, -1014749578, -1014749578, -1014749578
    .word 54145575, 54145575, 54145575, 54145575
    .word 433627763, 433627763, 433627763, 433627763
    .word 16151571, 16151571, 16151571, 16151571
    .word 129350729, 129350729, 129350729, 129350729
    .word 1263470, 1263470, 1263470, 1263470
    .word 10118568, 10118568, 10118568, 10118568
    .word 4587504, 4587504, 4587504, 4587504
    .word 36739274, 36739274, 36739274, 36739274
.Lwntt_f2_three:
    .word 1, 54145575, -54145576, 1
    .word 8, 433627763, -433627771, 8
    .word 1, -54145576, 54145575, 1
    .word 8, -433627771, 433627763, 8
    .word 54145575, -54145576, 1, 54145575
    .word 433627763, -433627771, 8, 433627763
    .word -54145576, 54145575, 1, -54145576
    .word -433627771, 433627763, 8, -433627771
    .word -54145576, 1, 54145575, -54145576
    .word -433627771, 8, 433627763, -433627771
    .word 54145575, 1, -54145576, 54145575
    .word 433627763, 8, -433627771, 433627763
.Lwntt_f2_256:
    .word 1, -15623289, -55353995, -125335148
    .word 8, -125119954, -443305460, -1003753304
    .word 1, 96765275, -15623289, -114388230
    .word 8, 774949933, -125119954, -916084320
    .word 1, -114388230, -125335148, -110063975
    .word 8, -916084320, -1003753304, -881453290
    .word -63972407, -122586523, 52786833, 96280402
    .word -512326478, -981740793, 422746204, 771066801
    .word -55353995, -54194687, -125335148, 45330242
    .word -443305460, -434021079, -1003753304, 363029692
    .word 52786833, -95849263, 60039144, -126875994
    .word 422746204, -767614001, 480826729, -1016093253
    .word -5201183, 60039144, 53685188, 9534124
    .word -41653955, 480826729, 429940729, 76354547
    .word -63972407, -110063975, -122586523, 130071557
    .word -512326478, -881453290, -981740793, 1041685092
    .word 103599768, -115037781, 66611726, -104791049
    .word 829684339, -921286284, 533463607, -839224778
    .word 103599768, -10324833, 27457280, 66611726
    .word 829684339, -82686983, 219893110, 533463607
    .word 52786833, 102805726, 96280402, -95849263
    .word 422746204, 823325211, 771066801, -767614001
    .word 10445540, 74840207, 2764660, -133186006
    .word 83653671, 599361841, 22140929, -1066627325
    .word 119267244, -86392843, 10445540, 22264718
    .word 955158167, -691881751, 83653671, 178308197
    .word -5201183, 92278452, 60039144, -88496449
    .word -41653955, 739016969, 480826729, -708728593
    .word -32302381, 86500623, 108948163, 125878771
    .word -258695363, 692744913, 872517250, 1008106939
    .word 48942375, 2764660, 48240483, -78272167
    .word 391957654, 22140929, 386336514, -626846878
    .word 53685188, -126875994, 9534124, -34474088
    .word 429940729, -1016093253, 76354547, -276087596
    .word -2434278, 131379978, -112150404, -128761977
    .word -19495047, 1052163652, -898162570, -1031197250
    .word -32302381, 103280259, -85767724, 108948163
    .word -258695363, 827125534, -686875452, 872517250
    .word 103599768, -86625502, -10324833, -115037781
    .word 829684339, -693745013, -82686983, -921286284
    .word 121103774, 28008778, 88385185, -129164372
    .word 969866117, 224309812, 707837529, -1034419852
    .word -94266996, -26571155, -2434278, -106668368
    .word -754942331, -212796530, -19495047, -854259388
    .word 27457280, -20153213, 66611726, 28438368
    .word 219893110, -161398095, 533463607, 227750207
    .word 33316152, 45987067, -40838769, 115372048
    .word 266814203, 368289911, -327059488, 923963280
    .word 126708214, -112150404, 48400607, 85916207
    .word 1014749578, -898162570, 387618876, 688064586
    .word 119267244, -104791049, -86392843, 70130346
    .word 955158167, -839224778, -691881751, 561642665
    .word 123914642, -8605324, 45985746, 98274130
    .word 992377105, -68916202, 368279331, 787033680
    .word 121103774, -6034802, -53564055, 88385185
    .word 969866117, -48330038, -428970628, 707837529
    .word 10445540, 70252223, 22264718, 74840207
    .word 83653671, 562618724, 178308197, 599361841
    .word -32816910, -86338574, -21340097, 96658305
    .word -262815997, -691447135, -170903320, 774093258
    .word 28241319, 101182352, 33316152, -67293436
    .word 226172129, 810324333, 266814203, -538923118
    .word 48942375, 50065775, 2764660, -60815079
    .word 391957654, 400954464, 22140929, -487040846
    .word -109557679, -22589461, 82372505, -96765275
    .word -877398592, -180908919, 659684657, -774949933
    .word 101540780, -40838769, 104186071, -30679480
    .word 813194823, -327059488, 834379779, -245698273
    .word 48240483, -133186006, -78272167, 100478489
    .word 386336514, -1066627325, -626846878, 804687408
    .word 55353995, -45330242, 122586523, -102805726
    .word 443305460, -363029692, 981740793, -823325211
    .word 123914642, -22332427, -58434939, 45985746
    .word 992377105, -178850448, -467979366, 368279331
    .word -32302381, -91322811, 103280259, 86500623
    .word -258695363, -731363666, 827125534, 692744913
    .word 5201183, 88496449, -9534124, 86625502
    .word 41653955, 708728593, -76354547, 693745013
    .word -101933127, -88719768, -32816910, -92440383
    .word -816336955, -710517055, -262815997, -740313802
    .word -85767724, 85534400, 108948163, -34596305
    .word -686875452, 685006864, 872517250, -277066378
    .word -27457280, -28438368, 86392843, -70252223
    .word -219893110, -227750207, 691881751, -562618724
    .word -26087, -21340097, 38718820, 80455635
    .word -208919, -170903320, 310081762, 644333300
    .word -94266996, 125878771, -26571155, -40316639
    .word -754942331, 1008106939, -212796530, -322877982
    .word -48942375, 60815079, 78272167, 91322811
    .word -391957654, 487040846, 626846878, 731363666
    .word -109557679, -27211961, -106347976, 82372505
    .word -877398592, -217928460, -851693512, 659684657
    .word -2434278, 69028778, -106668368, 131379978
    .word -19495047, 552820698, -854259388, 1052163652
    .word 85767724, 34596305, 26571155, -69028778
    .word 686875452, 277066378, 212796530, -552820698
.Lwntt_f2_64:
    .word 1, -63972407, -5201183, 103599768
    .word 8, -512326478, -41653955, 829684339
    .word 1, -55353995, -63972407, 52786833
    .word 8, -443305460, -512326478, 422746204
    .word 1, 52786833, 103599768, 10445540
    .word 8, 422746204, 829684339, 83653671
    .word 119267244, 48942375, -32302381, -94266996
    .word 955158167, 391957654, -258695363, -754942331
    .word -5201183, 53685188, 103599768, 27457280
    .word -41653955, 429940729, 829684339, 219893110
    .word -32302381, -2434278, 121103774, 33316152
    .word -258695363, -19495047, 969866117, 266814203
    .word 126708214, 121103774, 28241319, 101540780
    .word 1014749578, 969866117, 226172129, 813194823
    .word 119267244, 10445540, 48942375, 48240483
    .word 955158167, 83653671, 391957654, 386336514
    .word 123914642, -32816910, -109557679, 55353995
    .word 992377105, -262815997, -877398592, 443305460
    .word 123914642, -101933127, -26087, -109557679
    .word 992377105, -816336955, -208919, -877398592
    .word -32302381, -85767724, -94266996, -2434278
    .word -258695363, -686875452, -754942331, -19495047
    .word 5201183, -27457280, -48942375, 85767724
    .word 41653955, -219893110, -391957654, 686875452
.Lwntt_f2_16:
    .word 1, 119267244, 126708214, 123914642
    .word 8, 955158167, 1014749578, 992377105
    .word 1, -5201183, 119267244, -32302381
    .word 8, -41653955, 955158167, -258695363
    .word 1, -32302381, 123914642, 5201183
    .word 8, -258695363, 992377105, 41653955
.Lwntt_i2_three:
    .word 1, -54145576, 54145575, 1
    .word 8, -433627771, 433627763, 8
    .word 1, 54145575, -54145576, 1
    .word 8, 433627763, -433627771, 8
    .word -54145576, 54145575, 1, -54145576
    .word -433627771, 433627763, 8, -433627771
    .word 54145575, -54145576, 1, 54145575
    .word 433627763, -433627771, 8, 433627763
    .word 54145575, 1, -54145576, 54145575
    .word 433627763, 8, -433627771, 433627763
    .word -54145576, 1, 54145575, -54145576
    .word -433627771, 8, 433627763, -433627771
.Lwntt_i2_256:
    .word 1, -82372505, 106347976, 27211961
    .word 8, -659684657, 851693512, 217928460
    .word 1, 67248644, -82372505, -130693312
    .word 8, 538564399, -659684657, -1046664450
    .word 1, -130693312, 27211961, -5907116
    .word 8, -1046664450, 217928460, -47307458
    .word 109557679, -80455635, -38718820, 21340097
    .word 877398592, -644333300, -310081762, 170903320
    .word 106347976, 22589461, 27211961, 97759971
    .word 851693512, 180908919, 217928460, 782916010
    .word -38718820, -36481193, 92440383, -99654819
    .word -310081762, -292161605, 740313802, -798091002
    .word 26087, 92440383, 32816910, 88719768
    .word 208919, 740313802, 262815997, 710517055
    .word 109557679, -5907116, -80455635, -96658305
    .word 877398592, -47307458, -644333300, -774093258
    .word 101933127, -122628524, 22332427, 133137875
    .word 816336955, -982077160, 178850448, 1066241865
    .word 101933127, -45985746, 58434939, 22332427
    .word 816336955, -368279331, 467979366, 178850448
    .word -38718820, -86610674, 21340097, -36481193
    .word -310081762, -693626262, 170903320, -292161605
    .word -104186071, 92845147, 67293436, 46594319
    .word -834379779, 743555376, 538923118, 373153121
    .word -123914642, 30679480, -104186071, 40838769
    .word -992377105, 245698273, -834379779, 327059488
    .word 26087, 86338574, 92440383, 114760811
    .word 208919, 691447135, 740313802, 919068155
    .word -28241319, -9192088, 6034802, 32832509
    .word -226172129, -73615333, 48330038, 262940922
    .word -101540780, 67293436, -33316152, -101182352
    .word -813194823, 538923118, -266814203, -810324333
    .word 32816910, -99654819, 88719768, -98274130
    .word 262815997, -798091002, 710517055, -787033680
    .word -48400607, -46056778, 106668368, 40316639
    .word -387618876, -368848195, 854259388, 322877982
    .word -28241319, -88385185, 53564055, 6034802
    .word -226172129, -707837529, 428970628, 48330038
    .word 101933127, 86588683, -45985746, -122628524
    .word 816336955, 693450146, -368279331, -982077160
    .word 94266996, -85534400, -103280259, -100478489
    .word 754942331, -685006864, -827125534, -804687408
    .word -121103774, -85916207, -48400607, 112150404
    .word -969866117, -688064586, -387618876, 898162570
    .word 58434939, 8605324, 22332427, -25014178
    .word 467979366, 68916202, 178850448, -200327396
    .word -48240483, -50065775, -22264718, -70130346
    .word -386336514, -400954464, -178308197, -561642665
    .word -126708214, 106668368, 2434278, 26571155
    .word -1014749578, 854259388, 19495047, 212796530
    .word -123914642, 133137875, 30679480, -115372048
    .word -992377105, 1066241865, 245698273, -923963280
    .word -119267244, 20153213, 10324833, 34474088
    .word -955158167, 161398095, 82686983, 276087596
    .word 94266996, -108948163, 85767724, -103280259
    .word 754942331, -872517250, 686875452, -827125534
    .word -104186071, 6741962, 40838769, 92845147
    .word -834379779, 53993367, 327059488, 743555376
    .word -53685188, -92278452, -96280402, -130071557
    .word -429940729, -739016969, -771066801, -1041685092
    .word 32302381, 78272167, -48240483, -2764660
    .word 258695363, 626846878, -386336514, -22140929
    .word -101540780, -45987067, 67293436, 4126822
    .word -813194823, -368289911, 538923118, 33049877
    .word 63972407, 54194687, 15623289, -67248644
    .word 512326478, 434021079, 125119954, -538564399
    .word -48942375, -22264718, -10445540, 86392843
    .word -391957654, -178308197, -83653671, 691881751
    .word -33316152, 46594319, -101182352, 129164372
    .word -266814203, 373153121, -810324333, 1034419852
    .word -106347976, -97759971, 80455635, 86610674
    .word -851693512, -782916010, 644333300, 693626262
    .word -119267244, -66611726, -27457280, 10324833
    .word -955158167, -533463607, -219893110, 82686983
    .word -28241319, 105303501, -88385185, -9192088
    .word -226172129, 843328777, -707837529, -73615333
    .word -26087, -114760811, -88719768, -86588683
    .word -208919, -919068155, -710517055, -693450146
    .word -103599768, -9534124, -53685188, -60039144
    .word -829684339, -76354547, -429940729, -480826729
    .word 53564055, -28008778, 6034802, 131957205
    .word 428970628, -224309812, 48330038, 1056786406
    .word -58434939, 25014178, -30679480, -6741962
    .word -467979366, 200327396, -245698273, -53993367
    .word 5201183, -96280402, -52786833, 122586523
    .word 41653955, -771066801, -422746204, 981740793
    .word -121103774, 32832509, -85916207, 128761977
    .word -969866117, 262940922, -688064586, 1031197250
    .word 101540780, -4126822, 101182352, -105303501
    .word 813194823, -33049877, 810324333, -843328777
    .word 63972407, 125335148, 55353995, 15623289
    .word 512326478, 1003753304, 443305460, 125119954
    .word -48400607, -12225068, 112150404, -46056778
    .word -387618876, -97905118, 898162570, -368848195
    .word -53564055, -131957205, 85916207, 12225068
    .word -428970628, -1056786406, 688064586, 97905118
.Lwntt_i2_64:
    .word 1, 109557679, 26087, 101933127
    .word 8, 877398592, 208919, 816336955
    .word 1, 106347976, 109557679, -38718820
    .word 8, 851693512, 877398592, -310081762
    .word 1, -38718820, 101933127, -104186071
    .word 8, -310081762, 816336955, -834379779
    .word -123914642, -101540780, -28241319, -121103774
    .word -992377105, -813194823, -226172129, -969866117
    .word 26087, 32816910, 101933127, 58434939
    .word 208919, 262815997, 816336955, 467979366
    .word -28241319, -48400607, 94266996, -48240483
    .word -226172129, -387618876, 754942331, -386336514
    .word -126708214, 94266996, 32302381, -48942375
    .word -1014749578, 754942331, 258695363, -391957654
    .word -123914642, -104186071, -101540780, -33316152
    .word -992377105, -834379779, -813194823, -266814203
    .word -119267244, -53685188, 63972407, -106347976
    .word -955158167, -429940729, 512326478, -851693512
    .word -119267244, -103599768, 5201183, 63972407
    .word -955158167, -829684339, 41653955, 512326478
    .word -28241319, 53564055, -121103774, -48400607
    .word -226172129, 428970628, -969866117, -387618876
    .word -26087, -58434939, 101540780, -53564055
    .word -208919, -467979366, 813194823, -428970628
.Lwntt_i2_16:
    .word 1, -123914642, -126708214, -119267244
    .word 8, -992377105, -1014749578, -955158167
    .word 1, 26087, -123914642, -28241319
    .word 8, 208919, -992377105, -226172129
    .word 1, -28241319, -119267244, -26087
    .word 8, -226172129, -955158167, -208919
.p2align 6
.Lwntt_constants3:
    .word 268001281, 268001281, 268001281, 268001281
    .word 3557203969, 3557203969, 3557203969, 3557203969
    .word -77374537, -77374537, -77374537, -77374537
    .word -619999100, -619999100, -619999100, -619999100
    .word 77374537, 77374537, 77374537, 77374537
    .word 619999100, 619999100, 619999100, 619999100
    .word -82938515, -82938515, -82938515, -82938515
    .word -664583035, -664583035, -664583035, -664583035
    .word 13816850, 13816850, 13816850, 13816850
    .word 110713872, 110713872, 110713872, 110713872
    .word 110798817, 110798817, 110798817, 110798817
    .word 887826531, 887826531, 887826531, 887826531
    .word 6946800, 6946800, 6946800, 6946800
    .word 55664433, 55664433, 55664433, 55664433
.Lwntt_f3_three:
    .word 1, -82938515, 82938514, 1
    .word 8, -664583035, 664583027, 8
    .word 1, 82938514, -82938515, 1
    .word 8, 664583027, -664583035, 8
    .word -82938515, 82938514, 1, -82938515
    .word -664583035, 664583027, 8, -664583035
    .word 82938514, -82938515, 1, 82938514
    .word 664583027, -664583035, 8, 664583027
    .word 82938514, 1, -82938515, 82938514
    .word 664583027, 8, -664583035, 664583027
    .word -82938515, 1, 82938514, -82938515
    .word -664583035, 8, 664583027, -664583035
.Lwntt_f3_256:
    .word 1, -111220415, -45606919, -123246027
    .word 8, -891204779, -365446435, -987565532
    .word 1, -46468997, -111220415, -124616779
    .word 8, -372354232, -891204779, -998549314
    .word 1, -124616779, -123246027, 102191226
    .word 8, -998549314, -987565532, 818854246
    .word -113327283, 35662232, 63691611, 39941906
    .word -908087029, 285760052, 510358356, 320052911
    .word -45606919, 16263856, -123246027, -43719707
    .word -365446435, 130321634, -987565532, -350324280
    .word 63691611, -18439517, -52583010, -52574841
    .word 510358356, -147755119, -421345576, -421280118
    .word 104483604, -52583010, 72261944, -84894085
    .word 837222980, -421345576, 579032095, -680252940
    .word -113327283, 102191226, 35662232, -86747556
    .word -908087029, 818854246, 285760052, -695104730
    .word 89824027, -94159100, -118024221, -11740383
    .word 719756370, -754493138, -945723407, -94075224
    .word 89824027, -32161313, -26613716, -118024221
    .word 719756370, -257707327, -213254652, -945723407
    .word 63691611, -1697898, 39941906, -18439517
    .word 510358356, -13605189, 320052911, -147755119
    .word -27434834, 28009919, -117814048, -132844863
    .word -219834238, 224442371, -944039300, -1064480625
    .word 96291715, 46704895, -27434834, 46182346
    .word 771581698, 374244473, -219834238, 370057309
    .word 104483604, -125574597, -52583010, 30528512
    .word 837222980, -1006224271, -421345576, 244623757
    .word 113144988, -26108604, 11161267, -54926763
    .word 906626307, -209207210, 89434790, -440125976
    .word -132592097, -117814048, -92259979, 37534154
    .word -1062455221, -944039300, -739275557, 300759689
    .word 72261944, -52574841, -84894085, 37034399
    .word 579032095, -421280118, -680252940, 296755172
    .word -114992426, 122650814, 50151736, -4859461
    .word -921429754, 982796114, 401863874, -38938668
    .word 113144988, 56979981, -86131688, 11161267
    .word 906626307, 456578331, -690169804, 89434790
    .word 89824027, -126034806, -32161313, -94159100
    .word 719756370, -1009911908, -257707327, -754493138
    .word 42974139, 98928722, 36346169, 7708080
    .word 344350073, 792711930, 291240412, 61764540
    .word 13824996, -86926213, -114992426, -66057977
    .word 110779145, -696536301, -921429754, -529319953
    .word -26613716, -126311566, -118024221, -19232955
    .word -213254652, -1012129575, -945723407, -154112907
    .word -114582013, 68992003, 36244682, 10308063
    .word -918141131, 552830187, 290427201, 82598100
    .word -77374537, 50151736, 102497229, -116723330
    .word -619999100, 401863874, 821306236, -935299419
    .word 96291715, -11740383, 46704895, -43838429
    .word 771581698, -94075224, 374244473, -351275595
    .word -132825415, 101611079, 88615564, -71375381
    .word -1064324789, 814205551, 710073004, -571928100
    .word 42974139, 3825284, -52396889, 36346169
    .word 344350073, 30651849, -419854196, 291240412
    .word -27434834, -10814014, 46182346, 28009919
    .word -219834238, -86652266, 370057309, 224442371
    .word -82396817, 126996217, -86840651, -469017
    .word -660242431, 1017615656, -695850696, -3758215
    .word -85692171, -86325169, -114582013, -124058171
    .word -686647972, -691720159, -918141131, -994073210
    .word -132592097, -52819161, -117814048, -45057234
    .word -1062455221, -423237845, -944039300, -361041831
    .word 60468077, 89550412, -73150802, 46468997
    .word 484528306, 717563904, -586154479, 372354232
    .word -4354482, 36244682, -69386943, 40940514
    .word -34892292, 290427201, -555994826, 328054717
    .word -92259979, -132844863, 37534154, 91230785
    .word -739275557, -1064480625, 300759689, 731028666
    .word 45606919, 43719707, -35662232, 1697898
    .word 365446435, 350324280, -285760052, 13605189
    .word -132825415, 114938816, 100006439, 88615564
    .word -1064324789, 921000179, 801347634, 710073004
    .word 113144988, -20872959, 56979981, -26108604
    .word 906626307, -167254194, 456578331, -209207210
    .word -104483604, -30528512, 84894085, 126034806
    .word -837222980, -244623757, 680252940, 1009911908
    .word 133775241, 52105412, -82396817, 54081372
    .word 1071935707, 417518602, -660242431, 433351891
    .word -86131688, 80240081, 11161267, 80332704
    .word -690169804, 642960590, 89434790, 643702775
    .word 26613716, 19232955, -46704895, 10814014
    .word 213254652, 154112907, -374244473, 86652266
    .word 40829246, -86840651, 101346373, 81391186
    .word 327163131, -695850696, 812084472, 652184349
    .word 13824996, -54926763, -86926213, -68394178
    .word 110779145, -440125976, -696536301, -548039839
    .word 132592097, 45057234, -37534154, 20872959
    .word 1062455221, 361041831, -300759689, 167254194
    .word 60468077, 95511551, -28193853, -73150802
    .word 484528306, 765330275, -225916227, -586154479
    .word -114992426, 29411196, -66057977, 122650814
    .word -921429754, 235670748, -529319953, 982796114
    .word 86131688, -80332704, 86926213, -29411196
    .word 690169804, -643702775, 696536301, -235670748
.Lwntt_f3_64:
    .word 1, -113327283, 104483604, 89824027
    .word 8, -908087029, 837222980, 719756370
    .word 1, -45606919, -113327283, 63691611
    .word 8, -365446435, -908087029, 510358356
    .word 1, 63691611, 89824027, -27434834
    .word 8, 510358356, 719756370, -219834238
    .word 96291715, -132592097, 113144988, 13824996
    .word 771581698, -1062455221, 906626307, 110779145
    .word 104483604, 72261944, 89824027, -26613716
    .word 837222980, 579032095, 719756370, -213254652
    .word 113144988, -114992426, 42974139, -114582013
    .word 906626307, -921429754, 344350073, -918141131
    .word -77374537, 42974139, -85692171, -4354482
    .word -619999100, 344350073, -686647972, -34892292
    .word 96291715, -27434834, -132592097, -92259979
    .word 771581698, -219834238, -1062455221, -739275557
    .word -132825415, -82396817, 60468077, 45606919
    .word -1064324789, -660242431, 484528306, 365446435
    .word -132825415, 133775241, 40829246, 60468077
    .word -1064324789, 1071935707, 327163131, 484528306
    .word 113144988, -86131688, 13824996, -114992426
    .word 906626307, -690169804, 110779145, -921429754
    .word -104483604, 26613716, 132592097, 86131688
    .word -837222980, 213254652, 1062455221, 690169804
.Lwntt_f3_16:
    .word 1, 96291715, -77374537, -132825415
    .word 8, 771581698, -619999100, -1064324789
    .word 1, 104483604, 96291715, 113144988
    .word 8, 837222980, 771581698, 906626307
    .word 1, 113144988, -132825415, -104483604
    .word 8, 906626307, -1064324789, -837222980
.Lwntt_i3_three:
    .word 1, 82938514, -82938515, 1
    .word 8, 664583027, -664583035, 8
    .word 1, -82938515, 82938514, 1
    .word 8, -664583035, 664583027, 8
    .word 82938514, -82938515, 1, 82938514
    .word 664583027, -664583035, 8, 664583027
    .word -82938515, 82938514, 1, -82938515
    .word -664583035, 664583027, 8, -664583035
    .word -82938515, 1, 82938514, -82938515
    .word -664583035, 8, 664583027, -664583035
    .word 82938514, 1, -82938515, 82938514
    .word 664583027, 8, -664583035, 664583027
.Lwntt_i3_256:
    .word 1, 73150802, 28193853, -95511551
    .word 8, 586154479, 225916227, -765330275
    .word 1, -34882547, 73150802, 3768638
    .word 8, -279512467, 586154479, 30197947
    .word 1, 3768638, -95511551, 39954347
    .word 8, 30197947, -765330275, 320152600
    .word -60468077, -81391186, -101346373, 86840651
    .word -484528306, -652184349, -812084472, 695850696
    .word 28193853, -89550412, -95511551, 101914392
    .word 225916227, -717563904, -765330275, 816635986
    .word -101346373, -54853320, -54081372, -15419803
    .word -812084472, -439537480, -433351891, -123558271
    .word -40829246, -54081372, 82396817, -52105412
    .word -327163131, -433351891, 660242431, -417518602
    .word -60468077, 39954347, -81391186, 469017
    .word -484528306, 320152600, -652184349, 3758215
    .word -133775241, -114939889, -114938816, -91209457
    .word -1071935707, -921008777, -921000179, -730857766
    .word -133775241, -88615564, -100006439, -114938816
    .word -1071935707, -710073004, -801347634, -921000179
    .word -101346373, -18289424, 86840651, -54853320
    .word -812084472, -146552430, 695850696, -439537480
    .word 69386943, 60196314, 124058171, -41273650
    .word 555994826, 482350679, 994073210, -330724122
    .word 132825415, -40940514, 69386943, -36244682
    .word 1064324789, -328054717, 555994826, -290427201
    .word -40829246, -126996217, -54081372, -124512327
    .word -327163131, -1017615656, -433351891, -997712344
    .word 85692171, -111678307, -3825284, -53736921
    .word 686647972, -894873850, -30651849, -430591819
    .word 4354482, 124058171, 114582013, 86325169
    .word 34892292, 994073210, 918141131, 691720159
    .word 82396817, -15419803, -52105412, 71375381
    .word 660242431, -123558271, -417518602, 571928100
    .word -102497229, 118224256, 66057977, 68394178
    .word -821306236, 947326280, 529319953, 548039839
    .word 85692171, -36346169, 52396889, -3825284
    .word 686647972, -291240412, 419854196, -30651849
    .word -133775241, -21071189, -88615564, -114939889
    .word -1071935707, -168842603, -710073004, -921008777
    .word -13824996, -80240081, -56979981, -91230785
    .word -110779145, -642960590, -456578331, -731028666
    .word -42974139, 116723330, -102497229, -50151736
    .word -344350073, 935299419, -821306236, -401863874
    .word -100006439, -101611079, -114938816, -8800030
    .word -801347634, -814205551, -921000179, -70514292
    .word 92259979, 52819161, -46182346, 43838429
    .word 739275557, 423237845, -370057309, 351275595
    .word 77374537, 66057977, 114992426, 86926213
    .word 619999100, 529319953, 921429754, 696536301
    .word 132825415, -91209457, -40940514, -10308063
    .word 1064324789, -730857766, -328054717, -82598100
    .word -96291715, 126311566, 32161313, -37034399
    .word -771581698, 1012129575, 257707327, -296755172
    .word -13824996, -11161267, 86131688, -56979981
    .word -110779145, -89434790, 690169804, -456578331
    .word 69386943, -31320546, -36244682, 60196314
    .word 555994826, -250970294, -290427201, 482350679
    .word -72261944, 125574597, -39941906, 86747556
    .word -579032095, 1006224271, -320052911, 695104730
    .word -113144988, -37534154, 92259979, 117814048
    .word -906626307, -300759689, 739275557, 944039300
    .word 4354482, -68992003, 124058171, -56103957
    .word 34892292, -552830187, 994073210, -449558785
    .word 113327283, -16263856, 111220415, 34882547
    .word 908087029, -130321634, 891204779, 279512467
    .word 132592097, -46182346, 27434834, -46704895
    .word 1062455221, -370057309, 219834238, -374244473
    .word 114582013, -41273650, 86325169, -7708080
    .word 918141131, -330724122, 691720159, -61764540
    .word -28193853, -101914392, 81391186, 18289424
    .word -225916227, -816635986, 652184349, 146552430
    .word -96291715, 118024221, 26613716, 32161313
    .word -771581698, 945723407, 213254652, 257707327
    .word 85692171, -50763764, -36346169, -111678307
    .word 686647972, -406768030, -291240412, -894873850
    .word 40829246, 124512327, 52105412, 21071189
    .word 327163131, 997712344, 417518602, 168842603
    .word -89824027, 84894085, -72261944, 52583010
    .word -719756370, 680252940, -579032095, 421345576
    .word 52396889, -98928722, -3825284, -44881304
    .word 419854196, -792711930, -30651849, -359632111
    .word 100006439, 8800030, 40940514, 31320546
    .word 801347634, 70514292, 328054717, 250970294
    .word -104483604, -39941906, -63691611, -35662232
    .word -837222980, -320052911, -510358356, -285760052
    .word -42974139, -53736921, 116723330, 4859461
    .word -344350073, -430591819, 935299419, 38938668
    .word -4354482, 56103957, -86325169, 50763764
    .word -34892292, 449558785, -691720159, 406768030
    .word 113327283, 123246027, 45606919, 111220415
    .word 908087029, 987565532, 365446435, 891204779
    .word -102497229, 54335975, -50151736, 118224256
    .word -821306236, 435392015, -401863874, 947326280
    .word -52396889, 44881304, -116723330, -54335975
    .word -419854196, 359632111, -935299419, -435392015
.Lwntt_i3_64:
    .word 1, -60468077, -40829246, -133775241
    .word 8, -484528306, -327163131, -1071935707
    .word 1, 28193853, -60468077, -101346373
    .word 8, 225916227, -484528306, -812084472
    .word 1, -101346373, -133775241, 69386943
    .word 8, -812084472, -1071935707, 555994826
    .word 132825415, 4354482, 85692171, -42974139
    .word 1064324789, 34892292, 686647972, -344350073
    .word -40829246, 82396817, -133775241, -100006439
    .word -327163131, 660242431, -1071935707, -801347634
    .word 85692171, -102497229, -13824996, 92259979
    .word 686647972, -821306236, -110779145, 739275557
    .word 77374537, -13824996, -113144988, 132592097
    .word 619999100, -110779145, -906626307, 1062455221
    .word 132825415, 69386943, 4354482, 114582013
    .word 1064324789, 555994826, 34892292, 918141131
    .word -96291715, -72261944, 113327283, -28193853
    .word -771581698, -579032095, 908087029, -225916227
    .word -96291715, -89824027, -104483604, 113327283
    .word -771581698, -719756370, -837222980, 908087029
    .word 85692171, 52396889, -42974139, -102497229
    .word 686647972, 419854196, -344350073, -821306236
    .word 40829246, 100006439, -4354482, -52396889
    .word 327163131, 801347634, -34892292, -419854196
.Lwntt_i3_16:
    .word 1, 132825415, 77374537, -96291715
    .word 8, 1064324789, 619999100, -771581698
    .word 1, -40829246, 132825415, 85692171
    .word 8, -327163131, 1064324789, 686647972
    .word 1, 85692171, -96291715, 40829246
    .word 8, 686647972, -771581698, 327163131
.p2align 6
.Lwntt_constants4:
    .word 267804673, 267804673, 267804673, 267804673
    .word 2483658753, 2483658753, 2483658753, 2483658753
    .word -33916982, -33916982, -33916982, -33916982
    .word -271974956, -271974956, -271974956, -271974956
    .word 33916982, 33916982, 33916982, 33916982
    .word 271974956, 271974956, 271974956, 271974956
    .word -123069909, -123069909, -123069909, -123069909
    .word -986878288, -986878288, -986878288, -986878288
    .word -87653591, -87653591, -87653591, -87653591
    .word -702880391, -702880391, -702880391, -702880391
    .word 85579023, 85579023, 85579023, 85579023
    .word 686244756, 686244756, 686244756, 686244756
    .word 10092528, 10092528, 10092528, 10092528
    .word 80930398, 80930398, 80930398, 80930398
.Lwntt_f4_three:
    .word 1, -123069909, 123069908, 1
    .word 8, -986878288, 986878280, 8
    .word 1, 123069908, -123069909, 1
    .word 8, 986878280, -986878288, 8
    .word -123069909, 123069908, 1, -123069909
    .word -986878288, 986878280, 8, -986878288
    .word 123069908, -123069909, 1, 123069908
    .word 986878280, -986878288, 8, 986878280
    .word 123069908, 1, -123069909, 123069908
    .word 986878280, 8, -986878288, 986878280
    .word -123069909, 1, 123069908, -123069909
    .word -986878288, 8, 986878280, -986878288
.Lwntt_f4_256:
    .word 1, -39940868, -133180645, -96764540
    .word 8, -320279553, -1067954693, -775939662
    .word 1, 105874072, -39940868, -132145592
    .word 8, 848987569, -320279553, -1059654766
    .word 1, -132145592, -96764540, 49574758
    .word 8, -1059654766, -775939662, 397532205
    .word -108418981, -60464565, 103795731, 318605
    .word -869394795, -484855858, 832321679, 2554843
    .word -133180645, -4639534, -96764540, 107202508
    .word -1067954693, -37203695, -775939662, 859640089
    .word 103795731, -132292174, 24208587, -17323734
    .word 832321679, -1060830184, 194124860, -138916304
    .word -85602199, 24208587, 7689060, -43694600
    .word -686430601, 194124860, 61657366, -350380141
    .word -108418981, 49574758, -60464565, -24399380
    .word -869394795, 397532205, -484855858, -195654799
    .word -51384243, 68753533, -60714075, 119298555
    .word -412042181, 551323792, -486856640, 956636392
    .word -51384243, -21170150, 11174958, -60714075
    .word -412042181, -169760111, 89610235, -486856640
    .word 103795731, 48369049, 318605, -132292174
    .word 832321679, 387863814, 2554843, -1060830184
    .word -27716441, 67432834, -65633945, 24947069
    .word -222253791, 540733314, -526308305, 200046632
    .word -65525938, -104187304, -27716441, -109275852
    .word -525442214, -835461641, -222253791, -876265909
    .word -85602199, 129717189, 24208587, 103064890
    .word -686430601, 1040181783, 194124860, 826461180
    .word 61032103, -65906587, -102631576, -103004466
    .word 489406857, -528494579, -822986503, -825976649
    .word 12853428, -65633945, -8529912, 89611898
    .word 103069622, -526308305, -68400026, 718583748
    .word 7689060, -17323734, -43694600, -86036277
    .word 61657366, -138916304, -350380141, -689911404
    .word -125230913, 9277705, 98734929, -88837009
    .word -1004207040, 74396461, 791739902, -712370035
    .word 61032103, -5397303, 113686905, -102631576
    .word 489406857, -43280126, 911637451, -822986503
    .word -51384243, 69582944, -21170150, 68753533
    .word -412042181, 557974709, -169760111, 551323792
    .word -84254768, -64343714, 66310113, 115743252
    .word -675625763, -515962146, 531730391, 928126975
    .word -42960193, 9208844, -125230913, 103674458
    .word -344491046, 73844275, -1004207040, 831349210
    .word 11174958, 25972181, -60714075, 124449966
    .word 89610235, 208266844, -486856640, 997944748
    .word 87778518, 87759194, -116182726, -50438652
    .word 703882161, 703727205, -931651048, -404459635
    .word -33916982, 98734929, 17301820, -103258408
    .word -271974956, 791739902, 138740580, -828012970
    .word -65525938, 119298555, -104187304, 26039460
    .word -525442214, 956636392, -835461641, 208806344
    .word -95746923, 12548003, -36890079, 11138464
    .word -767779551, 100620467, -295815755, 89317595
    .word -84254768, -48024787, -95481403, 66310113
    .word -675625763, -385103231, -765650387, 531730391
    .word -27716441, 94880676, -109275852, 67432834
    .word -222253791, 760833252, -876265909, 540733314
    .word 19133030, -51482722, -65771661, -79258774
    .word 153424765, -412831869, -527412628, -635563671
    .word 33944773, -45027932, 87778518, -53351139
    .word 272197808, -361071921, 703882161, -427814412
    .word 12853428, -131651243, -65633945, -29863522
    .word 103069622, -1055690658, -526308305, -239470897
    .word 125894263, 109054147, -93295924, -105874072
    .word 1009526339, 874488092, -748125374, -848987569
    .word 82729720, -116182726, -109295932, -49512767
    .word 663396642, -931651048, -876426928, -397035109
    .word -8529912, 24947069, 89611898, -133318442
    .word -68400026, 200046632, 718583748, -1069059666
    .word 133180645, -107202508, 60464565, -48369049
    .word 1067954693, -859640089, 484855858, -387863814
    .word -95746923, 100530673, -109241112, -36890079
    .word -767779551, 806139691, -875987335, -295815755
    .word 61032103, -18811567, -5397303, -65906587
    .word 489406857, -150847004, -43280126, -528494579
    .word 85602199, -103064890, 43694600, -69582944
    .word 686430601, -826461180, 350380141, -557974709
    .word 100094176, -124394016, 19133030, -85905658
    .word 802639490, -997496094, 153424765, -688863991
    .word 113686905, 75989818, -102631576, -105172063
    .word 911637451, 609350426, -822986503, -843358269
    .word -11174958, -124449966, 104187304, -94880676
    .word -89610235, -997944748, 835461641, -760833252
    .word -131624308, -65771661, 47868829, 56678967
    .word -1055474671, -527412628, 383852628, 454499742
    .word -42960193, -103004466, 9208844, 86028778
    .word -344491046, -825976649, 73844275, 689851271
    .word -12853428, 29863522, -89611898, 18811567
    .word -103069622, 239470897, -718583748, 150847004
    .word 125894263, 109056324, -66781817, -93295924
    .word 1009526339, 874505549, -535512911, -748125374
    .word -125230913, 41361774, 103674458, 9277705
    .word -1004207040, 331673575, 831349210, 74396461
    .word -113686905, 105172063, -9208844, -41361774
    .word -911637451, 843358269, -73844275, -331673575
.Lwntt_f4_64:
    .word 1, -108418981, -85602199, -51384243
    .word 8, -869394795, -686430601, -412042181
    .word 1, -133180645, -108418981, 103795731
    .word 8, -1067954693, -869394795, 832321679
    .word 1, 103795731, -51384243, -27716441
    .word 8, 832321679, -412042181, -222253791
    .word -65525938, 12853428, 61032103, -42960193
    .word -525442214, 103069622, 489406857, -344491046
    .word -85602199, 7689060, -51384243, 11174958
    .word -686430601, 61657366, -412042181, 89610235
    .word 61032103, -125230913, -84254768, 87778518
    .word 489406857, -1004207040, -675625763, 703882161
    .word -33916982, -84254768, 33944773, 82729720
    .word -271974956, -675625763, 272197808, 663396642
    .word -65525938, -27716441, 12853428, -8529912
    .word -525442214, -222253791, 103069622, -68400026
    .word -95746923, 19133030, 125894263, 133180645
    .word -767779551, 153424765, 1009526339, 1067954693
    .word -95746923, 100094176, -131624308, 125894263
    .word -767779551, 802639490, -1055474671, 1009526339
    .word 61032103, 113686905, -42960193, -125230913
    .word 489406857, 911637451, -344491046, -1004207040
    .word 85602199, -11174958, -12853428, -113686905
    .word 686430601, -89610235, -103069622, -911637451
.Lwntt_f4_16:
    .word 1, -65525938, -33916982, -95746923
    .word 8, -525442214, -271974956, -767779551
    .word 1, -85602199, -65525938, 61032103
    .word 8, -686430601, -525442214, 489406857
    .word 1, 61032103, -95746923, 85602199
    .word 8, 489406857, -767779551, 686430601
.Lwntt_i4_three:
    .word 1, 123069908, -123069909, 1
    .word 8, 986878280, -986878288, 8
    .word 1, -123069909, 123069908, 1
    .word 8, -986878288, 986878280, 8
    .word 123069908, -123069909, 1, 123069908
    .word 986878280, -986878288, 8, 986878280
    .word -123069909, 123069908, 1, -123069909
    .word -986878288, 986878280, 8, -986878288
    .word -123069909, 1, 123069908, -123069909
    .word -986878288, 8, 986878280, -986878288
    .word 123069908, 1, -123069909, 123069908
    .word 986878280, 8, -986878288, 986878280
.Lwntt_i4_256:
    .word 1, 93295924, 66781817, -109056324
    .word 8, 748125374, 535512911, -874505549
    .word 1, -76312055, 93295924, -115773767
    .word 8, -611934394, 748125374, -928371670
    .word 1, -115773767, -109056324, -90600797
    .word 8, -928371670, -874505549, -726513574
    .word -125894263, -56678967, -47868829, 65771661
    .word -1009526339, -454499742, -383852628, 527412628
    .word 66781817, -109054147, -109056324, -16609849
    .word 535512911, -874488092, -874505549, -133191773
    .word -47868829, -68337271, 85905658, 119512422
    .word -383852628, -547985852, 688863991, 958351358
    .word 131624308, 85905658, -19133030, 124394016
    .word 1055474671, 688863991, -153424765, 997496094
    .word -125894263, -90600797, -56678967, 79258774
    .word -1009526339, -726513574, -454499742, 635563671
    .word -100094176, -103315132, -100530673, 56863967
    .word -802639490, -828467831, -806139691, 455983228
    .word -100094176, 36890079, 109241112, -100530673
    .word -802639490, 295815755, 875987335, -806139691
    .word -47868829, -41858411, 65771661, -68337271
    .word -383852628, -335656029, 527412628, -547985852
    .word 109295932, 49085493, 53351139, -92832252
    .word 876426928, 393608866, 427814412, -744407261
    .word 95746923, 49512767, 109295932, 116182726
    .word 767779551, 397035109, 876426928, 931651048
    .word 131624308, 51482722, 85905658, -109727088
    .word 1055474671, 412831869, 688863991, -879884300
    .word -33944773, 104779049, 48024787, -117958182
    .word -272197808, 840206752, 385103231, -945888151
    .word -82729720, 53351139, -87778518, 45027932
    .word -663396642, 427814412, -703882161, 361071921
    .word -19133030, 119512422, 124394016, -11138464
    .word -153424765, 958351358, 997496094, -89317595
    .word -17301820, -128454122, -103674458, -86028778
    .word -138740580, -1030053447, -831349210, -689851271
    .word -33944773, -66310113, 95481403, 48024787
    .word -272197808, -531730391, 765650387, 385103231
    .word -100094176, -105991916, 36890079, -103315132
    .word -802639490, -849932542, 295815755, -828467831
    .word 42960193, -75989818, 5397303, 133318442
    .word 344491046, -609350426, 43280126, 1069059666
    .word 84254768, 103258408, -17301820, -98734929
    .word 675625763, 828012970, -138740580, -791739902
    .word 109241112, -12548003, -100530673, 64047006
    .word 875987335, -100620467, -806139691, 513582891
    .word 8529912, 131651243, 109275852, -26039460
    .word 68400026, 1055690658, 876265909, -208806344
    .word 33916982, -103674458, 125230913, -9208844
    .word 271974956, -831349210, 1004207040, -73844275
    .word 95746923, 56863967, 49512767, 50438652
    .word 767779551, 455983228, 397035109, 404459635
    .word 65525938, -25972181, 21170150, 86036277
    .word 525442214, -208266844, 169760111, 689911404
    .word 42960193, 102631576, -113686905, 5397303
    .word 344491046, 822986503, -911637451, 43280126
    .word 109295932, -62606170, 116182726, 49085493
    .word 876426928, -502029053, 931651048, 393608866
    .word -7689060, -129717189, -318605, 24399380
    .word -61657366, -1040181783, -2554843, 195654799
    .word -61032103, -89611898, 8529912, 65633945
    .word -489406857, -718583748, 68400026, 526308305
    .word -82729720, -87759194, 53351139, 34404672
    .word -663396642, -703727205, 427814412, 275885666
    .word 108418981, 4639534, 39940868, 76312055
    .word 869394795, 37203695, 320279553, 611934394
    .word -12853428, 109275852, 27716441, 104187304
    .word -103069622, 876265909, 222253791, 835461641
    .word -87778518, -92832252, 45027932, -115743252
    .word -703882161, -744407261, 361071921, -928126975
    .word -66781817, 16609849, 56678967, 41858411
    .word -535512911, 133191773, 454499742, 335656029
    .word 65525938, 60714075, -11174958, 21170150
    .word 525442214, 486856640, -89610235, 169760111
    .word -33944773, 52392723, -66310113, 104779049
    .word -272197808, 420129024, -531730391, 840206752
    .word -131624308, 109727088, -124394016, 105991916
    .word -1055474671, 879884300, -997496094, 849932542
    .word 51384243, 43694600, -7689060, -24208587
    .word 412042181, 350380141, -61657366, -194124860
    .word 95481403, 64343714, 48024787, 73857514
    .word 765650387, 515962146, 385103231, 592251815
    .word -109241112, -64047006, -49512767, 62606170
    .word -875987335, -513582891, -397035109, 502029053
    .word 85602199, -318605, -103795731, 60464565
    .word 686430601, -2554843, -832321679, 484855858
    .word 84254768, -117958182, 103258408, 88837009
    .word 675625763, -945888151, 828012970, 712370035
    .word 82729720, -34404672, -45027932, -52392723
    .word 663396642, -275885666, -361071921, -420129024
    .word 108418981, 96764540, 133180645, 39940868
    .word 869394795, 775939662, 1067954693, 320279553
    .word -17301820, -122305998, -98734929, -128454122
    .word -138740580, -980752605, -791739902, -1030053447
    .word -95481403, -73857514, -103258408, 122305998
    .word -765650387, -592251815, -828012970, 980752605
.Lwntt_i4_64:
    .word 1, -125894263, 131624308, -100094176
    .word 8, -1009526339, 1055474671, -802639490
    .word 1, 66781817, -125894263, -47868829
    .word 8, 535512911, -1009526339, -383852628
    .word 1, -47868829, -100094176, 109295932
    .word 8, -383852628, -802639490, 876426928
    .word 95746923, -82729720, -33944773, 84254768
    .word 767779551, -663396642, -272197808, 675625763
    .word 131624308, -19133030, -100094176, 109241112
    .word 1055474671, -153424765, -802639490, 875987335
    .word -33944773, -17301820, 42960193, 8529912
    .word -272197808, -138740580, 344491046, 68400026
    .word 33916982, 42960193, -61032103, -12853428
    .word 271974956, 344491046, -489406857, -103069622
    .word 95746923, 109295932, -82729720, -87778518
    .word 767779551, 876426928, -663396642, -703882161
    .word 65525938, -7689060, 108418981, -66781817
    .word 525442214, -61657366, 869394795, -535512911
    .word 65525938, 51384243, 85602199, 108418981
    .word 525442214, 412042181, 686430601, 869394795
    .word -33944773, 95481403, 84254768, -17301820
    .word -272197808, 765650387, 675625763, -138740580
    .word -131624308, -109241112, 82729720, -95481403
    .word -1055474671, -875987335, 663396642, -765650387
.Lwntt_i4_16:
    .word 1, 95746923, 33916982, 65525938
    .word 8, 767779551, 271974956, 525442214
    .word 1, 131624308, 95746923, -33944773
    .word 8, 1055474671, 767779551, -272197808
    .word 1, -33944773, 65525938, -131624308
    .word 8, -272197808, 525442214, -1055474671
.section .note.GNU-stack,"",%progbits
