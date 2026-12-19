// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: tmp/m4mul/s6144/t4980r/jobs/eD0/sym/__20.sym.s; SHA-256: 2f40700e4e99ac6beb21f228c44453c6593d9818546b6de908927e9a590f79fe
// CFGpreprocessor v1 input=96c4a93868810469f5cc9be77d46ca4f09e9e0ed242313be31e7bf5c1af65fe3 preset=gq1 seed=12 iterations=512 latency=0 contention=0 ooo=0 rob=off
// SLOTHY version: 0.1.12; revision unavailable for the runtime snapshot.
// SLOTHY Python source tree SHA-256: a30eb1429baf7b59b69f3ddfb1526c4d5fed01478e121f4a3dc5a7b7f5254b44
// CPU timing model: slothy-related/my_apple_m4e_frontend.py; SHA-256: 6c0cf15e60829ff0904cd57c1c832bd5b9f073436af8cc9601f3ef2e15f8ebcc
// CPU model revision: repository-local file; version unavailable.
// Architecture model: slothy-related/my_apple_m4_aarch64_neon.py; SHA-256: d469d5054f986262078ed0cfd75bb1f0ac5c06c43ca7c68bf3d9ddb7bf222128
// CPU timing extension: slothy-related/my_apple_m4_common.py; SHA-256: a567f901ba3cc1daeed02db4c7dd8d5f274c9b4ee194f63c1313989771bea22e
// Architecture runtime path: /work/slothy-related/my_apple_m4_aarch64_neon.py; version unavailable.
// Solver: OR-Tools 9.14.6206; execution host: hydra4.
// Effective configuration: {"allow_spills": false, "allow_useless_instructions": true, "architecture_input_binding": "static", "callee_saved_gpr_pool": [], "fixed_vector_regs": [], "hints": {"order_hint_orig_order": true, "rename_hint_orig_rename": true}, "id_replay_base_sha256": "159456c8181ba3162d17b48ac42c0bf484676a35871d9c1fb22859cd96fb4873", "inputs_are_outputs": false, "mode": "window", "outputs": ["x0", "x1", "x10", "x11", "x12", "x13", "x14", "x15", "x2", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "pass_scopes": {"reuse": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}]}}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "region_boundary_contract": "Explicit shared register state is reserved and declared live in every region", "region_jobs": 0, "region_live_gprs": ["x10", "x11", "x12", "x13", "x14", "x15", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "region_stages": [{"allocation": null, "mode": "reused", "region": ["slothy_zone0_begin", "slothy_zone0_end"], "window": null}, {"allocation": null, "mode": "reused", "region": ["slothy_zone1_begin", "slothy_zone1_end"], "window": null}], "regions": [["slothy_zone0_begin", "slothy_zone0_end"], ["slothy_zone1_begin", "slothy_zone1_end"]], "reserved_regs": ["flags", "sp", "t0", "t00", "t01", "t02", "t03", "t04", "t05", "t06", "t07", "t0_0", "t0_1", "t0_10", "t0_11", "t0_12", "t0_13", "t0_14", "t0_15", "t0_2", "t0_3", "t0_4", "t0_5", "t0_6", "t0_7", "t0_8", "t0_9", "t1", "t10", "t10_0", "t10_1", "t10_10", "t10_11", "t10_12", "t10_13", "t10_14", "t10_15", "t10_2", "t10_3", "t10_4", "t10_5", "t10_6", "t10_7", "t10_8", "t10_9", "t11", "t11_0", "t11_1", "t11_10", "t11_11", "t11_12", "t11_13", "t11_14", "t11_15", "t11_2", "t11_3", "t11_4", "t11_5", "t11_6", "t11_7", "t11_8", "t11_9", "t12", "t12_0", "t12_1", "t12_10", "t12_11", "t12_12", "t12_13", "t12_14", "t12_15", "t12_2", "t12_3", "t12_4", "t12_5", "t12_6", "t12_7", "t12_8", "t12_9", "t13", "t13_0", "t13_1", "t13_10", "t13_11", "t13_12", "t13_13", "t13_14", "t13_15", "t13_2", "t13_3", "t13_4", "t13_5", "t13_6", "t13_7", "t13_8", "t13_9", "t14", "t14_0", "t14_1", "t14_10", "t14_11", "t14_12", "t14_13", "t14_14", "t14_15", "t14_2", "t14_3", "t14_4", "t14_5", "t14_6", "t14_7", "t14_8", "t14_9", "t15", "t15_0", "t15_1", "t15_10", "t15_11", "t15_12", "t15_13", "t15_14", "t15_15", "t15_2", "t15_3", "t15_4", "t15_5", "t15_6", "t15_7", "t15_8", "t15_9", "t16", "t17", "t18", "t19", "t1_0", "t1_1", "t1_10", "t1_11", "t1_12", "t1_13", "t1_14", "t1_15", "t1_2", "t1_3", "t1_4", "t1_5", "t1_6", "t1_7", "t1_8", "t1_9", "t2", "t20", "t21", "t22", "t23", "t24", "t25", "t26", "t27", "t28", "t29", "t2_0", "t2_1", "t2_10", "t2_11", "t2_12", "t2_13", "t2_14", "t2_15", "t2_2", "t2_3", "t2_4", "t2_5", "t2_6", "t2_7", "t2_8", "t2_9", "t3", "t30", "t31", "t32", "t33", "t34", "t35", "t36", "t37", "t38", "t39", "t3_0", "t3_1", "t3_10", "t3_11", "t3_12", "t3_13", "t3_14", "t3_15", "t3_2", "t3_3", "t3_4", "t3_5", "t3_6", "t3_7", "t3_8", "t3_9", "t4", "t40", "t41", "t42", "t43", "t44", "t45", "t46", "t47", "t48", "t49", "t4_0", "t4_1", "t4_10", "t4_11", "t4_12", "t4_13", "t4_14", "t4_15", "t4_2", "t4_3", "t4_4", "t4_5", "t4_6", "t4_7", "t4_8", "t4_9", "t5", "t50", "t51", "t52", "t53", "t54", "t55", "t56", "t57", "t58", "t59", "t5_0", "t5_1", "t5_10", "t5_11", "t5_12", "t5_13", "t5_14", "t5_15", "t5_2", "t5_3", "t5_4", "t5_5", "t5_6", "t5_7", "t5_8", "t5_9", "t6", "t60", "t61", "t62", "t63", "t64", "t65", "t66", "t67", "t68", "t69", "t6_0", "t6_1", "t6_10", "t6_11", "t6_12", "t6_13", "t6_14", "t6_15", "t6_2", "t6_3", "t6_4", "t6_5", "t6_6", "t6_7", "t6_8", "t6_9", "t7", "t70", "t71", "t72", "t73", "t74", "t75", "t76", "t77", "t78", "t79", "t7_0", "t7_1", "t7_10", "t7_11", "t7_12", "t7_13", "t7_14", "t7_15", "t7_2", "t7_3", "t7_4", "t7_5", "t7_6", "t7_7", "t7_8", "t7_9", "t8", "t80", "t81", "t82", "t83", "t84", "t85", "t86", "t87", "t88", "t89", "t8_0", "t8_1", "t8_10", "t8_11", "t8_12", "t8_13", "t8_14", "t8_15", "t8_2", "t8_3", "t8_4", "t8_5", "t8_6", "t8_7", "t8_8", "t8_9", "t9", "t90", "t91", "t92", "t93", "t94", "t95", "t96", "t97", "t98", "t99", "t9_0", "t9_1", "t9_10", "t9_11", "t9_12", "t9_13", "t9_14", "t9_15", "t9_2", "t9_3", "t9_4", "t9_5", "t9_6", "t9_7", "t9_8", "t9_9", "v10", "v11", "v12", "v13", "v14", "v15", "v8", "v9", "x0", "x1", "x10", "x11", "x12", "x13", "x14", "x15", "x18", "x19", "x2", "x20", "x21", "x22", "x23", "x24", "x25", "x26", "x27", "x28", "x29", "x3", "x30", "x4", "x5", "x6", "x7", "x8", "x9"], "reuse_unchanged_regions": {"archive": "tmp/m4mul/s6144/t4980/jobs/eD0/opt/__19.opt.134fbc305355274f.s", "archive_sha256": "134fbc305355274f4a26fd5bd48978ea29b1b18b42f9f3d8dc8d740e2743c467", "previous_symbolic_source": "tmp/m4mul/s6144/t4980/jobs/eD0/sym/__19.sym.s", "previous_symbolic_source_sha256": "cd8e57be6c8b49d9a6459b6ed0e75e848a54c6e7b264ed4737b52ee6898c0961", "regions": [["slothy_zone0_begin", "slothy_zone0_end"], ["slothy_zone1_begin", "slothy_zone1_end"]], "slothy_tree_sha256": "a30eb1429baf7b59b69f3ddfb1526c4d5fed01478e121f4a3dc5a7b7f5254b44"}, "seed": 42, "selfcheck": true, "selftest": false, "software_pipelining": false, "source_metadata": {"id": "mull_6144bits__20", "note": "Pair mask 7 of K2 in GPRs, transitive path 1, low-side extraction mask (1, 1, 1).", "parent": "mull_6144bits__11", "tags": "radix57, ternary, karatsuba, mixed-parity, short9, signed-carry"}, "timeout_seconds_per_solver_call": 3.0, "verified_id_replay_sha256": "96ff59aec7b5f3c3c31a7c77fe5d9e824b96854a20a6b2d4a0db7ecc56105ee8", "workers": 2}
// Solved regions passed SLOTHY selfcheck. Reused regions retain the archive's selfcheck. Callable correctness and speed are recorded in README.md.
// @id: mull_6144bits__20
// @tags: radix57, ternary, karatsuba, mixed-parity, short9, signed-carry
// @parent: mull_6144bits__11
// @note: Pair mask 7 of K2 in GPRs, transitive path 1, low-side extraction mask (1, 1, 1).
// @wide-recipe: balanced-grid m4-window3-4980-hybrid-1114-circuit-5-0-lanes-79-0-0-0-parallel-0-local-288-0-hold-511-0-6-1-edges-braid-8-0-edges-pack-0-1-0-edges-center-3-duo-3-2-4-cube-3-trn-0-2-1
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
    ldur q12, [x1, #128]
    ldur q13, [x1, #124]
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v2.4s, v14.4s, v31.4s
    ldur q12, [x2, #128]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v3.4s, v14.4s, v31.4s
    ldur q12, [x1, #255]
    ldur q13, [x10, #3]
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v4.4s, v14.4s, v31.4s
    ldur q12, [x2, #255]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v5.4s, v14.4s, v31.4s
    ldur q12, [x10, #127]
    ldur q13, [x10, #131]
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
    ldur q12, [x12, #129]
    ldur q13, [x12, #125]
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v10.4s, v14.4s, v31.4s
    ldur q12, [x13, #129]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v11.4s, v14.4s, v31.4s
    stp q0, q1, [x4, #-288]
    stp q6, q7, [x4, #0]
    sub v16.4s, v6.4s, v0.4s
    sub v17.4s, v7.4s, v1.4s
    stp q16, q17, [x4, #288]
    stp q2, q3, [x5, #-288]
    stp q8, q9, [x5, #0]
    sub v16.4s, v8.4s, v2.4s
    sub v17.4s, v9.4s, v3.4s
    stp q16, q17, [x5, #288]
    stp q4, q5, [x6, #-288]
    stp q10, q11, [x6, #0]
    sub v16.4s, v10.4s, v4.4s
    sub v17.4s, v11.4s, v5.4s
    stp q16, q17, [x6, #288]
    sub v12.4s, v2.4s, v0.4s
    sub v13.4s, v3.4s, v1.4s
    sub v14.4s, v8.4s, v6.4s
    sub v15.4s, v9.4s, v7.4s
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
    sub v12.4s, v4.4s, v2.4s
    sub v13.4s, v5.4s, v3.4s
    sub v14.4s, v10.4s, v8.4s
    sub v15.4s, v11.4s, v9.4s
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
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    uzp1 v18.4s, v12.4s, v13.4s
    uzp1 v19.4s, v14.4s, v15.4s
    sub v16.4s, v19.4s, v18.4s
    abs v18.4s, v18.4s
    abs v19.4s, v19.4s
    srshr v16.4s, v16.4s, #30
    cmgt v18.4s, v19.4s, v18.4s
    and v19.16b, v18.16b, v16.16b
    sub v18.4s, v19.4s, v16.4s
    zip1 v17.4s, v18.4s, v18.4s
    zip2 v29.4s, v18.4s, v18.4s
    mls v12.4s, v17.4s, v28.4s
    mls v13.4s, v29.4s, v28.4s
    zip1 v17.4s, v19.4s, v19.4s
    zip2 v29.4s, v19.4s, v19.4s
    mls v14.4s, v17.4s, v28.4s
    mls v15.4s, v29.4s, v28.4s
    stp q12, q13, [x9, #-288]
    stp q14, q15, [x9, #0]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x9, #288]
    ldur q12, [x1, #14]
    ldur q13, [x1, #10]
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
    ldur q12, [x1, #141]
    ldur q13, [x1, #145]
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v2.4s, v14.4s, v31.4s
    ldur q12, [x2, #141]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v3.4s, v14.4s, v31.4s
    ldur q12, [x10, #13]
    ldur q13, [x10, #17]
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v4.4s, v14.4s, v31.4s
    ldur q12, [x11, #13]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v5.4s, v14.4s, v31.4s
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
    ldur q12, [x12, #15]
    ldur q13, [x12, #11]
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
    ldur q12, [x12, #142]
    ldur q13, [x12, #146]
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v10.4s, v14.4s, v31.4s
    ldur q12, [x13, #142]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v11.4s, v14.4s, v31.4s
    stp q0, q1, [x4, #-256]
    stp q6, q7, [x4, #32]
    sub v16.4s, v6.4s, v0.4s
    sub v17.4s, v7.4s, v1.4s
    stp q16, q17, [x4, #320]
    stp q2, q3, [x5, #-256]
    stp q8, q9, [x5, #32]
    sub v16.4s, v8.4s, v2.4s
    sub v17.4s, v9.4s, v3.4s
    stp q16, q17, [x5, #320]
    stp q4, q5, [x6, #-256]
    stp q10, q11, [x6, #32]
    sub v16.4s, v10.4s, v4.4s
    sub v17.4s, v11.4s, v5.4s
    stp q16, q17, [x6, #320]
    sub v12.4s, v2.4s, v0.4s
    sub v13.4s, v3.4s, v1.4s
    sub v14.4s, v8.4s, v6.4s
    sub v15.4s, v9.4s, v7.4s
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
    sub v12.4s, v4.4s, v2.4s
    sub v13.4s, v5.4s, v3.4s
    sub v14.4s, v10.4s, v8.4s
    sub v15.4s, v11.4s, v9.4s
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
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    uzp1 v18.4s, v12.4s, v13.4s
    uzp1 v19.4s, v14.4s, v15.4s
    sub v16.4s, v19.4s, v18.4s
    abs v18.4s, v18.4s
    abs v19.4s, v19.4s
    srshr v16.4s, v16.4s, #30
    cmgt v18.4s, v19.4s, v18.4s
    and v19.16b, v18.16b, v16.16b
    sub v18.4s, v19.4s, v16.4s
    zip1 v17.4s, v18.4s, v18.4s
    zip2 v29.4s, v18.4s, v18.4s
    mls v12.4s, v17.4s, v28.4s
    mls v13.4s, v29.4s, v28.4s
    zip1 v17.4s, v19.4s, v19.4s
    zip2 v29.4s, v19.4s, v19.4s
    mls v14.4s, v17.4s, v28.4s
    mls v15.4s, v29.4s, v28.4s
    stp q12, q13, [x9, #-256]
    stp q14, q15, [x9, #32]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x9, #320]
    ldur q12, [x1, #27]
    ldur q13, [x1, #31]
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
    ldur q12, [x1, #155]
    ldur q13, [x1, #159]
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v2.4s, v14.4s, v31.4s
    ldur q12, [x2, #155]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v3.4s, v14.4s, v31.4s
    ldur q12, [x10, #29]
    ldur q13, [x10, #25]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v4.4s, v14.4s, v31.4s
    ldur q12, [x11, #29]
    ldur q13, [x11, #25]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v5.4s, v14.4s, v31.4s
    ldur q12, [x10, #157]
    ldur q13, [x10, #153]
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
    ldur q12, [x12, #28]
    ldur q13, [x12, #32]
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
    ldur q12, [x12, #156]
    ldur q13, [x12, #160]
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v10.4s, v14.4s, v31.4s
    ldur q12, [x13, #156]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v11.4s, v14.4s, v31.4s
    stp q0, q1, [x4, #-224]
    stp q6, q7, [x4, #64]
    sub v16.4s, v6.4s, v0.4s
    sub v17.4s, v7.4s, v1.4s
    stp q16, q17, [x4, #352]
    stp q2, q3, [x5, #-224]
    stp q8, q9, [x5, #64]
    sub v16.4s, v8.4s, v2.4s
    sub v17.4s, v9.4s, v3.4s
    stp q16, q17, [x5, #352]
    stp q4, q5, [x6, #-224]
    stp q10, q11, [x6, #64]
    sub v16.4s, v10.4s, v4.4s
    sub v17.4s, v11.4s, v5.4s
    stp q16, q17, [x6, #352]
    sub v12.4s, v2.4s, v0.4s
    sub v13.4s, v3.4s, v1.4s
    sub v14.4s, v8.4s, v6.4s
    sub v15.4s, v9.4s, v7.4s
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
    sub v12.4s, v4.4s, v2.4s
    sub v13.4s, v5.4s, v3.4s
    sub v14.4s, v10.4s, v8.4s
    sub v15.4s, v11.4s, v9.4s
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
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    uzp1 v18.4s, v12.4s, v13.4s
    uzp1 v19.4s, v14.4s, v15.4s
    sub v16.4s, v19.4s, v18.4s
    abs v18.4s, v18.4s
    abs v19.4s, v19.4s
    srshr v16.4s, v16.4s, #30
    cmgt v18.4s, v19.4s, v18.4s
    and v19.16b, v18.16b, v16.16b
    sub v18.4s, v19.4s, v16.4s
    zip1 v17.4s, v18.4s, v18.4s
    zip2 v29.4s, v18.4s, v18.4s
    mls v12.4s, v17.4s, v28.4s
    mls v13.4s, v29.4s, v28.4s
    zip1 v17.4s, v19.4s, v19.4s
    zip2 v29.4s, v19.4s, v19.4s
    mls v14.4s, v17.4s, v28.4s
    mls v15.4s, v29.4s, v28.4s
    stp q12, q13, [x9, #-224]
    stp q14, q15, [x9, #64]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x9, #352]
    ldur q12, [x1, #41]
    ldur q13, [x1, #45]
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
    ldur q12, [x1, #171]
    ldur q13, [x1, #167]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v2.4s, v14.4s, v31.4s
    ldur q12, [x2, #171]
    ldur q13, [x2, #167]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v3.4s, v14.4s, v31.4s
    ldur q12, [x10, #43]
    ldur q13, [x10, #39]
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v4.4s, v14.4s, v31.4s
    ldur q12, [x11, #43]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v5.4s, v14.4s, v31.4s
    ldur q12, [x10, #170]
    ldur q13, [x10, #174]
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
    ldur q12, [x12, #42]
    ldur q13, [x12, #46]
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
    ldur q12, [x12, #172]
    ldur q13, [x12, #168]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v10.4s, v14.4s, v31.4s
    ldur q12, [x13, #172]
    ldur q13, [x13, #168]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v11.4s, v14.4s, v31.4s
    stp q0, q1, [x4, #-192]
    stp q6, q7, [x4, #96]
    sub v16.4s, v6.4s, v0.4s
    sub v17.4s, v7.4s, v1.4s
    stp q16, q17, [x4, #384]
    stp q2, q3, [x5, #-192]
    stp q8, q9, [x5, #96]
    sub v16.4s, v8.4s, v2.4s
    sub v17.4s, v9.4s, v3.4s
    stp q16, q17, [x5, #384]
    stp q4, q5, [x6, #-192]
    stp q10, q11, [x6, #96]
    sub v16.4s, v10.4s, v4.4s
    sub v17.4s, v11.4s, v5.4s
    stp q16, q17, [x6, #384]
    sub v12.4s, v2.4s, v0.4s
    sub v13.4s, v3.4s, v1.4s
    sub v14.4s, v8.4s, v6.4s
    sub v15.4s, v9.4s, v7.4s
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
    sub v12.4s, v4.4s, v2.4s
    sub v13.4s, v5.4s, v3.4s
    sub v14.4s, v10.4s, v8.4s
    sub v15.4s, v11.4s, v9.4s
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
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    uzp1 v18.4s, v12.4s, v13.4s
    uzp1 v19.4s, v14.4s, v15.4s
    sub v16.4s, v19.4s, v18.4s
    abs v18.4s, v18.4s
    abs v19.4s, v19.4s
    srshr v16.4s, v16.4s, #30
    cmgt v18.4s, v19.4s, v18.4s
    and v19.16b, v18.16b, v16.16b
    sub v18.4s, v19.4s, v16.4s
    zip1 v17.4s, v18.4s, v18.4s
    zip2 v29.4s, v18.4s, v18.4s
    mls v12.4s, v17.4s, v28.4s
    mls v13.4s, v29.4s, v28.4s
    zip1 v17.4s, v19.4s, v19.4s
    zip2 v29.4s, v19.4s, v19.4s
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
    ldur q12, [x1, #185]
    ldur q13, [x1, #181]
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v2.4s, v14.4s, v31.4s
    ldur q12, [x2, #185]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v3.4s, v14.4s, v31.4s
    ldur q12, [x10, #56]
    ldur q13, [x10, #60]
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v4.4s, v14.4s, v31.4s
    ldur q12, [x11, #56]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v5.4s, v14.4s, v31.4s
    ldur q12, [x10, #184]
    ldur q13, [x10, #188]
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
    ldur q12, [x12, #186]
    ldur q13, [x12, #182]
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v10.4s, v14.4s, v31.4s
    ldur q12, [x13, #186]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v11.4s, v14.4s, v31.4s
    stp q0, q1, [x4, #-160]
    stp q6, q7, [x4, #128]
    sub v16.4s, v6.4s, v0.4s
    sub v17.4s, v7.4s, v1.4s
    stp q16, q17, [x4, #416]
    stp q2, q3, [x5, #-160]
    stp q8, q9, [x5, #128]
    sub v16.4s, v8.4s, v2.4s
    sub v17.4s, v9.4s, v3.4s
    stp q16, q17, [x5, #416]
    stp q4, q5, [x6, #-160]
    stp q10, q11, [x6, #128]
    sub v16.4s, v10.4s, v4.4s
    sub v17.4s, v11.4s, v5.4s
    stp q16, q17, [x6, #416]
    sub v12.4s, v2.4s, v0.4s
    sub v13.4s, v3.4s, v1.4s
    sub v14.4s, v8.4s, v6.4s
    sub v15.4s, v9.4s, v7.4s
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
    sub v12.4s, v4.4s, v2.4s
    sub v13.4s, v5.4s, v3.4s
    sub v14.4s, v10.4s, v8.4s
    sub v15.4s, v11.4s, v9.4s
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
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    uzp1 v18.4s, v12.4s, v13.4s
    uzp1 v19.4s, v14.4s, v15.4s
    sub v16.4s, v19.4s, v18.4s
    abs v18.4s, v18.4s
    abs v19.4s, v19.4s
    srshr v16.4s, v16.4s, #30
    cmgt v18.4s, v19.4s, v18.4s
    and v19.16b, v18.16b, v16.16b
    sub v18.4s, v19.4s, v16.4s
    zip1 v17.4s, v18.4s, v18.4s
    zip2 v29.4s, v18.4s, v18.4s
    mls v12.4s, v17.4s, v28.4s
    mls v13.4s, v29.4s, v28.4s
    zip1 v17.4s, v19.4s, v19.4s
    zip2 v29.4s, v19.4s, v19.4s
    mls v14.4s, v17.4s, v28.4s
    mls v15.4s, v29.4s, v28.4s
    stp q12, q13, [x9, #-160]
    stp q14, q15, [x9, #128]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x9, #416]
    ldur q12, [x1, #71]
    ldur q13, [x1, #67]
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
    ldur q12, [x1, #198]
    ldur q13, [x1, #202]
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v2.4s, v14.4s, v31.4s
    ldur q12, [x2, #198]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v3.4s, v14.4s, v31.4s
    ldur q12, [x10, #70]
    ldur q13, [x10, #74]
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v4.4s, v14.4s, v31.4s
    ldur q12, [x11, #70]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v5.4s, v14.4s, v31.4s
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
    ldur q12, [x12, #72]
    ldur q13, [x12, #68]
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
    ldur q12, [x12, #199]
    ldur q13, [x12, #203]
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v10.4s, v14.4s, v31.4s
    ldur q12, [x13, #199]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v11.4s, v14.4s, v31.4s
    stp q0, q1, [x4, #-128]
    stp q6, q7, [x4, #160]
    sub v16.4s, v6.4s, v0.4s
    sub v17.4s, v7.4s, v1.4s
    stp q16, q17, [x4, #448]
    stp q2, q3, [x5, #-128]
    stp q8, q9, [x5, #160]
    sub v16.4s, v8.4s, v2.4s
    sub v17.4s, v9.4s, v3.4s
    stp q16, q17, [x5, #448]
    stp q4, q5, [x6, #-128]
    stp q10, q11, [x6, #160]
    sub v16.4s, v10.4s, v4.4s
    sub v17.4s, v11.4s, v5.4s
    stp q16, q17, [x6, #448]
    sub v12.4s, v2.4s, v0.4s
    sub v13.4s, v3.4s, v1.4s
    sub v14.4s, v8.4s, v6.4s
    sub v15.4s, v9.4s, v7.4s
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
    sub v12.4s, v4.4s, v2.4s
    sub v13.4s, v5.4s, v3.4s
    sub v14.4s, v10.4s, v8.4s
    sub v15.4s, v11.4s, v9.4s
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
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    uzp1 v18.4s, v12.4s, v13.4s
    uzp1 v19.4s, v14.4s, v15.4s
    sub v16.4s, v19.4s, v18.4s
    abs v18.4s, v18.4s
    abs v19.4s, v19.4s
    srshr v16.4s, v16.4s, #30
    cmgt v18.4s, v19.4s, v18.4s
    and v19.16b, v18.16b, v16.16b
    sub v18.4s, v19.4s, v16.4s
    zip1 v17.4s, v18.4s, v18.4s
    zip2 v29.4s, v18.4s, v18.4s
    mls v12.4s, v17.4s, v28.4s
    mls v13.4s, v29.4s, v28.4s
    zip1 v17.4s, v19.4s, v19.4s
    zip2 v29.4s, v19.4s, v19.4s
    mls v14.4s, v17.4s, v28.4s
    mls v15.4s, v29.4s, v28.4s
    stp q12, q13, [x9, #-128]
    stp q14, q15, [x9, #160]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x9, #448]
    ldur q12, [x1, #84]
    ldur q13, [x1, #88]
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
    ldur q12, [x1, #212]
    ldur q13, [x1, #216]
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v2.4s, v14.4s, v31.4s
    ldur q12, [x2, #212]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v3.4s, v14.4s, v31.4s
    ldur q12, [x10, #86]
    ldur q13, [x10, #82]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v4.4s, v14.4s, v31.4s
    ldur q12, [x11, #86]
    ldur q13, [x11, #82]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v5.4s, v14.4s, v31.4s
    ldur q12, [x10, #214]
    ldur q13, [x10, #210]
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
    ldur q12, [x12, #85]
    ldur q13, [x12, #89]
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
    ldur q12, [x12, #213]
    ldur q13, [x12, #217]
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v10.4s, v14.4s, v31.4s
    ldur q12, [x13, #213]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v11.4s, v14.4s, v31.4s
    stp q0, q1, [x4, #-96]
    stp q6, q7, [x4, #192]
    sub v16.4s, v6.4s, v0.4s
    sub v17.4s, v7.4s, v1.4s
    stp q16, q17, [x4, #480]
    stp q2, q3, [x5, #-96]
    stp q8, q9, [x5, #192]
    sub v16.4s, v8.4s, v2.4s
    sub v17.4s, v9.4s, v3.4s
    stp q16, q17, [x5, #480]
    stp q4, q5, [x6, #-96]
    stp q10, q11, [x6, #192]
    sub v16.4s, v10.4s, v4.4s
    sub v17.4s, v11.4s, v5.4s
    stp q16, q17, [x6, #480]
    sub v12.4s, v2.4s, v0.4s
    sub v13.4s, v3.4s, v1.4s
    sub v14.4s, v8.4s, v6.4s
    sub v15.4s, v9.4s, v7.4s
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
    sub v12.4s, v4.4s, v2.4s
    sub v13.4s, v5.4s, v3.4s
    sub v14.4s, v10.4s, v8.4s
    sub v15.4s, v11.4s, v9.4s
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
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    uzp1 v18.4s, v12.4s, v13.4s
    uzp1 v19.4s, v14.4s, v15.4s
    sub v16.4s, v19.4s, v18.4s
    abs v18.4s, v18.4s
    abs v19.4s, v19.4s
    srshr v16.4s, v16.4s, #30
    cmgt v18.4s, v19.4s, v18.4s
    and v19.16b, v18.16b, v16.16b
    sub v18.4s, v19.4s, v16.4s
    zip1 v17.4s, v18.4s, v18.4s
    zip2 v29.4s, v18.4s, v18.4s
    mls v12.4s, v17.4s, v28.4s
    mls v13.4s, v29.4s, v28.4s
    zip1 v17.4s, v19.4s, v19.4s
    zip2 v29.4s, v19.4s, v19.4s
    mls v14.4s, v17.4s, v28.4s
    mls v15.4s, v29.4s, v28.4s
    stp q12, q13, [x9, #-96]
    stp q14, q15, [x9, #192]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x9, #480]
    ldur q12, [x1, #98]
    ldur q13, [x1, #102]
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
    ldur q12, [x1, #228]
    ldur q13, [x1, #224]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v2.4s, v14.4s, v31.4s
    ldur q12, [x2, #228]
    ldur q13, [x2, #224]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v3.4s, v14.4s, v31.4s
    ldur q12, [x10, #100]
    ldur q13, [x10, #96]
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v4.4s, v14.4s, v31.4s
    ldur q12, [x11, #100]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v5.4s, v14.4s, v31.4s
    ldur q12, [x10, #227]
    ldur q13, [x10, #231]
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
    ldur q12, [x12, #99]
    ldur q13, [x12, #103]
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
    ldur q12, [x12, #229]
    ldur q13, [x12, #225]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v10.4s, v14.4s, v31.4s
    ldur q12, [x13, #229]
    ldur q13, [x13, #225]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v11.4s, v14.4s, v31.4s
    stp q0, q1, [x4, #-64]
    stp q6, q7, [x4, #224]
    sub v16.4s, v6.4s, v0.4s
    sub v17.4s, v7.4s, v1.4s
    stp q16, q17, [x4, #512]
    stp q2, q3, [x5, #-64]
    stp q8, q9, [x5, #224]
    sub v16.4s, v8.4s, v2.4s
    sub v17.4s, v9.4s, v3.4s
    stp q16, q17, [x5, #512]
    stp q4, q5, [x6, #-64]
    stp q10, q11, [x6, #224]
    sub v16.4s, v10.4s, v4.4s
    sub v17.4s, v11.4s, v5.4s
    stp q16, q17, [x6, #512]
    sub v12.4s, v2.4s, v0.4s
    sub v13.4s, v3.4s, v1.4s
    sub v14.4s, v8.4s, v6.4s
    sub v15.4s, v9.4s, v7.4s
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
    sub v12.4s, v4.4s, v2.4s
    sub v13.4s, v5.4s, v3.4s
    sub v14.4s, v10.4s, v8.4s
    sub v15.4s, v11.4s, v9.4s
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
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    uzp1 v18.4s, v12.4s, v13.4s
    uzp1 v19.4s, v14.4s, v15.4s
    sub v16.4s, v19.4s, v18.4s
    abs v18.4s, v18.4s
    abs v19.4s, v19.4s
    srshr v16.4s, v16.4s, #30
    cmgt v18.4s, v19.4s, v18.4s
    and v19.16b, v18.16b, v16.16b
    sub v18.4s, v19.4s, v16.4s
    zip1 v17.4s, v18.4s, v18.4s
    zip2 v29.4s, v18.4s, v18.4s
    mls v12.4s, v17.4s, v28.4s
    mls v13.4s, v29.4s, v28.4s
    zip1 v17.4s, v19.4s, v19.4s
    zip2 v29.4s, v19.4s, v19.4s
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
    ldur q12, [x1, #242]
    ldur q13, [x1, #238]
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v2.4s, v14.4s, v31.4s
    ldur q12, [x2, #242]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v3.4s, v14.4s, v31.4s
    ldur q12, [x10, #113]
    ldur q13, [x10, #117]
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v4.4s, v14.4s, v31.4s
    ldur q12, [x11, #113]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v5.4s, v14.4s, v31.4s
    ldur q12, [x10, #241]
    ldur q13, [x10, #245]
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
    ldur q12, [x12, #240]
    ext v12.16b, v12.16b, v30.16b, #3
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v10.4s, v14.4s, v31.4s
    ldur q12, [x13, #240]
    ext v12.16b, v12.16b, v30.16b, #3
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v11.4s, v14.4s, v31.4s
    stp q0, q1, [x4, #-32]
    stp q6, q7, [x4, #256]
    sub v16.4s, v6.4s, v0.4s
    sub v17.4s, v7.4s, v1.4s
    stp q16, q17, [x4, #544]
    stp q2, q3, [x5, #-32]
    stp q8, q9, [x5, #256]
    sub v16.4s, v8.4s, v2.4s
    sub v17.4s, v9.4s, v3.4s
    stp q16, q17, [x5, #544]
    stp q4, q5, [x6, #-32]
    stp q10, q11, [x6, #256]
    sub v16.4s, v10.4s, v4.4s
    sub v17.4s, v11.4s, v5.4s
    stp q16, q17, [x6, #544]
    sub v12.4s, v2.4s, v0.4s
    sub v13.4s, v3.4s, v1.4s
    sub v14.4s, v8.4s, v6.4s
    sub v15.4s, v9.4s, v7.4s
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
    sub v12.4s, v4.4s, v2.4s
    sub v13.4s, v5.4s, v3.4s
    sub v14.4s, v10.4s, v8.4s
    sub v15.4s, v11.4s, v9.4s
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
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    uzp1 v18.4s, v12.4s, v13.4s
    uzp1 v19.4s, v14.4s, v15.4s
    sub v16.4s, v19.4s, v18.4s
    abs v18.4s, v18.4s
    abs v19.4s, v19.4s
    srshr v16.4s, v16.4s, #30
    cmgt v18.4s, v19.4s, v18.4s
    and v19.16b, v18.16b, v16.16b
    sub v18.4s, v19.4s, v16.4s
    zip1 v17.4s, v18.4s, v18.4s
    zip2 v29.4s, v18.4s, v18.4s
    mls v12.4s, v17.4s, v28.4s
    mls v13.4s, v29.4s, v28.4s
    zip1 v17.4s, v19.4s, v19.4s
    zip2 v29.4s, v19.4s, v19.4s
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
    ldp q2, q11, [x3, #-32]
    ldp q5, q7, [x3, #-224]
    ldp q6, q8, [x3, #-192]
    ldp q12, q9, [x3, #-160]
    ldp q13, q10, [x3, #-128]
    ldp q14, q16, [x3, #-96]
    ldp q15, q17, [x3, #-64]
    addp v18.4s, v0.4s, v3.4s
    addp v19.4s, v1.4s, v4.4s
    addp v26.4s, v2.4s, v11.4s
    addp v20.4s, v5.4s, v7.4s
    addp v21.4s, v6.4s, v8.4s
    addp v22.4s, v12.4s, v9.4s
    addp v23.4s, v13.4s, v10.4s
    addp v24.4s, v14.4s, v16.4s
    addp v25.4s, v15.4s, v17.4s
    stp q18, q19, [x3, #-144]
    stp q20, q21, [x3, #-112]
    stp q22, q23, [x3, #-80]
    stp q24, q25, [x3, #-48]
    stur q26, [x3, #-16]
    ext v18.16b, v0.16b, v0.16b, #8
    ldp w4, w5, [x3, #-144]
    smull2 v19.2d, v18.4s, v3.4s
    smull v20.2d, v1.2s, v4.2s
    ldp w10, w11, [x3, #-136]
    ext v21.16b, v1.16b, v1.16b, #8
    smull v22.2d, v0.2s, v3.2s
    ext v23.16b, v1.16b, v5.16b, #8
    ldp w6, w7, [x3, #-128]
    smull2 v24.2d, v1.4s, v7.4s
    smlal v19.2d, v18.2s, v3.2s
    ldp w12, w13, [x3, #-120]
    smull v18.2d, v18.2s, v4.2s
    smlal v20.2d, v21.2s, v7.2s
    smlal2 v20.2d, v23.4s, v4.4s
    ldp w8, w9, [x3, #-112]
    smull v25.2d, v0.2s, v4.2s
    sub v26.4s, v0.4s, v23.4s
    smlal2 v18.2d, v21.4s, v3.4s
    ldp w14, w15, [x3, #-104]
    smlal2 v18.2d, v1.4s, v4.4s
    ext v27.16b, v4.16b, v7.16b, #8
    smull x16, w4, w10
    ext v28.16b, v4.16b, v4.16b, #8
    smlal v24.2d, v5.2s, v7.2s
    sub v21.4s, v21.4s, v5.4s
    smull x17, w4, w11
    sub v28.4s, v28.4s, v7.4s
    smlal2 v25.2d, v0.4s, v3.4s
    sub v29.4s, v3.4s, v27.4s
    smull x19, w4, w12
    add v30.2d, v19.2d, v20.2d
    add v31.2d, v22.2d, v18.2d
    smull x20, w4, w13
    smlsl2 v18.2d, v26.4s, v28.4s
    smlsl2 v18.2d, v21.4s, v29.4s
    smlsl2 v20.2d, v21.4s, v28.4s
    smull x21, w4, w14
    smlal2 v24.2d, v5.4s, v4.4s
    ext v21.16b, v21.16b, v26.16b, #8
    smull2 v28.2d, v21.4s, v28.4s
    smull x22, w4, w15
    smlsl v31.2d, v26.2s, v29.2s
    smlal v25.2d, v1.2s, v3.2s
    smaddl x17, w5, w10, x17
    ext v29.16b, v29.16b, v29.16b, #8
    smull2 v23.2d, v23.4s, v7.4s
    stp q22, q19, [x0, #-368]
    smaddl x19, w5, w11, x19
    smlsl v30.2d, v26.2s, v29.2s
    smlsl2 v30.2d, v26.4s, v29.4s
    smull2 v19.2d, v12.4s, v10.4s
    smaddl x20, w5, w12, x20
    smull v22.2d, v6.2s, v9.2s
    ext v29.16b, v29.16b, v29.16b, #8
    smaddl x21, w5, w13, x21
    sub v28.2d, v24.2d, v28.2d
    add v28.2d, v25.2d, v28.2d
    smlsl v28.2d, v21.2s, v29.2s
    smaddl x22, w5, w14, x22
    smlsl2 v28.2d, v26.4s, v29.4s
    smlal2 v23.2d, v5.4s, v27.4s
    ext v27.16b, v9.16b, v10.16b, #8
    smull x23, w5, w15
    smull2 v29.2d, v5.4s, v7.4s
    ext v26.16b, v12.16b, v13.16b, #8
    smaddl x19, w6, w10, x19
    stp q25, q31, [x0, #-336]
    smlal v19.2d, v13.2s, v10.2s
    smlal2 v22.2d, v6.4s, v8.4s
    smaddl x20, w6, w11, x20
    ext v31.16b, v6.16b, v6.16b, #8
    sub v25.4s, v8.4s, v27.4s
    smlal v22.2d, v12.2s, v8.2s
    smaddl x21, w6, w12, x21
    smlal2 v29.2d, v31.4s, v8.4s
    sub v21.4s, v6.4s, v26.4s
    smaddl x22, w6, w13, x22
    smlal v29.2d, v31.2s, v8.2s
    smull v31.2d, v31.2s, v9.2s
    stp q30, q28, [x0, #-304]
    smaddl x23, w6, w14, x23
    ext v28.16b, v6.16b, v12.16b, #8
    smlal v23.2d, v6.2s, v8.2s
    smull x24, w6, w15
    add v24.2d, v24.2d, v22.2d
    smull v30.2d, v12.2s, v9.2s
    smlal2 v19.2d, v13.4s, v9.4s
    smaddl x20, w7, w10, x20
    smlal2 v31.2d, v28.4s, v8.4s
    add v20.2d, v20.2d, v29.2d
    add v18.2d, v18.2d, v23.2d
    smaddl x21, w7, w11, x21
    smlal2 v31.2d, v12.4s, v9.4s
    smlal v30.2d, v26.2s, v10.2s
    smaddl x22, w7, w12, x22
    sub v28.4s, v28.4s, v13.4s
    smlal2 v30.2d, v26.4s, v9.4s
    add v22.2d, v22.2d, v19.2d
    smaddl x23, w7, w13, x23
    add v23.2d, v23.2d, v31.2d
    smlsl2 v31.2d, v28.4s, v25.4s
    smlsl2 v22.2d, v21.4s, v25.4s
    smaddl x24, w7, w14, x24
    smlsl v23.2d, v21.2s, v25.2s
    add v29.2d, v29.2d, v30.2d
    smull x25, w7, w15
    smull2 v26.2d, v26.4s, v10.4s
    stp q24, q23, [x0, #-240]
    ext v23.16b, v28.16b, v21.16b, #8
    smaddl x21, w8, w10, x21
    smlsl v22.2d, v23.2s, v25.2s
    smlsl2 v29.2d, v23.4s, v25.4s
    smlsl v29.2d, v28.2s, v25.2s
    smaddl x22, w8, w11, x22
    stp q18, q20, [x0, #-272]
    smull v20.2d, v14.2s, v17.2s
    smaddl x23, w8, w12, x23
    smlal2 v26.2d, v13.4s, v27.4s
    sub v0.4s, v0.4s, v6.4s
    smlal v26.2d, v14.2s, v16.2s
    smaddl x24, w8, w13, x24
    smull2 v27.2d, v13.4s, v10.4s
    ext v18.16b, v9.16b, v9.16b, #8
    sub v18.4s, v18.4s, v10.4s
    smaddl x25, w8, w14, x25
    smlsl2 v22.2d, v23.4s, v18.4s
    smlsl2 v31.2d, v21.4s, v18.4s
    smull x26, w8, w15
    sub v1.4s, v1.4s, v12.4s
    smlal2 v20.2d, v14.4s, v16.4s
    stp q29, q22, [x0, #-208]
    smaddl x22, w9, w10, x22
    smlal v20.2d, v15.2s, v16.2s
    smull2 v22.2d, v15.4s, v11.4s
    ext v29.16b, v16.16b, v17.16b, #8
    smaddl x23, w9, w11, x23
    smlsl2 v30.2d, v28.4s, v18.4s
    ext v18.16b, v14.16b, v15.16b, #8
    smaddl x24, w9, w12, x24
    smlal v27.2d, v14.2s, v29.2s
    smlal v27.2d, v18.2s, v16.2s
    ext v28.16b, v15.16b, v2.16b, #8
    smaddl x25, w9, w13, x25
    ext v21.16b, v17.16b, v11.16b, #8
    smull2 v23.2d, v14.4s, v29.4s
    smlal2 v22.2d, v28.4s, v21.4s
    smaddl x26, w9, w14, x26
    sub v5.4s, v5.4s, v13.4s
    smlal2 v22.2d, v2.4s, v17.4s
    smull x27, w9, w15
    add v31.2d, v31.2d, v26.2d
    smlal2 v23.2d, v18.4s, v16.4s
    smull2 v25.2d, v18.4s, v29.4s
    stp x16, x17, [x0, #192]
    sub v3.4s, v3.4s, v8.4s
    sub v8.4s, v8.4s, v16.4s
    stp x19, x20, [x0, #208]
    smlal2 v23.2d, v15.4s, v17.4s
    sub v7.4s, v7.4s, v10.4s
    add v19.2d, v19.2d, v20.2d
    stp x21, x22, [x0, #224]
    smull2 v24.2d, v28.4s, v11.4s
    smlal2 v25.2d, v15.4s, v21.4s
    smlal2 v25.2d, v28.4s, v17.4s
    ldp w4, w5, [x3, #-96]
    add v20.2d, v20.2d, v22.2d
    smlal2 v24.2d, v2.4s, v21.4s
    ldp w10, w11, [x3, #-88]
    add v26.2d, v26.2d, v23.2d
    sub v4.4s, v4.4s, v9.4s
    sub v28.4s, v14.4s, v28.4s
    ldp w6, w7, [x3, #-80]
    sub v21.4s, v16.4s, v21.4s
    smull2 v16.2d, v2.4s, v11.4s
    add v23.2d, v23.2d, v24.2d
    ldp w12, w13, [x3, #-72]
    sub v18.4s, v18.4s, v2.4s
    add v30.2d, v30.2d, v27.2d
    ldp w8, w9, [x3, #-64]
    smlsl v26.2d, v28.2s, v21.2s
    sub v29.4s, v29.4s, v11.4s
    smlsl2 v23.2d, v18.4s, v21.4s
    ldp w14, w15, [x3, #-56]
    add v27.2d, v27.2d, v25.2d
    smlsl2 v20.2d, v28.4s, v21.4s
    ext v21.16b, v29.16b, v21.16b, #8
    smaddl x23, w4, w10, x23
    smlsl2 v20.2d, v18.4s, v21.4s
    sub v14.4s, v6.4s, v14.4s
    smaddl x24, w4, w11, x24
    sub v15.4s, v12.4s, v15.4s
    smlsl v27.2d, v28.2s, v29.2s
    smlsl2 v27.2d, v28.4s, v21.4s
    smaddl x25, w4, w12, x25
    stp q22, q24, [x0, #144]
    ldp q12, q6, [x0, #-240]
    add v22.2d, v19.2d, v22.2d
    smaddl x26, w4, w13, x26
    smlsl2 v23.2d, v28.4s, v29.4s
    sub v11.4s, v10.4s, v11.4s
    smaddl x27, w4, w14, x27
    sub v17.4s, v9.4s, v17.4s
    ldp q9, q10, [x0, #-208]
    add v12.2d, v12.2d, v22.2d
    smull x28, w4, w15
    smlsl v20.2d, v28.2s, v21.2s
    add v25.2d, v25.2d, v16.2d
    smlsl v12.2d, v14.2s, v17.2s
    smaddl x24, w5, w10, x24
    str q16, [x0, #176]
    smlsl2 v22.2d, v15.4s, v11.4s
    smaddl x25, w5, w11, x25
    sub v2.4s, v13.4s, v2.4s
    smlsl2 v12.2d, v14.4s, v8.4s
    add v16.2d, v27.2d, v16.2d
    smaddl x26, w5, w12, x26
    smlsl v12.2d, v15.2s, v8.2s
    smlsl v22.2d, v2.2s, v11.2s
    add v10.2d, v20.2d, v10.2d
    smaddl x27, w5, w13, x27
    smlsl2 v25.2d, v18.4s, v29.4s
    ext v29.16b, v14.16b, v14.16b, #8
    smaddl x28, w5, w14, x28
    ldp q18, q13, [x0, #-272]
    smlsl2 v22.2d, v2.4s, v17.4s
    add v9.2d, v9.2d, v16.2d
    smull x16, w5, w15
    smlsl2 v16.2d, v2.4s, v11.4s
    ext v21.16b, v15.16b, v15.16b, #8
    smaddl x25, w6, w10, x25
    smlsl2 v10.2d, v29.4s, v11.4s
    stp q23, q25, [x0, #112]
    smlsl v10.2d, v29.2s, v11.2s
    smaddl x26, w6, w11, x26
    add v25.2d, v30.2d, v25.2d
    str q20, [x0, #96]
    smlsl2 v10.2d, v21.4s, v17.4s
    smaddl x27, w6, w12, x27
    ext v28.16b, v2.16b, v2.16b, #8
    smlsl v10.2d, v21.2s, v17.2s
    smaddl x28, w6, w13, x28
    add v23.2d, v31.2d, v23.2d
    smlsl v9.2d, v14.2s, v11.2s
    add v13.2d, v13.2d, v25.2d
    smaddl x16, w6, w14, x16
    smlsl2 v9.2d, v14.4s, v17.4s
    add v18.2d, v18.2d, v23.2d
    smlsl2 v23.2d, v14.4s, v11.4s
    smull x17, w6, w15
    add v24.2d, v26.2d, v24.2d
    smlsl2 v10.2d, v28.4s, v8.4s
    smaddl x26, w7, w10, x26
    smlsl2 v13.2d, v29.4s, v8.4s
    add v6.2d, v6.2d, v24.2d
    smlsl v23.2d, v15.2s, v11.2s
    smaddl x27, w7, w11, x27
    smlsl v9.2d, v15.2s, v17.2s
    smlsl2 v24.2d, v28.4s, v11.4s
    smlsl v24.2d, v28.2s, v11.2s
    smaddl x28, w7, w12, x28
    smlsl2 v9.2d, v15.4s, v8.4s
    smlsl2 v25.2d, v21.4s, v11.4s
    smaddl x16, w7, w13, x16
    smlsl v25.2d, v21.2s, v11.2s
    smlsl v13.2d, v29.2s, v8.2s
    stp q24, q16, [x0, #64]
    smaddl x17, w7, w14, x17
    add v11.4s, v7.4s, v11.4s
    smlsl2 v23.2d, v15.4s, v17.4s
    add v15.4s, v1.4s, v15.4s
    smull x19, w7, w15
    smlsl v23.2d, v2.2s, v17.2s
    smlsl v18.2d, v14.2s, v8.2s
    smaddl x27, w8, w10, x27
    smlsl v10.2d, v28.2s, v8.2s
    add v14.4s, v0.4s, v14.4s
    smlsl2 v23.2d, v2.4s, v8.4s
    smaddl x28, w8, w11, x28
    ext v16.16b, v15.16b, v15.16b, #8
    smlsl2 v6.2d, v29.4s, v17.4s
    ext v24.16b, v14.16b, v14.16b, #8
    smaddl x16, w8, w12, x16
    smlsl2 v25.2d, v28.4s, v17.4s
    smlsl v25.2d, v28.2s, v17.2s
    smaddl x17, w8, w13, x17
    smlsl v6.2d, v29.2s, v17.2s
    add v17.4s, v4.4s, v17.4s
    stp q10, q23, [x0, #0]
    smaddl x19, w8, w14, x19
    smlsl v27.2d, v14.2s, v11.2s
    smlsl v9.2d, v2.2s, v8.2s
    stp q25, q22, [x0, #32]
    smull x20, w8, w15
    smlsl2 v20.2d, v24.4s, v11.4s
    add v2.4s, v5.4s, v2.4s
    smaddl x28, w9, w10, x28
    smlsl v19.2d, v14.2s, v17.2s
    ext v22.16b, v2.16b, v2.16b, #8
    smlsl2 v26.2d, v24.4s, v17.4s
    smaddl x16, w9, w11, x16
    smlsl v26.2d, v24.2s, v17.2s
    smlsl2 v9.2d, v2.4s, v11.4s
    smaddl x17, w9, w12, x17
    stur q9, [x0, #-16]
    smlsl v20.2d, v24.2s, v11.2s
    smlsl2 v18.2d, v14.4s, v11.4s
    smaddl x19, w9, w13, x19
    add v9.4s, v3.4s, v8.4s
    smlsl2 v27.2d, v14.4s, v17.4s
    smlsl2 v20.2d, v16.4s, v17.4s
    smaddl x20, w9, w14, x20
    smlsl2 v6.2d, v21.4s, v8.4s
    ldp q25, q23, [x0, #-304]
    smull x21, w9, w15
    smlsl v20.2d, v16.2s, v17.2s
    smlsl v18.2d, v15.2s, v11.2s
    smlsl2 v12.2d, v15.4s, v11.4s
    stp x23, x24, [x0, #240]
    smlsl v6.2d, v21.2s, v8.2s
    smlsl v27.2d, v15.2s, v17.2s
    smlsl2 v13.2d, v16.4s, v11.4s
    stp x25, x26, [x0, #256]
    smlsl v12.2d, v2.2s, v11.2s
    smlsl2 v12.2d, v2.4s, v17.4s
    stp x27, x28, [x0, #272]
    smlsl2 v18.2d, v15.4s, v17.4s
    smlsl2 v30.2d, v24.4s, v9.4s
    smlsl2 v6.2d, v22.4s, v11.4s
    ldp w4, w5, [x3, #-48]
    ldp q8, q21, [x0, #-208]
    smlsl v6.2d, v22.2s, v11.2s
    stp q12, q6, [x0, #-48]
    ldp w10, w11, [x3, #-40]
    ldp q6, q12, [x0, #-272]
    smlsl2 v20.2d, v22.4s, v9.4s
    ldp w6, w7, [x3, #-32]
    smlsl v20.2d, v22.2s, v9.2s
    smlsl v18.2d, v2.2s, v17.2s
    smlsl2 v19.2d, v14.4s, v9.4s
    ldp w12, w13, [x3, #-24]
    smlsl2 v26.2d, v16.4s, v9.4s
    smlsl2 v18.2d, v2.4s, v9.4s
    smlsl2 v27.2d, v15.4s, v9.4s
    ldp w8, w9, [x3, #-16]
    ldp q10, q29, [x0, #-240]
    smlsl v27.2d, v2.2s, v9.2s
    ldp w14, w15, [x3, #-8]
    ldp q2, q28, [x0, #-336]
    smlsl v26.2d, v16.2s, v9.2s
    smlsl v30.2d, v24.2s, v9.2s
    smaddl x16, w4, w10, x16
    smlsl v31.2d, v14.2s, v9.2s
    add v8.2d, v25.2d, v8.2d
    smlsl v19.2d, v15.2s, v9.2s
    smaddl x17, w4, w11, x17
    smlsl v13.2d, v16.2s, v11.2s
    add v21.2d, v23.2d, v21.2d
    smaddl x19, w4, w12, x19
    add v27.2d, v27.2d, v8.2d
    smlsl2 v13.2d, v22.4s, v17.4s
    smlsl v13.2d, v22.2s, v17.2s
    smaddl x20, w4, w13, x20
    stp q18, q13, [x0, #-80]
    ldp q13, q18, [x0, #-368]
    ext v17.16b, v0.16b, v0.16b, #8
    smaddl x21, w4, w14, x21
    add v20.2d, v20.2d, v21.2d
    smlsl v8.2d, v0.2s, v7.2s
    smull x22, w4, w15
    smlsl2 v8.2d, v0.4s, v4.4s
    smlsl2 v27.2d, v5.4s, v7.4s
    add v29.2d, v28.2d, v29.2d
    smaddl x17, w5, w10, x17
    add v10.2d, v2.2d, v10.2d
    smlsl v8.2d, v1.2s, v4.2s
    smaddl x19, w5, w11, x19
    add v19.2d, v19.2d, v10.2d
    smlsl v10.2d, v0.2s, v4.2s
    add v26.2d, v26.2d, v29.2d
    smaddl x20, w5, w12, x20
    smlsl2 v29.2d, v17.4s, v4.4s
    add v6.2d, v13.2d, v6.2d
    ext v13.16b, v1.16b, v1.16b, #8
    smaddl x21, w5, w13, x21
    smlsl2 v10.2d, v0.4s, v3.4s
    smlsl2 v19.2d, v1.4s, v7.4s
    smaddl x22, w5, w14, x22
    add v12.2d, v18.2d, v12.2d
    smlsl v10.2d, v1.2s, v3.2s
    smlsl2 v21.2d, v17.4s, v7.4s
    smaddl x19, w6, w10, x19
    smlsl v19.2d, v5.2s, v7.2s
    add v30.2d, v30.2d, v12.2d
    smlsl v29.2d, v17.2s, v4.2s
    smaddl x20, w6, w11, x20
    add v31.2d, v31.2d, v6.2d
    ext v18.16b, v5.16b, v5.16b, #8
    smaddl x21, w6, w12, x21
    smlsl v21.2d, v17.2s, v7.2s
    smlsl2 v31.2d, v0.4s, v7.4s
    smlsl2 v29.2d, v13.4s, v3.4s
    smaddl x22, w6, w13, x22
    smlsl2 v21.2d, v13.4s, v4.4s
    smlsl2 v30.2d, v13.4s, v7.4s
    smlsl2 v8.2d, v1.4s, v3.4s
    smaddl x20, w7, w10, x20
    smlsl v21.2d, v13.2s, v4.2s
    smlsl v30.2d, v13.2s, v7.2s
    smaddl x21, w7, w11, x21
    smlsl2 v12.2d, v17.4s, v3.4s
    smlsl v6.2d, v0.2s, v3.2s
    smlsl2 v30.2d, v18.4s, v4.4s
    smaddl x22, w7, w12, x22
    smlsl v12.2d, v17.2s, v3.2s
    stp q6, q12, [x0, #-272]
    smlsl v30.2d, v18.2s, v4.2s
    smaddl x21, w8, w10, x21
    smlsl v31.2d, v1.2s, v7.2s
    smlsl2 v31.2d, v1.4s, v4.4s
    smaddl x22, w8, w11, x22
    smlsl v31.2d, v5.2s, v4.2s
    smlsl2 v21.2d, v18.4s, v3.4s
    smlsl2 v26.2d, v18.4s, v7.4s
    smaddl x22, w9, w10, x22
    stp q27, q20, [x0, #-112]
    smlsl v21.2d, v18.2s, v3.2s
    smlsl2 v31.2d, v5.4s, v3.4s
    stp x16, x17, [x0, #288]
    stp q31, q30, [x0, #-176]
    smlsl2 v19.2d, v5.4s, v4.4s
    stp x19, x20, [x0, #304]
    smlsl v26.2d, v18.2s, v7.2s
    stp q19, q26, [x0, #-144]
    smlsl v29.2d, v13.2s, v3.2s
    stp x21, x22, [x0, #320]
    stp q10, q29, [x0, #-240]
    smlsl v8.2d, v5.2s, v3.2s
    stp q8, q21, [x0, #-208]
    ldp q0, q1, [x3, #-144]
    ldp q2, q3, [x3, #-112]
    ldp q4, q5, [x3, #-80]
    ldp q6, q7, [x3, #-48]
    ldur q8, [x3, #-16]
    ldp q9, q10, [x0, #192]
    ldp q11, q12, [x0, #224]
    ldp q13, q14, [x0, #256]
    ldp q15, q16, [x0, #288]
    ldr q17, [x0, #320]
    trn1 v22.2d, v6.2d, v7.2d
    ext v24.16b, v22.16b, v8.16b, #4
    ushr v25.2d, v8.2d, #32
    smull v18.2d, v25.2s, v6.s[3]
    smlal v18.2d, v8.2s, v7.s[2]
    smlal2 v18.2d, v24.4s, v7.s[3]
    smlal v18.2d, v7.2s, v8.s[2]
    smlal v18.2d, v24.2s, v8.s[3]
    smull v19.2d, v25.2s, v7.s[3]
    smlal v19.2d, v8.2s, v8.s[2]
    smlal2 v19.2d, v24.4s, v8.s[3]
    smull v20.2d, v25.2s, v8.s[3]
    stp q18, q19, [x0, #432]
    str q20, [x0, #464]
    add v9.2d, v9.2d, v12.2d
    add v18.2d, v18.2d, v15.2d
    add v15.2d, v15.2d, v9.2d
    add v12.2d, v12.2d, v18.2d
    add v10.2d, v10.2d, v13.2d
    add v19.2d, v19.2d, v16.2d
    add v16.2d, v16.2d, v10.2d
    add v13.2d, v13.2d, v19.2d
    add v11.2d, v11.2d, v14.2d
    add v20.2d, v20.2d, v17.2d
    add v17.2d, v17.2d, v11.2d
    add v14.2d, v14.2d, v20.2d
    sub v0.4s, v0.4s, v3.4s
    sub v1.4s, v1.4s, v4.4s
    sub v2.4s, v2.4s, v5.4s
    sub v3.4s, v3.4s, v6.4s
    sub v4.4s, v4.4s, v7.4s
    sub v5.4s, v5.4s, v8.4s
    add v6.4s, v0.4s, v3.4s
    add v7.4s, v1.4s, v4.4s
    add v8.4s, v2.4s, v5.4s
    shl v21.2d, v0.2d, #32
    trn1 v22.2d, v0.2d, v1.2d
    ext v24.16b, v22.16b, v2.16b, #4
    ushr v25.2d, v2.2d, #32
    smlsl v9.2d, v0.2s, v0.s[2]
    smlsl v9.2d, v21.2s, v0.s[3]
    smlsl v10.2d, v1.2s, v0.s[2]
    smlsl v10.2d, v24.2s, v0.s[3]
    smlsl v10.2d, v0.2s, v1.s[2]
    smlsl v10.2d, v21.2s, v1.s[3]
    smlsl v11.2d, v2.2s, v0.s[2]
    smlsl2 v11.2d, v24.4s, v0.s[3]
    smlsl v11.2d, v1.2s, v1.s[2]
    smlsl v11.2d, v24.2s, v1.s[3]
    smlsl v11.2d, v0.2s, v2.s[2]
    smlsl v11.2d, v21.2s, v2.s[3]
    smlsl v15.2d, v25.2s, v0.s[3]
    smlsl v15.2d, v2.2s, v1.s[2]
    smlsl2 v15.2d, v24.4s, v1.s[3]
    smlsl v15.2d, v1.2s, v2.s[2]
    smlsl v15.2d, v24.2s, v2.s[3]
    smlsl v16.2d, v25.2s, v1.s[3]
    smlsl v16.2d, v2.2s, v2.s[2]
    smlsl2 v16.2d, v24.4s, v2.s[3]
    smlsl v17.2d, v25.2s, v2.s[3]
    shl v21.2d, v6.2d, #32
    trn1 v22.2d, v6.2d, v7.2d
    ext v24.16b, v22.16b, v8.16b, #4
    ushr v25.2d, v8.2d, #32
    smlsl v15.2d, v6.2s, v6.s[2]
    smlsl v15.2d, v21.2s, v6.s[3]
    smlsl v16.2d, v7.2s, v6.s[2]
    smlsl v16.2d, v24.2s, v6.s[3]
    smlsl v16.2d, v6.2s, v7.s[2]
    smlsl v16.2d, v21.2s, v7.s[3]
    smlsl v17.2d, v8.2s, v6.s[2]
    smlsl2 v17.2d, v24.4s, v6.s[3]
    smlsl v17.2d, v7.2s, v7.s[2]
    smlsl v17.2d, v24.2s, v7.s[3]
    smlsl v17.2d, v6.2s, v8.s[2]
    smlsl v17.2d, v21.2s, v8.s[3]
    smlsl v12.2d, v25.2s, v6.s[3]
    smlsl v12.2d, v8.2s, v7.s[2]
    smlsl2 v12.2d, v24.4s, v7.s[3]
    smlsl v12.2d, v7.2s, v8.s[2]
    smlsl v12.2d, v24.2s, v8.s[3]
    smlsl v13.2d, v25.2s, v7.s[3]
    smlsl v13.2d, v8.2s, v8.s[2]
    smlsl2 v13.2d, v24.4s, v8.s[3]
    smlsl v14.2d, v25.2s, v8.s[3]
    shl v21.2d, v3.2d, #32
    trn1 v22.2d, v3.2d, v4.2d
    ext v24.16b, v22.16b, v5.16b, #4
    ushr v25.2d, v5.2d, #32
    smlsl v12.2d, v3.2s, v3.s[2]
    smlsl v12.2d, v21.2s, v3.s[3]
    smlsl v13.2d, v4.2s, v3.s[2]
    smlsl v13.2d, v24.2s, v3.s[3]
    smlsl v13.2d, v3.2s, v4.s[2]
    smlsl v13.2d, v21.2s, v4.s[3]
    smlsl v14.2d, v5.2s, v3.s[2]
    smlsl2 v14.2d, v24.4s, v3.s[3]
    smlsl v14.2d, v4.2s, v4.s[2]
    smlsl v14.2d, v24.2s, v4.s[3]
    smlsl v14.2d, v3.2s, v5.s[2]
    smlsl v14.2d, v21.2s, v5.s[3]
    smlsl v18.2d, v25.2s, v3.s[3]
    smlsl v18.2d, v5.2s, v4.s[2]
    smlsl2 v18.2d, v24.4s, v4.s[3]
    smlsl v18.2d, v4.2s, v5.s[2]
    smlsl v18.2d, v24.2s, v5.s[3]
    smlsl v19.2d, v25.2s, v4.s[3]
    smlsl v19.2d, v5.2s, v5.s[2]
    smlsl2 v19.2d, v24.4s, v5.s[3]
    smlsl v20.2d, v25.2s, v5.s[3]
    stp q9, q10, [x0, #240]
    stp q11, q15, [x0, #272]
    stp q16, q17, [x0, #304]
    stp q12, q13, [x0, #336]
    stp q14, q18, [x0, #368]
    stp q19, q20, [x0, #400]
    add x0, x0, #848
    add x3, x3, #288
    sub x16, x3, x0
    cmp x16, #496
    b.ne .Lm4_tile_loop
    add x0, sp, #3, lsl #12
    add x0, x0, #2976
    mov x1, sp
    mov x3, #17
.Lgrid_project_pair_loop:
    ldr q0, [x1, #0]
    ldr q1, [x1, #288]
    ldr q2, [x1, #2544]
    add v1.2d, v1.2d, v2.2d
    add v0.2d, v0.2d, v1.2d
    ldr q2, [x1, #7632]
    sub v3.2d, v0.2d, v2.2d
    str q3, [x0, #288]
    ldr q3, [x1, #2832]
    ldr q4, [x1, #5088]
    add v3.2d, v3.2d, v4.2d
    add v0.2d, v3.2d, v0.2d
    ldr q4, [x1, #7920]
    ldr q5, [x1, #12720]
    add v4.2d, v4.2d, v5.2d
    sub v5.2d, v0.2d, v4.2d
    str q5, [x0, #576]
    ldr q5, [x1, #1696]
    sub v0.2d, v0.2d, v5.2d
    ldr q5, [x1, #848]
    ldr q6, [x1, #5376]
    add v5.2d, v5.2d, v6.2d
    ldr q6, [x1, #10176]
    ldr q7, [x1, #13008]
    add v6.2d, v6.2d, v7.2d
    sub v7.2d, v5.2d, v6.2d
    add v7.2d, v0.2d, v7.2d
    str q7, [x0, #864]
    ldr q7, [x1, #1984]
    ldr q8, [x1, #4240]
    add v7.2d, v7.2d, v8.2d
    ldr q8, [x1, #1136]
    ldr q9, [x1, #3392]
    add v8.2d, v8.2d, v9.2d
    add v5.2d, v8.2d, v5.2d
    sub v9.2d, v7.2d, v5.2d
    sub v0.2d, v0.2d, v9.2d
    ldr q9, [x1, #9328]
    sub v2.2d, v9.2d, v2.2d
    ldr q9, [x1, #8480]
    ldr q10, [x1, #10464]
    add v9.2d, v9.2d, v10.2d
    sub v2.2d, v2.2d, v9.2d
    add v2.2d, v0.2d, v2.2d
    str q2, [x0, #1152]
    ldr q2, [x1, #4528]
    ldr q10, [x1, #6784]
    add v2.2d, v2.2d, v10.2d
    ldr q10, [x1, #9616]
    ldr q11, [x1, #14416]
    add v10.2d, v10.2d, v11.2d
    sub v4.2d, v4.2d, v10.2d
    ldr q10, [x1, #3680]
    ldr q11, [x1, #5936]
    add v10.2d, v10.2d, v11.2d
    ldr q11, [x1, #8768]
    ldr q12, [x1, #13568]
    add v11.2d, v11.2d, v12.2d
    sub v12.2d, v10.2d, v11.2d
    sub v4.2d, v4.2d, v12.2d
    add v4.2d, v2.2d, v4.2d
    sub v0.2d, v0.2d, v4.2d
    str q0, [x0, #1440]
    ldr q0, [x1, #6224]
    add v0.2d, v0.2d, v10.2d
    ldr q4, [x1, #7072]
    sub v4.2d, v5.2d, v4.2d
    add v4.2d, v0.2d, v4.2d
    sub v2.2d, v3.2d, v2.2d
    add v2.2d, v4.2d, v2.2d
    ldr q3, [x1, #11872]
    ldr q5, [x1, #14704]
    add v3.2d, v3.2d, v5.2d
    sub v3.2d, v3.2d, v6.2d
    sub v1.2d, v1.2d, v7.2d
    ldr q5, [x1, #11024]
    ldr q6, [x1, #13856]
    add v5.2d, v5.2d, v6.2d
    sub v1.2d, v1.2d, v5.2d
    add v1.2d, v3.2d, v1.2d
    add v1.2d, v2.2d, v1.2d
    str q1, [x0, #1728]
    ldr q1, [x1, #11312]
    ldr q3, [x1, #12160]
    sub v3.2d, v1.2d, v3.2d
    add v3.2d, v9.2d, v3.2d
    sub v2.2d, v2.2d, v3.2d
    str q2, [x0, #2016]
    sub v2.2d, v4.2d, v11.2d
    str q2, [x0, #2304]
    sub v2.2d, v5.2d, v8.2d
    sub v2.2d, v0.2d, v2.2d
    str q2, [x0, #2592]
    sub v0.2d, v0.2d, v1.2d
    str q0, [x0, #2880]
    add x1, x1, #16
    add x0, x0, #16
    sub x3, x3, #1
    cbnz x3, .Lgrid_project_pair_loop
    ldr q0, [x1, #0]
    ldr q1, [x1, #2544]
    add v0.2d, v0.2d, v1.2d
    ldr q2, [x1, #7632]
    sub v3.2d, v0.2d, v2.2d
    str q3, [x0, #288]
    ldr q3, [x1, #5936]
    str q3, [x0, #2880]
    ldr q4, [x1, #12720]
    ldr q5, [x1, #5088]
    sub v6.2d, v4.2d, v5.2d
    sub v6.2d, v0.2d, v6.2d
    str q6, [x0, #576]
    ldr q6, [x1, #848]
    add v5.2d, v6.2d, v5.2d
    ldr q7, [x1, #1696]
    sub v7.2d, v5.2d, v7.2d
    add v0.2d, v0.2d, v7.2d
    ldr q7, [x1, #10176]
    sub v8.2d, v0.2d, v7.2d
    str q8, [x0, #864]
    ldr q8, [x1, #3392]
    add v3.2d, v8.2d, v3.2d
    ldr q9, [x1, #11024]
    sub v10.2d, v3.2d, v9.2d
    str q10, [x0, #2592]
    ldr q10, [x1, #13568]
    sub v6.2d, v10.2d, v6.2d
    sub v6.2d, v3.2d, v6.2d
    str q6, [x0, #2304]
    ldr q6, [x1, #9328]
    add v6.2d, v8.2d, v6.2d
    ldr q8, [x1, #8480]
    add v2.2d, v2.2d, v8.2d
    sub v2.2d, v6.2d, v2.2d
    ldr q6, [x1, #4240]
    sub v0.2d, v6.2d, v0.2d
    sub v2.2d, v2.2d, v0.2d
    str q2, [x0, #1152]
    ldr q2, [x1, #6784]
    sub v2.2d, v3.2d, v2.2d
    ldr q3, [x1, #14416]
    sub v3.2d, v3.2d, v4.2d
    sub v3.2d, v3.2d, v10.2d
    add v3.2d, v2.2d, v3.2d
    sub v0.2d, v3.2d, v0.2d
    str q0, [x0, #1440]
    add v0.2d, v5.2d, v2.2d
    sub v1.2d, v6.2d, v1.2d
    ldr q2, [x1, #11872]
    add v3.2d, v7.2d, v9.2d
    sub v2.2d, v2.2d, v3.2d
    sub v1.2d, v1.2d, v2.2d
    sub v1.2d, v0.2d, v1.2d
    str q1, [x0, #1728]
    sub v0.2d, v0.2d, v8.2d
    str q0, [x0, #2016]
    add x0, sp, #4, lsl #12
    add x0, x0, #2336
    add x1, sp, #560
    mov x3, #9
.Lgrid_project_sum_loop:
    ldr q0, [x1, #0]
    ldr q1, [x1, #144]
    ldr q2, [x1, #2544]
    add v1.2d, v1.2d, v2.2d
    add v0.2d, v0.2d, v1.2d
    ldr q2, [x1, #7632]
    sub v3.2d, v0.2d, v2.2d
    str q3, [x0, #144]
    ldr q3, [x1, #2688]
    ldr q4, [x1, #5088]
    add v3.2d, v3.2d, v4.2d
    add v0.2d, v3.2d, v0.2d
    ldr q4, [x1, #7776]
    ldr q5, [x1, #12720]
    add v4.2d, v4.2d, v5.2d
    sub v5.2d, v0.2d, v4.2d
    str q5, [x0, #288]
    ldr q5, [x1, #848]
    ldr q6, [x1, #5232]
    add v5.2d, v5.2d, v6.2d
    ldr q6, [x1, #10176]
    ldr q7, [x1, #12864]
    add v6.2d, v6.2d, v7.2d
    sub v7.2d, v5.2d, v6.2d
    ldr q8, [x1, #1696]
    sub v0.2d, v8.2d, v0.2d
    sub v7.2d, v7.2d, v0.2d
    str q7, [x0, #432]
    ldr q7, [x1, #9328]
    sub v2.2d, v7.2d, v2.2d
    ldr q7, [x1, #8480]
    ldr q8, [x1, #10320]
    add v7.2d, v7.2d, v8.2d
    sub v2.2d, v2.2d, v7.2d
    ldr q8, [x1, #992]
    ldr q9, [x1, #3392]
    add v8.2d, v8.2d, v9.2d
    add v5.2d, v8.2d, v5.2d
    ldr q9, [x1, #1840]
    ldr q10, [x1, #4240]
    add v9.2d, v9.2d, v10.2d
    sub v10.2d, v5.2d, v9.2d
    sub v0.2d, v0.2d, v10.2d
    sub v2.2d, v2.2d, v0.2d
    str q2, [x0, #576]
    ldr q2, [x1, #9472]
    ldr q10, [x1, #14416]
    add v2.2d, v2.2d, v10.2d
    ldr q10, [x1, #8624]
    ldr q11, [x1, #13568]
    add v10.2d, v10.2d, v11.2d
    sub v2.2d, v2.2d, v10.2d
    sub v2.2d, v2.2d, v4.2d
    ldr q4, [x1, #4384]
    ldr q11, [x1, #6784]
    add v4.2d, v4.2d, v11.2d
    ldr q11, [x1, #3536]
    ldr q12, [x1, #5936]
    add v11.2d, v11.2d, v12.2d
    sub v12.2d, v4.2d, v11.2d
    sub v2.2d, v2.2d, v12.2d
    sub v0.2d, v2.2d, v0.2d
    str q0, [x0, #720]
    ldr q0, [x1, #11024]
    ldr q2, [x1, #13712]
    add v0.2d, v0.2d, v2.2d
    sub v1.2d, v1.2d, v0.2d
    ldr q2, [x1, #11872]
    ldr q12, [x1, #14560]
    add v2.2d, v2.2d, v12.2d
    sub v2.2d, v6.2d, v2.2d
    add v2.2d, v9.2d, v2.2d
    sub v1.2d, v1.2d, v2.2d
    sub v2.2d, v4.2d, v3.2d
    ldr q3, [x1, #6080]
    add v3.2d, v3.2d, v11.2d
    ldr q4, [x1, #6928]
    sub v4.2d, v5.2d, v4.2d
    add v4.2d, v3.2d, v4.2d
    sub v2.2d, v2.2d, v4.2d
    sub v1.2d, v1.2d, v2.2d
    str q1, [x0, #864]
    ldr q1, [x1, #12016]
    ldr q5, [x1, #11168]
    sub v1.2d, v1.2d, v5.2d
    sub v1.2d, v1.2d, v7.2d
    sub v1.2d, v1.2d, v2.2d
    str q1, [x0, #1008]
    sub v1.2d, v4.2d, v10.2d
    str q1, [x0, #1152]
    sub v0.2d, v8.2d, v0.2d
    add v0.2d, v3.2d, v0.2d
    str q0, [x0, #1296]
    sub v0.2d, v3.2d, v5.2d
    str q0, [x0, #1440]
    add x1, x1, #16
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
    ssra v13.2d, v12.2d, #1
    sli v12.2d, v13.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v12.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v12.16b, v31.16b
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
    ssra v5.2d, v4.2d, #1
    sli v4.2d, v5.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v4.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v4.16b, v31.16b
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
    ssra v13.2d, v12.2d, #1
    sli v12.2d, v13.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v12.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v12.16b, v31.16b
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
    ssra v5.2d, v4.2d, #1
    sli v4.2d, v5.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v4.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v4.16b, v31.16b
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
    ssra v13.2d, v12.2d, #1
    sli v12.2d, v13.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v12.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v12.16b, v31.16b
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
    ssra v5.2d, v4.2d, #1
    sli v4.2d, v5.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v4.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v4.16b, v31.16b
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
    ssra v13.2d, v12.2d, #1
    sli v12.2d, v13.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v12.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v12.16b, v31.16b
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
                                                 // Expected cycles: 7
                                                 // Expected IPC:    5.43
                                                 //
                                                 // ----- cycle (expected) ------>
                                                 // 0                        25
                                                 // |------------------------|----
        ldp x8, x13, [x2, #224]                  // *.............................
        ldp x5, x6, [x1, #448]                   // *.............................
        add x17, x7, x5, asr       #1            // *.............................
        sub x8, x8, x5                           // *.............................
        add x5, x5, x7, lsl       #1             // *.............................
        sub x8, x8, x6                           // .*............................
        add x10, x8, x17, asr       #28          // .*............................
        ldp x8, x15, [x2, #240]                  // .*............................
        bfi x5, x10, #29, #28                    // .*............................
        and x5, x5, #0x1ffffffffffffff           // .*............................
        add x12, x5, x9, asr       #28           // ..*...........................
        ldp x5, x7, [x1, #464]                   // ..*...........................
        add x17, x6, x5, asr       #1            // ..*...........................
        sub x13, x13, x5                         // ..*...........................
        sub x13, x13, x7                         // ..*...........................
        add x5, x5, x6, lsl         #1           // ...*..........................
        add x9, x13, x17, asr         #28        // ...*..........................
        bfi x5, x9, #29, #28                     // ...*..........................
        and x5, x5, #0x1ffffffffffffff           // ...*..........................
        add x13, x5, x10, asr         #28        // ...*..........................
        ldp x5, x6, [x1, #480]                   // ....*.........................
        add x17, x7, x5, asr         #1          // ....*.........................
        sub x8, x8, x5                           // ....*.........................
        add x5, x5, x7, lsl         #1           // ....*.........................
        sub x8, x8, x6                           // ....*.........................
        add x10, x8, x17, asr         #28        // .....*........................
        bfi x5, x10, #29, #28                    // .....*........................
        and x5, x5, #0x1ffffffffffffff           // .....*........................
        add x14, x5, x9, asr       #28           // .....*........................
        ldp x5, x7, [x1, #496]                   // .....*........................
        add x17, x6, x5, asr       #1            // ......*.......................
        sub x15, x15, x5                         // ......*.......................
        sub x15, x15, x7                         // ......*.......................
        add x9, x15, x17, asr       #28          // ......*.......................
        add x5, x5, x6, lsl       #1             // ......*.......................
        bfi x5, x9, #29, #28                     // .......*......................
        and x5, x5, #0x1ffffffffffffff           // .......*......................
        add x15, x5, x10, asr       #28          // .......*......................

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ldp x5, x6, [x1, #448]              // *..............................
        // ldp x8, x13, [x2, #224]             // *..............................
        // add x17, x7, x5, asr   #1           // *..............................
        // sub x8, x8, x5                      // *..............................
        // add x5, x5, x7, lsl   #1            // *..............................
        // sub x8, x8, x6                      // .*.............................
        // add x10, x8, x17, asr   #28         // .*.............................
        // bfi x5, x10, #29, #28               // .*.............................
        // and x5, x5, #0x1ffffffffffffff      // .*.............................
        // add x12, x5, x9, asr   #28          // ..*............................
        // ldp x5, x7, [x1, #464]              // ..*............................
        // ldp x8, x15, [x2, #240]             // .*.............................
        // sub x13, x13, x5                    // ..*............................
        // add x17, x6, x5, asr   #1           // ..*............................
        // add x5, x5, x6, lsl   #1            // ...*...........................
        // sub x13, x13, x7                    // ..*............................
        // add x9, x13, x17, asr   #28         // ...*...........................
        // bfi x5, x9, #29, #28                // ...*...........................
        // and x5, x5, #0x1ffffffffffffff      // ...*...........................
        // add x13, x5, x10, asr   #28         // ...*...........................
        // ldp x5, x6, [x1, #480]              // ....*..........................
        // sub x8, x8, x5                      // ....*..........................
        // add x17, x7, x5, asr   #1           // ....*..........................
        // sub x8, x8, x6                      // ....*..........................
        // add x5, x5, x7, lsl   #1            // ....*..........................
        // add x10, x8, x17, asr   #28         // .....*.........................
        // bfi x5, x10, #29, #28               // .....*.........................
        // and x5, x5, #0x1ffffffffffffff      // .....*.........................
        // add x14, x5, x9, asr   #28          // .....*.........................
        // ldp x5, x7, [x1, #496]              // .....*.........................
        // sub x15, x15, x5                    // ......*........................
        // add x17, x6, x5, asr   #1           // ......*........................
        // add x5, x5, x6, lsl   #1            // ......*........................
        // sub x15, x15, x7                    // ......*........................
        // add x9, x15, x17, asr   #28         // ......*........................
        // bfi x5, x9, #29, #28                // .......*.......................
        // and x5, x5, #0x1ffffffffffffff      // .......*.......................
        // add x15, x5, x10, asr   #28         // .......*.......................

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
                                                 // Expected cycles: 7
                                                 // Expected IPC:    5.43
                                                 //
                                                 // ----- cycle (expected) ------>
                                                 // 0                        25
                                                 // |------------------------|----
        ldp x8, x13, [x2, #256]                  // *.............................
        ldp x5, x6, [x1, #0]                     // *.............................
        add x17, x7, x5, asr       #1            // *.............................
        sub x8, x8, x5                           // *.............................
        add x5, x5, x7, lsl       #1             // *.............................
        sub x8, x8, x6                           // .*............................
        add x10, x8, x17, asr       #28          // .*............................
        ldp x8, x15, [x2, #272]                  // .*............................
        bfi x5, x10, #29, #28                    // .*............................
        and x5, x5, #0x1ffffffffffffff           // .*............................
        add x12, x5, x9, asr       #28           // ..*...........................
        ldp x5, x7, [x1, #16]                    // ..*...........................
        add x17, x6, x5, asr       #1            // ..*...........................
        sub x13, x13, x5                         // ..*...........................
        add x5, x5, x6, lsl         #1           // ..*...........................
        sub x13, x13, x7                         // ...*..........................
        add x9, x13, x17, asr         #28        // ...*..........................
        bfi x5, x9, #29, #28                     // ...*..........................
        and x5, x5, #0x1ffffffffffffff           // ...*..........................
        add x13, x5, x10, asr         #28        // ...*..........................
        ldp x5, x6, [x1, #32]                    // ....*.........................
        sub x8, x8, x5                           // ....*.........................
        add x17, x7, x5, asr         #1          // ....*.........................
        add x5, x5, x7, lsl         #1           // ....*.........................
        sub x8, x8, x6                           // ....*.........................
        add x10, x8, x17, asr         #28        // .....*........................
        bfi x5, x10, #29, #28                    // .....*........................
        and x5, x5, #0x1ffffffffffffff           // .....*........................
        add x14, x5, x9, asr       #28           // .....*........................
        ldp x5, x7, [x1, #48]                    // .....*........................
        sub x15, x15, x5                         // ......*.......................
        add x17, x6, x5, asr       #1            // ......*.......................
        add x5, x5, x6, lsl       #1             // ......*.......................
        sub x15, x15, x7                         // ......*.......................
        add x9, x15, x17, asr       #28          // ......*.......................
        bfi x5, x9, #29, #28                     // .......*......................
        and x5, x5, #0x1ffffffffffffff           // .......*......................
        add x15, x5, x10, asr       #28          // .......*......................

                                               // ------ cycle (expected) ------>
                                               // 0                        25
                                               // |------------------------|-----
        // ldp x5, x6, [x1, #0]                // *..............................
        // ldp x8, x13, [x2, #256]             // *..............................
        // add x17, x7, x5, asr   #1           // *..............................
        // sub x8, x8, x5                      // *..............................
        // add x5, x5, x7, lsl   #1            // *..............................
        // sub x8, x8, x6                      // .*.............................
        // add x10, x8, x17, asr   #28         // .*.............................
        // bfi x5, x10, #29, #28               // .*.............................
        // and x5, x5, #0x1ffffffffffffff      // .*.............................
        // add x12, x5, x9, asr   #28          // ..*............................
        // ldp x5, x7, [x1, #16]               // ..*............................
        // ldp x8, x15, [x2, #272]             // .*.............................
        // sub x13, x13, x5                    // ..*............................
        // add x17, x6, x5, asr   #1           // ..*............................
        // add x5, x5, x6, lsl   #1            // ..*............................
        // sub x13, x13, x7                    // ...*...........................
        // add x9, x13, x17, asr   #28         // ...*...........................
        // bfi x5, x9, #29, #28                // ...*...........................
        // and x5, x5, #0x1ffffffffffffff      // ...*...........................
        // add x13, x5, x10, asr   #28         // ...*...........................
        // ldp x5, x6, [x1, #32]               // ....*..........................
        // sub x8, x8, x5                      // ....*..........................
        // add x17, x7, x5, asr   #1           // ....*..........................
        // sub x8, x8, x6                      // ....*..........................
        // add x5, x5, x7, lsl   #1            // ....*..........................
        // add x10, x8, x17, asr   #28         // .....*.........................
        // bfi x5, x10, #29, #28               // .....*.........................
        // and x5, x5, #0x1ffffffffffffff      // .....*.........................
        // add x14, x5, x9, asr   #28          // .....*.........................
        // ldp x5, x7, [x1, #48]               // .....*.........................
        // sub x15, x15, x5                    // ......*........................
        // add x17, x6, x5, asr   #1           // ......*........................
        // add x5, x5, x6, lsl   #1            // ......*........................
        // sub x15, x15, x7                    // ......*........................
        // add x9, x15, x17, asr   #28         // ......*........................
        // bfi x5, x9, #29, #28                // .......*.......................
        // and x5, x5, #0x1ffffffffffffff      // .......*.......................
        // add x15, x5, x10, asr   #28         // .......*.......................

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
    ssra v5.2d, v4.2d, #1
    sli v4.2d, v5.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v4.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v4.16b, v31.16b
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
    ssra v13.2d, v12.2d, #1
    sli v12.2d, v13.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v12.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v12.16b, v31.16b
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
    ssra v5.2d, v4.2d, #1
    sli v4.2d, v5.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v4.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v4.16b, v31.16b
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
    ssra v13.2d, v12.2d, #1
    sli v12.2d, v13.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v12.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v12.16b, v31.16b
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
    ssra v5.2d, v4.2d, #1
    sli v4.2d, v5.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v4.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v4.16b, v31.16b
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
    ssra v13.2d, v12.2d, #1
    sli v12.2d, v13.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v12.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v12.16b, v31.16b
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
    ssra v5.2d, v4.2d, #1
    sli v4.2d, v5.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v4.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v4.16b, v31.16b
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
    ssra v13.2d, v12.2d, #1
    sli v12.2d, v13.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v12.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v12.16b, v31.16b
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
    ssra v5.2d, v4.2d, #1
    sli v4.2d, v5.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v4.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v4.16b, v31.16b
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
    ssra v13.2d, v12.2d, #1
    sli v12.2d, v13.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v12.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v12.16b, v31.16b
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
    ssra v5.2d, v4.2d, #1
    sli v4.2d, v5.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v4.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v4.16b, v31.16b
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
    ssra v13.2d, v12.2d, #1
    sli v12.2d, v13.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v12.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v12.16b, v31.16b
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
    ssra v5.2d, v4.2d, #1
    sli v4.2d, v5.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v4.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v4.16b, v31.16b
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
    ssra v13.2d, v12.2d, #1
    sli v12.2d, v13.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v12.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v12.16b, v31.16b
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
    ssra v5.2d, v4.2d, #1
    sli v4.2d, v5.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v4.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v4.16b, v31.16b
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
    ssra v13.2d, v12.2d, #1
    sli v12.2d, v13.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v12.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v12.16b, v31.16b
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
    ssra v5.2d, v4.2d, #1
    sli v4.2d, v5.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v4.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v4.16b, v31.16b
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
    ssra v13.2d, v12.2d, #1
    sli v12.2d, v13.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v12.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v12.16b, v31.16b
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
