// Complete SLOTHY output. Generation metadata is immutable.
// Symbolic input: tmp/m4mul/s12288/M12288T717/jobs/pC/sym/__16.sym.s; SHA-256: 077e4d70fd6729ce6d50615c09b854af025a02da5eea986091a7ba23754fda14
// CFGpreprocessor v1 input=8184951572b1d74318ea8af22cfbf52a43a8ff3de8278ddf0284714bb66e07af preset=gq1 seed=12 iterations=0 latency=0 contention=0 ooo=0 rob=off
// SLOTHY version: 0.1.12; revision unavailable for the runtime snapshot.
// SLOTHY Python source tree SHA-256: a30eb1429baf7b59b69f3ddfb1526c4d5fed01478e121f4a3dc5a7b7f5254b44
// CPU timing model: slothy-related/my_apple_m4p_frontend.py; SHA-256: a0cbe6577f1afd4c26e9396fc9c370d62e5176baf6d1a14b03f6e53c44aa8627
// CPU model revision: repository-local file; version unavailable.
// Architecture model: slothy-related/my_apple_m4_aarch64_neon.py; SHA-256: d469d5054f986262078ed0cfd75bb1f0ac5c06c43ca7c68bf3d9ddb7bf222128
// CPU timing extension: slothy-related/my_apple_m4_common.py; SHA-256: a567f901ba3cc1daeed02db4c7dd8d5f274c9b4ee194f63c1313989771bea22e
// Architecture runtime path: /work/slothy-related/my_apple_m4_aarch64_neon.py; version unavailable.
// Solver: OR-Tools 9.7.2996; execution host: colossus0b.
// Effective configuration: {"allocation_stage": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "source_order_constraints": {"file": "tools/adjacent_source_order.py", "policy": "adjacent-strict-order-v1", "sha256": "64baef7b1896849bb427e55b620f122b1550198182abefff0d9c3464fee3d6b5", "slothy_core_sha256": "ae364ff72171d762fc5456623d222e9e8aa0d037067c4d0502215315cea58188", "solves": [{"adjacent_pairs": 24, "instructions": 25, "ordered_pairs": 300}]}, "timeout_seconds_per_solver_call": 40.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "c786b4a452af3bc45194f4cfb54d9d81c6dc0edc450488d164f3e5f5416d0902", "definitions": 24}]}}, "allow_renaming": true, "allow_reordering": true, "allow_spills": false, "allow_useless_instructions": true, "architecture_input_binding": "static", "callee_saved_gpr_pool": [], "fixed_vector_regs": [], "functional_only": false, "hints": {"order_hint_orig_order": true, "rename_hint_orig_rename": true}, "inputs_are_outputs": false, "memory_output_contract": {"kind": "explicit per-word reads/writes annotations", "meaning": "Metadata-only memory state; no allocated CPU registers or spills", "outputs": ["hint_point_0", "hint_point_2"]}, "mode": "window", "outputs": ["hint_point_0", "hint_point_2", "x0", "x1", "x2", "x3", "x4", "x5", "x6", "x7", "x8", "x9"], "pass_scopes": {"allocation": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}, {"begin": "slothy_zone2_begin", "end": "slothy_zone2_end"}, {"begin": "slothy_zone3_begin", "end": "slothy_zone3_end"}]}, "scheduling": {"kind": "regions", "regions": [{"begin": "slothy_zone0_begin", "end": "slothy_zone0_end"}, {"begin": "slothy_zone1_begin", "end": "slothy_zone1_end"}, {"begin": "slothy_zone2_begin", "end": "slothy_zone2_end"}, {"begin": "slothy_zone3_begin", "end": "slothy_zone3_end"}]}}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "region_boundary_contract": "Explicit shared register state is reserved and declared live in every region", "region_live_gprs": ["x3", "x4", "x5", "x6", "x7", "x8", "x9"], "region_stages": [{"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "source_order_constraints": {"file": "tools/adjacent_source_order.py", "policy": "adjacent-strict-order-v1", "sha256": "64baef7b1896849bb427e55b620f122b1550198182abefff0d9c3464fee3d6b5", "slothy_core_sha256": "ae364ff72171d762fc5456623d222e9e8aa0d037067c4d0502215315cea58188", "solves": [{"adjacent_pairs": 27, "instructions": 28, "ordered_pairs": 378}]}, "timeout_seconds_per_solver_call": 40.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "6d34380d0b3b13d4050f6d94c51d2504a1c8947fc741c45731a08d8f41d0a97a", "definitions": 20}]}}, "region": ["slothy_zone0_begin", "slothy_zone0_end"], "window": {"allow_renaming": true, "estimate_performance": false, "factor": 1.1666666666666667, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5714285714285714, "stride_instructions": 16, "target_window_instructions": 24}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "source_order_constraints": {"file": "tools/adjacent_source_order.py", "policy": "adjacent-strict-order-v1", "sha256": "64baef7b1896849bb427e55b620f122b1550198182abefff0d9c3464fee3d6b5", "slothy_core_sha256": "ae364ff72171d762fc5456623d222e9e8aa0d037067c4d0502215315cea58188", "solves": [{"adjacent_pairs": 14, "instructions": 15, "ordered_pairs": 105}]}, "timeout_seconds_per_solver_call": 40.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "871b64d6f0e99ce765cbb45a5e94bcfd0a1257d0ad3efd79c02b62b6b2b96bad", "definitions": 10}]}}, "region": ["slothy_zone1_begin", "slothy_zone1_end"], "window": {"allow_renaming": true, "estimate_performance": false, "factor": 1.0, "optimize_seam": 0, "repeat": 1, "stepsize": 1.0, "stride_instructions": 16, "target_window_instructions": 24}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "source_order_constraints": {"file": "tools/adjacent_source_order.py", "policy": "adjacent-strict-order-v1", "sha256": "64baef7b1896849bb427e55b620f122b1550198182abefff0d9c3464fee3d6b5", "slothy_core_sha256": "ae364ff72171d762fc5456623d222e9e8aa0d037067c4d0502215315cea58188", "solves": [{"adjacent_pairs": 29, "instructions": 30, "ordered_pairs": 435}]}, "timeout_seconds_per_solver_call": 40.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "961151ef26b765417eac9611240b3099a11b2f26678481666648e58e89cafba2", "definitions": 20}]}}, "region": ["slothy_zone2_begin", "slothy_zone2_end"], "window": {"allow_renaming": true, "estimate_performance": false, "factor": 1.25, "optimize_seam": 0, "repeat": 1, "stepsize": 0.5333333333333333, "stride_instructions": 16, "target_window_instructions": 24}}, {"allocation": {"allow_renaming": true, "allow_reordering": false, "allow_spills": false, "functional_only": true, "source_order_constraints": {"file": "tools/adjacent_source_order.py", "policy": "adjacent-strict-order-v1", "sha256": "64baef7b1896849bb427e55b620f122b1550198182abefff0d9c3464fee3d6b5", "slothy_core_sha256": "ae364ff72171d762fc5456623d222e9e8aa0d037067c4d0502215315cea58188", "solves": [{"adjacent_pairs": 24, "instructions": 25, "ordered_pairs": 300}]}, "timeout_seconds_per_solver_call": 40.0, "witness": {"file": "tools/source_order_witness.py", "policy": "lowest-register-linear-scan-v1", "sha256": "092945e6314bd9eb22d3cb6a901ecd4388b4f9c941a86151ef8bf8250008f63c", "solves": [{"bindings_sha256": "c786b4a452af3bc45194f4cfb54d9d81c6dc0edc450488d164f3e5f5416d0902", "definitions": 24}]}}, "region": ["slothy_zone3_begin", "slothy_zone3_end"], "window": {"allow_renaming": true, "estimate_performance": false, "factor": 1.0416666666666667, "optimize_seam": 0, "repeat": 1, "stepsize": 0.64, "stride_instructions": 16, "target_window_instructions": 24}}], "regions": [["slothy_zone0_begin", "slothy_zone0_end"], ["slothy_zone1_begin", "slothy_zone1_end"], ["slothy_zone2_begin", "slothy_zone2_end"], ["slothy_zone3_begin", "slothy_zone3_end"]], "reserved_regs": ["flags", "hint_point_0", "hint_point_2", "sp", "t0", "t00", "t01", "t02", "t03", "t04", "t05", "t06", "t07", "t0_0", "t0_1", "t0_10", "t0_11", "t0_12", "t0_13", "t0_14", "t0_15", "t0_2", "t0_3", "t0_4", "t0_5", "t0_6", "t0_7", "t0_8", "t0_9", "t1", "t10", "t10_0", "t10_1", "t10_10", "t10_11", "t10_12", "t10_13", "t10_14", "t10_15", "t10_2", "t10_3", "t10_4", "t10_5", "t10_6", "t10_7", "t10_8", "t10_9", "t11", "t11_0", "t11_1", "t11_10", "t11_11", "t11_12", "t11_13", "t11_14", "t11_15", "t11_2", "t11_3", "t11_4", "t11_5", "t11_6", "t11_7", "t11_8", "t11_9", "t12", "t12_0", "t12_1", "t12_10", "t12_11", "t12_12", "t12_13", "t12_14", "t12_15", "t12_2", "t12_3", "t12_4", "t12_5", "t12_6", "t12_7", "t12_8", "t12_9", "t13", "t13_0", "t13_1", "t13_10", "t13_11", "t13_12", "t13_13", "t13_14", "t13_15", "t13_2", "t13_3", "t13_4", "t13_5", "t13_6", "t13_7", "t13_8", "t13_9", "t14", "t14_0", "t14_1", "t14_10", "t14_11", "t14_12", "t14_13", "t14_14", "t14_15", "t14_2", "t14_3", "t14_4", "t14_5", "t14_6", "t14_7", "t14_8", "t14_9", "t15", "t15_0", "t15_1", "t15_10", "t15_11", "t15_12", "t15_13", "t15_14", "t15_15", "t15_2", "t15_3", "t15_4", "t15_5", "t15_6", "t15_7", "t15_8", "t15_9", "t16", "t17", "t18", "t19", "t1_0", "t1_1", "t1_10", "t1_11", "t1_12", "t1_13", "t1_14", "t1_15", "t1_2", "t1_3", "t1_4", "t1_5", "t1_6", "t1_7", "t1_8", "t1_9", "t2", "t20", "t21", "t22", "t23", "t24", "t25", "t26", "t27", "t28", "t29", "t2_0", "t2_1", "t2_10", "t2_11", "t2_12", "t2_13", "t2_14", "t2_15", "t2_2", "t2_3", "t2_4", "t2_5", "t2_6", "t2_7", "t2_8", "t2_9", "t3", "t30", "t31", "t32", "t33", "t34", "t35", "t36", "t37", "t38", "t39", "t3_0", "t3_1", "t3_10", "t3_11", "t3_12", "t3_13", "t3_14", "t3_15", "t3_2", "t3_3", "t3_4", "t3_5", "t3_6", "t3_7", "t3_8", "t3_9", "t4", "t40", "t41", "t42", "t43", "t44", "t45", "t46", "t47", "t48", "t49", "t4_0", "t4_1", "t4_10", "t4_11", "t4_12", "t4_13", "t4_14", "t4_15", "t4_2", "t4_3", "t4_4", "t4_5", "t4_6", "t4_7", "t4_8", "t4_9", "t5", "t50", "t51", "t52", "t53", "t54", "t55", "t56", "t57", "t58", "t59", "t5_0", "t5_1", "t5_10", "t5_11", "t5_12", "t5_13", "t5_14", "t5_15", "t5_2", "t5_3", "t5_4", "t5_5", "t5_6", "t5_7", "t5_8", "t5_9", "t6", "t60", "t61", "t62", "t63", "t64", "t65", "t66", "t67", "t68", "t69", "t6_0", "t6_1", "t6_10", "t6_11", "t6_12", "t6_13", "t6_14", "t6_15", "t6_2", "t6_3", "t6_4", "t6_5", "t6_6", "t6_7", "t6_8", "t6_9", "t7", "t70", "t71", "t72", "t73", "t74", "t75", "t76", "t77", "t78", "t79", "t7_0", "t7_1", "t7_10", "t7_11", "t7_12", "t7_13", "t7_14", "t7_15", "t7_2", "t7_3", "t7_4", "t7_5", "t7_6", "t7_7", "t7_8", "t7_9", "t8", "t80", "t81", "t82", "t83", "t84", "t85", "t86", "t87", "t88", "t89", "t8_0", "t8_1", "t8_10", "t8_11", "t8_12", "t8_13", "t8_14", "t8_15", "t8_2", "t8_3", "t8_4", "t8_5", "t8_6", "t8_7", "t8_8", "t8_9", "t9", "t90", "t91", "t92", "t93", "t94", "t95", "t96", "t97", "t98", "t99", "t9_0", "t9_1", "t9_10", "t9_11", "t9_12", "t9_13", "t9_14", "t9_15", "t9_2", "t9_3", "t9_4", "t9_5", "t9_6", "t9_7", "t9_8", "t9_9", "v10", "v11", "v12", "v13", "v14", "v15", "v8", "v9", "x0", "x1", "x18", "x19", "x2", "x20", "x21", "x22", "x23", "x24", "x25", "x26", "x27", "x28", "x29", "x3", "x30", "x4", "x5", "x6", "x7", "x8", "x9"], "seed": 12, "selfcheck": true, "selftest": false, "software_pipelining": false, "source_metadata": {"id": "mull_12288bits__16", "note": "Recover all three middle coefficients in one stream with a one-word lookahead.", "parent": "mull_12288bits__10", "tags": "toom3, balanced, paired-evaluation, shared-odd, pinned-child"}, "stalls_first_attempt": 32, "timeout_seconds_per_solver_call": 3.0, "variable_size": true, "window_stage": {"allow_renaming": true, "estimate_performance": false, "factor": 1.0416666666666667, "optimize_seam": 0, "repeat": 1, "stepsize": 0.64, "stride_instructions": 16, "target_window_instructions": 24}, "workers": 2}
// Selfcheck passed. Callable correctness and speed are recorded in README.md.
// @id: mull_12288bits__16
// @tags: toom3, balanced, paired-evaluation, shared-odd, pinned-child
// @parent: mull_12288bits__10
// @note: Recover all three middle coefficients in one stream with a one-word lookahead.
// @m4-child: Use the saved link register in the inlined projections. Pair adjacent columns of the final six-cell S difference in NEON. Recenter the signed G/H pairs before forming the ninth row.
// @m4-leaf: 8192 T4211 P A, SHA-256 d44c025618ed85c4f6398a8f9a454a468e7b93b90ca17728368ef76b6f6946b8
// @point-method: Nine T4211 rows, plane centering, projection 33.0, outer 8, carry choice 2, mask 7, graph dcf1eae7818400a06878ec0b4065d065bb1d5697c6ac0a09e0bfb14b8e3a3bde.
// @wide-recipe: balanced-toom3 m4-edges-fused-0-4-stream-4-4-16-8-single44-frame
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9
// Child archive: mull/8192bits/opt/__44.opt.b5a0e90d39267cca.s; SHA-256: b5a0e90d39267cca80ac2849b46d5d6dcbbb2cb05b7dc3366b15016c766f4870

