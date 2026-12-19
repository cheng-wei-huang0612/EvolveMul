// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: tmp/m4mul/s6144/t98r/jobs/pDP2/sym/__13.sym.s; SHA-256: e699eede8e72ce6f2d98e4fa631b3bbf4d3840d2ac3aa57a3caf7aa7a5643a26
// CFGpreprocessor v1 input=8c7cf0ee95fbea5b43b085a5db06445f89893c14f60a25b75fcfc54954b77bce preset=gq1 seed=12 iterations=512 latency=0 contention=0 ooo=0 rob=off
// SLOTHY version: 0.1.12; revision unavailable for the runtime snapshot.
// SLOTHY Python source tree SHA-256: a30eb1429baf7b59b69f3ddfb1526c4d5fed01478e121f4a3dc5a7b7f5254b44
// CPU timing model: slothy-related/my_apple_m4p_frontend.py; SHA-256: a0cbe6577f1afd4c26e9396fc9c370d62e5176baf6d1a14b03f6e53c44aa8627
// CPU model revision: repository-local file; version unavailable.
// Architecture model: slothy-related/my_apple_m4_aarch64_neon.py; SHA-256: d469d5054f986262078ed0cfd75bb1f0ac5c06c43ca7c68bf3d9ddb7bf222128
// CPU timing extension: slothy-related/my_apple_m4_common.py; SHA-256: a567f901ba3cc1daeed02db4c7dd8d5f274c9b4ee194f63c1313989771bea22e
// Architecture runtime path: /work/slothy-related/my_apple_m4_aarch64_neon.py; version unavailable.
// Solver: OR-Tools 9.14.6206; execution host: hydra4.
// Effective configuration: {"allocation_stage": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "source_order_constraints": {"file": "tools/adjacent_source_order.py", "policy": "adjacent-strict-order-v1", "sha256": "64baef7b1896849bb427e55b620f122b1550198182abefff0d9c3464fee3d6b5", "slothy_core_sha256": "ae364ff72171d762fc5456623d222e9e8aa0d037067c4d0502215315cea58188", "solves": [{"adjacent_pairs": 37, "instructions": 38, "ordered_pairs": 703}]}, "timeout_seconds_per_solver_call": 45.0}, "allow_renaming": false, "allow_reordering": true, "allow_spills": false, "allow_useless_instructions": true, "architecture_input_binding": "static", "callee_saved_gpr_pool": [], "fixed_vector_regs": [], "functional_only": false, "hints": {"order_hint_orig_order": true, "rename_hint_orig_rename": true}, "inputs_are_outputs": false, "mode": "window", "outputs": ["x0", "x1", "x10", "x11", "x12", "x13", "x14", "x15", "x2", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "pass_scopes": {"allocation": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}]}, "scheduling": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}]}}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "region_boundary_contract": "Explicit shared register state is reserved and declared live in every region", "region_live_gprs": ["x10", "x11", "x12", "x13", "x14", "x15", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "region_stages": [{"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "source_order_constraints": {"file": "tools/adjacent_source_order.py", "policy": "adjacent-strict-order-v1", "sha256": "64baef7b1896849bb427e55b620f122b1550198182abefff0d9c3464fee3d6b5", "slothy_core_sha256": "ae364ff72171d762fc5456623d222e9e8aa0d037067c4d0502215315cea58188", "solves": [{"adjacent_pairs": 37, "instructions": 38, "ordered_pairs": 703}]}, "timeout_seconds_per_solver_call": 45.0}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 1.3571428571428572, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3684210526315789, "stride_instructions": 14, "target_window_instructions": 28}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "source_order_constraints": {"file": "tools/adjacent_source_order.py", "policy": "adjacent-strict-order-v1", "sha256": "64baef7b1896849bb427e55b620f122b1550198182abefff0d9c3464fee3d6b5", "slothy_core_sha256": "ae364ff72171d762fc5456623d222e9e8aa0d037067c4d0502215315cea58188", "solves": [{"adjacent_pairs": 37, "instructions": 38, "ordered_pairs": 703}]}, "timeout_seconds_per_solver_call": 45.0}, "region": ["slothy_zone1_begin", "slothy_zone1_end"], "window": {"allow_renaming": false, "estimate_performance": false, "factor": 1.3571428571428572, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3684210526315789, "stride_instructions": 14, "target_window_instructions": 28}}], "regions": [["slothy_zone0_begin", "slothy_zone0_end"], ["slothy_zone1_begin", "slothy_zone1_end"]], "reserved_regs": ["flags", "sp", "t0", "t00", "t01", "t02", "t03", "t04", "t05", "t06", "t07", "t0_0", "t0_1", "t0_10", "t0_11", "t0_12", "t0_13", "t0_14", "t0_15", "t0_2", "t0_3", "t0_4", "t0_5", "t0_6", "t0_7", "t0_8", "t0_9", "t1", "t10", "t10_0", "t10_1", "t10_10", "t10_11", "t10_12", "t10_13", "t10_14", "t10_15", "t10_2", "t10_3", "t10_4", "t10_5", "t10_6", "t10_7", "t10_8", "t10_9", "t11", "t11_0", "t11_1", "t11_10", "t11_11", "t11_12", "t11_13", "t11_14", "t11_15", "t11_2", "t11_3", "t11_4", "t11_5", "t11_6", "t11_7", "t11_8", "t11_9", "t12", "t12_0", "t12_1", "t12_10", "t12_11", "t12_12", "t12_13", "t12_14", "t12_15", "t12_2", "t12_3", "t12_4", "t12_5", "t12_6", "t12_7", "t12_8", "t12_9", "t13", "t13_0", "t13_1", "t13_10", "t13_11", "t13_12", "t13_13", "t13_14", "t13_15", "t13_2", "t13_3", "t13_4", "t13_5", "t13_6", "t13_7", "t13_8", "t13_9", "t14", "t14_0", "t14_1", "t14_10", "t14_11", "t14_12", "t14_13", "t14_14", "t14_15", "t14_2", "t14_3", "t14_4", "t14_5", "t14_6", "t14_7", "t14_8", "t14_9", "t15", "t15_0", "t15_1", "t15_10", "t15_11", "t15_12", "t15_13", "t15_14", "t15_15", "t15_2", "t15_3", "t15_4", "t15_5", "t15_6", "t15_7", "t15_8", "t15_9", "t16", "t17", "t18", "t19", "t1_0", "t1_1", "t1_10", "t1_11", "t1_12", "t1_13", "t1_14", "t1_15", "t1_2", "t1_3", "t1_4", "t1_5", "t1_6", "t1_7", "t1_8", "t1_9", "t2", "t20", "t21", "t22", "t23", "t24", "t25", "t26", "t27", "t28", "t29", "t2_0", "t2_1", "t2_10", "t2_11", "t2_12", "t2_13", "t2_14", "t2_15", "t2_2", "t2_3", "t2_4", "t2_5", "t2_6", "t2_7", "t2_8", "t2_9", "t3", "t30", "t31", "t32", "t33", "t34", "t35", "t36", "t37", "t38", "t39", "t3_0", "t3_1", "t3_10", "t3_11", "t3_12", "t3_13", "t3_14", "t3_15", "t3_2", "t3_3", "t3_4", "t3_5", "t3_6", "t3_7", "t3_8", "t3_9", "t4", "t40", "t41", "t42", "t43", "t44", "t45", "t46", "t47", "t48", "t49", "t4_0", "t4_1", "t4_10", "t4_11", "t4_12", "t4_13", "t4_14", "t4_15", "t4_2", "t4_3", "t4_4", "t4_5", "t4_6", "t4_7", "t4_8", "t4_9", "t5", "t50", "t51", "t52", "t53", "t54", "t55", "t56", "t57", "t58", "t59", "t5_0", "t5_1", "t5_10", "t5_11", "t5_12", "t5_13", "t5_14", "t5_15", "t5_2", "t5_3", "t5_4", "t5_5", "t5_6", "t5_7", "t5_8", "t5_9", "t6", "t60", "t61", "t62", "t63", "t64", "t65", "t66", "t67", "t68", "t69", "t6_0", "t6_1", "t6_10", "t6_11", "t6_12", "t6_13", "t6_14", "t6_15", "t6_2", "t6_3", "t6_4", "t6_5", "t6_6", "t6_7", "t6_8", "t6_9", "t7", "t70", "t71", "t72", "t73", "t74", "t75", "t76", "t77", "t78", "t79", "t7_0", "t7_1", "t7_10", "t7_11", "t7_12", "t7_13", "t7_14", "t7_15", "t7_2", "t7_3", "t7_4", "t7_5", "t7_6", "t7_7", "t7_8", "t7_9", "t8", "t80", "t81", "t82", "t83", "t84", "t85", "t86", "t87", "t88", "t89", "t8_0", "t8_1", "t8_10", "t8_11", "t8_12", "t8_13", "t8_14", "t8_15", "t8_2", "t8_3", "t8_4", "t8_5", "t8_6", "t8_7", "t8_8", "t8_9", "t9", "t90", "t91", "t92", "t93", "t94", "t95", "t96", "t97", "t98", "t99", "t9_0", "t9_1", "t9_10", "t9_11", "t9_12", "t9_13", "t9_14", "t9_15", "t9_2", "t9_3", "t9_4", "t9_5", "t9_6", "t9_7", "t9_8", "t9_9", "v10", "v11", "v12", "v13", "v14", "v15", "v8", "v9", "x0", "x1", "x10", "x11", "x12", "x13", "x14", "x15", "x18", "x19", "x2", "x20", "x21", "x22", "x23", "x24", "x25", "x26", "x27", "x28", "x29", "x3", "x30", "x4", "x5", "x6", "x7", "x8", "x9"], "seed": 42, "selfcheck": true, "selftest": false, "software_pipelining": false, "source_metadata": {"id": "mull_6144bits__13", "note": "Combine adjacent E/O and S records as signed vector residuals before scalar bit packing.", "parent": "mull_6144bits__11", "tags": "radix57, ternary, karatsuba, mixed-parity, short9, signed-carry"}, "stalls_first_attempt": 32, "timeout_seconds_per_solver_call": 3.0, "variable_size": true, "window_stage": {"allow_renaming": false, "estimate_performance": false, "factor": 1.3571428571428572, "optimize_seam": 0, "repeat": 1, "stepsize": 0.3684210526315789, "stride_instructions": 14, "target_window_instructions": 28}, "workers": 2}
// Selfcheck passed. Callable correctness and speed are recorded in README.md.
// @id: mull_6144bits__13
// @tags: radix57, ternary, karatsuba, mixed-parity, short9, signed-carry
// @parent: mull_6144bits__11
// @note: Combine adjacent E/O and S records as signed vector residuals before scalar bit packing.
// @wide-recipe: balanced-grid m4-lanes-79-0-0-0-parallel-0-local-288-0-live-3-4097-2-1-edges-braid-8-0-edges-pack-3108-0-0-edges-center-0-duo-3-2-4-cube-3-trn-0-2-1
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
    add x0, x0, #2464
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
    uzp1 v18.4s, v12.4s, v13.4s
    uzp1 v19.4s, v14.4s, v15.4s
    sub v16.4s, v18.4s, v19.4s
    abs v18.4s, v18.4s
    abs v19.4s, v19.4s
    srshr v16.4s, v16.4s, #30
    cmge v18.4s, v18.4s, v19.4s
    and v19.16b, v18.16b, v16.16b
    sub v18.4s, v19.4s, v16.4s
    zip1 v17.4s, v19.4s, v19.4s
    zip2 v29.4s, v19.4s, v19.4s
    mls v12.4s, v17.4s, v28.4s
    mls v13.4s, v29.4s, v28.4s
    zip1 v17.4s, v18.4s, v18.4s
    zip2 v29.4s, v18.4s, v18.4s
    mls v14.4s, v17.4s, v28.4s
    mls v15.4s, v29.4s, v28.4s
    stp q12, q13, [x9, #-288]
    stp q14, q15, [x9, #0]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x9, #288]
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
    uzp1 v18.4s, v12.4s, v13.4s
    uzp1 v19.4s, v14.4s, v15.4s
    sub v16.4s, v18.4s, v19.4s
    abs v18.4s, v18.4s
    abs v19.4s, v19.4s
    srshr v16.4s, v16.4s, #30
    cmge v18.4s, v18.4s, v19.4s
    and v19.16b, v18.16b, v16.16b
    sub v18.4s, v19.4s, v16.4s
    zip1 v17.4s, v19.4s, v19.4s
    zip2 v29.4s, v19.4s, v19.4s
    mls v12.4s, v17.4s, v28.4s
    mls v13.4s, v29.4s, v28.4s
    zip1 v17.4s, v18.4s, v18.4s
    zip2 v29.4s, v18.4s, v18.4s
    mls v14.4s, v17.4s, v28.4s
    mls v15.4s, v29.4s, v28.4s
    stp q12, q13, [x9, #-256]
    stp q14, q15, [x9, #32]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x9, #320]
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
    uzp1 v18.4s, v12.4s, v13.4s
    uzp1 v19.4s, v14.4s, v15.4s
    sub v16.4s, v18.4s, v19.4s
    abs v18.4s, v18.4s
    abs v19.4s, v19.4s
    srshr v16.4s, v16.4s, #30
    cmge v18.4s, v18.4s, v19.4s
    and v19.16b, v18.16b, v16.16b
    sub v18.4s, v19.4s, v16.4s
    zip1 v17.4s, v19.4s, v19.4s
    zip2 v29.4s, v19.4s, v19.4s
    mls v12.4s, v17.4s, v28.4s
    mls v13.4s, v29.4s, v28.4s
    zip1 v17.4s, v18.4s, v18.4s
    zip2 v29.4s, v18.4s, v18.4s
    mls v14.4s, v17.4s, v28.4s
    mls v15.4s, v29.4s, v28.4s
    stp q12, q13, [x9, #-224]
    stp q14, q15, [x9, #64]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x9, #352]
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
    uzp1 v18.4s, v12.4s, v13.4s
    uzp1 v19.4s, v14.4s, v15.4s
    sub v16.4s, v18.4s, v19.4s
    abs v18.4s, v18.4s
    abs v19.4s, v19.4s
    srshr v16.4s, v16.4s, #30
    cmge v18.4s, v18.4s, v19.4s
    and v19.16b, v18.16b, v16.16b
    sub v18.4s, v19.4s, v16.4s
    zip1 v17.4s, v19.4s, v19.4s
    zip2 v29.4s, v19.4s, v19.4s
    mls v12.4s, v17.4s, v28.4s
    mls v13.4s, v29.4s, v28.4s
    zip1 v17.4s, v18.4s, v18.4s
    zip2 v29.4s, v18.4s, v18.4s
    mls v14.4s, v17.4s, v28.4s
    mls v15.4s, v29.4s, v28.4s
    stp q12, q13, [x9, #-192]
    stp q14, q15, [x9, #96]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x9, #384]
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
    uzp1 v18.4s, v12.4s, v13.4s
    uzp1 v19.4s, v14.4s, v15.4s
    sub v16.4s, v18.4s, v19.4s
    abs v18.4s, v18.4s
    abs v19.4s, v19.4s
    srshr v16.4s, v16.4s, #30
    cmge v18.4s, v18.4s, v19.4s
    and v19.16b, v18.16b, v16.16b
    sub v18.4s, v19.4s, v16.4s
    zip1 v17.4s, v19.4s, v19.4s
    zip2 v29.4s, v19.4s, v19.4s
    mls v12.4s, v17.4s, v28.4s
    mls v13.4s, v29.4s, v28.4s
    zip1 v17.4s, v18.4s, v18.4s
    zip2 v29.4s, v18.4s, v18.4s
    mls v14.4s, v17.4s, v28.4s
    mls v15.4s, v29.4s, v28.4s
    stp q12, q13, [x9, #-160]
    stp q14, q15, [x9, #128]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x9, #416]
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
    uzp1 v18.4s, v12.4s, v13.4s
    uzp1 v19.4s, v14.4s, v15.4s
    sub v16.4s, v18.4s, v19.4s
    abs v18.4s, v18.4s
    abs v19.4s, v19.4s
    srshr v16.4s, v16.4s, #30
    cmge v18.4s, v18.4s, v19.4s
    and v19.16b, v18.16b, v16.16b
    sub v18.4s, v19.4s, v16.4s
    zip1 v17.4s, v19.4s, v19.4s
    zip2 v29.4s, v19.4s, v19.4s
    mls v12.4s, v17.4s, v28.4s
    mls v13.4s, v29.4s, v28.4s
    zip1 v17.4s, v18.4s, v18.4s
    zip2 v29.4s, v18.4s, v18.4s
    mls v14.4s, v17.4s, v28.4s
    mls v15.4s, v29.4s, v28.4s
    stp q12, q13, [x9, #-128]
    stp q14, q15, [x9, #160]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x9, #448]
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
    uzp1 v18.4s, v12.4s, v13.4s
    uzp1 v19.4s, v14.4s, v15.4s
    sub v16.4s, v18.4s, v19.4s
    abs v18.4s, v18.4s
    abs v19.4s, v19.4s
    srshr v16.4s, v16.4s, #30
    cmge v18.4s, v18.4s, v19.4s
    and v19.16b, v18.16b, v16.16b
    sub v18.4s, v19.4s, v16.4s
    zip1 v17.4s, v19.4s, v19.4s
    zip2 v29.4s, v19.4s, v19.4s
    mls v12.4s, v17.4s, v28.4s
    mls v13.4s, v29.4s, v28.4s
    zip1 v17.4s, v18.4s, v18.4s
    zip2 v29.4s, v18.4s, v18.4s
    mls v14.4s, v17.4s, v28.4s
    mls v15.4s, v29.4s, v28.4s
    stp q12, q13, [x9, #-96]
    stp q14, q15, [x9, #192]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x9, #480]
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
    uzp1 v18.4s, v12.4s, v13.4s
    uzp1 v19.4s, v14.4s, v15.4s
    sub v16.4s, v18.4s, v19.4s
    abs v18.4s, v18.4s
    abs v19.4s, v19.4s
    srshr v16.4s, v16.4s, #30
    cmge v18.4s, v18.4s, v19.4s
    and v19.16b, v18.16b, v16.16b
    sub v18.4s, v19.4s, v16.4s
    zip1 v17.4s, v19.4s, v19.4s
    zip2 v29.4s, v19.4s, v19.4s
    mls v12.4s, v17.4s, v28.4s
    mls v13.4s, v29.4s, v28.4s
    zip1 v17.4s, v18.4s, v18.4s
    zip2 v29.4s, v18.4s, v18.4s
    mls v14.4s, v17.4s, v28.4s
    mls v15.4s, v29.4s, v28.4s
    stp q12, q13, [x9, #-64]
    stp q14, q15, [x9, #224]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x9, #512]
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
    uzp1 v18.4s, v12.4s, v13.4s
    uzp1 v19.4s, v14.4s, v15.4s
    sub v16.4s, v18.4s, v19.4s
    abs v18.4s, v18.4s
    abs v19.4s, v19.4s
    srshr v16.4s, v16.4s, #30
    cmge v18.4s, v18.4s, v19.4s
    and v19.16b, v18.16b, v16.16b
    sub v18.4s, v19.4s, v16.4s
    zip1 v17.4s, v19.4s, v19.4s
    zip2 v29.4s, v19.4s, v19.4s
    mls v12.4s, v17.4s, v28.4s
    mls v13.4s, v29.4s, v28.4s
    zip1 v17.4s, v18.4s, v18.4s
    zip2 v29.4s, v18.4s, v18.4s
    mls v14.4s, v17.4s, v28.4s
    mls v15.4s, v29.4s, v28.4s
    stp q12, q13, [x9, #-32]
    stp q14, q15, [x9, #256]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x9, #544]
    add x0, sp, #368
    add x3, sp, #2, lsl #12
    add x3, x3, #2752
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
    smlal v24.2d, v5.2s, v7.2s
    smaddl x26, w6, w12, x26
    sub v21.4s, v21.4s, v5.4s
    ext v28.16b, v4.16b, v4.16b, #8
    smull x14, w1, w8
    sub v28.4s, v28.4s, v7.4s
    smlal2 v25.2d, v0.4s, v3.4s
    smull x15, w1, w9
    add v31.2d, v22.2d, v18.2d
    smlsl2 v18.2d, v26.4s, v28.4s
    smull x16, w1, w10
    add v30.2d, v19.2d, v20.2d
    smull x21, w2, w10
    smaddl x16, w2, w9, x16
    sub w1, w1, w30
    stp q22, q19, [x0, #-368]
    smaddl x21, w4, w9, x21
    smlsl2 v20.2d, v21.4s, v28.4s
    smlal2 v24.2d, v5.4s, v4.4s
    smlal v25.2d, v1.2s, v3.2s
    smull2 v23.2d, v23.4s, v7.4s
    smaddl x26, w7, w11, x26
    sub w9, w9, w12
    smaddl x15, w2, w8, x15
    ext v19.16b, v21.16b, v26.16b, #8
    smull2 v28.2d, v19.4s, v28.4s
    smaddl x27, w7, w12, x27
    sub v28.2d, v24.2d, v28.2d
    sub w10, w10, w13
    ldp w12, w13, [x3, #-56]
    add v28.2d, v25.2d, v28.2d
    smaddl x21, w30, w11, x21
    sub w2, w2, w6
    smull2 v22.2d, v12.4s, v10.4s
    smaddl x16, w4, w8, x16
    smlal v22.2d, v13.2s, v10.2s
    smull v27.2d, v6.2s, v9.2s
    smaddl x24, w6, w11, x24
    ldp w6, w5, [x3, #-64]
    smlal2 v27.2d, v6.4s, v8.4s
    sub w8, w8, w11
    sub w4, w4, w7
    ext v29.16b, v4.16b, v7.16b, #8
    add x20, x16, x26
    smsubl x20, w1, w10, x20
    smlal2 v23.2d, v5.4s, v29.4s
    smsubl x20, w4, w8, x20
    sub v29.4s, v3.4s, v29.4s
    smlsl v31.2d, v26.2s, v29.2s
    add x17, x14, x21
    smsubl x20, w2, w9, x20
    add x19, x15, x24
    smsubl x19, w1, w9, x19
    stp x14, x15, [x0, #192]
    stp q25, q31, [x0, #-336]
    smlsl v28.2d, v19.2s, v29.2s
    smlsl2 v28.2d, v26.4s, v29.4s
    smsubl x19, w2, w8, x19
    smlal v27.2d, v12.2s, v8.2s
    ext v19.16b, v9.16b, v10.16b, #8
    smsubl x21, w2, w10, x21
    smsubl x17, w1, w8, x17
    ldp w1, w2, [x3, #-96]
    smull2 v25.2d, v5.4s, v7.4s
    smlal v23.2d, v6.2s, v8.2s
    smsubl x24, w4, w10, x24
    ldp w10, w11, [x3, #-72]
    ext v31.16b, v6.16b, v6.16b, #8
    smlal2 v25.2d, v31.4s, v8.4s
    smsubl x21, w4, w9, x21
    ldp w4, w30, [x3, #-80]
    ldp w8, w9, [x3, #-88]
    smlal v25.2d, v31.2s, v8.2s
    smull x22, w6, w13
    smull x23, w5, w13
    smull v31.2d, v31.2s, v9.2s
    add v24.2d, v24.2d, v27.2d
    smull x15, w2, w10
    smlal2 v22.2d, v13.4s, v9.4s
    smull x7, w30, w13
    add v20.2d, v20.2d, v25.2d
    smaddl x25, w5, w12, x22
    smlsl2 v18.2d, v21.4s, v29.4s
    smull x14, w4, w10
    add v18.2d, v18.2d, v23.2d
    stp x19, x20, [x0, #224]
    stp x16, x17, [x0, #208]
    ext v21.16b, v6.16b, v12.16b, #8
    stp q18, q20, [x0, #-272]
    smaddl x28, w1, w9, x28
    smaddl x28, w2, w8, x28
    smlal2 v31.2d, v21.4s, v8.4s
    smlal2 v31.2d, v12.4s, v9.4s
    smull x22, w1, w10
    sub v18.4s, v21.4s, v13.4s
    sub w10, w10, w13
    smaddl x15, w4, w9, x15
    smull v20.2d, v12.2s, v9.2s
    add x24, x24, x28
    ext v21.16b, v12.16b, v13.16b, #8
    smaddl x19, w2, w9, x22
    smlal v20.2d, v21.2s, v10.2s
    sub w2, w2, w6
    smlal2 v20.2d, v21.4s, v9.4s
    smaddl x20, w4, w8, x19
    sub w9, w9, w12
    add v27.2d, v27.2d, v22.2d
    smaddl x17, w6, w12, x7
    add v23.2d, v23.2d, v31.2d
    sub w4, w4, w5
    ext v29.16b, v29.16b, v29.16b, #8
    smaddl x17, w5, w11, x17
    add x26, x26, x20
    add v25.2d, v25.2d, v20.2d
    smlsl v30.2d, v26.2s, v29.2s
    smaddl x27, w1, w8, x27
    sub v0.4s, v0.4s, v6.4s
    sub w8, w8, w11
    add x16, x20, x17
    smlsl2 v30.2d, v26.4s, v29.4s
    stp q30, q28, [x0, #-304]
    smaddl x15, w30, w11, x15
    smull2 v26.2d, v21.4s, v10.4s
    smsubl x13, w2, w9, x16
    sub v21.4s, v6.4s, v21.4s
    smlal2 v26.2d, v13.4s, v19.4s
    add x21, x21, x27
    stp x21, x24, [x0, #240]
    smsubl x22, w4, w8, x13
    ext v28.16b, v18.16b, v21.16b, #8
    smlal v26.2d, v14.2s, v16.2s
    ldp w19, w13, [x3, #-8]
    sub w1, w1, w30
    add x27, x27, x15
    sub v1.4s, v1.4s, v12.4s
    ldp w7, w16, [x3, #-16]
    smsubl x15, w4, w9, x15
    smull v29.2d, v14.2s, v17.2s
    smlal2 v29.2d, v14.4s, v16.4s
    smaddl x12, w30, w12, x14
    ldp w20, w30, [x3, #-32]
    smaddl x11, w6, w11, x12
    ldp w21, w12, [x3, #-24]
    smlal v29.2d, v15.2s, v16.2s
    ext v30.16b, v9.16b, v9.16b, #8
    sub v30.4s, v30.4s, v10.4s
    sub v19.4s, v8.4s, v19.4s
    smsubl x27, w1, w8, x27
    smlsl v23.2d, v21.2s, v19.2s
    smsubl x14, w1, w10, x22
    stp q24, q23, [x0, #-240]
    smlsl2 v25.2d, v28.4s, v19.4s
    ldp w24, w22, [x3, #-48]
    smsubl x15, w2, w10, x15
    smlsl v25.2d, v18.2s, v19.2s
    add x28, x28, x11
    smsubl x28, w1, w9, x28
    smull2 v23.2d, v13.4s, v10.4s
    ldp w1, w9, [x3, #-40]
    smlsl2 v20.2d, v18.4s, v30.4s
    ext v24.16b, v16.16b, v17.16b, #8
    smsubl x4, w4, w10, x11
    smlsl2 v31.2d, v18.4s, v19.4s
    smull x10, w30, w13
    smlsl2 v31.2d, v21.4s, v30.4s
    smsubl x28, w2, w8, x28
    smlal v23.2d, v14.2s, v24.2s
    stp x28, x14, [x0, #272]
    sub v5.4s, v5.4s, v13.4s
    sub w2, w24, w30
    add v31.2d, v31.2d, v26.2d
    smaddl x8, w7, w19, x10
    ext v18.16b, v14.16b, v15.16b, #8
    smlal v23.2d, v18.2s, v16.2s
    smull x28, w7, w13
    sub v3.4s, v3.4s, v8.4s
    smlsl2 v27.2d, v21.4s, v19.4s
    sub v8.4s, v8.4s, v16.4s
    smull2 v21.2d, v14.4s, v24.4s
    smlal2 v21.2d, v18.4s, v16.4s
    smlal2 v21.2d, v15.4s, v17.4s
    smull x10, w20, w21
    smull x11, w24, w21
    sub w14, w21, w13
    sub v7.4s, v7.4s, v10.4s
    add v22.2d, v22.2d, v29.2d
    smlsl v27.2d, v28.2s, v19.2s
    smlsl2 v27.2d, v28.4s, v30.4s
    smaddl x23, w24, w9, x23
    ext v19.16b, v17.16b, v11.16b, #8
    smaddl x24, w24, w1, x25
    smull2 v28.2d, v18.4s, v24.4s
    smlal2 v28.2d, v15.4s, v19.4s
    ext v30.16b, v15.16b, v2.16b, #8
    sub w25, w1, w12
    smull x21, w22, w21
    smlal2 v28.2d, v30.4s, v17.4s
    add v26.2d, v26.2d, v21.2d
    sub v4.4s, v4.4s, v9.4s
    smaddl x11, w22, w9, x11
    add x15, x15, x24
    sub v16.4s, v16.4s, v19.4s
    smaddl x21, w20, w9, x21
    sub v18.4s, v18.4s, v2.4s
    smaddl x21, w30, w12, x21
    sub v6.4s, v6.4s, v14.4s
    smaddl x11, w20, w1, x11
    sub v14.4s, v14.4s, v30.4s
    add x24, x24, x21
    smaddl x23, w22, w1, x23
    add v20.2d, v20.2d, v23.2d
    add x17, x17, x11
    smlsl v26.2d, v14.2s, v16.2s
    add x1, x4, x23
    smaddl x4, w16, w12, x8
    smsubl x8, w2, w25, x24
    sub v24.4s, v24.4s, v11.4s
    sub w22, w22, w7
    add v23.2d, v23.2d, v28.2d
    sub w9, w9, w19
    sub w20, w20, w16
    smaddl x28, w16, w19, x28
    add x11, x11, x4
    smaddl x10, w30, w19, x10
    add x24, x17, x4
    sub v12.4s, v12.4s, v15.4s
    smull2 v15.2d, v15.4s, v11.4s
    smlsl v23.2d, v14.2s, v24.2s
    add x21, x21, x28
    smlal2 v15.2d, v30.4s, v19.4s
    add x30, x8, x28
    smull2 v30.2d, v30.4s, v11.4s
    stp x4, x28, [x0, #448]
    smlal2 v30.2d, v2.4s, v19.4s
    smsubl x4, w22, w9, x11
    add v19.2d, v21.2d, v30.2d
    smlsl2 v19.2d, v18.4s, v16.4s
    stp x15, x1, [x0, #288]
    smull x11, w16, w13
    smull2 v21.2d, v2.4s, v11.4s
    sub v11.4s, v10.4s, v11.4s
    ext v10.16b, v24.16b, v16.16b, #8
    sub w5, w5, w16
    smaddl x10, w7, w12, x10
    smlsl2 v23.2d, v14.4s, v10.4s
    sub w6, w6, w7
    stp x11, xzr, [x0, #464]
    smlsl2 v19.2d, v14.4s, v24.4s
    smsubl x4, w20, w25, x4
    smsubl x7, w20, w9, x21
    add v28.2d, v28.2d, v21.2d
    add x28, x23, x10
    add x10, x10, x11
    smlsl2 v28.2d, v18.4s, v24.4s
    smsubl x10, w20, w14, x10
    ldp w12, w16, [x3, #-32]
    sub v9.4s, v9.4s, v17.4s
    smsubl x9, w2, w9, x28
    ldp x20, x23, [x0, #272]
    str q21, [x0, #176]
    sub v13.4s, v13.4s, v2.4s
    add v21.2d, v23.2d, v21.2d
    smsubl x21, w2, w14, x4
    add x1, x1, x10
    ldp w2, w28, [x3, #-80]
    smsubl x4, w22, w14, x7
    ldp w7, w14, [x3, #-56]
    sub w13, w14, w13
    smlal2 v15.2d, v2.4s, v17.4s
    stp q15, q30, [x0, #144]
    sub w7, w7, w19
    smsubl x9, w22, w25, x9
    add v2.2d, v22.2d, v15.2d
    str x21, [x0, #424]
    stp x4, x10, [x0, #432]
    ldp x10, x14, [x0, #240]
    stp x9, x21, [x0, #320]
    add v15.2d, v29.2d, v15.2d
    smlsl2 v15.2d, v14.4s, v16.4s
    add x21, x21, x23
    add x15, x15, x4
    ldp w4, w19, [x3, #-48]
    ldp w22, w25, [x3, #-96]
    add x9, x9, x11
    smlsl2 v15.2d, v18.4s, v10.4s
    sub w2, w2, w12
    sub w11, w28, w16
    smlsl v15.2d, v14.2s, v10.2s
    ldp q10, q14, [x0, #-240]
    ldp w12, w16, [x3, #-24]
    add v10.2d, v10.2d, v2.2d
    smlsl v10.2d, v6.2s, v9.2s
    smlsl2 v10.2d, v6.4s, v8.4s
    smlsl2 v2.2d, v12.4s, v11.4s
    add x14, x14, x1
    smsubl x1, w2, w13, x1
    smlsl v10.2d, v12.2s, v8.2s
    add x10, x10, x15
    smsubl x1, w11, w7, x1
    ldp w23, w28, [x3, #-72]
    sub w4, w22, w4
    smlsl v2.2d, v13.2s, v11.2s
    add x20, x20, x9
    smsubl x9, w5, w13, x9
    smsubl x21, w4, w13, x21
    add v16.2d, v15.2d, v27.2d
    sub w19, w25, w19
    smlsl2 v2.2d, v13.4s, v9.4s
    smsubl x15, w19, w13, x15
    ldp w22, w25, [x3, #-88]
    sub w16, w28, w16
    ext v29.16b, v6.16b, v6.16b, #8
    smlsl2 v16.2d, v29.4s, v11.4s
    smsubl x15, w2, w7, x15
    stp q19, q28, [x0, #112]
    sub w12, w23, w12
    ldp w23, w28, [x3, #-40]
    add v17.2d, v25.2d, v21.2d
    smsubl x21, w19, w7, x21
    smlsl2 v21.2d, v13.4s, v11.4s
    smlsl v16.2d, v29.2s, v11.2s
    add v18.2d, v20.2d, v28.2d
    smsubl x21, w2, w16, x21
    str q15, [x0, #96]
    smsubl x20, w4, w7, x20
    ext v24.16b, v12.16b, v12.16b, #8
    smlsl2 v16.2d, v24.4s, v9.4s
    smlsl v16.2d, v24.2s, v9.2s
    add v19.2d, v31.2d, v19.2d
    ext v28.16b, v13.16b, v13.16b, #8
    smsubl x21, w11, w12, x21
    smlsl v17.2d, v6.2s, v11.2s
    smlsl2 v17.2d, v6.4s, v9.4s
    smsubl x20, w19, w16, x20
    sub w22, w22, w23
    add v30.2d, v26.2d, v30.2d
    smsubl x1, w6, w16, x1
    sub w23, w25, w28
    add v14.2d, v14.2d, v30.2d
    smlsl2 v30.2d, v28.4s, v11.4s
    smsubl x10, w4, w22, x10
    smlsl v30.2d, v28.2s, v11.2s
    stp q30, q21, [x0, #64]
    smlsl2 v16.2d, v28.4s, v8.4s
    smsubl x14, w4, w23, x14
    smlsl v17.2d, v12.2s, v9.2s
    smlsl2 v17.2d, v12.4s, v8.4s
    smsubl x1, w5, w12, x1
    smsubl x14, w19, w22, x14
    ldp q21, q30, [x0, #-272]
    add x25, x27, x30
    add v21.2d, v21.2d, v19.2d
    smsubl x28, w6, w13, x30
    add x30, x26, x24
    smlsl2 v19.2d, v6.4s, v11.4s
    smsubl x28, w5, w7, x28
    smsubl x13, w11, w13, x24
    smlsl v19.2d, v12.2s, v11.2s
    stp x28, x9, [x0, #408]
    ldp w9, w24, [x3, #-104]
    smsubl x7, w6, w7, x13
    ldp w13, w28, [x3, #-8]
    add v30.2d, v30.2d, v18.2d
    smsubl x25, w4, w16, x25
    smlsl2 v30.2d, v29.4s, v8.4s
    smsubl x25, w19, w12, x25
    smlsl2 v18.2d, v24.4s, v11.4s
    smsubl x30, w4, w12, x30
    smlsl v18.2d, v24.2s, v11.2s
    smsubl x30, w19, w23, x30
    sub w9, w9, w13
    smlsl v30.2d, v29.2s, v8.2s
    add v11.4s, v7.4s, v11.4s
    sub w13, w24, w28
    ldp w24, w28, [x3, #-48]
    smlsl2 v19.2d, v12.4s, v9.4s
    smsubl x20, w2, w12, x20
    add v12.4s, v1.4s, v12.4s
    smlsl v19.2d, v13.2s, v9.2s
    smlsl v21.2d, v6.2s, v8.2s
    smsubl x7, w5, w16, x7
    smsubl x15, w11, w16, x15
    smlsl v16.2d, v28.2s, v8.2s
    smsubl x15, w6, w12, x15
    ldp w12, w16, [x3, #-144]
    stp x1, x7, [x0, #392]
    ldp w1, w7, [x3, #-24]
    smlsl2 v19.2d, v13.4s, v8.4s
    sub w12, w12, w24
    smsubl x24, w2, w22, x30
    stp q16, q19, [x0, #0]
    sub w16, w16, w28
    ldp w28, w30, [x3, #-120]
    add v6.4s, v0.4s, v6.4s
    smsubl x20, w11, w23, x20
    smlsl2 v18.2d, v28.4s, v9.4s
    smlsl v18.2d, v28.2s, v9.2s
    stp q18, q2, [x0, #32]
    smlsl2 v14.2d, v29.4s, v9.4s
    smsubl x2, w2, w23, x25
    smlsl v14.2d, v29.2s, v9.2s
    smsubl x21, w6, w23, x21
    ext v2.16b, v6.16b, v6.16b, #8
    sub w7, w30, w7
    add v9.4s, v4.4s, v9.4s
    sub w1, w28, w1
    smlsl v23.2d, v6.2s, v11.2s
    smlsl v17.2d, v13.2s, v8.2s
    smsubl x15, w5, w23, x15
    ldp w25, w28, [x3, #-128]
    smlsl2 v15.2d, v2.4s, v11.4s
    smsubl x30, w11, w22, x2
    ldp w2, w11, [x3, #-40]
    add v13.4s, v5.4s, v13.4s
    smlsl v22.2d, v6.2s, v9.2s
    smsubl x21, w5, w22, x21
    smlsl2 v17.2d, v13.4s, v11.4s
    smsubl x5, w12, w7, x8
    stur q17, [x0, #-16]
    smsubl x6, w6, w22, x20
    ldp w8, w20, [x3, #-32]
    sub w20, w28, w20
    sub w28, w25, w8
    ldp w8, w25, [x3, #-136]
    ext v16.16b, v13.16b, v13.16b, #8
    stp x21, x15, [x0, #376]
    ldp w21, w15, [x3, #-16]
    sub w25, w25, w11
    sub w2, w8, w2
    ldp w8, w11, [x3, #-112]
    smlsl2 v26.2d, v2.4s, v9.4s
    smlsl v26.2d, v2.2s, v9.2s
    smsubl x10, w16, w13, x10
    smlsl v15.2d, v2.2s, v11.2s
    smlsl2 v21.2d, v6.4s, v11.4s
    sub w11, w11, w15
    smlsl2 v23.2d, v6.4s, v9.4s
    smsubl x15, w20, w13, x24
    sub w8, w8, w21
    ldp x21, x24, [x0, #320]
    smlsl2 v14.2d, v24.4s, v8.4s
    smsubl x10, w28, w9, x10
    add v17.4s, v3.4s, v8.4s
    smlsl v14.2d, v24.2s, v8.2s
    smlsl v21.2d, v12.2s, v11.2s
    smsubl x14, w28, w13, x14
    smlsl2 v10.2d, v12.4s, v11.4s
    ldp q8, q18, [x0, #-304]
    smsubl x14, w20, w9, x14
    smsubl x17, w12, w1, x17
    smlsl v23.2d, v12.2s, v9.2s
    smlsl v10.2d, v13.2s, v11.2s
    smsubl x10, w20, w7, x10
    smlsl2 v10.2d, v13.4s, v9.4s
    smsubl x6, w11, w13, x6
    str x6, [x0, #368]
    smlsl2 v14.2d, v16.4s, v11.4s
    smsubl x6, w8, w1, x10
    smlsl v14.2d, v16.2s, v11.2s
    smsubl x10, w8, w7, x14
    stp q10, q14, [x0, #-48]
    smsubl x6, w11, w25, x6
    smlsl2 v21.2d, v12.4s, v9.4s
    smsubl x14, w8, w9, x15
    smlsl2 v20.2d, v2.4s, v17.4s
    smlsl v21.2d, v13.2s, v9.2s
    smsubl x14, w11, w7, x14
    smlsl2 v22.2d, v6.4s, v17.4s
    smsubl x15, w12, w9, x21
    smsubl x21, w12, w13, x24
    smlsl2 v21.2d, v13.4s, v17.4s
    smlsl2 v23.2d, v12.4s, v17.4s
    smsubl x13, w8, w13, x30
    ldp x24, x30, [x0, #224]
    smlsl v23.2d, v13.2s, v17.2s
    ldp q10, q13, [x0, #-272]
    smsubl x15, w16, w7, x15
    smlsl v20.2d, v2.2s, v17.2s
    smlsl v31.2d, v6.2s, v17.2s
    smsubl x21, w16, w9, x21
    ldp q2, q29, [x0, #-240]
    smsubl x7, w28, w7, x21
    smlsl v22.2d, v12.2s, v17.2s
    smsubl x9, w11, w9, x13
    ldp w13, w21, [x3, #-120]
    stp x14, x9, [x0, #352]
    ldp w9, w14, [x3, #-72]
    smsubl x15, w28, w1, x15
    ldp q6, q28, [x0, #-336]
    smsubl x7, w20, w1, x7
    add v29.2d, v28.2d, v29.2d
    sub w9, w13, w9
    smsubl x5, w16, w1, x5
    add v2.2d, v6.2d, v2.2d
    sub w13, w21, w14
    ldp x14, x21, [x0, #272]
    add v19.2d, v22.2d, v2.2d
    smsubl x1, w11, w1, x10
    stp x6, x1, [x0, #336]
    ldp w10, w1, [x3, #-64]
    smlsl v2.2d, v0.2s, v4.2s
    smsubl x6, w8, w25, x7
    ldp q6, q14, [x0, #-368]
    add v6.2d, v6.2d, v10.2d
    add v10.2d, v14.2d, v13.2d
    smsubl x11, w11, w2, x6
    ldp w6, w7, [x3, #-112]
    add x14, x24, x14
    smlsl2 v2.2d, v0.4s, v3.4s
    smsubl x15, w20, w25, x15
    add x21, x30, x21
    ldp x24, x30, [x0, #288]
    smlsl2 v19.2d, v1.4s, v7.4s
    smsubl x8, w8, w2, x15
    add x8, x8, x14
    ext v13.16b, v0.16b, v0.16b, #8
    add x11, x11, x21
    smsubl x15, w16, w25, x17
    smlsl v2.2d, v1.2s, v3.2s
    smlsl v19.2d, v5.2s, v7.2s
    add v14.2d, v20.2d, v10.2d
    smsubl x17, w12, w25, x30
    str x11, [x0, #328]
    sub w1, w7, w1
    ldp x7, x11, [x0, #192]
    smsubl x17, w16, w2, x17
    sub w6, w6, w10
    ldp x30, x10, [x0, #240]
    add v31.2d, v31.2d, v6.2d
    smlsl2 v31.2d, v0.4s, v7.4s
    smsubl x5, w28, w25, x5
    sub w23, w25, w23
    sub w22, w2, w22
    ext v20.16b, v1.16b, v1.16b, #8
    smlsl2 v14.2d, v20.4s, v7.4s
    smsubl x5, w20, w2, x5
    ldp x20, x25, [x0, #208]
    add x7, x7, x30
    smsubl x24, w12, w2, x24
    add x10, x11, x10
    smlsl2 v10.2d, v13.4s, v3.4s
    smsubl x2, w28, w2, x15
    ldp w11, w28, [x3, #-128]
    smlsl v6.2d, v0.2s, v3.2s
    add x15, x17, x10
    ldp w17, w30, [x3, #-80]
    sub w4, w12, w4
    add x12, x24, x7
    sub w19, w16, w19
    smlsl v10.2d, v13.2s, v3.2s
    stp q6, q10, [x0, #-272]
    smlsl v14.2d, v20.2s, v7.2s
    smlsl v31.2d, v1.2s, v7.2s
    smlsl2 v31.2d, v1.4s, v4.4s
    add x16, x20, x26
    add x27, x25, x27
    ext v6.16b, v5.16b, v5.16b, #8
    smsubl x7, w4, w22, x7
    smlsl2 v14.2d, v6.4s, v4.4s
    smsubl x24, w4, w23, x10
    ldp w10, w20, [x3, #-56]
    ldp w25, w26, [x3, #-104]
    smsubl x24, w19, w22, x24
    stp x7, x24, [x0, #240]
    add x2, x2, x16
    ext v10.16b, v12.16b, v12.16b, #8
    add x24, x5, x27
    smlsl2 v26.2d, v10.4s, v17.4s
    smlsl v26.2d, v10.2s, v17.2s
    smsubl x5, w4, w9, x16
    sub w7, w28, w30
    add v26.2d, v26.2d, v29.2d
    smsubl x5, w19, w23, x5
    sub w11, w11, w17
    smlsl2 v29.2d, v13.4s, v4.4s
    smlsl v29.2d, v13.2s, v4.2s
    smsubl x27, w4, w13, x27
    smlsl2 v29.2d, v20.4s, v3.4s
    sub w10, w25, w10
    smlsl v14.2d, v6.2s, v4.2s
    smsubl x27, w19, w9, x27
    smsubl x28, w11, w22, x5
    smlsl v31.2d, v5.2s, v4.2s
    sub w5, w26, w20
    smsubl x27, w11, w23, x27
    smlsl2 v31.2d, v5.4s, v3.4s
    stp q31, q14, [x0, #-176]
    smsubl x27, w7, w22, x27
    smlsl2 v26.2d, v6.4s, v7.4s
    smlsl2 v19.2d, v5.4s, v4.4s
    smsubl x14, w4, w10, x14
    smlsl2 v30.2d, v10.4s, v11.4s
    smsubl x4, w4, w5, x21
    smlsl v30.2d, v10.2s, v11.2s
    smlsl2 v30.2d, v16.4s, v9.4s
    smsubl x14, w19, w13, x14
    smsubl x4, w19, w10, x4
    smlsl v30.2d, v16.2s, v9.2s
    stp q21, q30, [x0, #-80]
    smsubl x15, w11, w5, x15
    smsubl x12, w19, w5, x12
    smlsl v26.2d, v6.2s, v7.2s
    smsubl x16, w11, w9, x14
    stp q19, q26, [x0, #-144]
    smlsl2 v15.2d, v10.4s, v9.4s
    smsubl x4, w11, w13, x4
    smlsl v15.2d, v10.2s, v9.2s
    smsubl x11, w11, w10, x12
    smlsl2 v15.2d, v16.4s, v17.4s
    smsubl x12, w7, w23, x16
    stp x28, x27, [x0, #256]
    smsubl x11, w7, w13, x11
    smlsl v29.2d, v20.2s, v3.2s
    stp q25, q27, [x0, #-208]
    smsubl x4, w7, w9, x4
    ldp q9, q21, [x0, #-208]
    smsubl x16, w7, w5, x2
    add v8.2d, v8.2d, v9.2d
    smsubl x28, w6, w22, x12
    add v27.2d, v23.2d, v8.2d
    smlsl v8.2d, v0.2s, v7.2s
    smsubl x15, w7, w10, x15
    smsubl x19, w6, w23, x4
    smlsl2 v8.2d, v0.4s, v4.4s
    smlsl v8.2d, v1.2s, v4.2s
    smsubl x2, w6, w9, x11
    smlsl2 v8.2d, v1.4s, v3.4s
    smsubl x15, w6, w13, x15
    smsubl x4, w6, w5, x24
    smlsl2 v27.2d, v5.4s, v7.4s
    stp q2, q29, [x0, #-240]
    smsubl x7, w1, w22, x19
    stp x28, x7, [x0, #272]
    add v21.2d, v18.2d, v21.2d
    smlsl v15.2d, v16.2s, v17.2s
    add v0.2d, v15.2d, v21.2d
    smsubl x19, w1, w5, x8
    str x19, [x0, #320]
    smsubl x21, w1, w23, x2
    stp q27, q0, [x0, #-112]
    smlsl2 v21.2d, v13.4s, v7.4s
    smlsl v21.2d, v13.2s, v7.2s
    smsubl x15, w1, w9, x15
    stp x21, x15, [x0, #288]
    smsubl x16, w6, w10, x16
    smlsl2 v21.2d, v20.4s, v4.4s
    smlsl v21.2d, v20.2s, v4.2s
    smsubl x17, w1, w10, x4
    smlsl2 v21.2d, v6.4s, v3.4s
    smlsl v21.2d, v6.2s, v3.2s
    smsubl x16, w1, w13, x16
    stp x16, x17, [x0, #304]
    smlsl v8.2d, v5.2s, v3.2s
    stp q8, q21, [x0, #-208]
    add x0, x0, #848
    add x3, x3, #288
    sub x16, x3, x0
    cmp x16, #496
    b.ne .Lm4_tile_loop
    add x0, sp, #3, lsl #12
    add x0, x0, #2976
    mov x1, sp
    add x4, x1, #560
    add x5, x4, #1696
    add x6, x5, #1696
    add x7, x6, #1696
    add x8, x7, #1696
    add x9, x8, #1696
    add x10, x9, #1696
    add x11, x10, #1696
    add x12, x11, #1696
    add x13, x0, #864
    add x14, x0, #2304
    mov x3, #2
.Lgrid_project_pair_loop:
    ldp q0, q1, [x4, #-560]
    ldp q2, q3, [x4, #-272]
    ldp q4, q5, [x4, #288]
    add v2.2d, v2.2d, v4.2d
    add v3.2d, v3.2d, v5.2d
    ldp q4, q5, [x4, #576]
    add v6.2d, v0.2d, v2.2d
    add v7.2d, v1.2d, v3.2d
    ldp q8, q9, [x5, #-560]
    sub v6.2d, v6.2d, v8.2d
    sub v7.2d, v7.2d, v9.2d
    add v2.2d, v4.2d, v2.2d
    add v3.2d, v5.2d, v3.2d
    ldp q8, q9, [x5, #-272]
    sub v2.2d, v2.2d, v8.2d
    sub v3.2d, v3.2d, v9.2d
    stp q6, q7, [x13, #-576]
    ldp q8, q9, [x5, #288]
    ldp q10, q11, [x5, #576]
    ldp q12, q13, [x6, #-560]
    add v10.2d, v10.2d, v12.2d
    add v11.2d, v11.2d, v13.2d
    ldp q12, q13, [x6, #-272]
    add v14.2d, v8.2d, v10.2d
    add v15.2d, v9.2d, v11.2d
    ldp q16, q17, [x6, #288]
    sub v14.2d, v14.2d, v16.2d
    sub v15.2d, v15.2d, v17.2d
    add v10.2d, v12.2d, v10.2d
    add v11.2d, v13.2d, v11.2d
    ldp q16, q17, [x6, #576]
    sub v10.2d, v10.2d, v16.2d
    sub v11.2d, v11.2d, v17.2d
    add v2.2d, v2.2d, v8.2d
    add v3.2d, v3.2d, v9.2d
    add v4.2d, v4.2d, v14.2d
    add v5.2d, v5.2d, v15.2d
    add v0.2d, v2.2d, v0.2d
    add v1.2d, v3.2d, v1.2d
    add v6.2d, v4.2d, v6.2d
    add v7.2d, v5.2d, v7.2d
    ldp q8, q9, [x7, #-560]
    ldp q14, q15, [x7, #-272]
    ldp q16, q17, [x7, #288]
    add v14.2d, v14.2d, v16.2d
    add v15.2d, v15.2d, v17.2d
    ldp q16, q17, [x7, #576]
    add v18.2d, v8.2d, v14.2d
    add v19.2d, v9.2d, v15.2d
    ldp q20, q21, [x8, #-560]
    sub v18.2d, v18.2d, v20.2d
    sub v19.2d, v19.2d, v21.2d
    add v14.2d, v16.2d, v14.2d
    add v15.2d, v17.2d, v15.2d
    ldp q20, q21, [x8, #-272]
    sub v14.2d, v14.2d, v20.2d
    sub v15.2d, v15.2d, v21.2d
    stp q14, q15, [x14, #576]
    add v8.2d, v10.2d, v8.2d
    add v9.2d, v11.2d, v9.2d
    add v10.2d, v12.2d, v18.2d
    add v11.2d, v13.2d, v19.2d
    add v12.2d, v8.2d, v14.2d
    add v13.2d, v9.2d, v15.2d
    add v14.2d, v10.2d, v16.2d
    add v15.2d, v11.2d, v17.2d
    add v8.2d, v0.2d, v8.2d
    add v9.2d, v1.2d, v9.2d
    add v10.2d, v6.2d, v10.2d
    add v11.2d, v7.2d, v11.2d
    add v2.2d, v12.2d, v2.2d
    add v3.2d, v13.2d, v3.2d
    add v4.2d, v14.2d, v4.2d
    add v5.2d, v15.2d, v5.2d
    ldp q16, q17, [x8, #288]
    ldp q18, q19, [x8, #576]
    ldp q20, q21, [x9, #-560]
    add v18.2d, v18.2d, v20.2d
    add v19.2d, v19.2d, v21.2d
    ldp q20, q21, [x9, #-272]
    add v22.2d, v16.2d, v18.2d
    add v23.2d, v17.2d, v19.2d
    ldp q24, q25, [x9, #288]
    sub v22.2d, v22.2d, v24.2d
    sub v23.2d, v23.2d, v25.2d
    add v18.2d, v20.2d, v18.2d
    add v19.2d, v21.2d, v19.2d
    ldp q24, q25, [x9, #576]
    sub v18.2d, v18.2d, v24.2d
    sub v19.2d, v19.2d, v25.2d
    sub v0.2d, v0.2d, v16.2d
    sub v1.2d, v1.2d, v17.2d
    stp q0, q1, [x13, #-288]
    sub v0.2d, v8.2d, v18.2d
    sub v1.2d, v9.2d, v19.2d
    sub v6.2d, v6.2d, v22.2d
    sub v7.2d, v7.2d, v23.2d
    stp q6, q7, [x13, #0]
    sub v6.2d, v10.2d, v20.2d
    sub v7.2d, v11.2d, v21.2d
    ldp q8, q9, [x10, #-560]
    ldp q10, q11, [x10, #-272]
    ldp q16, q17, [x10, #288]
    add v10.2d, v10.2d, v16.2d
    add v11.2d, v11.2d, v17.2d
    ldp q16, q17, [x10, #576]
    add v18.2d, v8.2d, v10.2d
    add v19.2d, v9.2d, v11.2d
    ldp q20, q21, [x11, #-560]
    sub v18.2d, v18.2d, v20.2d
    sub v19.2d, v19.2d, v21.2d
    add v10.2d, v16.2d, v10.2d
    add v11.2d, v17.2d, v11.2d
    ldp q20, q21, [x11, #-272]
    sub v10.2d, v10.2d, v20.2d
    sub v11.2d, v11.2d, v21.2d
    sub v10.2d, v12.2d, v10.2d
    sub v11.2d, v13.2d, v11.2d
    stp q10, q11, [x14, #0]
    sub v2.2d, v2.2d, v8.2d
    sub v3.2d, v3.2d, v9.2d
    sub v8.2d, v14.2d, v16.2d
    sub v9.2d, v15.2d, v17.2d
    stp q8, q9, [x14, #288]
    sub v4.2d, v4.2d, v18.2d
    sub v5.2d, v5.2d, v19.2d
    ldp q8, q9, [x11, #288]
    ldp q10, q11, [x11, #576]
    ldp q12, q13, [x12, #-560]
    add v10.2d, v10.2d, v12.2d
    add v11.2d, v11.2d, v13.2d
    ldp q12, q13, [x12, #-272]
    add v14.2d, v8.2d, v10.2d
    add v15.2d, v9.2d, v11.2d
    ldp q16, q17, [x12, #288]
    sub v14.2d, v14.2d, v16.2d
    sub v15.2d, v15.2d, v17.2d
    add v10.2d, v12.2d, v10.2d
    add v11.2d, v13.2d, v11.2d
    ldp q16, q17, [x12, #576]
    sub v10.2d, v10.2d, v16.2d
    sub v11.2d, v11.2d, v17.2d
    sub v0.2d, v0.2d, v8.2d
    sub v1.2d, v1.2d, v9.2d
    stp q0, q1, [x13, #288]
    sub v0.2d, v2.2d, v10.2d
    sub v1.2d, v3.2d, v11.2d
    stp q0, q1, [x14, #-576]
    sub v0.2d, v6.2d, v14.2d
    sub v1.2d, v7.2d, v15.2d
    stp q0, q1, [x13, #576]
    sub v0.2d, v4.2d, v12.2d
    sub v1.2d, v5.2d, v13.2d
    stp q0, q1, [x14, #-288]
    ldp q0, q1, [x4, #-528]
    ldp q2, q3, [x4, #-240]
    ldp q4, q5, [x4, #320]
    add v2.2d, v2.2d, v4.2d
    add v3.2d, v3.2d, v5.2d
    ldp q4, q5, [x4, #608]
    add v6.2d, v0.2d, v2.2d
    add v7.2d, v1.2d, v3.2d
    ldp q8, q9, [x5, #-528]
    sub v6.2d, v6.2d, v8.2d
    sub v7.2d, v7.2d, v9.2d
    add v2.2d, v4.2d, v2.2d
    add v3.2d, v5.2d, v3.2d
    ldp q8, q9, [x5, #-240]
    sub v2.2d, v2.2d, v8.2d
    sub v3.2d, v3.2d, v9.2d
    stp q6, q7, [x13, #-544]
    ldp q8, q9, [x5, #320]
    ldp q10, q11, [x5, #608]
    ldp q12, q13, [x6, #-528]
    add v10.2d, v10.2d, v12.2d
    add v11.2d, v11.2d, v13.2d
    ldp q12, q13, [x6, #-240]
    add v14.2d, v8.2d, v10.2d
    add v15.2d, v9.2d, v11.2d
    ldp q16, q17, [x6, #320]
    sub v14.2d, v14.2d, v16.2d
    sub v15.2d, v15.2d, v17.2d
    add v10.2d, v12.2d, v10.2d
    add v11.2d, v13.2d, v11.2d
    ldp q16, q17, [x6, #608]
    sub v10.2d, v10.2d, v16.2d
    sub v11.2d, v11.2d, v17.2d
    add v2.2d, v2.2d, v8.2d
    add v3.2d, v3.2d, v9.2d
    add v4.2d, v4.2d, v14.2d
    add v5.2d, v5.2d, v15.2d
    add v0.2d, v2.2d, v0.2d
    add v1.2d, v3.2d, v1.2d
    add v6.2d, v4.2d, v6.2d
    add v7.2d, v5.2d, v7.2d
    ldp q8, q9, [x7, #-528]
    ldp q14, q15, [x7, #-240]
    ldp q16, q17, [x7, #320]
    add v14.2d, v14.2d, v16.2d
    add v15.2d, v15.2d, v17.2d
    ldp q16, q17, [x7, #608]
    add v18.2d, v8.2d, v14.2d
    add v19.2d, v9.2d, v15.2d
    ldp q20, q21, [x8, #-528]
    sub v18.2d, v18.2d, v20.2d
    sub v19.2d, v19.2d, v21.2d
    add v14.2d, v16.2d, v14.2d
    add v15.2d, v17.2d, v15.2d
    ldp q20, q21, [x8, #-240]
    sub v14.2d, v14.2d, v20.2d
    sub v15.2d, v15.2d, v21.2d
    stp q14, q15, [x14, #608]
    add v8.2d, v10.2d, v8.2d
    add v9.2d, v11.2d, v9.2d
    add v10.2d, v12.2d, v18.2d
    add v11.2d, v13.2d, v19.2d
    add v12.2d, v8.2d, v14.2d
    add v13.2d, v9.2d, v15.2d
    add v14.2d, v10.2d, v16.2d
    add v15.2d, v11.2d, v17.2d
    add v8.2d, v0.2d, v8.2d
    add v9.2d, v1.2d, v9.2d
    add v10.2d, v6.2d, v10.2d
    add v11.2d, v7.2d, v11.2d
    add v2.2d, v12.2d, v2.2d
    add v3.2d, v13.2d, v3.2d
    add v4.2d, v14.2d, v4.2d
    add v5.2d, v15.2d, v5.2d
    ldp q16, q17, [x8, #320]
    ldp q18, q19, [x8, #608]
    ldp q20, q21, [x9, #-528]
    add v18.2d, v18.2d, v20.2d
    add v19.2d, v19.2d, v21.2d
    ldp q20, q21, [x9, #-240]
    add v22.2d, v16.2d, v18.2d
    add v23.2d, v17.2d, v19.2d
    ldp q24, q25, [x9, #320]
    sub v22.2d, v22.2d, v24.2d
    sub v23.2d, v23.2d, v25.2d
    add v18.2d, v20.2d, v18.2d
    add v19.2d, v21.2d, v19.2d
    ldp q24, q25, [x9, #608]
    sub v18.2d, v18.2d, v24.2d
    sub v19.2d, v19.2d, v25.2d
    sub v0.2d, v0.2d, v16.2d
    sub v1.2d, v1.2d, v17.2d
    stp q0, q1, [x13, #-256]
    sub v0.2d, v8.2d, v18.2d
    sub v1.2d, v9.2d, v19.2d
    sub v6.2d, v6.2d, v22.2d
    sub v7.2d, v7.2d, v23.2d
    stp q6, q7, [x13, #32]
    sub v6.2d, v10.2d, v20.2d
    sub v7.2d, v11.2d, v21.2d
    ldp q8, q9, [x10, #-528]
    ldp q10, q11, [x10, #-240]
    ldp q16, q17, [x10, #320]
    add v10.2d, v10.2d, v16.2d
    add v11.2d, v11.2d, v17.2d
    ldp q16, q17, [x10, #608]
    add v18.2d, v8.2d, v10.2d
    add v19.2d, v9.2d, v11.2d
    ldp q20, q21, [x11, #-528]
    sub v18.2d, v18.2d, v20.2d
    sub v19.2d, v19.2d, v21.2d
    add v10.2d, v16.2d, v10.2d
    add v11.2d, v17.2d, v11.2d
    ldp q20, q21, [x11, #-240]
    sub v10.2d, v10.2d, v20.2d
    sub v11.2d, v11.2d, v21.2d
    sub v10.2d, v12.2d, v10.2d
    sub v11.2d, v13.2d, v11.2d
    stp q10, q11, [x14, #32]
    sub v2.2d, v2.2d, v8.2d
    sub v3.2d, v3.2d, v9.2d
    sub v8.2d, v14.2d, v16.2d
    sub v9.2d, v15.2d, v17.2d
    stp q8, q9, [x14, #320]
    sub v4.2d, v4.2d, v18.2d
    sub v5.2d, v5.2d, v19.2d
    ldp q8, q9, [x11, #320]
    ldp q10, q11, [x11, #608]
    ldp q12, q13, [x12, #-528]
    add v10.2d, v10.2d, v12.2d
    add v11.2d, v11.2d, v13.2d
    ldp q12, q13, [x12, #-240]
    add v14.2d, v8.2d, v10.2d
    add v15.2d, v9.2d, v11.2d
    ldp q16, q17, [x12, #320]
    sub v14.2d, v14.2d, v16.2d
    sub v15.2d, v15.2d, v17.2d
    add v10.2d, v12.2d, v10.2d
    add v11.2d, v13.2d, v11.2d
    ldp q16, q17, [x12, #608]
    sub v10.2d, v10.2d, v16.2d
    sub v11.2d, v11.2d, v17.2d
    sub v0.2d, v0.2d, v8.2d
    sub v1.2d, v1.2d, v9.2d
    stp q0, q1, [x13, #320]
    sub v0.2d, v2.2d, v10.2d
    sub v1.2d, v3.2d, v11.2d
    stp q0, q1, [x14, #-544]
    sub v0.2d, v6.2d, v14.2d
    sub v1.2d, v7.2d, v15.2d
    stp q0, q1, [x13, #608]
    sub v0.2d, v4.2d, v12.2d
    sub v1.2d, v5.2d, v13.2d
    stp q0, q1, [x14, #-256]
    ldp q0, q1, [x4, #-496]
    ldp q2, q3, [x4, #-208]
    ldp q4, q5, [x4, #352]
    add v2.2d, v2.2d, v4.2d
    add v3.2d, v3.2d, v5.2d
    ldp q4, q5, [x4, #640]
    add v6.2d, v0.2d, v2.2d
    add v7.2d, v1.2d, v3.2d
    ldp q8, q9, [x5, #-496]
    sub v6.2d, v6.2d, v8.2d
    sub v7.2d, v7.2d, v9.2d
    add v2.2d, v4.2d, v2.2d
    add v3.2d, v5.2d, v3.2d
    ldp q8, q9, [x5, #-208]
    sub v2.2d, v2.2d, v8.2d
    sub v3.2d, v3.2d, v9.2d
    stp q6, q7, [x13, #-512]
    ldp q8, q9, [x5, #352]
    ldp q10, q11, [x5, #640]
    ldp q12, q13, [x6, #-496]
    add v10.2d, v10.2d, v12.2d
    add v11.2d, v11.2d, v13.2d
    ldp q12, q13, [x6, #-208]
    add v14.2d, v8.2d, v10.2d
    add v15.2d, v9.2d, v11.2d
    ldp q16, q17, [x6, #352]
    sub v14.2d, v14.2d, v16.2d
    sub v15.2d, v15.2d, v17.2d
    add v10.2d, v12.2d, v10.2d
    add v11.2d, v13.2d, v11.2d
    ldp q16, q17, [x6, #640]
    sub v10.2d, v10.2d, v16.2d
    sub v11.2d, v11.2d, v17.2d
    add v2.2d, v2.2d, v8.2d
    add v3.2d, v3.2d, v9.2d
    add v4.2d, v4.2d, v14.2d
    add v5.2d, v5.2d, v15.2d
    add v0.2d, v2.2d, v0.2d
    add v1.2d, v3.2d, v1.2d
    add v6.2d, v4.2d, v6.2d
    add v7.2d, v5.2d, v7.2d
    ldp q8, q9, [x7, #-496]
    ldp q14, q15, [x7, #-208]
    ldp q16, q17, [x7, #352]
    add v14.2d, v14.2d, v16.2d
    add v15.2d, v15.2d, v17.2d
    ldp q16, q17, [x7, #640]
    add v18.2d, v8.2d, v14.2d
    add v19.2d, v9.2d, v15.2d
    ldp q20, q21, [x8, #-496]
    sub v18.2d, v18.2d, v20.2d
    sub v19.2d, v19.2d, v21.2d
    add v14.2d, v16.2d, v14.2d
    add v15.2d, v17.2d, v15.2d
    ldp q20, q21, [x8, #-208]
    sub v14.2d, v14.2d, v20.2d
    sub v15.2d, v15.2d, v21.2d
    stp q14, q15, [x14, #640]
    add v8.2d, v10.2d, v8.2d
    add v9.2d, v11.2d, v9.2d
    add v10.2d, v12.2d, v18.2d
    add v11.2d, v13.2d, v19.2d
    add v12.2d, v8.2d, v14.2d
    add v13.2d, v9.2d, v15.2d
    add v14.2d, v10.2d, v16.2d
    add v15.2d, v11.2d, v17.2d
    add v8.2d, v0.2d, v8.2d
    add v9.2d, v1.2d, v9.2d
    add v10.2d, v6.2d, v10.2d
    add v11.2d, v7.2d, v11.2d
    add v2.2d, v12.2d, v2.2d
    add v3.2d, v13.2d, v3.2d
    add v4.2d, v14.2d, v4.2d
    add v5.2d, v15.2d, v5.2d
    ldp q16, q17, [x8, #352]
    ldp q18, q19, [x8, #640]
    ldp q20, q21, [x9, #-496]
    add v18.2d, v18.2d, v20.2d
    add v19.2d, v19.2d, v21.2d
    ldp q20, q21, [x9, #-208]
    add v22.2d, v16.2d, v18.2d
    add v23.2d, v17.2d, v19.2d
    ldp q24, q25, [x9, #352]
    sub v22.2d, v22.2d, v24.2d
    sub v23.2d, v23.2d, v25.2d
    add v18.2d, v20.2d, v18.2d
    add v19.2d, v21.2d, v19.2d
    ldp q24, q25, [x9, #640]
    sub v18.2d, v18.2d, v24.2d
    sub v19.2d, v19.2d, v25.2d
    sub v0.2d, v0.2d, v16.2d
    sub v1.2d, v1.2d, v17.2d
    stp q0, q1, [x13, #-224]
    sub v0.2d, v8.2d, v18.2d
    sub v1.2d, v9.2d, v19.2d
    sub v6.2d, v6.2d, v22.2d
    sub v7.2d, v7.2d, v23.2d
    stp q6, q7, [x13, #64]
    sub v6.2d, v10.2d, v20.2d
    sub v7.2d, v11.2d, v21.2d
    ldp q8, q9, [x10, #-496]
    ldp q10, q11, [x10, #-208]
    ldp q16, q17, [x10, #352]
    add v10.2d, v10.2d, v16.2d
    add v11.2d, v11.2d, v17.2d
    ldp q16, q17, [x10, #640]
    add v18.2d, v8.2d, v10.2d
    add v19.2d, v9.2d, v11.2d
    ldp q20, q21, [x11, #-496]
    sub v18.2d, v18.2d, v20.2d
    sub v19.2d, v19.2d, v21.2d
    add v10.2d, v16.2d, v10.2d
    add v11.2d, v17.2d, v11.2d
    ldp q20, q21, [x11, #-208]
    sub v10.2d, v10.2d, v20.2d
    sub v11.2d, v11.2d, v21.2d
    sub v10.2d, v12.2d, v10.2d
    sub v11.2d, v13.2d, v11.2d
    stp q10, q11, [x14, #64]
    sub v2.2d, v2.2d, v8.2d
    sub v3.2d, v3.2d, v9.2d
    sub v8.2d, v14.2d, v16.2d
    sub v9.2d, v15.2d, v17.2d
    stp q8, q9, [x14, #352]
    sub v4.2d, v4.2d, v18.2d
    sub v5.2d, v5.2d, v19.2d
    ldp q8, q9, [x11, #352]
    ldp q10, q11, [x11, #640]
    ldp q12, q13, [x12, #-496]
    add v10.2d, v10.2d, v12.2d
    add v11.2d, v11.2d, v13.2d
    ldp q12, q13, [x12, #-208]
    add v14.2d, v8.2d, v10.2d
    add v15.2d, v9.2d, v11.2d
    ldp q16, q17, [x12, #352]
    sub v14.2d, v14.2d, v16.2d
    sub v15.2d, v15.2d, v17.2d
    add v10.2d, v12.2d, v10.2d
    add v11.2d, v13.2d, v11.2d
    ldp q16, q17, [x12, #640]
    sub v10.2d, v10.2d, v16.2d
    sub v11.2d, v11.2d, v17.2d
    sub v0.2d, v0.2d, v8.2d
    sub v1.2d, v1.2d, v9.2d
    stp q0, q1, [x13, #352]
    sub v0.2d, v2.2d, v10.2d
    sub v1.2d, v3.2d, v11.2d
    stp q0, q1, [x14, #-512]
    sub v0.2d, v6.2d, v14.2d
    sub v1.2d, v7.2d, v15.2d
    stp q0, q1, [x13, #640]
    sub v0.2d, v4.2d, v12.2d
    sub v1.2d, v5.2d, v13.2d
    stp q0, q1, [x14, #-224]
    ldp q0, q1, [x4, #-464]
    ldp q2, q3, [x4, #-176]
    ldp q4, q5, [x4, #384]
    add v2.2d, v2.2d, v4.2d
    add v3.2d, v3.2d, v5.2d
    ldp q4, q5, [x4, #672]
    add v6.2d, v0.2d, v2.2d
    add v7.2d, v1.2d, v3.2d
    ldp q8, q9, [x5, #-464]
    sub v6.2d, v6.2d, v8.2d
    sub v7.2d, v7.2d, v9.2d
    add v2.2d, v4.2d, v2.2d
    add v3.2d, v5.2d, v3.2d
    ldp q8, q9, [x5, #-176]
    sub v2.2d, v2.2d, v8.2d
    sub v3.2d, v3.2d, v9.2d
    stp q6, q7, [x13, #-480]
    ldp q8, q9, [x5, #384]
    ldp q10, q11, [x5, #672]
    ldp q12, q13, [x6, #-464]
    add v10.2d, v10.2d, v12.2d
    add v11.2d, v11.2d, v13.2d
    ldp q12, q13, [x6, #-176]
    add v14.2d, v8.2d, v10.2d
    add v15.2d, v9.2d, v11.2d
    ldp q16, q17, [x6, #384]
    sub v14.2d, v14.2d, v16.2d
    sub v15.2d, v15.2d, v17.2d
    add v10.2d, v12.2d, v10.2d
    add v11.2d, v13.2d, v11.2d
    ldp q16, q17, [x6, #672]
    sub v10.2d, v10.2d, v16.2d
    sub v11.2d, v11.2d, v17.2d
    add v2.2d, v2.2d, v8.2d
    add v3.2d, v3.2d, v9.2d
    add v4.2d, v4.2d, v14.2d
    add v5.2d, v5.2d, v15.2d
    add v0.2d, v2.2d, v0.2d
    add v1.2d, v3.2d, v1.2d
    add v6.2d, v4.2d, v6.2d
    add v7.2d, v5.2d, v7.2d
    ldp q8, q9, [x7, #-464]
    ldp q14, q15, [x7, #-176]
    ldp q16, q17, [x7, #384]
    add v14.2d, v14.2d, v16.2d
    add v15.2d, v15.2d, v17.2d
    ldp q16, q17, [x7, #672]
    add v18.2d, v8.2d, v14.2d
    add v19.2d, v9.2d, v15.2d
    ldp q20, q21, [x8, #-464]
    sub v18.2d, v18.2d, v20.2d
    sub v19.2d, v19.2d, v21.2d
    add v14.2d, v16.2d, v14.2d
    add v15.2d, v17.2d, v15.2d
    ldp q20, q21, [x8, #-176]
    sub v14.2d, v14.2d, v20.2d
    sub v15.2d, v15.2d, v21.2d
    stp q14, q15, [x14, #672]
    add v8.2d, v10.2d, v8.2d
    add v9.2d, v11.2d, v9.2d
    add v10.2d, v12.2d, v18.2d
    add v11.2d, v13.2d, v19.2d
    add v12.2d, v8.2d, v14.2d
    add v13.2d, v9.2d, v15.2d
    add v14.2d, v10.2d, v16.2d
    add v15.2d, v11.2d, v17.2d
    add v8.2d, v0.2d, v8.2d
    add v9.2d, v1.2d, v9.2d
    add v10.2d, v6.2d, v10.2d
    add v11.2d, v7.2d, v11.2d
    add v2.2d, v12.2d, v2.2d
    add v3.2d, v13.2d, v3.2d
    add v4.2d, v14.2d, v4.2d
    add v5.2d, v15.2d, v5.2d
    ldp q16, q17, [x8, #384]
    ldp q18, q19, [x8, #672]
    ldp q20, q21, [x9, #-464]
    add v18.2d, v18.2d, v20.2d
    add v19.2d, v19.2d, v21.2d
    ldp q20, q21, [x9, #-176]
    add v22.2d, v16.2d, v18.2d
    add v23.2d, v17.2d, v19.2d
    ldp q24, q25, [x9, #384]
    sub v22.2d, v22.2d, v24.2d
    sub v23.2d, v23.2d, v25.2d
    add v18.2d, v20.2d, v18.2d
    add v19.2d, v21.2d, v19.2d
    ldp q24, q25, [x9, #672]
    sub v18.2d, v18.2d, v24.2d
    sub v19.2d, v19.2d, v25.2d
    sub v0.2d, v0.2d, v16.2d
    sub v1.2d, v1.2d, v17.2d
    stp q0, q1, [x13, #-192]
    sub v0.2d, v8.2d, v18.2d
    sub v1.2d, v9.2d, v19.2d
    sub v6.2d, v6.2d, v22.2d
    sub v7.2d, v7.2d, v23.2d
    stp q6, q7, [x13, #96]
    sub v6.2d, v10.2d, v20.2d
    sub v7.2d, v11.2d, v21.2d
    ldp q8, q9, [x10, #-464]
    ldp q10, q11, [x10, #-176]
    ldp q16, q17, [x10, #384]
    add v10.2d, v10.2d, v16.2d
    add v11.2d, v11.2d, v17.2d
    ldp q16, q17, [x10, #672]
    add v18.2d, v8.2d, v10.2d
    add v19.2d, v9.2d, v11.2d
    ldp q20, q21, [x11, #-464]
    sub v18.2d, v18.2d, v20.2d
    sub v19.2d, v19.2d, v21.2d
    add v10.2d, v16.2d, v10.2d
    add v11.2d, v17.2d, v11.2d
    ldp q20, q21, [x11, #-176]
    sub v10.2d, v10.2d, v20.2d
    sub v11.2d, v11.2d, v21.2d
    sub v10.2d, v12.2d, v10.2d
    sub v11.2d, v13.2d, v11.2d
    stp q10, q11, [x14, #96]
    sub v2.2d, v2.2d, v8.2d
    sub v3.2d, v3.2d, v9.2d
    sub v8.2d, v14.2d, v16.2d
    sub v9.2d, v15.2d, v17.2d
    stp q8, q9, [x14, #384]
    sub v4.2d, v4.2d, v18.2d
    sub v5.2d, v5.2d, v19.2d
    ldp q8, q9, [x11, #384]
    ldp q10, q11, [x11, #672]
    ldp q12, q13, [x12, #-464]
    add v10.2d, v10.2d, v12.2d
    add v11.2d, v11.2d, v13.2d
    ldp q12, q13, [x12, #-176]
    add v14.2d, v8.2d, v10.2d
    add v15.2d, v9.2d, v11.2d
    ldp q16, q17, [x12, #384]
    sub v14.2d, v14.2d, v16.2d
    sub v15.2d, v15.2d, v17.2d
    add v10.2d, v12.2d, v10.2d
    add v11.2d, v13.2d, v11.2d
    ldp q16, q17, [x12, #672]
    sub v10.2d, v10.2d, v16.2d
    sub v11.2d, v11.2d, v17.2d
    sub v0.2d, v0.2d, v8.2d
    sub v1.2d, v1.2d, v9.2d
    stp q0, q1, [x13, #384]
    sub v0.2d, v2.2d, v10.2d
    sub v1.2d, v3.2d, v11.2d
    stp q0, q1, [x14, #-480]
    sub v0.2d, v6.2d, v14.2d
    sub v1.2d, v7.2d, v15.2d
    stp q0, q1, [x13, #672]
    sub v0.2d, v4.2d, v12.2d
    sub v1.2d, v5.2d, v13.2d
    stp q0, q1, [x14, #-192]
    add x4, x4, #128
    add x5, x5, #128
    add x6, x6, #128
    add x7, x7, #128
    add x8, x8, #128
    add x9, x9, #128
    add x10, x10, #128
    add x11, x11, #128
    add x12, x12, #128
    add x13, x13, #128
    add x14, x14, #128
    sub x3, x3, #1
    cbnz x3, .Lgrid_project_pair_loop
    ldr q0, [x1, #256]
    ldr q1, [x1, #544]
    ldr q2, [x1, #1104]
    add v1.2d, v1.2d, v2.2d
    ldr q2, [x1, #1392]
    add v3.2d, v0.2d, v1.2d
    ldr q4, [x1, #1952]
    sub v3.2d, v3.2d, v4.2d
    add v1.2d, v2.2d, v1.2d
    ldr q4, [x1, #2240]
    sub v1.2d, v1.2d, v4.2d
    str q3, [x0, #544]
    ldr q4, [x1, #2800]
    ldr q5, [x1, #3088]
    ldr q6, [x1, #3648]
    add v5.2d, v5.2d, v6.2d
    ldr q6, [x1, #3936]
    add v7.2d, v4.2d, v5.2d
    ldr q8, [x1, #4496]
    sub v7.2d, v7.2d, v8.2d
    add v5.2d, v6.2d, v5.2d
    ldr q8, [x1, #4784]
    sub v5.2d, v5.2d, v8.2d
    add v1.2d, v1.2d, v4.2d
    add v2.2d, v2.2d, v7.2d
    add v0.2d, v1.2d, v0.2d
    add v3.2d, v2.2d, v3.2d
    ldr q4, [x1, #5344]
    ldr q7, [x1, #5632]
    ldr q8, [x1, #6192]
    add v7.2d, v7.2d, v8.2d
    ldr q8, [x1, #6480]
    add v9.2d, v4.2d, v7.2d
    ldr q10, [x1, #7040]
    sub v9.2d, v9.2d, v10.2d
    add v7.2d, v8.2d, v7.2d
    ldr q10, [x1, #7328]
    sub v7.2d, v7.2d, v10.2d
    str q7, [x0, #3136]
    add v4.2d, v5.2d, v4.2d
    add v5.2d, v6.2d, v9.2d
    add v6.2d, v4.2d, v7.2d
    add v7.2d, v5.2d, v8.2d
    add v4.2d, v0.2d, v4.2d
    add v5.2d, v3.2d, v5.2d
    add v1.2d, v6.2d, v1.2d
    add v2.2d, v7.2d, v2.2d
    ldr q8, [x1, #7888]
    ldr q9, [x1, #8176]
    ldr q10, [x1, #8736]
    add v9.2d, v9.2d, v10.2d
    ldr q10, [x1, #9024]
    add v11.2d, v8.2d, v9.2d
    ldr q12, [x1, #9584]
    sub v11.2d, v11.2d, v12.2d
    add v9.2d, v10.2d, v9.2d
    ldr q12, [x1, #9872]
    sub v9.2d, v9.2d, v12.2d
    sub v0.2d, v0.2d, v8.2d
    str q0, [x0, #832]
    sub v0.2d, v4.2d, v9.2d
    sub v3.2d, v3.2d, v11.2d
    str q3, [x0, #1120]
    sub v3.2d, v5.2d, v10.2d
    ldr q4, [x1, #10432]
    ldr q5, [x1, #10720]
    ldr q8, [x1, #11280]
    add v5.2d, v5.2d, v8.2d
    ldr q8, [x1, #11568]
    add v9.2d, v4.2d, v5.2d
    ldr q10, [x1, #12128]
    sub v9.2d, v9.2d, v10.2d
    add v5.2d, v8.2d, v5.2d
    ldr q10, [x1, #12416]
    sub v5.2d, v5.2d, v10.2d
    sub v5.2d, v6.2d, v5.2d
    str q5, [x0, #2560]
    sub v1.2d, v1.2d, v4.2d
    sub v4.2d, v7.2d, v8.2d
    str q4, [x0, #2848]
    sub v2.2d, v2.2d, v9.2d
    ldr q4, [x1, #12976]
    ldr q5, [x1, #13264]
    ldr q6, [x1, #13824]
    add v5.2d, v5.2d, v6.2d
    ldr q6, [x1, #14112]
    add v7.2d, v4.2d, v5.2d
    ldr q8, [x1, #14672]
    sub v7.2d, v7.2d, v8.2d
    add v5.2d, v6.2d, v5.2d
    ldr q8, [x1, #14960]
    sub v5.2d, v5.2d, v8.2d
    sub v0.2d, v0.2d, v4.2d
    str q0, [x0, #1408]
    sub v0.2d, v1.2d, v5.2d
    str q0, [x0, #1984]
    sub v0.2d, v3.2d, v7.2d
    str q0, [x0, #1696]
    sub v0.2d, v2.2d, v6.2d
    str q0, [x0, #2272]
    add x1, x1, #272
    add x0, x0, #272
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
    add x4, x1, #560
    add x5, x4, #1696
    add x6, x5, #1696
    add x7, x6, #1696
    add x8, x7, #1696
    add x9, x8, #1696
    add x10, x9, #1696
    add x11, x10, #1696
    add x12, x11, #1696
    add x13, x0, #432
    add x14, x0, #1152
    ldp q0, q1, [x4, #-560]
    ldp q2, q3, [x4, #-416]
    ldp q4, q5, [x4, #288]
    add v2.2d, v2.2d, v4.2d
    add v3.2d, v3.2d, v5.2d
    ldp q4, q5, [x4, #432]
    add v6.2d, v0.2d, v2.2d
    add v7.2d, v1.2d, v3.2d
    ldp q8, q9, [x5, #-560]
    sub v6.2d, v6.2d, v8.2d
    sub v7.2d, v7.2d, v9.2d
    add v2.2d, v4.2d, v2.2d
    add v3.2d, v5.2d, v3.2d
    ldp q8, q9, [x5, #-416]
    sub v2.2d, v2.2d, v8.2d
    sub v3.2d, v3.2d, v9.2d
    stp q6, q7, [x13, #-288]
    ldp q8, q9, [x5, #288]
    ldp q10, q11, [x5, #432]
    ldp q12, q13, [x6, #-560]
    add v10.2d, v10.2d, v12.2d
    add v11.2d, v11.2d, v13.2d
    ldp q12, q13, [x6, #-416]
    add v14.2d, v8.2d, v10.2d
    add v15.2d, v9.2d, v11.2d
    ldp q16, q17, [x6, #288]
    sub v14.2d, v14.2d, v16.2d
    sub v15.2d, v15.2d, v17.2d
    add v10.2d, v12.2d, v10.2d
    add v11.2d, v13.2d, v11.2d
    ldp q16, q17, [x6, #432]
    sub v10.2d, v10.2d, v16.2d
    sub v11.2d, v11.2d, v17.2d
    add v2.2d, v2.2d, v8.2d
    add v3.2d, v3.2d, v9.2d
    add v4.2d, v4.2d, v14.2d
    add v5.2d, v5.2d, v15.2d
    add v0.2d, v2.2d, v0.2d
    add v1.2d, v3.2d, v1.2d
    add v6.2d, v4.2d, v6.2d
    add v7.2d, v5.2d, v7.2d
    ldp q8, q9, [x7, #-560]
    ldp q14, q15, [x7, #-416]
    ldp q16, q17, [x7, #288]
    add v14.2d, v14.2d, v16.2d
    add v15.2d, v15.2d, v17.2d
    ldp q16, q17, [x7, #432]
    add v18.2d, v8.2d, v14.2d
    add v19.2d, v9.2d, v15.2d
    ldp q20, q21, [x8, #-560]
    sub v18.2d, v18.2d, v20.2d
    sub v19.2d, v19.2d, v21.2d
    add v14.2d, v16.2d, v14.2d
    add v15.2d, v17.2d, v15.2d
    ldp q20, q21, [x8, #-416]
    sub v14.2d, v14.2d, v20.2d
    sub v15.2d, v15.2d, v21.2d
    stp q14, q15, [x14, #288]
    add v8.2d, v10.2d, v8.2d
    add v9.2d, v11.2d, v9.2d
    add v10.2d, v12.2d, v18.2d
    add v11.2d, v13.2d, v19.2d
    add v12.2d, v8.2d, v14.2d
    add v13.2d, v9.2d, v15.2d
    add v14.2d, v10.2d, v16.2d
    add v15.2d, v11.2d, v17.2d
    add v8.2d, v0.2d, v8.2d
    add v9.2d, v1.2d, v9.2d
    add v10.2d, v6.2d, v10.2d
    add v11.2d, v7.2d, v11.2d
    add v2.2d, v12.2d, v2.2d
    add v3.2d, v13.2d, v3.2d
    add v4.2d, v14.2d, v4.2d
    add v5.2d, v15.2d, v5.2d
    ldp q16, q17, [x8, #288]
    ldp q18, q19, [x8, #432]
    ldp q20, q21, [x9, #-560]
    add v18.2d, v18.2d, v20.2d
    add v19.2d, v19.2d, v21.2d
    ldp q20, q21, [x9, #-416]
    add v22.2d, v16.2d, v18.2d
    add v23.2d, v17.2d, v19.2d
    ldp q24, q25, [x9, #288]
    sub v22.2d, v22.2d, v24.2d
    sub v23.2d, v23.2d, v25.2d
    add v18.2d, v20.2d, v18.2d
    add v19.2d, v21.2d, v19.2d
    ldp q24, q25, [x9, #432]
    sub v18.2d, v18.2d, v24.2d
    sub v19.2d, v19.2d, v25.2d
    sub v0.2d, v0.2d, v16.2d
    sub v1.2d, v1.2d, v17.2d
    stp q0, q1, [x13, #-144]
    sub v0.2d, v8.2d, v18.2d
    sub v1.2d, v9.2d, v19.2d
    sub v6.2d, v6.2d, v22.2d
    sub v7.2d, v7.2d, v23.2d
    stp q6, q7, [x13, #0]
    sub v6.2d, v10.2d, v20.2d
    sub v7.2d, v11.2d, v21.2d
    ldp q8, q9, [x10, #-560]
    ldp q10, q11, [x10, #-416]
    ldp q16, q17, [x10, #288]
    add v10.2d, v10.2d, v16.2d
    add v11.2d, v11.2d, v17.2d
    ldp q16, q17, [x10, #432]
    add v18.2d, v8.2d, v10.2d
    add v19.2d, v9.2d, v11.2d
    ldp q20, q21, [x11, #-560]
    sub v18.2d, v18.2d, v20.2d
    sub v19.2d, v19.2d, v21.2d
    add v10.2d, v16.2d, v10.2d
    add v11.2d, v17.2d, v11.2d
    ldp q20, q21, [x11, #-416]
    sub v10.2d, v10.2d, v20.2d
    sub v11.2d, v11.2d, v21.2d
    sub v10.2d, v12.2d, v10.2d
    sub v11.2d, v13.2d, v11.2d
    stp q10, q11, [x14, #0]
    sub v2.2d, v2.2d, v8.2d
    sub v3.2d, v3.2d, v9.2d
    sub v8.2d, v14.2d, v16.2d
    sub v9.2d, v15.2d, v17.2d
    stp q8, q9, [x14, #144]
    sub v4.2d, v4.2d, v18.2d
    sub v5.2d, v5.2d, v19.2d
    ldp q8, q9, [x11, #288]
    ldp q10, q11, [x11, #432]
    ldp q12, q13, [x12, #-560]
    add v10.2d, v10.2d, v12.2d
    add v11.2d, v11.2d, v13.2d
    ldp q12, q13, [x12, #-416]
    add v14.2d, v8.2d, v10.2d
    add v15.2d, v9.2d, v11.2d
    ldp q16, q17, [x12, #288]
    sub v14.2d, v14.2d, v16.2d
    sub v15.2d, v15.2d, v17.2d
    add v10.2d, v12.2d, v10.2d
    add v11.2d, v13.2d, v11.2d
    ldp q16, q17, [x12, #432]
    sub v10.2d, v10.2d, v16.2d
    sub v11.2d, v11.2d, v17.2d
    sub v0.2d, v0.2d, v8.2d
    sub v1.2d, v1.2d, v9.2d
    stp q0, q1, [x13, #144]
    sub v0.2d, v2.2d, v10.2d
    sub v1.2d, v3.2d, v11.2d
    stp q0, q1, [x14, #-288]
    sub v0.2d, v6.2d, v14.2d
    sub v1.2d, v7.2d, v15.2d
    stp q0, q1, [x13, #288]
    sub v0.2d, v4.2d, v12.2d
    sub v1.2d, v5.2d, v13.2d
    stp q0, q1, [x14, #-144]
    ldp q0, q1, [x4, #-528]
    ldp q2, q3, [x4, #-384]
    ldp q4, q5, [x4, #320]
    add v2.2d, v2.2d, v4.2d
    add v3.2d, v3.2d, v5.2d
    ldp q4, q5, [x4, #464]
    add v6.2d, v0.2d, v2.2d
    add v7.2d, v1.2d, v3.2d
    ldp q8, q9, [x5, #-528]
    sub v6.2d, v6.2d, v8.2d
    sub v7.2d, v7.2d, v9.2d
    add v2.2d, v4.2d, v2.2d
    add v3.2d, v5.2d, v3.2d
    ldp q8, q9, [x5, #-384]
    sub v2.2d, v2.2d, v8.2d
    sub v3.2d, v3.2d, v9.2d
    stp q6, q7, [x13, #-256]
    ldp q8, q9, [x5, #320]
    ldp q10, q11, [x5, #464]
    ldp q12, q13, [x6, #-528]
    add v10.2d, v10.2d, v12.2d
    add v11.2d, v11.2d, v13.2d
    ldp q12, q13, [x6, #-384]
    add v14.2d, v8.2d, v10.2d
    add v15.2d, v9.2d, v11.2d
    ldp q16, q17, [x6, #320]
    sub v14.2d, v14.2d, v16.2d
    sub v15.2d, v15.2d, v17.2d
    add v10.2d, v12.2d, v10.2d
    add v11.2d, v13.2d, v11.2d
    ldp q16, q17, [x6, #464]
    sub v10.2d, v10.2d, v16.2d
    sub v11.2d, v11.2d, v17.2d
    add v2.2d, v2.2d, v8.2d
    add v3.2d, v3.2d, v9.2d
    add v4.2d, v4.2d, v14.2d
    add v5.2d, v5.2d, v15.2d
    add v0.2d, v2.2d, v0.2d
    add v1.2d, v3.2d, v1.2d
    add v6.2d, v4.2d, v6.2d
    add v7.2d, v5.2d, v7.2d
    ldp q8, q9, [x7, #-528]
    ldp q14, q15, [x7, #-384]
    ldp q16, q17, [x7, #320]
    add v14.2d, v14.2d, v16.2d
    add v15.2d, v15.2d, v17.2d
    ldp q16, q17, [x7, #464]
    add v18.2d, v8.2d, v14.2d
    add v19.2d, v9.2d, v15.2d
    ldp q20, q21, [x8, #-528]
    sub v18.2d, v18.2d, v20.2d
    sub v19.2d, v19.2d, v21.2d
    add v14.2d, v16.2d, v14.2d
    add v15.2d, v17.2d, v15.2d
    ldp q20, q21, [x8, #-384]
    sub v14.2d, v14.2d, v20.2d
    sub v15.2d, v15.2d, v21.2d
    stp q14, q15, [x14, #320]
    add v8.2d, v10.2d, v8.2d
    add v9.2d, v11.2d, v9.2d
    add v10.2d, v12.2d, v18.2d
    add v11.2d, v13.2d, v19.2d
    add v12.2d, v8.2d, v14.2d
    add v13.2d, v9.2d, v15.2d
    add v14.2d, v10.2d, v16.2d
    add v15.2d, v11.2d, v17.2d
    add v8.2d, v0.2d, v8.2d
    add v9.2d, v1.2d, v9.2d
    add v10.2d, v6.2d, v10.2d
    add v11.2d, v7.2d, v11.2d
    add v2.2d, v12.2d, v2.2d
    add v3.2d, v13.2d, v3.2d
    add v4.2d, v14.2d, v4.2d
    add v5.2d, v15.2d, v5.2d
    ldp q16, q17, [x8, #320]
    ldp q18, q19, [x8, #464]
    ldp q20, q21, [x9, #-528]
    add v18.2d, v18.2d, v20.2d
    add v19.2d, v19.2d, v21.2d
    ldp q20, q21, [x9, #-384]
    add v22.2d, v16.2d, v18.2d
    add v23.2d, v17.2d, v19.2d
    ldp q24, q25, [x9, #320]
    sub v22.2d, v22.2d, v24.2d
    sub v23.2d, v23.2d, v25.2d
    add v18.2d, v20.2d, v18.2d
    add v19.2d, v21.2d, v19.2d
    ldp q24, q25, [x9, #464]
    sub v18.2d, v18.2d, v24.2d
    sub v19.2d, v19.2d, v25.2d
    sub v0.2d, v0.2d, v16.2d
    sub v1.2d, v1.2d, v17.2d
    stp q0, q1, [x13, #-112]
    sub v0.2d, v8.2d, v18.2d
    sub v1.2d, v9.2d, v19.2d
    sub v6.2d, v6.2d, v22.2d
    sub v7.2d, v7.2d, v23.2d
    stp q6, q7, [x13, #32]
    sub v6.2d, v10.2d, v20.2d
    sub v7.2d, v11.2d, v21.2d
    ldp q8, q9, [x10, #-528]
    ldp q10, q11, [x10, #-384]
    ldp q16, q17, [x10, #320]
    add v10.2d, v10.2d, v16.2d
    add v11.2d, v11.2d, v17.2d
    ldp q16, q17, [x10, #464]
    add v18.2d, v8.2d, v10.2d
    add v19.2d, v9.2d, v11.2d
    ldp q20, q21, [x11, #-528]
    sub v18.2d, v18.2d, v20.2d
    sub v19.2d, v19.2d, v21.2d
    add v10.2d, v16.2d, v10.2d
    add v11.2d, v17.2d, v11.2d
    ldp q20, q21, [x11, #-384]
    sub v10.2d, v10.2d, v20.2d
    sub v11.2d, v11.2d, v21.2d
    sub v10.2d, v12.2d, v10.2d
    sub v11.2d, v13.2d, v11.2d
    stp q10, q11, [x14, #32]
    sub v2.2d, v2.2d, v8.2d
    sub v3.2d, v3.2d, v9.2d
    sub v8.2d, v14.2d, v16.2d
    sub v9.2d, v15.2d, v17.2d
    stp q8, q9, [x14, #176]
    sub v4.2d, v4.2d, v18.2d
    sub v5.2d, v5.2d, v19.2d
    ldp q8, q9, [x11, #320]
    ldp q10, q11, [x11, #464]
    ldp q12, q13, [x12, #-528]
    add v10.2d, v10.2d, v12.2d
    add v11.2d, v11.2d, v13.2d
    ldp q12, q13, [x12, #-384]
    add v14.2d, v8.2d, v10.2d
    add v15.2d, v9.2d, v11.2d
    ldp q16, q17, [x12, #320]
    sub v14.2d, v14.2d, v16.2d
    sub v15.2d, v15.2d, v17.2d
    add v10.2d, v12.2d, v10.2d
    add v11.2d, v13.2d, v11.2d
    ldp q16, q17, [x12, #464]
    sub v10.2d, v10.2d, v16.2d
    sub v11.2d, v11.2d, v17.2d
    sub v0.2d, v0.2d, v8.2d
    sub v1.2d, v1.2d, v9.2d
    stp q0, q1, [x13, #176]
    sub v0.2d, v2.2d, v10.2d
    sub v1.2d, v3.2d, v11.2d
    stp q0, q1, [x14, #-256]
    sub v0.2d, v6.2d, v14.2d
    sub v1.2d, v7.2d, v15.2d
    stp q0, q1, [x13, #320]
    sub v0.2d, v4.2d, v12.2d
    sub v1.2d, v5.2d, v13.2d
    stp q0, q1, [x14, #-112]
    ldp q0, q1, [x4, #-496]
    ldp q2, q3, [x4, #-352]
    ldp q4, q5, [x4, #352]
    add v2.2d, v2.2d, v4.2d
    add v3.2d, v3.2d, v5.2d
    ldp q4, q5, [x4, #496]
    add v6.2d, v0.2d, v2.2d
    add v7.2d, v1.2d, v3.2d
    ldp q8, q9, [x5, #-496]
    sub v6.2d, v6.2d, v8.2d
    sub v7.2d, v7.2d, v9.2d
    add v2.2d, v4.2d, v2.2d
    add v3.2d, v5.2d, v3.2d
    ldp q8, q9, [x5, #-352]
    sub v2.2d, v2.2d, v8.2d
    sub v3.2d, v3.2d, v9.2d
    stp q6, q7, [x13, #-224]
    ldp q8, q9, [x5, #352]
    ldp q10, q11, [x5, #496]
    ldp q12, q13, [x6, #-496]
    add v10.2d, v10.2d, v12.2d
    add v11.2d, v11.2d, v13.2d
    ldp q12, q13, [x6, #-352]
    add v14.2d, v8.2d, v10.2d
    add v15.2d, v9.2d, v11.2d
    ldp q16, q17, [x6, #352]
    sub v14.2d, v14.2d, v16.2d
    sub v15.2d, v15.2d, v17.2d
    add v10.2d, v12.2d, v10.2d
    add v11.2d, v13.2d, v11.2d
    ldp q16, q17, [x6, #496]
    sub v10.2d, v10.2d, v16.2d
    sub v11.2d, v11.2d, v17.2d
    add v2.2d, v2.2d, v8.2d
    add v3.2d, v3.2d, v9.2d
    add v4.2d, v4.2d, v14.2d
    add v5.2d, v5.2d, v15.2d
    add v0.2d, v2.2d, v0.2d
    add v1.2d, v3.2d, v1.2d
    add v6.2d, v4.2d, v6.2d
    add v7.2d, v5.2d, v7.2d
    ldp q8, q9, [x7, #-496]
    ldp q14, q15, [x7, #-352]
    ldp q16, q17, [x7, #352]
    add v14.2d, v14.2d, v16.2d
    add v15.2d, v15.2d, v17.2d
    ldp q16, q17, [x7, #496]
    add v18.2d, v8.2d, v14.2d
    add v19.2d, v9.2d, v15.2d
    ldp q20, q21, [x8, #-496]
    sub v18.2d, v18.2d, v20.2d
    sub v19.2d, v19.2d, v21.2d
    add v14.2d, v16.2d, v14.2d
    add v15.2d, v17.2d, v15.2d
    ldp q20, q21, [x8, #-352]
    sub v14.2d, v14.2d, v20.2d
    sub v15.2d, v15.2d, v21.2d
    stp q14, q15, [x14, #352]
    add v8.2d, v10.2d, v8.2d
    add v9.2d, v11.2d, v9.2d
    add v10.2d, v12.2d, v18.2d
    add v11.2d, v13.2d, v19.2d
    add v12.2d, v8.2d, v14.2d
    add v13.2d, v9.2d, v15.2d
    add v14.2d, v10.2d, v16.2d
    add v15.2d, v11.2d, v17.2d
    add v8.2d, v0.2d, v8.2d
    add v9.2d, v1.2d, v9.2d
    add v10.2d, v6.2d, v10.2d
    add v11.2d, v7.2d, v11.2d
    add v2.2d, v12.2d, v2.2d
    add v3.2d, v13.2d, v3.2d
    add v4.2d, v14.2d, v4.2d
    add v5.2d, v15.2d, v5.2d
    ldp q16, q17, [x8, #352]
    ldp q18, q19, [x8, #496]
    ldp q20, q21, [x9, #-496]
    add v18.2d, v18.2d, v20.2d
    add v19.2d, v19.2d, v21.2d
    ldp q20, q21, [x9, #-352]
    add v22.2d, v16.2d, v18.2d
    add v23.2d, v17.2d, v19.2d
    ldp q24, q25, [x9, #352]
    sub v22.2d, v22.2d, v24.2d
    sub v23.2d, v23.2d, v25.2d
    add v18.2d, v20.2d, v18.2d
    add v19.2d, v21.2d, v19.2d
    ldp q24, q25, [x9, #496]
    sub v18.2d, v18.2d, v24.2d
    sub v19.2d, v19.2d, v25.2d
    sub v0.2d, v0.2d, v16.2d
    sub v1.2d, v1.2d, v17.2d
    stp q0, q1, [x13, #-80]
    sub v0.2d, v8.2d, v18.2d
    sub v1.2d, v9.2d, v19.2d
    sub v6.2d, v6.2d, v22.2d
    sub v7.2d, v7.2d, v23.2d
    stp q6, q7, [x13, #64]
    sub v6.2d, v10.2d, v20.2d
    sub v7.2d, v11.2d, v21.2d
    ldp q8, q9, [x10, #-496]
    ldp q10, q11, [x10, #-352]
    ldp q16, q17, [x10, #352]
    add v10.2d, v10.2d, v16.2d
    add v11.2d, v11.2d, v17.2d
    ldp q16, q17, [x10, #496]
    add v18.2d, v8.2d, v10.2d
    add v19.2d, v9.2d, v11.2d
    ldp q20, q21, [x11, #-496]
    sub v18.2d, v18.2d, v20.2d
    sub v19.2d, v19.2d, v21.2d
    add v10.2d, v16.2d, v10.2d
    add v11.2d, v17.2d, v11.2d
    ldp q20, q21, [x11, #-352]
    sub v10.2d, v10.2d, v20.2d
    sub v11.2d, v11.2d, v21.2d
    sub v10.2d, v12.2d, v10.2d
    sub v11.2d, v13.2d, v11.2d
    stp q10, q11, [x14, #64]
    sub v2.2d, v2.2d, v8.2d
    sub v3.2d, v3.2d, v9.2d
    sub v8.2d, v14.2d, v16.2d
    sub v9.2d, v15.2d, v17.2d
    stp q8, q9, [x14, #208]
    sub v4.2d, v4.2d, v18.2d
    sub v5.2d, v5.2d, v19.2d
    ldp q8, q9, [x11, #352]
    ldp q10, q11, [x11, #496]
    ldp q12, q13, [x12, #-496]
    add v10.2d, v10.2d, v12.2d
    add v11.2d, v11.2d, v13.2d
    ldp q12, q13, [x12, #-352]
    add v14.2d, v8.2d, v10.2d
    add v15.2d, v9.2d, v11.2d
    ldp q16, q17, [x12, #352]
    sub v14.2d, v14.2d, v16.2d
    sub v15.2d, v15.2d, v17.2d
    add v10.2d, v12.2d, v10.2d
    add v11.2d, v13.2d, v11.2d
    ldp q16, q17, [x12, #496]
    sub v10.2d, v10.2d, v16.2d
    sub v11.2d, v11.2d, v17.2d
    sub v0.2d, v0.2d, v8.2d
    sub v1.2d, v1.2d, v9.2d
    stp q0, q1, [x13, #208]
    sub v0.2d, v2.2d, v10.2d
    sub v1.2d, v3.2d, v11.2d
    stp q0, q1, [x14, #-224]
    sub v0.2d, v6.2d, v14.2d
    sub v1.2d, v7.2d, v15.2d
    stp q0, q1, [x13, #352]
    sub v0.2d, v4.2d, v12.2d
    sub v1.2d, v5.2d, v13.2d
    stp q0, q1, [x14, #-80]
    ldp q0, q1, [x4, #-464]
    ldp q2, q3, [x4, #-320]
    ldp q4, q5, [x4, #384]
    add v2.2d, v2.2d, v4.2d
    add v3.2d, v3.2d, v5.2d
    ldp q4, q5, [x4, #528]
    add v6.2d, v0.2d, v2.2d
    add v7.2d, v1.2d, v3.2d
    ldp q8, q9, [x5, #-464]
    sub v6.2d, v6.2d, v8.2d
    sub v7.2d, v7.2d, v9.2d
    add v2.2d, v4.2d, v2.2d
    add v3.2d, v5.2d, v3.2d
    ldp q8, q9, [x5, #-320]
    sub v2.2d, v2.2d, v8.2d
    sub v3.2d, v3.2d, v9.2d
    stp q6, q7, [x13, #-192]
    ldp q8, q9, [x5, #384]
    ldp q10, q11, [x5, #528]
    ldp q12, q13, [x6, #-464]
    add v10.2d, v10.2d, v12.2d
    add v11.2d, v11.2d, v13.2d
    ldp q12, q13, [x6, #-320]
    add v14.2d, v8.2d, v10.2d
    add v15.2d, v9.2d, v11.2d
    ldp q16, q17, [x6, #384]
    sub v14.2d, v14.2d, v16.2d
    sub v15.2d, v15.2d, v17.2d
    add v10.2d, v12.2d, v10.2d
    add v11.2d, v13.2d, v11.2d
    ldp q16, q17, [x6, #528]
    sub v10.2d, v10.2d, v16.2d
    sub v11.2d, v11.2d, v17.2d
    add v2.2d, v2.2d, v8.2d
    add v3.2d, v3.2d, v9.2d
    add v4.2d, v4.2d, v14.2d
    add v5.2d, v5.2d, v15.2d
    add v0.2d, v2.2d, v0.2d
    add v1.2d, v3.2d, v1.2d
    add v6.2d, v4.2d, v6.2d
    add v7.2d, v5.2d, v7.2d
    ldp q8, q9, [x7, #-464]
    ldp q14, q15, [x7, #-320]
    ldp q16, q17, [x7, #384]
    add v14.2d, v14.2d, v16.2d
    add v15.2d, v15.2d, v17.2d
    ldp q16, q17, [x7, #528]
    add v18.2d, v8.2d, v14.2d
    add v19.2d, v9.2d, v15.2d
    ldp q20, q21, [x8, #-464]
    sub v18.2d, v18.2d, v20.2d
    sub v19.2d, v19.2d, v21.2d
    add v14.2d, v16.2d, v14.2d
    add v15.2d, v17.2d, v15.2d
    ldp q20, q21, [x8, #-320]
    sub v14.2d, v14.2d, v20.2d
    sub v15.2d, v15.2d, v21.2d
    stp q14, q15, [x14, #384]
    add v8.2d, v10.2d, v8.2d
    add v9.2d, v11.2d, v9.2d
    add v10.2d, v12.2d, v18.2d
    add v11.2d, v13.2d, v19.2d
    add v12.2d, v8.2d, v14.2d
    add v13.2d, v9.2d, v15.2d
    add v14.2d, v10.2d, v16.2d
    add v15.2d, v11.2d, v17.2d
    add v8.2d, v0.2d, v8.2d
    add v9.2d, v1.2d, v9.2d
    add v10.2d, v6.2d, v10.2d
    add v11.2d, v7.2d, v11.2d
    add v2.2d, v12.2d, v2.2d
    add v3.2d, v13.2d, v3.2d
    add v4.2d, v14.2d, v4.2d
    add v5.2d, v15.2d, v5.2d
    ldp q16, q17, [x8, #384]
    ldp q18, q19, [x8, #528]
    ldp q20, q21, [x9, #-464]
    add v18.2d, v18.2d, v20.2d
    add v19.2d, v19.2d, v21.2d
    ldp q20, q21, [x9, #-320]
    add v22.2d, v16.2d, v18.2d
    add v23.2d, v17.2d, v19.2d
    ldp q24, q25, [x9, #384]
    sub v22.2d, v22.2d, v24.2d
    sub v23.2d, v23.2d, v25.2d
    add v18.2d, v20.2d, v18.2d
    add v19.2d, v21.2d, v19.2d
    ldp q24, q25, [x9, #528]
    sub v18.2d, v18.2d, v24.2d
    sub v19.2d, v19.2d, v25.2d
    sub v0.2d, v0.2d, v16.2d
    sub v1.2d, v1.2d, v17.2d
    stp q0, q1, [x13, #-48]
    sub v0.2d, v8.2d, v18.2d
    sub v1.2d, v9.2d, v19.2d
    sub v6.2d, v6.2d, v22.2d
    sub v7.2d, v7.2d, v23.2d
    stp q6, q7, [x13, #96]
    sub v6.2d, v10.2d, v20.2d
    sub v7.2d, v11.2d, v21.2d
    ldp q8, q9, [x10, #-464]
    ldp q10, q11, [x10, #-320]
    ldp q16, q17, [x10, #384]
    add v10.2d, v10.2d, v16.2d
    add v11.2d, v11.2d, v17.2d
    ldp q16, q17, [x10, #528]
    add v18.2d, v8.2d, v10.2d
    add v19.2d, v9.2d, v11.2d
    ldp q20, q21, [x11, #-464]
    sub v18.2d, v18.2d, v20.2d
    sub v19.2d, v19.2d, v21.2d
    add v10.2d, v16.2d, v10.2d
    add v11.2d, v17.2d, v11.2d
    ldp q20, q21, [x11, #-320]
    sub v10.2d, v10.2d, v20.2d
    sub v11.2d, v11.2d, v21.2d
    sub v10.2d, v12.2d, v10.2d
    sub v11.2d, v13.2d, v11.2d
    stp q10, q11, [x14, #96]
    sub v2.2d, v2.2d, v8.2d
    sub v3.2d, v3.2d, v9.2d
    sub v8.2d, v14.2d, v16.2d
    sub v9.2d, v15.2d, v17.2d
    stp q8, q9, [x14, #240]
    sub v4.2d, v4.2d, v18.2d
    sub v5.2d, v5.2d, v19.2d
    ldp q8, q9, [x11, #384]
    ldp q10, q11, [x11, #528]
    ldp q12, q13, [x12, #-464]
    add v10.2d, v10.2d, v12.2d
    add v11.2d, v11.2d, v13.2d
    ldp q12, q13, [x12, #-320]
    add v14.2d, v8.2d, v10.2d
    add v15.2d, v9.2d, v11.2d
    ldp q16, q17, [x12, #384]
    sub v14.2d, v14.2d, v16.2d
    sub v15.2d, v15.2d, v17.2d
    add v10.2d, v12.2d, v10.2d
    add v11.2d, v13.2d, v11.2d
    ldp q16, q17, [x12, #528]
    sub v10.2d, v10.2d, v16.2d
    sub v11.2d, v11.2d, v17.2d
    sub v0.2d, v0.2d, v8.2d
    sub v1.2d, v1.2d, v9.2d
    stp q0, q1, [x13, #240]
    sub v0.2d, v2.2d, v10.2d
    sub v1.2d, v3.2d, v11.2d
    stp q0, q1, [x14, #-192]
    sub v0.2d, v6.2d, v14.2d
    sub v1.2d, v7.2d, v15.2d
    stp q0, q1, [x13, #384]
    sub v0.2d, v4.2d, v12.2d
    sub v1.2d, v5.2d, v13.2d
    stp q0, q1, [x14, #-48]
    ldr q0, [x1, #128]
    ldr q1, [x1, #272]
    ldr q2, [x1, #976]
    add v1.2d, v1.2d, v2.2d
    ldr q2, [x1, #1120]
    add v3.2d, v0.2d, v1.2d
    ldr q4, [x1, #1824]
    sub v3.2d, v3.2d, v4.2d
    add v1.2d, v2.2d, v1.2d
    ldr q4, [x1, #1968]
    sub v1.2d, v1.2d, v4.2d
    str q3, [x0, #272]
    ldr q4, [x1, #2672]
    ldr q5, [x1, #2816]
    ldr q6, [x1, #3520]
    add v5.2d, v5.2d, v6.2d
    ldr q6, [x1, #3664]
    add v7.2d, v4.2d, v5.2d
    ldr q8, [x1, #4368]
    sub v7.2d, v7.2d, v8.2d
    add v5.2d, v6.2d, v5.2d
    ldr q8, [x1, #4512]
    sub v5.2d, v5.2d, v8.2d
    add v1.2d, v1.2d, v4.2d
    add v2.2d, v2.2d, v7.2d
    add v0.2d, v1.2d, v0.2d
    add v3.2d, v2.2d, v3.2d
    ldr q4, [x1, #5216]
    ldr q7, [x1, #5360]
    ldr q8, [x1, #6064]
    add v7.2d, v7.2d, v8.2d
    ldr q8, [x1, #6208]
    add v9.2d, v4.2d, v7.2d
    ldr q10, [x1, #6912]
    sub v9.2d, v9.2d, v10.2d
    add v7.2d, v8.2d, v7.2d
    ldr q10, [x1, #7056]
    sub v7.2d, v7.2d, v10.2d
    str q7, [x0, #1568]
    add v4.2d, v5.2d, v4.2d
    add v5.2d, v6.2d, v9.2d
    add v6.2d, v4.2d, v7.2d
    add v7.2d, v5.2d, v8.2d
    add v4.2d, v0.2d, v4.2d
    add v5.2d, v3.2d, v5.2d
    add v1.2d, v6.2d, v1.2d
    add v2.2d, v7.2d, v2.2d
    ldr q8, [x1, #7760]
    ldr q9, [x1, #7904]
    ldr q10, [x1, #8608]
    add v9.2d, v9.2d, v10.2d
    ldr q10, [x1, #8752]
    add v11.2d, v8.2d, v9.2d
    ldr q12, [x1, #9456]
    sub v11.2d, v11.2d, v12.2d
    add v9.2d, v10.2d, v9.2d
    ldr q12, [x1, #9600]
    sub v9.2d, v9.2d, v12.2d
    sub v0.2d, v0.2d, v8.2d
    str q0, [x0, #416]
    sub v0.2d, v4.2d, v9.2d
    sub v3.2d, v3.2d, v11.2d
    str q3, [x0, #560]
    sub v3.2d, v5.2d, v10.2d
    ldr q4, [x1, #10304]
    ldr q5, [x1, #10448]
    ldr q8, [x1, #11152]
    add v5.2d, v5.2d, v8.2d
    ldr q8, [x1, #11296]
    add v9.2d, v4.2d, v5.2d
    ldr q10, [x1, #12000]
    sub v9.2d, v9.2d, v10.2d
    add v5.2d, v8.2d, v5.2d
    ldr q10, [x1, #12144]
    sub v5.2d, v5.2d, v10.2d
    sub v5.2d, v6.2d, v5.2d
    str q5, [x0, #1280]
    sub v1.2d, v1.2d, v4.2d
    sub v4.2d, v7.2d, v8.2d
    str q4, [x0, #1424]
    sub v2.2d, v2.2d, v9.2d
    ldr q4, [x1, #12848]
    ldr q5, [x1, #12992]
    ldr q6, [x1, #13696]
    add v5.2d, v5.2d, v6.2d
    ldr q6, [x1, #13840]
    add v7.2d, v4.2d, v5.2d
    ldr q8, [x1, #14544]
    sub v7.2d, v7.2d, v8.2d
    add v5.2d, v6.2d, v5.2d
    ldr q8, [x1, #14688]
    sub v5.2d, v5.2d, v8.2d
    sub v0.2d, v0.2d, v4.2d
    str q0, [x0, #704]
    sub v0.2d, v1.2d, v5.2d
    str q0, [x0, #992]
    sub v0.2d, v3.2d, v7.2d
    str q0, [x0, #848]
    sub v0.2d, v2.2d, v6.2d
    str q0, [x0, #1136]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #224]
    ldr q10, [x2, #112]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    ssra v5.2d, v4.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #288]
    ldr q10, [x2, #144]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
        add x17, x7, x5, asr       #1            // *.............................
        add x5, x5, x7, lsl       #1             // *.............................
        sub x8, x8, x6                           // *.............................
        add x10, x8, x17, asr       #28          // *.............................
        ldp x8, x15, [x2, #240]                  // *.............................
        bfi x5, x10, #29, #28                    // *.............................
        and x5, x5, #0x1ffffffffffffff           // *.............................
        add x12, x5, x9, asr       #28           // .*............................
        ldp x5, x7, [x1, #464]                   // .*............................
        sub x13, x13, x5                         // .*............................
        add x17, x6, x5, asr       #1            // .*............................
        sub x13, x13, x7                         // .*............................
        add x9, x13, x17, asr         #28        // .*............................
        add x5, x5, x6, lsl         #1           // .*............................
        bfi x5, x9, #29, #28                     // .*............................
        and x5, x5, #0x1ffffffffffffff           // .*............................
        add x13, x5, x10, asr         #28        // .*............................
        ldp x5, x6, [x1, #480]                   // ..*...........................
        sub x8, x8, x5                           // ..*...........................
        add x17, x7, x5, asr         #1          // ..*...........................
        sub x8, x8, x6                           // ..*...........................
        add x5, x5, x7, lsl         #1           // ..*...........................
        add x10, x8, x17, asr         #28        // ..*...........................
        bfi x5, x10, #29, #28                    // ..*...........................
        and x5, x5, #0x1ffffffffffffff           // ..*...........................
        add x14, x5, x9, asr       #28           // ..*...........................
        ldp x5, x7, [x1, #496]                   // ..*...........................
        sub x15, x15, x5                         // ...*..........................
        add x17, x6, x5, asr       #1            // ...*..........................
        add x5, x5, x6, lsl       #1             // ...*..........................
        sub x15, x15, x7                         // ...*..........................
        add x9, x15, x17, asr       #28          // ...*..........................
        bfi x5, x9, #29, #28                     // ...*..........................
        and x5, x5, #0x1ffffffffffffff           // ...*..........................
        add x15, x5, x10, asr       #28          // ...*..........................

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ldp x5, x6, [x1, #448]              // *..............................
        // ldp x8, x13, [x2, #224]             // *..............................
        // add x17, x7, x5, asr   #1           // *..............................
        // sub x8, x8, x5                      // *..............................
        // add x5, x5, x7, lsl   #1            // *..............................
        // sub x8, x8, x6                      // *..............................
        // add x10, x8, x17, asr   #28         // *..............................
        // bfi x5, x10, #29, #28               // *..............................
        // and x5, x5, #0x1ffffffffffffff      // *..............................
        // add x12, x5, x9, asr   #28          // .*.............................
        // ldp x5, x7, [x1, #464]              // .*.............................
        // ldp x8, x15, [x2, #240]             // *..............................
        // sub x13, x13, x5                    // .*.............................
        // add x17, x6, x5, asr   #1           // .*.............................
        // add x5, x5, x6, lsl   #1            // .*.............................
        // sub x13, x13, x7                    // .*.............................
        // add x9, x13, x17, asr   #28         // .*.............................
        // bfi x5, x9, #29, #28                // .*.............................
        // and x5, x5, #0x1ffffffffffffff      // .*.............................
        // add x13, x5, x10, asr   #28         // .*.............................
        // ldp x5, x6, [x1, #480]              // ..*............................
        // sub x8, x8, x5                      // ..*............................
        // add x17, x7, x5, asr   #1           // ..*............................
        // sub x8, x8, x6                      // ..*............................
        // add x5, x5, x7, lsl   #1            // ..*............................
        // add x10, x8, x17, asr   #28         // ..*............................
        // bfi x5, x10, #29, #28               // ..*............................
        // and x5, x5, #0x1ffffffffffffff      // ..*............................
        // add x14, x5, x9, asr   #28          // ..*............................
        // ldp x5, x7, [x1, #496]              // ..*............................
        // sub x15, x15, x5                    // ...*...........................
        // add x17, x6, x5, asr   #1           // ...*...........................
        // add x5, x5, x6, lsl   #1            // ...*...........................
        // sub x15, x15, x7                    // ...*...........................
        // add x9, x15, x17, asr   #28         // ...*...........................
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
        add x17, x7, x5, asr       #1            // *.............................
        add x5, x5, x7, lsl       #1             // *.............................
        sub x8, x8, x6                           // *.............................
        add x10, x8, x17, asr       #28          // *.............................
        ldp x8, x15, [x2, #272]                  // *.............................
        bfi x5, x10, #29, #28                    // *.............................
        and x5, x5, #0x1ffffffffffffff           // *.............................
        add x12, x5, x9, asr       #28           // .*............................
        ldp x5, x7, [x1, #16]                    // .*............................
        sub x13, x13, x5                         // .*............................
        add x17, x6, x5, asr       #1            // .*............................
        sub x13, x13, x7                         // .*............................
        add x9, x13, x17, asr         #28        // .*............................
        add x5, x5, x6, lsl         #1           // .*............................
        bfi x5, x9, #29, #28                     // .*............................
        and x5, x5, #0x1ffffffffffffff           // .*............................
        add x13, x5, x10, asr         #28        // .*............................
        ldp x5, x6, [x1, #32]                    // ..*...........................
        sub x8, x8, x5                           // ..*...........................
        add x17, x7, x5, asr         #1          // ..*...........................
        sub x8, x8, x6                           // ..*...........................
        add x5, x5, x7, lsl         #1           // ..*...........................
        add x10, x8, x17, asr         #28        // ..*...........................
        bfi x5, x10, #29, #28                    // ..*...........................
        and x5, x5, #0x1ffffffffffffff           // ..*...........................
        add x14, x5, x9, asr       #28           // ..*...........................
        ldp x5, x7, [x1, #48]                    // ..*...........................
        sub x15, x15, x5                         // ...*..........................
        add x17, x6, x5, asr       #1            // ...*..........................
        add x5, x5, x6, lsl       #1             // ...*..........................
        sub x15, x15, x7                         // ...*..........................
        add x9, x15, x17, asr       #28          // ...*..........................
        bfi x5, x9, #29, #28                     // ...*..........................
        and x5, x5, #0x1ffffffffffffff           // ...*..........................
        add x15, x5, x10, asr       #28          // ...*..........................

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ldp x5, x6, [x1, #0]                // *..............................
        // ldp x8, x13, [x2, #256]             // *..............................
        // add x17, x7, x5, asr   #1           // *..............................
        // sub x8, x8, x5                      // *..............................
        // add x5, x5, x7, lsl   #1            // *..............................
        // sub x8, x8, x6                      // *..............................
        // add x10, x8, x17, asr   #28         // *..............................
        // bfi x5, x10, #29, #28               // *..............................
        // and x5, x5, #0x1ffffffffffffff      // *..............................
        // add x12, x5, x9, asr   #28          // .*.............................
        // ldp x5, x7, [x1, #16]               // .*.............................
        // ldp x8, x15, [x2, #272]             // *..............................
        // sub x13, x13, x5                    // .*.............................
        // add x17, x6, x5, asr   #1           // .*.............................
        // add x5, x5, x6, lsl   #1            // .*.............................
        // sub x13, x13, x7                    // .*.............................
        // add x9, x13, x17, asr   #28         // .*.............................
        // bfi x5, x9, #29, #28                // .*.............................
        // and x5, x5, #0x1ffffffffffffff      // .*.............................
        // add x13, x5, x10, asr   #28         // .*.............................
        // ldp x5, x6, [x1, #32]               // ..*............................
        // sub x8, x8, x5                      // ..*............................
        // add x17, x7, x5, asr   #1           // ..*............................
        // sub x8, x8, x6                      // ..*............................
        // add x5, x5, x7, lsl   #1            // ..*............................
        // add x10, x8, x17, asr   #28         // ..*............................
        // bfi x5, x10, #29, #28               // ..*............................
        // and x5, x5, #0x1ffffffffffffff      // ..*............................
        // add x14, x5, x9, asr   #28          // ..*............................
        // ldp x5, x7, [x1, #48]               // ..*............................
        // sub x15, x15, x5                    // ...*...........................
        // add x17, x6, x5, asr   #1           // ...*...........................
        // add x5, x5, x6, lsl   #1            // ...*...........................
        // sub x15, x15, x7                    // ...*...........................
        // add x9, x15, x17, asr   #28         // ...*...........................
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    ssra v5.2d, v4.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #96]
    ldr q10, [x2, #48]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
    umov x12, v3.d[0]
    umov x13, v3.d[1]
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
    umov x14, v11.d[0]
    umov x15, v11.d[1]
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
