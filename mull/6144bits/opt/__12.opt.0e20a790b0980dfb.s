// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: tmp/m4mul/s6144/t99r/jobs/pDP0/sym/__12.sym.s; SHA-256: 540bc4e8362e1cbaa36063e2d2bf0b368502874216fd527cd03c5b20a8d73045
// CFGpreprocessor v1 input=43f708af9c976ddd33f7303e9972816932d82909f1f8e2ca8ba66382f3ce951d preset=gq1 seed=12 iterations=512 latency=0 contention=0 ooo=0 rob=off
// SLOTHY version: 0.1.12; revision unavailable for the runtime snapshot.
// SLOTHY Python source tree SHA-256: a30eb1429baf7b59b69f3ddfb1526c4d5fed01478e121f4a3dc5a7b7f5254b44
// CPU timing model: slothy-related/my_apple_m4p_frontend.py; SHA-256: a0cbe6577f1afd4c26e9396fc9c370d62e5176baf6d1a14b03f6e53c44aa8627
// CPU model revision: repository-local file; version unavailable.
// Architecture model: slothy-related/my_apple_m4_aarch64_neon.py; SHA-256: d469d5054f986262078ed0cfd75bb1f0ac5c06c43ca7c68bf3d9ddb7bf222128
// CPU timing extension: slothy-related/my_apple_m4_common.py; SHA-256: a567f901ba3cc1daeed02db4c7dd8d5f274c9b4ee194f63c1313989771bea22e
// Architecture runtime path: /work/slothy-related/my_apple_m4_aarch64_neon.py; version unavailable.
// Solver: OR-Tools 9.14.6206; execution host: hydra4.
// Effective configuration: {"allocation_stage": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "source_order_constraints": {"file": "tools/adjacent_source_order.py", "policy": "adjacent-strict-order-v1", "sha256": "64baef7b1896849bb427e55b620f122b1550198182abefff0d9c3464fee3d6b5", "slothy_core_sha256": "ae364ff72171d762fc5456623d222e9e8aa0d037067c4d0502215315cea58188", "solves": [{"adjacent_pairs": 37, "instructions": 38, "ordered_pairs": 703}]}, "timeout_seconds_per_solver_call": 45.0}, "allow_renaming": false, "allow_reordering": true, "allow_spills": false, "allow_useless_instructions": true, "architecture_input_binding": "static", "callee_saved_gpr_pool": [], "fixed_vector_regs": [], "functional_only": false, "hints": {"order_hint_orig_order": true, "rename_hint_orig_rename": true}, "inputs_are_outputs": false, "mode": "window", "outputs": ["x0", "x1", "x10", "x11", "x12", "x13", "x14", "x15", "x2", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "pass_scopes": {"allocation": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}]}, "scheduling": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}]}}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "region_boundary_contract": "Explicit shared register state is reserved and declared live in every region", "region_live_gprs": ["x10", "x11", "x12", "x13", "x14", "x15", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "region_stages": [{"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "source_order_constraints": {"file": "tools/adjacent_source_order.py", "policy": "adjacent-strict-order-v1", "sha256": "64baef7b1896849bb427e55b620f122b1550198182abefff0d9c3464fee3d6b5", "slothy_core_sha256": "ae364ff72171d762fc5456623d222e9e8aa0d037067c4d0502215315cea58188", "solves": [{"adjacent_pairs": 37, "instructions": 38, "ordered_pairs": 703}]}, "timeout_seconds_per_solver_call": 45.0}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 1.3571428571428572, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3684210526315789, "stride_instructions": 14, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "source_order_constraints": {"file": "tools/adjacent_source_order.py", "policy": "adjacent-strict-order-v1", "sha256": "64baef7b1896849bb427e55b620f122b1550198182abefff0d9c3464fee3d6b5", "slothy_core_sha256": "ae364ff72171d762fc5456623d222e9e8aa0d037067c4d0502215315cea58188", "solves": [{"adjacent_pairs": 37, "instructions": 38, "ordered_pairs": 703}]}, "timeout_seconds_per_solver_call": 45.0}, "region": ["slothy_zone1_begin", "slothy_zone1_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 1.3571428571428572, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3684210526315789, "stride_instructions": 14, "target_window_instructions": 28}}], "regions": [["slothy_zone0_begin", "slothy_zone0_end"], ["slothy_zone1_begin", "slothy_zone1_end"]], "reserved_regs": ["flags", "sp", "t0", "t00", "t01", "t02", "t03", "t04", "t05", "t06", "t07", "t0_0", "t0_1", "t0_10", "t0_11", "t0_12", "t0_13", "t0_14", "t0_15", "t0_2", "t0_3", "t0_4", "t0_5", "t0_6", "t0_7", "t0_8", "t0_9", "t1", "t10", "t10_0", "t10_1", "t10_10", "t10_11", "t10_12", "t10_13", "t10_14", "t10_15", "t10_2", "t10_3", "t10_4", "t10_5", "t10_6", "t10_7", "t10_8", "t10_9", "t11", "t11_0", "t11_1", "t11_10", "t11_11", "t11_12", "t11_13", "t11_14", "t11_15", "t11_2", "t11_3", "t11_4", "t11_5", "t11_6", "t11_7", "t11_8", "t11_9", "t12", "t12_0", "t12_1", "t12_10", "t12_11", "t12_12", "t12_13", "t12_14", "t12_15", "t12_2", "t12_3", "t12_4", "t12_5", "t12_6", "t12_7", "t12_8", "t12_9", "t13", "t13_0", "t13_1", "t13_10", "t13_11", "t13_12", "t13_13", "t13_14", "t13_15", "t13_2", "t13_3", "t13_4", "t13_5", "t13_6", "t13_7", "t13_8", "t13_9", "t14", "t14_0", "t14_1", "t14_10", "t14_11", "t14_12", "t14_13", "t14_14", "t14_15", "t14_2", "t14_3", "t14_4", "t14_5", "t14_6", "t14_7", "t14_8", "t14_9", "t15", "t15_0", "t15_1", "t15_10", "t15_11", "t15_12", "t15_13", "t15_14", "t15_15", "t15_2", "t15_3", "t15_4", "t15_5", "t15_6", "t15_7", "t15_8", "t15_9", "t16", "t17", "t18", "t19", "t1_0", "t1_1", "t1_10", "t1_11", "t1_12", "t1_13", "t1_14", "t1_15", "t1_2", "t1_3", "t1_4", "t1_5", "t1_6", "t1_7", "t1_8", "t1_9", "t2", "t20", "t21", "t22", "t23", "t24", "t25", "t26", "t27", "t28", "t29", "t2_0", "t2_1", "t2_10", "t2_11", "t2_12", "t2_13", "t2_14", "t2_15", "t2_2", "t2_3", "t2_4", "t2_5", "t2_6", "t2_7", "t2_8", "t2_9", "t3", "t30", "t31", "t32", "t33", "t34", "t35", "t36", "t37", "t38", "t39", "t3_0", "t3_1", "t3_10", "t3_11", "t3_12", "t3_13", "t3_14", "t3_15", "t3_2", "t3_3", "t3_4", "t3_5", "t3_6", "t3_7", "t3_8", "t3_9", "t4", "t40", "t41", "t42", "t43", "t44", "t45", "t46", "t47", "t48", "t49", "t4_0", "t4_1", "t4_10", "t4_11", "t4_12", "t4_13", "t4_14", "t4_15", "t4_2", "t4_3", "t4_4", "t4_5", "t4_6", "t4_7", "t4_8", "t4_9", "t5", "t50", "t51", "t52", "t53", "t54", "t55", "t56", "t57", "t58", "t59", "t5_0", "t5_1", "t5_10", "t5_11", "t5_12", "t5_13", "t5_14", "t5_15", "t5_2", "t5_3", "t5_4", "t5_5", "t5_6", "t5_7", "t5_8", "t5_9", "t6", "t60", "t61", "t62", "t63", "t64", "t65", "t66", "t67", "t68", "t69", "t6_0", "t6_1", "t6_10", "t6_11", "t6_12", "t6_13", "t6_14", "t6_15", "t6_2", "t6_3", "t6_4", "t6_5", "t6_6", "t6_7", "t6_8", "t6_9", "t7", "t70", "t71", "t72", "t73", "t74", "t75", "t76", "t77", "t78", "t79", "t7_0", "t7_1", "t7_10", "t7_11", "t7_12", "t7_13", "t7_14", "t7_15", "t7_2", "t7_3", "t7_4", "t7_5", "t7_6", "t7_7", "t7_8", "t7_9", "t8", "t80", "t81", "t82", "t83", "t84", "t85", "t86", "t87", "t88", "t89", "t8_0", "t8_1", "t8_10", "t8_11", "t8_12", "t8_13", "t8_14", "t8_15", "t8_2", "t8_3", "t8_4", "t8_5", "t8_6", "t8_7", "t8_8", "t8_9", "t9", "t90", "t91", "t92", "t93", "t94", "t95", "t96", "t97", "t98", "t99", "t9_0", "t9_1", "t9_10", "t9_11", "t9_12", "t9_13", "t9_14", "t9_15", "t9_2", "t9_3", "t9_4", "t9_5", "t9_6", "t9_7", "t9_8", "t9_9", "v10", "v11", "v12", "v13", "v14", "v15", "v8", "v9", "x0", "x1", "x10", "x11", "x12", "x13", "x14", "x15", "x18", "x19", "x2", "x20", "x21", "x22", "x23", "x24", "x25", "x26", "x27", "x28", "x29", "x3", "x30", "x4", "x5", "x6", "x7", "x8", "x9"], "seed": 42, "selfcheck": true, "selftest": false, "software_pipelining": false, "source_metadata": {"id": "mull_6144bits__12", "note": "Combine adjacent E/O and S records as signed vector residuals before scalar bit packing.", "parent": "mull_6144bits__10", "tags": "radix57, ternary, karatsuba, mixed-parity, short9, signed-carry"}, "stalls_first_attempt": 32, "timeout_seconds_per_solver_call": 3.0, "variable_size": true, "window_stage": {"allow_renaming": false, "estimate_performance": false, "factor": 1.3571428571428572, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3684210526315789, "stride_instructions": 14, "target_window_instructions": 28}, "workers": 2}
// Selfcheck passed. Callable correctness and speed are recorded in README.md.
// @id: mull_6144bits__12
// @tags: radix57, ternary, karatsuba, mixed-parity, short9, signed-carry
// @parent: mull_6144bits__10
// @note: Combine adjacent E/O and S records as signed vector residuals before scalar bit packing.
// @wide-recipe: balanced-grid m4-lanes-84-0-1-0-local-288-0-hold-511-7-6-1-edges-braid-8-0-edges-pack-3108-0-0-cube-3-trn-1-0-1
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15
// Child archive: mull/8192bits/opt/__49.opt.9934f295bd350ece.s; SHA-256: 9934f295bd350ece7b1bb80e6f356ae70affc6385992099b7328ac53fa17ee05
// Child archive: mull/8192bits/opt/__27.opt.9e9f2de06e846567.s; SHA-256: 9e9f2de06e846567738e94d6c56d28638800c502da18c4b11ca2d369712aaf4b