.text
.global mul12288
.p2align 6
.type mul12288, %function
mul12288:
    stp x19, x20, [sp, #-160]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x30, [sp, #48]
    stp x26, x27, [sp, #64]
    str x28, [sp, #80]
    stp d8, d9, [sp, #96]
    stp d10, d11, [sp, #112]
    stp d12, d13, [sp, #128]
    stp d14, d15, [sp, #144]
    mov x19, x0
    mov x20, x1
    mov x21, x2
    sub sp, sp, #2, lsl #12
    sub sp, sp, #160
    mov x22, sp
    add x23, x22, #4096
    add x23, x23, #2144
    add x24, x22, #4096
    add x24, x24, #2672
    mov x0, x19
    mov x1, x20
    mov x2, x21
    bl .Ltoom_leaf4096
    add x0, x19, #1024
    stp xzr, xzr, [x0]
    add x0, x22, #1040
    add x1, x20, #1024
    add x2, x21, #1024
    bl .Ltoom_leaf4096
    add x0, x22, #2064
    stp xzr, xzr, [x0]
    add x2, x22, #4096
    add x2, x2, #3200
    mov x0, x23
    mov x1, x20
    bl .Ltoom_eval_opposites
    add x2, x22, #4096
    add x2, x2, #3728
    mov x0, x24
    mov x1, x21
    bl .Ltoom_eval_opposites
    add x0, x22, #2080
    mov x1, x23
    mov x2, x24
    bl .Ltoom_widened_product
    add x0, x22, #3120
    add x1, x22, #4096
    add x1, x1, #3200
    add x2, x22, #4096
    add x2, x2, #3728
    bl .Ltoom_signed_product
    mov x0, x23
    mov x1, x20
    bl .Ltoom_eval_two
    mov x0, x24
    mov x1, x21
    bl .Ltoom_eval_two
    add x0, x22, #4096
    add x0, x0, #64
    mov x1, x23
    mov x2, x24
    bl .Ltoom_widened_product
    add x0, x22, #4096
    add x0, x0, #64
    add x1, x22, #3120
    mov x4, #1
    mov x6, #0
    mov x8, #0x5555555555555555
    mov x3, #32
.Ltoom_neg_div:
        slothy_zone0_begin:
                                       // Instructions:    28
                                       // Expected cycles: 2
                                       // Expected IPC:    14.00
                                       //
                                       // ----- cycle (expected) ------>
                                       // 0                        25
                                       // |------------------------|----
        ldp x13, x10, [x0, #16]        // *............................. // @slothy:reads=["point_2"]
        ldp x15, x17, [x1, #0]         // *.............................
        ldp x11, x12, [x0, #0]         // *............................. // @slothy:reads=["point_0"]
        cmp x4, #1                     // *.............................
        ldp x14, x16, [x1, #16]        // *.............................
        sbcs x15, x15, x11             // *.............................
        sbcs x12, x17, x12             // *.............................
        umulh x11, x15, x8             // *.............................
        mul x15, x15, x8               // *.............................
        sbcs x17, x14, x13             // *.............................
        mul x13, x12, x8               // .*............................
        umulh x12, x12, x8             // .*............................
        sbcs x16, x16, x10             // .*............................
        umulh x10, x17, x8             // .*............................
        cset x4, cs                    // .*............................
        mul x14, x17, x8               // .*............................
        adds x15, x15, x6              // .*............................
        umulh x17, x16, x8             // .*............................
        mul x16, x16, x8               // .*............................
        adc x6, x15, x11               // .*............................
        adds x11, x13, x6              // ..*...........................
        adc x6, x11, x12               // ..*...........................
        stp x15, x11, [x0, #0]         // ..*........................... // @slothy:writes=["point_0"]
        adds x11, x14, x6              // ..*...........................
        adc x6, x11, x10               // ..*...........................
        adds x10, x16, x6              // ..*...........................
        stp x11, x10, [x0, #16]        // ..*........................... // @slothy:writes=["point_2"]
        adc x6, x10, x17               // ..*...........................

                                        // ------ cycle (expected) ------>
                                        // 0                        25
                                        // |------------------------|-----
        // ldp x10, x11, [x0, #0]       // *..............................
        // cmp x4, #1                   // *..............................
        // ldp x12, x13, [x1, #0]       // *..............................
        // sbcs x14, x12, x10           // *..............................
        // ldp x10, x12, [x0, #16]      // *..............................
        // sbcs x17, x13, x11           // *..............................
        // ldp x11, x13, [x1, #16]      // *..............................
        // sbcs x15, x11, x10           // *..............................
        // sbcs x16, x13, x12           // .*.............................
        // cset x4, cs                  // .*.............................
        // mul x10, x14, x8             // *..............................
        // adds x10, x10, x6            // .*.............................
        // umulh x11, x14, x8           // *..............................
        // adc x6, x10, x11             // .*.............................
        // mul x11, x17, x8             // .*.............................
        // umulh x12, x17, x8           // .*.............................
        // adds x11, x11, x6            // ..*............................
        // mul x13, x15, x8             // .*.............................
        // adc x6, x11, x12             // ..*............................
        // stp x10, x11, [x0, #0]       // ..*............................
        // umulh x10, x15, x8           // .*.............................
        // adds x11, x13, x6            // ..*............................
        // adc x6, x11, x10             // ..*............................
        // mul x10, x16, x8             // .*.............................
        // adds x10, x10, x6            // ..*............................
        // umulh x12, x16, x8           // .*.............................
        // stp x11, x10, [x0, #16]      // ..*............................
        // adc x6, x10, x12             // ..*............................

        slothy_zone0_end:


    add x0, x0, #32
    add x1, x1, #32
    sub x3, x3, #1
    cbnz x3, .Ltoom_neg_div
        slothy_zone1_begin:
                                      // Instructions:    15
                                      // Expected cycles: 1
                                      // Expected IPC:    15.00
                                      //
                                      // ----- cycle (expected) ------>
                                      // 0                        25
                                      // |------------------------|----
        ldp x10, x11, [x0, #0]        // *............................. // @slothy:reads=["point_0"]
        cmp x4, #1                    // *.............................
        ldp x12, x13, [x1, #0]        // *.............................
        sbcs x14, x12, x10            // *.............................
        sbcs x17, x13, x11            // *.............................
        mul x10, x14, x8              // *.............................
        umulh x11, x14, x8            // *.............................
        cset x4, cs                   // *.............................
        umulh x12, x17, x8            // *.............................
        mul x17, x17, x8              // *.............................
        adds x10, x10, x6             // .*............................
        adc x6, x10, x11              // .*............................
        adds x11, x17, x6             // .*............................
        adc x6, x11, x12              // .*............................
        stp x10, x11, [x0, #0]        // .*............................ // @slothy:writes=["point_0"]

                                       // ------ cycle (expected) ------>
                                       // 0                        25
                                       // |------------------------|-----
        // ldp x10, x11, [x0, #0]      // *..............................
        // cmp x4, #1                  // *..............................
        // ldp x12, x13, [x1, #0]      // *..............................
        // sbcs x14, x12, x10          // *..............................
        // sbcs x17, x13, x11          // *..............................
        // mul x10, x14, x8            // *..............................
        // cset x4, cs                 // *..............................
        // adds x10, x10, x6           // .*.............................
        // umulh x11, x14, x8          // *..............................
        // adc x6, x10, x11            // .*.............................
        // mul x11, x17, x8            // *..............................
        // adds x11, x11, x6           // .*.............................
        // umulh x12, x17, x8          // *..............................
        // adc x6, x11, x12            // .*.............................
        // stp x10, x11, [x0, #0]      // .*.............................

        slothy_zone1_end:


    add x0, x22, #4096
    add x0, x0, #1104
    add x1, x22, #2080
    add x2, x22, #3120
    ldr x7, [x1], #8
    ldr x8, [x2], #8
    subs x7, x7, x8
    cset x4, cs
    mov x3, #8
.Ltoom_half_odd:
    cmp x4, #1
    ldp x8, x9, [x1, #0]
    ldp x10, x11, [x2, #0]
    sbcs x8, x8, x10
    sbcs x9, x9, x11
    extr x7, x8, x7, #1
    extr x8, x9, x8, #1
    stp x7, x8, [x0, #0]
    mov x7, x9
    ldp x8, x9, [x1, #16]
    ldp x10, x11, [x2, #16]
    sbcs x8, x8, x10
    sbcs x9, x9, x11
    extr x7, x8, x7, #1
    extr x8, x9, x8, #1
    stp x7, x8, [x0, #16]
    mov x7, x9
    ldp x8, x9, [x1, #32]
    ldp x10, x11, [x2, #32]
    sbcs x8, x8, x10
    sbcs x9, x9, x11
    extr x7, x8, x7, #1
    extr x8, x9, x8, #1
    stp x7, x8, [x0, #32]
    mov x7, x9
    ldp x8, x9, [x1, #48]
    ldp x10, x11, [x2, #48]
    sbcs x8, x8, x10
    sbcs x9, x9, x11
    extr x7, x8, x7, #1
    extr x8, x9, x8, #1
    stp x7, x8, [x0, #48]
    mov x7, x9
    ldp x8, x9, [x1, #64]
    ldp x10, x11, [x2, #64]
    sbcs x8, x8, x10
    sbcs x9, x9, x11
    extr x7, x8, x7, #1
    extr x8, x9, x8, #1
    stp x7, x8, [x0, #64]
    mov x7, x9
    ldp x8, x9, [x1, #80]
    ldp x10, x11, [x2, #80]
    sbcs x8, x8, x10
    sbcs x9, x9, x11
    extr x7, x8, x7, #1
    extr x8, x9, x8, #1
    stp x7, x8, [x0, #80]
    mov x7, x9
    ldp x8, x9, [x1, #96]
    ldp x10, x11, [x2, #96]
    sbcs x8, x8, x10
    sbcs x9, x9, x11
    extr x7, x8, x7, #1
    extr x8, x9, x8, #1
    stp x7, x8, [x0, #96]
    mov x7, x9
    ldp x8, x9, [x1, #112]
    ldp x10, x11, [x2, #112]
    sbcs x8, x8, x10
    sbcs x9, x9, x11
    extr x7, x8, x7, #1
    extr x8, x9, x8, #1
    stp x7, x8, [x0, #112]
    mov x7, x9
    cset x4, cs
    add x0, x0, #128
    add x1, x1, #128
    add x2, x2, #128
    sub x3, x3, #1
    cbnz x3, .Ltoom_half_odd
    lsr x7, x7, #1
    stp x7, xzr, [x0]
    add x0, x22, #2080
    add x1, x19, #0
    add x2, x22, #1040
    add x4, x22, #4096
    add x4, x4, #1104
    add x5, x22, #4096
    add x5, x5, #64
    add x6, x22, #3120
    fmov d31, x19
    mov x7, xzr
    mov x8, #1
    mov x9, #1
    mov x10, #1
    mov x11, #1
    mov x12, #1
    mov x13, #1
    ldp x14, x15, [x0, #0]
    ldp x25, x26, [x1, #0]
    cmp x8, #1
    sbcs x14, x14, x25
    sbcs x15, x15, x26
    cset x8, cs
    ldp x20, x21, [x5, #0]
    cmp x9, #1
    sbcs x20, x20, x14
    sbcs x21, x21, x15
    cset x9, cs
    ldp x25, x26, [x2, #0]
    cmp x11, #1
    sbcs x14, x14, x25
    sbcs x15, x15, x26
    cset x11, cs
    cmp x12, #1
    extr x7, x25, x7, #62
    sbcs x20, x20, x7
    extr x25, x26, x25, #62
    sbcs x21, x21, x25
    cset x12, cs
    mov x7, x26
    ldp x25, x26, [x4, #0]
    cmp x10, #1
    sbcs x14, x14, x25
    sbcs x15, x15, x26
    cset x10, cs
    stp x14, x15, [x6, #0]
    extr x15, x21, x20, #1
    mov x19, x21
    cmp x13, #1
    sbcs x21, x25, x15
    mov x30, x26
    cset x13, cs
    str x15, [x5]
    str x21, [x4]
    add x0, x0, #16
    add x1, x1, #16
    add x2, x2, #16
    add x4, x4, #16
    add x5, x5, #16
    add x6, x6, #16
    mov x3, #8
.Ltoom_fused_terms:
    ldp x14, x15, [x0, #0]
    ldp x16, x17, [x0, #16]
    ldp x25, x26, [x1, #0]
    ldp x27, x28, [x1, #16]
    cmp x8, #1
    sbcs x14, x14, x25
    sbcs x15, x15, x26
    sbcs x16, x16, x27
    sbcs x17, x17, x28
    cset x8, cs
    ldp x20, x21, [x5, #0]
    ldp x23, x24, [x5, #16]
    cmp x9, #1
    sbcs x20, x20, x14
    sbcs x21, x21, x15
    sbcs x23, x23, x16
    sbcs x24, x24, x17
    cset x9, cs
    ldp x25, x26, [x2, #0]
    ldp x27, x28, [x2, #16]
    cmp x11, #1
    sbcs x14, x14, x25
    sbcs x15, x15, x26
    sbcs x16, x16, x27
    sbcs x17, x17, x28
    cset x11, cs
    cmp x12, #1
    extr x7, x25, x7, #62
    sbcs x20, x20, x7
    extr x25, x26, x25, #62
    sbcs x21, x21, x25
    extr x26, x27, x26, #62
    sbcs x23, x23, x26
    extr x27, x28, x27, #62
    sbcs x24, x24, x27
    cset x12, cs
    mov x7, x28
    ldp x25, x26, [x4, #0]
    ldp x27, x28, [x4, #16]
    cmp x10, #1
    sbcs x14, x14, x25
    sbcs x15, x15, x26
    sbcs x16, x16, x27
    sbcs x17, x17, x28
    cset x10, cs
    stp x14, x15, [x6, #0]
    stp x16, x17, [x6, #16]
    extr x14, x20, x19, #1
    extr x15, x21, x20, #1
    extr x16, x23, x21, #1
    extr x17, x24, x23, #1
    mov x19, x24
    cmp x13, #1
    sbcs x20, x30, x14
    sbcs x21, x25, x15
    sbcs x23, x26, x16
    sbcs x24, x27, x17
    mov x30, x28
    cset x13, cs
    stp x14, x15, [x5, #-8]
    stp x20, x21, [x4, #-8]
    stp x16, x17, [x5, #8]
    stp x23, x24, [x4, #8]
    ldp x14, x15, [x0, #32]
    ldp x16, x17, [x0, #48]
    ldp x25, x26, [x1, #32]
    ldp x27, x28, [x1, #48]
    cmp x8, #1
    sbcs x14, x14, x25
    sbcs x15, x15, x26
    sbcs x16, x16, x27
    sbcs x17, x17, x28
    cset x8, cs
    ldp x20, x21, [x5, #32]
    ldp x23, x24, [x5, #48]
    cmp x9, #1
    sbcs x20, x20, x14
    sbcs x21, x21, x15
    sbcs x23, x23, x16
    sbcs x24, x24, x17
    cset x9, cs
    ldp x25, x26, [x2, #32]
    ldp x27, x28, [x2, #48]
    cmp x11, #1
    sbcs x14, x14, x25
    sbcs x15, x15, x26
    sbcs x16, x16, x27
    sbcs x17, x17, x28
    cset x11, cs
    cmp x12, #1
    extr x7, x25, x7, #62
    sbcs x20, x20, x7
    extr x25, x26, x25, #62
    sbcs x21, x21, x25
    extr x26, x27, x26, #62
    sbcs x23, x23, x26
    extr x27, x28, x27, #62
    sbcs x24, x24, x27
    cset x12, cs
    mov x7, x28
    ldp x25, x26, [x4, #32]
    ldp x27, x28, [x4, #48]
    cmp x10, #1
    sbcs x14, x14, x25
    sbcs x15, x15, x26
    sbcs x16, x16, x27
    sbcs x17, x17, x28
    cset x10, cs
    stp x14, x15, [x6, #32]
    stp x16, x17, [x6, #48]
    extr x14, x20, x19, #1
    extr x15, x21, x20, #1
    extr x16, x23, x21, #1
    extr x17, x24, x23, #1
    mov x19, x24
    cmp x13, #1
    sbcs x20, x30, x14
    sbcs x21, x25, x15
    sbcs x23, x26, x16
    sbcs x24, x27, x17
    mov x30, x28
    cset x13, cs
    stp x14, x15, [x5, #24]
    stp x20, x21, [x4, #24]
    stp x16, x17, [x5, #40]
    stp x23, x24, [x4, #40]
    ldp x14, x15, [x0, #64]
    ldp x16, x17, [x0, #80]
    ldp x25, x26, [x1, #64]
    ldp x27, x28, [x1, #80]
    cmp x8, #1
    sbcs x14, x14, x25
    sbcs x15, x15, x26
    sbcs x16, x16, x27
    sbcs x17, x17, x28
    cset x8, cs
    ldp x20, x21, [x5, #64]
    ldp x23, x24, [x5, #80]
    cmp x9, #1
    sbcs x20, x20, x14
    sbcs x21, x21, x15
    sbcs x23, x23, x16
    sbcs x24, x24, x17
    cset x9, cs
    ldp x25, x26, [x2, #64]
    ldp x27, x28, [x2, #80]
    cmp x11, #1
    sbcs x14, x14, x25
    sbcs x15, x15, x26
    sbcs x16, x16, x27
    sbcs x17, x17, x28
    cset x11, cs
    cmp x12, #1
    extr x7, x25, x7, #62
    sbcs x20, x20, x7
    extr x25, x26, x25, #62
    sbcs x21, x21, x25
    extr x26, x27, x26, #62
    sbcs x23, x23, x26
    extr x27, x28, x27, #62
    sbcs x24, x24, x27
    cset x12, cs
    mov x7, x28
    ldp x25, x26, [x4, #64]
    ldp x27, x28, [x4, #80]
    cmp x10, #1
    sbcs x14, x14, x25
    sbcs x15, x15, x26
    sbcs x16, x16, x27
    sbcs x17, x17, x28
    cset x10, cs
    stp x14, x15, [x6, #64]
    stp x16, x17, [x6, #80]
    extr x14, x20, x19, #1
    extr x15, x21, x20, #1
    extr x16, x23, x21, #1
    extr x17, x24, x23, #1
    mov x19, x24
    cmp x13, #1
    sbcs x20, x30, x14
    sbcs x21, x25, x15
    sbcs x23, x26, x16
    sbcs x24, x27, x17
    mov x30, x28
    cset x13, cs
    stp x14, x15, [x5, #56]
    stp x20, x21, [x4, #56]
    stp x16, x17, [x5, #72]
    stp x23, x24, [x4, #72]
    ldp x14, x15, [x0, #96]
    ldp x16, x17, [x0, #112]
    ldp x25, x26, [x1, #96]
    ldp x27, x28, [x1, #112]
    cmp x8, #1
    sbcs x14, x14, x25
    sbcs x15, x15, x26
    sbcs x16, x16, x27
    sbcs x17, x17, x28
    cset x8, cs
    ldp x20, x21, [x5, #96]
    ldp x23, x24, [x5, #112]
    cmp x9, #1
    sbcs x20, x20, x14
    sbcs x21, x21, x15
    sbcs x23, x23, x16
    sbcs x24, x24, x17
    cset x9, cs
    ldp x25, x26, [x2, #96]
    ldp x27, x28, [x2, #112]
    cmp x11, #1
    sbcs x14, x14, x25
    sbcs x15, x15, x26
    sbcs x16, x16, x27
    sbcs x17, x17, x28
    cset x11, cs
    cmp x12, #1
    extr x7, x25, x7, #62
    sbcs x20, x20, x7
    extr x25, x26, x25, #62
    sbcs x21, x21, x25
    extr x26, x27, x26, #62
    sbcs x23, x23, x26
    extr x27, x28, x27, #62
    sbcs x24, x24, x27
    cset x12, cs
    mov x7, x28
    ldp x25, x26, [x4, #96]
    ldp x27, x28, [x4, #112]
    cmp x10, #1
    sbcs x14, x14, x25
    sbcs x15, x15, x26
    sbcs x16, x16, x27
    sbcs x17, x17, x28
    cset x10, cs
    stp x14, x15, [x6, #96]
    stp x16, x17, [x6, #112]
    extr x14, x20, x19, #1
    extr x15, x21, x20, #1
    extr x16, x23, x21, #1
    extr x17, x24, x23, #1
    mov x19, x24
    cmp x13, #1
    sbcs x20, x30, x14
    sbcs x21, x25, x15
    sbcs x23, x26, x16
    sbcs x24, x27, x17
    mov x30, x28
    cset x13, cs
    stp x14, x15, [x5, #88]
    stp x20, x21, [x4, #88]
    stp x16, x17, [x5, #104]
    stp x23, x24, [x4, #104]
    add x0, x0, #128
    add x1, x1, #128
    add x2, x2, #128
    add x4, x4, #128
    add x5, x5, #128
    add x6, x6, #128
    sub x3, x3, #1
    cbnz x3, .Ltoom_fused_terms
    stur xzr, [x4, #-8]
    stur xzr, [x5, #-8]
    fmov x19, d31
    add x0, x19, #512
    mov x4, xzr
    add x1, x19, #512
    add x2, x22, #4096
    add x2, x2, #1104
    mov x3, #8
    cmp x4, #1
.Ltoom_column1:
    ldp x8, x9, [x1], #64
    ldp x6, x7, [x2], #64
    adcs x8, x8, x6
    adcs x9, x9, x7
    ldp x10, x11, [x1, #-48]
    ldp x6, x7, [x2, #-48]
    adcs x10, x10, x6
    adcs x11, x11, x7
    ldp x12, x13, [x1, #-32]
    ldp x6, x7, [x2, #-32]
    adcs x12, x12, x6
    adcs x13, x13, x7
    ldp x14, x15, [x1, #-16]
    ldp x6, x7, [x2, #-16]
    adcs x14, x14, x6
    adcs x15, x15, x7
    stp x8, x9, [x0], #64
    stp x10, x11, [x0, #-48]
    stp x12, x13, [x0, #-32]
    stp x14, x15, [x0, #-16]
    sub x3, x3, #1
    cbnz x3, .Ltoom_column1
    add x1, x22, #4096
    add x1, x1, #1616
    add x2, x22, #3120
    mov x3, #8
.Ltoom_column2:
    ldp x8, x9, [x1], #64
    ldp x6, x7, [x2], #64
    adcs x8, x8, x6
    adcs x9, x9, x7
    ldp x10, x11, [x1, #-48]
    ldp x6, x7, [x2, #-48]
    adcs x10, x10, x6
    adcs x11, x11, x7
    ldp x12, x13, [x1, #-32]
    ldp x6, x7, [x2, #-32]
    adcs x12, x12, x6
    adcs x13, x13, x7
    ldp x14, x15, [x1, #-16]
    ldp x6, x7, [x2, #-16]
    adcs x14, x14, x6
    adcs x15, x15, x7
    stp x8, x9, [x0], #64
    stp x10, x11, [x0, #-48]
    stp x12, x13, [x0, #-32]
    stp x14, x15, [x0, #-16]
    sub x3, x3, #1
    cbnz x3, .Ltoom_column2
    cset x4, cs
    add x1, x22, #3632
    add x2, x22, #4096
    add x2, x2, #64
    add x7, x22, #4096
    add x7, x7, #2128
    ldr x7, [x7]
    add x4, x4, x7
    mov x5, #0
    mov x3, #8
.Ltoom_column3:
    ldp x8, x9, [x1], #64
    adds x8, x8, x4
    adcs x9, x9, xzr
    ldp x10, x11, [x1, #-48]
    adcs x10, x10, xzr
    adcs x11, x11, xzr
    ldp x12, x13, [x1, #-32]
    adcs x12, x12, xzr
    adcs x13, x13, xzr
    ldp x14, x15, [x1, #-16]
    adcs x14, x14, xzr
    adcs x15, x15, xzr
    cset x4, cs
    cmp x5, #1
    ldp x6, x7, [x2], #64
    adcs x8, x8, x6
    adcs x9, x9, x7
    ldp x6, x7, [x2, #-48]
    adcs x10, x10, x6
    adcs x11, x11, x7
    ldp x6, x7, [x2, #-32]
    adcs x12, x12, x6
    adcs x13, x13, x7
    ldp x6, x7, [x2, #-16]
    adcs x14, x14, x6
    adcs x15, x15, x7
    cset x5, cs
    stp x8, x9, [x0], #64
    stp x10, x11, [x0, #-48]
    stp x12, x13, [x0, #-32]
    stp x14, x15, [x0, #-16]
    sub x3, x3, #1
    cbnz x3, .Ltoom_column3
    add x4, x4, x5
    add x1, x22, #4096
    add x1, x1, #576
    add x2, x22, #1040
    add x7, x22, #4096
    add x7, x7, #48
    ldr x7, [x7]
    add x4, x4, x7
    mov x5, #0
    mov x3, #8
.Ltoom_column4:
    ldp x8, x9, [x2], #64
    adds x8, x8, x4
    adcs x9, x9, xzr
    ldp x10, x11, [x2, #-48]
    adcs x10, x10, xzr
    adcs x11, x11, xzr
    ldp x12, x13, [x2, #-32]
    adcs x12, x12, xzr
    adcs x13, x13, xzr
    ldp x14, x15, [x2, #-16]
    adcs x14, x14, xzr
    adcs x15, x15, xzr
    cset x4, cs
    cmp x5, #1
    ldp x6, x7, [x1], #64
    adcs x8, x8, x6
    adcs x9, x9, x7
    ldp x6, x7, [x1, #-48]
    adcs x10, x10, x6
    adcs x11, x11, x7
    ldp x6, x7, [x1, #-32]
    adcs x12, x12, x6
    adcs x13, x13, x7
    ldp x6, x7, [x1, #-16]
    adcs x14, x14, x6
    adcs x15, x15, x7
    cset x5, cs
    stp x8, x9, [x0], #64
    stp x10, x11, [x0, #-48]
    stp x12, x13, [x0, #-32]
    stp x14, x15, [x0, #-16]
    sub x3, x3, #1
    cbnz x3, .Ltoom_column4
    add x4, x4, x5
    add x1, x22, #1552
    add x7, x22, #4096
    add x7, x7, #1088
    ldr x7, [x7]
    add x4, x4, x7
    mov x5, #0
    mov x3, #8
.Ltoom_column5:
    ldp x8, x9, [x1], #64
    ldp x10, x11, [x1, #-48]
    ldp x12, x13, [x1, #-32]
    ldp x14, x15, [x1, #-16]
    adds x8, x8, x4
    adcs x9, x9, xzr
    adcs x10, x10, xzr
    adcs x11, x11, xzr
    adcs x12, x12, xzr
    adcs x13, x13, xzr
    adcs x14, x14, xzr
    adcs x15, x15, xzr
    cset x4, cs
    stp x8, x9, [x0], #64
    stp x10, x11, [x0, #-48]
    stp x12, x13, [x0, #-32]
    stp x14, x15, [x0, #-16]
    sub x3, x3, #1
    cbnz x3, .Ltoom_column5
    add sp, sp, #160
    add sp, sp, #2, lsl #12
    ldp d14, d15, [sp, #144]
    ldp d12, d13, [sp, #128]
    ldp d10, d11, [sp, #112]
    ldp d8, d9, [sp, #96]
    ldr x28, [sp, #80]
    ldp x26, x27, [sp, #64]
    ldp x25, x30, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #160
    ret
.size mul12288, .-mul12288

.p2align 4
.Ltoom_eval_opposites:
    add x6, x1, #512
    add x7, x1, #1024
    mov x4, #0
    mov x5, #1
    mov x8, #0
    mov x3, #16
.Ltoom_eval_pair_loop:
        slothy_zone2_begin:
                                       // Instructions:    30
                                       // Expected cycles: 3
                                       // Expected IPC:    10.00
                                       //
                                       // ----- cycle (expected) ------>
                                       // 0                        25
                                       // |------------------------|----
        ldp x10, x11, [x7, #0]         // *.............................
        ldp x15, x14, [x1, #0]         // *.............................
        ldp x12, x13, [x1, #16]        // *.............................
        ldp x16, x17, [x7, #16]        // *.............................
        cmp x8, #1                     // *.............................
        adcs x15, x15, x10             // *.............................
        adcs x11, x14, x11             // *.............................
        ldp x10, x14, [x6, #0]         // *.............................
        adcs x12, x12, x16             // *.............................
        adcs x13, x13, x17             // *.............................
        ldp x16, x17, [x6, #16]        // .*............................
        cset x8, cs                    // .*............................
        cmp x4, #1                     // .*............................
        adcs x9, x15, x10              // .*............................
        str x9, [x0, #0]               // .*............................
        adcs x9, x11, x14              // .*............................
        str x9, [x0, #8]               // .*............................
        adcs x9, x12, x16              // .*............................
        str x9, [x0, #16]              // .*............................
        adcs x9, x13, x17              // .*............................
        str x9, [x0, #24]              // ..*...........................
        cset x4, cs                    // ..*...........................
        cmp x5, #1                     // ..*...........................
        sbcs x10, x15, x10             // ..*...........................
        sbcs x11, x11, x14             // ..*...........................
        stp x10, x11, [x2, #0]         // ..*...........................
        sbcs x12, x12, x16             // ..*...........................
        sbcs x13, x13, x17             // ..*...........................
        stp x12, x13, [x2, #16]        // ..*...........................
        cset x5, cs                    // ..*...........................

                                        // ------ cycle (expected) ------>
                                        // 0                        25
                                        // |------------------------|-----
        // ldp x10, x11, [x7, #0]       // *..............................
        // cmp x8, #1                   // *..............................
        // ldp x12, x13, [x1, #0]       // *..............................
        // adcs x10, x12, x10           // *..............................
        // ldp x12, x14, [x7, #16]      // *..............................
        // ldp x15, x16, [x1, #16]      // *..............................
        // adcs x11, x13, x11           // *..............................
        // adcs x12, x15, x12           // *..............................
        // adcs x13, x16, x14           // *..............................
        // cset x8, cs                  // .*.............................
        // cmp x4, #1                   // .*.............................
        // ldp x14, x15, [x6, #0]       // *..............................
        // adcs x9, x10, x14            // .*.............................
        // str x9, [x0, #0]             // .*.............................
        // adcs x9, x11, x15            // .*.............................
        // str x9, [x0, #8]             // .*.............................
        // ldp x16, x17, [x6, #16]      // .*.............................
        // adcs x9, x12, x16            // .*.............................
        // str x9, [x0, #16]            // .*.............................
        // adcs x9, x13, x17            // .*.............................
        // cset x4, cs                  // ..*............................
        // cmp x5, #1                   // ..*............................
        // sbcs x10, x10, x14           // ..*............................
        // sbcs x11, x11, x15           // ..*............................
        // sbcs x12, x12, x16           // ..*............................
        // str x9, [x0, #24]            // ..*............................
        // sbcs x13, x13, x17           // ..*............................
        // cset x5, cs                  // ..*............................
        // stp x10, x11, [x2, #0]       // ..*............................
        // stp x12, x13, [x2, #16]      // ..*............................

        slothy_zone2_end:


    add x0, x0, #32
    add x1, x1, #32
    add x2, x2, #32
    add x6, x6, #32
    add x7, x7, #32
    sub x3, x3, #1
    cbnz x3, .Ltoom_eval_pair_loop
    add x4, x4, x8
    add x5, x5, x8
    sub x5, x5, #1
    str x4, [x0]
    str x5, [x2]
    ret

.p2align 4
.Ltoom_eval_two:
    add x7, x1, #1024
    mov x4, #0
    mov x5, #1
    mov x6, #0
    mov x3, #16
.Ltoom_reuse_loop:
        slothy_zone3_begin:
                                       // Instructions:    25
                                       // Expected cycles: 2
                                       // Expected IPC:    12.50
                                       //
                                       // ----- cycle (expected) ------>
                                       // 0                        25
                                       // |------------------------|----
        cmp x4, #1                     // *.............................
        ldp x10, x15, [x7, #0]         // *.............................
        ldp x11, x17, [x0, #0]         // *.............................
        ldp x16, x13, [x7, #16]        // *.............................
        ldp x14, x12, [x0, #16]        // *.............................
        adcs x10, x11, x10             // *.............................
        adcs x17, x17, x15             // *.............................
        extr x11, x10, x6, #63         // *.............................
        extr x10, x17, x10, #63        // *.............................
        adcs x15, x14, x16             // *.............................
        ldp x16, x14, [x1, #0]         // .*............................
        extr x17, x15, x17, #63        // .*............................
        adcs x12, x12, x13             // .*............................
        mov x6, x12                    // .*............................
        extr x12, x12, x15, #63        // .*............................
        cset x4, cs                    // .*............................
        cmp x5, #1                     // .*............................
        ldp x15, x13, [x1, #16]        // .*............................
        sbcs x11, x11, x16             // .*............................
        sbcs x14, x10, x14             // .*............................
        stp x11, x14, [x0, #0]         // ..*...........................
        sbcs x10, x17, x15             // ..*...........................
        sbcs x11, x12, x13             // ..*...........................
        stp x10, x11, [x0, #16]        // ..*...........................
        cset x5, cs                    // ..*...........................

                                        // ------ cycle (expected) ------>
                                        // 0                        25
                                        // |------------------------|-----
        // ldp x10, x11, [x7, #0]       // *..............................
        // cmp x4, #1                   // *..............................
        // ldp x12, x13, [x0, #0]       // *..............................
        // adcs x10, x12, x10           // *..............................
        // ldp x12, x14, [x7, #16]      // *..............................
        // ldp x15, x16, [x0, #16]      // *..............................
        // adcs x11, x13, x11           // *..............................
        // adcs x12, x15, x12           // *..............................
        // adcs x13, x16, x14           // .*.............................
        // cset x4, cs                  // .*.............................
        // cmp x5, #1                   // .*.............................
        // ldp x14, x15, [x1, #0]       // .*.............................
        // extr x16, x10, x6, #63       // *..............................
        // extr x10, x11, x10, #63      // *..............................
        // mov x6, x13                  // .*.............................
        // sbcs x14, x16, x14           // .*.............................
        // sbcs x10, x10, x15           // .*.............................
        // stp x14, x10, [x0, #0]       // ..*............................
        // ldp x10, x14, [x1, #16]      // .*.............................
        // extr x11, x12, x11, #63      // .*.............................
        // sbcs x10, x11, x10           // ..*............................
        // extr x11, x13, x12, #63      // .*.............................
        // sbcs x11, x11, x14           // ..*............................
        // stp x10, x11, [x0, #16]      // ..*............................
        // cset x5, cs                  // ..*............................

        slothy_zone3_end:


    add x0, x0, #32
    add x1, x1, #32
    add x7, x7, #32
    sub x3, x3, #1
    cbnz x3, .Ltoom_reuse_loop
    ldr x2, [x0]
    add x4, x4, x2
    extr x4, x4, x6, #63
    cmp x5, #1
    sbc x4, x4, xzr
    str x4, [x0]
    ret
.Ltoom_signed_product:
.Ltoom_widened_product:
    ldr x4, [x1, #512]
    ldr x5, [x2, #512]
    b .Ltoom_leaf4096_open
.Ltoom_leaf4096:
    mov x4, xzr
    mov x5, xzr
.Ltoom_leaf4096_open:
    b .Ltoom_leaf4096_body


.p2align 6
.type .Ltoom_leaf4096_body, %function
.Ltoom_leaf4096_body:
    stp x19, x20, [sp, #-48]!
    stp x21, x22, [sp, #16]
    stp x23, x30, [sp, #32]
    stp x24, x25, [sp, #-16]!
    sub sp, sp, #2048
    mov x19, x0
    mov x20, x1
    mov x21, x2
    mov x22, sp
    sub sp, sp, #3, lsl #12
    sub sp, sp, #2544
    mov x23, sp
    sub x25, x22, #1152
    mov x0, x22
    add x1, x23, #1152
    add x2, x22, #576
    add x3, x23, #1872
    mov x6, x4
    mov x7, x5
    mov x4, x20
    mov x5, x21
    str xzr, [x23, #3432]
    str xzr, [x23, #4280]
    str xzr, [x23, #5128]
    str xzr, [x23, #5976]
    str xzr, [x23, #6824]
    str xzr, [x23, #7672]
    str xzr, [x23, #8520]
    str xzr, [x23, #9368]
    bl .Ltoom_leaf4096_body_wk_pack_pair
    mov x0, x23
    mov x1, x22
    // Preserve the output pointer after the two 576-byte packed inputs.
    str x19, [sp, #15984]
    add x2, x1, #576
    add x0, x0, #2912
    mov x3, x25
    bl .Ltoom_leaf4096_body_wk_fused_short9
    add x3, x3, #144
    add x1, x3, #1152
    add x2, x3, #1728
    add x0, x0, #848
    bl .Ltoom_leaf4096_body_wk_fused_short9
    add x3, x3, #432
    add x1, sp, #1152
    add x2, sp, #1872
    add x0, x0, #848
    bl .Ltoom_leaf4096_body_wk_fused_short9
    sub x3, x3, #288
    add x1, x3, #1152
    add x2, x3, #1728
    add x0, x0, #848
    bl .Ltoom_leaf4096_body_wk_fused_short9
    add x3, x3, #144
    add x1, x3, #1152
    add x2, x3, #1728
    add x0, x0, #848
    bl .Ltoom_leaf4096_body_wk_fused_short9
    add x3, x3, #288
    add x1, sp, #1296
    add x2, sp, #2016
    add x0, x0, #848
    bl .Ltoom_leaf4096_body_wk_fused_short9
    add x3, x3, #144
    add x1, sp, #1440
    add x2, sp, #2160
    add x0, x0, #848
    bl .Ltoom_leaf4096_body_wk_fused_short9
    add x3, x3, #144
    add x1, sp, #1584
    add x2, sp, #2304
    add x0, x0, #848
    bl .Ltoom_leaf4096_body_wk_fused_short9
    add x1, sp, #1728
    add x2, sp, #2448
    add x3, sp, #2, lsl #12
    add x3, x3, #2032
    add x0, x0, #848
    bl .Ltoom_leaf4096_body_wk_fused_short9
    add x1, sp, #2592
    add x4, x1, #848
    add x5, x4, #1696
    add x6, x5, #1696
    add x7, x6, #1696
    add x8, x3, #1008
    sub x9, x0, #320
    add x2, x3, #2304
    add x25, x2, #1152
    // Project the center coefficients with the link register free.
    ldp q0, q1, [x4, #-560]
    ldp q2, q3, [x4, #0]
    add v0.2d, v0.2d, v2.2d
    ldp q2, q4, [x4, #-848]
    ldp q5, q6, [x5, #-848]
    sub v5.2d, v2.2d, v5.2d
    add v5.2d, v0.2d, v5.2d
    add v1.2d, v1.2d, v3.2d
    sub v3.2d, v4.2d, v6.2d
    add v3.2d, v1.2d, v3.2d
    stp q5, q3, [x8, #-720]
    ldp q6, q7, [x5, #288]
    ldp q8, q9, [x6, #-848]
    add v6.2d, v6.2d, v8.2d
    ldp q8, q10, [x6, #-560]
    ldp q11, q12, [x6, #288]
    sub v11.2d, v8.2d, v11.2d
    add v11.2d, v6.2d, v11.2d
    add v7.2d, v7.2d, v9.2d
    sub v9.2d, v10.2d, v12.2d
    add v9.2d, v7.2d, v9.2d
    stp q11, q9, [x8, #720]
    ldp q12, q13, [x7, #-848]
    sub v2.2d, v2.2d, v12.2d
    ldp q14, q15, [x4, #288]
    ldp q16, q17, [x5, #0]
    add v14.2d, v14.2d, v16.2d
    ldp q16, q18, [x5, #-560]
    sub v0.2d, v0.2d, v16.2d
    add v0.2d, v14.2d, v0.2d
    add v2.2d, v2.2d, v0.2d
    sub v4.2d, v4.2d, v13.2d
    add v15.2d, v15.2d, v17.2d
    sub v1.2d, v1.2d, v18.2d
    add v1.2d, v15.2d, v1.2d
    add v4.2d, v4.2d, v1.2d
    stp q2, q4, [x8, #-432]
    ldp q2, q4, [x7, #288]
    sub v8.2d, v8.2d, v2.2d
    ldp q16, q17, [x6, #0]
    sub v14.2d, v14.2d, v16.2d
    add v6.2d, v6.2d, v14.2d
    add v8.2d, v8.2d, v6.2d
    sub v10.2d, v10.2d, v4.2d
    sub v14.2d, v15.2d, v17.2d
    add v7.2d, v7.2d, v14.2d
    add v10.2d, v10.2d, v7.2d
    stp q8, q10, [x8, #432]
    ldp q8, q10, [x9, #0]
    sub v8.2d, v8.2d, v12.2d
    ldp q12, q14, [x7, #-560]
    ldp q15, q16, [x7, #0]
    add v12.2d, v12.2d, v15.2d
    sub v8.2d, v8.2d, v12.2d
    add v5.2d, v5.2d, v8.2d
    add v5.2d, v6.2d, v5.2d
    sub v6.2d, v10.2d, v13.2d
    add v8.2d, v14.2d, v16.2d
    sub v6.2d, v6.2d, v8.2d
    add v3.2d, v3.2d, v6.2d
    add v3.2d, v7.2d, v3.2d
    stp q5, q3, [x8, #-144]
    ldp q3, q5, [x9, #288]
    sub v2.2d, v3.2d, v2.2d
    sub v2.2d, v2.2d, v12.2d
    add v2.2d, v11.2d, v2.2d
    add v0.2d, v0.2d, v2.2d
    sub v2.2d, v5.2d, v4.2d
    sub v2.2d, v2.2d, v8.2d
    add v2.2d, v9.2d, v2.2d
    add v1.2d, v1.2d, v2.2d
    stp q0, q1, [x8, #144]
    ldp q0, q1, [x4, #-528]
    ldp q2, q3, [x4, #32]
    add v0.2d, v0.2d, v2.2d
    ldp q2, q4, [x4, #-816]
    ldp q5, q6, [x5, #-816]
    sub v5.2d, v2.2d, v5.2d
    add v5.2d, v0.2d, v5.2d
    add v1.2d, v1.2d, v3.2d
    sub v3.2d, v4.2d, v6.2d
    add v3.2d, v1.2d, v3.2d
    stp q5, q3, [x8, #-688]
    ldp q6, q7, [x5, #320]
    ldp q8, q9, [x6, #-816]
    add v6.2d, v6.2d, v8.2d
    ldp q8, q10, [x6, #-528]
    ldp q11, q12, [x6, #320]
    sub v11.2d, v8.2d, v11.2d
    add v11.2d, v6.2d, v11.2d
    add v7.2d, v7.2d, v9.2d
    sub v9.2d, v10.2d, v12.2d
    add v9.2d, v7.2d, v9.2d
    stp q11, q9, [x8, #752]
    ldp q12, q13, [x7, #-816]
    sub v2.2d, v2.2d, v12.2d
    ldp q14, q15, [x4, #320]
    ldp q16, q17, [x5, #32]
    add v14.2d, v14.2d, v16.2d
    ldp q16, q18, [x5, #-528]
    sub v0.2d, v0.2d, v16.2d
    add v0.2d, v14.2d, v0.2d
    add v2.2d, v2.2d, v0.2d
    sub v4.2d, v4.2d, v13.2d
    add v15.2d, v15.2d, v17.2d
    sub v1.2d, v1.2d, v18.2d
    add v1.2d, v15.2d, v1.2d
    add v4.2d, v4.2d, v1.2d
    stp q2, q4, [x8, #-400]
    ldp q2, q4, [x7, #320]
    sub v8.2d, v8.2d, v2.2d
    ldp q16, q17, [x6, #32]
    sub v14.2d, v14.2d, v16.2d
    add v6.2d, v6.2d, v14.2d
    add v8.2d, v8.2d, v6.2d
    sub v10.2d, v10.2d, v4.2d
    sub v14.2d, v15.2d, v17.2d
    add v7.2d, v7.2d, v14.2d
    add v10.2d, v10.2d, v7.2d
    stp q8, q10, [x8, #464]
    ldp q8, q10, [x9, #32]
    sub v8.2d, v8.2d, v12.2d
    ldp q12, q14, [x7, #-528]
    ldp q15, q16, [x7, #32]
    add v12.2d, v12.2d, v15.2d
    sub v8.2d, v8.2d, v12.2d
    add v5.2d, v5.2d, v8.2d
    add v5.2d, v6.2d, v5.2d
    sub v6.2d, v10.2d, v13.2d
    add v8.2d, v14.2d, v16.2d
    sub v6.2d, v6.2d, v8.2d
    add v3.2d, v3.2d, v6.2d
    add v3.2d, v7.2d, v3.2d
    stp q5, q3, [x8, #-112]
    ldp q3, q5, [x9, #320]
    sub v2.2d, v3.2d, v2.2d
    sub v2.2d, v2.2d, v12.2d
    add v2.2d, v11.2d, v2.2d
    add v0.2d, v0.2d, v2.2d
    sub v2.2d, v5.2d, v4.2d
    sub v2.2d, v2.2d, v8.2d
    add v2.2d, v9.2d, v2.2d
    add v1.2d, v1.2d, v2.2d
    stp q0, q1, [x8, #176]
    ldp q0, q1, [x4, #-496]
    ldp q2, q3, [x4, #64]
    add v0.2d, v0.2d, v2.2d
    ldp q2, q4, [x4, #-784]
    ldp q5, q6, [x5, #-784]
    sub v5.2d, v2.2d, v5.2d
    add v5.2d, v0.2d, v5.2d
    add v1.2d, v1.2d, v3.2d
    sub v3.2d, v4.2d, v6.2d
    add v3.2d, v1.2d, v3.2d
    stp q5, q3, [x8, #-656]
    ldp q6, q7, [x5, #352]
    ldp q8, q9, [x6, #-784]
    add v6.2d, v6.2d, v8.2d
    ldp q8, q10, [x6, #-496]
    ldp q11, q12, [x6, #352]
    sub v11.2d, v8.2d, v11.2d
    add v11.2d, v6.2d, v11.2d
    add v7.2d, v7.2d, v9.2d
    sub v9.2d, v10.2d, v12.2d
    add v9.2d, v7.2d, v9.2d
    stp q11, q9, [x8, #784]
    ldp q12, q13, [x7, #-784]
    sub v2.2d, v2.2d, v12.2d
    ldp q14, q15, [x4, #352]
    ldp q16, q17, [x5, #64]
    add v14.2d, v14.2d, v16.2d
    ldp q16, q18, [x5, #-496]
    sub v0.2d, v0.2d, v16.2d
    add v0.2d, v14.2d, v0.2d
    add v2.2d, v2.2d, v0.2d
    sub v4.2d, v4.2d, v13.2d
    add v15.2d, v15.2d, v17.2d
    sub v1.2d, v1.2d, v18.2d
    add v1.2d, v15.2d, v1.2d
    add v4.2d, v4.2d, v1.2d
    stp q2, q4, [x8, #-368]
    ldp q2, q4, [x7, #352]
    sub v8.2d, v8.2d, v2.2d
    ldp q16, q17, [x6, #64]
    sub v14.2d, v14.2d, v16.2d
    add v6.2d, v6.2d, v14.2d
    add v8.2d, v8.2d, v6.2d
    sub v10.2d, v10.2d, v4.2d
    sub v14.2d, v15.2d, v17.2d
    add v7.2d, v7.2d, v14.2d
    add v10.2d, v10.2d, v7.2d
    stp q8, q10, [x8, #496]
    ldp q8, q10, [x9, #64]
    sub v8.2d, v8.2d, v12.2d
    ldp q12, q14, [x7, #-496]
    ldp q15, q16, [x7, #64]
    add v12.2d, v12.2d, v15.2d
    sub v8.2d, v8.2d, v12.2d
    add v5.2d, v5.2d, v8.2d
    add v5.2d, v6.2d, v5.2d
    sub v6.2d, v10.2d, v13.2d
    add v8.2d, v14.2d, v16.2d
    sub v6.2d, v6.2d, v8.2d
    add v3.2d, v3.2d, v6.2d
    add v3.2d, v7.2d, v3.2d
    stp q5, q3, [x8, #-80]
    ldp q3, q5, [x9, #352]
    sub v2.2d, v3.2d, v2.2d
    sub v2.2d, v2.2d, v12.2d
    add v2.2d, v11.2d, v2.2d
    add v0.2d, v0.2d, v2.2d
    sub v2.2d, v5.2d, v4.2d
    sub v2.2d, v2.2d, v8.2d
    add v2.2d, v9.2d, v2.2d
    add v1.2d, v1.2d, v2.2d
    stp q0, q1, [x8, #208]
    ldp q0, q1, [x4, #-464]
    ldp q2, q3, [x4, #96]
    add v0.2d, v0.2d, v2.2d
    ldp q2, q4, [x4, #-752]
    ldp q5, q6, [x5, #-752]
    sub v5.2d, v2.2d, v5.2d
    add v5.2d, v0.2d, v5.2d
    add v1.2d, v1.2d, v3.2d
    sub v3.2d, v4.2d, v6.2d
    add v3.2d, v1.2d, v3.2d
    stp q5, q3, [x8, #-624]
    ldp q6, q7, [x5, #384]
    ldp q8, q9, [x6, #-752]
    add v6.2d, v6.2d, v8.2d
    ldp q8, q10, [x6, #-464]
    ldp q11, q12, [x6, #384]
    sub v11.2d, v8.2d, v11.2d
    add v11.2d, v6.2d, v11.2d
    add v7.2d, v7.2d, v9.2d
    sub v9.2d, v10.2d, v12.2d
    add v9.2d, v7.2d, v9.2d
    stp q11, q9, [x8, #816]
    ldp q12, q13, [x7, #-752]
    sub v2.2d, v2.2d, v12.2d
    ldp q14, q15, [x4, #384]
    ldp q16, q17, [x5, #96]
    add v14.2d, v14.2d, v16.2d
    ldp q16, q18, [x5, #-464]
    sub v0.2d, v0.2d, v16.2d
    add v0.2d, v14.2d, v0.2d
    add v2.2d, v2.2d, v0.2d
    sub v4.2d, v4.2d, v13.2d
    add v15.2d, v15.2d, v17.2d
    sub v1.2d, v1.2d, v18.2d
    add v1.2d, v15.2d, v1.2d
    add v4.2d, v4.2d, v1.2d
    stp q2, q4, [x8, #-336]
    ldp q2, q4, [x7, #384]
    sub v8.2d, v8.2d, v2.2d
    ldp q16, q17, [x6, #96]
    sub v14.2d, v14.2d, v16.2d
    add v6.2d, v6.2d, v14.2d
    add v8.2d, v8.2d, v6.2d
    sub v10.2d, v10.2d, v4.2d
    sub v14.2d, v15.2d, v17.2d
    add v7.2d, v7.2d, v14.2d
    add v10.2d, v10.2d, v7.2d
    stp q8, q10, [x8, #528]
    ldp q8, q10, [x9, #96]
    sub v8.2d, v8.2d, v12.2d
    ldp q12, q14, [x7, #-464]
    ldp q15, q16, [x7, #96]
    add v12.2d, v12.2d, v15.2d
    sub v8.2d, v8.2d, v12.2d
    add v5.2d, v5.2d, v8.2d
    add v5.2d, v6.2d, v5.2d
    sub v6.2d, v10.2d, v13.2d
    add v8.2d, v14.2d, v16.2d
    sub v6.2d, v6.2d, v8.2d
    add v3.2d, v3.2d, v6.2d
    add v3.2d, v7.2d, v3.2d
    stp q5, q3, [x8, #-48]
    ldp q3, q5, [x9, #384]
    sub v2.2d, v3.2d, v2.2d
    sub v2.2d, v2.2d, v12.2d
    add v2.2d, v11.2d, v2.2d
    add v0.2d, v0.2d, v2.2d
    sub v2.2d, v5.2d, v4.2d
    sub v2.2d, v2.2d, v8.2d
    add v2.2d, v9.2d, v2.2d
    add v1.2d, v1.2d, v2.2d
    stp q0, q1, [x8, #240]
    ldp q0, q1, [x4, #-432]
    ldp q2, q3, [x4, #128]
    add v0.2d, v0.2d, v2.2d
    ldp q2, q4, [x4, #-720]
    ldp q5, q6, [x5, #-720]
    sub v5.2d, v2.2d, v5.2d
    add v5.2d, v0.2d, v5.2d
    add v1.2d, v1.2d, v3.2d
    sub v3.2d, v4.2d, v6.2d
    add v3.2d, v1.2d, v3.2d
    stp q5, q3, [x8, #-592]
    ldp q6, q7, [x5, #416]
    ldp q8, q9, [x6, #-720]
    add v6.2d, v6.2d, v8.2d
    ldp q8, q10, [x6, #-432]
    ldp q11, q12, [x6, #416]
    sub v11.2d, v8.2d, v11.2d
    add v11.2d, v6.2d, v11.2d
    add v7.2d, v7.2d, v9.2d
    sub v9.2d, v10.2d, v12.2d
    add v9.2d, v7.2d, v9.2d
    stp q11, q9, [x8, #848]
    ldp q12, q13, [x7, #-720]
    sub v2.2d, v2.2d, v12.2d
    ldp q14, q15, [x4, #416]
    ldp q16, q17, [x5, #128]
    add v14.2d, v14.2d, v16.2d
    ldp q16, q18, [x5, #-432]
    sub v0.2d, v0.2d, v16.2d
    add v0.2d, v14.2d, v0.2d
    add v2.2d, v2.2d, v0.2d
    sub v4.2d, v4.2d, v13.2d
    add v15.2d, v15.2d, v17.2d
    sub v1.2d, v1.2d, v18.2d
    add v1.2d, v15.2d, v1.2d
    add v4.2d, v4.2d, v1.2d
    stp q2, q4, [x8, #-304]
    ldp q2, q4, [x7, #416]
    sub v8.2d, v8.2d, v2.2d
    ldp q16, q17, [x6, #128]
    sub v14.2d, v14.2d, v16.2d
    add v6.2d, v6.2d, v14.2d
    add v8.2d, v8.2d, v6.2d
    sub v10.2d, v10.2d, v4.2d
    sub v14.2d, v15.2d, v17.2d
    add v7.2d, v7.2d, v14.2d
    add v10.2d, v10.2d, v7.2d
    stp q8, q10, [x8, #560]
    ldp q8, q10, [x9, #128]
    sub v8.2d, v8.2d, v12.2d
    ldp q12, q14, [x7, #-432]
    ldp q15, q16, [x7, #128]
    add v12.2d, v12.2d, v15.2d
    sub v8.2d, v8.2d, v12.2d
    add v5.2d, v5.2d, v8.2d
    add v5.2d, v6.2d, v5.2d
    sub v6.2d, v10.2d, v13.2d
    add v8.2d, v14.2d, v16.2d
    sub v6.2d, v6.2d, v8.2d
    add v3.2d, v3.2d, v6.2d
    add v3.2d, v7.2d, v3.2d
    stp q5, q3, [x8, #-16]
    ldp q3, q5, [x9, #416]
    sub v2.2d, v3.2d, v2.2d
    sub v2.2d, v2.2d, v12.2d
    add v2.2d, v11.2d, v2.2d
    add v0.2d, v0.2d, v2.2d
    sub v2.2d, v5.2d, v4.2d
    sub v2.2d, v2.2d, v8.2d
    add v2.2d, v9.2d, v2.2d
    add v1.2d, v1.2d, v2.2d
    stp q0, q1, [x8, #272]
    ldp q0, q1, [x4, #-400]
    ldp q2, q3, [x4, #160]
    add v0.2d, v0.2d, v2.2d
    ldp q2, q4, [x4, #-688]
    ldp q5, q6, [x5, #-688]
    sub v5.2d, v2.2d, v5.2d
    add v5.2d, v0.2d, v5.2d
    add v1.2d, v1.2d, v3.2d
    sub v3.2d, v4.2d, v6.2d
    add v3.2d, v1.2d, v3.2d
    stp q5, q3, [x8, #-560]
    ldp q6, q7, [x5, #448]
    ldp q8, q9, [x6, #-688]
    add v6.2d, v6.2d, v8.2d
    ldp q8, q10, [x6, #-400]
    ldp q11, q12, [x6, #448]
    sub v11.2d, v8.2d, v11.2d
    add v11.2d, v6.2d, v11.2d
    add v7.2d, v7.2d, v9.2d
    sub v9.2d, v10.2d, v12.2d
    add v9.2d, v7.2d, v9.2d
    stp q11, q9, [x8, #880]
    ldp q12, q13, [x7, #-688]
    sub v2.2d, v2.2d, v12.2d
    ldp q14, q15, [x4, #448]
    ldp q16, q17, [x5, #160]
    add v14.2d, v14.2d, v16.2d
    ldp q16, q18, [x5, #-400]
    sub v0.2d, v0.2d, v16.2d
    add v0.2d, v14.2d, v0.2d
    add v2.2d, v2.2d, v0.2d
    sub v4.2d, v4.2d, v13.2d
    add v15.2d, v15.2d, v17.2d
    sub v1.2d, v1.2d, v18.2d
    add v1.2d, v15.2d, v1.2d
    add v4.2d, v4.2d, v1.2d
    stp q2, q4, [x8, #-272]
    ldp q2, q4, [x7, #448]
    sub v8.2d, v8.2d, v2.2d
    ldp q16, q17, [x6, #160]
    sub v14.2d, v14.2d, v16.2d
    add v6.2d, v6.2d, v14.2d
    add v8.2d, v8.2d, v6.2d
    sub v10.2d, v10.2d, v4.2d
    sub v14.2d, v15.2d, v17.2d
    add v7.2d, v7.2d, v14.2d
    add v10.2d, v10.2d, v7.2d
    stp q8, q10, [x8, #592]
    ldp q8, q10, [x9, #160]
    sub v8.2d, v8.2d, v12.2d
    ldp q12, q14, [x7, #-400]
    ldp q15, q16, [x7, #160]
    add v12.2d, v12.2d, v15.2d
    sub v8.2d, v8.2d, v12.2d
    add v5.2d, v5.2d, v8.2d
    add v5.2d, v6.2d, v5.2d
    sub v6.2d, v10.2d, v13.2d
    add v8.2d, v14.2d, v16.2d
    sub v6.2d, v6.2d, v8.2d
    add v3.2d, v3.2d, v6.2d
    add v3.2d, v7.2d, v3.2d
    stp q5, q3, [x8, #16]
    ldp q3, q5, [x9, #448]
    sub v2.2d, v3.2d, v2.2d
    sub v2.2d, v2.2d, v12.2d
    add v2.2d, v11.2d, v2.2d
    add v0.2d, v0.2d, v2.2d
    sub v2.2d, v5.2d, v4.2d
    sub v2.2d, v2.2d, v8.2d
    add v2.2d, v9.2d, v2.2d
    add v1.2d, v1.2d, v2.2d
    stp q0, q1, [x8, #304]
    ldp q0, q1, [x4, #-368]
    ldp q2, q3, [x4, #192]
    add v0.2d, v0.2d, v2.2d
    ldp q2, q4, [x4, #-656]
    ldp q5, q6, [x5, #-656]
    sub v5.2d, v2.2d, v5.2d
    add v5.2d, v0.2d, v5.2d
    add v1.2d, v1.2d, v3.2d
    sub v3.2d, v4.2d, v6.2d
    add v3.2d, v1.2d, v3.2d
    stp q5, q3, [x8, #-528]
    ldp q6, q7, [x5, #480]
    ldp q8, q9, [x6, #-656]
    add v6.2d, v6.2d, v8.2d
    ldp q8, q10, [x6, #-368]
    ldp q11, q12, [x6, #480]
    sub v11.2d, v8.2d, v11.2d
    add v11.2d, v6.2d, v11.2d
    add v7.2d, v7.2d, v9.2d
    sub v9.2d, v10.2d, v12.2d
    add v9.2d, v7.2d, v9.2d
    stp q11, q9, [x8, #912]
    ldp q12, q13, [x7, #-656]
    sub v2.2d, v2.2d, v12.2d
    ldp q14, q15, [x4, #480]
    ldp q16, q17, [x5, #192]
    add v14.2d, v14.2d, v16.2d
    ldp q16, q18, [x5, #-368]
    sub v0.2d, v0.2d, v16.2d
    add v0.2d, v14.2d, v0.2d
    add v2.2d, v2.2d, v0.2d
    sub v4.2d, v4.2d, v13.2d
    add v15.2d, v15.2d, v17.2d
    sub v1.2d, v1.2d, v18.2d
    add v1.2d, v15.2d, v1.2d
    add v4.2d, v4.2d, v1.2d
    stp q2, q4, [x8, #-240]
    ldp q2, q4, [x7, #480]
    sub v8.2d, v8.2d, v2.2d
    ldp q16, q17, [x6, #192]
    sub v14.2d, v14.2d, v16.2d
    add v6.2d, v6.2d, v14.2d
    add v8.2d, v8.2d, v6.2d
    sub v10.2d, v10.2d, v4.2d
    sub v14.2d, v15.2d, v17.2d
    add v7.2d, v7.2d, v14.2d
    add v10.2d, v10.2d, v7.2d
    stp q8, q10, [x8, #624]
    ldp q8, q10, [x9, #192]
    sub v8.2d, v8.2d, v12.2d
    ldp q12, q14, [x7, #-368]
    ldp q15, q16, [x7, #192]
    add v12.2d, v12.2d, v15.2d
    sub v8.2d, v8.2d, v12.2d
    add v5.2d, v5.2d, v8.2d
    add v5.2d, v6.2d, v5.2d
    sub v6.2d, v10.2d, v13.2d
    add v8.2d, v14.2d, v16.2d
    sub v6.2d, v6.2d, v8.2d
    add v3.2d, v3.2d, v6.2d
    add v3.2d, v7.2d, v3.2d
    stp q5, q3, [x8, #48]
    ldp q3, q5, [x9, #480]
    sub v2.2d, v3.2d, v2.2d
    sub v2.2d, v2.2d, v12.2d
    add v2.2d, v11.2d, v2.2d
    add v0.2d, v0.2d, v2.2d
    sub v2.2d, v5.2d, v4.2d
    sub v2.2d, v2.2d, v8.2d
    add v2.2d, v9.2d, v2.2d
    add v1.2d, v1.2d, v2.2d
    stp q0, q1, [x8, #336]
    ldp q0, q1, [x4, #-336]
    ldp q2, q3, [x4, #224]
    add v0.2d, v0.2d, v2.2d
    ldp q2, q4, [x4, #-624]
    ldp q5, q6, [x5, #-624]
    sub v5.2d, v2.2d, v5.2d
    add v5.2d, v0.2d, v5.2d
    add v1.2d, v1.2d, v3.2d
    sub v3.2d, v4.2d, v6.2d
    add v3.2d, v1.2d, v3.2d
    stp q5, q3, [x8, #-496]
    ldp q6, q7, [x5, #512]
    ldp q8, q9, [x6, #-624]
    add v6.2d, v6.2d, v8.2d
    ldp q8, q10, [x6, #-336]
    ldp q11, q12, [x6, #512]
    sub v11.2d, v8.2d, v11.2d
    add v11.2d, v6.2d, v11.2d
    add v7.2d, v7.2d, v9.2d
    sub v9.2d, v10.2d, v12.2d
    add v9.2d, v7.2d, v9.2d
    stp q11, q9, [x8, #944]
    ldp q12, q13, [x7, #-624]
    sub v2.2d, v2.2d, v12.2d
    ldp q14, q15, [x4, #512]
    ldp q16, q17, [x5, #224]
    add v14.2d, v14.2d, v16.2d
    ldp q16, q18, [x5, #-336]
    sub v0.2d, v0.2d, v16.2d
    add v0.2d, v14.2d, v0.2d
    add v2.2d, v2.2d, v0.2d
    sub v4.2d, v4.2d, v13.2d
    add v15.2d, v15.2d, v17.2d
    sub v1.2d, v1.2d, v18.2d
    add v1.2d, v15.2d, v1.2d
    add v4.2d, v4.2d, v1.2d
    stp q2, q4, [x8, #-208]
    ldp q2, q4, [x7, #512]
    sub v8.2d, v8.2d, v2.2d
    ldp q16, q17, [x6, #224]
    sub v14.2d, v14.2d, v16.2d
    add v6.2d, v6.2d, v14.2d
    add v8.2d, v8.2d, v6.2d
    sub v10.2d, v10.2d, v4.2d
    sub v14.2d, v15.2d, v17.2d
    add v7.2d, v7.2d, v14.2d
    add v10.2d, v10.2d, v7.2d
    stp q8, q10, [x8, #656]
    ldp q8, q10, [x9, #224]
    sub v8.2d, v8.2d, v12.2d
    ldp q12, q14, [x7, #-336]
    ldp q15, q16, [x7, #224]
    add v12.2d, v12.2d, v15.2d
    sub v8.2d, v8.2d, v12.2d
    add v5.2d, v5.2d, v8.2d
    add v5.2d, v6.2d, v5.2d
    sub v6.2d, v10.2d, v13.2d
    add v8.2d, v14.2d, v16.2d
    sub v6.2d, v6.2d, v8.2d
    add v3.2d, v3.2d, v6.2d
    add v3.2d, v7.2d, v3.2d
    stp q5, q3, [x8, #80]
    ldp q3, q5, [x9, #512]
    sub v2.2d, v3.2d, v2.2d
    sub v2.2d, v2.2d, v12.2d
    add v2.2d, v11.2d, v2.2d
    add v0.2d, v0.2d, v2.2d
    sub v2.2d, v5.2d, v4.2d
    sub v2.2d, v2.2d, v8.2d
    add v2.2d, v9.2d, v2.2d
    add v1.2d, v1.2d, v2.2d
    stp q0, q1, [x8, #368]
    ldr q0, [x1, #544]
    ldp q1, q2, [x4, #256]
    add v0.2d, v0.2d, v1.2d
    ldp q1, q3, [x4, #-592]
    ldp q4, q5, [x5, #-592]
    sub v4.2d, v1.2d, v4.2d
    add v4.2d, v0.2d, v4.2d
    sub v5.2d, v3.2d, v5.2d
    add v5.2d, v2.2d, v5.2d
    stp q4, q5, [x8, #-464]
    ldr q6, [x5, #544]
    ldp q7, q8, [x6, #-592]
    add v6.2d, v6.2d, v7.2d
    ldr q7, [x1, #3936]
    ldr q9, [x6, #544]
    sub v9.2d, v7.2d, v9.2d
    add v9.2d, v6.2d, v9.2d
    stp q9, q8, [x8, #976]
    ldp q10, q11, [x7, #-592]
    sub v1.2d, v1.2d, v10.2d
    ldr q12, [x4, #544]
    ldp q13, q14, [x5, #256]
    add v12.2d, v12.2d, v13.2d
    ldr q13, [x1, #2240]
    sub v0.2d, v0.2d, v13.2d
    add v0.2d, v12.2d, v0.2d
    add v1.2d, v1.2d, v0.2d
    add v2.2d, v2.2d, v14.2d
    sub v3.2d, v3.2d, v11.2d
    add v3.2d, v2.2d, v3.2d
    stp q1, q3, [x8, #-176]
    ldr q1, [x7, #544]
    sub v3.2d, v7.2d, v1.2d
    ldp q7, q13, [x6, #256]
    sub v7.2d, v12.2d, v7.2d
    add v6.2d, v6.2d, v7.2d
    add v3.2d, v3.2d, v6.2d
    sub v7.2d, v14.2d, v13.2d
    add v7.2d, v8.2d, v7.2d
    stp q3, q7, [x8, #688]
    ldp q3, q12, [x9, #256]
    sub v3.2d, v3.2d, v10.2d
    ldr q10, [x1, #5632]
    ldp q13, q14, [x7, #256]
    add v10.2d, v10.2d, v13.2d
    sub v3.2d, v3.2d, v10.2d
    add v3.2d, v4.2d, v3.2d
    add v3.2d, v6.2d, v3.2d
    sub v4.2d, v12.2d, v11.2d
    sub v4.2d, v4.2d, v14.2d
    add v5.2d, v5.2d, v7.2d
    add v4.2d, v4.2d, v5.2d
    stp q3, q4, [x8, #112]
    ldr q3, [x9, #544]
    sub v1.2d, v3.2d, v1.2d
    sub v1.2d, v1.2d, v10.2d
    add v1.2d, v9.2d, v1.2d
    add v0.2d, v0.2d, v1.2d
    sub v1.2d, v8.2d, v14.2d
    add v1.2d, v2.2d, v1.2d
    stp q0, q1, [x8, #400]
    ldp q0, q1, [x4, #-144]
    ldp q2, q3, [x4, #560]
    add v0.2d, v0.2d, v2.2d
    ldp q2, q4, [x4, #-288]
    ldp q5, q6, [x5, #-288]
    sub v5.2d, v2.2d, v5.2d
    add v5.2d, v0.2d, v5.2d
    add v1.2d, v1.2d, v3.2d
    sub v3.2d, v4.2d, v6.2d
    add v3.2d, v1.2d, v3.2d
    stp q5, q3, [x2, #144]
    ldp q6, q7, [x5, #704]
    ldp q8, q9, [x6, #-288]
    add v6.2d, v6.2d, v8.2d
    ldp q8, q10, [x6, #-144]
    ldp q11, q12, [x6, #704]
    sub v11.2d, v8.2d, v11.2d
    add v11.2d, v6.2d, v11.2d
    add v7.2d, v7.2d, v9.2d
    sub v9.2d, v10.2d, v12.2d
    add v9.2d, v7.2d, v9.2d
    stp q11, q9, [x2, #864]
    ldp q12, q13, [x7, #-288]
    sub v2.2d, v2.2d, v12.2d
    ldp q14, q15, [x4, #704]
    ldp q16, q17, [x5, #560]
    add v14.2d, v14.2d, v16.2d
    ldp q16, q18, [x5, #-144]
    sub v0.2d, v0.2d, v16.2d
    add v0.2d, v14.2d, v0.2d
    add v2.2d, v2.2d, v0.2d
    sub v4.2d, v4.2d, v13.2d
    add v15.2d, v15.2d, v17.2d
    sub v1.2d, v1.2d, v18.2d
    add v1.2d, v15.2d, v1.2d
    add v4.2d, v4.2d, v1.2d
    stp q2, q4, [x2, #288]
    ldp q2, q4, [x7, #704]
    sub v8.2d, v8.2d, v2.2d
    ldp q16, q17, [x6, #560]
    sub v14.2d, v14.2d, v16.2d
    add v6.2d, v6.2d, v14.2d
    add v8.2d, v8.2d, v6.2d
    sub v10.2d, v10.2d, v4.2d
    sub v14.2d, v15.2d, v17.2d
    add v7.2d, v7.2d, v14.2d
    add v10.2d, v10.2d, v7.2d
    stp q8, q10, [x2, #720]
    ldp q8, q10, [x9, #560]
    sub v8.2d, v8.2d, v12.2d
    ldp q12, q14, [x7, #-144]
    ldp q15, q16, [x7, #560]
    add v12.2d, v12.2d, v15.2d
    sub v8.2d, v8.2d, v12.2d
    add v5.2d, v5.2d, v8.2d
    add v5.2d, v6.2d, v5.2d
    sub v6.2d, v10.2d, v13.2d
    add v8.2d, v14.2d, v16.2d
    sub v6.2d, v6.2d, v8.2d
    add v3.2d, v3.2d, v6.2d
    add v3.2d, v7.2d, v3.2d
    stp q5, q3, [x2, #432]
    ldp q3, q5, [x9, #704]
    sub v2.2d, v3.2d, v2.2d
    sub v2.2d, v2.2d, v12.2d
    add v2.2d, v11.2d, v2.2d
    add v0.2d, v0.2d, v2.2d
    sub v2.2d, v5.2d, v4.2d
    sub v2.2d, v2.2d, v8.2d
    add v2.2d, v9.2d, v2.2d
    add v1.2d, v1.2d, v2.2d
    stp q0, q1, [x2, #576]
    ldp q0, q1, [x4, #-112]
    ldp q2, q3, [x4, #592]
    add v0.2d, v0.2d, v2.2d
    ldp q2, q4, [x4, #-256]
    ldp q5, q6, [x5, #-256]
    sub v5.2d, v2.2d, v5.2d
    add v5.2d, v0.2d, v5.2d
    add v1.2d, v1.2d, v3.2d
    sub v3.2d, v4.2d, v6.2d
    add v3.2d, v1.2d, v3.2d
    stp q5, q3, [x2, #176]
    ldp q6, q7, [x5, #736]
    ldp q8, q9, [x6, #-256]
    add v6.2d, v6.2d, v8.2d
    ldp q8, q10, [x6, #-112]
    ldp q11, q12, [x6, #736]
    sub v11.2d, v8.2d, v11.2d
    add v11.2d, v6.2d, v11.2d
    add v7.2d, v7.2d, v9.2d
    sub v9.2d, v10.2d, v12.2d
    add v9.2d, v7.2d, v9.2d
    stp q11, q9, [x2, #896]
    ldp q12, q13, [x7, #-256]
    sub v2.2d, v2.2d, v12.2d
    ldp q14, q15, [x4, #736]
    ldp q16, q17, [x5, #592]
    add v14.2d, v14.2d, v16.2d
    ldp q16, q18, [x5, #-112]
    sub v0.2d, v0.2d, v16.2d
    add v0.2d, v14.2d, v0.2d
    add v2.2d, v2.2d, v0.2d
    sub v4.2d, v4.2d, v13.2d
    add v15.2d, v15.2d, v17.2d
    sub v1.2d, v1.2d, v18.2d
    add v1.2d, v15.2d, v1.2d
    add v4.2d, v4.2d, v1.2d
    stp q2, q4, [x2, #320]
    ldp q2, q4, [x7, #736]
    sub v8.2d, v8.2d, v2.2d
    ldp q16, q17, [x6, #592]
    sub v14.2d, v14.2d, v16.2d
    add v6.2d, v6.2d, v14.2d
    add v8.2d, v8.2d, v6.2d
    sub v10.2d, v10.2d, v4.2d
    sub v14.2d, v15.2d, v17.2d
    add v7.2d, v7.2d, v14.2d
    add v10.2d, v10.2d, v7.2d
    stp q8, q10, [x2, #752]
    ldp q8, q10, [x9, #592]
    sub v8.2d, v8.2d, v12.2d
    ldp q12, q14, [x7, #-112]
    ldp q15, q16, [x7, #592]
    add v12.2d, v12.2d, v15.2d
    sub v8.2d, v8.2d, v12.2d
    add v5.2d, v5.2d, v8.2d
    add v5.2d, v6.2d, v5.2d
    sub v6.2d, v10.2d, v13.2d
    add v8.2d, v14.2d, v16.2d
    sub v6.2d, v6.2d, v8.2d
    add v3.2d, v3.2d, v6.2d
    add v3.2d, v7.2d, v3.2d
    stp q5, q3, [x2, #464]
    ldp q3, q5, [x9, #736]
    sub v2.2d, v3.2d, v2.2d
    sub v2.2d, v2.2d, v12.2d
    add v2.2d, v11.2d, v2.2d
    add v0.2d, v0.2d, v2.2d
    sub v2.2d, v5.2d, v4.2d
    sub v2.2d, v2.2d, v8.2d
    add v2.2d, v9.2d, v2.2d
    add v1.2d, v1.2d, v2.2d
    stp q0, q1, [x2, #608]
    ldp q0, q1, [x4, #-80]
    ldp q2, q3, [x4, #624]
    add v0.2d, v0.2d, v2.2d
    ldp q2, q4, [x4, #-224]
    ldp q5, q6, [x5, #-224]
    sub v5.2d, v2.2d, v5.2d
    add v5.2d, v0.2d, v5.2d
    add v1.2d, v1.2d, v3.2d
    sub v3.2d, v4.2d, v6.2d
    add v3.2d, v1.2d, v3.2d
    stp q5, q3, [x2, #208]
    ldp q6, q7, [x5, #768]
    ldp q8, q9, [x6, #-224]
    add v6.2d, v6.2d, v8.2d
    ldp q8, q10, [x6, #-80]
    ldp q11, q12, [x6, #768]
    sub v11.2d, v8.2d, v11.2d
    add v11.2d, v6.2d, v11.2d
    add v7.2d, v7.2d, v9.2d
    sub v9.2d, v10.2d, v12.2d
    add v9.2d, v7.2d, v9.2d
    stp q11, q9, [x2, #928]
    ldp q12, q13, [x7, #-224]
    sub v2.2d, v2.2d, v12.2d
    ldp q14, q15, [x4, #768]
    ldp q16, q17, [x5, #624]
    add v14.2d, v14.2d, v16.2d
    ldp q16, q18, [x5, #-80]
    sub v0.2d, v0.2d, v16.2d
    add v0.2d, v14.2d, v0.2d
    add v2.2d, v2.2d, v0.2d
    sub v4.2d, v4.2d, v13.2d
    add v15.2d, v15.2d, v17.2d
    sub v1.2d, v1.2d, v18.2d
    add v1.2d, v15.2d, v1.2d
    add v4.2d, v4.2d, v1.2d
    stp q2, q4, [x2, #352]
    ldp q2, q4, [x7, #768]
    sub v8.2d, v8.2d, v2.2d
    ldp q16, q17, [x6, #624]
    sub v14.2d, v14.2d, v16.2d
    add v6.2d, v6.2d, v14.2d
    add v8.2d, v8.2d, v6.2d
    sub v10.2d, v10.2d, v4.2d
    sub v14.2d, v15.2d, v17.2d
    add v7.2d, v7.2d, v14.2d
    add v10.2d, v10.2d, v7.2d
    stp q8, q10, [x2, #784]
    ldp q8, q10, [x9, #624]
    sub v8.2d, v8.2d, v12.2d
    ldp q12, q14, [x7, #-80]
    ldp q15, q16, [x7, #624]
    add v12.2d, v12.2d, v15.2d
    sub v8.2d, v8.2d, v12.2d
    add v5.2d, v5.2d, v8.2d
    add v5.2d, v6.2d, v5.2d
    sub v6.2d, v10.2d, v13.2d
    add v8.2d, v14.2d, v16.2d
    sub v6.2d, v6.2d, v8.2d
    add v3.2d, v3.2d, v6.2d
    add v3.2d, v7.2d, v3.2d
    stp q5, q3, [x2, #496]
    ldp q3, q5, [x9, #768]
    sub v2.2d, v3.2d, v2.2d
    sub v2.2d, v2.2d, v12.2d
    add v2.2d, v11.2d, v2.2d
    add v0.2d, v0.2d, v2.2d
    sub v2.2d, v5.2d, v4.2d
    sub v2.2d, v2.2d, v8.2d
    add v2.2d, v9.2d, v2.2d
    add v1.2d, v1.2d, v2.2d
    stp q0, q1, [x2, #640]
    ldp q0, q1, [x4, #-48]
    ldp q2, q3, [x4, #656]
    add v0.2d, v0.2d, v2.2d
    ldp q2, q4, [x4, #-192]
    ldp q5, q6, [x5, #-192]
    sub v5.2d, v2.2d, v5.2d
    add v5.2d, v0.2d, v5.2d
    add v1.2d, v1.2d, v3.2d
    sub v3.2d, v4.2d, v6.2d
    add v3.2d, v1.2d, v3.2d
    stp q5, q3, [x2, #240]
    ldp q6, q7, [x5, #800]
    ldp q8, q9, [x6, #-192]
    add v6.2d, v6.2d, v8.2d
    ldp q8, q10, [x6, #-48]
    ldp q11, q12, [x6, #800]
    sub v11.2d, v8.2d, v11.2d
    add v11.2d, v6.2d, v11.2d
    add v7.2d, v7.2d, v9.2d
    sub v9.2d, v10.2d, v12.2d
    add v9.2d, v7.2d, v9.2d
    stp q11, q9, [x2, #960]
    ldp q12, q13, [x7, #-192]
    sub v2.2d, v2.2d, v12.2d
    ldp q14, q15, [x4, #800]
    ldp q16, q17, [x5, #656]
    add v14.2d, v14.2d, v16.2d
    ldp q16, q18, [x5, #-48]
    sub v0.2d, v0.2d, v16.2d
    add v0.2d, v14.2d, v0.2d
    add v2.2d, v2.2d, v0.2d
    sub v4.2d, v4.2d, v13.2d
    add v15.2d, v15.2d, v17.2d
    sub v1.2d, v1.2d, v18.2d
    add v1.2d, v15.2d, v1.2d
    add v4.2d, v4.2d, v1.2d
    stp q2, q4, [x2, #384]
    ldp q2, q4, [x7, #800]
    sub v8.2d, v8.2d, v2.2d
    ldp q16, q17, [x6, #656]
    sub v14.2d, v14.2d, v16.2d
    add v6.2d, v6.2d, v14.2d
    add v8.2d, v8.2d, v6.2d
    sub v10.2d, v10.2d, v4.2d
    sub v14.2d, v15.2d, v17.2d
    add v7.2d, v7.2d, v14.2d
    add v10.2d, v10.2d, v7.2d
    stp q8, q10, [x2, #816]
    ldp q8, q10, [x9, #656]
    sub v8.2d, v8.2d, v12.2d
    ldp q12, q14, [x7, #-48]
    ldp q15, q16, [x7, #656]
    add v12.2d, v12.2d, v15.2d
    sub v8.2d, v8.2d, v12.2d
    add v5.2d, v5.2d, v8.2d
    add v5.2d, v6.2d, v5.2d
    sub v6.2d, v10.2d, v13.2d
    add v8.2d, v14.2d, v16.2d
    sub v6.2d, v6.2d, v8.2d
    add v3.2d, v3.2d, v6.2d
    add v3.2d, v7.2d, v3.2d
    stp q5, q3, [x2, #528]
    ldp q3, q5, [x9, #800]
    sub v2.2d, v3.2d, v2.2d
    sub v2.2d, v2.2d, v12.2d
    add v2.2d, v11.2d, v2.2d
    add v0.2d, v0.2d, v2.2d
    sub v2.2d, v5.2d, v4.2d
    sub v2.2d, v2.2d, v8.2d
    add v2.2d, v9.2d, v2.2d
    add v1.2d, v1.2d, v2.2d
    stp q0, q1, [x2, #672]
    ldr q0, [x1, #832]
    ldr q1, [x4, #688]
    add v0.2d, v0.2d, v1.2d
    ldr q1, [x1, #688]
    ldr q2, [x1, #2384]
    sub v2.2d, v1.2d, v2.2d
    add v2.2d, v0.2d, v2.2d
    str q2, [x2, #272]
    ldr q3, [x5, #832]
    ldr q4, [x1, #4080]
    add v3.2d, v3.2d, v4.2d
    ldr q4, [x1, #4224]
    ldr q5, [x6, #832]
    sub v5.2d, v4.2d, v5.2d
    add v5.2d, v3.2d, v5.2d
    str q5, [x2, #992]
    ldr q6, [x1, #5776]
    sub v1.2d, v1.2d, v6.2d
    ldr q7, [x4, #832]
    ldr q8, [x5, #688]
    add v7.2d, v7.2d, v8.2d
    ldr q8, [x1, #2528]
    sub v0.2d, v0.2d, v8.2d
    add v0.2d, v7.2d, v0.2d
    add v1.2d, v1.2d, v0.2d
    str q1, [x2, #416]
    ldr q1, [x7, #832]
    sub v4.2d, v4.2d, v1.2d
    ldr q8, [x6, #688]
    sub v7.2d, v7.2d, v8.2d
    add v3.2d, v3.2d, v7.2d
    add v4.2d, v4.2d, v3.2d
    str q4, [x2, #848]
    ldr q4, [x9, #688]
    sub v4.2d, v4.2d, v6.2d
    ldr q6, [x1, #5920]
    ldr q7, [x7, #688]
    add v6.2d, v6.2d, v7.2d
    sub v4.2d, v4.2d, v6.2d
    add v2.2d, v2.2d, v4.2d
    add v2.2d, v3.2d, v2.2d
    str q2, [x2, #560]
    ldr d2, [x9, #832]
    sub v1.2d, v2.2d, v1.2d
    sub v1.2d, v1.2d, v6.2d
    add v1.2d, v5.2d, v1.2d
    add v0.2d, v0.2d, v1.2d
    str q0, [x2, #704]
    ldr x19, [sp, #15984]
    mov x23, sp
    add x20, x19, #512
    mov x11, xzr
    mov x12, xzr
    mov x10, xzr
    add x24, x23, #2848
    add x26, x24, #432
    ldp x17, x5, [x26, #-128]
    ldp x15, x13, [x24, #-256]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    and x9, x10, #0x1ffffffffffffff
    ldp x15, x11, [x24, #-240]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #57
    ubfx x9, x10, #7, #50
    ldp x17, x5, [x26, #-112]
    ldp x15, x13, [x24, #-224]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #50
    stp x8, x9, [x20, #-512]
    ubfx x9, x10, #14, #43
    ldp x15, x11, [x24, #-208]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #43
    ubfx x9, x10, #21, #36
    ldp x17, x5, [x26, #-96]
    ldp x15, x13, [x24, #-192]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #36
    stp x8, x9, [x20, #-496]
    ubfx x9, x10, #28, #29
    ldp x15, x11, [x24, #-176]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #29
    ubfx x9, x10, #35, #22
    ldp x17, x5, [x26, #-80]
    ldp x15, x13, [x24, #-160]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #22
    stp x8, x9, [x20, #-480]
    ubfx x9, x10, #42, #15
    ldp x15, x11, [x24, #-144]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #15
    ubfx x9, x10, #49, #8
    ldp x17, x5, [x26, #-64]
    ldp x15, x13, [x24, #-128]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #8
    stp x8, x9, [x20, #-464]
    ubfx x9, x10, #56, #1
    ldp x15, x11, [x24, #-112]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    bfi x9, x10, #1, #57
    ldp x17, x5, [x26, #-48]
    ldp x15, x13, [x24, #-96]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #58
    ubfx x9, x10, #6, #51
    ldp x15, x11, [x24, #-80]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #51
    stp x8, x9, [x20, #-448]
    ubfx x9, x10, #13, #44
    ldp x17, x5, [x26, #-32]
    ldp x15, x13, [x24, #-64]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #44
    ubfx x9, x10, #20, #37
    ldp x15, x11, [x24, #-48]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #37
    stp x8, x9, [x20, #-432]
    ubfx x9, x10, #27, #30
    ldp x17, x5, [x26, #-16]
    ldp x15, x13, [x24, #-32]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #30
    ubfx x9, x10, #34, #23
    ldp x15, x11, [x24, #-16]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #23
    stp x8, x9, [x20, #-416]
    ubfx x9, x10, #41, #16
    ldp x17, x5, [x26, #0]
    ldp x15, x13, [x24, #0]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #16
    ubfx x9, x10, #48, #9
    ldp x15, x11, [x24, #16]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #9
    stp x8, x9, [x20, #-400]
    ubfx x9, x10, #55, #2
    add x24, x23, #2, lsl #12
    add x24, x24, #2576
    add x26, x24, #2032
    ldp x17, x5, [x26, #-128]
    ldp x15, x13, [x24, #-256]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    bfi x9, x10, #2, #57
    ldp x15, x11, [x24, #-240]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #59
    ubfx x9, x10, #5, #52
    ldp x17, x5, [x26, #-112]
    ldp x15, x13, [x24, #-224]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #52
    stp x8, x9, [x20, #-384]
    ubfx x9, x10, #12, #45
    ldp x15, x11, [x24, #-208]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #45
    ubfx x9, x10, #19, #38
    ldp x17, x5, [x26, #-96]
    ldp x15, x13, [x24, #-192]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #38
    stp x8, x9, [x20, #-368]
    ubfx x9, x10, #26, #31
    ldp x15, x11, [x24, #-176]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #31
    ubfx x9, x10, #33, #24
    ldp x17, x5, [x26, #-80]
    ldp x15, x13, [x24, #-160]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #24
    stp x8, x9, [x20, #-352]
    ubfx x9, x10, #40, #17
    ldp x15, x11, [x24, #-144]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #17
    ubfx x9, x10, #47, #10
    ldp x17, x5, [x26, #-64]
    ldp x15, x13, [x24, #-128]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #10
    stp x8, x9, [x20, #-336]
    ubfx x9, x10, #54, #3
    ldp x15, x11, [x24, #-112]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    bfi x9, x10, #3, #57
    ldp x17, x5, [x26, #-48]
    ldp x15, x13, [x24, #-96]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #60
    ubfx x9, x10, #4, #53
    ldp x15, x11, [x24, #-80]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #53
    stp x8, x9, [x20, #-320]
    ubfx x9, x10, #11, #46
    ldp x17, x5, [x26, #-32]
    ldp x15, x13, [x24, #-64]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #46
    ubfx x9, x10, #18, #39
    ldp x15, x11, [x24, #-48]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #39
    stp x8, x9, [x20, #-304]
    ubfx x9, x10, #25, #32
    ldp x17, x5, [x26, #-16]
    ldp x15, x13, [x24, #-32]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #32
    ubfx x9, x10, #32, #25
    ldp x15, x11, [x24, #-16]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #25
    stp x8, x9, [x20, #-288]
    ubfx x9, x10, #39, #18
    ldp x17, x5, [x26, #0]
    ldp x15, x13, [x24, #0]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #18
    ubfx x9, x10, #46, #11
    ldp x15, x11, [x24, #16]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #11
    stp x8, x9, [x20, #-272]
    ubfx x9, x10, #53, #4
    ldp x17, x5, [x26, #16]
    ldp x15, x13, [x24, #32]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    bfi x9, x10, #4, #57
    ldp x15, x11, [x24, #48]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #61
    ubfx x9, x10, #3, #54
    ldp x17, x5, [x26, #32]
    ldp x15, x13, [x24, #64]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #54
    stp x8, x9, [x20, #-256]
    ubfx x9, x10, #10, #47
    ldp x15, x11, [x24, #80]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #47
    ubfx x9, x10, #17, #40
    ldp x17, x5, [x26, #48]
    ldp x15, x13, [x24, #96]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #40
    stp x8, x9, [x20, #-240]
    ubfx x9, x10, #24, #33
    ldp x15, x11, [x24, #112]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #33
    ubfx x9, x10, #31, #26
    ldp x17, x5, [x26, #64]
    ldp x15, x13, [x24, #128]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #26
    stp x8, x9, [x20, #-224]
    ubfx x9, x10, #38, #19
    ldp x15, x11, [x24, #144]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #19
    ubfx x9, x10, #45, #12
    ldp x17, x5, [x26, #80]
    ldp x15, x13, [x24, #160]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #12
    stp x8, x9, [x20, #-208]
    ubfx x9, x10, #52, #5
    ldp x15, x11, [x24, #176]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    bfi x9, x10, #5, #57
    ldp x17, x5, [x26, #96]
    ldp x15, x13, [x24, #192]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #62
    ubfx x9, x10, #2, #55
    ldp x15, x11, [x24, #208]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #55
    stp x8, x9, [x20, #-192]
    ubfx x9, x10, #9, #48
    ldp x17, x5, [x26, #112]
    ldp x15, x13, [x24, #224]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #48
    ubfx x9, x10, #16, #41
    ldp x15, x11, [x24, #240]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #41
    stp x8, x9, [x20, #-176]
    ubfx x9, x10, #23, #34
    ldp x17, x5, [x26, #128]
    ldp x15, x13, [x24, #256]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #34
    ubfx x9, x10, #30, #27
    ldp x15, x11, [x24, #272]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #27
    stp x8, x9, [x20, #-160]
    ubfx x9, x10, #37, #20
    ldp x17, x5, [x26, #144]
    ldp x15, x13, [x24, #288]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #20
    ubfx x9, x10, #44, #13
    ldp x15, x11, [x24, #304]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #13
    stp x8, x9, [x20, #-144]
    ubfx x9, x10, #51, #6
    add x24, x23, #2, lsl #12
    add x24, x24, #3152
    add x26, x24, #1744
    ldp x17, x5, [x26, #-128]
    ldp x15, x13, [x24, #-256]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    bfi x9, x10, #6, #57
    ldp x15, x11, [x24, #-240]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #63
    ubfx x9, x10, #1, #56
    ldp x17, x5, [x26, #-112]
    ldp x15, x13, [x24, #-224]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #56
    stp x8, x9, [x20, #-128]
    ubfx x9, x10, #8, #49
    ldp x15, x11, [x24, #-208]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #49
    ubfx x9, x10, #15, #42
    ldp x17, x5, [x26, #-96]
    ldp x15, x13, [x24, #-192]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #42
    stp x8, x9, [x20, #-112]
    ubfx x9, x10, #22, #35
    ldp x15, x11, [x24, #-176]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #35
    ubfx x9, x10, #29, #28
    ldp x17, x5, [x26, #-80]
    ldp x15, x13, [x24, #-160]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #28
    stp x8, x9, [x20, #-96]
    ubfx x9, x10, #36, #21
    ldp x15, x11, [x24, #-144]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #21
    ubfx x9, x10, #43, #14
    ldp x17, x5, [x26, #-64]
    ldp x15, x13, [x24, #-128]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #14
    stp x8, x9, [x20, #-80]
    ubfx x9, x10, #50, #7
    ldp x15, x11, [x24, #-112]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #7
    ldp x17, x5, [x26, #-48]
    ldp x15, x13, [x24, #-96]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    and x9, x10, #0x1ffffffffffffff
    ldp x15, x11, [x24, #-80]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #57
    stp x8, x9, [x20, #-64]
    ubfx x9, x10, #7, #50
    ldp x17, x5, [x26, #-32]
    ldp x15, x13, [x24, #-64]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #50
    ubfx x9, x10, #14, #43
    ldp x15, x11, [x24, #-48]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #43
    stp x8, x9, [x20, #-48]
    ubfx x9, x10, #21, #36
    ldp x17, x5, [x26, #-16]
    ldp x15, x13, [x24, #-32]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #36
    ubfx x9, x10, #28, #29
    ldp x15, x11, [x24, #-16]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #29
    stp x8, x9, [x20, #-32]
    ubfx x9, x10, #35, #22
    ldp x17, x5, [x26, #0]
    ldp x15, x13, [x24, #0]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #22
    ubfx x9, x10, #42, #15
    ldp x15, x11, [x24, #16]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #15
    stp x8, x9, [x20, #-16]
    ubfx x9, x10, #49, #8
    add x24, x23, #2, lsl #12
    add x24, x24, #3440
    add x26, x24, #1600
    ldp x17, x5, [x26, #-128]
    ldp x15, x13, [x24, #-256]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #8
    ubfx x9, x10, #56, #1
    ldp x15, x11, [x24, #-240]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    bfi x9, x10, #1, #57
    ldp x17, x5, [x26, #-112]
    ldp x15, x13, [x24, #-224]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #58
    stp x8, x9, [x20, #0]
    ubfx x9, x10, #6, #51
    ldp x15, x11, [x24, #-208]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #51
    ubfx x9, x10, #13, #44
    ldp x17, x5, [x26, #-96]
    ldp x15, x13, [x24, #-192]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #44
    stp x8, x9, [x20, #16]
    ubfx x9, x10, #20, #37
    ldp x15, x11, [x24, #-176]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #37
    ubfx x9, x10, #27, #30
    ldp x17, x5, [x26, #-80]
    ldp x15, x13, [x24, #-160]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #30
    stp x8, x9, [x20, #32]
    ubfx x9, x10, #34, #23
    ldp x15, x11, [x24, #-144]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #23
    ubfx x9, x10, #41, #16
    ldp x17, x5, [x26, #-64]
    ldp x15, x13, [x24, #-128]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #16
    stp x8, x9, [x20, #48]
    ubfx x9, x10, #48, #9
    ldp x15, x11, [x24, #-112]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #9
    ubfx x9, x10, #55, #2
    ldp x17, x5, [x26, #-48]
    ldp x15, x13, [x24, #-96]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    bfi x9, x10, #2, #57
    ldp x15, x11, [x24, #-80]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #59
    stp x8, x9, [x20, #64]
    ubfx x9, x10, #5, #52
    ldp x17, x5, [x26, #-32]
    ldp x15, x13, [x24, #-64]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #52
    ubfx x9, x10, #12, #45
    ldp x15, x11, [x24, #-48]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #45
    stp x8, x9, [x20, #80]
    ubfx x9, x10, #19, #38
    ldp x17, x5, [x26, #-16]
    ldp x15, x13, [x24, #-32]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #38
    ubfx x9, x10, #26, #31
    ldp x15, x11, [x24, #-16]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #31
    stp x8, x9, [x20, #96]
    ubfx x9, x10, #33, #24
    ldp x17, x5, [x26, #0]
    ldp x15, x13, [x24, #0]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #24
    ubfx x9, x10, #40, #17
    ldp x15, x11, [x24, #16]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #17
    stp x8, x9, [x20, #112]
    ubfx x9, x10, #47, #10
    ldp x17, x5, [x26, #16]
    ldp x15, x13, [x24, #32]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #10
    ubfx x9, x10, #54, #3
    ldp x15, x11, [x24, #48]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    bfi x9, x10, #3, #57
    ldp x17, x5, [x26, #32]
    ldp x15, x13, [x24, #64]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #60
    stp x8, x9, [x20, #128]
    ubfx x9, x10, #4, #53
    ldp x15, x11, [x24, #80]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #53
    ubfx x9, x10, #11, #46
    ldp x17, x5, [x26, #48]
    ldp x15, x13, [x24, #96]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #46
    stp x8, x9, [x20, #144]
    ubfx x9, x10, #18, #39
    ldp x15, x11, [x24, #112]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #39
    ubfx x9, x10, #25, #32
    ldp x17, x5, [x26, #64]
    ldp x15, x13, [x24, #128]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #32
    stp x8, x9, [x20, #160]
    ubfx x9, x10, #32, #25
    ldp x15, x11, [x24, #144]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #25
    ubfx x9, x10, #39, #18
    ldp x17, x5, [x26, #80]
    ldp x15, x13, [x24, #160]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #18
    stp x8, x9, [x20, #176]
    ubfx x9, x10, #46, #11
    ldp x15, x11, [x24, #176]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #11
    ubfx x9, x10, #53, #4
    ldp x17, x5, [x26, #96]
    ldp x15, x13, [x24, #192]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    bfi x9, x10, #4, #57
    ldp x15, x11, [x24, #208]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #61
    stp x8, x9, [x20, #192]
    ubfx x9, x10, #3, #54
    ldp x17, x5, [x26, #112]
    ldp x15, x13, [x24, #224]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #54
    ubfx x9, x10, #10, #47
    ldp x15, x11, [x24, #240]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #47
    stp x8, x9, [x20, #208]
    ubfx x9, x10, #17, #40
    ldp x17, x5, [x26, #128]
    ldp x15, x13, [x24, #256]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #40
    ubfx x9, x10, #24, #33
    ldp x15, x11, [x24, #272]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #33
    stp x8, x9, [x20, #224]
    ubfx x9, x10, #31, #26
    ldp x17, x5, [x26, #144]
    ldp x15, x13, [x24, #288]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #26
    ubfx x9, x10, #38, #19
    ldp x15, x11, [x24, #304]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #19
    stp x8, x9, [x20, #240]
    ubfx x9, x10, #45, #12
    add x24, x23, #2, lsl #12
    add x24, x24, #4016
    add x26, x24, #1312
    ldp x17, x5, [x26, #-128]
    ldp x15, x13, [x24, #-256]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #12
    ubfx x9, x10, #52, #5
    ldp x15, x11, [x24, #-240]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    bfi x9, x10, #5, #57
    ldp x17, x5, [x26, #-112]
    ldp x15, x13, [x24, #-224]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #62
    stp x8, x9, [x20, #256]
    ubfx x9, x10, #2, #55
    ldp x15, x11, [x24, #-208]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #55
    ubfx x9, x10, #9, #48
    ldp x17, x5, [x26, #-96]
    ldp x15, x13, [x24, #-192]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #48
    stp x8, x9, [x20, #272]
    ubfx x9, x10, #16, #41
    ldp x15, x11, [x24, #-176]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #41
    ubfx x9, x10, #23, #34
    ldp x17, x5, [x26, #-80]
    ldp x15, x13, [x24, #-160]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #34
    stp x8, x9, [x20, #288]
    ubfx x9, x10, #30, #27
    ldp x15, x11, [x24, #-144]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #27
    ubfx x9, x10, #37, #20
    ldp x17, x5, [x26, #-64]
    ldp x15, x13, [x24, #-128]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #20
    stp x8, x9, [x20, #304]
    ubfx x9, x10, #44, #13
    ldp x15, x11, [x24, #-112]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #13
    ubfx x9, x10, #51, #6
    ldp x17, x5, [x26, #-48]
    ldp x15, x13, [x24, #-96]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    bfi x9, x10, #6, #57
    ldp x15, x11, [x24, #-80]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #63
    stp x8, x9, [x20, #320]
    ubfx x9, x10, #1, #56
    ldp x17, x5, [x26, #-32]
    ldp x15, x13, [x24, #-64]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #56
    ubfx x9, x10, #8, #49
    ldp x15, x11, [x24, #-48]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #49
    stp x8, x9, [x20, #336]
    ubfx x9, x10, #15, #42
    ldp x17, x5, [x26, #-16]
    ldp x15, x13, [x24, #-32]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #42
    ubfx x9, x10, #22, #35
    ldp x15, x11, [x24, #-16]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #35
    stp x8, x9, [x20, #352]
    ubfx x9, x10, #29, #28
    ldp x17, x5, [x26, #0]
    ldp x15, x13, [x24, #0]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #28
    ubfx x9, x10, #36, #21
    ldp x15, x11, [x24, #16]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #21
    stp x8, x9, [x20, #368]
    ubfx x9, x10, #43, #14
    add x24, x23, #1, lsl #12
    add x24, x24, #2432
    add x26, x24, #288
    ldp x17, x5, [x26, #-128]
    ldp x15, x13, [x24, #-256]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #14
    ubfx x9, x10, #50, #7
    ldp x15, x11, [x24, #-240]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #7
    stp x8, x9, [x20, #384]
    ldp x17, x5, [x26, #-112]
    ldp x15, x13, [x24, #-224]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    and x9, x10, #0x1ffffffffffffff
    ldp x15, x11, [x24, #-208]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #57
    ubfx x9, x10, #7, #50
    ldp x17, x5, [x26, #-96]
    ldp x15, x13, [x24, #-192]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #50
    stp x8, x9, [x20, #400]
    ubfx x9, x10, #14, #43
    ldp x15, x11, [x24, #-176]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #43
    ubfx x9, x10, #21, #36
    ldp x17, x5, [x26, #-80]
    ldp x15, x13, [x24, #-160]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #36
    stp x8, x9, [x20, #416]
    ubfx x9, x10, #28, #29
    ldp x15, x11, [x24, #-144]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #29
    ubfx x9, x10, #35, #22
    ldp x17, x5, [x26, #-64]
    ldp x15, x13, [x24, #-128]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #22
    stp x8, x9, [x20, #432]
    ubfx x9, x10, #42, #15
    ldp x15, x11, [x24, #-112]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #15
    ubfx x9, x10, #49, #8
    ldp x17, x5, [x26, #-48]
    ldp x15, x13, [x24, #-96]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #8
    stp x8, x9, [x20, #448]
    ubfx x9, x10, #56, #1
    ldp x15, x11, [x24, #-80]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    bfi x9, x10, #1, #57
    ldp x17, x5, [x26, #-32]
    ldp x15, x13, [x24, #-64]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #58
    ubfx x9, x10, #6, #51
    ldp x15, x11, [x24, #-48]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #51
    stp x8, x9, [x20, #464]
    ubfx x9, x10, #13, #44
    ldp x17, x5, [x26, #-16]
    ldp x15, x13, [x24, #-32]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #44
    ubfx x9, x10, #20, #37
    ldp x15, x11, [x24, #-16]
    sub x16, x5, x15
    add x15, x15, x13, lsl #1
    sub x12, x16, x11
    ubfiz x16, x12, #29, #28
    add x15, x15, x14, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #37
    stp x8, x9, [x20, #480]
    ubfx x9, x10, #27, #30
    ldp x17, x5, [x26, #0]
    ldp x15, x13, [x24, #0]
    sub x16, x17, x15
    add x15, x15, x11, lsl #1
    sub x14, x16, x13
    ubfiz x16, x14, #29, #28
    add x15, x15, x12, asr #28
    add x15, x15, x16
    add x10, x15, x10, asr #57
    orr x8, x9, x10, lsl #30
    ubfx x9, x10, #34, #23
    lsl x15, x13, #1
    add x15, x15, x14, asr #28
    add x10, x15, x10, asr #57
    orr x9, x9, x10, lsl #23
    stp x8, x9, [x20, #496]
    asr x4, x10, #41
    asr x5, x4, #63
    str x4, [x19, #1024]
    str x5, [x19, #1032]
    add sp, sp, #4, lsl #12
    add sp, sp, #496
    ldp x24, x25, [sp], #16
    ldp x23, x30, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #48
    ret
.size .Ltoom_leaf4096_body, .-.Ltoom_leaf4096_body
.p2align 5
.Ltoom_leaf4096_body_wk_pack_pair:
    adr x12, .Ltoom_leaf4096_body_wk_difference_radix
    ldr q31, [x12, #48]
    add x23, x23, #2, lsl #12
    add x23, x23, #2032
    mov x9, x1
    mov x8, x2
    mov x1, x4
    mov x2, x5
    adr x12, .Ltoom_leaf4096_body_wk_round_shifts
    add x10, x1, #256
    add x11, x2, #256
    ldr x13, [x10, #248]
    extr x13, x6, x13, #8
    ldr x14, [x11, #248]
    extr x14, x7, x14, #8
    ldur d0, [x1, #0]
    ldur d1, [x2, #0]
    zip1 v0.2d, v0.2d, v1.2d
    shl v1.2d, v0.2d, #3
    ushr v0.2d, v0.2d, #25
    trn1 v0.4s, v1.4s, v0.4s
    ldr q1, [x12]
    srshl v0.4s, v0.4s, v1.4s
    ldur d2, [x1, #7]
    ldur d3, [x2, #7]
    zip1 v2.2d, v2.2d, v3.2d
    shl v3.2d, v2.2d, #2
    ushr v2.2d, v2.2d, #26
    trn1 v2.4s, v3.4s, v2.4s
    srshl v2.4s, v2.4s, v1.4s
    zip1 v3.2d, v0.2d, v2.2d
    str q3, [x0, #0]
    zip2 v0.2d, v0.2d, v2.2d
    str q0, [x8, #0]
    addp v2.4s, v3.4s, v0.4s
    str q2, [x25, #0]
    ldur q4, [x1, #127]
    ldr q5, [x12, #48]
    ushl v4.2d, v4.2d, v5.2d
    ldur q6, [x1, #128]
    ldr q7, [x12, #64]
    ushl v6.2d, v6.2d, v7.2d
    trn1 v4.4s, v4.4s, v6.4s
    srshl v4.4s, v4.4s, v1.4s
    str q4, [x0, #144]
    ldur q6, [x2, #127]
    ushl v6.2d, v6.2d, v5.2d
    ldur q8, [x2, #128]
    ushl v8.2d, v8.2d, v7.2d
    trn1 v6.4s, v6.4s, v8.4s
    srshl v6.4s, v6.4s, v1.4s
    str q6, [x8, #144]
    addp v8.4s, v4.4s, v6.4s
    str q8, [x25, #144]
    ldur q9, [x10, #-1]
    ldr q10, [x12, #80]
    ushl v9.2d, v9.2d, v10.2d
    ldur q11, [x10, #0]
    ldr q12, [x12, #96]
    ushl v11.2d, v11.2d, v12.2d
    trn1 v9.4s, v9.4s, v11.4s
    srshl v9.4s, v9.4s, v1.4s
    str q9, [x0, #288]
    ldur q11, [x11, #-1]
    ushl v11.2d, v11.2d, v10.2d
    ldur q13, [x11, #0]
    ushl v13.2d, v13.2d, v12.2d
    trn1 v11.4s, v11.4s, v13.4s
    srshl v11.4s, v11.4s, v1.4s
    str q11, [x8, #288]
    addp v13.4s, v9.4s, v11.4s
    str q13, [x25, #288]
    ldur q14, [x10, #127]
    ldr q15, [x12, #112]
    ushl v14.2d, v14.2d, v15.2d
    ldur q16, [x10, #128]
    ldr q17, [x12, #128]
    ushl v16.2d, v16.2d, v17.2d
    trn1 v14.4s, v14.4s, v16.4s
    srshl v14.4s, v14.4s, v1.4s
    str q14, [x0, #432]
    ldur q16, [x11, #127]
    ushl v16.2d, v16.2d, v15.2d
    ldur q18, [x11, #128]
    ushl v18.2d, v18.2d, v17.2d
    trn1 v16.4s, v16.4s, v18.4s
    srshl v16.4s, v16.4s, v1.4s
    str q16, [x8, #432]
    addp v18.4s, v14.4s, v16.4s
    str q18, [x25, #432]
    sub v19.4s, v4.4s, v3.4s
    str q19, [x9, #0]
    sub v19.4s, v6.4s, v0.4s
    str q19, [x3, #0]
    sub v2.4s, v8.4s, v2.4s
    str q2, [x25, #576]
    sub v2.4s, v14.4s, v9.4s
    str q2, [x9, #144]
    sub v2.4s, v16.4s, v11.4s
    str q2, [x3, #144]
    sub v2.4s, v18.4s, v13.4s
    str q2, [x25, #720]
    sub v2.4s, v9.4s, v3.4s
    srshr v3.4s, v2.4s, #29
    trn1 v3.4s, v3.4s, v3.4s
    mls v2.4s, v3.4s, v31.4s
    str q2, [x9, #288]
    sub v0.4s, v11.4s, v0.4s
    srshr v3.4s, v0.4s, #29
    trn1 v3.4s, v3.4s, v3.4s
    mls v0.4s, v3.4s, v31.4s
    str q0, [x3, #288]
    addp v3.4s, v2.4s, v0.4s
    str q3, [x25, #864]
    sub v3.4s, v14.4s, v4.4s
    srshr v4.4s, v3.4s, #29
    trn1 v4.4s, v4.4s, v4.4s
    mls v3.4s, v4.4s, v31.4s
    str q3, [x9, #432]
    sub v4.4s, v16.4s, v6.4s
    srshr v6.4s, v4.4s, #29
    trn1 v6.4s, v6.4s, v6.4s
    mls v4.4s, v6.4s, v31.4s
    str q4, [x3, #432]
    addp v6.4s, v3.4s, v4.4s
    str q6, [x25, #1008]
    sub v2.4s, v3.4s, v2.4s
    str q2, [x9, #576]
    sub v0.4s, v4.4s, v0.4s
    str q0, [x3, #576]
    addp v0.4s, v2.4s, v0.4s
    str q0, [x23, #0]
    ldur q0, [x1, #13]
    ushl v0.2d, v0.2d, v5.2d
    ldur q2, [x1, #14]
    ushl v2.2d, v2.2d, v7.2d
    trn1 v0.4s, v0.4s, v2.4s
    srshl v0.4s, v0.4s, v1.4s
    str q0, [x0, #16]
    ldur q2, [x2, #13]
    ushl v2.2d, v2.2d, v5.2d
    ldur q3, [x2, #14]
    ushl v3.2d, v3.2d, v7.2d
    trn1 v2.4s, v2.4s, v3.4s
    srshl v2.4s, v2.4s, v1.4s
    str q2, [x8, #16]
    addp v3.4s, v0.4s, v2.4s
    str q3, [x25, #16]
    ldur q4, [x1, #141]
    ushl v4.2d, v4.2d, v10.2d
    ldur q6, [x1, #142]
    ushl v6.2d, v6.2d, v12.2d
    trn1 v4.4s, v4.4s, v6.4s
    srshl v4.4s, v4.4s, v1.4s
    str q4, [x0, #160]
    ldur q6, [x2, #141]
    ushl v6.2d, v6.2d, v10.2d
    ldur q8, [x2, #142]
    ushl v8.2d, v8.2d, v12.2d
    trn1 v6.4s, v6.4s, v8.4s
    srshl v6.4s, v6.4s, v1.4s
    str q6, [x8, #160]
    addp v8.4s, v4.4s, v6.4s
    str q8, [x25, #160]
    ldur q9, [x10, #13]
    ushl v9.2d, v9.2d, v15.2d
    ldur q11, [x10, #14]
    ushl v11.2d, v11.2d, v17.2d
    trn1 v9.4s, v9.4s, v11.4s
    srshl v9.4s, v9.4s, v1.4s
    str q9, [x0, #304]
    ldur q11, [x11, #13]
    ushl v11.2d, v11.2d, v15.2d
    ldur q13, [x11, #14]
    ushl v13.2d, v13.2d, v17.2d
    trn1 v11.4s, v11.4s, v13.4s
    srshl v11.4s, v11.4s, v1.4s
    str q11, [x8, #304]
    addp v13.4s, v9.4s, v11.4s
    str q13, [x25, #304]
    ldur q14, [x10, #142]
    ldr q16, [x12, #16]
    ushl v14.2d, v14.2d, v16.2d
    ldur q18, [x10, #143]
    ldr q19, [x12, #32]
    ushl v18.2d, v18.2d, v19.2d
    trn1 v14.4s, v14.4s, v18.4s
    srshl v14.4s, v14.4s, v1.4s
    str q14, [x0, #448]
    ldur q18, [x11, #142]
    ushl v18.2d, v18.2d, v16.2d
    ldur q20, [x11, #143]
    ushl v20.2d, v20.2d, v19.2d
    trn1 v18.4s, v18.4s, v20.4s
    srshl v18.4s, v18.4s, v1.4s
    str q18, [x8, #448]
    addp v20.4s, v14.4s, v18.4s
    str q20, [x25, #448]
    sub v21.4s, v4.4s, v0.4s
    str q21, [x9, #16]
    sub v21.4s, v6.4s, v2.4s
    str q21, [x3, #16]
    sub v3.4s, v8.4s, v3.4s
    str q3, [x25, #592]
    sub v3.4s, v14.4s, v9.4s
    str q3, [x9, #160]
    sub v3.4s, v18.4s, v11.4s
    str q3, [x3, #160]
    sub v3.4s, v20.4s, v13.4s
    str q3, [x25, #736]
    sub v0.4s, v9.4s, v0.4s
    srshr v3.4s, v0.4s, #29
    trn1 v3.4s, v3.4s, v3.4s
    mls v0.4s, v3.4s, v31.4s
    str q0, [x9, #304]
    sub v2.4s, v11.4s, v2.4s
    srshr v3.4s, v2.4s, #29
    trn1 v3.4s, v3.4s, v3.4s
    mls v2.4s, v3.4s, v31.4s
    str q2, [x3, #304]
    addp v3.4s, v0.4s, v2.4s
    str q3, [x25, #880]
    sub v3.4s, v14.4s, v4.4s
    srshr v4.4s, v3.4s, #29
    trn1 v4.4s, v4.4s, v4.4s
    mls v3.4s, v4.4s, v31.4s
    str q3, [x9, #448]
    sub v4.4s, v18.4s, v6.4s
    srshr v6.4s, v4.4s, #29
    trn1 v6.4s, v6.4s, v6.4s
    mls v4.4s, v6.4s, v31.4s
    str q4, [x3, #448]
    addp v6.4s, v3.4s, v4.4s
    str q6, [x25, #1024]
    sub v0.4s, v3.4s, v0.4s
    str q0, [x9, #592]
    sub v2.4s, v4.4s, v2.4s
    str q2, [x3, #592]
    addp v0.4s, v0.4s, v2.4s
    str q0, [x23, #16]
    ldur q0, [x1, #27]
    ushl v0.2d, v0.2d, v10.2d
    ldur q2, [x1, #28]
    ushl v2.2d, v2.2d, v12.2d
    trn1 v0.4s, v0.4s, v2.4s
    srshl v0.4s, v0.4s, v1.4s
    str q0, [x0, #32]
    ldur q2, [x2, #27]
    ushl v2.2d, v2.2d, v10.2d
    ldur q3, [x2, #28]
    ushl v3.2d, v3.2d, v12.2d
    trn1 v2.4s, v2.4s, v3.4s
    srshl v2.4s, v2.4s, v1.4s
    str q2, [x8, #32]
    addp v3.4s, v0.4s, v2.4s
    str q3, [x25, #32]
    ldur q4, [x1, #155]
    ushl v4.2d, v4.2d, v15.2d
    ldur q6, [x1, #156]
    ushl v6.2d, v6.2d, v17.2d
    trn1 v4.4s, v4.4s, v6.4s
    srshl v4.4s, v4.4s, v1.4s
    str q4, [x0, #176]
    ldur q6, [x2, #155]
    ushl v6.2d, v6.2d, v15.2d
    ldur q8, [x2, #156]
    ushl v8.2d, v8.2d, v17.2d
    trn1 v6.4s, v6.4s, v8.4s
    srshl v6.4s, v6.4s, v1.4s
    str q6, [x8, #176]
    addp v8.4s, v4.4s, v6.4s
    str q8, [x25, #176]
    ldur q9, [x10, #28]
    ushl v9.2d, v9.2d, v16.2d
    ldur q11, [x10, #29]
    ushl v11.2d, v11.2d, v19.2d
    trn1 v9.4s, v9.4s, v11.4s
    srshl v9.4s, v9.4s, v1.4s
    str q9, [x0, #320]
    ldur q11, [x11, #28]
    ushl v11.2d, v11.2d, v16.2d
    ldur q13, [x11, #29]
    ushl v13.2d, v13.2d, v19.2d
    trn1 v11.4s, v11.4s, v13.4s
    srshl v11.4s, v11.4s, v1.4s
    str q11, [x8, #320]
    addp v13.4s, v9.4s, v11.4s
    str q13, [x25, #320]
    ldur q14, [x10, #156]
    ushl v14.2d, v14.2d, v5.2d
    ldur q18, [x10, #157]
    ushl v18.2d, v18.2d, v7.2d
    trn1 v14.4s, v14.4s, v18.4s
    srshl v14.4s, v14.4s, v1.4s
    str q14, [x0, #464]
    ldur q18, [x11, #156]
    ushl v18.2d, v18.2d, v5.2d
    ldur q20, [x11, #157]
    ushl v20.2d, v20.2d, v7.2d
    trn1 v18.4s, v18.4s, v20.4s
    srshl v18.4s, v18.4s, v1.4s
    str q18, [x8, #464]
    addp v20.4s, v14.4s, v18.4s
    str q20, [x25, #464]
    sub v21.4s, v4.4s, v0.4s
    str q21, [x9, #32]
    sub v21.4s, v6.4s, v2.4s
    str q21, [x3, #32]
    sub v3.4s, v8.4s, v3.4s
    str q3, [x25, #608]
    sub v3.4s, v14.4s, v9.4s
    str q3, [x9, #176]
    sub v3.4s, v18.4s, v11.4s
    str q3, [x3, #176]
    sub v3.4s, v20.4s, v13.4s
    str q3, [x25, #752]
    sub v0.4s, v9.4s, v0.4s
    srshr v3.4s, v0.4s, #29
    trn1 v3.4s, v3.4s, v3.4s
    mls v0.4s, v3.4s, v31.4s
    str q0, [x9, #320]
    sub v2.4s, v11.4s, v2.4s
    srshr v3.4s, v2.4s, #29
    trn1 v3.4s, v3.4s, v3.4s
    mls v2.4s, v3.4s, v31.4s
    str q2, [x3, #320]
    addp v3.4s, v0.4s, v2.4s
    str q3, [x25, #896]
    sub v3.4s, v14.4s, v4.4s
    srshr v4.4s, v3.4s, #29
    trn1 v4.4s, v4.4s, v4.4s
    mls v3.4s, v4.4s, v31.4s
    str q3, [x9, #464]
    sub v4.4s, v18.4s, v6.4s
    srshr v6.4s, v4.4s, #29
    trn1 v6.4s, v6.4s, v6.4s
    mls v4.4s, v6.4s, v31.4s
    str q4, [x3, #464]
    addp v6.4s, v3.4s, v4.4s
    str q6, [x25, #1040]
    sub v0.4s, v3.4s, v0.4s
    str q0, [x9, #608]
    sub v2.4s, v4.4s, v2.4s
    str q2, [x3, #608]
    addp v0.4s, v0.4s, v2.4s
    str q0, [x23, #32]
    ldur q0, [x1, #41]
    ushl v0.2d, v0.2d, v15.2d
    ldur q2, [x1, #42]
    ushl v2.2d, v2.2d, v17.2d
    trn1 v0.4s, v0.4s, v2.4s
    srshl v0.4s, v0.4s, v1.4s
    str q0, [x0, #48]
    ldur q2, [x2, #41]
    ushl v2.2d, v2.2d, v15.2d
    ldur q3, [x2, #42]
    ushl v3.2d, v3.2d, v17.2d
    trn1 v2.4s, v2.4s, v3.4s
    srshl v2.4s, v2.4s, v1.4s
    str q2, [x8, #48]
    addp v3.4s, v0.4s, v2.4s
    str q3, [x25, #48]
    ldur q4, [x1, #170]
    ushl v4.2d, v4.2d, v16.2d
    ldur q6, [x1, #171]
    ushl v6.2d, v6.2d, v19.2d
    trn1 v4.4s, v4.4s, v6.4s
    srshl v4.4s, v4.4s, v1.4s
    str q4, [x0, #192]
    ldur q6, [x2, #170]
    ushl v6.2d, v6.2d, v16.2d
    ldur q8, [x2, #171]
    ushl v8.2d, v8.2d, v19.2d
    trn1 v6.4s, v6.4s, v8.4s
    srshl v6.4s, v6.4s, v1.4s
    str q6, [x8, #192]
    addp v8.4s, v4.4s, v6.4s
    str q8, [x25, #192]
    ldur q9, [x10, #42]
    ushl v9.2d, v9.2d, v5.2d
    ldur q11, [x10, #43]
    ushl v11.2d, v11.2d, v7.2d
    trn1 v9.4s, v9.4s, v11.4s
    srshl v9.4s, v9.4s, v1.4s
    str q9, [x0, #336]
    ldur q11, [x11, #42]
    ushl v11.2d, v11.2d, v5.2d
    ldur q13, [x11, #43]
    ushl v13.2d, v13.2d, v7.2d
    trn1 v11.4s, v11.4s, v13.4s
    srshl v11.4s, v11.4s, v1.4s
    str q11, [x8, #336]
    addp v13.4s, v9.4s, v11.4s
    str q13, [x25, #336]
    ldur q14, [x10, #170]
    ushl v14.2d, v14.2d, v10.2d
    ldur q18, [x10, #171]
    ushl v18.2d, v18.2d, v12.2d
    trn1 v14.4s, v14.4s, v18.4s
    srshl v14.4s, v14.4s, v1.4s
    str q14, [x0, #480]
    ldur q18, [x11, #170]
    ushl v18.2d, v18.2d, v10.2d
    ldur q20, [x11, #171]
    ushl v20.2d, v20.2d, v12.2d
    trn1 v18.4s, v18.4s, v20.4s
    srshl v18.4s, v18.4s, v1.4s
    str q18, [x8, #480]
    addp v20.4s, v14.4s, v18.4s
    str q20, [x25, #480]
    sub v21.4s, v4.4s, v0.4s
    str q21, [x9, #48]
    sub v21.4s, v6.4s, v2.4s
    str q21, [x3, #48]
    sub v3.4s, v8.4s, v3.4s
    str q3, [x25, #624]
    sub v3.4s, v14.4s, v9.4s
    str q3, [x9, #192]
    sub v3.4s, v18.4s, v11.4s
    str q3, [x3, #192]
    sub v3.4s, v20.4s, v13.4s
    str q3, [x25, #768]
    sub v0.4s, v9.4s, v0.4s
    srshr v3.4s, v0.4s, #29
    trn1 v3.4s, v3.4s, v3.4s
    mls v0.4s, v3.4s, v31.4s
    str q0, [x9, #336]
    sub v2.4s, v11.4s, v2.4s
    srshr v3.4s, v2.4s, #29
    trn1 v3.4s, v3.4s, v3.4s
    mls v2.4s, v3.4s, v31.4s
    str q2, [x3, #336]
    addp v3.4s, v0.4s, v2.4s
    str q3, [x25, #912]
    sub v3.4s, v14.4s, v4.4s
    srshr v4.4s, v3.4s, #29
    trn1 v4.4s, v4.4s, v4.4s
    mls v3.4s, v4.4s, v31.4s
    str q3, [x9, #480]
    sub v4.4s, v18.4s, v6.4s
    srshr v6.4s, v4.4s, #29
    trn1 v6.4s, v6.4s, v6.4s
    mls v4.4s, v6.4s, v31.4s
    str q4, [x3, #480]
    addp v6.4s, v3.4s, v4.4s
    str q6, [x25, #1056]
    sub v0.4s, v3.4s, v0.4s
    str q0, [x9, #624]
    sub v2.4s, v4.4s, v2.4s
    str q2, [x3, #624]
    addp v0.4s, v0.4s, v2.4s
    str q0, [x23, #48]
    ldur q0, [x1, #56]
    ushl v0.2d, v0.2d, v16.2d
    ldur q2, [x1, #57]
    ushl v2.2d, v2.2d, v19.2d
    trn1 v0.4s, v0.4s, v2.4s
    srshl v0.4s, v0.4s, v1.4s
    str q0, [x0, #64]
    ldur q2, [x2, #56]
    ushl v2.2d, v2.2d, v16.2d
    ldur q3, [x2, #57]
    ushl v3.2d, v3.2d, v19.2d
    trn1 v2.4s, v2.4s, v3.4s
    srshl v2.4s, v2.4s, v1.4s
    str q2, [x8, #64]
    addp v3.4s, v0.4s, v2.4s
    str q3, [x25, #64]
    ldur q4, [x1, #184]
    ushl v4.2d, v4.2d, v5.2d
    ldur q6, [x1, #185]
    ushl v6.2d, v6.2d, v7.2d
    trn1 v4.4s, v4.4s, v6.4s
    srshl v4.4s, v4.4s, v1.4s
    str q4, [x0, #208]
    ldur q6, [x2, #184]
    ushl v6.2d, v6.2d, v5.2d
    ldur q8, [x2, #185]
    ushl v8.2d, v8.2d, v7.2d
    trn1 v6.4s, v6.4s, v8.4s
    srshl v6.4s, v6.4s, v1.4s
    str q6, [x8, #208]
    addp v8.4s, v4.4s, v6.4s
    str q8, [x25, #208]
    ldur q9, [x10, #56]
    ushl v9.2d, v9.2d, v10.2d
    ldur q11, [x10, #57]
    ushl v11.2d, v11.2d, v12.2d
    trn1 v9.4s, v9.4s, v11.4s
    srshl v9.4s, v9.4s, v1.4s
    str q9, [x0, #352]
    ldur q11, [x11, #56]
    ushl v11.2d, v11.2d, v10.2d
    ldur q13, [x11, #57]
    ushl v13.2d, v13.2d, v12.2d
    trn1 v11.4s, v11.4s, v13.4s
    srshl v11.4s, v11.4s, v1.4s
    str q11, [x8, #352]
    addp v13.4s, v9.4s, v11.4s
    str q13, [x25, #352]
    ldur q14, [x10, #184]
    ushl v14.2d, v14.2d, v15.2d
    ldur q18, [x10, #185]
    ushl v18.2d, v18.2d, v17.2d
    trn1 v14.4s, v14.4s, v18.4s
    srshl v14.4s, v14.4s, v1.4s
    str q14, [x0, #496]
    ldur q18, [x11, #184]
    ushl v18.2d, v18.2d, v15.2d
    ldur q20, [x11, #185]
    ushl v20.2d, v20.2d, v17.2d
    trn1 v18.4s, v18.4s, v20.4s
    srshl v18.4s, v18.4s, v1.4s
    str q18, [x8, #496]
    addp v20.4s, v14.4s, v18.4s
    str q20, [x25, #496]
    sub v21.4s, v4.4s, v0.4s
    str q21, [x9, #64]
    sub v21.4s, v6.4s, v2.4s
    str q21, [x3, #64]
    sub v3.4s, v8.4s, v3.4s
    str q3, [x25, #640]
    sub v3.4s, v14.4s, v9.4s
    str q3, [x9, #208]
    sub v3.4s, v18.4s, v11.4s
    str q3, [x3, #208]
    sub v3.4s, v20.4s, v13.4s
    str q3, [x25, #784]
    sub v0.4s, v9.4s, v0.4s
    srshr v3.4s, v0.4s, #29
    trn1 v3.4s, v3.4s, v3.4s
    mls v0.4s, v3.4s, v31.4s
    str q0, [x9, #352]
    sub v2.4s, v11.4s, v2.4s
    srshr v3.4s, v2.4s, #29
    trn1 v3.4s, v3.4s, v3.4s
    mls v2.4s, v3.4s, v31.4s
    str q2, [x3, #352]
    addp v3.4s, v0.4s, v2.4s
    str q3, [x25, #928]
    sub v3.4s, v14.4s, v4.4s
    srshr v4.4s, v3.4s, #29
    trn1 v4.4s, v4.4s, v4.4s
    mls v3.4s, v4.4s, v31.4s
    str q3, [x9, #496]
    sub v4.4s, v18.4s, v6.4s
    srshr v6.4s, v4.4s, #29
    trn1 v6.4s, v6.4s, v6.4s
    mls v4.4s, v6.4s, v31.4s
    str q4, [x3, #496]
    addp v6.4s, v3.4s, v4.4s
    str q6, [x25, #1072]
    sub v0.4s, v3.4s, v0.4s
    str q0, [x9, #640]
    sub v2.4s, v4.4s, v2.4s
    str q2, [x3, #640]
    addp v0.4s, v0.4s, v2.4s
    str q0, [x23, #64]
    ldur q0, [x1, #70]
    ushl v0.2d, v0.2d, v5.2d
    ldur q2, [x1, #71]
    ushl v2.2d, v2.2d, v7.2d
    trn1 v0.4s, v0.4s, v2.4s
    srshl v0.4s, v0.4s, v1.4s
    str q0, [x0, #80]
    ldur q2, [x2, #70]
    ushl v2.2d, v2.2d, v5.2d
    ldur q3, [x2, #71]
    ushl v3.2d, v3.2d, v7.2d
    trn1 v2.4s, v2.4s, v3.4s
    srshl v2.4s, v2.4s, v1.4s
    str q2, [x8, #80]
    addp v3.4s, v0.4s, v2.4s
    str q3, [x25, #80]
    ldur q4, [x1, #198]
    ushl v4.2d, v4.2d, v10.2d
    ldur q6, [x1, #199]
    ushl v6.2d, v6.2d, v12.2d
    trn1 v4.4s, v4.4s, v6.4s
    srshl v4.4s, v4.4s, v1.4s
    str q4, [x0, #224]
    ldur q6, [x2, #198]
    ushl v6.2d, v6.2d, v10.2d
    ldur q8, [x2, #199]
    ushl v8.2d, v8.2d, v12.2d
    trn1 v6.4s, v6.4s, v8.4s
    srshl v6.4s, v6.4s, v1.4s
    str q6, [x8, #224]
    addp v8.4s, v4.4s, v6.4s
    str q8, [x25, #224]
    ldur q9, [x10, #70]
    ushl v9.2d, v9.2d, v15.2d
    ldur q11, [x10, #71]
    ushl v11.2d, v11.2d, v17.2d
    trn1 v9.4s, v9.4s, v11.4s
    srshl v9.4s, v9.4s, v1.4s
    str q9, [x0, #368]
    ldur q11, [x11, #70]
    ushl v11.2d, v11.2d, v15.2d
    ldur q13, [x11, #71]
    ushl v13.2d, v13.2d, v17.2d
    trn1 v11.4s, v11.4s, v13.4s
    srshl v11.4s, v11.4s, v1.4s
    str q11, [x8, #368]
    addp v13.4s, v9.4s, v11.4s
    str q13, [x25, #368]
    ldur q14, [x10, #199]
    ushl v14.2d, v14.2d, v16.2d
    ldur q18, [x10, #200]
    ushl v18.2d, v18.2d, v19.2d
    trn1 v14.4s, v14.4s, v18.4s
    srshl v14.4s, v14.4s, v1.4s
    str q14, [x0, #512]
    ldur q18, [x11, #199]
    ushl v18.2d, v18.2d, v16.2d
    ldur q20, [x11, #200]
    ushl v20.2d, v20.2d, v19.2d
    trn1 v18.4s, v18.4s, v20.4s
    srshl v18.4s, v18.4s, v1.4s
    str q18, [x8, #512]
    addp v20.4s, v14.4s, v18.4s
    str q20, [x25, #512]
    sub v21.4s, v4.4s, v0.4s
    str q21, [x9, #80]
    sub v21.4s, v6.4s, v2.4s
    str q21, [x3, #80]
    sub v3.4s, v8.4s, v3.4s
    str q3, [x25, #656]
    sub v3.4s, v14.4s, v9.4s
    str q3, [x9, #224]
    sub v3.4s, v18.4s, v11.4s
    str q3, [x3, #224]
    sub v3.4s, v20.4s, v13.4s
    str q3, [x25, #800]
    sub v0.4s, v9.4s, v0.4s
    srshr v3.4s, v0.4s, #29
    trn1 v3.4s, v3.4s, v3.4s
    mls v0.4s, v3.4s, v31.4s
    str q0, [x9, #368]
    sub v2.4s, v11.4s, v2.4s
    srshr v3.4s, v2.4s, #29
    trn1 v3.4s, v3.4s, v3.4s
    mls v2.4s, v3.4s, v31.4s
    str q2, [x3, #368]
    addp v3.4s, v0.4s, v2.4s
    str q3, [x25, #944]
    sub v3.4s, v14.4s, v4.4s
    srshr v4.4s, v3.4s, #29
    trn1 v4.4s, v4.4s, v4.4s
    mls v3.4s, v4.4s, v31.4s
    str q3, [x9, #512]
    sub v4.4s, v18.4s, v6.4s
    srshr v6.4s, v4.4s, #29
    trn1 v6.4s, v6.4s, v6.4s
    mls v4.4s, v6.4s, v31.4s
    str q4, [x3, #512]
    addp v6.4s, v3.4s, v4.4s
    str q6, [x25, #1088]
    sub v0.4s, v3.4s, v0.4s
    str q0, [x9, #656]
    sub v2.4s, v4.4s, v2.4s
    str q2, [x3, #656]
    addp v0.4s, v0.4s, v2.4s
    str q0, [x23, #80]
    ldur q0, [x1, #84]
    ushl v0.2d, v0.2d, v10.2d
    ldur q2, [x1, #85]
    ushl v2.2d, v2.2d, v12.2d
    trn1 v0.4s, v0.4s, v2.4s
    srshl v0.4s, v0.4s, v1.4s
    str q0, [x0, #96]
    ldur q2, [x2, #84]
    ushl v2.2d, v2.2d, v10.2d
    ldur q3, [x2, #85]
    ushl v3.2d, v3.2d, v12.2d
    trn1 v2.4s, v2.4s, v3.4s
    srshl v2.4s, v2.4s, v1.4s
    str q2, [x8, #96]
    addp v3.4s, v0.4s, v2.4s
    str q3, [x25, #96]
    ldur q4, [x1, #212]
    ushl v4.2d, v4.2d, v15.2d
    ldur q6, [x1, #213]
    ushl v6.2d, v6.2d, v17.2d
    trn1 v4.4s, v4.4s, v6.4s
    srshl v4.4s, v4.4s, v1.4s
    str q4, [x0, #240]
    ldur q6, [x2, #212]
    ushl v6.2d, v6.2d, v15.2d
    ldur q8, [x2, #213]
    ushl v8.2d, v8.2d, v17.2d
    trn1 v6.4s, v6.4s, v8.4s
    srshl v6.4s, v6.4s, v1.4s
    str q6, [x8, #240]
    addp v8.4s, v4.4s, v6.4s
    str q8, [x25, #240]
    ldur q9, [x10, #85]
    ushl v9.2d, v9.2d, v16.2d
    ldur q11, [x10, #86]
    ushl v11.2d, v11.2d, v19.2d
    trn1 v9.4s, v9.4s, v11.4s
    srshl v9.4s, v9.4s, v1.4s
    str q9, [x0, #384]
    ldur q11, [x11, #85]
    ushl v11.2d, v11.2d, v16.2d
    ldur q13, [x11, #86]
    ushl v13.2d, v13.2d, v19.2d
    trn1 v11.4s, v11.4s, v13.4s
    srshl v11.4s, v11.4s, v1.4s
    str q11, [x8, #384]
    addp v13.4s, v9.4s, v11.4s
    str q13, [x25, #384]
    ldur q14, [x10, #213]
    ushl v14.2d, v14.2d, v5.2d
    ldur q18, [x10, #214]
    ushl v18.2d, v18.2d, v7.2d
    trn1 v14.4s, v14.4s, v18.4s
    srshl v14.4s, v14.4s, v1.4s
    str q14, [x0, #528]
    ldur q18, [x11, #213]
    ushl v18.2d, v18.2d, v5.2d
    ldur q20, [x11, #214]
    ushl v20.2d, v20.2d, v7.2d
    trn1 v18.4s, v18.4s, v20.4s
    srshl v18.4s, v18.4s, v1.4s
    str q18, [x8, #528]
    addp v20.4s, v14.4s, v18.4s
    str q20, [x25, #528]
    sub v21.4s, v4.4s, v0.4s
    str q21, [x9, #96]
    sub v21.4s, v6.4s, v2.4s
    str q21, [x3, #96]
    sub v3.4s, v8.4s, v3.4s
    str q3, [x25, #672]
    sub v3.4s, v14.4s, v9.4s
    str q3, [x9, #240]
    sub v3.4s, v18.4s, v11.4s
    str q3, [x3, #240]
    sub v3.4s, v20.4s, v13.4s
    str q3, [x25, #816]
    sub v0.4s, v9.4s, v0.4s
    srshr v3.4s, v0.4s, #29
    trn1 v3.4s, v3.4s, v3.4s
    mls v0.4s, v3.4s, v31.4s
    str q0, [x9, #384]
    sub v2.4s, v11.4s, v2.4s
    srshr v3.4s, v2.4s, #29
    trn1 v3.4s, v3.4s, v3.4s
    mls v2.4s, v3.4s, v31.4s
    str q2, [x3, #384]
    addp v3.4s, v0.4s, v2.4s
    str q3, [x25, #960]
    sub v3.4s, v14.4s, v4.4s
    srshr v4.4s, v3.4s, #29
    trn1 v4.4s, v4.4s, v4.4s
    mls v3.4s, v4.4s, v31.4s
    str q3, [x9, #528]
    sub v4.4s, v18.4s, v6.4s
    srshr v6.4s, v4.4s, #29
    trn1 v6.4s, v6.4s, v6.4s
    mls v4.4s, v6.4s, v31.4s
    str q4, [x3, #528]
    addp v6.4s, v3.4s, v4.4s
    str q6, [x25, #1104]
    sub v0.4s, v3.4s, v0.4s
    str q0, [x9, #672]
    sub v2.4s, v4.4s, v2.4s
    str q2, [x3, #672]
    addp v0.4s, v0.4s, v2.4s
    str q0, [x23, #96]
    ldur q0, [x1, #98]
    ushl v0.2d, v0.2d, v15.2d
    ldur q2, [x1, #99]
    ushl v2.2d, v2.2d, v17.2d
    trn1 v0.4s, v0.4s, v2.4s
    srshl v0.4s, v0.4s, v1.4s
    str q0, [x0, #112]
    ldur q2, [x2, #98]
    ushl v2.2d, v2.2d, v15.2d
    ldur q3, [x2, #99]
    ushl v3.2d, v3.2d, v17.2d
    trn1 v2.4s, v2.4s, v3.4s
    srshl v2.4s, v2.4s, v1.4s
    str q2, [x8, #112]
    addp v3.4s, v0.4s, v2.4s
    str q3, [x25, #112]
    ldur q4, [x1, #227]
    ushl v4.2d, v4.2d, v16.2d
    ldur q6, [x1, #228]
    ushl v6.2d, v6.2d, v19.2d
    trn1 v4.4s, v4.4s, v6.4s
    srshl v4.4s, v4.4s, v1.4s
    str q4, [x0, #256]
    ldur q6, [x2, #227]
    ushl v6.2d, v6.2d, v16.2d
    ldur q8, [x2, #228]
    ushl v8.2d, v8.2d, v19.2d
    trn1 v6.4s, v6.4s, v8.4s
    srshl v6.4s, v6.4s, v1.4s
    str q6, [x8, #256]
    addp v8.4s, v4.4s, v6.4s
    str q8, [x25, #256]
    ldur q9, [x10, #99]
    ushl v9.2d, v9.2d, v5.2d
    ldur q11, [x10, #100]
    ushl v11.2d, v11.2d, v7.2d
    trn1 v9.4s, v9.4s, v11.4s
    srshl v9.4s, v9.4s, v1.4s
    str q9, [x0, #400]
    ldur q11, [x11, #99]
    ushl v11.2d, v11.2d, v5.2d
    ldur q13, [x11, #100]
    ushl v13.2d, v13.2d, v7.2d
    trn1 v11.4s, v11.4s, v13.4s
    srshl v11.4s, v11.4s, v1.4s
    str q11, [x8, #400]
    addp v13.4s, v9.4s, v11.4s
    str q13, [x25, #400]
    ldur q14, [x10, #227]
    ushl v14.2d, v14.2d, v10.2d
    ldur q15, [x10, #228]
    ushl v15.2d, v15.2d, v12.2d
    trn1 v14.4s, v14.4s, v15.4s
    srshl v14.4s, v14.4s, v1.4s
    str q14, [x0, #544]
    ldur q15, [x11, #227]
    ushl v15.2d, v15.2d, v10.2d
    ldur q17, [x11, #228]
    ushl v17.2d, v17.2d, v12.2d
    trn1 v15.4s, v15.4s, v17.4s
    srshl v15.4s, v15.4s, v1.4s
    str q15, [x8, #544]
    addp v17.4s, v14.4s, v15.4s
    str q17, [x25, #544]
    sub v18.4s, v4.4s, v0.4s
    str q18, [x9, #112]
    sub v18.4s, v6.4s, v2.4s
    str q18, [x3, #112]
    sub v3.4s, v8.4s, v3.4s
    str q3, [x25, #688]
    sub v3.4s, v14.4s, v9.4s
    str q3, [x9, #256]
    sub v3.4s, v15.4s, v11.4s
    str q3, [x3, #256]
    sub v3.4s, v17.4s, v13.4s
    str q3, [x25, #832]
    sub v0.4s, v9.4s, v0.4s
    srshr v3.4s, v0.4s, #29
    trn1 v3.4s, v3.4s, v3.4s
    mls v0.4s, v3.4s, v31.4s
    str q0, [x9, #400]
    sub v2.4s, v11.4s, v2.4s
    srshr v3.4s, v2.4s, #29
    trn1 v3.4s, v3.4s, v3.4s
    mls v2.4s, v3.4s, v31.4s
    str q2, [x3, #400]
    addp v3.4s, v0.4s, v2.4s
    str q3, [x25, #976]
    sub v3.4s, v14.4s, v4.4s
    srshr v4.4s, v3.4s, #29
    trn1 v4.4s, v4.4s, v4.4s
    mls v3.4s, v4.4s, v31.4s
    str q3, [x9, #544]
    sub v4.4s, v15.4s, v6.4s
    srshr v6.4s, v4.4s, #29
    trn1 v6.4s, v6.4s, v6.4s
    mls v4.4s, v6.4s, v31.4s
    str q4, [x3, #544]
    addp v6.4s, v3.4s, v4.4s
    str q6, [x25, #1120]
    sub v0.4s, v3.4s, v0.4s
    str q0, [x9, #688]
    sub v2.4s, v4.4s, v2.4s
    str q2, [x3, #688]
    addp v0.4s, v0.4s, v2.4s
    str q0, [x23, #112]
    ldur q0, [x1, #113]
    ushl v0.2d, v0.2d, v16.2d
    ldur q2, [x1, #114]
    ushl v2.2d, v2.2d, v19.2d
    trn1 v0.4s, v0.4s, v2.4s
    srshl v0.4s, v0.4s, v1.4s
    str q0, [x0, #128]
    ldur q2, [x2, #113]
    ushl v2.2d, v2.2d, v16.2d
    ldur q3, [x2, #114]
    ushl v3.2d, v3.2d, v19.2d
    trn1 v2.4s, v2.4s, v3.4s
    srshl v2.4s, v2.4s, v1.4s
    str q2, [x8, #128]
    addp v3.4s, v0.4s, v2.4s
    str q3, [x25, #128]
    ldur q4, [x1, #241]
    ushl v4.2d, v4.2d, v5.2d
    ldur q6, [x1, #242]
    ushl v6.2d, v6.2d, v7.2d
    trn1 v4.4s, v4.4s, v6.4s
    srshl v4.4s, v4.4s, v1.4s
    str q4, [x0, #272]
    ldur q6, [x2, #241]
    ushl v5.2d, v6.2d, v5.2d
    ldur q6, [x2, #242]
    ushl v6.2d, v6.2d, v7.2d
    trn1 v5.4s, v5.4s, v6.4s
    srshl v5.4s, v5.4s, v1.4s
    str q5, [x8, #272]
    addp v6.4s, v4.4s, v5.4s
    str q6, [x25, #272]
    ldur q7, [x10, #113]
    ushl v7.2d, v7.2d, v10.2d
    ldur q8, [x10, #114]
    ushl v8.2d, v8.2d, v12.2d
    trn1 v7.4s, v7.4s, v8.4s
    srshl v7.4s, v7.4s, v1.4s
    str q7, [x0, #416]
    ldur q8, [x11, #113]
    ushl v8.2d, v8.2d, v10.2d
    ldur q9, [x11, #114]
    ushl v9.2d, v9.2d, v12.2d
    trn1 v8.4s, v8.4s, v9.4s
    srshl v8.4s, v8.4s, v1.4s
    str q8, [x8, #416]
    addp v9.4s, v7.4s, v8.4s
    str q9, [x25, #416]
    ldur d10, [x10, #242]
    ldur d11, [x11, #242]
    zip1 v10.2d, v10.2d, v11.2d
    ushr v11.2d, v10.2d, #3
    ushr v10.2d, v10.2d, #31
    trn1 v10.4s, v11.4s, v10.4s
    srshl v10.4s, v10.4s, v1.4s
    fmov d11, x13
    fmov d12, x14
    zip1 v11.2d, v11.2d, v12.2d
    ushr v12.2d, v11.2d, #4
    ushr v11.2d, v11.2d, #32
    trn1 v11.4s, v12.4s, v11.4s
    srshl v1.4s, v11.4s, v1.4s
    zip1 v11.2d, v10.2d, v1.2d
    str q11, [x0, #560]
    zip2 v1.2d, v10.2d, v1.2d
    str q1, [x8, #560]
    addp v10.4s, v11.4s, v1.4s
    str q10, [x25, #560]
    sub v12.4s, v4.4s, v0.4s
    str q12, [x9, #128]
    sub v12.4s, v5.4s, v2.4s
    str q12, [x3, #128]
    sub v3.4s, v6.4s, v3.4s
    str q3, [x25, #704]
    sub v3.4s, v11.4s, v7.4s
    str q3, [x9, #272]
    sub v3.4s, v1.4s, v8.4s
    str q3, [x3, #272]
    sub v3.4s, v10.4s, v9.4s
    str q3, [x25, #848]
    sub v0.4s, v7.4s, v0.4s
    srshr v3.4s, v0.4s, #29
    trn1 v3.4s, v3.4s, v3.4s
    mls v0.4s, v3.4s, v31.4s
    str q0, [x9, #416]
    sub v2.4s, v8.4s, v2.4s
    srshr v3.4s, v2.4s, #29
    trn1 v3.4s, v3.4s, v3.4s
    mls v2.4s, v3.4s, v31.4s
    str q2, [x3, #416]
    addp v3.4s, v0.4s, v2.4s
    str q3, [x25, #992]
    sub v3.4s, v11.4s, v4.4s
    srshr v4.4s, v3.4s, #29
    trn1 v4.4s, v4.4s, v4.4s
    mls v3.4s, v4.4s, v31.4s
    str q3, [x9, #560]
    sub v1.4s, v1.4s, v5.4s
    srshr v4.4s, v1.4s, #29
    trn1 v4.4s, v4.4s, v4.4s
    mls v1.4s, v4.4s, v31.4s
    str q1, [x3, #560]
    addp v4.4s, v3.4s, v1.4s
    str q4, [x25, #1136]
    sub v0.4s, v3.4s, v0.4s
    str q0, [x9, #704]
    sub v1.4s, v1.4s, v2.4s
    str q1, [x3, #704]
    addp v0.4s, v0.4s, v1.4s
    str q0, [x23, #128]
    sub x23, x9, #1152
    ret
.p2align 5
.Ltoom_leaf4096_body_wk_fused_short9:
    ldp q3, q4, [x2, #0]
    ldp q5, q6, [x1, #32]
    ldp q0, q1, [x1, #0]
    ldp w4, w5, [x3, #16]
    ldr q11, [x2, #128]
    ldp q16, q17, [x2, #96]
    ldp q12, q13, [x1, #64]
    smull v22.2d, v0.2s, v3.2s
    ext v18.16b, v0.16b, v0.16b, #8
    ldr q2, [x1, #128]
    ext v21.16b, v1.16b, v1.16b, #8
    ext v23.16b, v1.16b, v5.16b, #8
    smull v20.2d, v1.2s, v4.2s
    ldp w12, w13, [x3, #40]
    smull2 v19.2d, v18.4s, v3.4s
    ext v28.16b, v4.16b, v4.16b, #8
    ldp q7, q8, [x2, #32]
    ldp w10, w11, [x3, #24]
    ldp w6, w7, [x3, #32]
    sub v26.4s, v0.4s, v23.4s
    smull x26, w5, w13
    smlal v19.2d, v18.2s, v3.2s
    smull v18.2d, v18.2s, v4.2s
    ldp w8, w9, [x3, #8]
    ldp q9, q10, [x2, #64]
    smlal2 v18.2d, v21.4s, v3.4s
    smaddl x26, w6, w12, x26
    smlal v20.2d, v21.2s, v7.2s
    ldp q14, q15, [x1, #96]
    ldp w1, w2, [x3, #0]
    ext v27.16b, v4.16b, v7.16b, #8
    sub v28.4s, v28.4s, v7.4s
    smull x21, w2, w10
    smull x15, w1, w9
    smull x16, w1, w10
    sub v21.4s, v21.4s, v5.4s
    smlal2 v18.2d, v1.4s, v4.4s
    sub v29.4s, v3.4s, v27.4s
    smlal2 v20.2d, v23.4s, v4.4s
    smaddl x26, w7, w11, x26
    smull x28, w7, w13
    smull2 v24.2d, v1.4s, v7.4s
    smull x27, w6, w13
    smull x14, w1, w8
    smull x24, w4, w10
    sub w10, w10, w13
    add v31.2d, v22.2d, v18.2d
    smaddl x21, w4, w9, x21
    add v30.2d, v19.2d, v20.2d
    smlsl2 v20.2d, v21.4s, v28.4s
    smlsl v31.2d, v26.2s, v29.2s
    smaddl x16, w2, w9, x16
    sub w9, w9, w12
    smaddl x24, w5, w12, x24
    stp q22, q19, [x0, #-320]
    smlsl2 v18.2d, v26.4s, v28.4s
    smaddl x15, w2, w8, x15
    smaddl x16, w4, w8, x16
    sub w8, w8, w11
    sub w1, w1, w5
    smull v25.2d, v0.2s, v4.2s
    smlal v24.2d, v5.2s, v7.2s
    sub w4, w4, w7
    smaddl x24, w6, w11, x24
    smlal2 v25.2d, v0.4s, v3.4s
    smlsl2 v18.2d, v21.4s, v29.4s
    sub w2, w2, w6
    smaddl x21, w5, w11, x21
    ldp w6, w5, [x3, #80]
    add x19, x15, x24
    smsubl x24, w4, w10, x24
    ext v21.16b, v21.16b, v26.16b, #8
    ext v29.16b, v29.16b, v29.16b, #8
    add x20, x16, x26
    smsubl x20, w1, w10, x20
    smaddl x27, w7, w12, x27
    smsubl x19, w1, w9, x19
    ldp w12, w13, [x3, #88]
    smlal2 v24.2d, v5.4s, v4.4s
    smlsl v30.2d, v26.2s, v29.2s
    add x17, x14, x21
    smsubl x21, w2, w10, x21
    ldp w10, w11, [x3, #72]
    stp x14, x15, [x0, #240]
    smsubl x19, w2, w8, x19
    smlsl2 v30.2d, v26.4s, v29.4s
    ext v29.16b, v29.16b, v29.16b, #8
    smsubl x20, w4, w8, x20
    smull2 v28.2d, v21.4s, v28.4s
    smlal v25.2d, v1.2s, v3.2s
    smsubl x21, w4, w9, x21
    smsubl x20, w2, w9, x20
    smsubl x17, w1, w8, x17
    ldp w8, w9, [x3, #56]
    ldp w4, w7, [x3, #64]
    ldp w1, w2, [x3, #48]
    stp x19, x20, [x0, #272]
    stp x16, x17, [x0, #256]
    smull v22.2d, v6.2s, v9.2s
    smull x15, w2, w10
    smull x22, w6, w13
    smull x16, w1, w10
    sub v28.2d, v24.2d, v28.2d
    smull x14, w7, w13
    stp q25, q31, [x0, #-288]
    ext v31.16b, v6.16b, v6.16b, #8
    smull2 v23.2d, v23.4s, v7.4s
    add v28.2d, v25.2d, v28.2d
    smaddl x19, w2, w9, x16
    smlsl v28.2d, v21.2s, v29.2s
    smaddl x17, w6, w12, x14
    smlal2 v23.2d, v5.4s, v27.4s
    smlsl2 v28.2d, v26.4s, v29.4s
    ext v26.16b, v12.16b, v13.16b, #8
    smlal2 v22.2d, v6.4s, v8.4s
    smaddl x17, w5, w11, x17
    smaddl x27, w1, w8, x27
    smull2 v29.2d, v5.4s, v7.4s
    smaddl x15, w4, w9, x15
    smaddl x28, w1, w9, x28
    ext v27.16b, v9.16b, v10.16b, #8
    smaddl x15, w7, w11, x15
    smaddl x25, w5, w12, x22
    smull x22, w4, w10
    sub w10, w10, w13
    smlal v23.2d, v6.2s, v8.2s
    smaddl x20, w4, w8, x19
    stp q30, q28, [x0, #-256]
    ext v28.16b, v6.16b, v12.16b, #8
    smlal2 v29.2d, v31.4s, v8.4s
    smaddl x28, w2, w8, x28
    add v18.2d, v18.2d, v23.2d
    smull x23, w5, w13
    sub w1, w1, w7
    sub w2, w2, w6
    add x16, x20, x17
    sub v21.4s, v6.4s, v26.4s
    sub w9, w9, w12
    smlal v22.2d, v12.2s, v8.2s
    sub v25.4s, v8.4s, v27.4s
    sub w8, w8, w11
    smull2 v19.2d, v12.4s, v10.4s
    smaddl x7, w7, w12, x22
    add x21, x21, x27
    smlal v29.2d, v31.2s, v8.2s
    smull v31.2d, v31.2s, v9.2s
    add x24, x24, x28
    add v24.2d, v24.2d, v22.2d
    smsubl x13, w2, w9, x16
    sub w4, w4, w5
    smull v30.2d, v12.2s, v9.2s
    add x26, x26, x20
    smsubl x5, w4, w8, x13
    smaddl x6, w6, w11, x7
    smlal v19.2d, v13.2s, v10.2s
    stp x21, x24, [x0, #288]
    ldp w19, w13, [x3, #136]
    ldp w20, w12, [x3, #112]
    ldp w21, w11, [x3, #120]
    ldp w14, w16, [x3, #128]
    smlal2 v31.2d, v28.4s, v8.4s
    add v20.2d, v20.2d, v29.2d
    smlal v30.2d, v26.2s, v10.2s
    smlal2 v19.2d, v13.4s, v9.4s
    sub v28.4s, v28.4s, v13.4s
    stp q18, q20, [x0, #-224]
    ext v18.16b, v9.16b, v9.16b, #8
    add v22.2d, v22.2d, v19.2d
    smlal2 v31.2d, v12.4s, v9.4s
    smlal2 v30.2d, v26.4s, v9.4s
    sub v18.4s, v18.4s, v10.4s
    smlsl2 v22.2d, v21.4s, v25.4s
    add v23.2d, v23.2d, v31.2d
    smlsl2 v31.2d, v28.4s, v25.4s
    add v29.2d, v29.2d, v30.2d
    smull2 v26.2d, v26.4s, v10.4s
    smlal2 v26.2d, v13.4s, v27.4s
    smlsl2 v30.2d, v28.4s, v18.4s
    smlsl v23.2d, v21.2s, v25.2s
    add x27, x27, x15
    add x28, x28, x6
    smull v20.2d, v14.2s, v17.2s
    smsubl x28, w1, w9, x28
    smlsl2 v31.2d, v21.4s, v18.4s
    smsubl x27, w1, w8, x27
    stp q24, q23, [x0, #-192]
    smlal2 v20.2d, v14.4s, v16.4s
    ext v23.16b, v28.16b, v21.16b, #8
    stp x26, x27, [x0, #304]
    smlsl2 v29.2d, v23.4s, v25.4s
    smlsl v22.2d, v23.2s, v25.2s
    smlsl2 v22.2d, v23.4s, v18.4s
    smsubl x5, w1, w10, x5
    smsubl x1, w4, w10, x6
    smsubl x28, w2, w8, x28
    ldp w24, w7, [x3, #96]
    smlal v20.2d, v15.2s, v16.2s
    smlal v26.2d, v14.2s, v16.2s
    smlsl v29.2d, v28.2s, v25.2s
    ext v28.16b, v15.16b, v2.16b, #8
    ext v21.16b, v17.16b, v11.16b, #8
    ext v18.16b, v14.16b, v15.16b, #8
    smsubl x15, w4, w9, x15
    smull2 v27.2d, v13.4s, v10.4s
    smull2 v24.2d, v28.4s, v11.4s
    smsubl x15, w2, w10, x15
    stp q29, q22, [x0, #-160]
    add v31.2d, v31.2d, v26.2d
    add v19.2d, v19.2d, v20.2d
    smlal2 v24.2d, v2.4s, v21.4s
    smull x22, w24, w21
    sub w10, w24, w12
    ldp w26, w9, [x3, #104]
    ext v29.16b, v16.16b, v17.16b, #8
    smull2 v22.2d, v15.4s, v11.4s
    smull2 v23.2d, v14.4s, v29.4s
    smlal v27.2d, v14.2s, v29.2s
    smull2 v25.2d, v18.4s, v29.4s
    smaddl x4, w24, w26, x25
    smlal2 v22.2d, v28.4s, v21.4s
    smaddl x2, w24, w9, x23
    smull x24, w7, w21
    smlal2 v23.2d, v18.4s, v16.4s
    smlal v27.2d, v18.2s, v16.2s
    smlal2 v25.2d, v15.4s, v21.4s
    sub v21.4s, v16.4s, v21.4s
    sub v3.4s, v3.4s, v8.4s
    stp x28, x5, [x0, #320]
    smaddl x5, w7, w9, x22
    smaddl x24, w20, w9, x24
    smull x6, w20, w21
    smlal2 v23.2d, v15.4s, v17.4s
    sub v29.4s, v29.4s, v11.4s
    sub v8.4s, v8.4s, v16.4s
    sub v18.4s, v18.4s, v2.4s
    sub w8, w21, w13
    smlal2 v22.2d, v2.4s, v17.4s
    add v30.2d, v30.2d, v27.2d
    smlal2 v25.2d, v28.4s, v17.4s
    sub v28.4s, v14.4s, v28.4s
    add v26.2d, v26.2d, v23.2d
    add v23.2d, v23.2d, v24.2d
    add v20.2d, v20.2d, v22.2d
    add v27.2d, v27.2d, v25.2d
    smull x27, w12, w13
    add x15, x15, x4
    smaddl x24, w12, w11, x24
    smaddl x21, w20, w26, x5
    sub w25, w26, w11
    smull2 v16.2d, v2.4s, v11.4s
    smlsl2 v23.2d, v18.4s, v21.4s
    sub v5.4s, v5.4s, v13.4s
    smlsl2 v20.2d, v28.4s, v21.4s
    sub v17.4s, v9.4s, v17.4s
    smaddl x27, w14, w19, x27
    smlsl v26.2d, v28.2s, v21.2s
    sub v15.4s, v12.4s, v15.4s
    sub v14.4s, v6.4s, v14.4s
    smaddl x23, w7, w26, x2
    sub v2.4s, v13.4s, v2.4s
    sub w9, w9, w19
    sub w2, w7, w14
    smull x28, w14, w13
    ext v21.16b, v29.16b, v21.16b, #8
    add x4, x4, x24
    smaddl x26, w12, w19, x6
    smsubl x22, w10, w25, x4
    sub v11.4s, v10.4s, v11.4s
    sub w4, w20, w16
    smaddl x27, w16, w11, x27
    smlsl v27.2d, v28.2s, v29.2s
    add x17, x17, x21
    sub v7.4s, v7.4s, v10.4s
    smlsl2 v27.2d, v28.4s, v21.4s
    add v25.2d, v25.2d, v16.2d
    add x21, x21, x27
    smaddl x28, w16, w19, x28
    str q16, [x0, #224]
    smaddl x26, w14, w11, x26
    smlsl2 v20.2d, v18.4s, v21.4s
    smsubl x21, w2, w9, x21
    smull x6, w16, w13
    addp v13.4s, v2.4s, v11.4s
    smsubl x21, w4, w25, x21
    smlsl2 v25.2d, v18.4s, v29.4s
    smlsl v20.2d, v28.2s, v21.2s
    addp v21.4s, v15.4s, v17.4s
    str q13, [x0, #0]
    smsubl x21, w10, w8, x21
    add x20, x22, x28
    stp x27, x28, [x0, #496]
    add x24, x24, x28
    add x28, x23, x26
    add x26, x26, x6
    sub v4.4s, v4.4s, v9.4s
    ldp q9, q10, [x0, #-160]
    add x1, x1, x23
    addp v13.4s, v14.4s, v8.4s
    smsubl x26, w4, w8, x26
    smsubl x24, w4, w9, x24
    ldp x4, x23, [x0, #320]
    sub v0.4s, v0.4s, v6.4s
    smsubl x14, w10, w9, x28
    smlsl2 v23.2d, v28.4s, v29.4s
    stp q23, q25, [x0, #160]
    str x6, [x0, #512]
    ldp w12, w13, [x0, #8]
    sub v1.4s, v1.4s, v12.4s
    ldp q12, q6, [x0, #-192]
    add v10.2d, v20.2d, v10.2d
    smsubl x10, w2, w25, x14
    add v25.2d, v30.2d, v25.2d
    add v16.2d, v27.2d, v16.2d
    stp q13, q21, [x0, #-32]
    ldp q18, q13, [x0, #-224]
    add v23.2d, v31.2d, v23.2d
    add v9.2d, v9.2d, v16.2d
    str x21, [x0, #472]
    stp q22, q24, [x0, #192]
    add v22.2d, v19.2d, v22.2d
    add v24.2d, v26.2d, v24.2d
    ext v29.16b, v14.16b, v14.16b, #8
    add v12.2d, v12.2d, v22.2d
    add x14, x10, x6
    ldp w19, w6, [x0, #-32]
    stp x15, x1, [x0, #336]
    add x5, x17, x27
    add x16, x1, x26
    smsubl x24, w2, w8, x24
    smlsl v9.2d, v14.2s, v11.2s
    add v13.2d, v13.2d, v25.2d
    stp x10, x21, [x0, #368]
    add x21, x21, x23
    ext v21.16b, v15.16b, v15.16b, #8
    add x4, x4, x14
    add v18.2d, v18.2d, v23.2d
    smlsl2 v10.2d, v29.4s, v11.4s
    smlsl2 v9.2d, v14.4s, v17.4s
    add v6.2d, v6.2d, v24.2d
    stp x24, x26, [x0, #480]
    add x15, x15, x24
    ldp w27, w7, [x0, #0]
    ldp x8, x26, [x0, #288]
    smlsl2 v23.2d, v14.4s, v11.4s
    smlsl2 v16.2d, v2.4s, v11.4s
    smlsl2 v22.2d, v15.4s, v11.4s
    ext v28.16b, v2.16b, v2.16b, #8
    smsubl x28, w19, w12, x4
    ldp x23, x4, [x0, #304]
    smlsl2 v25.2d, v21.4s, v11.4s
    smlsl v23.2d, v15.2s, v11.2s
    smlsl v9.2d, v15.2s, v17.2s
    smsubl x21, w19, w13, x21
    add x24, x8, x15
    smsubl x15, w6, w13, x15
    smlsl2 v9.2d, v15.4s, v8.4s
    smlsl2 v23.2d, v15.4s, v17.4s
    ldp w1, w2, [x0, #-16]
    add x26, x26, x16
    add x25, x4, x20
    smlsl v10.2d, v29.2s, v11.2s
    smsubl x20, w27, w13, x20
    smsubl x20, w7, w12, x20
    smlsl v22.2d, v2.2s, v11.2s
    smlsl2 v24.2d, v28.4s, v11.4s
    smlsl v25.2d, v21.2s, v11.2s
    smsubl x8, w7, w13, x14
    smlsl2 v10.2d, v21.4s, v17.4s
    smlsl v23.2d, v2.2s, v17.2s
    smlsl v24.2d, v28.2s, v11.2s
    smlsl2 v22.2d, v2.4s, v17.4s
    smsubl x16, w1, w13, x16
    smsubl x13, w2, w13, x5
    add v11.4s, v7.4s, v11.4s
    stp x20, x8, [x0, #456]
    ldp w9, w14, [x0, #-24]
    smsubl x16, w2, w12, x16
    smlsl2 v25.2d, v28.4s, v17.4s
    smlsl v10.2d, v21.2s, v17.2s
    smlsl v12.2d, v14.2s, v17.2s
    smsubl x8, w27, w12, x13
    smlsl v9.2d, v2.2s, v8.2s
    smlsl2 v6.2d, v29.4s, v17.4s
    smlsl2 v23.2d, v2.4s, v8.4s
    smlsl2 v10.2d, v28.4s, v8.4s
    smlsl v6.2d, v29.2s, v17.2s
    smlsl v18.2d, v14.2s, v8.2s
    smsubl x26, w19, w14, x26
    add x5, x23, x5
    smsubl x21, w6, w12, x21
    ldp w10, w11, [x0, #-8]
    smsubl x15, w1, w12, x15
    add v2.4s, v5.4s, v2.4s
    smlsl v25.2d, v28.2s, v17.2s
    smsubl x24, w19, w9, x24
    add v17.4s, v4.4s, v17.4s
    smlsl2 v12.2d, v14.4s, v8.4s
    add v14.4s, v0.4s, v14.4s
    smlsl2 v9.2d, v2.4s, v11.4s
    smlsl v10.2d, v28.2s, v8.2s
    smsubl x12, w19, w11, x25
    smsubl x19, w19, w10, x5
    str q9, [x0, #32]
    add v9.4s, v3.4s, v8.4s
    stp q10, q23, [x0, #48]
    smlsl v12.2d, v15.2s, v8.2s
    smsubl x15, w2, w11, x15
    add v15.4s, v1.4s, v15.4s
    smsubl x28, w6, w11, x28
    smsubl x20, w6, w14, x19
    smsubl x15, w27, w10, x15
    smsubl x15, w7, w14, x15
    smsubl x28, w1, w10, x28
    addp v10.4s, v14.4s, v9.4s
    addp v23.4s, v15.4s, v17.4s
    smsubl x21, w1, w11, x21
    smsubl x26, w6, w9, x26
    stp q10, q23, [x0, #-80]
    addp v10.4s, v2.4s, v11.4s
    smsubl x16, w27, w11, x16
    smsubl x21, w2, w10, x21
    smsubl x16, w7, w10, x16
    smsubl x19, w2, w14, x28
    smsubl x21, w27, w14, x21
    smsubl x21, w7, w9, x21
    smsubl x12, w6, w10, x12
    str q10, [x0, #-48]
    ldp w5, w13, [x0, #-40]
    smsubl x27, w27, w9, x19
    smsubl x10, w1, w9, x20
    smsubl x6, w7, w11, x8
    smsubl x1, w1, w14, x12
    stp x21, x15, [x0, #424]
    ldp w15, w20, [x0, #-48]
    stp x16, x6, [x0, #440]
    ldp x16, x14, [x0, #368]
    smlsl2 v13.2d, v29.4s, v8.4s
    smlsl2 v18.2d, v14.4s, v11.4s
    smlsl2 v6.2d, v21.4s, v8.4s
    smsubl x1, w2, w9, x1
    stp q24, q16, [x0, #112]
    ext v24.16b, v14.16b, v14.16b, #8
    stp q25, q22, [x0, #80]
    ext v16.16b, v15.16b, v15.16b, #8
    ldp w6, w8, [x0, #-80]
    ldp w28, w9, [x0, #-64]
    smlsl v13.2d, v29.2s, v8.2s
    str q20, [x0, #144]
    smsubl x10, w9, w13, x10
    smlsl2 v12.2d, v15.4s, v11.4s
    smlsl v27.2d, v14.2s, v11.2s
    ext v22.16b, v2.16b, v2.16b, #8
    smlsl2 v20.2d, v24.4s, v11.4s
    ldp w11, w12, [x0, #-56]
    smsubl x27, w20, w13, x27
    smsubl x24, w8, w13, x24
    smlsl2 v13.2d, v16.4s, v11.4s
    smlsl v18.2d, v15.2s, v11.2s
    smlsl v6.2d, v21.2s, v8.2s
    smsubl x24, w28, w5, x24
    smsubl x26, w28, w13, x26
    smlsl v20.2d, v24.2s, v11.2s
    smsubl x26, w9, w5, x26
    str x27, [x0, #416]
    smsubl x27, w15, w5, x10
    smsubl x10, w6, w5, x16
    smsubl x16, w6, w13, x14
    smlsl v12.2d, v2.2s, v11.2s
    smlsl2 v18.2d, v15.4s, v17.4s
    smlsl v13.2d, v16.2s, v11.2s
    smsubl x26, w15, w12, x26
    smsubl x27, w20, w12, x27
    smlsl2 v27.2d, v14.4s, v17.4s
    smlsl2 v20.2d, v16.4s, v17.4s
    smsubl x24, w9, w12, x24
    smsubl x22, w6, w12, x22
    smsubl x16, w8, w5, x16
    smlsl2 v6.2d, v22.4s, v11.4s
    smsubl x10, w8, w12, x10
    smsubl x12, w28, w12, x16
    smlsl2 v12.2d, v2.4s, v17.4s
    smlsl v18.2d, v2.2s, v17.2s
    smsubl x24, w15, w11, x24
    smsubl x14, w15, w13, x1
    smsubl x26, w20, w11, x26
    ldp w7, w25, [x0, #-72]
    ldp q25, q23, [x0, #-256]
    smlsl2 v13.2d, v22.4s, v17.4s
    smlsl v27.2d, v15.2s, v17.2s
    smsubl x16, w20, w5, x14
    smsubl x5, w28, w11, x10
    ldp q8, q21, [x0, #-160]
    smlsl v20.2d, v16.2s, v17.2s
    smlsl v6.2d, v22.2s, v11.2s
    smlsl2 v18.2d, v2.4s, v9.4s
    smlsl v13.2d, v22.2s, v17.2s
    smlsl2 v20.2d, v22.4s, v9.4s
    smlsl v19.2d, v14.2s, v17.2s
    smlsl2 v26.2d, v24.4s, v17.4s
    stp q18, q13, [x0, #-32]
    ldp q13, q18, [x0, #-320]
    stp q12, q6, [x0, #0]
    smsubl x10, w9, w11, x12
    smsubl x21, w8, w11, x22
    add v21.2d, v23.2d, v21.2d
    ldp q6, q12, [x0, #-224]
    add v8.2d, v25.2d, v8.2d
    smlsl v31.2d, v14.2s, v9.2s
    smsubl x5, w9, w25, x5
    smlsl2 v27.2d, v15.4s, v9.4s
    smsubl x24, w20, w25, x24
    stp x27, x16, [x0, #400]
    smlsl v26.2d, v24.2s, v17.2s
    smlsl v20.2d, v22.2s, v9.2s
    smlsl v27.2d, v2.2s, v9.2s
    add v6.2d, v13.2d, v6.2d
    smsubl x5, w15, w7, x5
    smsubl x17, w6, w11, x17
    ldp q2, q28, [x0, #-288]
    ldp q10, q29, [x0, #-192]
    ldp x13, x1, [x0, #272]
    stp x24, x26, [x0, #384]
    smlsl2 v30.2d, v24.4s, v9.4s
    ldp x2, x19, [x0, #336]
    smsubl x26, w15, w25, x10
    ext v17.16b, v0.16b, v0.16b, #8
    add v12.2d, v18.2d, v12.2d
    add v31.2d, v31.2d, v6.2d
    smlsl v30.2d, v24.2s, v9.2s
    smlsl2 v26.2d, v16.4s, v9.4s
    add v20.2d, v20.2d, v21.2d
    smlsl2 v21.2d, v17.4s, v7.4s
    smsubl x24, w28, w25, x21
    ldp x11, x22, [x0, #320]
    smsubl x10, w20, w7, x26
    ldp x27, x16, [x0, #256]
    add v27.2d, v27.2d, v8.2d
    smlsl v8.2d, v0.2s, v7.2s
    smlsl2 v31.2d, v0.4s, v7.4s
    add v10.2d, v2.2d, v10.2d
    smsubl x15, w8, w25, x17
    smsubl x17, w6, w25, x19
    add v29.2d, v28.2d, v29.2d
    smlsl2 v19.2d, v14.4s, v9.4s
    smlsl v21.2d, v17.2s, v7.2s
    smlsl v19.2d, v15.2s, v9.2s
    add v30.2d, v30.2d, v12.2d
    add x25, x27, x23
    add x1, x1, x22
    ldp x19, x22, [x0, #240]
    add x13, x13, x11
    ldp x11, x20, [x0, #288]
    smsubl x9, w9, w7, x24
    smlsl v26.2d, v16.2s, v9.2s
    smsubl x2, w6, w7, x2
    add x5, x5, x13
    add x10, x10, x1
    smlsl2 v8.2d, v0.4s, v4.4s
    ext v13.16b, v1.16b, v1.16b, #8
    ext v18.16b, v5.16b, v5.16b, #8
    smlsl2 v30.2d, v13.4s, v7.4s
    add v26.2d, v26.2d, v29.2d
    smlsl2 v29.2d, v17.4s, v4.4s
    smlsl2 v21.2d, v13.4s, v4.4s
    smsubl x8, w8, w7, x17
    add x27, x16, x4
    str x10, [x0, #376]
    add x24, x19, x11
    str x5, [x0, #368]
    add x6, x22, x20
    smlsl2 v12.2d, v17.4s, v3.4s
    smlsl v8.2d, v1.2s, v4.2s
    add x2, x2, x24
    stp x24, x6, [x0, #288]
    add v19.2d, v19.2d, v10.2d
    smlsl v31.2d, v1.2s, v7.2s
    smlsl v10.2d, v0.2s, v4.2s
    addp v11.4s, v1.4s, v4.4s
    stp x13, x1, [x0, #320]
    add x9, x9, x27
    smsubl x7, w28, w7, x15
    stp x25, x27, [x0, #304]
    add x8, x8, x6
    smlsl v29.2d, v17.2s, v4.2s
    smlsl v30.2d, v13.2s, v7.2s
    addp v14.4s, v5.4s, v7.4s
    smlsl v21.2d, v13.2s, v4.2s
    smlsl2 v19.2d, v1.4s, v7.4s
    smlsl2 v31.2d, v1.4s, v4.4s
    smlsl2 v26.2d, v18.4s, v7.4s
    smlsl2 v10.2d, v0.4s, v3.4s
    smlsl2 v30.2d, v18.4s, v4.4s
    smlsl v10.2d, v1.2s, v3.2s
    smlsl v19.2d, v5.2s, v7.2s
    addp v9.4s, v0.4s, v3.4s
    stp x2, x8, [x0, #336]
    add x7, x7, x25
    smlsl v31.2d, v5.2s, v4.2s
    smlsl2 v8.2d, v1.4s, v3.4s
    smlsl v6.2d, v0.2s, v3.2s
    ldp q0, q1, [x0, #288]
    smlsl v12.2d, v17.2s, v3.2s
    shl v16.2d, v9.2d, #32
    smlsl2 v21.2d, v18.4s, v3.4s
    smlsl v30.2d, v18.2s, v4.2s
    smlsl v26.2d, v18.2s, v7.2s
    smlsl2 v19.2d, v5.4s, v4.4s
    smlsl2 v29.2d, v13.4s, v3.4s
    smlsl v8.2d, v5.2s, v3.2s
    smlsl v21.2d, v18.2s, v3.2s
    smlsl v29.2d, v13.2s, v3.2s
    stp x7, x9, [x0, #352]
    stp q19, q26, [x0, #-96]
    trn1 v18.2d, v14.2d, v14.2d
    smlsl v0.2d, v16.2s, v9.s[3]
    trn1 v17.2d, v9.2d, v11.2d
    smlsl2 v31.2d, v5.4s, v3.4s
    ldp q2, q3, [x0, #320]
    stp q6, q12, [x0, #-224]
    smlsl v1.2d, v16.2s, v11.s[3]
    ext v19.16b, v17.16b, v18.16b, #4
    smlsl2 v27.2d, v5.4s, v7.4s
    stp q31, q30, [x0, #-128]
    smlsl v0.2d, v9.2s, v9.s[2]
    stp q10, q29, [x0, #-192]
    stp q8, q21, [x0, #-160]
    ldp q4, q5, [x0, #352]
    smlsl v3.2d, v19.2s, v14.s[3]
    smlsl v1.2d, v9.2s, v11.s[2]
    smlsl v2.2d, v16.2s, v14.s[3]
    stp q27, q20, [x0, #-64]
    ushr v20.2d, v14.2d, #32
    smlsl v3.2d, v11.2s, v14.s[2]
    smlsl v1.2d, v19.2s, v9.s[3]
    smlsl v2.2d, v9.2s, v14.s[2]
    smlsl2 v4.2d, v19.4s, v14.s[3]
    smlsl v5.2d, v20.2s, v14.s[3]
    smlsl v2.2d, v19.2s, v11.s[3]
    smlsl v1.2d, v11.2s, v9.s[2]
    smlsl v4.2d, v14.2s, v14.s[2]
    smlsl2 v3.2d, v19.4s, v11.s[3]
    smlsl v2.2d, v11.2s, v11.s[2]
    stp q0, q1, [x0, #288]
    smlsl v4.2d, v20.2s, v11.s[3]
    smlsl v3.2d, v14.2s, v11.s[2]
    smlsl2 v2.2d, v19.4s, v9.s[3]
    stp q4, q5, [x0, #352]
    smlsl v3.2d, v20.2s, v9.s[3]
    smlsl v2.2d, v14.2s, v9.s[2]
    stp q2, q3, [x0, #320]
    ret
.section .rodata
.p2align 4
.Ltoom_leaf4096_body_wk_round_shifts:
.word -3, -4, -3, -4
.quad -5, 2
.quad -25, -18
.quad -7, 0
.quad -27, -20
.quad -9, -2
.quad -29, -22
.quad -11, -4
.quad -31, -24
.Ltoom_leaf4096_body_wk_difference_radix:
.word -29, -28, -29, -28
.word 536870912, 268435456, 536870912, 268435456
.word -29, -28, -29, -32
.word 536870912, -1, 536870912, -1
.section .note.GNU-stack,"",%progbits