.text
.p2align 6
.global mul6144
.type mul6144, %function
mul6144:
    stp x19, x20, [sp, #-160]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp x0, x30, [sp, #80]
    stp d8, d9, [sp, #96]
    stp d10, d11, [sp, #112]
    stp d12, d13, [sp, #128]
    stp d14, d15, [sp, #144]
    sub sp, sp, #4, lsl #12
    sub sp, sp, #4064
    add x0, sp, #2, lsl #12
    add x0, x0, #2176
    add x4, x0, #288
    add x5, x4, #864
    add x6, x5, #864
    add x7, x6, #864
    add x8, x7, #864
    add x9, x8, #864
    add x10, x1, #256
    add x11, x2, #256
    add x12, x1, #512
    add x13, x2, #512
    adr x3, .Linterleaved_shifts
    ldp q20, q21, [x3, #0]
    ldp q22, q23, [x3, #32]
    ldp q24, q25, [x3, #64]
    ldp q26, q27, [x3, #96]
    movi v30.2d, #0
    ldr q31, [x3, #128]
    ldr q28, [x3, #144]
    ldur q12, [x1, #0]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v0.4s, v14.4s, v31.4s
    ldur q12, [x2, #0]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v1.4s, v14.4s, v31.4s
    ldur x14, [x1, #128]
    ldur x15, [x1, #136]
    lsl x16, x14, #5
    extr x17, x15, x14, #52
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d2, x16
    mov v2.d[1], x17
    srshl v2.4s, v2.4s, v31.4s
    ldur q12, [x2, #128]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v3.4s, v14.4s, v31.4s
    stp q0, q1, [x4, #-288]
    stp q2, q3, [x4, #0]
    sub v16.4s, v2.4s, v0.4s
    sub v17.4s, v3.4s, v1.4s
    stp q16, q17, [x4, #288]
    ldur q12, [x1, #255]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v4.4s, v14.4s, v31.4s
    ldur x14, [x2, #255]
    ldur x15, [x11, #7]
    extr x16, x15, x14, #5
    extr x17, x15, x14, #62
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d5, x16
    mov v5.d[1], x17
    srshl v5.4s, v5.4s, v31.4s
    ldur q12, [x10, #127]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v6.4s, v14.4s, v31.4s
    ldur q12, [x11, #127]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v7.4s, v14.4s, v31.4s
    stp q4, q5, [x5, #-288]
    stp q6, q7, [x5, #0]
    sub v16.4s, v6.4s, v4.4s
    sub v17.4s, v7.4s, v5.4s
    stp q16, q17, [x5, #288]
    ldur q12, [x12, #1]
    ldur q13, [x10, #253]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v8.4s, v14.4s, v31.4s
    ldur q12, [x13, #1]
    ldur q13, [x11, #253]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v9.4s, v14.4s, v31.4s
    ldur x14, [x12, #129]
    ldur x15, [x12, #137]
    lsl x16, x14, #5
    extr x17, x15, x14, #52
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d10, x16
    mov v10.d[1], x17
    srshl v10.4s, v10.4s, v31.4s
    ldur x14, [x13, #129]
    ldur x15, [x13, #137]
    lsl x16, x14, #5
    extr x17, x15, x14, #52
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d11, x16
    mov v11.d[1], x17
    srshl v11.4s, v11.4s, v31.4s
    stp q8, q9, [x6, #-288]
    stp q10, q11, [x6, #0]
    sub v16.4s, v10.4s, v8.4s
    sub v17.4s, v11.4s, v9.4s
    stp q16, q17, [x6, #288]
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v6.4s, v2.4s
    sub v15.4s, v7.4s, v3.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x7, #-288]
    stp q14, q15, [x7, #0]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x7, #288]
    sub v12.4s, v8.4s, v4.4s
    sub v13.4s, v9.4s, v5.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x8, #-288]
    stp q14, q15, [x8, #0]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x8, #288]
    sub v12.4s, v8.4s, v0.4s
    sub v13.4s, v9.4s, v1.4s
    sub v14.4s, v10.4s, v2.4s
    sub v15.4s, v11.4s, v3.4s
    stp q12, q13, [x9, #-288]
    stp q14, q15, [x9, #0]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #4896]
    str q17, [x0, #5040]
    addp v29.4s, v16.4s, v17.4s
    str q29, [x0, #5184]
    ldur q12, [x1, #14]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v0.4s, v14.4s, v31.4s
    ldur q12, [x2, #14]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v1.4s, v14.4s, v31.4s
    ldur x14, [x1, #141]
    ldur x15, [x1, #149]
    extr x16, x15, x14, #5
    extr x17, x15, x14, #62
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d2, x16
    mov v2.d[1], x17
    srshl v2.4s, v2.4s, v31.4s
    ldur q12, [x2, #141]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v3.4s, v14.4s, v31.4s
    stp q0, q1, [x4, #-256]
    stp q2, q3, [x4, #32]
    sub v16.4s, v2.4s, v0.4s
    sub v17.4s, v3.4s, v1.4s
    stp q16, q17, [x4, #320]
    ldur q12, [x10, #13]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v4.4s, v14.4s, v31.4s
    ldur x14, [x11, #13]
    ldur x15, [x11, #21]
    extr x16, x15, x14, #7
    bfxil x16, x16, #4, #32
    bfxil x15, x15, #4, #32
    fmov d5, x16
    mov v5.d[1], x15
    srshl v5.4s, v5.4s, v31.4s
    ldur q12, [x10, #143]
    ldur q13, [x10, #139]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v6.4s, v14.4s, v31.4s
    ldur q12, [x11, #143]
    ldur q13, [x11, #139]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v7.4s, v14.4s, v31.4s
    stp q4, q5, [x5, #-256]
    stp q6, q7, [x5, #32]
    sub v16.4s, v6.4s, v4.4s
    sub v17.4s, v7.4s, v5.4s
    stp q16, q17, [x5, #320]
    ldur q12, [x12, #15]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v8.4s, v14.4s, v31.4s
    ldur q12, [x13, #15]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v9.4s, v14.4s, v31.4s
    ldur x14, [x12, #142]
    ldur x15, [x12, #150]
    extr x16, x15, x14, #5
    extr x17, x15, x14, #62
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d10, x16
    mov v10.d[1], x17
    srshl v10.4s, v10.4s, v31.4s
    ldur x14, [x13, #142]
    ldur x15, [x13, #150]
    extr x16, x15, x14, #5
    extr x17, x15, x14, #62
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d11, x16
    mov v11.d[1], x17
    srshl v11.4s, v11.4s, v31.4s
    stp q8, q9, [x6, #-256]
    stp q10, q11, [x6, #32]
    sub v16.4s, v10.4s, v8.4s
    sub v17.4s, v11.4s, v9.4s
    stp q16, q17, [x6, #320]
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v6.4s, v2.4s
    sub v15.4s, v7.4s, v3.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x7, #-256]
    stp q14, q15, [x7, #32]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x7, #320]
    sub v12.4s, v8.4s, v4.4s
    sub v13.4s, v9.4s, v5.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x8, #-256]
    stp q14, q15, [x8, #32]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x8, #320]
    sub v12.4s, v8.4s, v0.4s
    sub v13.4s, v9.4s, v1.4s
    sub v14.4s, v10.4s, v2.4s
    sub v15.4s, v11.4s, v3.4s
    stp q12, q13, [x9, #-256]
    stp q14, q15, [x9, #32]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #4912]
    str q17, [x0, #5056]
    addp v29.4s, v16.4s, v17.4s
    str q29, [x0, #5200]
    ldur q12, [x1, #27]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v0.4s, v14.4s, v31.4s
    ldur q12, [x2, #27]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v1.4s, v14.4s, v31.4s
    ldur x14, [x1, #155]
    ldur x15, [x1, #163]
    extr x16, x15, x14, #7
    bfxil x16, x16, #4, #32
    bfxil x15, x15, #4, #32
    fmov d2, x16
    mov v2.d[1], x15
    srshl v2.4s, v2.4s, v31.4s
    ldur q12, [x2, #155]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v3.4s, v14.4s, v31.4s
    stp q0, q1, [x4, #-224]
    stp q2, q3, [x4, #64]
    sub v16.4s, v2.4s, v0.4s
    sub v17.4s, v3.4s, v1.4s
    stp q16, q17, [x4, #352]
    ldur q12, [x10, #29]
    ldur q13, [x10, #25]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v4.4s, v14.4s, v31.4s
    ldur x14, [x11, #28]
    ldur x15, [x11, #36]
    extr x16, x15, x14, #1
    extr x17, x15, x14, #58
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d5, x16
    mov v5.d[1], x17
    srshl v5.4s, v5.4s, v31.4s
    ldur q12, [x10, #157]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v6.4s, v14.4s, v31.4s
    ldur q12, [x11, #157]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v7.4s, v14.4s, v31.4s
    stp q4, q5, [x5, #-224]
    stp q6, q7, [x5, #64]
    sub v16.4s, v6.4s, v4.4s
    sub v17.4s, v7.4s, v5.4s
    stp q16, q17, [x5, #352]
    ldur q12, [x12, #28]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v8.4s, v14.4s, v31.4s
    ldur q12, [x13, #28]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v9.4s, v14.4s, v31.4s
    ldur x14, [x12, #156]
    ldur x15, [x12, #164]
    extr x16, x15, x14, #7
    bfxil x16, x16, #4, #32
    bfxil x15, x15, #4, #32
    fmov d10, x16
    mov v10.d[1], x15
    srshl v10.4s, v10.4s, v31.4s
    ldur x14, [x13, #156]
    ldur x15, [x13, #164]
    extr x16, x15, x14, #7
    bfxil x16, x16, #4, #32
    bfxil x15, x15, #4, #32
    fmov d11, x16
    mov v11.d[1], x15
    srshl v11.4s, v11.4s, v31.4s
    stp q8, q9, [x6, #-224]
    stp q10, q11, [x6, #64]
    sub v16.4s, v10.4s, v8.4s
    sub v17.4s, v11.4s, v9.4s
    stp q16, q17, [x6, #352]
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v6.4s, v2.4s
    sub v15.4s, v7.4s, v3.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x7, #-224]
    stp q14, q15, [x7, #64]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x7, #352]
    sub v12.4s, v8.4s, v4.4s
    sub v13.4s, v9.4s, v5.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x8, #-224]
    stp q14, q15, [x8, #64]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x8, #352]
    sub v12.4s, v8.4s, v0.4s
    sub v13.4s, v9.4s, v1.4s
    sub v14.4s, v10.4s, v2.4s
    sub v15.4s, v11.4s, v3.4s
    stp q12, q13, [x9, #-224]
    stp q14, q15, [x9, #64]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #4928]
    str q17, [x0, #5072]
    addp v29.4s, v16.4s, v17.4s
    str q29, [x0, #5216]
    ldur q12, [x1, #41]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v0.4s, v14.4s, v31.4s
    ldur q12, [x2, #41]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v1.4s, v14.4s, v31.4s
    ldur x14, [x1, #170]
    ldur x15, [x1, #178]
    extr x16, x15, x14, #1
    extr x17, x15, x14, #58
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d2, x16
    mov v2.d[1], x17
    srshl v2.4s, v2.4s, v31.4s
    ldur q12, [x2, #171]
    ldur q13, [x2, #167]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v3.4s, v14.4s, v31.4s
    stp q0, q1, [x4, #-192]
    stp q2, q3, [x4, #96]
    sub v16.4s, v2.4s, v0.4s
    sub v17.4s, v3.4s, v1.4s
    stp q16, q17, [x4, #384]
    ldur q12, [x10, #43]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v4.4s, v14.4s, v31.4s
    ldur x14, [x11, #43]
    ldur x15, [x11, #51]
    lsl x16, x14, #5
    extr x17, x15, x14, #52
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d5, x16
    mov v5.d[1], x17
    srshl v5.4s, v5.4s, v31.4s
    ldur q12, [x10, #170]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v6.4s, v14.4s, v31.4s
    ldur q12, [x11, #170]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v7.4s, v14.4s, v31.4s
    stp q4, q5, [x5, #-192]
    stp q6, q7, [x5, #96]
    sub v16.4s, v6.4s, v4.4s
    sub v17.4s, v7.4s, v5.4s
    stp q16, q17, [x5, #384]
    ldur q12, [x12, #42]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v8.4s, v14.4s, v31.4s
    ldur q12, [x13, #42]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v9.4s, v14.4s, v31.4s
    ldur x14, [x12, #171]
    ldur x15, [x12, #179]
    extr x16, x15, x14, #1
    extr x17, x15, x14, #58
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d10, x16
    mov v10.d[1], x17
    srshl v10.4s, v10.4s, v31.4s
    ldur x14, [x13, #171]
    ldur x15, [x13, #179]
    extr x16, x15, x14, #1
    extr x17, x15, x14, #58
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d11, x16
    mov v11.d[1], x17
    srshl v11.4s, v11.4s, v31.4s
    stp q8, q9, [x6, #-192]
    stp q10, q11, [x6, #96]
    sub v16.4s, v10.4s, v8.4s
    sub v17.4s, v11.4s, v9.4s
    stp q16, q17, [x6, #384]
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v6.4s, v2.4s
    sub v15.4s, v7.4s, v3.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x7, #-192]
    stp q14, q15, [x7, #96]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x7, #384]
    sub v12.4s, v8.4s, v4.4s
    sub v13.4s, v9.4s, v5.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x8, #-192]
    stp q14, q15, [x8, #96]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x8, #384]
    sub v12.4s, v8.4s, v0.4s
    sub v13.4s, v9.4s, v1.4s
    sub v14.4s, v10.4s, v2.4s
    sub v15.4s, v11.4s, v3.4s
    stp q12, q13, [x9, #-192]
    stp q14, q15, [x9, #96]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #4944]
    str q17, [x0, #5088]
    addp v29.4s, v16.4s, v17.4s
    str q29, [x0, #5232]
    ldur q12, [x1, #57]
    ldur q13, [x1, #53]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v0.4s, v14.4s, v31.4s
    ldur q12, [x2, #57]
    ldur q13, [x2, #53]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v1.4s, v14.4s, v31.4s
    ldur x14, [x1, #185]
    ldur x15, [x1, #193]
    lsl x16, x14, #5
    extr x17, x15, x14, #52
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d2, x16
    mov v2.d[1], x17
    srshl v2.4s, v2.4s, v31.4s
    ldur q12, [x2, #185]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v3.4s, v14.4s, v31.4s
    stp q0, q1, [x4, #-160]
    stp q2, q3, [x4, #128]
    sub v16.4s, v2.4s, v0.4s
    sub v17.4s, v3.4s, v1.4s
    stp q16, q17, [x4, #416]
    ldur q12, [x10, #56]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v4.4s, v14.4s, v31.4s
    ldur x14, [x11, #56]
    ldur x15, [x11, #64]
    extr x16, x15, x14, #5
    extr x17, x15, x14, #62
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d5, x16
    mov v5.d[1], x17
    srshl v5.4s, v5.4s, v31.4s
    ldur q12, [x10, #184]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v6.4s, v14.4s, v31.4s
    ldur q12, [x11, #184]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v7.4s, v14.4s, v31.4s
    stp q4, q5, [x5, #-160]
    stp q6, q7, [x5, #128]
    sub v16.4s, v6.4s, v4.4s
    sub v17.4s, v7.4s, v5.4s
    stp q16, q17, [x5, #416]
    ldur q12, [x12, #58]
    ldur q13, [x12, #54]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v8.4s, v14.4s, v31.4s
    ldur q12, [x13, #58]
    ldur q13, [x13, #54]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v9.4s, v14.4s, v31.4s
    ldur x14, [x12, #186]
    ldur x15, [x12, #194]
    lsl x16, x14, #5
    extr x17, x15, x14, #52
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d10, x16
    mov v10.d[1], x17
    srshl v10.4s, v10.4s, v31.4s
    ldur x14, [x13, #186]
    ldur x15, [x13, #194]
    lsl x16, x14, #5
    extr x17, x15, x14, #52
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d11, x16
    mov v11.d[1], x17
    srshl v11.4s, v11.4s, v31.4s
    stp q8, q9, [x6, #-160]
    stp q10, q11, [x6, #128]
    sub v16.4s, v10.4s, v8.4s
    sub v17.4s, v11.4s, v9.4s
    stp q16, q17, [x6, #416]
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v6.4s, v2.4s
    sub v15.4s, v7.4s, v3.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x7, #-160]
    stp q14, q15, [x7, #128]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x7, #416]
    sub v12.4s, v8.4s, v4.4s
    sub v13.4s, v9.4s, v5.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x8, #-160]
    stp q14, q15, [x8, #128]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x8, #416]
    sub v12.4s, v8.4s, v0.4s
    sub v13.4s, v9.4s, v1.4s
    sub v14.4s, v10.4s, v2.4s
    sub v15.4s, v11.4s, v3.4s
    stp q12, q13, [x9, #-160]
    stp q14, q15, [x9, #128]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #4960]
    str q17, [x0, #5104]
    addp v29.4s, v16.4s, v17.4s
    str q29, [x0, #5248]
    ldur q12, [x1, #71]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v0.4s, v14.4s, v31.4s
    ldur q12, [x2, #71]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v1.4s, v14.4s, v31.4s
    ldur x14, [x1, #198]
    ldur x15, [x1, #206]
    extr x16, x15, x14, #5
    extr x17, x15, x14, #62
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d2, x16
    mov v2.d[1], x17
    srshl v2.4s, v2.4s, v31.4s
    ldur q12, [x2, #198]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v3.4s, v14.4s, v31.4s
    stp q0, q1, [x4, #-128]
    stp q2, q3, [x4, #160]
    sub v16.4s, v2.4s, v0.4s
    sub v17.4s, v3.4s, v1.4s
    stp q16, q17, [x4, #448]
    ldur q12, [x10, #70]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v4.4s, v14.4s, v31.4s
    ldur x14, [x11, #70]
    ldur x15, [x11, #78]
    extr x16, x15, x14, #7
    bfxil x16, x16, #4, #32
    bfxil x15, x15, #4, #32
    fmov d5, x16
    mov v5.d[1], x15
    srshl v5.4s, v5.4s, v31.4s
    ldur q12, [x10, #200]
    ldur q13, [x10, #196]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v6.4s, v14.4s, v31.4s
    ldur q12, [x11, #200]
    ldur q13, [x11, #196]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v7.4s, v14.4s, v31.4s
    stp q4, q5, [x5, #-128]
    stp q6, q7, [x5, #160]
    sub v16.4s, v6.4s, v4.4s
    sub v17.4s, v7.4s, v5.4s
    stp q16, q17, [x5, #448]
    ldur q12, [x12, #72]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v8.4s, v14.4s, v31.4s
    ldur q12, [x13, #72]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v9.4s, v14.4s, v31.4s
    ldur x14, [x12, #199]
    ldur x15, [x12, #207]
    extr x16, x15, x14, #5
    extr x17, x15, x14, #62
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d10, x16
    mov v10.d[1], x17
    srshl v10.4s, v10.4s, v31.4s
    ldur x14, [x13, #199]
    ldur x15, [x13, #207]
    extr x16, x15, x14, #5
    extr x17, x15, x14, #62
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d11, x16
    mov v11.d[1], x17
    srshl v11.4s, v11.4s, v31.4s
    stp q8, q9, [x6, #-128]
    stp q10, q11, [x6, #160]
    sub v16.4s, v10.4s, v8.4s
    sub v17.4s, v11.4s, v9.4s
    stp q16, q17, [x6, #448]
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v6.4s, v2.4s
    sub v15.4s, v7.4s, v3.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x7, #-128]
    stp q14, q15, [x7, #160]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x7, #448]
    sub v12.4s, v8.4s, v4.4s
    sub v13.4s, v9.4s, v5.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x8, #-128]
    stp q14, q15, [x8, #160]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x8, #448]
    sub v12.4s, v8.4s, v0.4s
    sub v13.4s, v9.4s, v1.4s
    sub v14.4s, v10.4s, v2.4s
    sub v15.4s, v11.4s, v3.4s
    stp q12, q13, [x9, #-128]
    stp q14, q15, [x9, #160]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #4976]
    str q17, [x0, #5120]
    addp v29.4s, v16.4s, v17.4s
    str q29, [x0, #5264]
    ldur q12, [x1, #84]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v0.4s, v14.4s, v31.4s
    ldur q12, [x2, #84]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v1.4s, v14.4s, v31.4s
    ldur x14, [x1, #212]
    ldur x15, [x1, #220]
    extr x16, x15, x14, #7
    bfxil x16, x16, #4, #32
    bfxil x15, x15, #4, #32
    fmov d2, x16
    mov v2.d[1], x15
    srshl v2.4s, v2.4s, v31.4s
    ldur q12, [x2, #212]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v3.4s, v14.4s, v31.4s
    stp q0, q1, [x4, #-96]
    stp q2, q3, [x4, #192]
    sub v16.4s, v2.4s, v0.4s
    sub v17.4s, v3.4s, v1.4s
    stp q16, q17, [x4, #480]
    ldur q12, [x10, #86]
    ldur q13, [x10, #82]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v4.4s, v14.4s, v31.4s
    ldur x14, [x11, #85]
    ldur x15, [x11, #93]
    extr x16, x15, x14, #1
    extr x17, x15, x14, #58
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d5, x16
    mov v5.d[1], x17
    srshl v5.4s, v5.4s, v31.4s
    ldur q12, [x10, #214]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v6.4s, v14.4s, v31.4s
    ldur q12, [x11, #214]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v7.4s, v14.4s, v31.4s
    stp q4, q5, [x5, #-96]
    stp q6, q7, [x5, #192]
    sub v16.4s, v6.4s, v4.4s
    sub v17.4s, v7.4s, v5.4s
    stp q16, q17, [x5, #480]
    ldur q12, [x12, #85]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v8.4s, v14.4s, v31.4s
    ldur q12, [x13, #85]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v9.4s, v14.4s, v31.4s
    ldur x14, [x12, #213]
    ldur x15, [x12, #221]
    extr x16, x15, x14, #7
    bfxil x16, x16, #4, #32
    bfxil x15, x15, #4, #32
    fmov d10, x16
    mov v10.d[1], x15
    srshl v10.4s, v10.4s, v31.4s
    ldur x14, [x13, #213]
    ldur x15, [x13, #221]
    extr x16, x15, x14, #7
    bfxil x16, x16, #4, #32
    bfxil x15, x15, #4, #32
    fmov d11, x16
    mov v11.d[1], x15
    srshl v11.4s, v11.4s, v31.4s
    stp q8, q9, [x6, #-96]
    stp q10, q11, [x6, #192]
    sub v16.4s, v10.4s, v8.4s
    sub v17.4s, v11.4s, v9.4s
    stp q16, q17, [x6, #480]
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v6.4s, v2.4s
    sub v15.4s, v7.4s, v3.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x7, #-96]
    stp q14, q15, [x7, #192]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x7, #480]
    sub v12.4s, v8.4s, v4.4s
    sub v13.4s, v9.4s, v5.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x8, #-96]
    stp q14, q15, [x8, #192]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x8, #480]
    sub v12.4s, v8.4s, v0.4s
    sub v13.4s, v9.4s, v1.4s
    sub v14.4s, v10.4s, v2.4s
    sub v15.4s, v11.4s, v3.4s
    stp q12, q13, [x9, #-96]
    stp q14, q15, [x9, #192]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #4992]
    str q17, [x0, #5136]
    addp v29.4s, v16.4s, v17.4s
    str q29, [x0, #5280]
    ldur q12, [x1, #98]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v0.4s, v14.4s, v31.4s
    ldur q12, [x2, #98]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v1.4s, v14.4s, v31.4s
    ldur x14, [x1, #227]
    ldur x15, [x1, #235]
    extr x16, x15, x14, #1
    extr x17, x15, x14, #58
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d2, x16
    mov v2.d[1], x17
    srshl v2.4s, v2.4s, v31.4s
    ldur q12, [x2, #228]
    ldur q13, [x2, #224]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v3.4s, v14.4s, v31.4s
    stp q0, q1, [x4, #-64]
    stp q2, q3, [x4, #224]
    sub v16.4s, v2.4s, v0.4s
    sub v17.4s, v3.4s, v1.4s
    stp q16, q17, [x4, #512]
    ldur q12, [x10, #100]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v4.4s, v14.4s, v31.4s
    ldur x14, [x11, #100]
    ldur x15, [x11, #108]
    lsl x16, x14, #5
    extr x17, x15, x14, #52
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d5, x16
    mov v5.d[1], x17
    srshl v5.4s, v5.4s, v31.4s
    ldur q12, [x10, #227]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v6.4s, v14.4s, v31.4s
    ldur q12, [x11, #227]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v7.4s, v14.4s, v31.4s
    stp q4, q5, [x5, #-64]
    stp q6, q7, [x5, #224]
    sub v16.4s, v6.4s, v4.4s
    sub v17.4s, v7.4s, v5.4s
    stp q16, q17, [x5, #512]
    ldur q12, [x12, #99]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v8.4s, v14.4s, v31.4s
    ldur q12, [x13, #99]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v9.4s, v14.4s, v31.4s
    ldur x14, [x12, #228]
    ldur x15, [x12, #236]
    extr x16, x15, x14, #1
    extr x17, x15, x14, #58
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d10, x16
    mov v10.d[1], x17
    srshl v10.4s, v10.4s, v31.4s
    ldur x14, [x13, #228]
    ldur x15, [x13, #236]
    extr x16, x15, x14, #1
    extr x17, x15, x14, #58
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d11, x16
    mov v11.d[1], x17
    srshl v11.4s, v11.4s, v31.4s
    stp q8, q9, [x6, #-64]
    stp q10, q11, [x6, #224]
    sub v16.4s, v10.4s, v8.4s
    sub v17.4s, v11.4s, v9.4s
    stp q16, q17, [x6, #512]
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v6.4s, v2.4s
    sub v15.4s, v7.4s, v3.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x7, #-64]
    stp q14, q15, [x7, #224]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x7, #512]
    sub v12.4s, v8.4s, v4.4s
    sub v13.4s, v9.4s, v5.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x8, #-64]
    stp q14, q15, [x8, #224]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x8, #512]
    sub v12.4s, v8.4s, v0.4s
    sub v13.4s, v9.4s, v1.4s
    sub v14.4s, v10.4s, v2.4s
    sub v15.4s, v11.4s, v3.4s
    stp q12, q13, [x9, #-64]
    stp q14, q15, [x9, #224]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #5008]
    str q17, [x0, #5152]
    addp v29.4s, v16.4s, v17.4s
    str q29, [x0, #5296]
    ldur q12, [x1, #114]
    ldur q13, [x1, #110]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v0.4s, v14.4s, v31.4s
    ldur q12, [x2, #114]
    ldur q13, [x2, #110]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v1.4s, v14.4s, v31.4s
    ldur x14, [x1, #242]
    ldur x15, [x1, #250]
    lsl x16, x14, #5
    extr x17, x15, x14, #52
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d2, x16
    mov v2.d[1], x17
    srshl v2.4s, v2.4s, v31.4s
    ldur q12, [x2, #242]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v3.4s, v14.4s, v31.4s
    stp q0, q1, [x4, #-32]
    stp q2, q3, [x4, #256]
    sub v16.4s, v2.4s, v0.4s
    sub v17.4s, v3.4s, v1.4s
    stp q16, q17, [x4, #544]
    ldur q12, [x10, #113]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v4.4s, v14.4s, v31.4s
    ldur x14, [x11, #113]
    ldur x15, [x11, #121]
    extr x16, x15, x14, #5
    extr x17, x15, x14, #62
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d5, x16
    mov v5.d[1], x17
    srshl v5.4s, v5.4s, v31.4s
    ldur q12, [x10, #241]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v6.4s, v14.4s, v31.4s
    ldur q12, [x11, #241]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v7.4s, v14.4s, v31.4s
    stp q4, q5, [x5, #-32]
    stp q6, q7, [x5, #256]
    sub v16.4s, v6.4s, v4.4s
    sub v17.4s, v7.4s, v5.4s
    stp q16, q17, [x5, #544]
    ldur q12, [x12, #115]
    ldur q13, [x12, #111]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v8.4s, v14.4s, v31.4s
    ldur q12, [x13, #115]
    ldur q13, [x13, #111]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v9.4s, v14.4s, v31.4s
    ldur x14, [x12, #240]
    ldur x15, [x12, #248]
    extr x16, x15, x14, #19
    lsr x17, x15, #12
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d10, x16
    mov v10.d[1], x17
    srshl v10.4s, v10.4s, v31.4s
    ldur x14, [x13, #240]
    ldur x15, [x13, #248]
    extr x16, x15, x14, #19
    lsr x17, x15, #12
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d11, x16
    mov v11.d[1], x17
    srshl v11.4s, v11.4s, v31.4s
    stp q8, q9, [x6, #-32]
    stp q10, q11, [x6, #256]
    sub v16.4s, v10.4s, v8.4s
    sub v17.4s, v11.4s, v9.4s
    stp q16, q17, [x6, #544]
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v6.4s, v2.4s
    sub v15.4s, v7.4s, v3.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x7, #-32]
    stp q14, q15, [x7, #256]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x7, #544]
    sub v12.4s, v8.4s, v4.4s
    sub v13.4s, v9.4s, v5.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x8, #-32]
    stp q14, q15, [x8, #256]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x8, #544]
    sub v12.4s, v8.4s, v0.4s
    sub v13.4s, v9.4s, v1.4s
    sub v14.4s, v10.4s, v2.4s
    sub v15.4s, v11.4s, v3.4s
    stp q12, q13, [x9, #-32]
    stp q14, q15, [x9, #256]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    str q16, [x0, #5024]
    str q17, [x0, #5168]
    addp v29.4s, v16.4s, v17.4s
    str q29, [x0, #5312]
    add x0, sp, #368
    add x3, sp, #2, lsl #12
    add x3, x3, #2464
.p2align 4
.Lm4_tile_loop:
    ldp q0, q3, [x3, #-288]
    ldp q1, q4, [x3, #-256]
    ldp q5, q7, [x3, #-224]
    ldp q6, q8, [x3, #-192]
    ldp q12, q9, [x3, #-160]
    ldp q13, q10, [x3, #-128]
    ldp q14, q16, [x3, #-96]
    ldp q15, q17, [x3, #-64]
    ldp q2, q11, [x3, #-32]
    addp v18.4s, v0.4s, v3.4s
    addp v19.4s, v1.4s, v4.4s
    addp v20.4s, v5.4s, v7.4s
    addp v21.4s, v6.4s, v8.4s
    addp v22.4s, v12.4s, v9.4s
    addp v23.4s, v13.4s, v10.4s
    addp v24.4s, v14.4s, v16.4s
    addp v25.4s, v15.4s, v17.4s
    addp v26.4s, v2.4s, v11.4s
    stp q18, q19, [x3, #-144]
    stp q20, q21, [x3, #-112]
    stp q22, q23, [x3, #-80]
    stp q24, q25, [x3, #-48]
    stur q26, [x3, #-16]
    ldp w12, w13, [x3, #-104]
    ldp w4, w30, [x3, #-128]
    ldp w10, w11, [x3, #-120]
    ldp w6, w7, [x3, #-112]
    ldp w1, w2, [x3, #-144]
    ext v18.16b, v0.16b, v0.16b, #8
    smull2 v19.2d, v18.4s, v3.4s
    ldp w8, w9, [x3, #-136]
    smull v20.2d, v1.2s, v4.2s
    ext v21.16b, v1.16b, v1.16b, #8
    smull v22.2d, v0.2s, v3.2s
    ext v23.16b, v1.16b, v5.16b, #8
    smull2 v24.2d, v1.4s, v7.4s
    smlal v19.2d, v18.2s, v3.2s
    smull x24, w4, w10
    smull v18.2d, v18.2s, v4.2s
    smlal v20.2d, v21.2s, v7.2s
    smull x26, w30, w13
    smlal2 v20.2d, v23.4s, v4.4s
    smaddl x24, w30, w12, x24
    smull v25.2d, v0.2s, v4.2s
    smull x27, w6, w13
    sub v26.4s, v0.4s, v23.4s
    smlal2 v18.2d, v21.4s, v3.4s
    smull x28, w7, w13
    smlal2 v18.2d, v1.4s, v4.4s
    ext v27.16b, v4.16b, v7.16b, #8
    smaddl x26, w6, w12, x26
    ext v28.16b, v4.16b, v4.16b, #8
    smlal v24.2d, v5.2s, v7.2s
    smull x14, w1, w8
    sub v21.4s, v21.4s, v5.4s
    sub v28.4s, v28.4s, v7.4s
    smull x15, w1, w9
    smlal2 v25.2d, v0.4s, v3.4s
    sub v29.4s, v3.4s, v27.4s
    smull x16, w1, w10
    add v30.2d, v19.2d, v20.2d
    smull x21, w2, w10
    smaddl x16, w2, w9, x16
    sub w1, w1, w30
    add v31.2d, v22.2d, v18.2d
    smaddl x21, w4, w9, x21
    smlsl2 v18.2d, v26.4s, v28.4s
    smlsl2 v18.2d, v21.4s, v29.4s
    smlsl2 v20.2d, v21.4s, v28.4s
    smlal2 v24.2d, v5.4s, v4.4s
    smaddl x26, w7, w11, x26
    sub w9, w9, w12
    smaddl x15, w2, w8, x15
    ext v21.16b, v21.16b, v26.16b, #8
    smull2 v28.2d, v21.4s, v28.4s
    smaddl x27, w7, w12, x27
    smlsl v31.2d, v26.2s, v29.2s
    sub w10, w10, w13
    ldp w12, w13, [x3, #-56]
    smlal v25.2d, v1.2s, v3.2s
    smaddl x21, w30, w11, x21
    sub w2, w2, w6
    stp q22, q19, [x0, #-368]
    smaddl x16, w4, w8, x16
    smull2 v23.2d, v23.4s, v7.4s
    ext v22.16b, v29.16b, v29.16b, #8
    smaddl x24, w6, w11, x24
    ldp w6, w5, [x3, #-64]
    smlsl v30.2d, v26.2s, v22.2s
    sub w8, w8, w11
    sub w4, w4, w7
    smlsl2 v30.2d, v26.4s, v22.4s
    add x20, x16, x26
    smsubl x20, w1, w10, x20
    smull2 v19.2d, v12.4s, v10.4s
    smsubl x20, w4, w8, x20
    smull v22.2d, v6.2s, v9.2s
    sub v28.2d, v24.2d, v28.2d
    add x17, x14, x21
    smsubl x20, w2, w9, x20
    add x19, x15, x24
    smsubl x19, w1, w9, x19
    stp x14, x15, [x0, #192]
    add v28.2d, v25.2d, v28.2d
    smlsl v28.2d, v21.2s, v29.2s
    smlsl2 v28.2d, v26.4s, v29.4s
    smsubl x19, w2, w8, x19
    smlal2 v23.2d, v5.4s, v27.4s
    ext v27.16b, v9.16b, v10.16b, #8
    smsubl x21, w2, w10, x21
    smsubl x17, w1, w8, x17
    ldp w1, w2, [x3, #-96]
    smull2 v29.2d, v5.4s, v7.4s
    ext v26.16b, v12.16b, v13.16b, #8
    smsubl x24, w4, w10, x24
    ldp w10, w11, [x3, #-72]
    stp q25, q31, [x0, #-336]
    smlal v19.2d, v13.2s, v10.2s
    smsubl x21, w4, w9, x21
    ldp w4, w30, [x3, #-80]
    ldp w8, w9, [x3, #-88]
    smlal2 v22.2d, v6.4s, v8.4s
    smull x22, w6, w13
    smull x23, w5, w13
    ext v31.16b, v6.16b, v6.16b, #8
    sub v25.4s, v8.4s, v27.4s
    smull x15, w2, w10
    smlal v22.2d, v12.2s, v8.2s
    smull x7, w30, w13
    smlal2 v29.2d, v31.4s, v8.4s
    smaddl x25, w5, w12, x22
    sub v21.4s, v6.4s, v26.4s
    smull x14, w4, w10
    smlal v29.2d, v31.2s, v8.2s
    stp x19, x20, [x0, #224]
    stp x16, x17, [x0, #208]
    smull v31.2d, v31.2s, v9.2s
    stp q30, q28, [x0, #-304]
    smaddl x28, w1, w9, x28
    smaddl x28, w2, w8, x28
    ext v28.16b, v6.16b, v12.16b, #8
    smlal v23.2d, v6.2s, v8.2s
    smull x22, w1, w10
    add v24.2d, v24.2d, v22.2d
    sub w10, w10, w13
    smaddl x15, w4, w9, x15
    smull v30.2d, v12.2s, v9.2s
    add x24, x24, x28
    smlal2 v19.2d, v13.4s, v9.4s
    smaddl x19, w2, w9, x22
    smlal2 v31.2d, v28.4s, v8.4s
    sub w2, w2, w6
    add v20.2d, v20.2d, v29.2d
    smaddl x20, w4, w8, x19
    sub w9, w9, w12
    add v18.2d, v18.2d, v23.2d
    smaddl x17, w6, w12, x7
    smlal2 v31.2d, v12.4s, v9.4s
    sub w4, w4, w5
    smlal v30.2d, v26.2s, v10.2s
    smaddl x17, w5, w11, x17
    add x26, x26, x20
    sub v28.4s, v28.4s, v13.4s
    smlal2 v30.2d, v26.4s, v9.4s
    smaddl x27, w1, w8, x27
    add v22.2d, v22.2d, v19.2d
    sub w8, w8, w11
    add x16, x20, x17
    add v23.2d, v23.2d, v31.2d
    smlsl2 v31.2d, v28.4s, v25.4s
    smaddl x15, w30, w11, x15
    smlsl2 v22.2d, v21.4s, v25.4s
    smsubl x13, w2, w9, x16
    smlsl v23.2d, v21.2s, v25.2s
    add v29.2d, v29.2d, v30.2d
    add x21, x21, x27
    stp x21, x24, [x0, #240]
    smsubl x22, w4, w8, x13
    smull2 v26.2d, v26.4s, v10.4s
    stp q24, q23, [x0, #-240]
    ldp w19, w13, [x3, #-8]
    sub w1, w1, w30
    add x27, x27, x15
    ext v23.16b, v28.16b, v21.16b, #8
    ldp w7, w5, [x3, #-16]
    smsubl x15, w4, w9, x15
    smlsl v22.2d, v23.2s, v25.2s
    smlsl2 v29.2d, v23.4s, v25.4s
    smaddl x16, w30, w12, x14
    ldp w20, w30, [x3, #-32]
    smaddl x16, w6, w11, x16
    ldp w6, w11, [x3, #-24]
    smlsl v29.2d, v28.2s, v25.2s
    stp q18, q20, [x0, #-272]
    smull v20.2d, v14.2s, v17.2s
    smlal2 v26.2d, v13.4s, v27.4s
    sub v0.4s, v0.4s, v6.4s
    smlal v26.2d, v14.2s, v16.2s
    smull2 v27.2d, v13.4s, v10.4s
    smsubl x27, w1, w8, x27
    ext v18.16b, v9.16b, v9.16b, #8
    sub v18.4s, v18.4s, v10.4s
    smlsl2 v22.2d, v23.4s, v18.4s
    smlsl2 v31.2d, v21.4s, v18.4s
    smsubl x14, w1, w10, x22
    sub v1.4s, v1.4s, v12.4s
    smlal2 v20.2d, v14.4s, v16.4s
    stp q29, q22, [x0, #-208]
    smlal v20.2d, v15.2s, v16.2s
    ldp w12, w22, [x3, #-48]
    smull2 v22.2d, v15.4s, v11.4s
    smsubl x15, w2, w10, x15
    ext v29.16b, v16.16b, v17.16b, #8
    smlsl2 v30.2d, v28.4s, v18.4s
    ext v18.16b, v14.16b, v15.16b, #8
    smlal v27.2d, v14.2s, v29.2s
    add x28, x28, x16
    smlal v27.2d, v18.2s, v16.2s
    ext v28.16b, v15.16b, v2.16b, #8
    ext v21.16b, v17.16b, v11.16b, #8
    smsubl x28, w1, w9, x28
    smull2 v23.2d, v14.4s, v29.4s
    smlal2 v22.2d, v28.4s, v21.4s
    ldp w1, w9, [x3, #-40]
    sub v5.4s, v5.4s, v13.4s
    smlal2 v22.2d, v2.4s, v17.4s
    add v31.2d, v31.2d, v26.2d
    smlal2 v23.2d, v18.4s, v16.4s
    smull2 v25.2d, v18.4s, v29.4s
    sub v3.4s, v3.4s, v8.4s
    smsubl x16, w4, w10, x16
    sub v8.4s, v8.4s, v16.4s
    smlal2 v23.2d, v15.4s, v17.4s
    sub v7.4s, v7.4s, v10.4s
    add v19.2d, v19.2d, v20.2d
    smull x4, w30, w13
    smull2 v24.2d, v28.4s, v11.4s
    smlal2 v25.2d, v15.4s, v21.4s
    smsubl x28, w2, w8, x28
    smlal2 v25.2d, v28.4s, v17.4s
    add v20.2d, v20.2d, v22.2d
    stp x28, x14, [x0, #272]
    smlal2 v24.2d, v2.4s, v21.4s
    add v26.2d, v26.2d, v23.2d
    sub w10, w12, w30
    sub v4.4s, v4.4s, v9.4s
    sub v28.4s, v14.4s, v28.4s
    smaddl x2, w7, w19, x4
    sub v21.4s, v16.4s, v21.4s
    smull2 v16.2d, v2.4s, v11.4s
    smull x28, w7, w13
    add v23.2d, v23.2d, v24.2d
    sub v18.4s, v18.4s, v2.4s
    add v30.2d, v30.2d, v27.2d
    smlsl v26.2d, v28.2s, v21.2s
    sub v29.4s, v29.4s, v11.4s
    smlsl2 v23.2d, v18.4s, v21.4s
    add v27.2d, v27.2d, v25.2d
    smlsl2 v20.2d, v28.4s, v21.4s
    ext v21.16b, v29.16b, v21.16b, #8
    smlsl2 v20.2d, v18.4s, v21.4s
    smull x4, w20, w6
    sub v14.4s, v6.4s, v14.4s
    smull x8, w12, w6
    sub v15.4s, v12.4s, v15.4s
    sub w14, w6, w13
    smlsl v27.2d, v28.2s, v29.2s
    smlsl2 v27.2d, v28.4s, v21.4s
    stp q22, q24, [x0, #144]
    ldp q12, q6, [x0, #-240]
    add v22.2d, v19.2d, v22.2d
    smaddl x23, w12, w9, x23
    smaddl x12, w12, w1, x25
    smlsl2 v23.2d, v28.4s, v29.4s
    sub w25, w1, w11
    sub v11.4s, v10.4s, v11.4s
    smull x6, w22, w6
    sub v17.4s, v9.4s, v17.4s
    ldp q9, q10, [x0, #-208]
    smaddl x8, w22, w9, x8
    add x15, x15, x12
    smaddl x6, w20, w9, x6
    add v12.2d, v12.2d, v22.2d
    smaddl x6, w30, w11, x6
    smlsl v20.2d, v28.2s, v21.2s
    smaddl x8, w20, w1, x8
    add x12, x12, x6
    smaddl x23, w22, w1, x23
    add v25.2d, v25.2d, v16.2d
    add x17, x17, x8
    add x16, x16, x23
    smlsl v12.2d, v14.2s, v17.2s
    smaddl x1, w5, w11, x2
    str q16, [x0, #176]
    smsubl x2, w10, w25, x12
    smlsl2 v22.2d, v15.4s, v11.4s
    sub w12, w22, w7
    sub v2.4s, v13.4s, v2.4s
    smlsl2 v12.2d, v14.4s, v8.4s
    addp v13.4s, v14.4s, v8.4s
    addp v21.4s, v15.4s, v17.4s
    stp q13, q21, [x0, #-80]
    addp v13.4s, v2.4s, v11.4s
    stur q13, [x0, #-48]
    add v16.2d, v27.2d, v16.2d
    sub w9, w9, w19
    sub w20, w20, w5
    smaddl x28, w5, w19, x28
    smlsl v12.2d, v15.2s, v8.2s
    add x8, x8, x1
    smaddl x4, w30, w19, x4
    add x19, x17, x1
    smlsl v22.2d, v2.2s, v11.2s
    add x6, x6, x28
    add x22, x2, x28
    add v10.2d, v20.2d, v10.2d
    stp x1, x28, [x0, #448]
    smlsl2 v25.2d, v18.4s, v29.4s
    smsubl x1, w12, w9, x8
    stp x15, x16, [x0, #288]
    ext v29.16b, v14.16b, v14.16b, #8
    smull x30, w5, w13
    ldp q18, q13, [x0, #-272]
    smlsl2 v22.2d, v2.4s, v17.4s
    ldp w5, w8, [x0, #-48]
    add v9.2d, v9.2d, v16.2d
    smaddl x4, w7, w11, x4
    smlsl2 v16.2d, v2.4s, v11.4s
    ext v21.16b, v15.16b, v15.16b, #8
    stp x30, xzr, [x0, #464]
    smlsl2 v10.2d, v29.4s, v11.4s
    smsubl x1, w20, w25, x1
    stp q23, q25, [x0, #112]
    smsubl x6, w20, w9, x6
    smlsl v10.2d, v29.2s, v11.2s
    add x28, x23, x4
    add v25.2d, v30.2d, v25.2d
    str q20, [x0, #96]
    add x4, x4, x30
    smlsl2 v10.2d, v21.4s, v17.4s
    ext v28.16b, v2.16b, v2.16b, #8
    smsubl x4, w20, w14, x4
    smlsl v10.2d, v21.2s, v17.2s
    add v23.2d, v31.2d, v23.2d
    smsubl x7, w10, w9, x28
    ldp x9, x23, [x0, #272]
    smlsl v9.2d, v14.2s, v11.2s
    smsubl x1, w10, w14, x1
    add x16, x16, x4
    add v13.2d, v13.2d, v25.2d
    smlsl2 v9.2d, v14.4s, v17.4s
    smsubl x6, w12, w14, x6
    ldp w10, w13, [x0, #-40]
    add v18.2d, v18.2d, v23.2d
    smlsl2 v23.2d, v14.4s, v11.4s
    add v24.2d, v26.2d, v24.2d
    smsubl x7, w12, w25, x7
    smlsl2 v10.2d, v28.4s, v8.4s
    smlsl2 v13.2d, v29.4s, v8.4s
    str x1, [x0, #424]
    stp x6, x4, [x0, #432]
    add v6.2d, v6.2d, v24.2d
    stp x7, x1, [x0, #320]
    smlsl v23.2d, v15.2s, v11.2s
    add x1, x1, x23
    smlsl v9.2d, v15.2s, v17.2s
    add x15, x15, x6
    smlsl2 v24.2d, v28.4s, v11.4s
    add x14, x7, x30
    ldp w4, w30, [x0, #-64]
    smlsl v24.2d, v28.2s, v11.2s
    smlsl2 v9.2d, v15.4s, v8.4s
    smlsl2 v25.2d, v21.4s, v11.4s
    smlsl v25.2d, v21.2s, v11.2s
    add x6, x24, x16
    smsubl x16, w4, w13, x16
    add x24, x21, x15
    smlsl v13.2d, v29.2s, v8.2s
    stp q24, q16, [x0, #64]
    smsubl x16, w30, w10, x16
    ldp w7, w11, [x0, #-80]
    add v11.4s, v7.4s, v11.4s
    add x9, x9, x14
    smlsl2 v23.2d, v15.4s, v17.4s
    smsubl x12, w8, w13, x14
    add v15.4s, v1.4s, v15.4s
    smsubl x21, w7, w13, x1
    smlsl v23.2d, v2.2s, v17.2s
    smlsl v18.2d, v14.2s, v8.2s
    smsubl x15, w11, w13, x15
    ldp w1, w14, [x0, #-56]
    smlsl v10.2d, v28.2s, v8.2s
    smsubl x15, w4, w10, x15
    add v14.4s, v0.4s, v14.4s
    smsubl x21, w11, w10, x21
    smlsl2 v23.2d, v2.4s, v8.4s
    ext v16.16b, v15.16b, v15.16b, #8
    smlsl2 v6.2d, v29.4s, v17.4s
    smsubl x21, w4, w14, x21
    ext v24.16b, v14.16b, v14.16b, #8
    smlsl2 v25.2d, v28.4s, v17.4s
    smsubl x28, w7, w10, x9
    smlsl v25.2d, v28.2s, v17.2s
    smlsl v6.2d, v29.2s, v17.2s
    smsubl x21, w30, w1, x21
    add v17.4s, v4.4s, v17.4s
    stp q10, q23, [x0, #0]
    smsubl x28, w11, w14, x28
    smlsl v27.2d, v14.2s, v11.2s
    ldp w9, w20, [x0, #-72]
    smsubl x16, w5, w14, x16
    smlsl v9.2d, v2.2s, v8.2s
    stp q25, q22, [x0, #32]
    smlsl2 v20.2d, v24.4s, v11.4s
    smsubl x24, w7, w9, x24
    add v2.4s, v5.4s, v2.4s
    smsubl x6, w7, w20, x6
    smlsl v19.2d, v14.2s, v17.2s
    smsubl x16, w8, w1, x16
    smsubl x6, w11, w9, x6
    add x23, x27, x22
    ext v22.16b, v2.16b, v2.16b, #8
    smsubl x25, w5, w13, x22
    add x22, x26, x19
    smsubl x25, w8, w10, x25
    smsubl x13, w30, w13, x19
    smlsl2 v26.2d, v24.4s, v17.4s
    smlsl v26.2d, v24.2s, v17.2s
    stp x25, x12, [x0, #408]
    smlsl2 v9.2d, v2.4s, v11.4s
    smsubl x10, w5, w10, x13
    stur q9, [x0, #-16]
    smlsl v20.2d, v24.2s, v11.2s
    smsubl x12, w7, w14, x23
    smsubl x12, w11, w1, x12
    smlsl2 v18.2d, v14.4s, v11.4s
    smsubl x19, w7, w1, x22
    add v9.4s, v3.4s, v8.4s
    smlsl2 v27.2d, v14.4s, v17.4s
    smsubl x7, w11, w20, x19
    addp v10.4s, v14.4s, v9.4s
    addp v23.4s, v15.4s, v17.4s
    stp q10, q23, [x0, #-128]
    addp v10.4s, v2.4s, v11.4s
    stur q10, [x0, #-96]
    smlsl2 v20.2d, v16.4s, v17.4s
    ldp w11, w13, [x0, #-88]
    smlsl2 v6.2d, v21.4s, v8.4s
    ldp q25, q23, [x0, #-304]
    smsubl x28, w4, w1, x28
    smlsl v20.2d, v16.2s, v17.2s
    smlsl v18.2d, v15.2s, v11.2s
    smsubl x10, w8, w14, x10
    smsubl x15, w30, w14, x15
    smlsl2 v12.2d, v15.4s, v11.4s
    smsubl x15, w5, w1, x15
    stp x16, x10, [x0, #392]
    smlsl v6.2d, v21.2s, v8.2s
    ldp w1, w10, [x0, #-128]
    smsubl x7, w4, w9, x7
    smlsl v27.2d, v15.2s, v17.2s
    smsubl x19, w30, w20, x28
    smlsl2 v13.2d, v16.4s, v11.4s
    smlsl v12.2d, v2.2s, v11.2s
    smsubl x4, w4, w20, x12
    smlsl2 v12.2d, v2.4s, v17.4s
    smsubl x21, w5, w20, x21
    smlsl2 v18.2d, v15.4s, v17.4s
    ldp w12, w14, [x0, #-104]
    smlsl2 v30.2d, v24.4s, v9.4s
    smsubl x15, w8, w20, x15
    smlsl2 v6.2d, v22.4s, v11.4s
    ldp q8, q21, [x0, #-208]
    smsubl x30, w30, w9, x4
    smsubl x21, w8, w9, x21
    smlsl v6.2d, v22.2s, v11.2s
    smsubl x22, w1, w14, x2
    stp q12, q6, [x0, #-48]
    smsubl x2, w5, w9, x19
    ldp x8, x19, [x0, #288]
    ldp q6, q12, [x0, #-272]
    ldp w28, w9, [x0, #-112]
    smlsl2 v20.2d, v22.4s, v9.4s
    stp x21, x15, [x0, #376]
    smlsl v20.2d, v22.2s, v9.2s
    ldp w4, w25, [x0, #-120]
    smlsl v18.2d, v2.2s, v17.2s
    ldp x16, x5, [x0, #320]
    smsubl x24, w10, w13, x24
    ldp w15, w20, [x0, #-96]
    smsubl x7, w9, w13, x7
    smlsl2 v19.2d, v14.4s, v9.4s
    smsubl x24, w28, w11, x24
    smlsl2 v26.2d, v16.4s, v9.4s
    smsubl x6, w28, w13, x6
    smlsl2 v18.2d, v2.4s, v9.4s
    smsubl x6, w9, w11, x6
    smsubl x17, w1, w12, x17
    smlsl2 v27.2d, v15.4s, v9.4s
    smsubl x24, w9, w14, x24
    smsubl x2, w20, w13, x2
    str x2, [x0, #368]
    smsubl x24, w15, w12, x24
    ldp q10, q29, [x0, #-240]
    smsubl x2, w15, w14, x6
    smsubl x24, w20, w25, x24
    smlsl v27.2d, v2.2s, v9.2s
    ldp q2, q28, [x0, #-336]
    smsubl x6, w15, w11, x7
    smlsl v26.2d, v16.2s, v9.2s
    smsubl x6, w20, w14, x6
    smsubl x7, w1, w11, x16
    smsubl x16, w1, w13, x5
    smlsl v30.2d, v24.2s, v9.2s
    smsubl x5, w15, w13, x30
    ldp x13, x30, [x0, #224]
    smsubl x7, w10, w14, x7
    smlsl v31.2d, v14.2s, v9.2s
    smsubl x16, w10, w11, x16
    smsubl x14, w28, w14, x16
    add v8.2d, v25.2d, v8.2d
    smsubl x16, w20, w11, x5
    stp x6, x16, [x0, #352]
    smlsl v19.2d, v15.2s, v9.2s
    ldp x5, x16, [x0, #208]
    smlsl v13.2d, v16.2s, v11.2s
    smsubl x7, w28, w12, x7
    add v21.2d, v23.2d, v21.2d
    smsubl x11, w9, w12, x14
    addp v9.4s, v0.4s, v3.4s
    addp v11.4s, v1.4s, v4.4s
    addp v14.4s, v5.4s, v7.4s
    umov w6, v11.s[2]
    umov w14, v11.s[3]
    smsubl x21, w10, w12, x22
    add v27.2d, v27.2d, v8.2d
    ldp x22, x23, [x0, #272]
    smlsl2 v13.2d, v22.4s, v17.4s
    smsubl x2, w20, w12, x2
    stp x24, x2, [x0, #336]
    smsubl x2, w15, w25, x11
    smlsl v13.2d, v22.2s, v17.2s
    stp q18, q13, [x0, #-80]
    smsubl x11, w20, w4, x2
    add x13, x13, x22
    smsubl x7, w9, w25, x7
    add x2, x30, x23
    ldp x30, x12, [x0, #240]
    smsubl x7, w15, w4, x7
    add x7, x7, x13
    add x11, x11, x2
    ldp q13, q18, [x0, #-368]
    smsubl x15, w10, w25, x17
    smsubl x17, w1, w25, x19
    str x11, [x0, #328]
    ext v17.16b, v0.16b, v0.16b, #8
    umov w11, v14.s[0]
    umov w19, v14.s[1]
    ldp x20, x22, [x0, #192]
    smsubl x10, w10, w4, x17
    smsubl x24, w28, w25, x21
    umov w17, v9.s[2]
    umov w21, v9.s[3]
    add v20.2d, v20.2d, v21.2d
    smsubl x9, w9, w4, x24
    smlsl v8.2d, v0.2s, v7.2s
    add x24, x20, x30
    smlsl2 v8.2d, v0.4s, v4.4s
    smsubl x1, w1, w4, x8
    smlsl2 v27.2d, v5.4s, v7.4s
    add x8, x22, x12
    add v29.2d, v28.2d, v29.2d
    smsubl x4, w28, w4, x15
    add x10, x10, x8
    umov w12, v9.s[0]
    umov w15, v9.s[1]
    add v10.2d, v2.2d, v10.2d
    add x1, x1, x24
    smlsl v8.2d, v1.2s, v4.2s
    add x25, x5, x26
    add x27, x16, x27
    smsubl x30, w12, w17, x24
    smsubl x24, w12, w21, x8
    smsubl x24, w15, w17, x24
    stp x30, x24, [x0, #240]
    add x30, x4, x25
    add v19.2d, v19.2d, v10.2d
    add x24, x9, x27
    smlsl v10.2d, v0.2s, v4.2s
    add v26.2d, v26.2d, v29.2d
    smsubl x4, w12, w6, x25
    umov w5, v11.s[0]
    umov w25, v11.s[1]
    smlsl2 v29.2d, v17.4s, v4.4s
    smsubl x9, w15, w21, x4
    add v6.2d, v13.2d, v6.2d
    ext v13.16b, v1.16b, v1.16b, #8
    smsubl x27, w12, w14, x27
    smlsl2 v10.2d, v0.4s, v3.4s
    umov w4, v14.s[2]
    umov w8, v14.s[3]
    smlsl2 v19.2d, v1.4s, v7.4s
    smsubl x27, w15, w6, x27
    smsubl x28, w5, w17, x9
    add v12.2d, v18.2d, v12.2d
    smsubl x27, w5, w21, x27
    smlsl v10.2d, v1.2s, v3.2s
    smlsl2 v21.2d, v17.4s, v7.4s
    smsubl x27, w25, w17, x27
    smlsl v19.2d, v5.2s, v7.2s
    add v30.2d, v30.2d, v12.2d
    smsubl x9, w12, w4, x13
    smlsl v29.2d, v17.2s, v4.2s
    smsubl x2, w12, w8, x2
    add v31.2d, v31.2d, v6.2d
    ext v18.16b, v5.16b, v5.16b, #8
    smsubl x9, w15, w14, x9
    smsubl x23, w15, w4, x2
    smlsl v21.2d, v17.2s, v7.2s
    smlsl2 v31.2d, v0.4s, v7.4s
    smsubl x2, w5, w8, x10
    smsubl x1, w15, w8, x1
    smlsl2 v29.2d, v13.4s, v3.4s
    smsubl x16, w5, w6, x9
    smlsl2 v21.2d, v13.4s, v4.4s
    smlsl2 v30.2d, v13.4s, v7.4s
    smsubl x13, w5, w14, x23
    smlsl2 v8.2d, v1.4s, v3.4s
    smsubl x1, w5, w4, x1
    smlsl v21.2d, v13.2s, v4.2s
    smsubl x5, w25, w21, x16
    stp x28, x27, [x0, #256]
    smsubl x9, w25, w14, x1
    smlsl v30.2d, v13.2s, v7.2s
    smlsl2 v12.2d, v17.4s, v3.4s
    smsubl x1, w25, w6, x13
    smlsl v6.2d, v0.2s, v3.2s
    smsubl x16, w25, w8, x30
    smlsl2 v30.2d, v18.4s, v4.4s
    smsubl x28, w11, w17, x5
    smlsl v12.2d, v17.2s, v3.2s
    stp q6, q12, [x0, #-272]
    smsubl x15, w25, w4, x2
    smsubl x1, w11, w21, x1
    smlsl v30.2d, v18.2s, v4.2s
    smlsl v31.2d, v1.2s, v7.2s
    smsubl x2, w11, w6, x9
    smlsl2 v31.2d, v1.4s, v4.4s
    smsubl x15, w11, w14, x15
    smsubl x5, w11, w8, x24
    smlsl v31.2d, v5.2s, v4.2s
    smlsl2 v21.2d, v18.4s, v3.4s
    smsubl x23, w19, w17, x1
    stp x28, x23, [x0, #272]
    smlsl2 v26.2d, v18.4s, v7.4s
    stp q27, q20, [x0, #-112]
    smlsl v21.2d, v18.2s, v3.2s
    smsubl x1, w19, w8, x7
    str x1, [x0, #320]
    smsubl x21, w19, w21, x2
    smlsl2 v31.2d, v5.4s, v3.4s
    stp q31, q30, [x0, #-176]
    smlsl2 v19.2d, v5.4s, v4.4s
    smsubl x15, w19, w6, x15
    stp x21, x15, [x0, #288]
    smsubl x16, w11, w4, x16
    smlsl v26.2d, v18.2s, v7.2s
    stp q19, q26, [x0, #-144]
    smsubl x17, w19, w4, x5
    smlsl v29.2d, v13.2s, v3.2s
    stp q10, q29, [x0, #-240]
    smsubl x16, w19, w14, x16
    stp x16, x17, [x0, #304]
    smlsl v8.2d, v5.2s, v3.2s
    stp q8, q21, [x0, #-208]
    add x0, x0, #848
    add x3, x3, #288
    sub x16, x3, x0
    cmp x16, #768
    b.ne .Lm4_tile_loop
    add x0, sp, #3, lsl #12
    add x0, x0, #2128
    add x1, sp, #3, lsl #12
    add x1, x1, #2976
    add x2, x1, #144
    str xzr, [x0, #840]
    add x3, x1, #288
    ldp q9, q10, [x1, #0]
    ldr q17, [x1, #128]
    ldr q8, [x2, #128]
    ldp q6, q7, [x2, #96]
    ldp q11, q12, [x1, #32]
    ldp q13, q14, [x1, #64]
    ldp q15, q16, [x1, #96]
    ldp q0, q1, [x2, #0]
    ldp q2, q3, [x2, #32]
    ldp q4, q5, [x2, #64]
    ext v18.16B, v9.16B, v9.16B, #8
    ext v19.16B, v10.16B, v10.16B, #8
    ext v20.16B, v11.16B, v11.16B, #8
    ldp w8, w16, [x3, #0]
    ldp w5, w13, [x3, #8]
    smull v27.2D, v9.2S, v0.2S
    smull2 v21.2D, v18.4S, v0.4S
    ldp w19, w4, [x3, #24]
    smull2 v22.2D, v18.4S, v1.4S
    smull v24.2D, v9.2S, v1.2S
    smull x12, w8, w5
    smull x20, w8, w13
    smull x6, w8, w19
    smull x15, w8, w4
    ldp w4, w10, [x3, #16]
    smlal2 v24.2D, v9.4S, v0.4S
    smlal v24.2D, v10.2S, v0.2S
    smaddl x17, w16, w5, x20
    smaddl x11, w16, w19, x15
    smlal v21.2D, v18.2S, v0.2S
    smaddl x14, w16, w13, x6
    smlal v22.2D, v18.2S, v1.2S
    str q24, [x0, #32]
    str x17, [x0, #568]
    smaddl x9, w4, w5, x14
    smlal2 v22.2D, v19.4S, v0.4S
    str q27, [x0, #0]
    str x12, [x0, #560]
    smaddl x7, w4, w13, x11
    smlal v22.2D, v19.2S, v0.2S
    str x9, [x0, #576]
    smaddl x5, w10, w5, x7
    str q21, [x0, #16]
    str q22, [x0, #48]
    str x5, [x0, #584]
    ldp w8, w13, [x3, #0]
    ldp w11, w12, [x3, #40]
    smull v27.2D, v9.2S, v2.2S
    smull2 v21.2D, v18.4S, v2.4S
    ldp w20, w4, [x3, #56]
    smull2 v22.2D, v18.4S, v3.4S
    smull v24.2D, v9.2S, v3.2S
    smull x16, w8, w11
    smlal2 v27.2D, v9.4S, v1.4S
    smull x19, w8, w12
    smlal v27.2D, v10.2S, v1.2S
    smull x6, w8, w20
    smlal v21.2D, v18.2S, v2.2S
    smull x17, w8, w4
    ldp w8, w15, [x3, #24]
    smlal2 v24.2D, v9.4S, v2.4S
    smaddl x19, w13, w11, x19
    smlal v22.2D, v18.2S, v3.2S
    ldp w4, w10, [x3, #16]
    smaddl x6, w13, w12, x6
    smaddl x14, w13, w20, x17
    smaddl x16, w13, w15, x16
    smlal2 v21.2D, v19.4S, v1.4S
    smaddl x9, w4, w8, x16
    smlal2 v22.2D, v19.4S, v2.4S
    ldp w16, w17, [x3, #8]
    smlal2 v27.2D, v10.4S, v0.4S
    smaddl x7, w4, w15, x19
    smaddl x7, w10, w8, x7
    smlal v22.2D, v19.2S, v2.2S
    smaddl x5, w4, w11, x6
    smlal v27.2D, v11.2S, v0.2S
    smlal v24.2D, v10.2S, v2.2S
    smaddl x4, w4, w12, x14
    smaddl x14, w10, w17, x9
    smlal v21.2D, v19.2S, v1.2S
    smlal2 v24.2D, v10.4S, v1.4S
    smaddl x5, w10, w15, x5
    smaddl x10, w10, w11, x4
    ldp w4, w9, [x3, #32]
    smlal2 v21.2D, v20.4S, v0.4S
    smlal v24.2D, v11.2S, v1.2S
    smaddl x11, w4, w16, x14
    smlal2 v22.2D, v20.4S, v1.4S
    smaddl x5, w4, w8, x5
    smlal2 v24.2D, v11.4S, v0.4S
    smaddl x5, w9, w17, x5
    smaddl x7, w4, w17, x7
    smlal v24.2D, v12.2S, v0.2S
    ext v31.16B, v12.16B, v12.16B, #8
    smaddl x4, w4, w15, x10
    smlal v21.2D, v20.2S, v0.2S
    str q27, [x0, #64]
    str x11, [x0, #592]
    smaddl x10, w9, w16, x7
    smlal v22.2D, v20.2S, v1.2S
    smaddl x9, w9, w8, x4
    ldp w4, w7, [x3, #48]
    smlal2 v22.2D, v31.4S, v0.4S
    smlal v22.2D, v31.2S, v0.2S
    str q21, [x0, #80]
    smaddl x5, w4, w16, x5
    smaddl x4, w4, w17, x9
    str x10, [x0, #600]
    str q24, [x0, #96]
    smaddl x8, w7, w16, x4
    str q22, [x0, #112]
    str x5, [x0, #608]
    str x8, [x0, #616]
    ldp w8, w16, [x3, #0]
    ldp w11, w13, [x3, #72]
    smull v27.2D, v9.2S, v4.2S
    smull2 v21.2D, v18.4S, v4.4S
    ldp w19, w5, [x3, #88]
    smull2 v22.2D, v18.4S, v5.4S
    smull v24.2D, v9.2S, v5.2S
    smull x12, w8, w11
    smlal2 v27.2D, v9.4S, v3.4S
    ldp w4, w10, [x3, #16]
    smlal v27.2D, v10.2S, v3.2S
    smull x20, w8, w13
    smull x6, w8, w19
    smlal v21.2D, v18.2S, v4.2S
    smull x15, w8, w5
    ldp w8, w17, [x3, #56]
    smlal2 v27.2D, v10.4S, v2.4S
    smaddl x20, w16, w11, x20
    smlal2 v24.2D, v9.4S, v4.4S
    smaddl x6, w16, w13, x6
    smlal v22.2D, v18.2S, v5.2S
    smaddl x14, w16, w19, x15
    smlal2 v21.2D, v19.4S, v3.4S
    smaddl x12, w16, w17, x12
    smlal v24.2D, v10.2S, v4.2S
    smaddl x9, w4, w8, x12
    smlal2 v22.2D, v19.4S, v4.4S
    smaddl x7, w4, w17, x20
    smlal v21.2D, v19.2S, v3.2S
    smaddl x5, w4, w11, x6
    smlal2 v24.2D, v10.4S, v3.4S
    smaddl x4, w4, w13, x14
    ldp w19, w14, [x3, #40]
    smaddl x7, w10, w8, x7
    smlal v27.2D, v11.2S, v2.2S
    smlal v22.2D, v19.2S, v4.2S
    smaddl x11, w10, w11, x4
    smaddl x5, w10, w17, x5
    smlal2 v21.2D, v20.4S, v2.4S
    smlal2 v22.2D, v20.4S, v3.4S
    ldp w6, w15, [x3, #24]
    smaddl x9, w10, w14, x9
    ldp w4, w10, [x3, #32]
    smlal v21.2D, v20.2S, v2.2S
    smlal v22.2D, v20.2S, v3.2S
    smlal2 v27.2D, v11.4S, v1.4S
    ext v31.16B, v12.16B, v12.16B, #8
    smlal v27.2D, v12.2S, v1.2S
    smaddl x9, w4, w19, x9
    smlal2 v27.2D, v12.4S, v0.4S
    smaddl x9, w10, w15, x9
    smlal v24.2D, v11.2S, v3.2S
    smaddl x7, w4, w14, x7
    smlal2 v24.2D, v11.4S, v2.4S
    smaddl x5, w4, w8, x5
    smlal2 v21.2D, v31.4S, v1.4S
    smaddl x4, w4, w17, x11
    smlal v24.2D, v12.2S, v2.2S
    smaddl x7, w10, w19, x7
    smlal2 v22.2D, v31.4S, v2.4S
    smaddl x5, w10, w14, x5
    smaddl x11, w10, w8, x4
    ldp w4, w10, [x3, #48]
    smaddl x9, w4, w6, x9
    smaddl x7, w4, w15, x7
    smlal v22.2D, v31.2S, v2.2S
    ext v28.16B, v13.16B, v13.16B, #8
    smaddl x5, w4, w19, x5
    ext v26.16B, v14.16B, v14.16B, #8
    smlal v21.2D, v31.2S, v1.2S
    smaddl x4, w4, w14, x11
    ldp w17, w14, [x3, #8]
    smlal2 v22.2D, v28.4S, v1.4S
    smaddl x5, w10, w15, x5
    smlal v22.2D, v28.2S, v1.2S
    smaddl x7, w10, w6, x7
    smlal2 v22.2D, v26.4S, v0.4S
    smlal v22.2D, v26.2S, v0.2S
    smaddl x11, w10, w14, x9
    smlal2 v21.2D, v28.4S, v0.4S
    smlal v21.2D, v28.2S, v0.2S
    smaddl x10, w10, w19, x4
    ldp w4, w9, [x3, #64]
    smlal2 v24.2D, v12.4S, v1.4S
    smlal v27.2D, v13.2S, v0.2S
    smlal v24.2D, v13.2S, v1.2S
    smlal2 v24.2D, v13.4S, v0.4S
    smaddl x5, w4, w6, x5
    smaddl x5, w9, w14, x5
    smlal v24.2D, v14.2S, v0.2S
    smaddl x7, w4, w14, x7
    str q27, [x0, #128]
    smaddl x11, w4, w17, x11
    smaddl x4, w4, w15, x10
    smaddl x10, w9, w17, x7
    smaddl x9, w9, w6, x4
    ldp w4, w7, [x3, #80]
    str x10, [x0, #632]
    str q24, [x0, #160]
    str x11, [x0, #624]
    str q21, [x0, #144]
    str q22, [x0, #176]
    smaddl x5, w4, w17, x5
    smaddl x4, w4, w14, x9
    str x5, [x0, #640]
    smaddl x4, w7, w17, x4
    str x4, [x0, #648]
    ldp w8, w16, [x3, #0]
    ldp w11, w13, [x3, #104]
    smull v27.2D, v9.2S, v6.2S
    smull2 v21.2D, v18.4S, v6.4S
    ldp w6, w4, [x3, #120]
    smull2 v22.2D, v18.4S, v7.4S
    smull v24.2D, v9.2S, v7.2S
    smull x20, w8, w11
    smlal2 v27.2D, v9.4S, v5.4S
    smull x19, w8, w13
    smlal v27.2D, v10.2S, v5.2S
    smull x12, w8, w6
    smlal v22.2D, v18.2S, v7.2S
    smull x15, w8, w4
    ldp w8, w17, [x3, #88]
    smlal2 v27.2D, v10.4S, v4.4S
    smaddl x19, w16, w11, x19
    ldp w4, w10, [x3, #16]
    smlal2 v22.2D, v19.4S, v6.4S
    smlal v22.2D, v19.2S, v6.2S
    smaddl x12, w16, w13, x12
    smlal v21.2D, v18.2S, v6.2S
    smaddl x14, w16, w6, x15
    smaddl x20, w16, w17, x20
    smlal2 v22.2D, v20.4S, v5.4S
    smlal2 v24.2D, v9.4S, v6.4S
    smaddl x9, w4, w8, x20
    smlal2 v21.2D, v19.4S, v5.4S
    smaddl x7, w4, w17, x19
    smlal v24.2D, v10.2S, v6.2S
    smaddl x5, w4, w11, x12
    smaddl x4, w4, w13, x14
    ldp w15, w14, [x3, #72]
    smlal v21.2D, v19.2S, v5.2S
    smaddl x7, w10, w8, x7
    smlal2 v24.2D, v10.4S, v5.4S
    smaddl x5, w10, w17, x5
    smlal v27.2D, v11.2S, v4.2S
    smaddl x11, w10, w11, x4
    smlal2 v21.2D, v20.4S, v4.4S
    smaddl x9, w10, w14, x9
    ldp w4, w10, [x3, #32]
    smlal v24.2D, v11.2S, v5.2S
    smaddl x9, w4, w15, x9
    smaddl x7, w4, w14, x7
    smlal2 v24.2D, v11.4S, v4.4S
    ext v31.16B, v12.16B, v12.16B, #8
    smlal v24.2D, v12.2S, v4.2S
    smaddl x5, w4, w8, x5
    smaddl x4, w4, w17, x11
    ldp w20, w17, [x3, #56]
    smlal2 v24.2D, v12.4S, v3.4S
    smaddl x11, w10, w8, x4
    smlal v24.2D, v13.2S, v3.2S
    smlal2 v24.2D, v13.4S, v2.4S
    smaddl x7, w10, w15, x7
    smlal2 v27.2D, v11.4S, v3.4S
    smaddl x5, w10, w14, x5
    smaddl x9, w10, w17, x9
    ldp w4, w10, [x3, #48]
    smlal v27.2D, v12.2S, v3.2S
    smlal2 v27.2D, v12.4S, v2.4S
    smlal v27.2D, v13.2S, v2.2S
    smlal2 v27.2D, v13.4S, v1.4S
    smaddl x7, w4, w17, x7
    smlal v22.2D, v20.2S, v5.2S
    smaddl x9, w4, w20, x9
    smlal2 v22.2D, v31.4S, v4.4S
    smlal v22.2D, v31.2S, v4.2S
    smaddl x5, w4, w15, x5
    smaddl x4, w4, w14, x11
    smlal v21.2D, v20.2S, v4.2S
    ldp w19, w14, [x3, #40]
    smaddl x11, w10, w15, x4
    ldp w6, w15, [x3, #24]
    smlal2 v21.2D, v31.4S, v3.4S
    smaddl x5, w10, w17, x5
    smlal v21.2D, v31.2S, v3.2S
    ext v31.16B, v13.16B, v13.16B, #8
    smaddl x7, w10, w20, x7
    smlal2 v21.2D, v31.4S, v2.4S
    smaddl x9, w10, w14, x9
    ldp w4, w10, [x3, #64]
    smlal v21.2D, v31.2S, v2.2S
    smlal2 v22.2D, v31.4S, v3.4S
    smaddl x9, w4, w19, x9
    smaddl x9, w10, w15, x9
    smaddl x7, w4, w14, x7
    smaddl x7, w10, w19, x7
    smlal v22.2D, v31.2S, v3.2S
    smlal v27.2D, v14.2S, v1.2S
    smaddl x5, w4, w20, x5
    ext v26.16B, v14.16B, v14.16B, #8
    smaddl x4, w4, w17, x11
    smlal v24.2D, v14.2S, v2.2S
    smaddl x5, w10, w14, x5
    smlal2 v27.2D, v14.4S, v0.4S
    smaddl x11, w10, w20, x4
    ldp w4, w10, [x3, #80]
    smlal2 v24.2D, v14.4S, v1.4S
    smlal v27.2D, v15.2S, v0.2S
    smlal2 v21.2D, v26.4S, v1.4S
    ext v23.16B, v15.16B, v15.16B, #8
    smlal v24.2D, v15.2S, v1.2S
    smaddl x9, w4, w6, x9
    smlal2 v24.2D, v15.4S, v0.4S
    smaddl x7, w4, w15, x7
    smlal v24.2D, v16.2S, v0.2S
    smaddl x5, w4, w19, x5
    ext v29.16B, v16.16B, v16.16B, #8
    smlal2 v22.2D, v26.4S, v2.4S
    smaddl x4, w4, w14, x11
    ldp w17, w14, [x3, #8]
    smlal v21.2D, v26.2S, v1.2S
    smaddl x7, w10, w6, x7
    smlal v22.2D, v26.2S, v2.2S
    smaddl x5, w10, w15, x5
    smlal2 v21.2D, v23.4S, v0.4S
    smlal2 v22.2D, v23.4S, v1.4S
    smaddl x11, w10, w14, x9
    smlal v21.2D, v23.2S, v0.2S
    smaddl x10, w10, w19, x4
    ldp w4, w9, [x3, #96]
    smlal v22.2D, v23.2S, v1.2S
    smlal2 v22.2D, v29.4S, v0.4S
    smaddl x11, w4, w17, x11
    smaddl x7, w4, w14, x7
    smaddl x5, w4, w6, x5
    smaddl x4, w4, w15, x10
    smaddl x10, w9, w17, x7
    smaddl x5, w9, w14, x5
    str x10, [x0, #664]
    str q24, [x0, #224]
    smaddl x9, w9, w6, x4
    smlal v22.2D, v29.2S, v0.2S
    ldp w4, w7, [x3, #112]
    str q27, [x0, #192]
    str x11, [x0, #656]
    str q21, [x0, #208]
    smaddl x5, w4, w17, x5
    str q22, [x0, #240]
    smaddl x4, w4, w14, x9
    smaddl x8, w7, w17, x4
    str x5, [x0, #672]
    str x8, [x0, #680]
    ldp w4, w13, [x3, #136]
    smull v24.2D, v9.2S, v8.2S
    ext v31.16B, v12.16B, v12.16B, #8
    ldp w8, w16, [x3, #0]
    smull2 v22.2D, v18.4S, v8.4S
    smull2 v21.2D, v9.4S, v8.4S
    smull2 v27.2D, v19.4S, v8.4S
    smull x12, w8, w4
    smlal2 v24.2D, v9.4S, v7.4S
    smlal v24.2D, v10.2S, v7.2S
    smull x20, w8, w13
    ldp w15, w8, [x3, #120]
    smlal2 v24.2D, v10.4S, v6.4S
    smull x19, w16, w13
    smlal v24.2D, v11.2S, v6.2S
    smlal v27.2D, v19.2S, v8.2S
    smaddl x6, w16, w8, x12
    smlal2 v27.2D, v20.4S, v7.4S
    smaddl x12, w16, w4, x20
    ldp w5, w20, [x3, #16]
    smlal v27.2D, v20.2S, v7.2S
    smlal v21.2D, v10.2S, v8.2S
    smlal2 v21.2D, v10.4S, v7.4S
    smlal v21.2D, v11.2S, v7.2S
    smull x10, w5, w13
    smlal2 v21.2D, v11.4S, v6.4S
    smaddl x11, w5, w4, x19
    smlal v21.2D, v12.2S, v6.2S
    ldp w19, w14, [x3, #104]
    smlal v22.2D, v18.2S, v8.2S
    smaddl x6, w5, w15, x6
    smaddl x17, w5, w8, x12
    smlal2 v22.2D, v19.4S, v7.4S
    smaddl x5, w20, w8, x11
    smlal v22.2D, v19.2S, v7.2S
    smaddl x11, w20, w4, x10
    ldp w4, w10, [x3, #32]
    smlal2 v22.2D, v20.4S, v6.4S
    smaddl x9, w20, w14, x6
    smlal v22.2D, v20.2S, v6.2S
    smaddl x7, w20, w15, x17
    smlal2 v22.2D, v31.4S, v5.4S
    ldp w6, w17, [x3, #88]
    smlal2 v24.2D, v11.4S, v5.4S
    smaddl x5, w4, w15, x5
    smlal v24.2D, v12.2S, v5.2S
    smaddl x5, w10, w14, x5
    smaddl x9, w4, w19, x9
    smaddl x9, w10, w17, x9
    smaddl x7, w4, w14, x7
    smaddl x7, w10, w19, x7
    smlal2 v21.2D, v12.4S, v5.4S
    smaddl x4, w4, w8, x11
    smlal2 v27.2D, v31.4S, v6.4S
    smaddl x11, w10, w15, x4
    ldp w4, w10, [x3, #48]
    smlal2 v24.2D, v12.4S, v4.4S
    smlal v22.2D, v31.2S, v5.2S
    smlal v27.2D, v31.2S, v6.2S
    smlal v24.2D, v13.2S, v4.2S
    ext v31.16B, v13.16B, v13.16B, #8
    smlal v21.2D, v13.2S, v5.2S
    smaddl x9, w4, w6, x9
    smaddl x7, w4, w17, x7
    smlal2 v24.2D, v13.4S, v3.4S
    smaddl x5, w4, w19, x5
    smlal2 v21.2D, v13.4S, v4.4S
    smaddl x4, w4, w14, x11
    ldp w15, w14, [x3, #72]
    smlal v24.2D, v14.2S, v3.2S
    ext v26.16B, v14.16B, v14.16B, #8
    smaddl x7, w10, w6, x7
    smlal v21.2D, v14.2S, v4.2S
    smaddl x5, w10, w17, x5
    smlal2 v22.2D, v31.4S, v4.4S
    smlal2 v24.2D, v14.4S, v2.4S
    smaddl x11, w10, w19, x4
    smlal2 v21.2D, v14.4S, v3.4S
    smaddl x9, w10, w14, x9
    ldp w4, w10, [x3, #64]
    smlal2 v27.2D, v31.4S, v5.4S
    smlal v22.2D, v31.2S, v4.2S
    smlal v27.2D, v31.2S, v5.2S
    smaddl x9, w4, w15, x9
    smlal2 v22.2D, v26.4S, v3.4S
    smaddl x7, w4, w14, x7
    smlal2 v27.2D, v26.4S, v4.4S
    smaddl x5, w4, w6, x5
    smlal v22.2D, v26.2S, v3.2S
    smaddl x4, w4, w17, x11
    ldp w20, w17, [x3, #56]
    smlal v27.2D, v26.2S, v4.2S
    smaddl x7, w10, w15, x7
    smaddl x5, w10, w14, x5
    smaddl x11, w10, w6, x4
    smaddl x9, w10, w17, x9
    ldp w4, w10, [x3, #80]
    smaddl x9, w4, w20, x9
    smaddl x7, w4, w17, x7
    smaddl x5, w4, w15, x5
    smaddl x4, w4, w14, x11
    ldp w19, w14, [x3, #40]
    smaddl x7, w10, w20, x7
    smaddl x5, w10, w17, x5
    smlal v24.2D, v15.2S, v2.2S
    ext v23.16B, v15.16B, v15.16B, #8
    smaddl x11, w10, w15, x4
    smlal v21.2D, v15.2S, v3.2S
    smlal2 v24.2D, v15.4S, v1.4S
    ldp w6, w15, [x3, #24]
    smaddl x9, w10, w14, x9
    ldp w4, w10, [x3, #96]
    smlal2 v22.2D, v23.4S, v2.4S
    smlal2 v21.2D, v15.4S, v2.4S
    ext v29.16B, v16.16B, v16.16B, #8
    smlal v24.2D, v16.2S, v1.2S
    smlal v21.2D, v16.2S, v2.2S
    smaddl x9, w4, w19, x9
    smlal2 v24.2D, v16.4S, v0.4S
    smaddl x9, w10, w15, x9
    smlal2 v21.2D, v16.4S, v1.4S
    smaddl x7, w4, w14, x7
    smlal2 v27.2D, v23.4S, v3.4S
    smlal v24.2D, v17.2S, v0.2S
    smaddl x5, w4, w20, x5
    ext v25.16B, v17.16B, v17.16B, #8
    smaddl x4, w4, w17, x11
    smlal v21.2D, v17.2S, v1.2S
    smaddl x7, w10, w19, x7
    smlal2 v21.2D, v17.4S, v0.4S
    smlal v22.2D, v23.2S, v2.2S
    smaddl x5, w10, w14, x5
    smlal v27.2D, v23.2S, v3.2S
    smaddl x11, w10, w20, x4
    ldp w4, w10, [x3, #112]
    smlal2 v22.2D, v29.4S, v1.4S
    smlal2 v27.2D, v29.4S, v2.4S
    smlal v22.2D, v29.2S, v1.2S
    smaddl x9, w4, w6, x9
    smlal v27.2D, v29.2S, v2.2S
    smaddl x7, w4, w15, x7
    smlal2 v22.2D, v25.4S, v0.4S
    smaddl x5, w4, w19, x5
    smlal2 v27.2D, v25.4S, v1.4S
    smaddl x4, w4, w14, x11
    ldp w17, w14, [x3, #8]
    smlal v22.2D, v25.2S, v0.2S
    smaddl x7, w10, w6, x7
    smaddl x5, w10, w15, x5
    smaddl x11, w10, w19, x4
    smaddl x9, w10, w14, x9
    ldp w4, w10, [x3, #128]
    smlal v27.2D, v25.2S, v1.2S
    str q24, [x0, #256]
    str q22, [x0, #272]
    str q21, [x0, #288]
    smaddl x9, w4, w17, x9
    smaddl x7, w4, w14, x7
    str q27, [x0, #304]
    str x9, [x0, #688]
    smaddl x5, w4, w6, x5
    smaddl x4, w4, w15, x11
    smaddl x7, w10, w17, x7
    smaddl x5, w10, w14, x5
    smaddl x4, w10, w6, x4
    str x7, [x0, #696]
    str x5, [x0, #704]
    str x4, [x0, #712]
    ldp w8, w16, [x3, #16]
    ldp w8, w13, [x3, #136]
    smull2 v22.2D, v10.4S, v8.4S
    ldp w4, w12, [x3, #32]
    smull2 v24.2D, v20.4S, v8.4S
    ldp w19, w15, [x3, #120]
    smull2 v21.2D, v11.4S, v8.4S
    smull x20, w16, w13
    smlal v22.2D, v11.2S, v8.2S
    ext v31.16B, v12.16B, v12.16B, #8
    smlal2 v22.2D, v11.4S, v7.4S
    smull x6, w4, w13
    smaddl x20, w4, w8, x20
    smlal v24.2D, v20.2S, v8.2S
    ldp w4, w10, [x3, #48]
    smaddl x17, w12, w15, x20
    smlal v22.2D, v12.2S, v7.2S
    smaddl x14, w12, w8, x6
    smlal2 v22.2D, v12.4S, v6.4S
    smlal v22.2D, v13.2S, v6.2S
    smull x11, w12, w13
    smaddl x7, w4, w19, x17
    smlal2 v24.2D, v31.4S, v7.4S
    smaddl x9, w4, w15, x14
    smlal v21.2D, v12.2S, v8.2S
    ldp w6, w14, [x3, #104]
    smaddl x5, w4, w8, x11
    smull2 v27.2D, v31.4S, v8.4S
    smull x4, w4, w13
    smlal v24.2D, v31.2S, v7.2S
    smaddl x9, w10, w19, x9
    smlal2 v21.2D, v12.4S, v7.4S
    smaddl x7, w10, w14, x7
    smlal v21.2D, v13.2S, v7.2S
    smaddl x5, w10, w15, x5
    smlal v27.2D, v31.2S, v8.2S
    ext v31.16B, v13.16B, v13.16B, #8
    smaddl x11, w10, w8, x4
    ldp w4, w10, [x3, #64]
    smlal2 v24.2D, v31.4S, v6.4S
    smlal2 v27.2D, v31.4S, v7.4S
    smaddl x9, w4, w14, x9
    ext v23.16B, v15.16B, v15.16B, #8
    smlal2 v21.2D, v13.4S, v6.4S
    ext v26.16B, v14.16B, v14.16B, #8
    smaddl x7, w4, w6, x7
    smlal v21.2D, v14.2S, v6.2S
    smlal2 v21.2D, v14.4S, v5.4S
    smaddl x5, w4, w19, x5
    smlal v21.2D, v15.2S, v5.2S
    smaddl x4, w4, w15, x11
    ldp w15, w17, [x3, #88]
    smaddl x11, w10, w19, x4
    smlal v24.2D, v31.2S, v6.2S
    smaddl x5, w10, w14, x5
    smlal2 v24.2D, v26.4S, v5.4S
    smlal v24.2D, v26.2S, v5.2S
    smaddl x9, w10, w6, x9
    smaddl x7, w10, w17, x7
    smlal v27.2D, v31.2S, v7.2S
    ldp w4, w10, [x3, #80]
    smlal2 v27.2D, v26.4S, v6.4S
    smlal v27.2D, v26.2S, v6.2S
    smlal2 v24.2D, v23.4S, v4.4S
    smaddl x9, w4, w17, x9
    smlal2 v27.2D, v23.4S, v5.4S
    smaddl x7, w4, w15, x7
    smlal v24.2D, v23.2S, v4.2S
    smlal2 v22.2D, v13.4S, v5.4S
    smaddl x5, w4, w6, x5
    smaddl x4, w4, w14, x11
    ldp w20, w14, [x3, #72]
    smlal v22.2D, v14.2S, v5.2S
    smaddl x11, w10, w6, x4
    ldp w19, w6, [x3, #56]
    smlal2 v22.2D, v14.4S, v4.4S
    smaddl x9, w10, w15, x9
    smlal v22.2D, v15.2S, v4.2S
    smaddl x5, w10, w17, x5
    smlal2 v22.2D, v15.4S, v3.4S
    smaddl x7, w10, w14, x7
    ldp w4, w10, [x3, #96]
    smaddl x9, w4, w14, x9
    smaddl x5, w4, w15, x5
    ext v29.16B, v16.16B, v16.16B, #8
    smlal v27.2D, v23.2S, v5.2S
    smaddl x5, w10, w14, x5
    smlal v22.2D, v16.2S, v3.2S
    smaddl x7, w4, w20, x7
    smlal2 v22.2D, v16.4S, v2.4S
    smaddl x7, w10, w6, x7
    smlal2 v24.2D, v29.4S, v3.4S
    smaddl x4, w4, w17, x11
    smlal2 v21.2D, v15.4S, v4.4S
    smaddl x9, w10, w20, x9
    smlal v21.2D, v16.2S, v4.2S
    smlal2 v21.2D, v16.4S, v3.4S
    smaddl x10, w10, w15, x4
    ldp w4, w11, [x3, #112]
    ldp w15, w17, [x3, #40]
    smlal v22.2D, v17.2S, v2.2S
    ext v25.16B, v17.16B, v17.16B, #8
    smlal v21.2D, v17.2S, v3.2S
    smlal2 v22.2D, v17.4S, v1.4S
    smaddl x7, w4, w19, x7
    smlal2 v21.2D, v17.4S, v2.4S
    smaddl x5, w4, w20, x5
    smlal2 v27.2D, v29.4S, v4.4S
    smaddl x9, w4, w6, x9
    smlal v24.2D, v29.2S, v3.2S
    smaddl x4, w4, w14, x10
    smlal v27.2D, v29.2S, v4.2S
    smaddl x10, w11, w19, x9
    smlal2 v24.2D, v25.4S, v2.4S
    smaddl x9, w11, w6, x5
    smlal2 v27.2D, v25.4S, v3.4S
    smaddl x5, w11, w20, x4
    ldp w4, w14, [x3, #128]
    smlal v24.2D, v25.2S, v2.2S
    smaddl x7, w11, w17, x7
    smlal v27.2D, v25.2S, v3.2S
    smaddl x7, w4, w15, x7
    smaddl x11, w4, w17, x10
    smaddl x10, w4, w19, x9
    smaddl x9, w4, w6, x5
    ldp w5, w4, [x3, #24]
    smaddl x8, w14, w19, x9
    str q22, [x0, #320]
    str q24, [x0, #336]
    smaddl x5, w14, w15, x11
    str q21, [x0, #352]
    str q27, [x0, #368]
    str x8, [x0, #744]
    smaddl x7, w14, w4, x7
    str x5, [x0, #728]
    smaddl x4, w14, w17, x10
    str x7, [x0, #720]
    str x4, [x0, #736]
    ldp w8, w16, [x3, #48]
    ldp w8, w13, [x3, #136]
    smull2 v22.2D, v12.4S, v8.4S
    ext v28.16B, v14.16B, v14.16B, #8
    ldp w4, w20, [x3, #64]
    ext v31.16B, v13.16B, v13.16B, #8
    smull2 v21.2D, v13.4S, v8.4S
    smull x12, w16, w13
    smlal v22.2D, v13.2S, v8.2S
    smlal2 v22.2D, v13.4S, v7.4S
    smull x6, w4, w13
    smaddl x19, w4, w8, x12
    smull2 v27.2D, v28.4S, v8.4S
    ldp w12, w15, [x3, #120]
    smaddl x14, w20, w8, x6
    ldp w4, w10, [x3, #80]
    smlal v21.2D, v14.2S, v8.2S
    smlal2 v21.2D, v14.4S, v7.4S
    smull x11, w20, w13
    smull2 v24.2D, v31.4S, v8.4S
    smaddl x17, w20, w15, x19
    smlal v22.2D, v14.2S, v7.2S
    smaddl x7, w4, w12, x17
    smlal2 v22.2D, v14.4S, v6.4S
    smaddl x9, w4, w15, x14
    ldp w20, w14, [x3, #104]
    smlal v24.2D, v31.2S, v8.2S
    smaddl x5, w4, w8, x11
    smlal2 v24.2D, v28.4S, v7.4S
    smull x4, w4, w13
    smlal v24.2D, v28.2S, v7.2S
    smaddl x9, w10, w12, x9
    smlal v27.2D, v28.2S, v8.2S
    smaddl x11, w10, w8, x4
    smaddl x7, w10, w14, x7
    ext v26.16B, v15.16B, v15.16B, #8
    smlal v22.2D, v15.2S, v6.2S
    smlal v21.2D, v15.2S, v7.2S
    smaddl x5, w10, w15, x5
    ldp w4, w10, [x3, #96]
    ldp w19, w6, [x3, #88]
    smlal2 v22.2D, v15.4S, v5.4S
    smlal2 v21.2D, v15.4S, v6.4S
    smlal v22.2D, v16.2S, v5.2S
    ext v23.16B, v16.16B, v16.16B, #8
    smaddl x7, w4, w20, x7
    smlal v21.2D, v16.2S, v6.2S
    smlal2 v24.2D, v26.4S, v6.4S
    smaddl x9, w4, w14, x9
    smaddl x5, w4, w12, x5
    smlal2 v27.2D, v26.4S, v7.4S
    smaddl x4, w4, w15, x11
    smlal v24.2D, v26.2S, v6.2S
    smaddl x7, w10, w6, x7
    smlal v27.2D, v26.2S, v7.2S
    smaddl x9, w10, w20, x9
    smlal2 v24.2D, v23.4S, v5.4S
    smaddl x5, w10, w14, x5
    smlal2 v27.2D, v23.4S, v6.4S
    smaddl x10, w10, w12, x4
    ldp w4, w11, [x3, #112]
    smaddl x5, w4, w20, x5
    ext v29.16B, v17.16B, v17.16B, #8
    ldp w15, w17, [x3, #72]
    smlal2 v22.2D, v16.4S, v4.4S
    smlal v22.2D, v17.2S, v4.2S
    smaddl x9, w4, w6, x9
    smlal2 v21.2D, v16.4S, v5.4S
    smaddl x7, w4, w19, x7
    smaddl x4, w4, w14, x10
    smlal2 v22.2D, v17.4S, v3.4S
    smaddl x10, w11, w19, x9
    smlal v27.2D, v23.2S, v6.2S
    smlal2 v27.2D, v29.4S, v5.4S
    smaddl x9, w11, w6, x5
    smaddl x5, w11, w20, x4
    ldp w4, w14, [x3, #128]
    smlal v24.2D, v23.2S, v5.2S
    str q22, [x0, #384]
    smaddl x7, w11, w17, x7
    smlal2 v24.2D, v29.4S, v4.4S
    smlal v24.2D, v29.2S, v4.2S
    smlal v27.2D, v29.2S, v5.2S
    smaddl x7, w4, w15, x7
    smlal v21.2D, v17.2S, v5.2S
    smaddl x11, w4, w17, x10
    smlal2 v21.2D, v17.4S, v4.4S
    smaddl x10, w4, w19, x9
    smaddl x9, w4, w6, x5
    ldp w5, w4, [x3, #56]
    smaddl x8, w14, w19, x9
    smaddl x5, w14, w15, x11
    str q27, [x0, #432]
    str q24, [x0, #400]
    smaddl x7, w14, w4, x7
    str q21, [x0, #416]
    str x5, [x0, #760]
    str x8, [x0, #776]
    smaddl x4, w14, w17, x10
    str x7, [x0, #752]
    str x4, [x0, #768]
    ldp w8, w16, [x3, #80]
    ldp w10, w8, [x3, #136]
    smull2 v22.2D, v14.4S, v8.4S
    ext v31.16B, v16.16B, v16.16B, #8
    ldp w15, w13, [x3, #96]
    ext v21.16B, v15.16B, v15.16B, #8
    smull2 v24.2D, v21.4S, v8.4S
    smull x12, w16, w8
    smlal v22.2D, v15.2S, v8.2S
    smlal2 v22.2D, v15.4S, v7.4S
    smull x11, w13, w8
    smaddl x16, w15, w10, x12
    smlal v22.2D, v16.2S, v7.2S
    smull x12, w15, w8
    ldp w20, w15, [x3, #120]
    smlal v24.2D, v21.2S, v8.2S
    smull2 v21.2D, v15.4S, v8.4S
    smaddl x17, w13, w10, x12
    ldp w12, w6, [x3, #112]
    smaddl x16, w13, w15, x16
    smlal2 v22.2D, v16.4S, v6.4S
    ext v28.16B, v17.16B, v17.16B, #8
    smaddl x14, w12, w20, x16
    smlal v22.2D, v17.2S, v6.2S
    smull x16, w12, w8
    smlal v21.2D, v16.2S, v8.2S
    smlal2 v21.2D, v16.4S, v7.4S
    smaddl x13, w12, w15, x17
    smaddl x17, w12, w10, x11
    ldp w5, w11, [x3, #104]
    smlal2 v24.2D, v31.4S, v7.4S
    smaddl x8, w6, w10, x16
    smull2 v27.2D, v31.4S, v8.4S
    ldp w12, w10, [x3, #128]
    smlal v24.2D, v31.2S, v7.2S
    smaddl x19, w6, w20, x13
    smaddl x13, w6, w15, x17
    smaddl x14, w6, w11, x14
    smaddl x4, w12, w15, x8
    smlal2 v22.2D, v17.4S, v5.4S
    smaddl x9, w12, w20, x13
    ldp w13, w7, [x3, #88]
    smlal v27.2D, v31.2S, v8.2S
    smaddl x17, w12, w5, x14
    smlal2 v24.2D, v28.4S, v6.4S
    smaddl x14, w12, w11, x19
    smlal v24.2D, v28.2S, v6.2S
    str q22, [x0, #448]
    smaddl x5, w10, w5, x14
    smlal v21.2D, v17.2S, v7.2S
    smaddl x13, w10, w7, x17
    smlal2 v21.2D, v17.4S, v6.4S
    str x5, [x0, #792]
    smaddl x16, w10, w20, x4
    smlal2 v27.2D, v28.4S, v7.4S
    smlal v27.2D, v28.2S, v7.2S
    smaddl x15, w10, w11, x9
    str x13, [x0, #784]
    str q24, [x0, #464]
    str q27, [x0, #496]
    str x16, [x0, #808]
    str q21, [x0, #480]
    str x15, [x0, #800]
    ldp w8, w16, [x3, #112]
    ldp w6, w8, [x3, #136]
    smull2 v22.2D, v16.4S, v8.4S
    ldp w12, w15, [x3, #128]
    ext v21.16B, v17.16B, v17.16B, #8
    smull x16, w16, w8
    smlal v22.2D, v17.2S, v8.2S
    smaddl x20, w12, w6, x16
    smull2 v24.2D, v21.4S, v8.4S
    ldp w17, w13, [x3, #120]
    smlal2 v22.2D, v17.4S, v7.4S
    smull x19, w12, w8
    smaddl x12, w15, w13, x20
    smlal v24.2D, v21.2S, v8.2S
    smaddl x20, w15, w6, x19
    smull2 v27.2D, v17.4S, v8.4S
    str q22, [x0, #512]
    str x12, [x0, #816]
    str q24, [x0, #528]
    smull x19, w15, w8
    str x20, [x0, #824]
    str q27, [x0, #544]
    str x19, [x0, #832]
    add x0, sp, #3, lsl #12
    add x0, x0, #2976
    mov x1, sp
    add x2, x1, #288
    mov x3, #17
.Lgrid_project_pair_loop:
    ldr q0, [x1, #0]
    ldr q24, [x2, #0]
    ldr q25, [x1, #848]
    ldr q3, [x2, #848]
    ldr q26, [x1, #1696]
    ldr q27, [x2, #1696]
    add v24.2d, v24.2d, v25.2d
    sub v1.2d, v0.2d, v26.2d
    sub v2.2d, v3.2d, v27.2d
    add v1.2d, v1.2d, v24.2d
    add v2.2d, v2.2d, v24.2d
    ldr q4, [x1, #2544]
    ldr q24, [x2, #2544]
    ldr q25, [x1, #3392]
    ldr q7, [x2, #3392]
    ldr q26, [x1, #4240]
    ldr q27, [x2, #4240]
    add v24.2d, v24.2d, v25.2d
    sub v5.2d, v4.2d, v26.2d
    sub v6.2d, v7.2d, v27.2d
    add v5.2d, v5.2d, v24.2d
    add v6.2d, v6.2d, v24.2d
    ldr q8, [x1, #5088]
    ldr q24, [x2, #5088]
    ldr q25, [x1, #5936]
    ldr q11, [x2, #5936]
    ldr q26, [x1, #6784]
    ldr q27, [x2, #6784]
    add v24.2d, v24.2d, v25.2d
    sub v9.2d, v8.2d, v26.2d
    sub v10.2d, v11.2d, v27.2d
    add v9.2d, v9.2d, v24.2d
    add v10.2d, v10.2d, v24.2d
    ldr q12, [x1, #7632]
    ldr q24, [x2, #7632]
    ldr q25, [x1, #8480]
    ldr q15, [x2, #8480]
    ldr q26, [x1, #9328]
    ldr q27, [x2, #9328]
    add v24.2d, v24.2d, v25.2d
    sub v13.2d, v12.2d, v26.2d
    sub v14.2d, v15.2d, v27.2d
    add v13.2d, v13.2d, v24.2d
    add v14.2d, v14.2d, v24.2d
    ldr q16, [x1, #10176]
    ldr q24, [x2, #10176]
    ldr q25, [x1, #11024]
    ldr q19, [x2, #11024]
    ldr q26, [x1, #11872]
    ldr q27, [x2, #11872]
    add v24.2d, v24.2d, v25.2d
    sub v17.2d, v16.2d, v26.2d
    sub v18.2d, v19.2d, v27.2d
    add v17.2d, v17.2d, v24.2d
    add v18.2d, v18.2d, v24.2d
    ldr q20, [x1, #12720]
    ldr q24, [x2, #12720]
    ldr q25, [x1, #13568]
    ldr q23, [x2, #13568]
    ldr q26, [x1, #14416]
    ldr q27, [x2, #14416]
    add v24.2d, v24.2d, v25.2d
    sub v21.2d, v20.2d, v26.2d
    sub v22.2d, v23.2d, v27.2d
    add v21.2d, v21.2d, v24.2d
    add v22.2d, v22.2d, v24.2d
    add v24.2d, v2.2d, v4.2d
    add v26.2d, v6.2d, v8.2d
    add v28.2d, v24.2d, v0.2d
    add v30.2d, v26.2d, v10.2d
    sub v2.2d, v28.2d, v12.2d
    sub v8.2d, v30.2d, v18.2d
    add v4.2d, v28.2d, v26.2d
    add v6.2d, v30.2d, v24.2d
    sub v4.2d, v4.2d, v14.2d
    sub v6.2d, v6.2d, v16.2d
    sub v4.2d, v4.2d, v20.2d
    sub v6.2d, v6.2d, v22.2d
    add v25.2d, v3.2d, v5.2d
    add v27.2d, v7.2d, v9.2d
    add v29.2d, v25.2d, v1.2d
    add v31.2d, v27.2d, v11.2d
    sub v3.2d, v29.2d, v13.2d
    sub v9.2d, v31.2d, v19.2d
    add v5.2d, v29.2d, v27.2d
    add v7.2d, v31.2d, v25.2d
    sub v5.2d, v5.2d, v15.2d
    sub v7.2d, v7.2d, v17.2d
    sub v5.2d, v5.2d, v21.2d
    sub v7.2d, v7.2d, v23.2d
    str q1, [x0, #288]
    str q2, [x0, #576]
    str q3, [x0, #864]
    str q4, [x0, #1152]
    str q5, [x0, #1440]
    str q6, [x0, #1728]
    str q7, [x0, #2016]
    str q8, [x0, #2304]
    str q9, [x0, #2592]
    str q10, [x0, #2880]
    add x1, x1, #16
    add x2, x2, #16
    add x0, x0, #16
    sub x3, x3, #1
    cbnz x3, .Lgrid_project_pair_loop
    ldr q0, [x1, #0]
    ldr q1, [x1, #848]
    ldr q2, [x1, #1696]
    ldr q3, [x1, #2544]
    ldr q4, [x1, #3392]
    ldr q5, [x1, #4240]
    ldr q6, [x1, #5088]
    ldr q7, [x1, #5936]
    ldr q8, [x1, #6784]
    ldr q9, [x1, #7632]
    ldr q10, [x1, #8480]
    ldr q11, [x1, #9328]
    ldr q12, [x1, #10176]
    ldr q13, [x1, #11024]
    ldr q14, [x1, #11872]
    ldr q15, [x1, #12720]
    ldr q16, [x1, #13568]
    ldr q17, [x1, #14416]
    add v29.2d, v0.2d, v3.2d
    add v30.2d, v3.2d, v6.2d
    sub v9.2d, v29.2d, v9.2d
    sub v12.2d, v30.2d, v12.2d
    add v29.2d, v29.2d, v6.2d
    sub v3.2d, v29.2d, v15.2d
    add v29.2d, v1.2d, v4.2d
    add v30.2d, v4.2d, v7.2d
    sub v10.2d, v29.2d, v10.2d
    sub v13.2d, v30.2d, v13.2d
    add v29.2d, v29.2d, v7.2d
    sub v4.2d, v29.2d, v16.2d
    add v29.2d, v2.2d, v5.2d
    add v30.2d, v5.2d, v8.2d
    sub v11.2d, v29.2d, v11.2d
    sub v14.2d, v30.2d, v14.2d
    add v29.2d, v29.2d, v8.2d
    sub v5.2d, v29.2d, v17.2d
    add v29.2d, v0.2d, v1.2d
    sub v2.2d, v29.2d, v2.2d
    add v1.2d, v1.2d, v9.2d
    add v29.2d, v9.2d, v10.2d
    sub v11.2d, v29.2d, v11.2d
    add v10.2d, v10.2d, v3.2d
    add v29.2d, v3.2d, v4.2d
    sub v5.2d, v29.2d, v5.2d
    add v4.2d, v4.2d, v12.2d
    add v29.2d, v12.2d, v13.2d
    sub v14.2d, v29.2d, v14.2d
    add v13.2d, v13.2d, v6.2d
    add v29.2d, v6.2d, v7.2d
    sub v8.2d, v29.2d, v8.2d
    str q2, [x0, #288]
    str q1, [x0, #576]
    str q11, [x0, #864]
    str q10, [x0, #1152]
    str q5, [x0, #1440]
    str q4, [x0, #1728]
    str q14, [x0, #2016]
    str q13, [x0, #2304]
    str q8, [x0, #2592]
    str q7, [x0, #2880]
    add x0, sp, #4, lsl #12
    add x0, x0, #2336
    add x1, sp, #560
    add x2, x1, #144
    mov x3, #9
.Lgrid_project_sum_loop:
    ldr q0, [x1, #0]
    ldr q24, [x2, #0]
    ldr q25, [x1, #848]
    ldr q3, [x2, #848]
    ldr q26, [x1, #1696]
    ldr q27, [x2, #1696]
    add v24.2d, v24.2d, v25.2d
    sub v1.2d, v0.2d, v26.2d
    sub v2.2d, v3.2d, v27.2d
    add v1.2d, v1.2d, v24.2d
    add v2.2d, v2.2d, v24.2d
    ldr q4, [x1, #2544]
    ldr q24, [x2, #2544]
    ldr q25, [x1, #3392]
    ldr q7, [x2, #3392]
    ldr q26, [x1, #4240]
    ldr q27, [x2, #4240]
    add v24.2d, v24.2d, v25.2d
    sub v5.2d, v4.2d, v26.2d
    sub v6.2d, v7.2d, v27.2d
    add v5.2d, v5.2d, v24.2d
    add v6.2d, v6.2d, v24.2d
    ldr q8, [x1, #5088]
    ldr q24, [x2, #5088]
    ldr q25, [x1, #5936]
    ldr q11, [x2, #5936]
    ldr q26, [x1, #6784]
    ldr q27, [x2, #6784]
    add v24.2d, v24.2d, v25.2d
    sub v9.2d, v8.2d, v26.2d
    sub v10.2d, v11.2d, v27.2d
    add v9.2d, v9.2d, v24.2d
    add v10.2d, v10.2d, v24.2d
    ldr q12, [x1, #7632]
    ldr q24, [x2, #7632]
    ldr q25, [x1, #8480]
    ldr q15, [x2, #8480]
    ldr q26, [x1, #9328]
    ldr q27, [x2, #9328]
    add v24.2d, v24.2d, v25.2d
    sub v13.2d, v12.2d, v26.2d
    sub v14.2d, v15.2d, v27.2d
    add v13.2d, v13.2d, v24.2d
    add v14.2d, v14.2d, v24.2d
    ldr q16, [x1, #10176]
    ldr q24, [x2, #10176]
    ldr q25, [x1, #11024]
    ldr q19, [x2, #11024]
    ldr q26, [x1, #11872]
    ldr q27, [x2, #11872]
    add v24.2d, v24.2d, v25.2d
    sub v17.2d, v16.2d, v26.2d
    sub v18.2d, v19.2d, v27.2d
    add v17.2d, v17.2d, v24.2d
    add v18.2d, v18.2d, v24.2d
    ldr q20, [x1, #12720]
    ldr q24, [x2, #12720]
    ldr q25, [x1, #13568]
    ldr q23, [x2, #13568]
    ldr q26, [x1, #14416]
    ldr q27, [x2, #14416]
    add v24.2d, v24.2d, v25.2d
    sub v21.2d, v20.2d, v26.2d
    sub v22.2d, v23.2d, v27.2d
    add v21.2d, v21.2d, v24.2d
    add v22.2d, v22.2d, v24.2d
    add v24.2d, v2.2d, v4.2d
    add v26.2d, v6.2d, v8.2d
    add v28.2d, v24.2d, v0.2d
    add v30.2d, v26.2d, v10.2d
    sub v2.2d, v28.2d, v12.2d
    sub v8.2d, v30.2d, v18.2d
    add v4.2d, v28.2d, v26.2d
    add v6.2d, v30.2d, v24.2d
    sub v4.2d, v4.2d, v14.2d
    sub v6.2d, v6.2d, v16.2d
    sub v4.2d, v4.2d, v20.2d
    sub v6.2d, v6.2d, v22.2d
    add v25.2d, v3.2d, v5.2d
    add v27.2d, v7.2d, v9.2d
    add v29.2d, v25.2d, v1.2d
    add v31.2d, v27.2d, v11.2d
    sub v3.2d, v29.2d, v13.2d
    sub v9.2d, v31.2d, v19.2d
    add v5.2d, v29.2d, v27.2d
    add v7.2d, v31.2d, v25.2d
    sub v5.2d, v5.2d, v15.2d
    sub v7.2d, v7.2d, v17.2d
    sub v5.2d, v5.2d, v21.2d
    sub v7.2d, v7.2d, v23.2d
    str q1, [x0, #144]
    str q2, [x0, #288]
    str q3, [x0, #432]
    str q4, [x0, #576]
    str q5, [x0, #720]
    str q6, [x0, #864]
    str q7, [x0, #1008]
    str q8, [x0, #1152]
    str q9, [x0, #1296]
    str q10, [x0, #1440]
    add x1, x1, #16
    add x2, x2, #16
    add x0, x0, #16
    sub x3, x3, #1
    cbnz x3, .Lgrid_project_sum_loop
    ldr x0, [sp, #20528]
    add x1, sp, #3, lsl #12
    add x1, x1, #2976
    add x2, x1, #3456
    mov x4, #0
    mov x7, #0
    mov x9, #0
    mov x11, #0
    mov x16, sp
    add x17, sp, #560
    ldp x5, x6, [x16, #0]
    ldp x8, x13, [x17, #0]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x16, #16]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x16, #32]
    ldp x8, x15, [x17, #16]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x16, #48]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    bfi x4, x11, #0, #57
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #57
    ubfx x3, x11, #7, #50
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #50
    stp x4, x3, [x0, #0]
    ubfx x4, x11, #14, #43
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #43
    ubfx x3, x11, #21, #36
    ldp x5, x6, [x16, #64]
    ldp x8, x13, [x17, #32]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x16, #80]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x16, #96]
    ldp x8, x15, [x17, #48]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x16, #112]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #36
    stp x4, x3, [x0, #16]
    ubfx x4, x11, #28, #29
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #29
    ubfx x3, x11, #35, #22
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #22
    stp x4, x3, [x0, #32]
    ubfx x4, x11, #42, #15
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #15
    ubfx x3, x11, #49, #8
    ldp x5, x6, [x16, #128]
    ldp x8, x13, [x17, #64]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x16, #144]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x16, #160]
    ldp x8, x15, [x17, #80]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x16, #176]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #8
    stp x4, x3, [x0, #48]
    ubfx x4, x11, #56, #1
    add x11, x13, x11, asr #57
    bfi x4, x11, #1, #57
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #58
    ubfx x3, x11, #6, #51
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #51
    stp x4, x3, [x0, #64]
    ubfx x4, x11, #13, #44
    ldp x5, x6, [x16, #192]
    ldp x8, x13, [x17, #96]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x16, #208]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x16, #224]
    ldp x8, x15, [x17, #112]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x16, #240]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #44
    ubfx x3, x11, #20, #37
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #37
    stp x4, x3, [x0, #80]
    ubfx x4, x11, #27, #30
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #30
    ubfx x3, x11, #34, #23
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #23
    stp x4, x3, [x0, #96]
    ubfx x4, x11, #41, #16
    ldp x5, x6, [x16, #256]
    ldp x8, x13, [x17, #128]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x16, #272]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #288]
    ldp x8, x15, [x2, #144]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #304]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #16
    ubfx x3, x11, #48, #9
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #9
    stp x4, x3, [x0, #112]
    ubfx x4, x11, #55, #2
    add x11, x14, x11, asr #57
    bfi x4, x11, #2, #57
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #59
    ubfx x3, x11, #5, #52
    movi v31.16b, #255
    ushr v31.2d, v31.2d, #7
    dup v14.2d, x7
    dup v15.2d, x9
    ldp q0, q1, [x1, #320]
    ldr q2, [x2, #160]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #352]
    ldr q10, [x2, #176]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #160]
    ldp x12, x13, [x2, #160]
    ldp x14, x15, [x2, #176]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #52
    stp x4, x3, [x0, #128]
    ubfx x4, x11, #12, #45
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #45
    ubfx x3, x11, #19, #38
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #38
    stp x4, x3, [x0, #144]
    ubfx x4, x11, #26, #31
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #31
    ubfx x3, x11, #33, #24
    ldp q0, q1, [x1, #384]
    ldr q2, [x2, #192]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #416]
    ldr q10, [x2, #208]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #192]
    ldp x12, x13, [x2, #192]
    ldp x14, x15, [x2, #208]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #24
    stp x4, x3, [x0, #160]
    ubfx x4, x11, #40, #17
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #17
    ubfx x3, x11, #47, #10
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #10
    stp x4, x3, [x0, #176]
    ubfx x4, x11, #54, #3
    add x11, x15, x11, asr #57
    bfi x4, x11, #3, #57
    ldp q0, q1, [x1, #448]
    ldr q2, [x2, #224]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #480]
    ldr q10, [x2, #240]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #224]
    ldp x12, x13, [x2, #224]
    ldp x14, x15, [x2, #240]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #60
    ubfx x3, x11, #4, #53
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #53
    stp x4, x3, [x0, #192]
    ubfx x4, x11, #11, #46
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #46
    ubfx x3, x11, #18, #39
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #39
    stp x4, x3, [x0, #208]
    ubfx x4, x11, #25, #32
    add x1, x1, #512
    ldp q0, q1, [x1, #0]
    ldr q2, [x2, #256]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #32]
    ldr q10, [x2, #272]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #256]
    ldp x12, x13, [x2, #256]
    ldp x14, x15, [x2, #272]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #32
    ubfx x3, x11, #32, #25
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #25
    stp x4, x3, [x0, #224]
    ubfx x4, x11, #39, #18
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #18
    ubfx x3, x11, #46, #11
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #11
    stp x4, x3, [x0, #240]
    ubfx x4, x11, #53, #4
    ldp q0, q1, [x1, #64]
    ldr q2, [x2, #288]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #96]
    ldr q10, [x2, #304]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #288]
    ldp x12, x13, [x2, #288]
    ldp x14, x15, [x2, #304]
    add x11, x12, x11, asr #57
    bfi x4, x11, #4, #57
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #61
    ubfx x3, x11, #3, #54
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #54
    stp x4, x3, [x0, #256]
    ubfx x4, x11, #10, #47
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #47
    ubfx x3, x11, #17, #40
    ldp q0, q1, [x1, #128]
    ldr q2, [x2, #320]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #160]
    ldr q10, [x2, #336]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #320]
    ldp x12, x13, [x2, #320]
    ldp x14, x15, [x2, #336]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #40
    stp x4, x3, [x0, #272]
    ubfx x4, x11, #24, #33
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #33
    ubfx x3, x11, #31, #26
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #26
    stp x4, x3, [x0, #288]
    ubfx x4, x11, #38, #19
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #19
    ubfx x3, x11, #45, #12
    ldp q0, q1, [x1, #192]
    ldr q2, [x2, #352]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #224]
    ldr q10, [x2, #368]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #352]
    ldp x12, x13, [x2, #352]
    ldp x14, x15, [x2, #368]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #12
    stp x4, x3, [x0, #304]
    ubfx x4, x11, #52, #5
    add x11, x13, x11, asr #57
    bfi x4, x11, #5, #57
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #62
    ubfx x3, x11, #2, #55
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #55
    stp x4, x3, [x0, #320]
    ubfx x4, x11, #9, #48
    ldp q0, q1, [x1, #256]
    ldr q2, [x2, #384]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #288]
    ldr q10, [x2, #400]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #384]
    ldp x12, x13, [x2, #384]
    ldp x14, x15, [x2, #400]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #48
    ubfx x3, x11, #16, #41
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #41
    stp x4, x3, [x0, #336]
    ubfx x4, x11, #23, #34
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #34
    ubfx x3, x11, #30, #27
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #27
    stp x4, x3, [x0, #352]
    ubfx x4, x11, #37, #20
    ldp q0, q1, [x1, #320]
    ldr q2, [x2, #416]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #352]
    ldr q10, [x2, #432]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #416]
    ldp x12, x13, [x2, #416]
    ldp x14, x15, [x2, #432]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #20
    ubfx x3, x11, #44, #13
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #13
    stp x4, x3, [x0, #368]
    ubfx x4, x11, #51, #6
    add x11, x14, x11, asr #57
    bfi x4, x11, #6, #57
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #63
    ubfx x3, x11, #1, #56
    ldp q0, q1, [x1, #384]
    ldr q2, [x2, #448]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #416]
    ldr q10, [x2, #464]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #448]
    ldp x12, x13, [x2, #448]
    ldp x14, x15, [x2, #464]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #56
    stp x4, x3, [x0, #384]
    ubfx x4, x11, #8, #49
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #49
    ubfx x3, x11, #15, #42
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #42
    stp x4, x3, [x0, #400]
    ubfx x4, x11, #22, #35
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #35
    ubfx x3, x11, #29, #28
    ldp q0, q1, [x1, #448]
    ldr q2, [x2, #480]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #480]
    ldr q10, [x2, #496]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #480]
    ldp x12, x13, [x2, #480]
    ldp x14, x15, [x2, #496]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #28
    stp x4, x3, [x0, #416]
    ubfx x4, x11, #36, #21
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #21
    ubfx x3, x11, #43, #14
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #14
    stp x4, x3, [x0, #432]
    ubfx x4, x11, #50, #7
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #7
    mov x3, #0
    add x1, x1, #512
    add x2, x2, #512
    ldp q0, q1, [x1, #0]
    ldr q2, [x2, #0]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #32]
    ldr q10, [x2, #16]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #0]
    ldp x12, x13, [x2, #0]
    ldp x14, x15, [x2, #16]
    add x11, x12, x11, asr #57
    bfi x3, x11, #0, #57
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #57
    stp x4, x3, [x0, #448]
    ubfx x4, x11, #7, #50
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #50
    ubfx x3, x11, #14, #43
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #43
    stp x4, x3, [x0, #464]
    ubfx x4, x11, #21, #36
    ldp q0, q1, [x1, #64]
    ldr q2, [x2, #32]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #96]
    ldr q10, [x2, #48]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #32]
    ldp x12, x13, [x2, #32]
    ldp x14, x15, [x2, #48]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #36
    ubfx x3, x11, #28, #29
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #29
    stp x4, x3, [x0, #480]
    ubfx x4, x11, #35, #22
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #22
    ubfx x3, x11, #42, #15
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #15
    stp x4, x3, [x0, #496]
    ubfx x4, x11, #49, #8
    ldp q0, q1, [x1, #128]
    ldr q2, [x2, #64]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #160]
    ldr q10, [x2, #80]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #64]
    ldp x12, x13, [x2, #64]
    ldp x14, x15, [x2, #80]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #8
    ubfx x3, x11, #56, #1
    add x11, x13, x11, asr #57
    bfi x3, x11, #1, #57
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #58
    add x0, x0, #512
    stp x4, x3, [x0, #0]
    ubfx x4, x11, #6, #51
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #51
    ubfx x3, x11, #13, #44
    ldp q0, q1, [x1, #192]
    ldr q2, [x2, #96]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #224]
    ldr q10, [x2, #112]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #96]
    ldp x12, x13, [x2, #96]
    ldp x14, x15, [x2, #112]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #44
    stp x4, x3, [x0, #16]
    ubfx x4, x11, #20, #37
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #37
    ubfx x3, x11, #27, #30
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #30
    stp x4, x3, [x0, #32]
    ubfx x4, x11, #34, #23
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #23
    ubfx x3, x11, #41, #16
    ldp q0, q1, [x1, #256]
    ldr q2, [x2, #128]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #288]
    ldr q10, [x2, #144]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #128]
    ldp x12, x13, [x2, #128]
    ldp x14, x15, [x2, #144]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #16
    stp x4, x3, [x0, #48]
    ubfx x4, x11, #48, #9
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #9
    ubfx x3, x11, #55, #2
    add x11, x14, x11, asr #57
    bfi x3, x11, #2, #57
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #59
    stp x4, x3, [x0, #64]
    ubfx x4, x11, #5, #52
    ldp q0, q1, [x1, #320]
    ldr q2, [x2, #160]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v5.2d, v4.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #352]
    ldr q10, [x2, #176]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v13.2d, v12.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #160]
    ldp x12, x13, [x2, #160]
    ldp x14, x15, [x2, #176]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #52
    ubfx x3, x11, #12, #45
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #45
    stp x4, x3, [x0, #80]
    ubfx x4, x11, #19, #38
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #38
    ubfx x3, x11, #26, #31
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #31
    stp x4, x3, [x0, #96]
    ubfx x4, x11, #33, #24
    ldp q0, q1, [x1, #384]
    ldr q2, [x2, #192]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v5.2d, v4.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #416]
    ldr q10, [x2, #208]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v13.2d, v12.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #192]
    ldp x12, x13, [x2, #192]
    ldp x14, x15, [x2, #208]
    umov x7, v14.d[1]
    umov x9, v15.d[1]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #24
    ubfx x3, x11, #40, #17
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #17
    stp x4, x3, [x0, #112]
    ubfx x4, x11, #47, #10
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #10
    ubfx x3, x11, #54, #3
    add x11, x15, x11, asr #57
    bfi x3, x11, #3, #57
        slothy_zone0_begin:
                                                 // Instructions:    38
                                                 // Expected cycles: 3
                                                 // Expected IPC:    12.67
                                                 //
                                                 // ----- cycle (expected) ------>
                                                 // 0                        25
                                                 // |------------------------|----
        ldp x5, x6, [x1, #448]                   // *.............................
        ldp x8, x13, [x2, #224]                  // *.............................
        sub x8, x8, x5                           // *.............................
        add x16, x7, x5, asr       #1            // *.............................
        add x5, x5, x7, lsl       #1             // *.............................
        sub x8, x8, x6                           // *.............................
        add x10, x8, x16, asr       #28          // *.............................
        ldp x8, x15, [x2, #240]                  // *.............................
        bfi x5, x10, #29, #28                    // *.............................
        and x5, x5, #0x1ffffffffffffff           // *.............................
        add x12, x5, x9, asr       #28           // .*............................
        ldp x5, x7, [x1, #464]                   // .*............................
        sub x13, x13, x5                         // .*............................
        add x16, x6, x5, asr       #1            // .*............................
        sub x13, x13, x7                         // .*............................
        add x9, x13, x16, asr         #28        // .*............................
        add x5, x5, x6, lsl         #1           // .*............................
        bfi x5, x9, #29, #28                     // .*............................
        and x5, x5, #0x1ffffffffffffff           // .*............................
        add x13, x5, x10, asr         #28        // .*............................
        ldp x5, x6, [x1, #480]                   // ..*...........................
        sub x8, x8, x5                           // ..*...........................
        add x16, x7, x5, asr         #1          // ..*...........................
        sub x8, x8, x6                           // ..*...........................
        add x5, x5, x7, lsl         #1           // ..*...........................
        add x10, x8, x16, asr         #28        // ..*...........................
        bfi x5, x10, #29, #28                    // ..*...........................
        and x5, x5, #0x1ffffffffffffff           // ..*...........................
        add x14, x5, x9, asr       #28           // ..*...........................
        ldp x5, x7, [x1, #496]                   // ..*...........................
        sub x15, x15, x5                         // ...*..........................
        add x16, x6, x5, asr       #1            // ...*..........................
        add x5, x5, x6, lsl       #1             // ...*..........................
        sub x15, x15, x7                         // ...*..........................
        add x9, x15, x16, asr       #28          // ...*..........................
        bfi x5, x9, #29, #28                     // ...*..........................
        and x5, x5, #0x1ffffffffffffff           // ...*..........................
        add x15, x5, x10, asr       #28          // ...*..........................

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ldp x5, x6, [x1, #448]              // *..............................
        // ldp x8, x13, [x2, #224]             // *..............................
        // add x16, x7, x5, asr   #1           // *..............................
        // sub x8, x8, x5                      // *..............................
        // add x5, x5, x7, lsl   #1            // *..............................
        // sub x8, x8, x6                      // *..............................
        // add x10, x8, x16, asr   #28         // *..............................
        // bfi x5, x10, #29, #28               // *..............................
        // and x5, x5, #0x1ffffffffffffff      // *..............................
        // add x12, x5, x9, asr   #28          // .*.............................
        // ldp x5, x7, [x1, #464]              // .*.............................
        // ldp x8, x15, [x2, #240]             // *..............................
        // sub x13, x13, x5                    // .*.............................
        // add x16, x6, x5, asr   #1           // .*.............................
        // add x5, x5, x6, lsl   #1            // .*.............................
        // sub x13, x13, x7                    // .*.............................
        // add x9, x13, x16, asr   #28         // .*.............................
        // bfi x5, x9, #29, #28                // .*.............................
        // and x5, x5, #0x1ffffffffffffff      // .*.............................
        // add x13, x5, x10, asr   #28         // .*.............................
        // ldp x5, x6, [x1, #480]              // ..*............................
        // sub x8, x8, x5                      // ..*............................
        // add x16, x7, x5, asr   #1           // ..*............................
        // sub x8, x8, x6                      // ..*............................
        // add x5, x5, x7, lsl   #1            // ..*............................
        // add x10, x8, x16, asr   #28         // ..*............................
        // bfi x5, x10, #29, #28               // ..*............................
        // and x5, x5, #0x1ffffffffffffff      // ..*............................
        // add x14, x5, x9, asr   #28          // ..*............................
        // ldp x5, x7, [x1, #496]              // ..*............................
        // sub x15, x15, x5                    // ...*...........................
        // add x16, x6, x5, asr   #1           // ...*...........................
        // add x5, x5, x6, lsl   #1            // ...*...........................
        // sub x15, x15, x7                    // ...*...........................
        // add x9, x15, x16, asr   #28         // ...*...........................
        // bfi x5, x9, #29, #28                // ...*...........................
        // and x5, x5, #0x1ffffffffffffff      // ...*...........................
        // add x15, x5, x10, asr   #28         // ...*...........................

        slothy_zone0_end:


    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #60
    stp x4, x3, [x0, #128]
    ubfx x4, x11, #4, #53
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #53
    ubfx x3, x11, #11, #46
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #46
    stp x4, x3, [x0, #144]
    ubfx x4, x11, #18, #39
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #39
    ubfx x3, x11, #25, #32
    add x1, x1, #512
        slothy_zone1_begin:
                                                 // Instructions:    38
                                                 // Expected cycles: 3
                                                 // Expected IPC:    12.67
                                                 //
                                                 // ----- cycle (expected) ------>
                                                 // 0                        25
                                                 // |------------------------|----
        ldp x5, x6, [x1, #0]                     // *.............................
        ldp x8, x13, [x2, #256]                  // *.............................
        sub x8, x8, x5                           // *.............................
        add x16, x7, x5, asr       #1            // *.............................
        add x5, x5, x7, lsl       #1             // *.............................
        sub x8, x8, x6                           // *.............................
        add x10, x8, x16, asr       #28          // *.............................
        ldp x8, x15, [x2, #272]                  // *.............................
        bfi x5, x10, #29, #28                    // *.............................
        and x5, x5, #0x1ffffffffffffff           // *.............................
        add x12, x5, x9, asr       #28           // .*............................
        ldp x5, x7, [x1, #16]                    // .*............................
        sub x13, x13, x5                         // .*............................
        add x16, x6, x5, asr       #1            // .*............................
        sub x13, x13, x7                         // .*............................
        add x9, x13, x16, asr         #28        // .*............................
        add x5, x5, x6, lsl         #1           // .*............................
        bfi x5, x9, #29, #28                     // .*............................
        and x5, x5, #0x1ffffffffffffff           // .*............................
        add x13, x5, x10, asr         #28        // .*............................
        ldp x5, x6, [x1, #32]                    // ..*...........................
        sub x8, x8, x5                           // ..*...........................
        add x16, x7, x5, asr         #1          // ..*...........................
        sub x8, x8, x6                           // ..*...........................
        add x5, x5, x7, lsl         #1           // ..*...........................
        add x10, x8, x16, asr         #28        // ..*...........................
        bfi x5, x10, #29, #28                    // ..*...........................
        and x5, x5, #0x1ffffffffffffff           // ..*...........................
        add x14, x5, x9, asr       #28           // ..*...........................
        ldp x5, x7, [x1, #48]                    // ..*...........................
        sub x15, x15, x5                         // ...*..........................
        add x16, x6, x5, asr       #1            // ...*..........................
        add x5, x5, x6, lsl       #1             // ...*..........................
        sub x15, x15, x7                         // ...*..........................
        add x9, x15, x16, asr       #28          // ...*..........................
        bfi x5, x9, #29, #28                     // ...*..........................
        and x5, x5, #0x1ffffffffffffff           // ...*..........................
        add x15, x5, x10, asr       #28          // ...*..........................

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ldp x5, x6, [x1, #0]                // *..............................
        // ldp x8, x13, [x2, #256]             // *..............................
        // add x16, x7, x5, asr   #1           // *..............................
        // sub x8, x8, x5                      // *..............................
        // add x5, x5, x7, lsl   #1            // *..............................
        // sub x8, x8, x6                      // *..............................
        // add x10, x8, x16, asr   #28         // *..............................
        // bfi x5, x10, #29, #28               // *..............................
        // and x5, x5, #0x1ffffffffffffff      // *..............................
        // add x12, x5, x9, asr   #28          // .*.............................
        // ldp x5, x7, [x1, #16]               // .*.............................
        // ldp x8, x15, [x2, #272]             // *..............................
        // sub x13, x13, x5                    // .*.............................
        // add x16, x6, x5, asr   #1           // .*.............................
        // add x5, x5, x6, lsl   #1            // .*.............................
        // sub x13, x13, x7                    // .*.............................
        // add x9, x13, x16, asr   #28         // .*.............................
        // bfi x5, x9, #29, #28                // .*.............................
        // and x5, x5, #0x1ffffffffffffff      // .*.............................
        // add x13, x5, x10, asr   #28         // .*.............................
        // ldp x5, x6, [x1, #32]               // ..*............................
        // sub x8, x8, x5                      // ..*............................
        // add x16, x7, x5, asr   #1           // ..*............................
        // sub x8, x8, x6                      // ..*............................
        // add x5, x5, x7, lsl   #1            // ..*............................
        // add x10, x8, x16, asr   #28         // ..*............................
        // bfi x5, x10, #29, #28               // ..*............................
        // and x5, x5, #0x1ffffffffffffff      // ..*............................
        // add x14, x5, x9, asr   #28          // ..*............................
        // ldp x5, x7, [x1, #48]               // ..*............................
        // sub x15, x15, x5                    // ...*...........................
        // add x16, x6, x5, asr   #1           // ...*...........................
        // add x5, x5, x6, lsl   #1            // ...*...........................
        // sub x15, x15, x7                    // ...*...........................
        // add x9, x15, x16, asr   #28         // ...*...........................
        // bfi x5, x9, #29, #28                // ...*...........................
        // and x5, x5, #0x1ffffffffffffff      // ...*...........................
        // add x15, x5, x10, asr   #28         // ...*...........................

        slothy_zone1_end:


    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #32
    stp x4, x3, [x0, #160]
    ubfx x4, x11, #32, #25
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #25
    ubfx x3, x11, #39, #18
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #18
    stp x4, x3, [x0, #176]
    ubfx x4, x11, #46, #11
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #11
    ubfx x3, x11, #53, #4
    dup v14.2d, x7
    dup v15.2d, x9
    ldp q0, q1, [x1, #64]
    ldr q2, [x2, #288]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v5.2d, v4.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #96]
    ldr q10, [x2, #304]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v13.2d, v12.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #288]
    ldp x12, x13, [x2, #288]
    ldp x14, x15, [x2, #304]
    add x11, x12, x11, asr #57
    bfi x3, x11, #4, #57
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #61
    stp x4, x3, [x0, #192]
    ubfx x4, x11, #3, #54
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #54
    ubfx x3, x11, #10, #47
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #47
    stp x4, x3, [x0, #208]
    ubfx x4, x11, #17, #40
    ldp q0, q1, [x1, #128]
    ldr q2, [x2, #320]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v5.2d, v4.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #160]
    ldr q10, [x2, #336]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v13.2d, v12.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #320]
    ldp x12, x13, [x2, #320]
    ldp x14, x15, [x2, #336]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #40
    ubfx x3, x11, #24, #33
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #33
    stp x4, x3, [x0, #224]
    ubfx x4, x11, #31, #26
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #26
    ubfx x3, x11, #38, #19
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #19
    stp x4, x3, [x0, #240]
    ubfx x4, x11, #45, #12
    ldp q0, q1, [x1, #192]
    ldr q2, [x2, #352]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v5.2d, v4.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #224]
    ldr q10, [x2, #368]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v13.2d, v12.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #352]
    ldp x12, x13, [x2, #352]
    ldp x14, x15, [x2, #368]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #12
    ubfx x3, x11, #52, #5
    add x11, x13, x11, asr #57
    bfi x3, x11, #5, #57
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #62
    stp x4, x3, [x0, #256]
    ubfx x4, x11, #2, #55
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #55
    ubfx x3, x11, #9, #48
    ldp q0, q1, [x1, #256]
    ldr q2, [x2, #384]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v5.2d, v4.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #288]
    ldr q10, [x2, #400]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v13.2d, v12.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #384]
    ldp x12, x13, [x2, #384]
    ldp x14, x15, [x2, #400]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #48
    stp x4, x3, [x0, #272]
    ubfx x4, x11, #16, #41
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #41
    ubfx x3, x11, #23, #34
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #34
    stp x4, x3, [x0, #288]
    ubfx x4, x11, #30, #27
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #27
    ubfx x3, x11, #37, #20
    ldp q0, q1, [x1, #320]
    ldr q2, [x2, #416]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v5.2d, v4.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #352]
    ldr q10, [x2, #432]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v13.2d, v12.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #416]
    ldp x12, x13, [x2, #416]
    ldp x14, x15, [x2, #432]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #20
    stp x4, x3, [x0, #304]
    ubfx x4, x11, #44, #13
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #13
    ubfx x3, x11, #51, #6
    add x11, x14, x11, asr #57
    bfi x3, x11, #6, #57
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #63
    stp x4, x3, [x0, #320]
    ubfx x4, x11, #1, #56
    ldp q0, q1, [x1, #384]
    ldr q2, [x2, #448]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v5.2d, v4.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #416]
    ldr q10, [x2, #464]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v13.2d, v12.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #448]
    ldp x12, x13, [x2, #448]
    ldp x14, x15, [x2, #464]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #56
    ubfx x3, x11, #8, #49
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #49
    stp x4, x3, [x0, #336]
    ubfx x4, x11, #15, #42
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #42
    ubfx x3, x11, #22, #35
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #35
    stp x4, x3, [x0, #352]
    ubfx x4, x11, #29, #28
    ldp q0, q1, [x1, #448]
    ldr q2, [x2, #480]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v5.2d, v4.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #480]
    ldr q10, [x2, #496]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v13.2d, v12.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #480]
    ldp x12, x13, [x2, #480]
    ldp x14, x15, [x2, #496]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #28
    ubfx x3, x11, #36, #21
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #21
    stp x4, x3, [x0, #368]
    ubfx x4, x11, #43, #14
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #14
    ubfx x3, x11, #50, #7
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #7
    stp x4, x3, [x0, #384]
    mov x4, #0
    add x1, x1, #512
    add x2, x2, #512
    ldp q0, q1, [x1, #0]
    ldr q2, [x2, #0]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v5.2d, v4.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #32]
    ldr q10, [x2, #16]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v13.2d, v12.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #0]
    ldp x12, x13, [x2, #0]
    ldp x14, x15, [x2, #16]
    add x11, x12, x11, asr #57
    bfi x4, x11, #0, #57
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #57
    ubfx x3, x11, #7, #50
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #50
    stp x4, x3, [x0, #400]
    ubfx x4, x11, #14, #43
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #43
    ubfx x3, x11, #21, #36
    ldp q0, q1, [x1, #64]
    ldr q2, [x2, #32]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #96]
    ldr q10, [x2, #48]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #32]
    ldp x12, x13, [x2, #32]
    ldp x14, x15, [x2, #48]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #36
    stp x4, x3, [x0, #416]
    ubfx x4, x11, #28, #29
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #29
    ubfx x3, x11, #35, #22
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #22
    stp x4, x3, [x0, #432]
    ubfx x4, x11, #42, #15
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #15
    ubfx x3, x11, #49, #8
    ldp q0, q1, [x1, #128]
    ldr q2, [x2, #64]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #160]
    ldr q10, [x2, #80]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #64]
    ldp x12, x13, [x2, #64]
    ldp x14, x15, [x2, #80]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #8
    stp x4, x3, [x0, #448]
    ubfx x4, x11, #56, #1
    add x11, x13, x11, asr #57
    bfi x4, x11, #1, #57
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #58
    ubfx x3, x11, #6, #51
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #51
    stp x4, x3, [x0, #464]
    ubfx x4, x11, #13, #44
    ldp q0, q1, [x1, #192]
    ldr q2, [x2, #96]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #224]
    ldr q10, [x2, #112]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #96]
    ldp x12, x13, [x2, #96]
    ldp x14, x15, [x2, #112]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #44
    ubfx x3, x11, #20, #37
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #37
    stp x4, x3, [x0, #480]
    ubfx x4, x11, #27, #30
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #30
    ubfx x3, x11, #34, #23
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #23
    stp x4, x3, [x0, #496]
    ubfx x4, x11, #41, #16
    ldp q0, q1, [x1, #256]
    ldr q2, [x2, #128]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #288]
    ldr q10, [x2, #144]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #128]
    ldp x12, x13, [x2, #128]
    ldp x14, x15, [x2, #144]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #16
    ubfx x3, x11, #48, #9
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #9
    add x0, x0, #512
    stp x4, x3, [x0, #0]
    ubfx x4, x11, #55, #2
    add x11, x14, x11, asr #57
    bfi x4, x11, #2, #57
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #59
    ubfx x3, x11, #5, #52
    ldp q0, q1, [x1, #320]
    ldr q2, [x2, #160]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #352]
    ldr q10, [x2, #176]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #160]
    ldp x12, x13, [x2, #160]
    ldp x14, x15, [x2, #176]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #52
    stp x4, x3, [x0, #16]
    ubfx x4, x11, #12, #45
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #45
    ubfx x3, x11, #19, #38
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #38
    stp x4, x3, [x0, #32]
    ubfx x4, x11, #26, #31
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #31
    ubfx x3, x11, #33, #24
    ldp q0, q1, [x1, #384]
    ldr q2, [x2, #192]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #416]
    ldr q10, [x2, #208]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #192]
    ldp x12, x13, [x2, #192]
    ldp x14, x15, [x2, #208]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #24
    stp x4, x3, [x0, #48]
    ubfx x4, x11, #40, #17
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #17
    ubfx x3, x11, #47, #10
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #10
    stp x4, x3, [x0, #64]
    ubfx x4, x11, #54, #3
    add x11, x15, x11, asr #57
    bfi x4, x11, #3, #57
    ldp q0, q1, [x1, #448]
    ldr q2, [x2, #224]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #480]
    ldr q10, [x2, #240]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #224]
    ldp x12, x13, [x2, #224]
    ldp x14, x15, [x2, #240]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #60
    ubfx x3, x11, #4, #53
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #53
    stp x4, x3, [x0, #80]
    ubfx x4, x11, #11, #46
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #46
    ubfx x3, x11, #18, #39
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #39
    stp x4, x3, [x0, #96]
    ubfx x4, x11, #25, #32
    add x1, x1, #512
    ldp q0, q1, [x1, #0]
    ldr q2, [x2, #256]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #32]
    ldr q10, [x2, #272]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #256]
    ldp x12, x13, [x2, #256]
    ldp x14, x15, [x2, #272]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #32
    ubfx x3, x11, #32, #25
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #25
    stp x4, x3, [x0, #112]
    ubfx x4, x11, #39, #18
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #18
    ubfx x3, x11, #46, #11
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #11
    stp x4, x3, [x0, #128]
    ubfx x4, x11, #53, #4
    ldp q0, q1, [x1, #64]
    ldr q2, [x2, #288]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #96]
    ldr q10, [x2, #304]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #288]
    ldp x12, x13, [x2, #288]
    ldp x14, x15, [x2, #304]
    add x11, x12, x11, asr #57
    bfi x4, x11, #4, #57
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #61
    ubfx x3, x11, #3, #54
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #54
    stp x4, x3, [x0, #144]
    ubfx x4, x11, #10, #47
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #47
    ubfx x3, x11, #17, #40
    ldp q0, q1, [x1, #128]
    ldr q2, [x2, #320]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #160]
    ldr q10, [x2, #336]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #320]
    ldp x12, x13, [x2, #320]
    ldp x14, x15, [x2, #336]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #40
    stp x4, x3, [x0, #160]
    ubfx x4, x11, #24, #33
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #33
    ubfx x3, x11, #31, #26
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #26
    stp x4, x3, [x0, #176]
    ubfx x4, x11, #38, #19
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #19
    ubfx x3, x11, #45, #12
    ldp q0, q1, [x1, #192]
    ldr q2, [x2, #352]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #224]
    ldr q10, [x2, #368]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #352]
    ldp x12, x13, [x2, #352]
    ldp x14, x15, [x2, #368]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #12
    stp x4, x3, [x0, #192]
    ubfx x4, x11, #52, #5
    add x11, x13, x11, asr #57
    bfi x4, x11, #5, #57
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #62
    ubfx x3, x11, #2, #55
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #55
    stp x4, x3, [x0, #208]
    ubfx x4, x11, #9, #48
    ldp q0, q1, [x1, #256]
    ldr q2, [x2, #384]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #288]
    ldr q10, [x2, #400]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #384]
    ldp x12, x13, [x2, #384]
    ldp x14, x15, [x2, #400]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #48
    ubfx x3, x11, #16, #41
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #41
    stp x4, x3, [x0, #224]
    ubfx x4, x11, #23, #34
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #34
    ubfx x3, x11, #30, #27
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #27
    stp x4, x3, [x0, #240]
    ubfx x4, x11, #37, #20
    ldp q0, q1, [x1, #320]
    ldr q2, [x2, #416]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #352]
    ldr q10, [x2, #432]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #416]
    ldp x12, x13, [x2, #416]
    ldp x14, x15, [x2, #432]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #20
    ubfx x3, x11, #44, #13
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #13
    stp x4, x3, [x0, #256]
    ubfx x4, x11, #51, #6
    add x11, x14, x11, asr #57
    bfi x4, x11, #6, #57
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #63
    ubfx x3, x11, #1, #56
    ldp q0, q1, [x1, #384]
    ldr q2, [x2, #448]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #416]
    ldr q10, [x2, #464]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #448]
    ldp x12, x13, [x2, #448]
    ldp x14, x15, [x2, #464]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #56
    stp x4, x3, [x0, #272]
    ubfx x4, x11, #8, #49
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #49
    ubfx x3, x11, #15, #42
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #42
    stp x4, x3, [x0, #288]
    ubfx x4, x11, #22, #35
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #35
    ubfx x3, x11, #29, #28
    ldp q0, q1, [x1, #448]
    ldr q2, [x2, #480]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #480]
    ldr q10, [x2, #496]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #480]
    ldp x12, x13, [x2, #480]
    ldp x14, x15, [x2, #496]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #28
    stp x4, x3, [x0, #304]
    ubfx x4, x11, #36, #21
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #21
    ubfx x3, x11, #43, #14
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #14
    stp x4, x3, [x0, #320]
    ubfx x4, x11, #50, #7
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #7
    mov x3, #0
    add x1, x1, #512
    add x2, x2, #512
    ldp q0, q1, [x1, #0]
    ldr q2, [x2, #0]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    ldp q8, q9, [x1, #32]
    ldr q10, [x2, #16]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    stp q3, q11, [x2, #0]
    ldp x12, x13, [x2, #0]
    ldp x14, x15, [x2, #16]
    umov x7, v14.d[1]
    umov x9, v15.d[1]
    add x11, x12, x11, asr #57
    bfi x3, x11, #0, #57
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #57
    stp x4, x3, [x0, #336]
    ubfx x4, x11, #7, #50
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #50
    ubfx x3, x11, #14, #43
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #43
    stp x4, x3, [x0, #352]
    ubfx x4, x11, #21, #36
    ldp x5, x6, [x1, #64]
    ldp x8, x13, [x2, #32]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #80]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    add x16, sp, #1, lsl #12
    add x16, x16, #2128
    add x17, x16, #416
    ldp x5, x6, [x16, #0]
    ldp x8, x15, [x17, #0]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x16, #16]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #36
    ubfx x3, x11, #28, #29
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #29
    stp x4, x3, [x0, #368]
    ubfx x4, x11, #35, #22
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #22
    ubfx x3, x11, #42, #15
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #15
    stp x4, x3, [x0, #384]
    ubfx x4, x11, #49, #8
    ldp x5, x6, [x16, #32]
    ldp x8, x13, [x17, #16]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x16, #48]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x16, #64]
    ldp x8, x15, [x17, #32]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x16, #80]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #8
    ubfx x3, x11, #56, #1
    add x11, x13, x11, asr #57
    bfi x3, x11, #1, #57
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #58
    stp x4, x3, [x0, #400]
    ubfx x4, x11, #6, #51
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #51
    ubfx x3, x11, #13, #44
    ldp x5, x6, [x16, #96]
    ldp x8, x13, [x17, #48]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x16, #112]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x16, #128]
    ldp x8, x15, [x17, #64]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x16, #144]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #44
    stp x4, x3, [x0, #416]
    ubfx x4, x11, #20, #37
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #37
    ubfx x3, x11, #27, #30
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #30
    stp x4, x3, [x0, #432]
    ubfx x4, x11, #34, #23
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #23
    ubfx x3, x11, #41, #16
    ldp x5, x6, [x16, #160]
    ldp x8, x13, [x17, #80]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x16, #176]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x16, #192]
    ldp x8, x15, [x17, #96]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x16, #208]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #16
    stp x4, x3, [x0, #448]
    ubfx x4, x11, #48, #9
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #9
    ubfx x3, x11, #55, #2
    add x11, x14, x11, asr #57
    bfi x3, x11, #2, #57
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #59
    stp x4, x3, [x0, #464]
    ubfx x4, x11, #5, #52
    ldp x5, x6, [x16, #224]
    ldp x8, x13, [x17, #112]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x16, #240]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x16, #256]
    ldp x8, x15, [x17, #128]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    lsl x5, x6, #1
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #52
    ubfx x3, x11, #12, #45
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #45
    stp x4, x3, [x0, #480]
    ubfx x4, x11, #19, #38
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #38
    ubfx x3, x11, #26, #31
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #31
    stp x4, x3, [x0, #496]
    add sp, sp, #4064
    add sp, sp, #4, lsl #12
    ldp d14, d15, [sp, #144]
    ldp d12, d13, [sp, #128]
    ldp d10, d11, [sp, #112]
    ldp d8, d9, [sp, #96]
    ldr x30, [sp, #88]
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #160
    ret
.size mul6144, .-mul6144
.section .rodata
.p2align 4
.p2align 4
.Linterleaved_shifts:
.word 3, 7, 10, 14
.word -29, -25, -22, -18
.word 1, 5, 8, 12
.word -31, -27, -24, -20
.word -9, -5, -2, 2
.word 23, 27, 30, 34
.word -11, -7, -4, 0
.word 21, 25, 28, 32
.Lgrid_round:
    .word -3, -4, -3, -4
    .word 536870912, -1, 536870912, -1
.section .note.GNU-stack,"",%progbits
